import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Small post card (≈136 wide) for the Home "Post in homepage" horizontal rail.
/// Two shapes: [HomePostCard.create] (leading create-post tile with a brand
/// FAB) and the default post (image + author row + caption).
class HomePostCard extends StatelessWidget {
  const HomePostCard({
    super.key,
    required this.image,
    required this.avatar,
    required this.author,
    required this.caption,
    this.onTap,
  })  : _isCreate = false,
        title = null;

  const HomePostCard.create({
    super.key,
    required this.image,
    this.title = 'สร้างโพสต์',
    this.onTap,
  })  : _isCreate = true,
        avatar = null,
        author = null,
        caption = null;

  final ImageProvider image;
  final ImageProvider? avatar;
  final String? author;
  final String? caption;
  final String? title;
  final VoidCallback? onTap;
  final bool _isCreate;

  static const double _w = 136;
  static const _shadow = BoxShadow(
    color: Color(0x0D000000), // rgba(0,0,0,0.05)
    offset: Offset(0, 1),
    blurRadius: 4,
  );

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: _w,
      padding: const EdgeInsets.all(PoppaSpacing.s4),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        boxShadow: const [_shadow],
      ),
      // Border in foregroundDecoration so its stroke is painted inside the box
      // (Figma model) and does not inflate the card's height by 2px.
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        border: Border.all(color: PoppaColors.borderMainTertiary, width: 1),
      ),
      child: _isCreate ? _createBody() : _postBody(),
    );
    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: card);
  }

  Widget _image() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(PoppaRadius.r8),
      child: Image(image: image, width: 128, height: 128, fit: BoxFit.cover),
    );
  }

  Widget _createBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            _image(),
            Positioned(
              bottom: -18,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: PoppaColors.surfaceBrandSolidDefault,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFF7F7F7), width: 2),
                ),
                child: const Icon(LucideIcons.plus,
                    size: 18, color: PoppaColors.iconPrimaryInverse),
              ),
            ),
          ],
        ),
        const SizedBox(height: PoppaSpacing.s16 + 18),
        Text(title!,
            style: PoppaTypography.headingH5
                .copyWith(color: PoppaColors.textPrimaryDefault)),
      ],
    );
  }

  Widget _postBody() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _image(),
        Padding(
          padding: const EdgeInsets.all(PoppaSpacing.s6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  PoppaImage.avatar(image: avatar, size: 16),
                  const SizedBox(width: PoppaSpacing.s8),
                  Expanded(
                    child: Text(author ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: PoppaTypography.bodySmRegular
                            .copyWith(color: PoppaColors.textSecondaryDefault)),
                  ),
                ],
              ),
              const SizedBox(height: PoppaSpacing.s4),
              Text(caption ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: PoppaTypography.bodySmRegular
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
            ],
          ),
        ),
      ],
    );
  }
}
