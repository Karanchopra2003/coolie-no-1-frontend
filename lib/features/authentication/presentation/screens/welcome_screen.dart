import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../widgets/welcome_header.dart';
import '../widgets/welcome_illustration.dart';
import '../widgets/welcome_trust_indicators.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.onCreateAccount,
    required this.onSignIn,
  });

  final VoidCallback onCreateAccount;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 900;

            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                      vertical: AppSpacing.lg,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const WelcomeHeader(),
                        const SizedBox(height: AppSpacing.xxl),

                        if (isDesktop)
                          _buildDesktopContent(context)
                        else
                          _buildMobileContent(context),

                        const SizedBox(height: AppSpacing.xxl),
                        _buildDisclaimer(),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMobileContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WelcomeIllustration(),
        const SizedBox(height: AppSpacing.xl),
        _buildMainContent(context),
      ],
    );
  }

  Widget _buildDesktopContent(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Expanded(flex: 5, child: WelcomeIllustration()),
        const SizedBox(width: AppSpacing.xxxl),
        Expanded(flex: 5, child: _buildMainContent(context)),
      ],
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your luggage. Our responsibility.',
          style: MediaQuery.sizeOf(context).width >= 600
              ? AppTypography.displayLarge
              : AppTypography.displayLargeMobile,
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Connect with verified station porters in seconds. '
          'Book ahead for smooth platform assistance across '
          'major Indian railway stations.',
          style: AppTypography.bodyLarge.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        const WelcomeTrustIndicators(),
        const SizedBox(height: AppSpacing.xl),
        AppButton(
          label: 'Create Passenger Account',
          onPressed: onCreateAccount,
          icon: Icons.person_add_alt_1,
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: 'Sign In to Existing Account',
          variant: AppButtonVariant.outline,
          onPressed: onSignIn,
        ),
      ],
    );
  }

  Widget _buildDisclaimer() {
    return Text(
      'Independent platform connecting passengers with station porters. '
      'Not affiliated with Indian Railways.',
      textAlign: TextAlign.center,
      style: AppTypography.bodySmall.copyWith(color: AppColors.secondaryText),
    );
  }
}
