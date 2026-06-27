import 'package:flutter/material.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'color_scheme.dart';
import 'typography.dart';
import 'radius.dart';
import 'elevation.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return FlexThemeData.light(
      scheme: FlexScheme.custom,
      colors: const FlexSchemeColor(
        primary: AppColors.primary,
        primaryContainer: AppColors.primaryLight,
        secondary: AppColors.secondary,
        secondaryContainer: AppColors.secondaryLight,
        tertiary: AppColors.info,
        tertiaryContainer: Color(0xFFBBDEFB),
        appBarColor: AppColors.primary,
        error: AppColors.error,
      ),
      surfaceMode: FlexSurfaceMode.level,
      blendLevel: 20,
      appBarStyle: FlexAppBarStyle.primary,
      tabBarStyle: FlexTabBarStyle.forBackground,
      lightIsWhite: true,
      useMaterial3: true,
      textTheme: AppTypography.textTheme,
      primaryTextTheme: AppTypography.textTheme,
      fontFamily: null,
      subThemesData: const FlexSubThemesData(
        blendOnLevel: 20,
        blendOnColors: false,
        useMaterial3Typography: true,
        useM2StyleDividerInM3: true,
        alignedDropdown: true,
        useInputDecoratorThemeInDialogs: true,
        cardRadius: AppRadius.lg,
        cardElevation: AppElevation.small,
        popupMenuRadius: AppRadius.md,
        bottomNavigationBarElevation: AppElevation.large,
        bottomNavigationBarOpacity: 0.95,
        navigationBarSelectedIconSize: 24,
        navigationBarUnselectedIconSize: 22,
        navigationBarHeight: 72,
        navigationBarLabelBehavior:
            NavigationDestinationLabelBehavior.alwaysShow,
        inputDecoratorRadius: AppRadius.md,
        fabRadius: AppRadius.xl,
        dialogRadius: AppRadius.lg,
        appBarScrolledUnderElevation: AppElevation.small,
        drawerRadius: AppRadius.lg,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  static ThemeData get darkTheme {
    return FlexThemeData.dark(
      scheme: FlexScheme.custom,
      colors: const FlexSchemeColor(
        primary: AppColors.primaryLight,
        primaryContainer: AppColors.primaryDark,
        secondary: AppColors.secondaryLight,
        secondaryContainer: AppColors.secondaryDark,
        tertiary: AppColors.info,
        tertiaryContainer: Color(0xFF1565C0),
        appBarColor: AppColors.primaryLight,
        error: AppColors.error,
      ),
      surfaceMode: FlexSurfaceMode.level,
      blendLevel: 30,
      appBarStyle: FlexAppBarStyle.primary,
      tabBarStyle: FlexTabBarStyle.forBackground,
      darkIsTrueBlack: false,
      useMaterial3: true,
      textTheme: AppTypography.textTheme,
      primaryTextTheme: AppTypography.textTheme,
      fontFamily: null,
      subThemesData: const FlexSubThemesData(
        blendOnLevel: 30,
        blendOnColors: false,
        useMaterial3Typography: true,
        useM2StyleDividerInM3: true,
        alignedDropdown: true,
        useInputDecoratorThemeInDialogs: true,
        cardRadius: AppRadius.lg,
        cardElevation: AppElevation.medium,
        popupMenuRadius: AppRadius.md,
        bottomNavigationBarElevation: AppElevation.extraLarge,
        bottomNavigationBarOpacity: 0.95,
        navigationBarSelectedIconSize: 24,
        navigationBarUnselectedIconSize: 22,
        navigationBarHeight: 72,
        navigationBarLabelBehavior:
            NavigationDestinationLabelBehavior.alwaysShow,
        inputDecoratorRadius: AppRadius.md,
        fabRadius: AppRadius.xl,
        dialogRadius: AppRadius.lg,
        appBarScrolledUnderElevation: AppElevation.small,
        drawerRadius: AppRadius.lg,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
