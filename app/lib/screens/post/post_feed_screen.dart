import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../widgets/app_bottom_nav.dart';
import '../../widgets/post_card.dart';
import 'post_detail_screen.dart';
import '../create_post/create_post_composer_screen.dart';

/// Post — community/discover posts feed. Figma node 1:24648.
///
/// Same shell as the discover feed (header + โพสต์/ชุมชน tabs + brand FAB) but
/// with three post cards; the first (the viewer's own) has no follow button.
class PostFeedScreen extends StatelessWidget {
  const PostFeedScreen({super.key});

  void _openPost(BuildContext context) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const PostDetailScreen()));

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          _header(),
          _tabBar(),
          Expanded(
            child: ColoredBox(
              color: PoppaColors.surfaceMainSecondary,
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: Column(
                      children: [
                        PostCard(
                          avatar: 'createpost_avatar1.png',
                          name: 'Alex Albon',
                          showFollow: false,
                          onTap: () => _openPost(context),
                        ),
                        const SizedBox(height: PoppaSpacing.s4),
                        PostCard(
                          avatar: 'createpost_avatar2.png',
                          name: 'Marvin McKinney',
                          onTap: () => _openPost(context),
                        ),
                        const SizedBox(height: PoppaSpacing.s4),
                        PostCard(
                          avatar: 'createpost_avatar2.png',
                          name: 'Marvin McKinney',
                          onTap: () => _openPost(context),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: PoppaSpacing.s8,
                    bottom: PoppaSpacing.s8,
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
                            size: 28, color: PoppaColors.iconPrimaryInverse),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const AppBottomNav(currentIndex: 1),
        ],
      ),
    );
  }

  Widget _header() {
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
          Container(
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
          _tab('โพสต์', selected: true),
          _tab('ชุมชน', selected: false),
        ],
      ),
    );
  }

  Widget _tab(String label, {required bool selected}) {
    return Expanded(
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
    );
  }
}
