import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:sustainaville/listen/audio_session.dart';
import 'package:sustainaville/ui/widgets/nine_patch_container.dart';
import 'package:sustainaville/utils/constants/colors.dart';

class AppProfileButton extends StatelessWidget {
  final void Function()? onPressed;

  const AppProfileButton({this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        FlameAudio.play(
          'sfx/click.mp3',
          audioContext: currentGameAudioContext(),
        );
        onPressed?.call();
      },
      child: const NinePatchContainer(
        imagePath: 'assets/images/ui/chat_bubble.9.png',
        padding: EdgeInsets.fromLTRB(16, 12, 16, 14),
        child: Icon(Icons.person, color: AppColors.gameForeground, size: 24),
      ),
    );
  }
}
