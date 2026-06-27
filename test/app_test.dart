import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:mindflow_ai/core/theme/app_theme.dart';
import 'package:mindflow_ai/core/constants/string_constants.dart';
import 'package:mindflow_ai/core/constants/app_constants.dart';
import 'package:mindflow_ai/core/theme/spacing.dart';
import 'package:mindflow_ai/core/theme/radius.dart';

void main() {
  test('AppConstants should have valid values', () {
    expect(AppConstants.appName, 'MindFlow AI');
    expect(AppConstants.appVersion, '1.0.0');
    expect(AppConstants.animationDurationFast, 200);
  });

  test('StringConstants should have non-empty values', () {
    expect(StringConstants.navHome, isNotEmpty);
    expect(StringConstants.searchHint, isNotEmpty);
    expect(StringConstants.settingsTitle, isNotEmpty);
  });

  test('AppSpacing values should be positive', () {
    expect(AppSpacing.xs, greaterThan(0));
    expect(AppSpacing.lg, greaterThan(AppSpacing.sm));
    expect(AppSpacing.xxxl, greaterThan(AppSpacing.xxl));
  });

  test('AppRadius values should be positive', () {
    expect(AppRadius.sm, greaterThan(0));
    expect(AppRadius.full, greaterThan(AppRadius.xl));
  });

  testWidgets('Light theme can be created', (tester) async {
    final theme = AppTheme.lightTheme;
    expect(theme.useMaterial3, true);
    expect(theme.brightness, Brightness.light);
    expect(theme.colorScheme.primary, isNotNull);
  });

  testWidgets('Dark theme can be created', (tester) async {
    final theme = AppTheme.darkTheme;
    expect(theme.useMaterial3, true);
    expect(theme.brightness, Brightness.dark);
    expect(theme.colorScheme.primary, isNotNull);
  });

  testWidgets('Material3 navigation bar renders', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: const Center(child: Text('test')),
          bottomNavigationBar: NavigationBar(
            selectedIndex: 0,
            onDestinationSelected: (_) {},
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
            ],
          ),
        ),
      ),
    );

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Empty state widget renders', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const Scaffold(
          body: Center(
            child: Text('placeholder'),
          ),
        ),
      ),
    );

    expect(find.text('placeholder'), findsOneWidget);
  });
}
