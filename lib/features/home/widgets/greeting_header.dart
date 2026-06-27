import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/theme/animation_durations.dart';

class GreetingHeader extends StatelessWidget {
  final String greeting;
  final String userName;

  const GreetingHeader({
    super.key,
    required this.greeting,
    this.userName = '',
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: textTheme.displaySmall?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        )
            .animate()
            .fadeIn(
              duration: AppAnimationDurations.fade,
              delay: 100.ms,
            )
            .slideX(
              begin: -0.02,
              duration: AppAnimationDurations.slide,
              delay: 100.ms,
              curve: Curves.easeOutQuad,
            ),
        if (userName.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            userName,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          )
              .animate()
              .fadeIn(
                duration: AppAnimationDurations.fade,
                delay: 150.ms,
              )
              .slideX(
                begin: -0.02,
                duration: AppAnimationDurations.slide,
                delay: 150.ms,
                curve: Curves.easeOutQuad,
              ),
        ],
      ],
    );
  }
}
