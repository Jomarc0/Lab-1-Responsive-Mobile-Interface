import 'package:flutter/material.dart';

import '../theme/theme.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key, this.onSignIn});

  final VoidCallback? onSignIn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF280307),
      body: Stack(
        children: [
          const _LandingBackground(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(30, 28, 30, 28),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 56,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            const SizedBox(height: 22),
                            Image.asset(
                              'assets/images/premier_logo.png',
                              width: 132,
                              height: 132,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(height: 30),
                            const Text(
                              'PREMIER',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const Text(
                              'TRANSPORT',
                              style: TextStyle(
                                color: AppColors.yellow,
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 28),
                            const _DividerBadge(),
                            const SizedBox(height: 22),
                            const Text(
                              'SAFE TRAVEL FOR EVERYONE',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 3,
                              ),
                            ),
                            const SizedBox(height: 40),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 22,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFB2142C),
                                borderRadius: BorderRadius.circular(36),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.22),
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.verified_user_outlined,
                                    color: AppColors.yellow,
                                    size: 32,
                                  ),
                                  SizedBox(width: 20),
                                  Flexible(
                                    child: Text(
                                      'RFID SMART FARE SYSTEM',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 72),
                            const _BusMark(),
                          ],
                        ),
                        Column(
                          children: [
                            GestureDetector(
                              onTap: onSignIn,
                              child: Container(
                                width: double.infinity,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: AppColors.yellow,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: const Color(0xFFFFE58A),
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.yellow.withOpacity(0.28),
                                      blurRadius: 20,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.login,
                                      color: Color(0xFF7A0912),
                                      size: 26,
                                    ),
                                    SizedBox(width: 28),
                                    Text(
                                      'SIGN IN',
                                      style: TextStyle(
                                        color: Color(0xFF7A0912),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 44),
                            const _DividerBadge(faded: true),
                            const SizedBox(height: 26),
                            Text(
                              '© 2026 PREMIER TRANSPORT CORP.',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.72),
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 2,
                              ),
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
        ],
      ),
    );
  }
}

class _LandingBackground extends StatelessWidget {
  const _LandingBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 80,
          left: -80,
          right: -80,
          child: Container(
            height: 360,
            decoration: BoxDecoration(
              color: const Color(0xFF9D1722).withOpacity(0.56),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          left: -120,
          top: 180,
          child: Container(
            width: 280,
            height: 280,
            decoration: const BoxDecoration(
              color: Color(0xFF150104),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          right: -130,
          top: 190,
          child: Container(
            width: 300,
            height: 300,
            decoration: const BoxDecoration(
              color: Color(0xFF130104),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          left: 38,
          bottom: 274,
          child: Icon(
            Icons.location_on,
            color: AppColors.yellow.withOpacity(0.95),
            size: 54,
          ),
        ),
        Positioned(
          right: 82,
          top: 250,
          child: Icon(
            Icons.location_on,
            color: AppColors.yellow.withOpacity(0.9),
            size: 52,
          ),
        ),
        Positioned(
          right: -30,
          bottom: 80,
          child: Icon(
            Icons.waves,
            color: AppColors.yellow.withOpacity(0.14),
            size: 340,
          ),
        ),
      ],
    );
  }
}

class _DividerBadge extends StatelessWidget {
  const _DividerBadge({this.faded = false});

  final bool faded;

  @override
  Widget build(BuildContext context) {
    final color = faded ? Colors.white.withOpacity(0.38) : AppColors.yellow;
    return Row(
      children: [
        Expanded(child: Container(height: 2, color: color.withOpacity(0.7))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: Icon(Icons.verified_user_outlined, color: color, size: 30),
        ),
        Expanded(child: Container(height: 2, color: color.withOpacity(0.7))),
      ],
    );
  }
}

class _BusMark extends StatelessWidget {
  const _BusMark();

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.65,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 255,
            height: 88,
            decoration: BoxDecoration(
              color: const Color(0xFF9D1822),
              borderRadius: BorderRadius.circular(26),
              boxShadow: [
                BoxShadow(
                  color: AppColors.maroon.withOpacity(0.34),
                  blurRadius: 24,
                ),
              ],
            ),
          ),
          const Icon(Icons.directions_bus, color: Color(0xFF5D0B11), size: 164),
        ],
      ),
    );
  }
}
