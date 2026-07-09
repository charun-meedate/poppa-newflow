import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../../widgets/achievement_card.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/event_poster_card.dart';
import '../create_post/create_post_composer_screen.dart';
import '../join_event/join_event_screen.dart';
import '../onboarding/register_result_screens.dart';
import '../post/post_detail_screen.dart';
import '../stories/story_settings_screen.dart';
import 'badges_screen.dart';
import 'daily_checkin_screen.dart';
import 'daily_quest_screen.dart';
import 'followers_screen.dart';
import 'level_rewards_screen.dart';
import 'profile_edit_screen.dart';

/// Profile — main. Figma node 1:66935.
///
/// Avatar + identity, follower stats, the "WOLF" promo banner, a posts/activity
/// tab bar with filter tags, and a 2-column grid of favorite events.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.onNavTap, this.initialTab = 0});

  final ValueChanged<int>? onNavTap;

  /// 0 = โพสต์ (photo grid), 1 = กิจกรรม (favorite events).
  final int initialTab;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color _brandTint = Color(0xFFFFF7F2);
  late int _tab = widget.initialTab;
  int _filter = 0; // กิจกรรม tab: 0 ชื่นชอบ, 1 เคยเข้าร่วม, 2 กำลังจะถึง
  final Set<int> _favs = {0, 1, 2, 3, 4, 5};

  void _openEdit() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const ProfileEditScreen()));

  void _openFollowers(int tab) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => FollowersScreen(initialTab: tab)));

  void _openPost() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const PostDetailScreen()));

  void _openEvent() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const JoinEventScreen()));

  void _openCheckIn() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const DailyCheckInScreen()));

  void _openQuest() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const DailyQuestScreen()));

  void _openBadges() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const BadgesScreen()));

  void _openRewards() => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const LevelRewardsScreen()));

  @override
  Widget build(BuildContext context) {
    final isPosts = _tab == 0;
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Stack(
        children: [
          Positioned(
            left: -271,
            top: -376,
            width: 606.638,
            height: 576.172,
            child: Image.asset('assets/illustrations/profile_bg.png',
                fit: BoxFit.contain),
          ),
          Column(
            children: [
              const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                        PoppaSpacing.s12, PoppaSpacing.s8, PoppaSpacing.s12, PoppaSpacing.s16),
                    child: Column(
                      children: [
                        const SizedBox(height: PoppaSpacing.s8),
                        GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: _openEdit,
                            child: _avatar()),
                        const SizedBox(height: PoppaSpacing.s8),
                        _nameRow(context),
                        const SizedBox(height: PoppaSpacing.s4),
                        Text(
                          PoppaScope.of(context).userBio,
                          textAlign: TextAlign.center,
                          style: PoppaTypography.bodyMdRegular
                              .copyWith(color: PoppaColors.textSecondaryDefault),
                        ),
                        const SizedBox(height: PoppaSpacing.s16),
                        _statsRow(),
                        const SizedBox(height: PoppaSpacing.s16),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) =>
                                      const RegisterWolfDetailsScreen())),
                          child: _wolfBanner(),
                        ),
                        const SizedBox(height: PoppaSpacing.s8),
                        AchievementCard(
                          onSeeAll: _openRewards,
                          onRewards: _openRewards,
                          onStreak: _openCheckIn,
                          onTotalXp: _openRewards,
                          onBadges: _openBadges,
                          onWeeklyQuest: _openQuest,
                          onCheckIn: _openCheckIn,
                        ),
                        const SizedBox(height: PoppaSpacing.s16),
                        PoppaTabBar(tabs: [
                          PoppaTab(
                              label: 'โพสต์',
                              selected: isPosts,
                              onTap: () => setState(() => _tab = 0)),
                          PoppaTab(
                              label: 'กิจกรรม',
                              selected: !isPosts,
                              onTap: () => setState(() => _tab = 1)),
                        ]),
                        const SizedBox(height: PoppaSpacing.s12),
                        if (isPosts)
                          _photoGrid()
                        else ...[
                          _filterTags(),
                          const SizedBox(height: PoppaSpacing.s16),
                          _eventGrid(),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              AppBottomNav(currentIndex: 4, onChanged: widget.onNavTap),
            ],
          ),
          // Top-right menu button.
          Positioned(
            left: 338,
            top: 63,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const StorySettingsScreen())),
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: PoppaColors.surfaceMainPrimary,
                  shape: BoxShape.circle,
                  border: Border.all(color: PoppaColors.borderMainSecondary, width: 1),
                ),
                child: const Icon(LucideIcons.alignJustify,
                    size: 20, color: PoppaColors.iconPrimaryDefault),
              ),
            ),
          ),
          // Create-post FAB (posts tab only).
          if (isPosts)
            Positioned(
              right: PoppaSpacing.s16,
              bottom: 90 + PoppaSpacing.s12,
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const CreatePostComposerScreen())),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: PoppaColors.surfaceBrandSolidDefault,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(LucideIcons.plus,
                      size: 24, color: PoppaColors.iconPrimaryInverse),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _photoGrid() {
    const photos = [
      ['homecommunity_activity1.jpg', 'play'],
      ['homecommunity_activity2.jpg', 'multi'],
      ['homecommunity_activity3.jpg', ''],
      ['homecommunity_activity4.jpg', ''],
      ['homecommunity_activity5.jpg', 'play'],
      ['homecommunity_activity6.jpg', 'multi'],
      ['createpost_activity.jpg', ''],
      ['search_story_2.jpg', ''],
      ['search_story_3.jpg', 'play'],
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 3,
        crossAxisSpacing: 3,
        childAspectRatio: 120 / 159,
      ),
      itemBuilder: (context, i) => GestureDetector(
        onTap: _openPost,
        behavior: HitTestBehavior.opaque,
        child: ClipRRect(
        borderRadius: BorderRadius.circular(PoppaRadius.r8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/illustrations/${photos[i][0]}', fit: BoxFit.cover),
            if (photos[i][1].isNotEmpty)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: PoppaColors.surfaceOverlay30pct,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    photos[i][1] == 'play' ? LucideIcons.play : LucideIcons.copy,
                    size: 14,
                    color: PoppaColors.iconPrimaryInverse,
                  ),
                ),
              ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _avatar() {
    return SizedBox(
      width: 124,
      height: 124,
      child: Stack(
        children: [
          Container(
            width: 124,
            height: 124,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: PoppaColors.surfaceMainPrimary,
              border: Border.all(color: PoppaColors.borderMainTertiary, width: 3),
            ),
            alignment: Alignment.center,
            child: const PoppaImage.avatar(
              image: AssetImage('assets/illustrations/profile_avatar.png'),
              size: 112,
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: PoppaColors.surfaceBrandSolidDefault,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFF7F7F7), width: 2),
              ),
              child: const Icon(LucideIcons.plus, size: 18, color: PoppaColors.iconPrimaryInverse),
            ),
          ),
        ],
      ),
    );
  }

  Widget _nameRow(BuildContext context) {
    return GestureDetector(
      onTap: _openEdit,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(PoppaScope.of(context).userName,
              style: PoppaTypography.headingH3
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
          const SizedBox(width: PoppaSpacing.s8),
          const Icon(LucideIcons.squarePen, size: 18, color: PoppaColors.iconPrimaryDefault),
        ],
      ),
    );
  }

  Widget _statsRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            child: _stat(LucideIcons.messageSquareText, '53', 'โพสต์',
                () => setState(() => _tab = 0))),
        const SizedBox(width: PoppaSpacing.s16),
        Expanded(
            child: _stat(LucideIcons.users, '223', 'ผู้ติดตาม',
                () => _openFollowers(0))),
        const SizedBox(width: PoppaSpacing.s16),
        Expanded(
            child: _stat(LucideIcons.userStar, '13', 'กำลังติดตาม',
                () => _openFollowers(1))),
      ],
    );
  }

  // Figma 1:66956: icon circle on the LEFT, number over label stacked to its
  // right (left-aligned), not icon-above-centered.
  Widget _stat(IconData icon, String count, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(color: _brandTint, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Icon(icon, size: 20, color: PoppaColors.iconBrandDefault),
        ),
        const SizedBox(width: PoppaSpacing.s8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(count,
                style: PoppaTypography.bodyMdBold
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
            const SizedBox(height: PoppaSpacing.s2),
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PoppaTypography.bodySmRegular
                    .copyWith(color: PoppaColors.textTertiaryDefault)),
          ],
        ),
      ],
      ),
    );
  }

  Widget _wolfBanner() {
    return SizedBox(
      height: 72,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(PoppaRadius.r16),
        child: Stack(
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFFFA652), Color(0xFFFF5900)],
                ),
              ),
              child: SizedBox.expand(),
            ),
            // Faded WOLF paw/logo decoration on the right (Figma 1:66983).
            Positioned(
              right: 4,
              top: 0,
              width: 84,
              child: Image.asset('assets/illustrations/profile_wolf_paw.png',
                  fit: BoxFit.fitWidth),
            ),
            Positioned(
              left: -8,
              bottom: -8,
              top: -4,
              child: Transform.flip(
                flipX: true,
                child: Image.asset('assets/illustrations/profile_wolf.png',
                    fit: BoxFit.fitHeight),
              ),
            ),
            // Centered WOLF badge + tagline (Figma 1:66978, centered in banner).
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: PoppaSpacing.s8, vertical: PoppaSpacing.s2),
                    decoration: BoxDecoration(
                      color: PoppaColors.surfaceMainPrimary,
                      borderRadius: BorderRadius.circular(PoppaRadius.rounded),
                    ),
                    child: Text('WOLF',
                        style: PoppaTypography.bodyMdBold
                            .copyWith(color: PoppaColors.textBrandDefault)),
                  ),
                  const SizedBox(height: PoppaSpacing.s4),
                  Text('คนเดียว...ก็เฟี้ยวได้',
                      style: PoppaTypography.bodyLgBold
                          .copyWith(color: PoppaColors.textPrimaryInverse)),
                ],
              ),
            ),
            const Positioned(
              right: PoppaSpacing.s16,
              top: 0,
              bottom: 0,
              child: Icon(LucideIcons.chevronRight,
                  size: 18, color: PoppaColors.iconPrimaryInverse),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterTags() {
    Widget tag(String label, IconData icon, int index) => Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _filter = index),
            behavior: HitTestBehavior.opaque,
            child: PoppaTag(
              label: label,
              selected: _filter == index,
              family: _filter == index
                  ? PoppaTagFamily.brand
                  : PoppaTagFamily.black,
              icon: icon,
            ),
          ),
        );
    return Row(
      children: [
        tag('ชื่นชอบ', LucideIcons.calendarHeart, 0),
        const SizedBox(width: PoppaSpacing.s8),
        tag('เคยเข้าร่วม', LucideIcons.calendarCheck, 1),
        const SizedBox(width: PoppaSpacing.s8),
        tag('กำลังจะถึง', LucideIcons.calendarClock, 2),
      ],
    );
  }

  Widget _eventGrid() {
    const posters = [
      'profile_poster1.png',
      'profile_poster2.png',
      'profile_poster3.png',
      'profile_poster4.png',
      'profile_poster5.png',
      'profile_poster6.png',
    ];
    // Figma 1:67009/67013: two rows of three 112-wide cards, justify-between
    // (≈15px gaps), 16px between rows.
    Widget card(int i) => EventPosterCard(
          poster: AssetImage('assets/illustrations/${posters[i]}'),
          title: 'Active lifestyle event',
          date: '21 ธ.ค. 25',
          width: 112,
          posterHeight: 158,
          favorite: _favs.contains(i),
          onFavorite: () => setState(() =>
              _favs.contains(i) ? _favs.remove(i) : _favs.add(i)),
          onTap: _openEvent,
          titleStyle: PoppaTypography.headingH6
              .copyWith(color: PoppaColors.textPrimaryDefault),
        );
    Widget row(int a, int b, int c) => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [card(a), card(b), card(c)],
        );
    return Column(
      children: [
        row(0, 1, 2),
        const SizedBox(height: PoppaSpacing.s16),
        row(3, 4, 5),
      ],
    );
  }
}
