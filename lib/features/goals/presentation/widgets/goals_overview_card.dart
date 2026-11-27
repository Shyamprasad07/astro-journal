import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_motion.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../domain/entities/goal.dart';
import '../cubit/goals_cubit.dart';
import 'create_goal_sheet.dart';

/// Goal card from the Home design. Shows the first-time empty state or the
/// goals the user has created, and opens the create-goal sheet.
class GoalsOverviewCard extends StatelessWidget {
  const GoalsOverviewCard({super.key});

  static const double _designWidth = 351;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GoalsCubit, GoalsState>(
      buildWhen: (previous, current) =>
          previous.goals != current.goals || previous.status != current.status,
      builder: (context, state) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final k = constraints.maxWidth / _designWidth;
            return Container(
              clipBehavior: Clip.antiAlias,
              constraints: const BoxConstraints(minHeight: 176),
              decoration: BoxDecoration(
                borderRadius: AppRadius.card,
                border: Border.all(
                  color: AppColors.grey250.withValues(alpha: 0.92),
                ),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.secondary50, AppColors.cream300],
                  stops: [0.0226, 1],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: -28 * k,
                    top: 10 * k,
                    width: 475 * k,
                    height: 227.5 * k,
                    child: const ExcludeSemantics(
                      child: AppSvg(AppAssets.goalMountains, fit: BoxFit.fill),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: AppMotion.resolve(context, AppMotion.medium),
                    switchInCurve: AppMotion.standard,
                    child: state.goals.isEmpty
                        ? _EmptyGoals(
                            key: const ValueKey('empty'),
                            loading: state.status.isLoading,
                          )
                        : _GoalList(
                            key: const ValueKey('list'),
                            goals: state.goals,
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _EmptyGoals extends StatelessWidget {
  const _EmptyGoals({super.key, required this.loading});

  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(21, 22, 21, 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('No Goals Yet', style: AppTextStyles.cardTitle),
          const SizedBox(height: 12),
          const SizedBox(
            width: 168,
            child: Text(
              'Let your intentions guide your journey.',
              style: AppTextStyles.body,
            ),
          ),
          const SizedBox(height: 26),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 271),
              child: AppButton(
                label: 'Create Your Goal',
                variant: AppButtonVariant.outlined,
                height: 35,
                icon: const AppSvg(
                  AppAssets.iconPlusWhite,
                  width: 11.5,
                  height: 11.5,
                ),
                onPressed: loading ? null : () => showCreateGoalSheet(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalList extends StatelessWidget {
  const _GoalList({super.key, required this.goals});

  final List<Goal> goals;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(21, 22, 21, 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            goals.length == 1 ? 'Your Goal' : 'Your Goals',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: 10),
          for (final goal in goals.take(3)) _GoalRow(goal: goal),
          if (goals.length > 3)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                '+${goals.length - 3} more',
                style: AppTextStyles.bodySmallMedium,
              ),
            ),
          const SizedBox(height: 16),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 271),
              child: AppButton(
                label: 'Add Another Goal',
                variant: AppButtonVariant.outlined,
                height: 35,
                icon: const AppSvg(
                  AppAssets.iconPlusWhite,
                  width: 11.5,
                  height: 11.5,
                ),
                onPressed: () => showCreateGoalSheet(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalRow extends StatelessWidget {
  const _GoalRow({required this.goal});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.flag_rounded, size: 16, color: AppColors.teal700),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  goal.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.inkDeep,
                  ),
                ),
                if (goal.note != null)
                  Text(
                    goal.note!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
