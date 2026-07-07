import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Choose a payment method ("เลือกวิธีชำระเงิน"). Not a distinct Figma frame
/// (the Payment section only designs the review screen) — built consistent with
/// the design system so the paid registration journey can complete.
class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key, required this.amount, this.onPay});

  final String amount;
  final VoidCallback? onPay;

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int _method = 0;

  static const _methods = [
    [LucideIcons.qrCode, 'PromptPay QR', 'สแกนจ่ายผ่านแอปธนาคาร'],
    [LucideIcons.creditCard, 'บัตรเครดิต / เดบิต', 'Visa, Mastercard, JCB'],
    [LucideIcons.wallet, 'TrueMoney Wallet', 'จ่ายผ่านกระเป๋าเงินอิเล็กทรอนิกส์'],
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainSecondary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'เลือกวิธีชำระเงิน',
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              children: [
                for (int i = 0; i < _methods.length; i++) _methodTile(i),
              ],
            ),
          ),
          _footer(),
        ],
      ),
    );
  }

  Widget _methodTile(int i) {
    final selected = _method == i;
    final m = _methods[i];
    return GestureDetector(
      onTap: () => setState(() => _method = i),
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: PoppaSpacing.s12),
        padding: const EdgeInsets.all(PoppaSpacing.s16),
        decoration: BoxDecoration(
          color: PoppaColors.surfaceMainPrimary,
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
          border: Border.all(
            color: selected
                ? PoppaColors.borderBrandDefault
                : PoppaColors.borderMainTertiary,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(m[0] as IconData, size: 24, color: PoppaColors.iconPrimaryDefault),
            const SizedBox(width: PoppaSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m[1] as String,
                      style: PoppaTypography.headingH5
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(height: PoppaSpacing.s2),
                  Text(m[2] as String,
                      style: PoppaTypography.bodySmRegular
                          .copyWith(color: PoppaColors.textSecondaryDefault)),
                ],
              ),
            ),
            Icon(
              selected ? LucideIcons.circleCheck : LucideIcons.circle,
              size: 22,
              color: selected
                  ? PoppaColors.iconBrandDefault
                  : PoppaColors.iconTertiaryDefault,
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
                Text('ยอดชำระ',
                    style: PoppaTypography.bodySmRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
                Text(widget.amount,
                    style: PoppaTypography.headingH4
                        .copyWith(color: PoppaColors.textBrandDefault)),
              ],
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          SizedBox(
            width: 160,
            child: PoppaButton(
              label: 'ชำระเงิน',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.medium,
              fullWidth: true,
              onPressed: widget.onPay,
            ),
          ),
        ],
      ),
    );
  }
}
