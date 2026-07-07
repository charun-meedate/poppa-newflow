import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'register_scaffold.dart';

const _wolfDesc =
    'สายลุยเดี่ยว สบายใจกว่า ไม่ต้องรอ ไม่ต้องตาม ไม่ต้องอธิบาย '
    'อยากไปเมื่อไหร่ ก็ไปได้ทันที เลือกใช้พลังกับสิ่งที่ใช่ '
    'เริ่มเองได้ ไปต่อเองเป็น';

/// WOLF result intro (Figma 1:6580): the character reveal on the orange
/// gradient with a "ดูรายละเอียด" outline button.
class RegisterWolfIntroScreen extends StatelessWidget {
  const RegisterWolfIntroScreen({super.key, this.onDetails});
  final VoidCallback? onDetails;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: RegisterScaffold.gradient),
      child: Stack(
        children: [
          const Positioned(
            top: 0, left: 0, right: 0,
            child: PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
          ),
          // Small white poppa logo.
          const Positioned(
            top: 95, left: 0, right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image(
                    image: AssetImage(
                        'assets/illustrations/register_logo_mark_white.png'),
                    width: 30, height: 30),
                SizedBox(height: 5),
                Image(
                    image: AssetImage(
                        'assets/illustrations/register_wordmark_white.png'),
                    width: 44, height: 11),
              ],
            ),
          ),
          Positioned(
            top: 150, left: 0, right: 0,
            child: Column(
              children: [
                Text('WOLF',
                    textAlign: TextAlign.center,
                    style: PoppaTypography.displayMd
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
                Text('คนเดียว...ก็เฟี้ยวได้',
                    textAlign: TextAlign.center,
                    style: PoppaTypography.headingH1
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
              ],
            ),
          ),
          const Positioned(
            top: 246, left: 1, width: 389, height: 389,
            child: Image(
                image: AssetImage('assets/illustrations/register_wolf_intro.png'),
                fit: BoxFit.contain),
          ),
          Positioned(
            top: 643, left: 16, width: 358,
            child: Text(thaiWrap(_wolfDesc),
                textAlign: TextAlign.center,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textPrimaryInverse)),
          ),
          Positioned(
            top: 772, left: 28, width: 334,
            child: PoppaButton(
              label: 'ดูรายละเอียด',
              type: PoppaButtonType.outlineWhite,
              size: PoppaButtonSize.medium,
              fullWidth: true,
              onPressed: onDetails,
            ),
          ),
        ],
      ),
    );
  }
}

/// WOLF result details (Figma 1:6646): watermark, character, description card,
/// activity-preference bars, matching-activity list and the final CTA.
class RegisterWolfDetailsScreen extends StatelessWidget {
  const RegisterWolfDetailsScreen({super.key, this.onStart});
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: RegisterScaffold.gradient),
      child: Stack(
        children: [
          // Giant translucent WOLF watermark.
          Positioned(
            top: 100, left: 0, right: 0,
            child: Text('WOLF',
                textAlign: TextAlign.center,
                style: PoppaTypography.displayXl.copyWith(
                    fontSize: 148,
                    height: 1.0,
                    color: PoppaColors.textPrimaryInverse.withValues(alpha: 0.2))),
          ),
          const Positioned(
            top: 0, left: 0, right: 0,
            child: PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
          ),
          Positioned(
            top: 55, left: 0, right: 0,
            child: Text('WOLF',
                textAlign: TextAlign.center,
                style: PoppaTypography.headingH1
                    .copyWith(color: PoppaColors.textPrimaryInverse)),
          ),
          // Character (178) + name pill.
          Positioned(
            top: 103, left: 0, right: 0,
            child: Column(
              children: [
                const Image(
                    image: AssetImage('assets/illustrations/register_wolf.png'),
                    width: 178, height: 178, fit: BoxFit.contain),
                Transform.translate(
                  offset: const Offset(0, -16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: PoppaSpacing.s6),
                    decoration: BoxDecoration(
                      color: PoppaColors.textPrimaryDefault, // #030712
                      borderRadius: BorderRadius.circular(PoppaRadius.rounded),
                    ),
                    child: Text('คนเดียว...ก็เฟี้ยวได้',
                        style: PoppaTypography.bodyMdBold
                            .copyWith(color: PoppaColors.textPrimaryInverse)),
                  ),
                ),
              ],
            ),
          ),
          // Description card.
          _card(
            top: 237, height: 126,
            child: Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Text(
                'สายลุยเดี่ยว สบายใจกว่า ไม่ต้องรอ ไม่ต้องตาม ไม่ต้องอธิบาย\n'
                'อยากไปเมื่อไหร่ ก็ไปได้ทันที เลือกใช้พลังกับสิ่งที่ใช่\n'
                'เริ่มเองได้ ไปต่อเองเป็น',
                textAlign: TextAlign.center,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textSecondaryDefault),
              ),
            ),
          ),
          // Preference bars card.
          _card(
            top: 371, height: 145,
            child: Stack(
              children: [
                Positioned(
                  top: 15, left: 0, right: 0,
                  child: Center(
                    child: Text('ค่าความชอบกิจกรรม',
                        style: PoppaTypography.bodyMdBold
                            .copyWith(color: PoppaColors.textPrimaryDefault)),
                  ),
                ),
                const Positioned(
                  left: 15, top: 43, width: 163,
                  child: _BarColumn(bars: [
                    _Bar('พลังลุย', '85%', 0.722),
                    _Bar('มีแบบแผน', '40%', 0.389),
                  ]),
                ),
                const Positioned(
                  left: 194, top: 43, width: 163,
                  child: _BarColumn(bars: [
                    _Bar('พลังคน', '90%', 0.926),
                    _Bar('ความอยากลอง', '75%', 0.636),
                  ]),
                ),
              ],
            ),
          ),
          // Matching activities card + CTA.
          _card(
            top: 524, height: 304,
            child: Stack(
              children: [
                Positioned(
                  top: 16, left: 0, right: 0,
                  child: Center(
                    child: Text('กิจกรรมคุณน่าจะชอบ',
                        style: PoppaTypography.bodyMdBold
                            .copyWith(color: PoppaColors.textPrimaryDefault)),
                  ),
                ),
                const _ActivityRow(top: 44, category: 'ACTIVE', label: 'วิ่งคนเดียว / ฟิตเนส'),
                const _ActivityRow(top: 92, category: 'Wellness', label: 'เดย์ดูแลตัวเองคนเดียว'),
                const _ActivityRow(top: 140, category: 'Creative', label: 'เรียนสกิลใหม่'),
                const _ActivityRow(top: 188, category: 'Social', label: 'อีเวนต์ที่เข้าออกได้อิสระ'),
                Positioned(
                  top: 244, left: 16, width: 342,
                  child: PoppaButton(
                    label: 'เริ่มใช้งานกันเลย',
                    size: PoppaButtonSize.medium,
                    fullWidth: true,
                    onPressed: onStart,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({required double top, required double height, required Widget child}) {
    return Positioned(
      top: top, left: 8, width: 374, height: height,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: PoppaColors.surfaceMainPrimary,
          borderRadius: BorderRadius.circular(PoppaRadius.r24),
        ),
        child: child,
      ),
    );
  }
}

class _BarColumn extends StatelessWidget {
  const _BarColumn({required this.bars});
  final List<_Bar> bars;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < bars.length; i++) ...[
          if (i > 0) const SizedBox(height: 9),
          bars[i],
        ],
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar(this.label, this.value, this.fraction);
  final String label;
  final String value;
  final double fraction;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
            Text(value,
                style: PoppaTypography.bodySmRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ],
        ),
        const SizedBox(height: PoppaSpacing.s4),
        Container(
          height: 14,
          decoration: BoxDecoration(
            color: PoppaColors.surfaceMainPrimary,
            borderRadius: BorderRadius.circular(PoppaRadius.r24),
            border: Border.all(color: PoppaColors.borderStrongQuaternary, width: 1),
          ),
          padding: const EdgeInsets.all(1),
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: fraction,
              child: Container(
                height: 10,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [Color(0xFFFFDECC), Color(0xFFFF5900)],
                  ),
                  borderRadius: BorderRadius.circular(PoppaRadius.r24),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.top, required this.category, required this.label});
  final double top;
  final String category;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top, left: 16, width: 342, height: 40,
      child: Container(
        decoration: BoxDecoration(
          color: PoppaColors.surfaceBrandSolidSubtle50, // #fff7f2
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 14, top: 10,
              child: Text(category,
                  style: PoppaTypography.bodyMdBold
                      .copyWith(color: PoppaColors.textBrandDefault)),
            ),
            Positioned(
              left: 85, top: 10,
              child: Text(label,
                  style: PoppaTypography.bodyMdRegular
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
            ),
          ],
        ),
      ),
    );
  }
}
