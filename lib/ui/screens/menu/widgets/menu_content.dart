import 'package:flutter/material.dart';
import 'package:sustainaville/ui/widgets/app_button.dart';
import 'package:sustainaville/utils/constants/colors.dart';
import 'package:sustainaville/utils/constants/fonts.dart';
import 'package:sustainaville/utils/widgets/outlined_text.dart';
import 'package:sustainaville/utils/widgets/size_layout.dart';

class MenuContent extends StatelessWidget {
  const MenuContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SizeLayoutBuilder(
      small: (context, child) => _buildLayout(context, SizeLayout.small),
      medium: (context, child) => _buildLayout(context, SizeLayout.medium),
      large: (context, child) => _buildLayout(context, SizeLayout.large),
    );
  }

  Widget _buildLayout(BuildContext context, SizeLayout size) {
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
              style: AppFonts.instance.gameSubtitle(size).copyWith(shadows: [
                const Shadow(
                  offset: Offset(0, 0),
                  blurRadius: 10.0,
                  color: AppColors.gameBackground,
                ),
              ]),
            ),
          ),
          SizedBox(
              height: size == SizeLayout.small
                  ? 20
                  : size == SizeLayout.medium
                      ? 40
                      : 60),
          _buildButtons(context, size),
        ],
      ),
    );
  }

  // Stubs until the career flow is wired up (Task 11).
  Widget _buildButtons(BuildContext context, SizeLayout size) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppButton.text('New career', onPressed: () {}),
        const SizedBox(height: 16),
        AppButton.text('Continue', onPressed: () {}),
        const SizedBox(height: 16),
        AppButton.text('Codex', onPressed: () {}),
      ],
    );
  }
}
