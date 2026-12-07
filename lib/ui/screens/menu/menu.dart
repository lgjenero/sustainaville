import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sustainaville/ui/screens/menu/widgets/menu_content.dart';
import 'package:sustainaville/utils/constants/colors.dart';

class MenuScreen extends ConsumerStatefulWidget {
  const MenuScreen({super.key});

  @override
  ConsumerState<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends ConsumerState<MenuScreen> {
  @override
  void initState() {
    super.initState();
    FlameAudio.bgm.stop();
    FlameAudio.bgm.play('music/menu.mp3', volume: 0.1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColors.gameBackground,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/ui/parliament.png',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                color: AppColors.gameBackground.withOpacity(0.4),
              ),
            ),
            Positioned.fill(
              child: const MenuContent(),
            ),
          ],
        ));
  }
}
