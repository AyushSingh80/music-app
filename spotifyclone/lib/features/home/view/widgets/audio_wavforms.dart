import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:spotifyclone/core/theme/app_pallete.dart';

class AudioWavforms extends StatefulWidget {
  final String path;
  const AudioWavforms({super.key, required this.path});

  @override
  State<AudioWavforms> createState() => _AudioWavformsState();
}

class _AudioWavformsState extends State<AudioWavforms> {
  final PlayerController playerController = PlayerController();

  @override
  void initState() {
    super.initState();
    playerController.onCompletion.listen((_) async {
      debugPrint("Playback finished ✅");
      await playerController.seekTo(0); // reset to start
      // await playerController.preparePlayer(path: widget.path);
      setState(() {}); // update UI
    });
    initAudio();
  }

  void initAudio() async {
    await playerController.preparePlayer(path: widget.path);
  }

  Future<void> playAndPause() async {
    try {
      final state = playerController.playerState;

      if (state.isPlaying) {
        await playerController.pausePlayer();
      } else if (state.isPaused) {
        await playerController.startPlayer();
      } else if (state.isStopped || state.isInitialised) {
        await playerController.startPlayer();
      } else {
        debugPrint("Unhandled player state: $state");
      }

      setState(() {});
    } catch (e, st) {
      debugPrint("Error in playAndPause: $e\n$st");
    }
  }

  @override
  void dispose() {
    playerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () async {
            await playAndPause();
          },
          icon: Builder(
            builder: (_) {
              final state = playerController.playerState;

              if (state.isPlaying) {
                return const Icon(Icons.pause_circle_filled_rounded, size: 36);
              } else if (state.isPaused) {
                return const Icon(Icons.play_circle_fill_rounded, size: 36);
              } else if (state.isStopped || state.isInitialised) {
                return const Icon(Icons.play_circle_fill_rounded, size: 36);
              } else {
                // Fallback for any unknown state
                return const Icon(Icons.play_circle_outline_rounded, size: 36);
              }
            },
          ),
        ),
        Expanded(
          child: AudioFileWaveforms(
            size: Size(double.infinity, 100),
            playerController: playerController,
            playerWaveStyle: const PlayerWaveStyle(
              fixedWaveColor: Pallete.borderColor,
              liveWaveColor: Pallete.gradient2,
              spacing: 6,
              showSeekLine: false,
            ),
          ),
        ),
      ],
    );
  }
}
