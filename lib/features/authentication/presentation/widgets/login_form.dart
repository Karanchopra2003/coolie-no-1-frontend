import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text_field.dart';
import 'login_method_switcher.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.method,
    required this.identifierController,
    required this.passwordController,
    required this.formKey,
    required this.onSubmit,
    required this.onForgotPassword,
  });

  final LoginMethod method;
  final TextEditingController identifierController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> formKey;
  final VoidCallback onSubmit;
  final VoidCallback onForgotPassword;

  bool get isMobileOtp => method == LoginMethod.mobileOtp;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              controller: identifierController,
              label: isMobileOtp ? 'Mobile number' : 'Mobile number or email',
              hint: isMobileOtp
                  ? '+91 98765 43210'
                  : 'Enter mobile number or email',
              keyboardType: isMobileOtp
                  ? TextInputType.phone
                  : TextInputType.emailAddress,
              textInputAction: isMobileOtp
                  ? TextInputAction.done
                  : TextInputAction.next,
              prefixIcon: isMobileOtp
                  ? Icons.call_outlined
                  : Icons.person_outline,
              validator: _validateIdentifier,
            ),

            if (isMobileOtp) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                'We will send a 6-digit verification code.',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],

            if (!isMobileOtp) ...[
              const SizedBox(height: AppSpacing.lg),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Password', style: AppTypography.labelMedium),
                  TextButton(
                    onPressed: onForgotPassword,
                    child: Text(
                      'Forgot password?',
                      style: AppTypography.labelSmall.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              AppTextField(
                controller: passwordController,
                label: 'Password',
                hint: 'Enter your password',
                obscureText: true,
                textInputAction: TextInputAction.done,
                prefixIcon: Icons.lock_outline,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
              ),
            ],

            const SizedBox(height: AppSpacing.lg),

            AppButton(
              label: isMobileOtp ? 'Send OTP' : 'Sign In',
              onPressed: onSubmit,
              icon: isMobileOtp ? Icons.sms_outlined : Icons.login,
            ),
          ],
        ),
      ),
    );
  }

  String? _validateIdentifier(String? value) {
    if (value == null || value.trim().isEmpty) {
      return isMobileOtp
          ? 'Please enter your mobile number'
          : 'Please enter your mobile number or email';
    }

    final input = value.trim();

    if (isMobileOtp) {
      if (!RegExp(r'^[6-9]\d{9}$').hasMatch(input)) {
        return 'Please enter a valid 10-digit mobile number';
      }
    } else {
      final isMobile = RegExp(r'^[6-9]\d{9}$').hasMatch(input);
      final isEmail = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(input);

      if (!isMobile && !isEmail) {
        return 'Enter a valid mobile number or email';
      }
    }

    return null;
  }
}
