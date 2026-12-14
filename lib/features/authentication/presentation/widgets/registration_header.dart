import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class RegistrationHeader extends StatelessWidget {
  const RegistrationHeader({
    super.key,
    required this.onBack,
    required this.currentStep,
  });

  final VoidCallback onBack;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back),
          style: IconButton.styleFrom(
            backgroundColor: AppColors.surface,
            foregroundColor: AppColors.onSurface,
            side: const BorderSide(color: AppColors.outline),
            shape: const CircleBorder(),
            fixedSize: const Size(40, 40),
          ),
        ),
        Text(
          'Step $currentStep of 2',
          style: AppTypography.labelMedium.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 40, height: 40),
      ],
    );
  }
}
