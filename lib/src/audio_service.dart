import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'audio_service.g.dart';

@riverpod
AudioService audioService(Ref ref) {
  final service = AudioService();
  ref.onDispose(() => service.dispose());
  return service;
}

class AudioService {
  final AudioPlayer _backgroundMusicPlayer = AudioPlayer();
  final AudioPlayer _soundEffectPlayer = AudioPlayer();

  Future<void> playGameMusic() async {
    try {
      await _backgroundMusicPlayer.setReleaseMode(ReleaseMode.loop);
      await _backgroundMusicPlayer.play(AssetSource('audio/game_music.mp3'));
    } catch (e) {
      debugPrint('Error playing game music: $e');
    }
  }

  Future<void> playGameOverMusic() async {
    try {
      await _soundEffectPlayer.play(AssetSource('audio/game_over.mp3'));
    } catch (e) {
      debugPrint('Error playing game over music: $e');
    }
  }

  Future<void> stopMusic() async {
    await _backgroundMusicPlayer.stop();
    await _soundEffectPlayer.stop();
  }

  void dispose() {
    _backgroundMusicPlayer.dispose();
    _soundEffectPlayer.dispose();
  }
}
