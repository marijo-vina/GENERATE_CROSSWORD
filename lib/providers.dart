import 'dart:async';
import 'dart:convert';

import 'package:built_collection/built_collection.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'connectivity_provider.dart';
import 'game_session.dart';
import 'isolates.dart';
import 'model.dart' as model;
import 'src/database.dart';
import 'src/supabase_client.dart';
import 'src/audio_service.dart';

part 'providers.g.dart';

const backgroundWorkerCount = 4;

/// A provider for the wordlist to use when generating the crossword.
@riverpod
Future<BuiltSet<String>> wordList(Ref ref) async {
  final db = ref.watch(appDatabaseProvider);
  final connectivity = ref.watch(connectivityProvider);

  if (connectivity.value?.contains(ConnectivityResult.none) == false) {
    try {
      final palabras = await getPalabrasFromSupabase();
      await db.actualizarPalabras(palabras);
      return palabras.toBuiltSet();
    } catch (e) {
      debugPrint('Error fetching words from Supabase: $e');
    }
  }

  var palabras = await db.getTodasLasPalabras();

  if (palabras.isEmpty) {
    final re = RegExp(r'^[a-z]+$');
    final words = await rootBundle.loadString('assets/words.txt');
    final wordList = const LineSplitter()
        .convert(words)
        .toBuiltSet()
        .rebuild(
          (b) => b
            ..map((word) => word.toLowerCase().trim())
            ..where((word) => word.length > 2)
            ..where((word) => re.hasMatch(word)),
        )
        .toList();

    await db.actualizarPalabras(wordList);
    palabras = await db.getTodasLasPalabras();
  }

  return palabras.toBuiltSet();
}

/// An enumeration for different sizes of [model.Crossword]s.
enum CrosswordSize {
  small(width: 20, height: 11),
  medium(width: 40, height: 22),
  large(width: 80, height: 44),
  xlarge(width: 160, height: 88),
  xxlarge(width: 500, height: 500);

  const CrosswordSize({required this.width, required this.height});

  final int width;
  final int height;
  String get label => '$width x $height';
}

/// A provider that holds the current size of the crossword to generate.
@Riverpod(keepAlive: true)
class Size extends _$Size {
  var _size = CrosswordSize.medium;

  @override
  CrosswordSize build() => _size;

  void setSize(CrosswordSize size) {
    _size = size;
    ref.invalidateSelf();
  }
}

@riverpod
Stream<model.WorkQueue> workQueue(Ref ref) async* {
  final size = ref.watch(sizeProvider);
  final wordListAsync = ref.watch(wordListProvider);
  final emptyCrossword = model.Crossword.crossword(
    width: size.width,
    height: size.height,
  );
  final emptyWorkQueue = model.WorkQueue.from(
    crossword: emptyCrossword,
    candidateWords: BuiltSet<String>(),
    startLocation: model.Location.at(0, 0),
  );

  yield* wordListAsync.when(
    data: (wordList) => exploreCrosswordSolutions(
      crossword: emptyCrossword,
      wordList: wordList,
      maxWorkerCount: backgroundWorkerCount,
    ),
    error: (error, stackTrace) async* {
      debugPrint('Error loading word list: $error');
      yield emptyWorkQueue;
    },
    loading: () async* {
      yield emptyWorkQueue;
    },
  );
}

@riverpod
class Puzzle extends _$Puzzle {
  Timer? _timer;

  @override
  GameSession build() {
    final audioService = ref.read(audioServiceProvider);
    ref.onDispose(() {
      _timer?.cancel();
      audioService.stopMusic();
    });

    ref.listen(workQueueProvider, (previous, next) {
      final workQueue = next.value;
      if (workQueue != null && workQueue.isCompleted) {
        final wordList = ref.read(wordListProvider).value;
        if (wordList != null) {
          compute(_puzzleFromCrosswordTrampoline, (
            workQueue.crossword,
            wordList,
          )).then((newPuzzle) {
            state = GameSession(puzzle: newPuzzle, username: 'Player');
            iniciarJuego();
          });
        }
      }
    });

    return GameSession(
      puzzle: model.CrosswordPuzzleGame.from(
        crossword: model.Crossword.crossword(width: 0, height: 0),
        candidateWords: BuiltSet<String>(),
      ),
      username: 'Player',
    );
  }

  void iniciarJuego() {
    final audioService = ref.read(audioServiceProvider);
    audioService.playGameMusic();
    state = state.copyWith(score: 0, tiempoRestante: 120, isGameOver: false);

    _timer?.cancel(); // Cancela cualquier timer anterior
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (state.tiempoRestante > 0) {
        state = state.copyWith(tiempoRestante: state.tiempoRestante - 1);
      } else {
        timer.cancel();
        state = state.copyWith(isGameOver: true);
        audioService.stopMusic();
        audioService.playGameOverMusic();
        insertUserScore(state.username, state.score);
      }
    });
  }

  void setUserName(String username) {
    state = state.copyWith(username: username);
  }

  void palabraEncontrada() {
    state = state.copyWith(score: state.score + 1);
  }

  Future<void> selectWord({
    required model.Location location,
    required String word,
    required model.Direction direction,
  }) async {
    final audioService = ref.read(audioServiceProvider);
    final previousSelectedWords = state.puzzle.selectedWords.length;
    final candidate = await compute(_puzzleSelectWordTrampoline, (
      state.puzzle,
      location,
      word,
      direction,
    ));

    if (candidate != null) {
      if (candidate.selectedWords.length > previousSelectedWords) {
        palabraEncontrada();
      }
      state = state.copyWith(puzzle: candidate);
      if (candidate.solved) {
        _timer?.cancel();
        state = state.copyWith(isGameOver: true);
        audioService.stopMusic();
        audioService.playGameOverMusic();
        insertUserScore(state.username, state.score);
      }
    } else {
      debugPrint('Invalid word selection: $word');
    }
  }

  bool canSelectWord({
    required model.Location location,
    required String word,
    required model.Direction direction,
  }) {
    return state.puzzle.canSelectWord(
      location: location,
      word: word,
      direction: direction,
    );
  }
}

// Trampoline functions to disentangle these Isolate target calls from the
// unsendable reference to the [Puzzle] provider.

Future<model.CrosswordPuzzleGame> _puzzleFromCrosswordTrampoline(
  (model.Crossword, BuiltSet<String>) args,
) async =>
    model.CrosswordPuzzleGame.from(crossword: args.$1, candidateWords: args.$2);

model.CrosswordPuzzleGame? _puzzleSelectWordTrampoline(
  (model.CrosswordPuzzleGame, model.Location, String, model.Direction) args,
) => args.$1.selectWord(location: args.$2, word: args.$3, direction: args.$4);
