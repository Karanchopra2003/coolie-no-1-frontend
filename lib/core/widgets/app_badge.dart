import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

enum AppBadgeVariant { success, warning, error, neutral, primary }

class AppBadge extends StatelessWidget {
  const AppBadge({
    super.key,
    required this.label,
    this.variant = AppBadgeVariant.neutral,
    this.icon,
  });

  final String label;
  final AppBadgeVariant variant;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final (Color background, Color foreground) = switch (variant) {
      AppBadgeVariant.success => (
        AppColors.successContainer,
        AppColors.onSuccessContainer,
      ),
      AppBadgeVariant.warning => (
        AppColors.warningContainer,
        AppColors.onWarningContainer,
      ),
      AppBadgeVariant.error => (
        AppColors.errorContainer,
        AppColors.onErrorContainer,
      ),
      AppBadgeVariant.primary => (
        AppColors.primaryContainer,
        AppColors.onPrimaryContainer,
      ),
      AppBadgeVariant.neutral => (
        AppColors.surfaceContainer,
        AppColors.onSurfaceVariant,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(color: foreground),
          ),
        ],
      ),
    );
  }
}
