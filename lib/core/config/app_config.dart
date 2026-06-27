class AppConfig {
  AppConfig._();

  static bool get isInDebugMode {
    bool inDebug = false;
    assert(inDebug = true);
    return inDebug;
  }

  static bool get isReleaseMode => !isInDebugMode;

  static const bool enableDynamicColor = true;
  static const bool enableHeroAnimations = true;
  static const bool enableDarkMode = true;
}
