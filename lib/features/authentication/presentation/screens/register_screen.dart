import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../widgets/registration_form.dart';
import '../widgets/registration_header.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({
    super.key,
    required this.onBack,
    required this.onVerifyMobile,
    required this.onSignIn,
    this.onTermsTap,
    this.onPrivacyTap,
  });

  final VoidCallback onBack;
  final VoidCallback onVerifyMobile;
  final VoidCallback onSignIn;
  final VoidCallback? onTermsTap;
  final VoidCallback? onPrivacyTap;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 512),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl,
                      vertical: AppSpacing.xl,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        RegistrationHeader(
                          onBack: widget.onBack,
                          currentStep: 1,
                        ),

                        const SizedBox(height: AppSpacing.xl),

                        Text(
                          'Create passenger account',
                          style: AppTypography.headlineLarge.copyWith(
                            color: AppColors.onSurface,
                          ),
                        ),

                        const SizedBox(height: AppSpacing.xs),

                        Text(
                          'Enter your details to book verified railway '
                          'porters and track your requests.',
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),

                        const SizedBox(height: AppSpacing.lg),

                        RegistrationForm(
                          formKey: _formKey,
                          nameController: _nameController,
                          mobileController: _mobileController,
                          emailController: _emailController,
                          passwordController: _passwordController,
                          onSubmit: widget.onVerifyMobile,
                          onTermsTap: widget.onTermsTap,
                          onPrivacyTap: widget.onPrivacyTap,
                        ),

                        const SizedBox(height: AppSpacing.xl),

                        Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                'Already registered? ',
                                style: AppTypography.bodyMedium.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                ),
                              ),
                              GestureDetector(
                                onTap: widget.onSignIn,
                                child: Text(
                                  'Sign in',
                                  style: AppTypography.labelLarge.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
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
}
