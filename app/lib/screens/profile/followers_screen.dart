import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Followers / Following list. Not a distinct Figma frame — built consistent
/// with the design system. Two tabs; each row has a follow/message toggle.
class FollowersScreen extends StatefulWidget {
  const FollowersScreen({super.key, this.initialTab = 0});

  final int initialTab; // 0 = followers, 1 = following

  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  late int _tab = widget.initialTab;

  static const _people = [
    ['Alex Albon', 'createpost_avatar1.png'],
    ['Marvin McKinney', 'createpost_avatar2.png'],
    ['Lando Norris', 'home_avatar1.png'],
    ['Charles Leclerc', 'home_avatar2.png'],
    ['Max Verstappen', 'createpost_avatar2.png'],
    ['George Russell', 'home_avatar1.png'],
  ];

  final Set<int> _following = {0, 2};

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: PoppaScope.of(context).userName,
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Row(
            children: [
              _tabItem('223 ผู้ติดตาม', 0),
              _tabItem('13 กำลังติดตาม', 1),
            ],
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s8),
              itemCount: _people.length,
              itemBuilder: (context, i) => _row(context, i),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabItem(String label, int index) {
    final selected = _tab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tab = index),
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected
                    ? PoppaColors.borderStrongPrimary
                    : PoppaColors.borderMainTertiary,
                width: selected ? 2 : 1,
              ),
            ),
          ),
          child: Text(label,
              textAlign: TextAlign.center,
              style: (selected
                      ? PoppaTypography.headingH5
                      : PoppaTypography.bodyMdRegular)
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ),
      ),
    );
  }

  Widget _row(BuildContext context, int i) {
    final following = _following.contains(i);
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s8),
      child: Row(
        children: [
          PoppaImage.avatar(
              image: AssetImage('assets/illustrations/${_people[i][1]}'), size: 48),
          const SizedBox(width: PoppaSpacing.s12),
          Expanded(
            child: Text(_people[i][0],
                style: PoppaTypography.headingH5
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ),
          const SizedBox(width: PoppaSpacing.s8),
          SizedBox(
            width: 104,
            child: PoppaButton(
              label: following ? 'กำลังติดตาม' : 'ติดตาม',
              type: following
                  ? PoppaButtonType.secondary
                  : PoppaButtonType.primary,
              size: PoppaButtonSize.small,
              fullWidth: true,
              onPressed: () => setState(() {
                following ? _following.remove(i) : _following.add(i);
              }),
            ),
          ),
        ],
      ),
    );
  }
}
