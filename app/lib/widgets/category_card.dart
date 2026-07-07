import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Category card — full-bleed cover image with a left→right dark gradient and a
/// title/subtitle + chevron. Used in the discover category grid (Home /
/// Stories / Search).
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    this.height = 86,
    this.onTap,
  });

  final ImageProvider image;
  final String title;
  final String subtitle;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = SizedBox(
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image(image: image, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xB3000000), Color(0x00000000)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: PoppaTypography.headingH5
                                .copyWith(color: PoppaColors.textPrimaryInverse)),
                        const SizedBox(height: PoppaSpacing.s4),
                        Flexible(
                          child: Text(subtitle,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: PoppaTypography.bodySmRegular
                                  .copyWith(color: PoppaColors.textPrimaryInverse)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: PoppaSpacing.s4),
                  const Icon(LucideIcons.chevronRight,
                      size: 20, color: PoppaColors.iconPrimaryInverse),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: card);
  }
}
