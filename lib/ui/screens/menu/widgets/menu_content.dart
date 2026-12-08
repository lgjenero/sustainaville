import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sustainaville/game/providers.dart';
import 'package:sustainaville/ui/career/career_screen.dart';
import 'package:sustainaville/ui/codex/codex_screen.dart';
import 'package:sustainaville/ui/gallery/endings_gallery_screen.dart';
import 'package:sustainaville/ui/new_career/new_career_screen.dart';
import 'package:sustainaville/ui/preparing/preparing_screen.dart';
import 'package:sustainaville/ui/settings/settings_screen.dart';
import 'package:sustainaville/ui/widgets/app_button.dart';
import 'package:sustainaville/utils/constants/colors.dart';
import 'package:sustainaville/utils/constants/fonts.dart';
import 'package:sustainaville/utils/widgets/outlined_text.dart';
import 'package:sustainaville/utils/widgets/size_layout.dart';

class MenuContent extends ConsumerWidget {
  const MenuContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Continue needs a saved career that hasn't ended.
    final career = ref.watch(careerProvider).value;
    final canContinue = career != null && career.ending == null;
    return SizeLayoutBuilder(
      small: (context, child) =>
          _buildLayout(context, SizeLayout.small, canContinue),
      medium: (context, child) =>
          _buildLayout(context, SizeLayout.medium, canContinue),
      large: (context, child) =>
          _buildLayout(context, SizeLayout.large, canContinue),
    );
  }

  Widget _buildLayout(BuildContext context, SizeLayout size, bool canContinue) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.contain,
            child: OutlinedText(
              'Sustainaville',
              style: AppFonts.instance.gameTitle(size),
              textColor: AppColors.gameBackground,
              strokeColor: AppColors.gameForeground.withOpacity(0.9),
              strokeWidth: 4,
            ),
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.contain,
            child: Text(
              'A Democracy Story',
              style: AppFonts.instance
                  .gameSubtitle(size)
                  .copyWith(
                    shadows: [
                      const Shadow(
                        offset: Offset(0, 0),
                        blurRadius: 10.0,
                        color: AppColors.gameBackground,
                      ),
                    ],
                  ),
            ),
          ),
          SizedBox(
            height: size == SizeLayout.small
                ? 20
                : size == SizeLayout.medium
                ? 40
                : 60,
          ),
          _buildButtons(context, size, canContinue),
        ],
      ),
    );
  }

  Widget _buildButtons(
    BuildContext context,
    SizeLayout size,
    bool canContinue,
  ) {
    void push(Widget screen) =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => screen));
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppButton.text(
          'New career',
          onPressed: () => push(const NewCareerScreen()),
        ),
        const SizedBox(height: 16),
        AppButton.text(
          'Continue',
          enabled: canContinue,
          onPressed: () => push(const PreparingScreen(child: CareerScreen())),
        ),
        const SizedBox(height: 16),
        AppButton.text('Codex', onPressed: () => push(const CodexScreen())),
        const SizedBox(height: 16),
        AppButton.text(
          'Endings',
          onPressed: () => push(const EndingsGalleryScreen()),
        ),
        const SizedBox(height: 16),
        AppButton.text(
          'Settings',
          onPressed: () => push(const SettingsScreen()),
        ),
      ],
    );
  }
}
