import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/community_tile.dart';
import '../../widgets/post_card.dart';
import '../home/home_group_screen.dart';
import '../post/post_detail_screen.dart';
import '../search/search_discover_screen.dart';
import 'create_post_composer_screen.dart';

/// Discover / community feed ("สำรวจ"). Figma node 1:39780.
///
/// Header + segmented tab (โพสต์ / ชุมชน), a scrollable feed of full-width post
/// cards on a grey background (user-created posts first), and a brand FAB. The
/// ชุมชน tab lists communities. Search opens the discovery landing.
class DiscoverFeedScreen extends StatefulWidget {
  const DiscoverFeedScreen({super.key, this.onNavTap});

  final ValueChanged<int>? onNavTap;

  @override
  State<DiscoverFeedScreen> createState() => _DiscoverFeedScreenState();
}

class _DiscoverFeedScreenState extends State<DiscoverFeedScreen> {
  int _tab = 0;

  void _openPost(BuildContext context) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const PostDetailScreen()));

  void _openSearch(BuildContext context) => Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SearchDiscoverScreen()));

  void _openComposer(BuildContext context) => Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const CreatePostComposerScreen()));

  void _openGroup(BuildContext context, String name) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => HomeGroupScreen(name: name)));

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          _header(context),
          _tabBar(),
          Expanded(
            child: ColoredBox(
              color: PoppaColors.surfaceMainSecondary,
              child: Stack(
                children: [
                  _tab == 0 ? _postsList(context, state) : _communityList(context),
                  Positioned(
                    right: PoppaSpacing.s8,
                    bottom: 12,
                    child: GestureDetector(
                      onTap: () => _openComposer(context),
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
                            size: 28, color: PoppaColors.iconPrimaryInverse),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AppBottomNav(currentIndex: 1, onChanged: widget.onNavTap),
        ],
      ),
    );
  }

  Widget _postsList(BuildContext context, PoppaAppState state) {
    return SingleChildScrollView(
      child: Column(
        children: [
          for (final p in state.userPosts) ...[
            PostCard(
              avatar: p.avatar,
              name: p.name,
              time: p.time,
              caption: p.caption,
              media: p.media ?? 'assets/illustrations/createpost_activity.jpg',
              likes: '${p.likes}',
              comments: '${p.comments}',
              liked: p.liked,
              showFollow: false,
              isOwn: p.isOwn,
              onLike: () => state.toggleLike(p),
              onComment: () => _openPost(context),
              onShare: () => _share(context),
              onDelete: () => state.removePost(p),
              onTap: () => _openPost(context),
            ),
            const SizedBox(height: PoppaSpacing.s4),
          ],
          PostCard(
            avatar: 'createpost_avatar1.png',
            name: 'Alex Albon',
            onFollow: () => _toast(context, 'ติดตาม Alex Albon แล้ว'),
            onComment: () => _openPost(context),
            onShare: () => _share(context),
            onTap: () => _openPost(context),
          ),
          const SizedBox(height: PoppaSpacing.s4),
          PostCard(
            avatar: 'createpost_avatar2.png',
            name: 'Marvin McKinney',
            onFollow: () => _toast(context, 'ติดตาม Marvin McKinney แล้ว'),
            onComment: () => _openPost(context),
            onShare: () => _share(context),
            onTap: () => _openPost(context),
          ),
          const SizedBox(height: PoppaSpacing.s8),
        ],
      ),
    );
  }

  Widget _communityList(BuildContext context) {
    const names = [
      ['Bangkok Runners', 'วิ่งด้วยกันทุกเช้าวันอาทิตย์'],
      ['Trail Addicts TH', 'สายเทรลตัวจริง'],
      ['Yoga & Wellness', 'โยคะเพื่อสุขภาพกายใจ'],
      ['Cycling Bangkok', 'ปั่นจักรยานรอบเมือง'],
    ];
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
        itemCount: names.length,
        itemBuilder: (context, i) => CommunityTile(
          image: const AssetImage('assets/illustrations/search_category_1.png'),
          name: names[i][0],
          subtitle: names[i][1],
          imageSize: 96,
          showParticipants: true,
          bottomBorder: true,
          onTap: () => _openGroup(context, names[i][0]),
        ),
      ),
    );
  }

  void _share(BuildContext context) => _toast(context, 'แชร์โพสต์');
  void _toast(BuildContext context, String msg) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(content: Text(msg), duration: const Duration(seconds: 1)));
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('สำรวจ',
              style: PoppaTypography.headingH2.copyWith(
                color: const Color(0xFF0D0D0D),
                letterSpacing: -0.15,
                height: 1.5,
              )),
          GestureDetector(
            onTap: () => _openSearch(context),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: PoppaColors.surfaceMainSecondary,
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

  Widget _tabBar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: PoppaColors.borderMainTertiary, width: 1),
        ),
      ),
      child: Row(
        children: [
          _tabItem('โพสต์', 0),
          _tabItem('ชุมชน', 1),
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s8),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s12),
            decoration: selected
                ? const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: PoppaColors.borderStrongPrimary, width: 2),
                    ),
                  )
                : null,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: selected
                  ? PoppaTypography.headingH5.copyWith(color: PoppaColors.textPrimaryDefault)
                  : PoppaTypography.bodyMdRegular.copyWith(color: PoppaColors.textPrimaryDefault),
            ),
          ),
        ),
      ),
    );
  }
}
