import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/spacing.dart';
import '../../core/theme/radius.dart';
import '../../core/theme/animation_durations.dart';
import '../../core/constants/string_constants.dart';
import '../../core/constants/app_constants.dart';

final _themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final themeMode = ref.watch(_themeModeProvider);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: AppSpacing.pagePadding(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.sm),

              Text(
                StringConstants.settingsTitle,
                style: textTheme.displaySmall?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              )
                  .animate()
                  .fadeIn(duration: AppAnimationDurations.fade)
                  .slideX(
                    begin: -0.02,
                    duration: AppAnimationDurations.slide,
                  ),

              const SizedBox(height: AppSpacing.xxxl),

              _buildSectionHeader(context, StringConstants.appearance),

              _buildSettingsCard(
                context,
                children: [
                  _buildThemeModeTile(context, ref, themeMode),
                  const Divider(height: 1),
                  _buildLanguageTile(context),
                ],
              ),

              const SizedBox(height: AppSpacing.xxl),

              _buildSectionHeader(context, StringConstants.about),

              _buildSettingsCard(
                context,
                children: [
                  _buildAboutTile(context),
                  const Divider(height: 1),
                  _buildPrivacyTile(context),
                  const Divider(height: 1),
                  _buildVersionTile(context),
                ],
              ),

              const SizedBox(height: AppSpacing.xxxl),

              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.psychology_rounded,
                      size: 32,
                      color: colorScheme.primary.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      AppConstants.appTagline,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.4),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.xs,
        bottom: AppSpacing.md,
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.5),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
      ),
    );
  }

  Widget _buildSettingsCard(
    BuildContext context, {
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: AppRadius.radiusLg,
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    )
        .animate()
        .fadeIn(duration: AppAnimationDurations.fade)
        .slideY(begin: 0.04, duration: AppAnimationDurations.slide);
  }

  Widget _buildThemeModeTile(
      BuildContext context, WidgetRef ref, ThemeMode themeMode) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      leading: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: AppRadius.radiusMd,
        ),
        child: Icon(
          themeMode == ThemeMode.dark
              ? Icons.dark_mode_rounded
              : themeMode == ThemeMode.light
                  ? Icons.light_mode_rounded
                  : Icons.settings_brightness_rounded,
          color: colorScheme.primary,
          size: 22,
        ),
      ),
      title: Text(
        StringConstants.darkMode,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      trailing: SegmentedButton<ThemeMode>(
        segments: const [
          ButtonSegment(
            value: ThemeMode.light,
            icon: Icon(Icons.light_mode_rounded, size: 18),
            label: Text(StringConstants.lightTheme),
          ),
          ButtonSegment(
            value: ThemeMode.system,
            icon: Icon(Icons.settings_brightness_rounded, size: 18),
            label: Text(StringConstants.systemTheme),
          ),
          ButtonSegment(
            value: ThemeMode.dark,
            icon: Icon(Icons.dark_mode_rounded, size: 18),
            label: Text(StringConstants.darkTheme),
          ),
        ],
        selected: {themeMode},
        onSelectionChanged: (selected) {
          ref.read(_themeModeProvider.notifier).state = selected.first;
        },
        style: const ButtonStyle(
          visualDensity: VisualDensity.compact,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ),
    );
  }

  Widget _buildLanguageTile(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      leading: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.tertiary.withValues(alpha: 0.1),
          borderRadius: AppRadius.radiusMd,
        ),
        child: const Icon(
          Icons.language_rounded,
          color: Color(0xFF3B82F6),
          size: 22,
        ),
      ),
      title: Text(
        StringConstants.language,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      trailing: Text(
        StringConstants.english,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.5),
            ),
      ),
      onTap: () {},
    );
  }

  Widget _buildAboutTile(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      leading: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.secondary.withValues(alpha: 0.1),
          borderRadius: AppRadius.radiusMd,
        ),
        child: const Icon(
          Icons.info_outline_rounded,
          color: Color(0xFF00D9A6),
          size: 22,
        ),
      ),
      title: Text(
        StringConstants.about,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: colorScheme.onSurface.withValues(alpha: 0.3),
        size: 22,
      ),
      onTap: () {},
    );
  }

  Widget _buildPrivacyTile(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      leading: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.error.withValues(alpha: 0.1),
          borderRadius: AppRadius.radiusMd,
        ),
        child: const Icon(
          Icons.shield_outlined,
          color: Color(0xFFEF4444),
          size: 22,
        ),
      ),
      title: Text(
        StringConstants.privacyPolicy,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: colorScheme.onSurface.withValues(alpha: 0.3),
        size: 22,
      ),
      onTap: () {},
    );
  }

  Widget _buildVersionTile(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      leading: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: AppRadius.radiusMd,
        ),
        child: const Icon(
          Icons.sell_outlined,
          color: Color(0xFF6C63FF),
          size: 22,
        ),
      ),
      title: Text(
        StringConstants.version,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      trailing: Text(
        AppConstants.appVersion,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.5),
            ),
      ),
    );
  }
}
