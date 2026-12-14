import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../widgets/otp_actions.dart';
import '../widgets/otp_input.dart';
import '../widgets/registration_header.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({
    super.key,
    required this.mobileNumber,
    required this.onBack,
    required this.onVerify,
    required this.onResend,
    required this.onChangeNumber,
  });

  final String mobileNumber;
  final VoidCallback onBack;
  final ValueChanged<String> onVerify;
  final VoidCallback onResend;
  final VoidCallback onChangeNumber;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  String _otp = '';

  void _verifyOtp() {
    if (_otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the complete 6-digit OTP.')),
      );
      return;
    }

    widget.onVerify(_otp);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RegistrationHeader(onBack: widget.onBack, currentStep: 2),
                  const SizedBox(height: AppSpacing.xl),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.sms_outlined,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'Enter verification code',
                    style: AppTypography.headlineLarge.copyWith(
                      color: AppColors.onBackground,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'We sent a 6-digit OTP to +91 ${widget.mobileNumber}',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.secondaryText,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  OtpInput(
                    onChanged: (value) {
                      setState(() {
                        _otp = value;
                      });
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  OtpActions(
                    onResend: widget.onResend,
                    onChangeNumber: widget.onChangeNumber,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  AppButton(
                    label: 'Verify & Continue',
                    onPressed: _verifyOtp,
                    variant: AppButtonVariant.primary,
                    icon: Icons.arrow_forward,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Center(
                    child: Text(
                      'Never share your verification code with anyone.',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
