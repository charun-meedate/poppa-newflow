import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// "Report this story" reasons bottom sheet (Figma report-story flow).
/// Title + warning subtitle + a scrollable list of report reasons.
class StoryReportSheet extends StatelessWidget {
  const StoryReportSheet({super.key, this.onClose, this.onSelect});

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
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(PoppaRadius.r24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            margin: const EdgeInsets.only(top: PoppaSpacing.s8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: PoppaColors.surfaceStrongQuaternary,
              borderRadius: BorderRadius.circular(PoppaRadius.rounded),
            ),
          ),
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(PoppaSpacing.s16, PoppaSpacing.s16,
                PoppaSpacing.s16, PoppaSpacing.s8),
            child: Row(
              children: [
                Expanded(
                  child: Text('เหตุใดคุณจึงรายงานโพสต์นี้',
                      textAlign: TextAlign.center,
                      style: PoppaTypography.headingH4
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                ),
                GestureDetector(
                  onTap: onClose ?? () => Navigator.of(context).maybePop(),
                  behavior: HitTestBehavior.opaque,
                  child: const Icon(LucideIcons.x,
                      size: 20, color: PoppaColors.iconPrimaryDefault),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: PoppaColors.borderMainSecondary),
          Padding(
            padding: const EdgeInsets.all(PoppaSpacing.s16),
            child: Text(
              'หากมีคนตกอยู่ในอันตรายเร่งด่วน โปรดขอความช่วยเหลือก่อนรายงานให้ POPA ทราบ อย่ารอช้า',
              style: PoppaTypography.bodySmRegular
                  .copyWith(color: PoppaColors.textSecondaryDefault),
            ),
          ),
          for (final r in _reasons)
            GestureDetector(
              onTap: () {
                if (onSelect != null) {
                  onSelect!(r);
                } else {
                  Navigator.of(context).maybePop();
                  ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
                      content: Text('รับเรื่องรายงานแล้ว'),
                      duration: Duration(seconds: 2)));
                }
              },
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
                    const Icon(LucideIcons.chevronRight,
                        size: 20, color: PoppaColors.iconPrimaryDefault),
                  ],
                ),
              ),
            ),
          const SizedBox(height: PoppaSpacing.s16),
        ],
      ),
    );
  }
}
