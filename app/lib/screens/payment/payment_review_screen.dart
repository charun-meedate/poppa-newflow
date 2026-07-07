import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Payment — order/applicant review ("ตรวจสอบข้อมูล"). Figma node 1:59295.
///
/// Event summary card + three applicant cards (first expanded, two collapsed)
/// over a white→#f2f3f5 gradient, with a price + "ต่อไป" CTA footer.
class PaymentReviewScreen extends StatefulWidget {
  const PaymentReviewScreen({super.key, this.onNext, this.onBack});

  final VoidCallback? onNext;
  final VoidCallback? onBack;

  @override
  State<PaymentReviewScreen> createState() => _PaymentReviewScreenState();
}

class _PaymentReviewScreenState extends State<PaymentReviewScreen> {
  int _expanded = 0;
  static const _names = ['Alex Albon', 'George Russell', 'Kimi Antonelli'];

  static const _cardShadow = BoxShadow(
    color: Color(0x14000000), // rgba(0,0,0,0.08)
    offset: Offset(0, 1),
    blurRadius: 8,
  );

  BoxDecoration get _cardDecoration => const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.all(Radius.circular(PoppaRadius.r12)),
        border: Border.fromBorderSide(
          BorderSide(color: PoppaColors.borderMainTertiary, width: 1),
        ),
        boxShadow: [_cardShadow],
      );

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [PoppaColors.surfaceMainPrimary, PoppaColors.surfaceMainSecondary],
          stops: [0.14, 0.36],
        ),
      ),
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'ตรวจสอบข้อมูล',
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            trailingIcon: null, // invisible spacer keeps title centered
            onLeading: widget.onBack ?? () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(
                top: PoppaSpacing.s8,
                bottom: PoppaSpacing.s12,
                left: PoppaSpacing.s12,
                right: PoppaSpacing.s12,
              ),
              children: [
                _eventCard(),
                for (int i = 0; i < _names.length; i++) ...[
                  const SizedBox(height: PoppaSpacing.s8),
                  if (i == _expanded)
                    _applicantExpanded(_names[i])
                  else
                    _applicantCollapsed(_names[i], () => setState(() => _expanded = i)),
                ],
              ],
            ),
          ),
          _footer(),
        ],
      ),
    );
  }

  Widget _eventCard() {
    return Container(
      decoration: _cardDecoration,
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(PoppaRadius.r6),
            child: Image.asset(
              'assets/illustrations/payment_poster.png',
              width: 74,
              height: 105,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Awaken Bangkok Midnight Marathon 2025',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: PoppaTypography.headingH4
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                const SizedBox(height: PoppaSpacing.s8),
                _iconLine(LucideIcons.mapPin, 'ถนนสนามไชย, กรุงเทพมหานคร'),
                const SizedBox(height: PoppaSpacing.s8),
                _iconLine(LucideIcons.calendarDays,
                    'อาทิตย์ 21 - จันทร์ 22 ธันวาคม 2025'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconLine(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: PoppaColors.iconPrimaryDefault),
        const SizedBox(width: PoppaSpacing.s8),
        Expanded(
          child: Text(text,
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ),
      ],
    );
  }

  Widget _applicantExpanded(String name) {
    final rows = <_Detail>[
      const _Detail('ชื่อ', ['Alex']),
      const _Detail('นามสกุล', ['Albon']),
      const _Detail('ประเภทบัตร', ['Regular', '5 KM Fun Run', 'Early bird 700 บาท']),
      const _Detail('วันเกิด', ['12/11/1991']),
      const _Detail('เลขประจำตัวประชาชน', ['1-2345-67890-09-8']),
      const _Detail('เพศ', ['ชาย']),
      const _Detail('สัญชาติ', ['ไทย']),
      const _Detail('หมู่เลือด', ['O']),
      const _Detail('โรคประจำตัว', ['หอบหืด']),
      const _Detail('อีเมล', ['alexalbon@poppa.com']),
      const _Detail('เบอร์โทรศัพท์', ['098-765-4321']),
      const _Detail('ที่อยู่',
          ['150 ทองหล่อ, คลองตันเหนือ, วัฒนา, กรุงเทพมหานคร, 10110']),
      const _Detail('ข้อมูลผู้ติดต่อฉุกเฉิน',
          ['George Russell', 'เพื่อน', '098-765-4321']),
      const _Detail('ขนาดเสื้อ', ['L   รอบอก 38”   ความยาว 27”']),
      const _Detail('อาหาร', ['เบอร์เกอร์ปลา']),
    ];
    return Container(
      decoration: _cardDecoration,
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('ข้อมูลผู้สมัคร',
                  style: PoppaTypography.headingH4
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
              Row(
                children: [
                  Text(name,
                      style: PoppaTypography.bodyMdMedium
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(width: PoppaSpacing.s8),
                  const Icon(LucideIcons.chevronUp,
                      size: 16, color: PoppaColors.iconPrimaryDefault),
                ],
              ),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s12),
          for (int i = 0; i < rows.length; i++)
            _detailRow(rows[i], last: i == rows.length - 1),
        ],
      ),
    );
  }

  Widget _detailRow(_Detail d, {required bool last}) {
    return Container(
      decoration: last
          ? null
          : const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: PoppaColors.borderMainSecondary, width: 1),
              ),
            ),
      padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 124,
            child: Text(d.label,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ),
          const SizedBox(width: PoppaSpacing.s32),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int i = 0; i < d.values.length; i++) ...[
                  if (i > 0) const SizedBox(height: PoppaSpacing.s2),
                  Text(d.values[i],
                      style: PoppaTypography.bodyMdMedium
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _applicantCollapsed(String name, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
      decoration: _cardDecoration,
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('ข้อมูลผู้สมัคร',
              style: PoppaTypography.headingH4
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
          Row(
            children: [
              Text(name,
                  style: PoppaTypography.bodyMdMedium
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
              const SizedBox(width: PoppaSpacing.s8),
              const Icon(LucideIcons.chevronDown,
                  size: 16, color: PoppaColors.iconPrimaryDefault),
            ],
          ),
        ],
      ),
      ),
    );
  }

  Widget _footer() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        border: Border(
          top: BorderSide(color: PoppaColors.borderMainSecondary, width: 1),
        ),
      ),
      padding: const EdgeInsets.only(
        top: PoppaSpacing.s16,
        bottom: PoppaSpacing.s40,
        left: PoppaSpacing.s16,
        right: PoppaSpacing.s16,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('3,400 บาท',
                    style: PoppaTypography.headingH4
                        .copyWith(color: PoppaColors.textBrandDefault)),
                const SizedBox(height: PoppaSpacing.s2),
                Text('ยอดรวมทั้งหมด 3 รายการ',
                    style: PoppaTypography.bodySmRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
              ],
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          SizedBox(
            width: 136,
            child: PoppaButton(
              label: 'ต่อไป',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.medium,
              fullWidth: true,
              onPressed: widget.onNext,
            ),
          ),
        ],
      ),
    );
  }
}

class _Detail {
  const _Detail(this.label, this.values);
  final String label;
  final List<String> values;
}
