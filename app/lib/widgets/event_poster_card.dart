import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Reusable event poster card (poster image + title + date), used across Home,
/// Profile, Search, etc. Optional favorite heart and "Early bird" ribbon.
///
/// Kept in the app layer (composition of poppa_ui primitives) so every flow
/// renders events consistently.
class EventPosterCard extends StatelessWidget {
  const EventPosterCard({
    super.key,
    required this.poster,
    required this.title,
    required this.date,
    this.width = 148,
    this.posterHeight = 210,
    this.titleStyle,
    this.favorite = false,
    this.earlyBird = false,
    this.onTap,
    this.onFavorite,
  });

  final ImageProvider poster;
  final String title;
  final String date;
  final double width;
  final double posterHeight;
  final TextStyle? titleStyle;
  final bool favorite;
  final bool earlyBird;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    final card = SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(PoppaRadius.r12),
            child: SizedBox(
              width: width,
              height: posterHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image(image: poster, fit: BoxFit.cover),
                  if (favorite)
                    Positioned(top: PoppaSpacing.s6, right: PoppaSpacing.s6, child: _heart()),
                  if (earlyBird)
                    Positioned(left: 0, right: 0, bottom: 0, child: _earlyBird()),
                ],
              ),
            ),
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: (titleStyle ?? PoppaTypography.headingH5)
                .copyWith(color: PoppaColors.textPrimaryDefault),
          ),
          const SizedBox(height: PoppaSpacing.s4),
          Text(
            date,
            style: PoppaTypography.bodySmRegular
                .copyWith(color: PoppaColors.textSecondaryDefault),
          ),
        ],
      ),
    );

    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: card);
  }

  Widget _heart() {
    return GestureDetector(
      onTap: onFavorite,
      child: Container(
        padding: const EdgeInsets.all(PoppaSpacing.s6),
        decoration: BoxDecoration(
          color: PoppaColors.surfaceMainPrimary,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(color: Color(0x40000000), blurRadius: 2, offset: Offset(0, 1)),
          ],
        ),
        // Lucide has no filled heart; Material's filled heart matches the design.
        child: const Icon(Icons.favorite, size: 14, color: PoppaColors.iconDangerDefault),
      ),
    );
  }

  Widget _earlyBird() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s4),
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceBrandSolidDefault,
        boxShadow: [
          BoxShadow(color: Color(0x40000000), blurRadius: 2, offset: Offset(0, 1)),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        'Early bird',
        style: PoppaTypography.headingH5
            .copyWith(color: PoppaColors.textPrimaryInverse),
      ),
    );
  }
}
