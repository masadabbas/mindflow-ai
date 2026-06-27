import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/spacing.dart';
import '../../core/theme/radius.dart';
import '../../core/theme/animation_durations.dart';
import '../../core/constants/string_constants.dart';

class PlaceholderScreen extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const PlaceholderScreen({
    super.key,
    required this.icon,
    this.title = StringConstants.comingSoon,
    this.message = StringConstants.comingSoonMessage,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colorScheme.primary.withValues(alpha: 0.2),
                    colorScheme.tertiary.withValues(alpha: 0.2),
                  ],
                ),
                borderRadius: AppRadius.radiusXxl,
              ),
              child: Icon(
                icon,
                size: 44,
                color: colorScheme.primary,
              ),
            )
                .animate()
                .scale(
                  begin: const Offset(0.8, 0.8),
                  duration: AppAnimationDurations.scale,
                  curve: Curves.elasticOut,
                )
                .then()
                .shimmer(
                  duration: AppAnimationDurations.slow,
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.1)
                      : Colors.white38,
                ),
            const SizedBox(height: AppSpacing.xxl),
            Text(
              title,
              style: textTheme.headlineSmall?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            )
                .animate()
                .fadeIn(duration: AppAnimationDurations.fade)
                .slideY(
                  begin: 0.1,
                  duration: AppAnimationDurations.slide,
                ),
            const SizedBox(height: AppSpacing.md),
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.5),
              ),
              textAlign: TextAlign.center,
            )
                .animate()
                .fadeIn(
                  duration: AppAnimationDurations.fade,
                  delay: 100.ms,
                )
                .slideY(
                  begin: 0.1,
                  duration: AppAnimationDurations.slide,
                  delay: 100.ms,
                ),
            const SizedBox(height: AppSpacing.xxl),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.xl,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: AppRadius.radiusFull,
              ),
              child: Text(
                StringConstants.featureInProgress,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
                .animate()
                .fadeIn(
                  duration: AppAnimationDurations.fade,
                  delay: 200.ms,
                )
                .slideY(
                  begin: 0.1,
                  duration: AppAnimationDurations.slide,
                  delay: 200.ms,
                ),
          ],
        ),
      ),
    );
  }
}
