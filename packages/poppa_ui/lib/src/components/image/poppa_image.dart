import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../tokens/colors.dart';
import '../../tokens/radius.dart';

/// A pixel-exact Poppa image / picture.
///
/// Mirrors the Figma "Image" page (fileKey 1aHYp1CNL5AHI154KdRCHf): photo-bearing
/// pictures are supplied by the app (raster assets); this widget provides the
/// design-system chrome — sizing, fit, optional rounding/circle, and the empty
/// placeholder (fill `surface/main/secondary` + a `user` glyph in
/// `icon/quaternary/default`, per the User/Organizer "empty" variants).
class PoppaImage extends StatelessWidget {
  const PoppaImage({
    super.key,
    this.image,
    this.width,
    this.height,
    this.aspectRatio,
    this.radius = 0,
    this.circle = false,
    this.fit = BoxFit.cover,
    this.placeholderIcon = LucideIcons.user,
  });

  /// Circular avatar convenience ctor (fixed [size]).
  const PoppaImage.avatar({
    super.key,
    this.image,
    double size = 128,
    this.fit = BoxFit.cover,
    this.placeholderIcon = LucideIcons.user,
  })  : width = size,
        height = size,
        aspectRatio = null,
        radius = 0,
        circle = true;

  final ImageProvider? image;
  final double? width;
  final double? height;
  final double? aspectRatio;
  final double radius;
  final bool circle;
  final BoxFit fit;
  final IconData placeholderIcon;

  @override
  Widget build(BuildContext context) {
    Widget content = image != null
        ? Image(image: image!, fit: fit, width: width, height: height)
        : _placeholder();

    final BorderRadius br = circle
        ? BorderRadius.circular(PoppaRadius.rounded)
        : BorderRadius.circular(radius);
    content = ClipRRect(borderRadius: br, child: content);

    if (aspectRatio != null) {
      content = AspectRatio(aspectRatio: aspectRatio!, child: content);
    }
    if (width != null || height != null) {
      content = SizedBox(width: width, height: height, child: content);
    }
    return content;
  }

  Widget _placeholder() {
    return ColoredBox(
      color: PoppaColors.surfaceMainSecondary, // #f2f3f5
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double side = math.min(
            constraints.maxWidth.isFinite ? constraints.maxWidth : 128,
            constraints.maxHeight.isFinite ? constraints.maxHeight : 128,
          );
          return Center(
            child: Icon(
              placeholderIcon,
              size: side * 0.5,
              color: PoppaColors.iconQuaternaryDefault, // #d1d5dc
            ),
          );
        },
      ),
    );
  }
}

/// Overlapping circular avatar stack (Figma "Participants"): 26px circles with a
/// 1px white ring; a trailing "+N" tile (scrim + ellipsis) when [moreCount] > 0.
class PoppaParticipants extends StatelessWidget {
  const PoppaParticipants({
    super.key,
    required this.avatars,
    this.moreCount = 0,
    this.diameter = 26,
    this.overlap = 8,
  });

  final List<ImageProvider?> avatars;
  final int moreCount;
  final double diameter;
  final double overlap;

  @override
  Widget build(BuildContext context) {
    final List<Widget> tiles = [
      for (final a in avatars) _ring(child: PoppaImage.avatar(image: a, size: diameter)),
      if (moreCount > 0)
        _ring(
          child: SizedBox(
            width: diameter,
            height: diameter,
            child: ColoredBox(
              color: PoppaColors.surfaceOverlay50pct,
              child: Icon(
                LucideIcons.ellipsis,
                size: 12,
                color: PoppaColors.iconPrimaryInverse,
              ),
            ),
          ),
        ),
    ];

    final double step = diameter - overlap;
    return SizedBox(
      height: diameter,
      width: tiles.isEmpty ? 0 : diameter + step * (tiles.length - 1),
      child: Stack(
        children: [
          for (int i = 0; i < tiles.length; i++)
            Positioned(left: i * step, child: tiles[i]),
        ],
      ),
    );
  }

  Widget _ring({required Widget child}) {
    return Container(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        border: Border.fromBorderSide(
          BorderSide(color: PoppaColors.borderMainPrimary, width: 1), // #ffffff
        ),
      ),
      child: ClipOval(child: child),
    );
  }
}
