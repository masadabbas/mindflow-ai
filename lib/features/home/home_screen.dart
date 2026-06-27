import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../core/utils/extensions.dart';
import '../../core/theme/spacing.dart';
import '../../core/theme/color_scheme.dart';
import '../../core/theme/elevation.dart';
import '../../core/theme/radius.dart';
import '../../core/theme/animation_durations.dart';
import '../../core/constants/string_constants.dart';
import '../../core/widgets/search_bar_widget.dart';
import '../../core/widgets/stat_card.dart';
import 'widgets/greeting_header.dart';
import 'widgets/quick_action_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final now = DateTime.now();
    final greeting = now.greeting;
    final dateFormatted = DateFormat('EEEE, MMMM d').format(now);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: AppSpacing.pagePadding(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.sm),

              GreetingHeader(
                greeting: greeting,
                userName: '',
              ),

              const SizedBox(height: AppSpacing.sm),

              Text(
                dateFormatted,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              )
                  .animate()
                  .fadeIn(
                    duration: AppAnimationDurations.fade,
                    delay: 180.ms,
                  ),

              const SizedBox(height: AppSpacing.xxl),

              const SearchBarWidget(
                hintText: StringConstants.searchHint,
                enabled: false,
              )
                  .animate()
                  .fadeIn(
                    duration: AppAnimationDurations.fade,
                    delay: 220.ms,
                  )
                  .slideY(
                    begin: 0.04,
                    duration: AppAnimationDurations.slide,
                    delay: 220.ms,
                  ),

              const SizedBox(height: AppSpacing.xxl),

              Text(
                'Overview',
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w600,
                ),
              )
                  .animate()
                  .fadeIn(
                    duration: AppAnimationDurations.fade,
                    delay: 260.ms,
                  ),

              const SizedBox(height: AppSpacing.md),

              _buildOverviewCards(context),

              const SizedBox(height: AppSpacing.sm),

              _buildQuickActionsSection(context),

              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
      floatingActionButton: _buildFab(context),
    );
  }

  Widget _buildOverviewCards(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;

        if (isWide) {
          return const Row(
            children: [
              Expanded(
                child: StatCard(
                  title: StringConstants.tasksPending,
                  value: '3',
                  icon: Icons.check_circle_outline_rounded,
                  color: AppColors.cardTasks,
                  animationIndex: 0,
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: StatCard(
                  title: StringConstants.eventsScheduled,
                  value: '2',
                  icon: Icons.event_rounded,
                  color: AppColors.cardEvents,
                  animationIndex: 1,
                ),
              ),
            ],
          );
        }

        return const Column(
          children: [
            StatCard(
              title: StringConstants.tasksPending,
              value: '3',
              icon: Icons.check_circle_outline_rounded,
              color: AppColors.cardTasks,
              animationIndex: 0,
            ),
            SizedBox(height: AppSpacing.md),
            StatCard(
              title: StringConstants.eventsScheduled,
              value: '2',
              icon: Icons.event_rounded,
              color: AppColors.cardEvents,
              animationIndex: 1,
            ),
          ],
        );
      },
    );
  }

  Widget _buildQuickActionsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.6),
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.md),

        _buildQuickActionCards(context),
      ],
    );
  }

  Widget _buildQuickActionCards(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;

        if (isWide) {
          return const Row(
            children: [
              Expanded(
                child: QuickActionCard(
                  title: StringConstants.tasksDue,
                  value: '5',
                  icon: Icons.task_alt_rounded,
                  color: AppColors.cardTasks,
                  animationIndex: 0,
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: QuickActionCard(
                  title: StringConstants.eventsScheduled,
                  value: '2',
                  icon: Icons.event_rounded,
                  color: AppColors.cardEvents,
                  animationIndex: 1,
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: QuickActionCard(
                  title: StringConstants.shoppingItemsCount,
                  value: '7',
                  icon: Icons.shopping_cart_rounded,
                  color: AppColors.cardShopping,
                  animationIndex: 2,
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: QuickActionCard(
                  title: StringConstants.voiceNotesCount,
                  value: '12',
                  icon: Icons.mic_rounded,
                  color: AppColors.cardVoice,
                  animationIndex: 3,
                ),
              ),
            ],
          );
        }

        return const Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: QuickActionCard(
                    title: StringConstants.tasksDue,
                    value: '5',
                    icon: Icons.task_alt_rounded,
                    color: AppColors.cardTasks,
                    animationIndex: 0,
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: QuickActionCard(
                    title: StringConstants.eventsScheduled,
                    value: '2',
                    icon: Icons.event_rounded,
                    color: AppColors.cardEvents,
                    animationIndex: 1,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: QuickActionCard(
                    title: StringConstants.shoppingItemsCount,
                    value: '7',
                    icon: Icons.shopping_cart_rounded,
                    color: AppColors.cardShopping,
                    animationIndex: 2,
                  ),
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: QuickActionCard(
                    title: StringConstants.voiceNotesCount,
                    value: '12',
                    icon: Icons.mic_rounded,
                    color: AppColors.cardVoice,
                    animationIndex: 3,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildFab(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FloatingActionButton.extended(
      onPressed: () {},
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: AppElevation.medium,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.radiusMd,
      ),
      icon: const Icon(Icons.add_rounded),
      label: const Text('New Note'),
    )
        .animate()
        .fadeIn(
          duration: AppAnimationDurations.fab,
          delay: 500.ms,
        )
        .scale(
          begin: const Offset(0.8, 0.8),
          duration: AppAnimationDurations.fab,
          delay: 500.ms,
          curve: Curves.elasticOut,
        );
  }
}
