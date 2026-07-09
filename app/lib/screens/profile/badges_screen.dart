import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Badges — Achievement feature. Not a Figma frame; design-system-consistent.
/// Grid of unlockable badges with a ทั้งหมด/Unlocked/Locked filter.
class BadgesScreen extends StatefulWidget {
  const BadgesScreen({super.key});

  @override
  State<BadgesScreen> createState() => _BadgesScreenState();
}

class _BadgesScreenState extends State<BadgesScreen> {
  int _tab = 0; // 0 = ทั้งหมด, 1 = Unlocked, 2 = Locked

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    final badges = switch (_tab) {
      1 => state.badges.where((b) => b.unlocked).toList(),
      2 => state.badges.where((b) => !b.unlocked).toList(),
      _ => state.badges,
    };
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'Badges',
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            onLeading: () => Navigator.of(context).maybePop(),
            trailingIcon: null,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
            child: PoppaTabBar(tabs: [
              PoppaTab(
                  label: 'ทั้งหมด',
                  selected: _tab == 0,
                  onTap: () => setState(() => _tab = 0)),
              PoppaTab(
                  label: 'Unlocked',
                  selected: _tab == 1,
                  onTap: () => setState(() => _tab = 1)),
              PoppaTab(
                  label: 'Locked',
                  selected: _tab == 2,
                  onTap: () => setState(() => _tab = 2)),
            ]),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: badges.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: PoppaSpacing.s12,
                  crossAxisSpacing: PoppaSpacing.s12,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, i) => _badgeTile(badges[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _badgeTile(AchievementBadge badge) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 64,
          height: 64,
          child: Stack(
            children: [
              Container(
                width: 64,
                height: 64,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: badge.unlocked
                      ? PoppaColors.surfaceMainSecondary
                      : PoppaColors.surfaceMainDisabled,
                  shape: BoxShape.circle,
                ),
                child: Icon(badge.icon,
                    size: 28,
                    color: badge.unlocked
                        ? PoppaColors.iconBrandDefault
                        : PoppaColors.iconDisabledDefault),
              ),
              if (!badge.unlocked)
                const Positioned(
                  right: 0,
                  bottom: 0,
                  child: Icon(LucideIcons.lock, size: 16, color: PoppaColors.iconDisabledDefault),
                ),
            ],
          ),
        ),
        const SizedBox(height: PoppaSpacing.s6),
        Text(
          badge.name,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: PoppaTypography.bodyXsRegular.copyWith(
            color: badge.unlocked
                ? PoppaColors.textPrimaryDefault
                : PoppaColors.textDisabledDefault,
          ),
        ),
      ],
    );
  }
}
