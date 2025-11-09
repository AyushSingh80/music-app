// // You can put this in a new file, e.g., 'audio_player_provider.dart'

// import 'package:just_audio/just_audio.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'audio_player_provider.g.dart';

// @riverpod
// AudioPlayer audioPlayer(Ref ref) {
//   // Create the player
//   final player = AudioPlayer();

//   // Dispose of it when the app closes
//   ref.onDispose(() {
//     player.dispose();
//   });

//   return player;
// }
// @riverpod
// Stream<bool> isPlaying(Ref ref) {
//   // Watch the player provider and return its 'playingStream'
//   return ref.watch(audioPlayerProvider).playingStream;
// }

// @riverpod
// Stream<PlayerState> playerState(Ref ref) {
//   // Expose the full player state for duration, processing, etc.
//   return ref.watch(audioPlayerProvider).playerStateStream;
// }
