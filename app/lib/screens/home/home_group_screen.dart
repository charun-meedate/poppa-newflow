import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../../widgets/post_card.dart';
import '../chat/chat_thread_screen.dart';
import '../post/post_detail_screen.dart';

/// Home — community/group page. Figma 1:10994.
///
/// Full-bleed cover behind a rounded white sheet: group tag/title/bio, members
/// row, join + chat buttons, then a posts feed (reusing [PostCard]).
class HomeGroupScreen extends StatelessWidget {
  const HomeGroupScreen({super.key, this.name = 'Awaken Bangkok Midnight Marathon Group'});

  final String name;

  void _openPost(BuildContext context) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => const PostDetailScreen()));

  void _toast(BuildContext context, String msg) =>
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          SnackBar(content: Text(msg), duration: const Duration(seconds: 1)));

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Stack(
        children: [
          Positioned(
            top: 0, left: 0, right: 0, height: 390,
            child: Image.asset('assets/illustrations/homegroup_cover.png',
                fit: BoxFit.cover),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 183),
                _sheet(context),
              ],
            ),
          ),
          Column(
            children: [
              const PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
              Padding(
                padding: const EdgeInsets.all(PoppaSpacing.s16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).maybePop(),
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        width: 40, height: 40, alignment: Alignment.center,
                        decoration: const BoxDecoration(
                            color: PoppaColors.surfaceOverlay50pct, shape: BoxShape.circle),
                        child: const Icon(LucideIcons.arrowLeft,
                            size: 20, color: PoppaColors.iconPrimaryInverse),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sheet(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(PoppaRadius.r24)),
      child: ColoredBox(
        color: PoppaColors.surfaceMainSecondary,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              color: PoppaColors.surfaceMainPrimary,
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: PoppaSpacing.s8, vertical: PoppaSpacing.s4),
                    decoration: BoxDecoration(
                      color: PoppaColors.surfaceMainSecondary,
                      borderRadius: BorderRadius.circular(PoppaRadius.rounded),
                    ),
                    child: Text('Active Lifestyle',
                        style: PoppaTypography.labelSmMedium
                            .copyWith(color: PoppaColors.textPrimaryDefault)),
                  ),
                  const SizedBox(height: PoppaSpacing.s4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(name,
                            style: PoppaTypography.headingH2
                                .copyWith(color: PoppaColors.textPrimaryDefault)),
                      ),
                      const SizedBox(width: PoppaSpacing.s16),
                      const Padding(
                        padding: EdgeInsets.only(top: PoppaSpacing.s8),
                        child: Icon(LucideIcons.chevronRight,
                            size: 16, color: PoppaColors.iconPrimaryDefault),
                      ),
                    ],
                  ),
                  const SizedBox(height: PoppaSpacing.s4),
                  Text(
                    'เตรียมตัวเปล่งประกาย! "Siam Square Night Run 2025" กลับมาอีกครั้ง! สัมผัสความตื่นเต้นของการวิ่งใต้แสงดาว',
                    style: PoppaTypography.bodyMdRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault),
                  ),
                  const SizedBox(height: PoppaSpacing.s12),
                  Row(
                    children: [
                      const PoppaParticipants(
                        avatars: [null, null, null, null, null],
                        moreCount: 99,
                        diameter: 26,
                        overlap: 8,
                      ),
                      const SizedBox(width: PoppaSpacing.s8),
                      Text('สมาชิก 3.5k คน',
                          style: PoppaTypography.bodyMdRegular
                              .copyWith(color: PoppaColors.textPrimaryDefault)),
                    ],
                  ),
                  const SizedBox(height: PoppaSpacing.s12),
                  Builder(builder: (context) {
                    final state = PoppaScope.of(context);
                    final joined = state.isJoined(name);
                    return Row(
                      children: [
                        Expanded(
                          child: PoppaButton(
                            label: joined ? 'เข้าร่วมแล้ว' : 'เข้าร่วมชุมชน',
                            type: joined
                                ? PoppaButtonType.secondary
                                : PoppaButtonType.primary,
                            size: PoppaButtonSize.medium,
                            fullWidth: true,
                            onPressed: () {
                              state.toggleJoin(name);
                              ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                                SnackBar(
                                    content: Text(state.isJoined(name)
                                        ? 'เข้าร่วม $name แล้ว'
                                        : 'ออกจาก $name แล้ว'),
                                    duration: const Duration(seconds: 1)),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: PoppaSpacing.s8),
                        Expanded(
                          child: PoppaButton(
                            label: 'แชท',
                            type: PoppaButtonType.secondary,
                            size: PoppaButtonSize.medium,
                            fullWidth: true,
                            onPressed: () {
                              final id = state.ensureConversation(
                                  name, 'home_avatar1.png');
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (_) =>
                                      ChatThreadScreen(conversationId: id)));
                            },
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: PoppaSpacing.s4),
            PostCard(
              avatar: 'home_avatar1.png',
              name: 'Marvin McKinney',
              media: 'assets/illustrations/createpost_activity.jpg',
              onTap: () => _openPost(context),
              onComment: () => _openPost(context),
              onShare: () => _toast(context, 'แชร์โพสต์'),
              onFollow: () => _toast(context, 'ติดตามแล้ว'),
            ),
            const SizedBox(height: PoppaSpacing.s4),
            PostCard(
              avatar: 'home_avatar2.png',
              name: 'Marvin McKinney',
              media: 'assets/illustrations/createpost_activity.jpg',
              onTap: () => _openPost(context),
              onComment: () => _openPost(context),
              onShare: () => _toast(context, 'แชร์โพสต์'),
              onFollow: () => _toast(context, 'ติดตามแล้ว'),
            ),
          ],
        ),
      ),
    );
  }
}
