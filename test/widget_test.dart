import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';
import 'package:flutter_application_1/screens/dashboard_screen.dart';

void main() {
  testWidgets('renders the Premier static UI prototype on mobile', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const PremierTransitApp());

    expect(find.text('PREMIER'), findsOneWidget);
    expect(find.text('TRANSPORT'), findsOneWidget);
    expect(find.text('SIGN IN'), findsOneWidget);

    await tester.ensureVisible(find.text('SIGN IN'));
    await tester.tap(find.text('SIGN IN'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText).first, '7890');
    await tester.ensureVisible(find.text('LOGIN SECURELY'));
    await tester.tap(find.text('LOGIN SECURELY'));
    await tester.pumpAndSettle();

    expect(find.text('Verify Your Identity'), findsOneWidget);
    await tester.enterText(find.byType(EditableText).first, '123456');
    await tester.pump();
    await tester.ensureVisible(find.text('VERIFY & LOGIN'));
    await tester.tap(find.text('VERIFY & LOGIN'));
    await tester.pumpAndSettle();

    expect(find.text('AVAILABLE BALANCE'), findsOneWidget);
    expect(find.text('PHP 880.00'), findsOneWidget);
  });

  testWidgets('uses bottom navigation on mobile dashboard', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: DashboardScreen()));

    expect(find.byIcon(Icons.menu), findsNothing);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Wallet'), findsOneWidget);
    expect(find.text('Welcome back, Passenger'), findsNothing);
  });

  testWidgets('uses expanded header on tablet dashboard', (tester) async {
    tester.view.physicalSize = const Size(720, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: DashboardScreen()));

    expect(find.byIcon(Icons.menu), findsNothing);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);
    expect(find.text('Welcome back, Passenger'), findsOneWidget);
  });
}
