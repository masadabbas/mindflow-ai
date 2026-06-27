import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/radius.dart';
import '../theme/elevation.dart';
import '../theme/animation_durations.dart';

class AnimatedCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? elevation;
  final Color? color;
  final BorderRadiusGeometry? borderRadius;
  final VoidCallback? onTap;
  final int animationIndex;

  const AnimatedCard({
    super.key,
    required this.child,
    this.padding,
    this.elevation,
    this.color,
    this.borderRadius,
    this.onTap,
    this.animationIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedRadius = (borderRadius ?? AppRadius.radiusLg) as BorderRadius;
    final card = Material(
      color: color ?? Theme.of(context).colorScheme.surface,
      borderRadius: resolvedRadius,
      elevation: elevation ?? AppElevation.small,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: resolvedRadius,
        child: Padding(
          padding: padding ??
              const EdgeInsets.all(16),
          child: child,
        ),
      ),
    );

    return card
        .animate()
        .fadeIn(
          duration: AppAnimationDurations.card,
          delay: (animationIndex * 100).ms,
        )
        .slideX(
          begin: 0.05,
          duration: AppAnimationDurations.card,
          delay: (animationIndex * 100).ms,
          curve: Curves.easeOutQuad,
        );
  }
}
