import 'package:flutter/widgets.dart';

import '../../tokens/colors.dart';
import '../../tokens/spacing.dart';
import '../../tokens/typography.dart';
import '../image/poppa_image.dart';

/// A selectable photo thumbnail from the Figma "Camera roll" picker.
///
/// Square by default; lives in a 3-column ~1px-gap grid. Selection uses the
/// Selection_number badge (top-left): an empty white-ringed circle when
/// selectable-but-unselected, an orange numbered circle + a 50% dim overlay when
/// selected. Disabled dims the whole tile. Video tiles show a duration bottom-right.
class PoppaPhotoTile extends StatelessWidget {
  const PoppaPhotoTile({
    super.key,
    this.image,
    this.selectionNumber,
    this.selectable = true,
    this.enabled = true,
    this.duration,
    this.aspectRatio = 1,
    this.onTap,
  });

  final ImageProvider? image;

  /// 1-based selection order; null = not selected.
  final int? selectionNumber;

  final bool selectable;
  final bool enabled;

  /// e.g. "0:15" for video tiles.
  final String? duration;

  final double aspectRatio;
  final VoidCallback? onTap;

  bool get _selected => selectionNumber != null;

  @override
  Widget build(BuildContext context) {
    final Widget tile = AspectRatio(
      aspectRatio: aspectRatio,
      child: Stack(
        fit: StackFit.expand,
        children: [
          image != null
              ? Image(image: image!, fit: BoxFit.cover)
              : const PoppaImage(),
          if (_selected || !enabled)
            const ColoredBox(color: PoppaColors.surfaceOverlay50pct),
          if (selectable && enabled)
            Positioned(top: PoppaSpacing.s8, left: PoppaSpacing.s8, child: _badge()),
          if (duration != null)
            Positioned(
              right: PoppaSpacing.s8,
              bottom: PoppaSpacing.s8,
              child: Text(
                duration!,
                style: PoppaTypography.bodyMdBold
                    .copyWith(color: PoppaColors.textPrimaryInverse),
              ),
            ),
        ],
      ),
    );

    if (onTap == null) return tile;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: tile);
  }

  Widget _badge() {
    if (!_selected) {
      // empty "select option" circle
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: PoppaColors.surfaceOverlay20pct, // #00000033
          shape: BoxShape.circle,
          border: Border.all(color: PoppaColors.borderMainPrimary, width: 1), // #ffffff
        ),
      );
    }
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceBrandSolidDefault, // #ff5900
        shape: BoxShape.circle,
      ),
      child: Text(
        '$selectionNumber',
        style: PoppaTypography.bodyMdBold
            .copyWith(color: PoppaColors.textPrimaryInverse), // #fafafa
      ),
    );
  }
}
