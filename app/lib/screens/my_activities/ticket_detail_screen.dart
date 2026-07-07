import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Ticket detail ("บัตร"). Figma 1:61440 / Ticket component 1:61447. A blurred
/// full-bleed poster background under a dark scrim, a dark top bar, and a
/// centred ticket card: poster thumbnail overlapping the top, event details,
/// an applicant info table, and a QR code with a "บันทึก" button. The card has
/// perforation notches on both sides between the info table and the QR block.
class TicketDetailScreen extends StatelessWidget {
  const TicketDetailScreen(
      {super.key, this.poster = 'payment_poster.png', this.registrationId});

  final String poster;
  final String? registrationId;

  static const _rows = [
    ['ชื่อ-นามสกุล', 'Alex Albon'],
    ['บัตร', '5 KM Fun Run'],
    ['ประเภท', 'Regular'],
    ['ราคา', 'Early Bird 700 บาท'],
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceStrongPrimary,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Blurred poster backdrop + dark scrim.
          ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: 30, sigmaY: 30),
            child: Image.asset('assets/illustrations/$poster', fit: BoxFit.cover),
          ),
          const ColoredBox(color: Color(0xCC000000)),
          Column(
            children: [
              const PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
              _topBar(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s16),
                  child: Center(child: _ticket(context)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return SizedBox(
      height: 72,
      child: Padding(
        padding: const EdgeInsets.all(PoppaSpacing.s16),
        child: Row(
          children: [
            _circleBtn(LucideIcons.arrowLeft, () => Navigator.of(context).maybePop()),
            Expanded(
              child: Text('บัตร',
                  textAlign: TextAlign.center,
                  style: PoppaTypography.headingH4
                      .copyWith(color: PoppaColors.textPrimaryInverse)),
            ),
            _circleBtn(LucideIcons.ellipsis, () => _showOptions(context)),
          ],
        ),
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
            color: PoppaColors.surfaceOverlay30pct, shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: PoppaColors.iconPrimaryInverse),
      ),
    );
  }

  void _cancelRegistration(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dctx) => AlertDialog(
        backgroundColor: PoppaColors.surfaceMainPrimary,
        title: Text('ยกเลิกการสมัคร?',
            style: PoppaTypography.headingH4
                .copyWith(color: PoppaColors.textPrimaryDefault)),
        content: Text('การยกเลิกอาจมีเงื่อนไขการคืนเงินตามผู้จัดงาน',
            style: PoppaTypography.bodyMdRegular
                .copyWith(color: PoppaColors.textSecondaryDefault)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dctx).pop(),
            child: Text('ไม่ยกเลิก',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textSecondaryDefault)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dctx).pop();
              if (registrationId != null) {
                PoppaScope.read(context)
                    .setRegistrationStatus(registrationId!, RegStatus.cancelled);
              }
              Navigator.of(context).maybePop();
              ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
                  content: Text('ยกเลิกการสมัครแล้ว'),
                  duration: Duration(seconds: 1)));
            },
            child: Text('ยกเลิกการสมัคร',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textDangerDefault)),
          ),
        ],
      ),
    );
  }

  void _saveQr(BuildContext context) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
      content: Text('บันทึก QR Code ลงในอัลบั้มแล้ว'),
      duration: Duration(seconds: 1),
    ));
  }

  void _showOptions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: PoppaColors.surfaceMainPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(PoppaRadius.r24)),
      ),
      builder: (sheetCtx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: PoppaSpacing.s12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: PoppaColors.surfaceStrongQuaternary,
                borderRadius: BorderRadius.circular(PoppaRadius.rounded),
              ),
            ),
            _sheetRow(sheetCtx, LucideIcons.share2, 'แชร์บัตร',
                () => _saveQr(context)),
            _sheetRow(sheetCtx, LucideIcons.download, 'บันทึก QR Code',
                () => _saveQr(context)),
            _sheetRow(sheetCtx, LucideIcons.circleX, 'ยกเลิกการสมัคร',
                () => _cancelRegistration(context), danger: true),
            const SizedBox(height: PoppaSpacing.s16),
          ],
        ),
      ),
    );
  }

  Widget _sheetRow(BuildContext sheetCtx, IconData icon, String label,
      VoidCallback onTap,
      {bool danger = false}) {
    final color = danger
        ? PoppaColors.textDangerDefault
        : PoppaColors.textPrimaryDefault;
    return GestureDetector(
      onTap: () {
        Navigator.of(sheetCtx).pop();
        onTap();
      },
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s16),
        child: Row(
          children: [
            Icon(icon,
                size: 20,
                color: danger
                    ? PoppaColors.iconDangerDefault
                    : PoppaColors.iconPrimaryDefault),
            const SizedBox(width: PoppaSpacing.s12),
            Text(label,
                style: PoppaTypography.bodyLgRegular.copyWith(color: color)),
          ],
        ),
      ),
    );
  }

  Widget _ticket(BuildContext context) {
    return SizedBox(
      width: 318,
      child: Column(
        children: [
          // Poster thumbnail overlapping the card top.
          Transform.translate(
            offset: const Offset(0, 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(PoppaRadius.r8),
              child: Image.asset('assets/illustrations/$poster',
                  width: 99, height: 125, fit: BoxFit.cover),
            ),
          ),
          _CardWithNotches(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Event details.
                Padding(
                  padding: const EdgeInsets.fromLTRB(PoppaSpacing.s16,
                      PoppaSpacing.s32, PoppaSpacing.s16, PoppaSpacing.s12),
                  child: Column(
                    children: [
                      Text('Awaken Bangkok Midnight Marathon 2025',
                          textAlign: TextAlign.center,
                          style: PoppaTypography.headingH5
                              .copyWith(color: PoppaColors.textPrimaryDefault)),
                      const SizedBox(height: PoppaSpacing.s4),
                      _centerLine(LucideIcons.mapPin, 'ถนนสนามไชย, กรุงเทพมหานคร'),
                      _centerLine(LucideIcons.calendarDays, 'อาทิตย์ 21 ธันวาคม 2025'),
                    ],
                  ),
                ),
                _dashed(),
                // Applicant info table.
                Padding(
                  padding: const EdgeInsets.fromLTRB(PoppaSpacing.s24,
                      PoppaSpacing.s12, PoppaSpacing.s24, PoppaSpacing.s16),
                  child: Column(
                    children: [
                      for (int i = 0; i < _rows.length; i++)
                        _infoRow(_rows[i][0], _rows[i][1], last: i == _rows.length - 1),
                    ],
                  ),
                ),
                _dashed(),
                // QR + save.
                Padding(
                  padding: const EdgeInsets.fromLTRB(PoppaSpacing.s16,
                      PoppaSpacing.s16, PoppaSpacing.s16, PoppaSpacing.s12),
                  child: Column(
                    children: [
                      Image.asset('assets/illustrations/ticket_qr.png',
                          width: 72, height: 72),
                      const SizedBox(height: PoppaSpacing.s8),
                      Text('ใช้ QR Code นี้เพื่อแสกนเข้างาน',
                          style: PoppaTypography.bodySmRegular
                              .copyWith(color: PoppaColors.textSecondaryDefault)),
                      const SizedBox(height: PoppaSpacing.s8),
                      GestureDetector(
                        onTap: () => _saveQr(context),
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          height: 36,
                          padding: const EdgeInsets.symmetric(
                              horizontal: PoppaSpacing.s12),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: PoppaColors.borderMainSecondary, width: 1),
                            borderRadius: BorderRadius.circular(PoppaRadius.r12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(LucideIcons.download,
                                  size: 14, color: PoppaColors.iconPrimaryDefault),
                              const SizedBox(width: PoppaSpacing.s4),
                              Text('บันทึก',
                                  style: PoppaTypography.buttonMd.copyWith(
                                      color: PoppaColors.textPrimaryDefault)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _centerLine(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: PoppaSpacing.s2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 12, color: PoppaColors.iconSecondaryDefault),
          const SizedBox(width: PoppaSpacing.s4),
          Flexible(
            child: Text(text,
                textAlign: TextAlign.center,
                style: PoppaTypography.bodySmRegular
                    .copyWith(color: PoppaColors.textSecondaryDefault)),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value, {required bool last}) {
    return Container(
      decoration: last
          ? null
          : const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: PoppaColors.borderMainSecondary, width: 1),
              ),
            ),
      padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textSecondaryDefault)),
          Text(value,
              style: PoppaTypography.bodyMdMedium
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ],
      ),
    );
  }

  Widget _dashed() {
    return LayoutBuilder(
      builder: (context, c) {
        const dash = 6.0;
        const gap = 4.0;
        final count = (c.maxWidth / (dash + gap)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            count,
            (_) => Container(
                width: dash, height: 1, color: PoppaColors.borderMainSecondary),
          ),
        );
      },
    );
  }
}

/// White rounded ticket body with a semicircular perforation notch cut into the
/// left and right edges (aligned to the divider before the QR block).
class _CardWithNotches extends StatelessWidget {
  const _CardWithNotches({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _NotchClipper(),
      child: ColoredBox(color: PoppaColors.surfaceMainPrimary, child: child),
    );
  }
}

class _NotchClipper extends CustomClipper<Path> {
  static const _r = 12.0; // corner radius
  static const _notchR = 12.0; // perforation radius
  // Notch centre measured up from the bottom (QR block height ≈ 150px).
  static const _notchFromBottom = 150.0;

  @override
  Path getClip(Size size) {
    final notchY = size.height - _notchFromBottom;
    final path = Path()
      ..moveTo(_r, 0)
      ..lineTo(size.width - _r, 0)
      ..arcToPoint(Offset(size.width, _r), radius: const Radius.circular(_r))
      ..lineTo(size.width, notchY - _notchR)
      ..arcToPoint(Offset(size.width, notchY + _notchR),
          radius: const Radius.circular(_notchR), clockwise: false)
      ..lineTo(size.width, size.height - _r)
      ..arcToPoint(Offset(size.width - _r, size.height),
          radius: const Radius.circular(_r))
      ..lineTo(_r, size.height)
      ..arcToPoint(Offset(0, size.height - _r), radius: const Radius.circular(_r))
      ..lineTo(0, notchY + _notchR)
      ..arcToPoint(Offset(0, notchY - _notchR),
          radius: const Radius.circular(_notchR), clockwise: false)
      ..lineTo(0, _r)
      ..arcToPoint(const Offset(_r, 0), radius: const Radius.circular(_r))
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
