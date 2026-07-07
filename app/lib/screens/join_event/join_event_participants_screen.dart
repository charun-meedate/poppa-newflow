import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'participant_form_screen.dart';

/// Join event — participant assignment ("กรอกข้อมูล"). Figma 1:40428.
///
/// One card per purchased ticket group; each lists "ผู้สมัคร N" tiles (tap to
/// fill details) and an "เพิ่มผู้สมัคร" ghost button. Running total + CTA footer.
class JoinEventParticipantsScreen extends StatelessWidget {
  const JoinEventParticipantsScreen({super.key, this.onNext, this.onParticipant});

  final VoidCallback? onNext;
  final VoidCallback? onParticipant;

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
            title: 'กรอกข้อมูล',
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(
                  left: PoppaSpacing.s12, right: PoppaSpacing.s12,
                  top: PoppaSpacing.s8, bottom: PoppaSpacing.s12),
              children: [
                _group(context, '5 KM Fun Run', 'Regular', 'Early bird 700 บาท', 2),
                const SizedBox(height: PoppaSpacing.s8),
                _group(context, '5 KM Fun Run', 'VIP', 'Early bird 2,000 บาท', 1),
              ],
            ),
          ),
          _footer(context),
        ],
      ),
    );
  }

  Widget _group(BuildContext context, String title, String tier, String price, int count) {
    final vip = tier == 'VIP';
    return Container(
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        boxShadow: const [BoxShadow(color: Color(0x14000000), offset: Offset(0, 1), blurRadius: 8)],
      ),
      // Border painted inside (foregroundDecoration) so it does not inflate the
      // card by 2px — keeps the card size exactly matching Figma.
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        border: Border.all(color: PoppaColors.borderMainTertiary, width: 1),
      ),
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style: PoppaTypography.headingH4
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
              ),
              const SizedBox(width: PoppaSpacing.s8),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: PoppaSpacing.s10, vertical: PoppaSpacing.s4),
                decoration: BoxDecoration(
                  color: vip ? PoppaColors.surfaceBrandSolidSubtle50 : PoppaColors.surfaceMainSecondary,
                  borderRadius: BorderRadius.circular(PoppaRadius.rounded),
                ),
                child: Text(tier,
                    style: PoppaTypography.labelMdMedium.copyWith(
                        color: vip ? PoppaColors.textBrandDefault : PoppaColors.textPrimaryDefault)),
              ),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(price,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ),
          const SizedBox(height: PoppaSpacing.s16),
          for (int i = 1; i <= count; i++) ...[
            if (i > 1) const SizedBox(height: PoppaSpacing.s12),
            _participantTile(context, i),
          ],
          const SizedBox(height: PoppaSpacing.s12),
          Center(
            child: PoppaButton(
              label: 'เพิ่มผู้สมัคร',
              type: PoppaButtonType.ghost,
              size: PoppaButtonSize.medium,
              leadingIcon: LucideIcons.plus,
              onPressed: () => ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(
                      content: Text('เพิ่มผู้สมัครแล้ว'),
                      duration: Duration(seconds: 1))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _participantTile(BuildContext context, int n) {
    return GestureDetector(
      onTap: onParticipant ??
          () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => ParticipantFormScreen(index: n))),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(PoppaSpacing.s16),
        decoration: BoxDecoration(
          color: PoppaColors.surfaceMainPrimary,
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
        ),
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
          border: Border.all(color: PoppaColors.borderMainTertiary, width: 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ผู้สมัคร $n',
                      style: PoppaTypography.headingH5
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(height: PoppaSpacing.s12),
                  Text('กรอกข้อมูล',
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textTertiaryDefault)),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight,
                size: 16, color: PoppaColors.iconPrimaryDefault),
          ],
        ),
      ),
    );
  }

  Widget _footer(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        border: Border(top: BorderSide(color: PoppaColors.borderMainSecondary, width: 1)),
      ),
      padding: const EdgeInsets.only(
          top: PoppaSpacing.s16, bottom: PoppaSpacing.s40,
          left: PoppaSpacing.s16, right: PoppaSpacing.s16),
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
              onPressed: onNext,
            ),
          ),
        ],
      ),
    );
  }
}
