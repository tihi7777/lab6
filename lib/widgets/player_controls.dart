import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../providers/audio_provider.dart';

class PlayerControls extends StatelessWidget {
  final AudioProvider provider;
  const PlayerControls({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: Icon(
                Icons.shuffle,
                color: provider.isShuffleEnabled
                    ? const Color(0xFF1DB954)
                    : Colors.grey,
              ),
              onPressed: () => provider.toggleShuffle(),
            ),
            IconButton(
              icon: const Icon(
                Icons.skip_previous,
                color: Colors.white,
                size: 40,
              ),
              onPressed: () => provider.previous(),
            ),
            Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF1DB954),
              ),
              child: StreamBuilder<bool>(
                stream: provider.playingStream,
                builder: (context, snapshot) {
                  final isPlaying = snapshot.data ?? false;
                  return IconButton(
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                      size: 40,
                    ),
                    onPressed: () => provider.playPause(),
                  );
                },
              ),
            ),
            IconButton(
              icon: const Icon(Icons.skip_next, color: Colors.white, size: 40),
              onPressed: () => provider.next(),
            ),
            _buildRepeatButton(),
          ],
        ),
      ],
    );
  }

  Widget _buildRepeatButton() {
    IconData icon = Icons.repeat;
    Color color = Colors.grey;
    if (provider.loopMode == LoopMode.all) {
      color = const Color(0xFF1DB954);
    } else if (provider.loopMode == LoopMode.one) {
      icon = Icons.repeat_one;
      color = const Color(0xFF1DB954);
    }
    return IconButton(
      icon: Icon(icon, color: color),
      onPressed: () => provider.toggleRepeat(),
    );
  }
}
