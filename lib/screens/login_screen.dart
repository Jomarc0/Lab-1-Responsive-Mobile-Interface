import 'package:flutter/material.dart';

import '../theme/theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.onLogin});

  final VoidCallback? onLogin;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_controller.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter any demo card number.')),
      );
      return;
    }

    widget.onLogin?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFCFD),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(30, 28, 30, 18),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 46,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        const SizedBox(height: 12),
                        Image.asset(
                          'assets/images/premier_logo.png',
                          width: 112,
                          height: 112,
                          fit: BoxFit.contain,
                        ),
                        const SizedBox(height: 26),
                        const Text(
                          'PREMIER TRANSPORT',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.maroon,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.6,
                          ),
                        ),
                        const SizedBox(height: 26),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 2,
                                color: AppColors.yellow.withOpacity(0.75),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18),
                              child: Text(
                                'SAFE TRAVEL FOR EVERYONE',
                                style: TextStyle(
                                  color: Color(0xFFD89A0C),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2.5,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 2,
                                color: AppColors.yellow.withOpacity(0.75),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 56),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF9FA),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFF1C9CE)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 64,
                                height: 68,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFFFF2D7),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.person_outline,
                                  color: AppColors.maroon,
                                  size: 32,
                                ),
                              ),
                              const SizedBox(width: 24),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome, Passenger',
                                      style: TextStyle(
                                        color: AppColors.maroon,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    Text(
                                      'Enter your card number to securely access your transport account.',
                                      style: TextStyle(
                                        color: Color(0xFF5F6A76),
                                        fontSize: 14,
                                        height: 1.55,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 50),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 1.5,
                                color: const Color(0xFFF0BDC4),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18),
                              child: Text(
                                'ENTER CARD NUMBER',
                                style: TextStyle(
                                  color: AppColors.maroon,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2.5,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 1.5,
                                color: const Color(0xFFF0BDC4),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 36),
                        Container(
                          height: 68,
                          padding: const EdgeInsets.symmetric(horizontal: 26),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: const Color(0xFFF0BDC4),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.credit_card,
                                color: AppColors.maroon,
                                size: 26,
                              ),
                              const SizedBox(width: 28),
                              Expanded(
                                child: TextField(
                                  controller: _controller,
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(
                                    color: AppColors.text,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: 'Enter card number',
                                    hintStyle: TextStyle(
                                      color: Color(0xFF97A2AD),
                                      fontSize: 20,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),
                        const Row(
                          children: [
                            Icon(
                              Icons.verified_user_outlined,
                              color: AppColors.maroon,
                              size: 26,
                            ),
                            SizedBox(width: 18),
                            Expanded(
                              child: Text(
                                'Find this number on your physical Premier Transit card or tag.',
                                style: TextStyle(
                                  color: Color(0xFF626C77),
                                  fontSize: 14,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 58),
                        GestureDetector(
                          onTap: _handleLogin,
                          child: Container(
                            width: double.infinity,
                            height: 64,
                            decoration: BoxDecoration(
                              color: AppColors.maroon,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.maroon.withOpacity(0.24),
                                  blurRadius: 18,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.lock_outline,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                SizedBox(width: 24),
                                Text(
                                  'LOGIN SECURELY',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        const SizedBox(height: 32),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Color(0xFFFFF2D7),
                              child: Icon(
                                Icons.verified_user_outlined,
                                color: Color(0xFF9A6514),
                                size: 26,
                              ),
                            ),
                            SizedBox(width: 18),
                            Flexible(
                              child: Text(
                                'Your data is encrypted and secure.',
                                style: TextStyle(
                                  color: Color(0xFF59636F),
                                  fontSize: 19,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.lock_outline,
                              color: Color(0xFF68717E),
                              size: 20,
                            ),
                            SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                '© 2026 Premier Transport Corp. • Encrypted Portal',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF646D78),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
