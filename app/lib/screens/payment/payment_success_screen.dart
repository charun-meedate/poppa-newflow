import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Registration/payment success ("ชำระเงินสำเร็จ"). Not a distinct Figma frame;
/// built consistent with the design system to close the paid-registration
/// journey. A green confirmation, an event summary, and actions to view the
/// ticket (My Activities) or return home.
class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({
    super.key,
    required this.eventTitle,
    required this.poster,
    required this.date,
    required this.amount,
    this.onViewTicket,
    this.onHome,
  });

  final String eventTitle;
  final String poster;
  final String date;
  final String amount;
  final VoidCallback? onViewTicket;
  final VoidCallback? onHome;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(PoppaSpacing.s24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: PoppaColors.surfaceSuccessSubtle,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(LucideIcons.check,
                        size: 48, color: PoppaColors.iconSuccessDefault),
                  ),
                  const SizedBox(height: PoppaSpacing.s24),
                  Text('ชำระเงินสำเร็จ',
                      style: PoppaTypography.headingH2
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(height: PoppaSpacing.s8),
                  Text('คุณลงทะเบียนเข้าร่วมกิจกรรมเรียบร้อยแล้ว\nบัตรของคุณพร้อมใช้งานในกิจกรรมของฉัน',
                      textAlign: TextAlign.center,
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textSecondaryDefault)),
                  const SizedBox(height: PoppaSpacing.s24),
                  _summary(),
                ],
              ),
            ),
          ),
          _footer(),
        ],
      ),
    );
  }

  Widget _summary() {
    return Container(
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        border: Border.all(color: PoppaColors.borderMainTertiary, width: 1),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(PoppaRadius.r8),
            child: Image.asset('assets/illustrations/$poster',
                width: 56, height: 78, fit: BoxFit.cover),
          ),
          const SizedBox(width: PoppaSpacing.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(eventTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: PoppaTypography.headingH5
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                const SizedBox(height: PoppaSpacing.s4),
                Text(date,
                    style: PoppaTypography.bodySmRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
                const SizedBox(height: PoppaSpacing.s4),
                Text(amount,
                    style: PoppaTypography.bodyMdBold
                        .copyWith(color: PoppaColors.textBrandDefault)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _footer() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(color: PoppaColors.surfaceMainPrimary),
      padding: const EdgeInsets.only(
          top: PoppaSpacing.s12, bottom: PoppaSpacing.s40,
          left: PoppaSpacing.s16, right: PoppaSpacing.s16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PoppaButton(
            label: 'ดูบัตรของฉัน',
            type: PoppaButtonType.primary,
            size: PoppaButtonSize.large,
            fullWidth: true,
            onPressed: onViewTicket,
          ),
          const SizedBox(height: PoppaSpacing.s8),
          PoppaButton(
            label: 'กลับหน้าหลัก',
            type: PoppaButtonType.secondary,
            size: PoppaButtonSize.large,
            fullWidth: true,
            onPressed: onHome,
          ),
        ],
      ),
    );
  }
}
