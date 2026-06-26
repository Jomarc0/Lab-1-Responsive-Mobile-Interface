import 'package:flutter/material.dart';

import '../theme/theme.dart';
import '../widgets/app_button.dart';

class TotpSetupScreen extends StatefulWidget {
  const TotpSetupScreen({super.key, this.onVerified});

  final VoidCallback? onVerified;

  @override
  State<TotpSetupScreen> createState() => _TotpSetupScreenState();
}

class _TotpSetupScreenState extends State<TotpSetupScreen> {
  final _codeController = TextEditingController(text: '123456');
  bool _verifying = false;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _handleVerify() {
    if (_codeController.text.trim().length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter any 6-digit demo code.')),
      );
      return;
    }

    setState(() => _verifying = true);
    setState(() => _verifying = false);
    widget.onVerified?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18).copyWith(top: 48, bottom: 36),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: appShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 68,
                        height: 68,
                        decoration: const BoxDecoration(
                          color: AppColors.maroon,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.lock_outline,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Two-Factor Setup Preview',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.maroon,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This static screen shows how setup would look in the final app.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.muted, fontSize: 13),
                    ),
                    const SizedBox(height: 20),
                    _StepCard(
                      child: const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Step 1: ',
                              style: TextStyle(
                                color: AppColors.maroon,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            TextSpan(
                              text: 'Open your authenticator app.',
                              style: TextStyle(
                                color: Color(0xFF392D33),
                                fontSize: 13,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _StepCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Step 2: ',
                                  style: TextStyle(
                                    color: AppColors.maroon,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                TextSpan(
                                  text: 'Scan the preview QR code.',
                                  style: TextStyle(
                                    color: Color(0xFF392D33),
                                    fontSize: 13,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          Center(
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: const Column(
                                children: [
                                  Icon(
                                    Icons.qr_code,
                                    size: 205,
                                    color: AppColors.text,
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Static QR preview',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.muted,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Can't scan? Use this demo key:",
                            style: TextStyle(
                              color: Color(0xFF392D33),
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(height: 8),
                          SelectableText(
                            'JBSW Y3DP EHPK 3PXP',
                            style: TextStyle(
                              color: AppColors.text,
                              backgroundColor: AppColors.soft,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Step 3: ',
                            style: TextStyle(
                              color: AppColors.maroon,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          TextSpan(
                            text: 'Enter any 6-digit demo code.',
                            style: TextStyle(
                              color: Color(0xFF392D33),
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _codeController,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.maroon,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 9,
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        hintText: '123456',
                        hintStyle: const TextStyle(color: Color(0xFFE2A8AD)),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.border,
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.maroon,
                            width: 2,
                          ),
                        ),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 18),
                    AppButton(
                      label: 'Open Dashboard',
                      loading: _verifying,
                      disabled: _codeController.text.trim().length != 6,
                      onPressed: _handleVerify,
                    ),
                    const SizedBox(height: 8),
                    AppButton(
                      label: 'Back to Login',
                      variant: ButtonVariant.ghost,
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.maroon,
                        size: 16,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAE7E9),
        border: const Border(
          left: BorderSide(color: AppColors.maroon, width: 4),
        ),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
      child: child,
    );
  }
}
