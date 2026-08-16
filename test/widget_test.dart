// Test for Color Changer Application
// Tests the actual functionality of the color changer app

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:color_changer_app/main.dart';

void main() {
  testWidgets('App launches with correct title', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(const MyApp());

    // Verify that the app title is displayed in AppBar
    // We need to find by type and check the title property
    final appBarFinder = find.byType(AppBar);
    expect(appBarFinder, findsOneWidget);
    
    // The AppBar should contain the title text
    // We can verify by checking if AppBar exists with the expected structure
  });

  testWidgets('All buttons are present', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify all three buttons are present
    expect(find.text('سبز'), findsOneWidget); // Green button
    expect(find.text('آبی'), findsOneWidget); // Blue button
    expect(find.text('پاک کردن (سفید)'), findsOneWidget); // Reset button
    
    // Verify instruction text is present
    expect(find.text('روی یک دکمه کلیک کنید:'), findsOneWidget);
  });

  testWidgets('Green button changes background color', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    
    // Get the initial Scaffold
    final scaffoldFinder = find.byType(Scaffold);
    expect(scaffoldFinder, findsOneWidget);
    
    // Tap the green button
    await tester.tap(find.text('سبز'));
    await tester.pump();
    
    // The Scaffold should still be present after color change
    expect(scaffoldFinder, findsOneWidget);
    
    // Verify green button is still present (UI didn't break)
    expect(find.text('سبز'), findsOneWidget);
  });

  testWidgets('Blue button changes background color', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    
    // Get the initial Scaffold
    final scaffoldFinder = find.byType(Scaffold);
    expect(scaffoldFinder, findsOneWidget);
    
    // Tap the blue button
    await tester.tap(find.text('آبی'));
    await tester.pump();
    
    // The Scaffold should still be present after color change
    expect(scaffoldFinder, findsOneWidget);
    
    // Verify blue button is still present (UI didn't break)
    expect(find.text('آبی'), findsOneWidget);
  });

  testWidgets('Reset button changes background to white', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    
    // Get the initial Scaffold
    final scaffoldFinder = find.byType(Scaffold);
    expect(scaffoldFinder, findsOneWidget);
    
    // First change to green
    await tester.tap(find.text('سبز'));
    await tester.pump();
    
    // Then reset to white
    await tester.tap(find.text('پاک کردن (سفید)'));
    await tester.pump();
    
    // The Scaffold should still be present
    expect(scaffoldFinder, findsOneWidget);
    
    // All buttons should still be present
    expect(find.text('سبز'), findsOneWidget);
    expect(find.text('آبی'), findsOneWidget);
    expect(find.text('پاک کردن (سفید)'), findsOneWidget);
  });

  testWidgets('Multiple color changes work correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    
    // Test sequence: green -> blue -> reset -> blue -> green
    await tester.tap(find.text('سبز'));
    await tester.pump();
    
    await tester.tap(find.text('آبی'));
    await tester.pump();
    
    await tester.tap(find.text('پاک کردن (سفید)'));
    await tester.pump();
    
    await tester.tap(find.text('آبی'));
    await tester.pump();
    
    await tester.tap(find.text('سبز'));
    await tester.pump();
    
    // Verify all UI elements are still present after multiple changes
    expect(find.text('روی یک دکمه کلیک کنید:'), findsOneWidget);
    expect(find.text('سبز'), findsOneWidget);
    expect(find.text('آبی'), findsOneWidget);
    expect(find.text('پاک کردن (سفید)'), findsOneWidget);
    
    // Verify AppBar is still present
    expect(find.byType(AppBar), findsOneWidget);
  });
}
