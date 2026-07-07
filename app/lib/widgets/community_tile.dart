import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// A community list item: rounded thumbnail + name (with a brand "เข้าร่วม"
/// join label) + subtitle + member count, optionally a participant avatar
/// stack. Used compact (64px) in the category grid and full-width (96px, with
/// participants + bottom border) in the community list.
class CommunityTile extends StatelessWidget {
  const CommunityTile({
    super.key,
    required this.image,
    required this.name,
    this.subtitle = 'Active lifestyle',
    this.members = 'สมาชิก 325 คน',
    this.imageSize = 64,
    this.showParticipants = false,
    this.bottomBorder = false,
    this.onTap,
  });

  final ImageProvider image;
  final String name;
  final String subtitle;
  final String members;
  final double imageSize;
  final bool showParticipants;
  final bool bottomBorder;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tile = Container(
      padding: bottomBorder ? const EdgeInsets.all(PoppaSpacing.s16) : EdgeInsets.zero,
      decoration: bottomBorder
          ? const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: PoppaColors.borderMainSecondary, width: 1),
              ),
            )
          : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(PoppaRadius.r12),
            child: Image(image: image, width: imageSize, height: imageSize, fit: BoxFit.cover),
          ),
          const SizedBox(width: PoppaSpacing.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Flexible(
                      child: Text(name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PoppaTypography.headingH5
                              .copyWith(color: PoppaColors.textPrimaryDefault)),
                    ),
                    const SizedBox(width: PoppaSpacing.s8),
                    Text('เข้าร่วม',
                        style: PoppaTypography.bodyMdMedium
                            .copyWith(color: PoppaColors.textBrandDefault)),
                  ],
                ),
                const SizedBox(height: PoppaSpacing.s6),
                Text(subtitle,
                    style: PoppaTypography.bodyMdRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
                SizedBox(height: showParticipants ? PoppaSpacing.s12 : PoppaSpacing.s6),
                Text(members,
                    style: PoppaTypography.bodySmRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
                if (showParticipants) ...[
                  const SizedBox(height: PoppaSpacing.s4),
                  const PoppaParticipants(
                    avatars: [null, null, null, null, null, null],
                    moreCount: 99,
                    diameter: 22,
                    overlap: 6,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return tile;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: tile);
  }
}

/// The shared top tab bar for the category/community screens (horizontally
/// scrollable, brand-underline selected tab). Tapping a tab switches the
/// selection; [onChanged] notifies the parent if it wants to filter content.
class CommunityTabBar extends StatefulWidget {
  const CommunityTabBar({super.key, this.selected = 0, this.onChanged});
  final int selected;
  final ValueChanged<int>? onChanged;

  static const labels = [
    'ทั้งหมด', 'มาราธอน', 'วิ่งเทรล', 'ไฮร็อกซ์', 'โยคะ', 'พิลาทิส', 'ปั่นจักรยาน', 'มวยไทย',
  ];

  @override
  State<CommunityTabBar> createState() => _CommunityTabBarState();
}

class _CommunityTabBarState extends State<CommunityTabBar> {
  late int _selected = widget.selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: PoppaColors.borderMainTertiary, width: 1)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (int i = 0; i < CommunityTabBar.labels.length; i++)
              GestureDetector(
                onTap: () {
                  setState(() => _selected = i);
                  widget.onChanged?.call(i);
                },
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s12),
                    decoration: i == _selected
                        ? const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: PoppaColors.borderBrandDefault, width: 2),
                            ),
                          )
                        : null,
                    child: Text(CommunityTabBar.labels[i],
                        style: i == _selected
                            ? PoppaTypography.headingH5.copyWith(color: PoppaColors.textBrandDefault)
                            : PoppaTypography.bodyMdRegular.copyWith(color: PoppaColors.textPrimaryDefault)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
