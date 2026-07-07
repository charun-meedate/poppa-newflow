import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Story rail card (112×184, r12), used on Home / Stories / Search discover
/// screens. Two shapes: [StoryCard.create] (the leading "create story" tile)
/// and the default photo story with an avatar ring + title.
class StoryCard extends StatelessWidget {
  const StoryCard({
    super.key,
    required this.background,
    required this.avatar,
    required this.title,
    this.viewedByYou = false,
    this.onTap,
  })  : _isCreate = false,
        label = null;

  const StoryCard.create({
    super.key,
    required this.background,
    this.label = 'สร้างสตอรี่',
    this.onTap,
  })  : _isCreate = true,
        avatar = null,
        title = null,
        viewedByYou = false;

  final ImageProvider background;
  final ImageProvider? avatar;
  final String? title;
  final String? label;
  final bool viewedByYou;
  final VoidCallback? onTap;
  final bool _isCreate;

  static const double _w = 112;
  static const double _h = 184;

  @override
  Widget build(BuildContext context) {
    final card = SizedBox(
      width: _w,
      height: _h,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(PoppaRadius.r12),
            border: Border.all(
              color: _isCreate
                  ? PoppaColors.borderMainTertiary
                  : PoppaColors.borderMainTertiary,
              width: 1,
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: _isCreate ? _createChildren() : _photoChildren(),
          ),
        ),
      ),
    );
    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: card);
  }

  List<Widget> _createChildren() {
    return [
      Image(image: background, fit: BoxFit.cover),
      Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          color: PoppaColors.surfaceMainPrimary,
          padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: PoppaColors.surfaceBrandSolidDefault,
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFF7F7F7), width: 2),
                ),
                child: const Icon(LucideIcons.plus, size: 18, color: PoppaColors.iconPrimaryInverse),
              ),
              const SizedBox(height: PoppaSpacing.s4),
              Text(label!,
                  style: PoppaTypography.bodySmBold
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
            ],
          ),
        ),
      ),
    ];
  }

  List<Widget> _photoChildren() {
    return [
      Image(image: background, fit: BoxFit.cover),
      const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Color(0x1F0A0A0A), Color(0x000A0A0A)],
            stops: [0.12, 0.53],
          ),
        ),
      ),
      Positioned(
        left: 7,
        top: 107,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: PoppaColors.surfaceMainPrimary,
            shape: BoxShape.circle,
            border: Border.all(
              color: viewedByYou
                  ? PoppaColors.borderBrandDefault
                  : PoppaColors.borderStrongQuaternary,
              width: 2,
            ),
          ),
          alignment: Alignment.center,
          child: PoppaImage.avatar(image: avatar, size: 28),
        ),
      ),
      Positioned(
        left: PoppaSpacing.s8,
        right: PoppaSpacing.s8,
        bottom: PoppaSpacing.s8,
        child: Text(
          title ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: PoppaTypography.bodySmBold.copyWith(color: PoppaColors.textPrimaryInverse),
        ),
      ),
    ];
  }
}
