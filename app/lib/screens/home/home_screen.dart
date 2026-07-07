import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/category_card.dart';
import '../../widgets/event_poster_card.dart';
import '../../widgets/home_post_card.dart';
import '../create_post/create_post_composer_screen.dart';
import '../post/post_detail_screen.dart';
import '../join_event/join_event_screen.dart';
import '../search/search_discover_screen.dart';
import 'home_more_event_screen.dart';
import 'home_category_screen.dart';

/// Home — main feed. Figma node 1:10782.
///
/// Hero block (location bar + "Post in homepage" rail + category grid) over a
/// peach→white→grey gradient, then four horizontal event sections on a grey
/// feed, with the Home tab selected.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onNavTap});

  /// Bottom-nav tap handler (wired by the app shell; null in the golden).
  final ValueChanged<int>? onNavTap;

  static const _heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFE3D4), Color(0xFFFFFFFF), PoppaColors.surfaceMainSecondary],
    stops: [0.0, 0.486, 0.813],
  );

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DecoratedBox(
                    decoration: const BoxDecoration(gradient: _heroGradient),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const PoppaStatusBar(
                            style: PoppaStatusBarStyle.onLight),
                        _locationBar(context),
                        _postRail(context),
                        _categoryGrid(context),
                      ],
                    ),
                  ),
                  ColoredBox(
                    color: PoppaColors.surfaceMainSecondary,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _createdSection(context),
                        _eventSection(context, 'มาราธอน', const [
                          _Ev('home_poster0.png', true),
                          _Ev('home_poster1.png', false),
                          _Ev('home_poster2.png', false),
                        ]),
                        const SizedBox(height: PoppaSpacing.s4),
                        _eventSection(context, 'ปั่นจักรยาน', const [
                          _Ev('home_poster3.png', false),
                          _Ev('home_poster4.png', true),
                          _Ev('home_poster5.png', false),
                        ]),
                        const SizedBox(height: PoppaSpacing.s4),
                        _eventSection(context, 'โยคะ', const [
                          _Ev('home_poster6.png', false),
                          _Ev('home_poster7.png', false),
                          _Ev('home_poster8.png', false),
                        ]),
                        const SizedBox(height: PoppaSpacing.s4),
                        _eventSection(context, 'ศิลปะ', const [
                          _Ev('home_poster9.png', false),
                          _Ev('home_poster10.png', false),
                          _Ev('home_poster11.png', false),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          AppBottomNav(currentIndex: 0, onChanged: onNavTap),
        ],
      ),
    );
  }

  Widget _locationBar(BuildContext context) {
    final city = PoppaScope.of(context).homeCity;
    return Padding(
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => _pickCity(context),
            behavior: HitTestBehavior.opaque,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('สถานที่',
                    style: PoppaTypography.bodyMdRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
                Row(
                  children: [
                    const Icon(LucideIcons.mapPin,
                        size: 16, color: PoppaColors.iconPrimaryDefault),
                    const SizedBox(width: PoppaSpacing.s4),
                    Text(city,
                        style: PoppaTypography.bodyMdRegular
                            .copyWith(color: PoppaColors.textPrimaryDefault)),
                    const SizedBox(width: PoppaSpacing.s4),
                    const Padding(
                      padding: EdgeInsets.only(top: PoppaSpacing.s2),
                      child: Icon(LucideIcons.chevronDown,
                          size: 16, color: PoppaColors.iconPrimaryDefault),
                    ),
                  ],
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const SearchDiscoverScreen())),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: PoppaColors.surfaceMainPrimary,
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.search,
                  size: 20, color: PoppaColors.iconPrimaryDefault),
            ),
          ),
        ],
      ),
    );
  }

  void _pickCity(BuildContext context) {
    const cities = [
      'กรุงเทพมหานคร', 'เชียงใหม่', 'ภูเก็ต', 'ขอนแก่น', 'ชลบุรี', 'นครราชสีมา',
    ];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: PoppaColors.surfaceMainPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(PoppaRadius.r24)),
      ),
      builder: (sheetCtx) {
        final current = PoppaScope.read(sheetCtx).homeCity;
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: PoppaSpacing.s12),
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: PoppaColors.surfaceStrongQuaternary,
                  borderRadius: BorderRadius.circular(PoppaRadius.rounded),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(PoppaSpacing.s16),
                child: Row(
                  children: [
                    Text('เลือกจังหวัด',
                        style: PoppaTypography.headingH4
                            .copyWith(color: PoppaColors.textPrimaryDefault)),
                  ],
                ),
              ),
              for (final c in cities)
                GestureDetector(
                  onTap: () {
                    PoppaScope.read(sheetCtx).setCity(c);
                    Navigator.of(sheetCtx).pop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(c,
                            style: PoppaTypography.bodyLgRegular
                                .copyWith(color: PoppaColors.textPrimaryDefault)),
                        if (c == current)
                          const Icon(LucideIcons.check,
                              size: 20, color: PoppaColors.iconBrandDefault),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: PoppaSpacing.s16),
            ],
          ),
        );
      },
    );
  }

  Widget _postRail(BuildContext context) {
    const caption = 'เตรียมตัวเปล่งประกาย! "Siam Square Night Run 2025"';
    void openPost() => Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const PostDetailScreen()));
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(PoppaSpacing.s8),
        children: [
          HomePostCard.create(
            image: const AssetImage('assets/illustrations/home_avatar2.png'),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const CreatePostComposerScreen())),
          ),
          const SizedBox(width: PoppaSpacing.s6),
          HomePostCard(
            image: const AssetImage('assets/illustrations/home_post_activity1.png'),
            avatar: const AssetImage('assets/illustrations/home_avatar1.png'),
            author: 'Alex Albon',
            caption: caption,
            onTap: openPost,
          ),
          const SizedBox(width: PoppaSpacing.s6),
          HomePostCard(
            image: const AssetImage('assets/illustrations/home_post_activity2.png'),
            avatar: const AssetImage('assets/illustrations/home_avatar2.png'),
            author: 'Max Verstappen',
            caption: caption,
            onTap: openPost,
          ),
        ],
      ),
    );
  }

  void _openCategory(BuildContext context, String title) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => HomeCategoryScreen(title: title)));

  Widget _categoryGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          top: PoppaSpacing.s8,
          bottom: PoppaSpacing.s16,
          left: PoppaSpacing.s8,
          right: PoppaSpacing.s8),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CategoryCard(
                  image: const AssetImage('assets/illustrations/home_category_active.png'),
                  title: 'Active Lifestyle',
                  subtitle: 'กิจกรรมเคลื่อไหว',
                  height: 84,
                  onTap: () => _openCategory(context, 'Active Lifestyle'),
                ),
              ),
              const SizedBox(width: PoppaSpacing.s8),
              Expanded(
                child: CategoryCard(
                  image: const AssetImage('assets/illustrations/home_category_wellness.png'),
                  title: 'Wellness',
                  subtitle: 'สุขภาวะที่ดีทั้งกายใจ',
                  height: 84,
                  onTap: () => _openCategory(context, 'Wellness'),
                ),
              ),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Row(
            children: [
              Expanded(
                child: CategoryCard(
                  image: const AssetImage('assets/illustrations/home_category_creative.png'),
                  title: 'Creative',
                  subtitle: 'ความคิดสร้างสรรค์\nและแรงบันดาลใจ',
                  height: 84,
                  onTap: () => _openCategory(context, 'Creative'),
                ),
              ),
              const SizedBox(width: PoppaSpacing.s8),
              Expanded(
                child: CategoryCard(
                  image: const AssetImage('assets/illustrations/home_category_social.png'),
                  title: 'Social',
                  subtitle: 'เชื่อมต่อกับสังคม',
                  height: 84,
                  onTap: () => _openCategory(context, 'Social'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _createdSection(BuildContext context) {
    final events = PoppaScope.of(context).createdEvents;
    if (events.isEmpty) return const SizedBox.shrink();
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Padding(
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
                  Text('กิจกรรมของคุณ',
                      style: PoppaTypography.headingH3
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => const HomeMoreEventScreen(title: 'กิจกรรมของคุณ'))),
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
                  for (final e in events) ...[
                    EventPosterCard(
                      poster: AssetImage('assets/illustrations/${e.poster}'),
                      title: e.title,
                      date: e.date,
                      onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const JoinEventScreen())),
                    ),
                    const SizedBox(width: PoppaSpacing.s12),
                  ],
                  const SizedBox(width: PoppaSpacing.s16 - PoppaSpacing.s12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _eventSection(BuildContext context, String title, List<_Ev> events) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Padding(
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
                  for (int i = 0; i < events.length; i++) ...[
                    if (i > 0) const SizedBox(width: PoppaSpacing.s12),
                    EventPosterCard(
                      poster: AssetImage('assets/illustrations/${events[i].poster}'),
                      title: 'Active lifestyle event',
                      date: '21 ธ.ค. 25',
                      earlyBird: events[i].earlyBird,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const JoinEventScreen()),
                      ),
                    ),
                  ],
                  const SizedBox(width: PoppaSpacing.s16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Ev {
  const _Ev(this.poster, this.earlyBird);
  final String poster;
  final bool earlyBird;
}
