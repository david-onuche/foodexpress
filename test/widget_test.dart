// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:foodexpress/auth/welcome_screen.dart';
import 'package:foodexpress/auth/sign_in_screen.dart';
import 'package:foodexpress/auth/sign_up_screen.dart';
import 'package:foodexpress/common_widgets/bottom_nav.dart';
import 'package:foodexpress/service/cart_service.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('WelcomeScreen renders Get started button', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: WelcomeScreen()));

    expect(find.text('Get started'), findsOneWidget);
  });

  testWidgets('Demo sign-up validates fields and opens sign-in', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignUpScreen()));
    await tester.tap(find.text('Sign Up'));
    await tester.pump();
    expect(find.text('Please enter email....'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'demo@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'demo');
    await tester.enterText(find.byType(TextFormField).at(2), 'demo');
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    expect(find.byType(SignInScreen), findsOneWidget);
    expect(find.text('Demo only: no account is required or verified.'), findsOneWidget);
  });

  testWidgets('Demo sign-in opens the app without a backend', (tester) async {
    tester.view.physicalSize = const Size(450, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => CartService(),
        child: const MaterialApp(home: SignInScreen()),
      ),
    );
    await tester.enterText(find.byType(TextFormField).at(0), 'demo@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'demo');
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();
    expect(find.byType(BottomNav), findsOneWidget);
  });
}
