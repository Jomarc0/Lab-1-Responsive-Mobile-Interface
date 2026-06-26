import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';
import 'screens/landing_screen.dart';
import 'screens/login_screen.dart';
import 'screens/totp_setup_screen.dart';
import 'screens/totp_verify_screen.dart';
import 'theme/theme.dart';

void main() => runApp(const PremierTransitApp());

class PremierTransitApp extends StatelessWidget {
  const PremierTransitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Premier Transport',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        final width = MediaQuery.sizeOf(context).width;
        final textScale = width < 380 ? 0.76 : 0.84;
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child ?? const SizedBox.shrink(),
        );
      },
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.maroon),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (ctx) =>
            LandingScreen(onSignIn: () => Navigator.pushNamed(ctx, '/login')),
        '/login': (ctx) => LoginScreen(
              onLogin: () => Navigator.pushNamed(ctx, '/totp-verify'),
            ),
        '/totp-setup': (ctx) => TotpSetupScreen(
              onVerified: () => Navigator.pushNamedAndRemoveUntil(
                ctx,
                '/dashboard',
                (_) => false,
              ),
            ),
        '/totp-verify': (ctx) => TotpVerifyScreen(
              onVerified: () => Navigator.pushNamedAndRemoveUntil(
                ctx,
                '/dashboard',
                (_) => false,
              ),
              onBack: () => Navigator.pushReplacementNamed(ctx, '/login'),
            ),
        '/dashboard': (ctx) => DashboardScreen(
              onLogout: () =>
                  Navigator.pushNamedAndRemoveUntil(ctx, '/', (_) => false),
            ),
      },
    );
  }
}
