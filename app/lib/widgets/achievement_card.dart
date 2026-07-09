import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../app/app_state.dart';

/// Achievement summary card shown on Profile, between the WOLF banner and the
/// posts/activity tab bar. Not a Figma frame — design-system-consistent.
/// Presentation widget: reads live values from [PoppaScope.of] and reports
/// taps via callbacks so [ProfileScreen] owns all navigation.
class AchievementCard extends StatelessWidget {
  const AchievementCard({
    super.key,
    this.onSeeAll,
    this.onRewards,
    this.onStreak,
    this.onTotalXp,
    this.onBadges,
    this.onWeeklyQuest,
    this.onCheckIn,
  });

  final VoidCallback? onSeeAll;
  final VoidCallback? onRewards;
  final VoidCallback? onStreak;
  final VoidCallback? onTotalXp;
  final VoidCallback? onBadges;
  final VoidCallback? onWeeklyQuest;
  final VoidCallback? onCheckIn;

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    final progress =
        state.xpForNext == 0 ? 0.0 : state.xp / state.xpForNext;

    return Container(
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r16),
        border: Border.all(color: PoppaColors.borderBrandDefault, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(context),
          const SizedBox(height: PoppaSpacing.s12),
          _levelBlock(context, state, progress),
          const SizedBox(height: PoppaSpacing.s12),
          _statsRow(state),
          const SizedBox(height: PoppaSpacing.s12),
          _checkInCta(state),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        const Icon(LucideIcons.trophy, size: 18, color: PoppaColors.iconBrandDefault),
        const SizedBox(width: PoppaSpacing.s8),
        Text('ACHIEVEMENT',
            style: PoppaTypography.labelMdMedium
                .copyWith(color: PoppaColors.textPrimaryDefault)),
        const Spacer(),
        GestureDetector(
          onTap: onSeeAll,
          behavior: HitTestBehavior.opaque,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('ดูทั้งหมด',
                  style: PoppaTypography.bodySmMedium
                      .copyWith(color: PoppaColors.textBrandDefault)),
              const Icon(LucideIcons.chevronRight,
                  size: 16, color: PoppaColors.iconBrandDefault),
            ],
          ),
        ),
      ],
    );
  }

  Widget _levelBlock(BuildContext context, PoppaAppState state, double progress) {
    return Container(
      padding: const EdgeInsets.all(PoppaSpacing.s12),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainSecondary,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Lv. ${state.level}',
                  style: PoppaTypography.headingH3
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
              const Spacer(),
              GestureDetector(
                onTap: onRewards,
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(LucideIcons.gift, size: 24, color: PoppaColors.iconBrandDefault),
                    const SizedBox(height: PoppaSpacing.s2),
                    Text('รางวัลถัดไป',
                        style: PoppaTypography.bodyXsRegular
                            .copyWith(color: PoppaColors.textTertiaryDefault)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s8),
          _progressBar(progress),
          const SizedBox(height: PoppaSpacing.s6),
          Text('${_thousands(state.xp)} / ${_thousands(state.xpForNext)} XP',
              style: PoppaTypography.bodySmRegular
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
        ],
      ),
    );
  }

  Widget _progressBar(double progress) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(PoppaRadius.rounded),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              Container(
                height: 8,
                width: constraints.maxWidth,
                color: PoppaColors.surfaceMainTertiary,
              ),
              Container(
                height: 8,
                width: constraints.maxWidth * progress.clamp(0.0, 1.0),
                color: PoppaColors.surfaceBrandSolidDefault,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _statsRow(PoppaAppState state) {
    return Row(
      children: [
        Expanded(
          child: _statTile(
            icon: LucideIcons.flame,
            iconColor: PoppaColors.iconDangerDefault,
            value: '${state.dayStreak}',
            label: 'Day Streak',
            onTap: onStreak,
          ),
        ),
        Expanded(
          child: _statTile(
            icon: LucideIcons.zap,
            iconColor: PoppaColors.iconBrandDefault,
            value: _thousands(state.totalXp),
            label: 'Total XP',
            onTap: onTotalXp,
          ),
        ),
        Expanded(
          child: _statTile(
            icon: LucideIcons.medal,
            iconColor: PoppaColors.iconBrandDefault,
            value: '${state.badgeCount}',
            label: 'Badges',
            onTap: onBadges,
          ),
        ),
        Expanded(
          child: _statTile(
            icon: LucideIcons.clipboardList,
            iconColor: PoppaColors.iconBrandDefault,
            value: '${state.questsDone}/${state.questsTotal}',
            label: 'Weekly Quest',
            onTap: onWeeklyQuest,
          ),
        ),
      ],
    );
  }

  Widget _statTile({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
    required VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Icon(icon, size: 20, color: iconColor),
          const SizedBox(height: PoppaSpacing.s4),
          Text(value,
              style: PoppaTypography.bodyMdBold
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PoppaTypography.bodyXsRegular
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
        ],
      ),
    );
  }

  Widget _checkInCta(PoppaAppState state) {
    return PoppaButton(
      label: state.checkedInToday ? 'เช็คอินแล้ววันนี้!' : 'เช็คอินวันนี้',
      type: PoppaButtonType.secondary,
      size: PoppaButtonSize.large,
      fullWidth: true,
      leadingIcon: LucideIcons.calendarCheck,
      enabled: !state.checkedInToday,
      onPressed: onCheckIn,
    );
  }
}

/// Inserts thousands separators, e.g. `2450` -> `2,450`.
String _thousands(int n) {
  final s = n.toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return buf.toString();
}
