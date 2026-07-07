import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../widgets/app_bottom_nav.dart';
import '../../widgets/category_card.dart';
import '../../widgets/event_poster_card.dart';
import '../../widgets/story_card.dart';
import '../create_post/create_post_composer_screen.dart';
import '../home/home_category_screen.dart';
import '../home/home_more_event_screen.dart';
import '../join_event/join_event_screen.dart';
import '../stories/story_viewer_screen.dart';

/// Search / discover landing. Figma node 1:23084.
///
/// Greeting header (with a search icon button), a horizontal story rail, a
/// 2-column category grid, and three horizontal event sections, over a white
/// background with a decorative blurred blob bleeding off the top-left.
class SearchDiscoverScreen extends StatelessWidget {
  const SearchDiscoverScreen({super.key, this.onNavTap});

  final ValueChanged<int>? onNavTap;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Stack(
        children: [
          Positioned(
            left: -137,
            top: -251,
            width: 541,
            height: 455,
            child: Image.asset('assets/illustrations/search_bg_vector.png',
                fit: BoxFit.contain),
          ),
          Column(
            children: [
              const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
              _header(context),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _storyRail(context),
                      _categoryGrid(context),
                      _eventSection(context, 'มาราธอน'),
                      _eventSection(context, 'มาราธอน'),
                      _eventSection(context, 'มาราธอน'),
                    ],
                  ),
                ),
              ),
              AppBottomNav(currentIndex: 0, onChanged: onNavTap),
            ],
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          PoppaSpacing.s12, PoppaSpacing.s8, PoppaSpacing.s16, PoppaSpacing.s8),
      child: Row(
        children: [
          const PoppaLogo(variant: PoppaLogoVariant.appIcon, width: 46, height: 46),
          const SizedBox(width: PoppaSpacing.s8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('สวัสดีคุณ Phoenix',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PoppaTypography.headingH3
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                const SizedBox(height: PoppaSpacing.s4),
                Text('Ready for your next event?',
                    style: PoppaTypography.bodySmRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
              ],
            ),
          ),
          const SizedBox(width: PoppaSpacing.s8),
          GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: PoppaColors.surfaceMainPrimary,
                shape: BoxShape.circle,
                border: Border.all(color: PoppaColors.borderMainSecondary, width: 1),
              ),
              child: const Icon(LucideIcons.search, size: 20, color: PoppaColors.iconPrimaryDefault),
            ),
          ),
        ],
      ),
    );
  }

  Widget _storyRail(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
            horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s8),
        children: [
          StoryCard.create(
              background: const AssetImage('assets/illustrations/search_story_1.png'),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const CreatePostComposerScreen()))),
          const SizedBox(width: PoppaSpacing.s6),
          _photoStory(context, 'search_story_2.jpg', 'Golf Verstapdd...', true),
          const SizedBox(width: PoppaSpacing.s6),
          _photoStory(context, 'search_story_3.jpg', 'PloylyGGZZ007', false),
          const SizedBox(width: PoppaSpacing.s6),
          _photoStory(context, 'search_story_2.jpg', 'Golf Verstapdd...', false),
          const SizedBox(width: PoppaSpacing.s6),
          _photoStory(context, 'search_story_3.jpg', 'PloylyGGZZ007', false),
          const SizedBox(width: PoppaSpacing.s6),
          _photoStory(context, 'search_story_2.jpg', 'Golf Verstapdd...', false),
        ],
      ),
    );
  }

  Widget _photoStory(BuildContext context, String file, String title, bool viewed) {
    return StoryCard(
      background: AssetImage('assets/illustrations/$file'),
      avatar: const AssetImage('assets/illustrations/search_avatar.jpg'),
      title: title,
      viewedByYou: viewed,
      onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const StoryViewerScreen())),
    );
  }

  Widget _categoryGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: PoppaSpacing.s16),
            child: Text('หมวดหมู่',
                style: PoppaTypography.headingH5
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Row(
            children: [
              Expanded(
                child: CategoryCard(
                  image: const AssetImage('assets/illustrations/search_category_1.png'),
                  title: 'Active Lifestyle',
                  subtitle: 'กิจกรรมเคลื่อไหว',
                  onTap: () => _openCategory(context),
                ),
              ),
              const SizedBox(width: PoppaSpacing.s8),
              Expanded(
                child: CategoryCard(
                  image: const AssetImage('assets/illustrations/search_category_2.png'),
                  title: 'Wellness',
                  subtitle: 'สุขภาวะที่ดีทั้งกายใจ',
                  onTap: () => _openCategory(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Row(
            children: [
              Expanded(
                child: CategoryCard(
                  image: const AssetImage('assets/illustrations/search_category_3.png'),
                  title: 'Creative',
                  subtitle: 'ความคิดสร้างสรรค์ และแรงบันดาลใจ',
                  onTap: () => _openCategory(context),
                ),
              ),
              const SizedBox(width: PoppaSpacing.s8),
              Expanded(
                child: CategoryCard(
                  image: const AssetImage('assets/illustrations/search_category_4.png'),
                  title: 'Social',
                  subtitle: 'เชื่อมต่อกับสังคม',
                  onTap: () => _openCategory(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openEvent(BuildContext context) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const JoinEventScreen()));

  void _openCategory(BuildContext context) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const HomeCategoryScreen()));

  void _openMoreEvents(BuildContext context, String title) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => HomeMoreEventScreen(title: title)));

  Widget _eventSection(BuildContext context, String title) {
    return Container(
      color: PoppaColors.surfaceMainPrimary,
      padding: const EdgeInsets.only(
          left: PoppaSpacing.s12, top: PoppaSpacing.s16, bottom: PoppaSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: PoppaSpacing.s12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,
                    style: PoppaTypography.headingH5
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                GestureDetector(
                  onTap: () => _openMoreEvents(context, title),
                  behavior: HitTestBehavior.opaque,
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
                EventPosterCard(
                  poster: const AssetImage('assets/illustrations/search_poster_1.png'),
                  title: 'Active lifestyle event',
                  date: '21 ธ.ค. 25',
                  earlyBird: true,
                  onTap: () => _openEvent(context),
                ),
                const SizedBox(width: PoppaSpacing.s12),
                EventPosterCard(
                  poster: const AssetImage('assets/illustrations/search_poster_2.png'),
                  title: 'Active lifestyle event',
                  date: '21 ธ.ค. 25',
                  onTap: () => _openEvent(context),
                ),
                const SizedBox(width: PoppaSpacing.s12),
                EventPosterCard(
                  poster: const AssetImage('assets/illustrations/search_poster_3.jpg'),
                  title: 'Active lifestyle event',
                  date: '21 ธ.ค. 25',
                  onTap: () => _openEvent(context),
                ),
                const SizedBox(width: PoppaSpacing.s12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
