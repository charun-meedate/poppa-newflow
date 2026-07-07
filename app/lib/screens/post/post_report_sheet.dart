import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// "รายงาน" report reasons bottom sheet for a post. Figma 1:24816 → bottom sheet
/// 0:384. Grabber + header bar (back / centered "รายงาน" / close) + a bold
/// prompt with a safety warning + a list of 9 report reasons.
class PostReportSheet extends StatelessWidget {
  const PostReportSheet({super.key, this.onClose, this.onSelect});

  final VoidCallback? onClose;
  final ValueChanged<String>? onSelect;

  static const _reasons = [
    'การหลอกลวง, การฉ้อโกง หรือแอบอ้าง',
    'เนื้อหาสำหรับผู้ใหญ่',
    'ขายหรือโปรโมทสินค้าที่ถูกจำกัด',
    'ความรุนแรง ความเกลียดชัง หรือแสวงหาผลประโยชน์',
    'การกลั่นแกล้งหรือการติดต่อที่ไม่พึงประสงค์',
    'ทรัพย์สินทางปัญญา',
    'การฆ่าตัวตายหรือการทำร้ายตนเอง',
    'ข้อมูลเท็จ',
    'ปัญหาที่เกี่ยวข้องกับบุคคลที่อายุต่ำกว่า 18 ปี',
  ];

  @override
  Widget build(BuildContext context) {
    void close() => (onClose ?? () => Navigator.of(context).maybePop())();
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(PoppaRadius.r24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Grabber.
          Container(
            margin: const EdgeInsets.only(top: PoppaSpacing.s8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: PoppaColors.surfaceStrongQuaternary,
              borderRadius: BorderRadius.circular(PoppaRadius.rounded),
            ),
          ),
          // Header bar: back / centered title / close.
          Padding(
            padding: const EdgeInsets.fromLTRB(PoppaSpacing.s16, PoppaSpacing.s16,
                PoppaSpacing.s16, 0),
            child: SizedBox(
              height: 48,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: close,
                    behavior: HitTestBehavior.opaque,
                    child: const SizedBox(
                      width: 20,
                      height: 40,
                      child: Icon(LucideIcons.arrowLeft,
                          size: 20, color: PoppaColors.iconPrimaryDefault),
                    ),
                  ),
                  Expanded(
                    child: Text('รายงาน',
                        textAlign: TextAlign.center,
                        style: PoppaTypography.headingH4
                            .copyWith(color: PoppaColors.textPrimaryDefault)),
                  ),
                  GestureDetector(
                    onTap: close,
                    behavior: HitTestBehavior.opaque,
                    child: const SizedBox(
                      width: 20,
                      height: 40,
                      child: Icon(LucideIcons.x,
                          size: 20, color: PoppaColors.iconPrimaryDefault),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Prompt + safety warning.
          Padding(
            padding: const EdgeInsets.fromLTRB(PoppaSpacing.s16, PoppaSpacing.s16,
                PoppaSpacing.s16, PoppaSpacing.s8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('เหตุใดคุณจึงรายงานโพสต์นี้',
                    style: PoppaTypography.bodyLgMedium
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                const SizedBox(height: PoppaSpacing.s4),
                Text(
                  'หากมีคนตกอยู่ในอันตรายเร่งด่วน โปรดขอความช่วยเหลือก่อนรายงานให้ POPA ทราบ อย่ารอช้า',
                  style: PoppaTypography.bodySmRegular
                      .copyWith(color: PoppaColors.textSecondaryDefault),
                ),
              ],
            ),
          ),
          for (final r in _reasons)
            GestureDetector(
              onTap: () => onSelect?.call(r),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s14),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(r,
                          style: PoppaTypography.bodyMdRegular
                              .copyWith(color: PoppaColors.textPrimaryDefault)),
                    ),
                    const SizedBox(width: PoppaSpacing.s8),
                    const Icon(LucideIcons.chevronRight,
                        size: 20, color: PoppaColors.iconPrimaryDefault),
                  ],
                ),
              ),
            ),
          const SizedBox(height: PoppaSpacing.s24),
        ],
      ),
    );
  }
}

/// Small anchored "meatball" popup that appears when the post's `⋯` is tapped.
/// Figma 1:24833 (report / others' posts) and 1:24890 (delete / own posts).
/// A single danger-coloured option in a white rounded card.
class MeatballPopup extends StatelessWidget {
  const MeatballPopup({super.key, required this.isOwn, this.onTap});

  /// Own posts show "ลบ" (delete); others' posts show "รายงาน" (report).
  final bool isOwn;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 238,
      padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s8),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        border: Border.all(color: PoppaColors.borderMainSecondary, width: 1),
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        boxShadow: const [
          BoxShadow(color: Color(0x26000000), blurRadius: 250),
        ],
      ),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: PoppaSpacing.s8, vertical: PoppaSpacing.s14),
          child: Row(
            children: [
              Icon(isOwn ? LucideIcons.trash2 : LucideIcons.flag,
                  size: 16, color: PoppaColors.iconDangerDefault),
              const SizedBox(width: PoppaSpacing.s8),
              Text(isOwn ? 'ลบ' : 'รายงาน',
                  style: PoppaTypography.bodyLgRegular
                      .copyWith(color: PoppaColors.textDangerDefault)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows the meatball popup anchored below/left of the tapped `⋯`. For others'
/// posts it opens the report sheet (selecting a reason confirms via snackbar);
/// for own posts it confirms deletion and invokes [onDelete].
Future<void> showPostMeatballMenu(
  BuildContext context, {
  required Offset anchor,
  bool isOwn = false,
  VoidCallback? onDelete,
}) async {
  final selected = await showDialog<bool>(
    context: context,
    barrierColor: const Color(0x00000000),
    builder: (dialogContext) {
      return Stack(
        children: [
          Positioned(
            // Right-align the 238px card under the tapped icon.
            right: (MediaQuery.of(dialogContext).size.width - anchor.dx - 20)
                .clamp(8.0, double.infinity),
            top: anchor.dy + 8,
            child: MeatballPopup(
              isOwn: isOwn,
              onTap: () => Navigator.of(dialogContext).pop(true),
            ),
          ),
        ],
      );
    },
  );
  if (selected != true || !context.mounted) return;

  if (isOwn) {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dctx) => AlertDialog(
        backgroundColor: PoppaColors.surfaceMainPrimary,
        title: Text('ลบโพสต์นี้?',
            style: PoppaTypography.headingH4
                .copyWith(color: PoppaColors.textPrimaryDefault)),
        content: Text('โพสต์นี้จะถูกลบอย่างถาวร',
            style: PoppaTypography.bodyMdRegular
                .copyWith(color: PoppaColors.textSecondaryDefault)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dctx).pop(false),
            child: Text('ยกเลิก',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textSecondaryDefault)),
          ),
          TextButton(
            onPressed: () => Navigator.of(dctx).pop(true),
            child: Text('ลบ',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textDangerDefault)),
          ),
        ],
      ),
    );
    if (confirm == true) {
      onDelete?.call();
      if (context.mounted) {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
            content: Text('ลบโพสต์แล้ว'), duration: Duration(seconds: 1)));
      }
    }
    return;
  }

  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: const Color(0x00000000),
    barrierColor: PoppaColors.surfaceOverlay50pct,
    isScrollControlled: true,
    builder: (sheetCtx) => PostReportSheet(
      onSelect: (_) {
        Navigator.of(sheetCtx).pop();
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
          content: Text('รับเรื่องรายงานแล้ว ขอบคุณที่ช่วยดูแลชุมชน'),
          duration: Duration(seconds: 2),
        ));
      },
    ),
  );
}
