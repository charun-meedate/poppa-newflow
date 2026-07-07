import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../widgets/community_tile.dart';
import '../search/search_discover_screen.dart';
import 'home_group_screen.dart';

/// Home — community list ("ชุมชน"). Figma 1:10849. Search top bar + tab bar +
/// a vertical list of full-width community rows (with participant stacks).
class HomeCommunityScreen extends StatelessWidget {
  const HomeCommunityScreen({super.key});

  static const _rows = [
    ['Ultra Runners', 'homecommunity_activity1.jpg'],
    ['Bangkok Marathon', 'homecommunity_activity2.jpg'],
    ['Night Runners', 'homecommunity_activity3.jpg'],
    ['Running Club', 'homecommunity_activity4.jpg'],
    ['Runners', 'homecommunity_activity5.jpg'],
    ['Beach Marathoners', 'homecommunity_activity6.jpg'],
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'ชุมชน',
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            trailingIcon: LucideIcons.search,
            onLeading: () => Navigator.of(context).maybePop(),
            onTrailing: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SearchDiscoverScreen())),
          ),
          const CommunityTabBar(selected: 0),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                for (final r in _rows)
                  CommunityTile(
                    image: AssetImage('assets/illustrations/${r[1]}'),
                    name: r[0],
                    imageSize: 96,
                    showParticipants: true,
                    bottomBorder: true,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => HomeGroupScreen(name: r[0]))),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
