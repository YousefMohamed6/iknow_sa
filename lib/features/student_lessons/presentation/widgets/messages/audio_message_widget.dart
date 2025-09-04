import 'package:chat_bubbles/chat_bubbles.dart';
import 'package:flutter/material.dart';
import 'package:iknow/core/services/audio_player_service.dart';
import 'package:iknow/features/student_lessons/data/model/chat_models/audio_message_model/audio_message_model.dart';

class AudioMessageWidget extends StatelessWidget {
  const AudioMessageWidget({super.key, required this.message});
  final AudioMessageModel message;

  @override
  Widget build(BuildContext context) {
    final AudioPlayerService audioPlayer = AudioPlayerService();
    return StreamBuilder<Duration?>(
      stream: audioPlayer.instance.positionStream,
      initialData: Duration.zero,
      builder: (context, snapshot) {
        return RepaintBoundary(
          child: BubbleNormalAudio(
            isSender: message.fromUser,
            color: message.fromUser ? Color(0xFFE8E8EE) : Color(0xFF1B97F3),
            position: snapshot.data?.inSeconds.toDouble(),
            duration: audioPlayer.duration?.inSeconds.toDouble(),
            isPlaying: audioPlayer.isPlaying,
            isLoading: false,
            isPause: !audioPlayer.isPlaying,
            onSeekChanged: (seek) {
              audioPlayer.setSeek(seek);
            },
            onPlayPauseButtonClick: () {
              audioPlayer.isPlaying
                  ? audioPlayer.stop()
                  : audioPlayer.playFromBase64(message.audioBase64);
            },
          ),
        );
      },
    );
  }
}
