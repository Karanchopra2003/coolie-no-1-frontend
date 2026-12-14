import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

class OtpActions extends StatefulWidget {
  const OtpActions({
    super.key,
    required this.onResend,
    required this.onChangeNumber,
    this.initialSeconds = 24,
  });

  final VoidCallback onResend;
  final VoidCallback onChangeNumber;
  final int initialSeconds;

  @override
  State<OtpActions> createState() => _OtpActionsState();
}

class _OtpActionsState extends State<OtpActions> {
  late int _remainingSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.initialSeconds;
    _startCountdown();
  }

  void _startCountdown() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remainingSeconds = 0;
        });
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  void _resendOtp() {
    if (_remainingSeconds > 0) return;

    widget.onResend();

    setState(() {
      _remainingSeconds = widget.initialSeconds;
    });

    _startCountdown();
  }

  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              _remainingSeconds > 0
                  ? 'Resend available in $_formattedTime'
                  : 'Didn’t receive the code?',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.secondaryText,
              ),
            ),
            if (_remainingSeconds == 0) ...[
              const SizedBox(width: AppSpacing.sm),
              TextButton(
                onPressed: _resendOtp,
                child: Text(
                  'Resend OTP',
                  style: AppTypography.labelLarge.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ],
        ),
        TextButton(
          onPressed: widget.onChangeNumber,
          child: Text(
            'Change number',
            style: AppTypography.labelLarge.copyWith(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
