import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

enum LoginMethod { mobileOtp, password }

class LoginMethodSwitcher extends StatelessWidget {
  const LoginMethodSwitcher({
    super.key,
    required this.selectedMethod,
    required this.onChanged,
  });

  final LoginMethod selectedMethod;
  final ValueChanged<LoginMethod> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          _buildTab(label: 'Mobile OTP', method: LoginMethod.mobileOtp),
          const SizedBox(width: AppSpacing.xs),
          _buildTab(label: 'Password', method: LoginMethod.password),
        ],
      ),
    );
  }

  Widget _buildTab({required String label, required LoginMethod method}) {
    final isSelected = selectedMethod == method;

    return Expanded(
      child: Material(
        color: isSelected ? AppColors.surface : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          onTap: () => onChanged(method),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: AppSpacing.sm,
              horizontal: AppSpacing.md,
            ),
            child: Center(
              child: Text(
                label,
                style: AppTypography.labelMedium.copyWith(
                  color: isSelected
                      ? AppColors.onSurface
                      : AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
