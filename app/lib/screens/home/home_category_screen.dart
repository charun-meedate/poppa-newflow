import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/nav_helpers.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/community_tile.dart';
import '../../widgets/event_poster_card.dart';
import '../join_event/join_event_screen.dart';
import '../search/search_discover_screen.dart';
import 'home_community_screen.dart';
import 'home_group_screen.dart';
import 'home_more_event_screen.dart';

/// Home — category listing ("Active Lifestyle"). Figma 1:10809. Search top bar +
/// tab bar + a 2×2 community grid + three horizontal event sections.
class HomeCategoryScreen extends StatelessWidget {
  const HomeCategoryScreen({super.key, this.title = 'Active Lifestyle'});

  final String title;

  static const _communities = [
    ['Ultra Runners', 'homecat_community1.jpg'],
    ['Bangkok Yoga', 'homecat_community2.jpg'],
    ['Hyrox', 'homecat_community3.jpg'],
    ['Runners', 'homecat_community4.jpg'],
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: title,
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            trailingIcon: LucideIcons.search,
            onLeading: () => Navigator.of(context).maybePop(),
            onTrailing: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SearchDiscoverScreen())),
          ),
          const CommunityTabBar(selected: 0),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _communitySection(context),
                  _eventSection(context, 'มาราธอน', const ['homecat_poster1.png', 'homecat_poster2.png', 'homecat_poster3.png'], 0),
                  _eventSection(context, 'ปั่นจักรยาน', const ['homecat_poster4.png', 'homecat_poster5.png', 'homecat_poster6.png'], 1),
                  _eventSection(context, 'โยคะ', const ['homecat_poster1.png', 'homecat_poster2.png', 'homecat_poster3.png'], -1),
                ],
              ),
            ),
          ),
          AppBottomNav(
              currentIndex: 0,
              onChanged: (i) => shellTabFromPushed(context, i)),
        ],
      ),
    );
  }

  void _openGroup(BuildContext context, String name) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => HomeGroupScreen(name: name)));

  Widget _communitySection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: PoppaSpacing.s16, top: PoppaSpacing.s16, bottom: PoppaSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: PoppaSpacing.s16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('ชุมชน',
                    style: PoppaTypography.headingH3
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => const HomeCommunityScreen())),
                  child: Text('ดูเพิ่มเติม',
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                ),
              ],
            ),
          ),
          const SizedBox(height: PoppaSpacing.s12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int c = 0; c < 2; c++) ...[
                  if (c > 0) const SizedBox(width: PoppaSpacing.s32),
                  SizedBox(
                    width: 286,
                    child: Column(
                      children: [
                        CommunityTile(
                          image: AssetImage('assets/illustrations/${_communities[c * 2][1]}'),
                          name: _communities[c * 2][0],
                          onTap: () => _openGroup(context, _communities[c * 2][0]),
                        ),
                        const SizedBox(height: PoppaSpacing.s16),
                        CommunityTile(
                          image: AssetImage('assets/illustrations/${_communities[c * 2 + 1][1]}'),
                          name: _communities[c * 2 + 1][0],
                          onTap: () => _openGroup(context, _communities[c * 2 + 1][0]),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(width: PoppaSpacing.s16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _eventSection(BuildContext context, String title, List<String> posters, int earlyBirdIndex) {
    return Padding(
      padding: const EdgeInsets.only(
          left: PoppaSpacing.s16, top: PoppaSpacing.s16, bottom: PoppaSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: PoppaSpacing.s16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,
                    style: PoppaTypography.headingH3
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => HomeMoreEventScreen(title: title))),
                  child: Text('ดูเพิ่มเติม',
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textSecondaryDefault)),
                ),
              ],
            ),
          ),
          const SizedBox(height: PoppaSpacing.s12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (int i = 0; i < posters.length; i++) ...[
                  if (i > 0) const SizedBox(width: PoppaSpacing.s12),
                  EventPosterCard(
                    poster: AssetImage('assets/illustrations/${posters[i]}'),
                    title: 'Active lifestyle event',
                    date: '21 ธ.ค. 25',
                    earlyBird: i == earlyBirdIndex,
                    onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const JoinEventScreen())),
                  ),
                ],
                const SizedBox(width: PoppaSpacing.s16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
