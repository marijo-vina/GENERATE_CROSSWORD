import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../connectivity_provider.dart';
import '../providers.dart';
import 'crossword_generator_widget.dart';
import 'crossword_puzzle_widget.dart';
import 'puzzle_completed_widget.dart';

class CrosswordPuzzleApp extends ConsumerWidget {
  const CrosswordPuzzleApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AsyncValue<List<ConnectivityResult>>>(
      connectivityProvider,
      (previous, next) {
        if (next.value == null) return;
        final isConnected =
            next.value!.isNotEmpty && next.value![0] != ConnectivityResult.none;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isConnected ? 'Device is online' : 'Device is offline',
            ),
          ),
        );
      },
    );

    ref.listen(puzzleProvider.select((p) => p.isGameOver), (previous, next) {
      if (next) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Game Over'),
            content: Text('You found ${ref.read(puzzleProvider).score} words!'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('OK'),
              ),
            ],
          ),
        );
      }
    });

    return _EagerInitialization(
      child: Scaffold(
        appBar: AppBar(
          actions: [_CrosswordPuzzleAppMenu()],
          titleTextStyle: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          title: Text('Crossword Puzzle'),
        ),
        body: SafeArea(
          child: Column(
            children: [
              _GameInfoBar(),
              Expanded(
                child: Consumer(
                  builder: (context, ref, _) {
                    final workQueueAsync = ref.watch(workQueueProvider);
final puzzleSolved = ref.watch(
                      puzzleProvider.select((session) => session.puzzle.solved),
                    );

                    return workQueueAsync.when(
                      data: (workQueue) {
                        if (puzzleSolved) {
                          return PuzzleCompletedWidget();
                        }
                        if (workQueue.isCompleted &&
                            workQueue.crossword.characters.isNotEmpty) {
                          return CrosswordPuzzleWidget();
                        }
                        return CrosswordGeneratorWidget();
                      },
                      loading: () => Center(child: CircularProgressIndicator()),
                      error: (error, stackTrace) => Center(child: Text('$error')),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameInfoBar extends ConsumerWidget {
  const _GameInfoBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final score = ref.watch(puzzleProvider.select((p) => p.score));
    final tiempo = ref.watch(puzzleProvider.select((p) => p.tiempoRestante));

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text('Score: $score'),
          Text('Time: $tiempo'),
        ],
      ),
    );
  }
}

class _EagerInitialization extends ConsumerWidget {
  const _EagerInitialization({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(wordListProvider);
    return child;
  }
}

class _CrosswordPuzzleAppMenu extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) => MenuAnchor(
    menuChildren: [
      for (final entry in CrosswordSize.values)
        MenuItemButton(
          onPressed: () => ref.read(sizeProvider.notifier).setSize(entry),
          leadingIcon: entry == ref.watch(sizeProvider)
              ? Icon(Icons.radio_button_checked_outlined)
              : Icon(Icons.radio_button_unchecked_outlined),
          child: Text(entry.label),
        ),
    ],
    builder: (context, controller, child) => IconButton(
      onPressed: () => controller.open(),
      icon: Icon(Icons.settings),
    ),
  );
}