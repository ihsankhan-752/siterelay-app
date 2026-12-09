import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:siterelay/constants/app_routes.dart';
import 'package:siterelay/main.dart';
import 'package:siterelay/utils/validators.dart';

void main() {
  void setMobileViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  group('Validators', () {
    test('validates work email format', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('not-an-email'), isNotNull);
      expect(Validators.email('alex@cloudscale.io'), isNull);
    });

    test('validates password length and confirmation match', () {
      expect(Validators.password('12345'), isNotNull);
      expect(Validators.password('RelayOps#2024'), isNull);
      expect(Validators.confirmPassword('different', 'RelayOps#2024'), isNotNull);
      expect(Validators.confirmPassword('RelayOps#2024', 'RelayOps#2024'), isNull);
    });

    test('evaluates password strength levels accurately', () {
      expect(Validators.evaluatePasswordStrength('').score, 0);
      expect(Validators.evaluatePasswordStrength('abc').score, 1);
      expect(Validators.evaluatePasswordStrength('RelayOps#2024').score, 4);
      expect(Validators.evaluatePasswordStrength('RelayOps#2024').label, 'Strong');
    });
  });

  group('Module 1 Auth & Onboarding Navigation', () {
    testWidgets('Splash screen renders brand telemetry and navigates to Welcome', (
      WidgetTester tester,
    ) async {
      setMobileViewport(tester);
      await tester.pumpWidget(const SiteRelayApp(initialRoute: AppRoutes.splash));
      expect(find.text('SiteRelay'), findsOneWidget);
      expect(find.text('SYNCHRONIZING MESH'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 2450));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();

      expect(find.text('Manage Work.\nAchieve More.'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
    });

    testWidgets('Welcome navigates to Onboarding and Login', (
      WidgetTester tester,
    ) async {
      setMobileViewport(tester);
      await tester.pumpWidget(
        const SiteRelayApp(initialRoute: AppRoutes.welcome),
      );

      await tester.ensureVisible(find.text('Get Started'));
      await tester.tap(find.text('Get Started'));
      await tester.pumpAndSettle();
      expect(find.text('Everything Your Team Needs.'), findsOneWidget);

      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome Back'), findsOneWidget);
    });

    testWidgets('Login validates empty fields and signs in with mock auth', (
      WidgetTester tester,
    ) async {
      setMobileViewport(tester);
      await tester.pumpWidget(const SiteRelayApp(initialRoute: AppRoutes.login));

      await tester.enterText(find.byType(TextFormField).first, 'invalid');
      await tester.ensureVisible(find.text('Sign In'));
      await tester.tap(find.text('Sign In'));
      await tester.pump();

      expect(find.text('Enter a valid work email address'), findsOneWidget);

      await tester.enterText(
        find.byType(TextFormField).first,
        'alex.morgan@cloudscale.io',
      );
      await tester.ensureVisible(find.text('Sign In'));
      await tester.tap(find.text('Sign In'));
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();

      expect(find.text('Good morning, Alex ✨'), findsOneWidget);
    });

    testWidgets('Registration validates fields and navigates to Login', (
      WidgetTester tester,
    ) async {
      setMobileViewport(tester);
      await tester.pumpWidget(
        const SiteRelayApp(initialRoute: AppRoutes.register),
      );

      expect(find.text('Create Your Account'), findsOneWidget);
      await tester.ensureVisible(find.text('Create Account'));
      await tester.tap(find.text('Create Account'));
      await tester.pump();

      expect(find.text('Full name is required'), findsOneWidget);
      expect(find.text('Work email is required'), findsOneWidget);

      await tester.ensureVisible(find.text('Sign In'));
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Welcome Back'), findsOneWidget);
    });
  });
}
