import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Level Rewards — Achievement feature. Not a Figma frame; design-system-
/// consistent. Lists the reward tier claimed/current/locked at each level.
class LevelRewardsScreen extends StatelessWidget {
  const LevelRewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'Level Rewards',
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            onLeading: () => Navigator.of(context).maybePop(),
            trailingIcon: LucideIcons.info,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: Column(
                children: [
                  for (int i = 0; i < state.levelRewards.length; i++) ...[
                    _rewardRow(state.levelRewards[i]),
                    if (i < state.levelRewards.length - 1)
                      const SizedBox(height: PoppaSpacing.s4),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _rewardRow(LevelReward r) {
    final current = r.status == LevelRewardStatus.current;
    final locked = r.status == LevelRewardStatus.locked;
    return Container(
      padding: const EdgeInsets.all(PoppaSpacing.s12),
      decoration: BoxDecoration(
        color: current ? PoppaColors.surfaceBrandTransparent10pct : null,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        border: current
            ? Border.all(color: PoppaColors.borderBrandDefault, width: 1)
            : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 52,
            child: Text('Lv. ${r.level}',
                style: PoppaTypography.bodyMdBold
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ),
          const SizedBox(width: PoppaSpacing.s8),
          _statusCircle(r.status),
          const SizedBox(width: PoppaSpacing.s12),
          Expanded(
            child: Text(r.title,
                style: PoppaTypography.bodyMdMedium.copyWith(
                    color: locked
                        ? PoppaColors.textDisabledDefault
                        : PoppaColors.textPrimaryDefault)),
          ),
          const SizedBox(width: PoppaSpacing.s8),
          Text('+${r.xp} XP',
              style: PoppaTypography.bodySmBold
                  .copyWith(color: PoppaColors.textBrandDefault)),
        ],
      ),
    );
  }

  Widget _statusCircle(LevelRewardStatus status) {
    switch (status) {
      case LevelRewardStatus.claimed:
        return Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: PoppaColors.surfaceSuccessSubtle,
            shape: BoxShape.circle,
          ),
          child: const Icon(LucideIcons.check, size: 16, color: PoppaColors.iconSuccessDefault),
        );
      case LevelRewardStatus.current:
        return Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: PoppaColors.surfaceMainPrimary,
            shape: BoxShape.circle,
            border: Border.all(color: PoppaColors.borderBrandDefault, width: 1),
          ),
        );
      case LevelRewardStatus.locked:
        return Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: PoppaColors.surfaceMainSecondary,
            shape: BoxShape.circle,
          ),
          child: const Icon(LucideIcons.lock, size: 14, color: PoppaColors.iconDisabledDefault),
        );
    }
  }
}
