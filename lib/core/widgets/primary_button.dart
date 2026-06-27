import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/spacing.dart';
import '../theme/radius.dart';
import '../theme/elevation.dart';
import '../theme/animation_durations.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool isOutlined;
  final bool isFullWidth;
  final double? width;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isOutlined = false,
    this.isFullWidth = false,
    this.width,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme.labelLarge;

    final button = SizedBox(
      width: isFullWidth ? double.infinity : width,
      height: 52,
      child: isOutlined
          ? OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              style: OutlinedButton.styleFrom(
                padding: AppSpacing.paddingHorizontalXl,
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.radiusMd,
                ),
                side: BorderSide(
                  color: backgroundColor ?? colorScheme.primary,
                  width: 1.5,
                ),
                foregroundColor: foregroundColor ?? colorScheme.primary,
                elevation: AppElevation.none,
              ),
              child: _buildChild(textStyle, colorScheme),
            )
          : ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                padding: AppSpacing.paddingHorizontalXl,
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.radiusMd,
                ),
                backgroundColor: backgroundColor ?? colorScheme.primary,
                foregroundColor:
                    foregroundColor ?? colorScheme.onPrimary,
                elevation: AppElevation.small,
                shadowColor: (backgroundColor ?? colorScheme.primary)
                    .withValues(alpha: 0.3),
              ),
              child: _buildChild(textStyle, colorScheme),
            ),
    );

    return button.animate(target: isLoading ? 1 : 0).shimmer(
          duration: AppAnimationDurations.slow,
          color: Colors.white24,
          size: 0.3,
        );
  }

  Widget _buildChild(TextStyle? textStyle, ColorScheme colorScheme) {
    if (isLoading) {
      return SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: isOutlined ? colorScheme.primary : colorScheme.onPrimary,
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: AppSpacing.sm),
          Text(label, style: textStyle),
        ],
      );
    }

    return Text(label, style: textStyle);
  }
}
