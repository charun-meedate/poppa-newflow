import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../screens/post/post_report_sheet.dart';

/// Full-width social post card (avatar + author + media + caption + like/
/// comment/share row), used in the community/discover feed (nodes 1:39780,
/// 1:24648). Optional "ติดตาม" follow button in the author row.
class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.avatar,
    required this.name,
    this.time = 'เมื่อสักครู่',
    this.media = 'assets/illustrations/createpost_activity.jpg',
    this.caption = _defaultCaption,
    this.likes = '320',
    this.comments = '10',
    this.showFollow = true,
    this.isOwn = false,
    this.onTap,
    this.liked = false,
    this.onLike,
    this.onComment,
    this.onShare,
    this.onFollow,
    this.onDelete,
  });

  final String avatar;
  final String name;
  final String time;
  final String media;
  final String caption;
  final String likes;
  final String comments;
  final bool showFollow;

  /// The viewer's own post — the `⋯` menu offers "ลบ" instead of "รายงาน".
  final bool isOwn;
  final VoidCallback? onTap;

  /// Whether the viewer has liked this post (drives the filled heart).
  final bool liked;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onFollow;
  final VoidCallback? onDelete;

  static const _defaultCaption =
      'Running transforms mind and body in ways few activities can match. With every stride, stress melts aw... ';

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      color: PoppaColors.surfaceMainPrimary,
      padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      PoppaImage.avatar(
                          image: AssetImage('assets/illustrations/$avatar'), size: 40),
                      const SizedBox(width: PoppaSpacing.s8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name,
                                style: PoppaTypography.headingH5.copyWith(
                                    color: PoppaColors.textPrimaryDefault)),
                            Text(time,
                                style: PoppaTypography.bodySmRegular.copyWith(
                                    color: PoppaColors.textSecondaryDefault)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (showFollow) ...[
                  const SizedBox(width: PoppaSpacing.s16),
                  PoppaButton(
                    label: 'ติดตาม',
                    type: PoppaButtonType.secondary,
                    size: PoppaButtonSize.small,
                    onPressed: onFollow ?? () {},
                  ),
                ],
                const SizedBox(width: PoppaSpacing.s16),
                Builder(
                  builder: (context) => GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      final box = context.findRenderObject() as RenderBox?;
                      final anchor = box == null
                          ? Offset(MediaQuery.of(context).size.width - 16, 120)
                          : box.localToGlobal(box.size.topRight(Offset.zero));
                      showPostMeatballMenu(context,
                          anchor: anchor, isOwn: isOwn, onDelete: onDelete);
                    },
                    child: const Icon(LucideIcons.ellipsis,
                        size: 20, color: PoppaColors.iconPrimaryDefault),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(PoppaRadius.r12),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.asset(media, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
            child: Text.rich(
              TextSpan(
                style: PoppaTypography.bodyMdMedium
                    .copyWith(color: PoppaColors.textPrimaryDefault),
                children: [
                  TextSpan(text: caption),
                  TextSpan(
                    text: 'ดูเพิ่มเติม',
                    style: PoppaTypography.bodyMdMedium
                        .copyWith(color: PoppaColors.textSecondaryDefault),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
            child: Row(
              children: [
                _stat(liked ? Icons.favorite : LucideIcons.heart, likes,
                    onTap: onLike,
                    color: liked
                        ? PoppaColors.iconDangerDefault
                        : PoppaColors.iconPrimaryDefault),
                const SizedBox(width: PoppaSpacing.s24),
                _stat(LucideIcons.messageCircle, comments, onTap: onComment),
                const SizedBox(width: PoppaSpacing.s24),
                GestureDetector(
                  onTap: onShare,
                  behavior: HitTestBehavior.opaque,
                  child: const Icon(LucideIcons.share2,
                      size: 20, color: PoppaColors.iconPrimaryDefault),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: card);
  }

  Widget _stat(IconData icon, String count,
      {VoidCallback? onTap, Color color = PoppaColors.iconPrimaryDefault}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: PoppaSpacing.s4),
          Text(count,
              style: PoppaTypography.bodyMdMedium
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ],
      ),
    );
  }
}
