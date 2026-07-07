import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Join event — ticket-type select ("เลือกประเภทบัตร และจำนวน"). Figma 1:44980.
///
/// Scrollable list of ticket cards (each with a quantity stepper, Regular/VIP
/// tag, optional low-stock banner or sold-out state) over the white→grey
/// gradient, with a running total + "ต่อไป" CTA footer.
class JoinEventTicketScreen extends StatefulWidget {
  const JoinEventTicketScreen({super.key, this.onNext});

  final VoidCallback? onNext;

  @override
  State<JoinEventTicketScreen> createState() => _JoinEventTicketScreenState();
}

class _Ticket {
  const _Ticket({
    required this.title,
    required this.tier, // 'Regular' | 'VIP'
    required this.perks,
    required this.earlyBird,
    required this.normal,
    this.banner,
    this.soldOut = false,
  });
  final String title;
  final String tier;
  final List<String> perks;
  final int earlyBird;
  final int normal;
  final String? banner;
  final bool soldOut;
}

class _JoinEventTicketScreenState extends State<JoinEventTicketScreen> {
  static const _regularPerks = [
    'เสื้อวิ่งแข่ง',
    'BIB (หมายเลขประจำตัวนักวิ่ง)',
    'เหรียญรางวัล',
  ];
  static const _vipPerks = [
    'เสื้อวิ่งแข่ง',
    'BIB (หมายเลขประจำตัวนักวิ่ง)',
    'เหรียญรางวัล',
    'เสื้อโปโล Limited Edition',
    'กระเป๋าผ้ารักโลก',
  ];

  late final List<_Ticket> _tickets = const [
    _Ticket(title: '5 KM Fun Run', tier: 'Regular', perks: _regularPerks, earlyBird: 700, normal: 1000),
    _Ticket(title: '10 KM Mini Marathon', tier: 'Regular', perks: _regularPerks, earlyBird: 900, normal: 1200, banner: '10 ที่สุดท้าย'),
    _Ticket(title: '21.1 KM Half Marathon', tier: 'Regular', perks: _regularPerks, earlyBird: 1100, normal: 1400, soldOut: true),
    _Ticket(title: '42.195 KM Marathon', tier: 'Regular', perks: _regularPerks, earlyBird: 1300, normal: 1600),
    _Ticket(title: '5 KM Fun Run', tier: 'VIP', perks: _vipPerks, earlyBird: 2000, normal: 2500),
    _Ticket(title: '10 KM Mini Marathon', tier: 'VIP', perks: _vipPerks, earlyBird: 3000, normal: 3500),
  ];

  late final List<int> _qty = List<int>.filled(_tickets.length, 0);

  String _filter = 'ทั้งหมด'; // ทั้งหมด | Regular | VIP
  List<int> get _visible => [
        for (var i = 0; i < _tickets.length; i++)
          if (_filter == 'ทั้งหมด' || _tickets[i].tier == _filter) i,
      ];

  int get _count => _qty.fold(0, (a, b) => a + b);
  int get _total {
    var t = 0;
    for (var i = 0; i < _tickets.length; i++) {
      t += _qty[i] * _tickets[i].earlyBird;
    }
    return t;
  }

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
            title: 'เลือกประเภทบัตร และจำนวน',
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s8),
            child: Row(
              children: [
                _filterChip('ทั้งหมด'),
                const SizedBox(width: PoppaSpacing.s8),
                _filterChip('Regular'),
                const SizedBox(width: PoppaSpacing.s8),
                _filterChip('VIP'),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.only(
                  left: PoppaSpacing.s12, right: PoppaSpacing.s12,
                  top: PoppaSpacing.s8, bottom: PoppaSpacing.s12),
              itemCount: _visible.length,
              separatorBuilder: (_, _) => const SizedBox(height: PoppaSpacing.s8),
              itemBuilder: (context, idx) => _ticketCard(_visible[idx]),
            ),
          ),
          _footer(),
        ],
      ),
    );
  }

  Widget _filterChip(String label) {
    return GestureDetector(
      onTap: () => setState(() => _filter = label),
      behavior: HitTestBehavior.opaque,
      child: PoppaTag(
          label: label,
          family: PoppaTagFamily.black,
          selected: _filter == label),
    );
  }

  Widget _ticketCard(int i) {
    final t = _tickets[i];
    final disabled = t.soldOut;
    final textColor = disabled ? PoppaColors.textDisabledDefault : PoppaColors.textPrimaryDefault;
    final card = Container(
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        border: disabled ? null : Border.all(color: PoppaColors.borderMainTertiary, width: 1),
        boxShadow: const [BoxShadow(color: Color(0x14000000), offset: Offset(0, 1), blurRadius: 8)],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (t.banner != null)
            Container(
              width: double.infinity,
              color: PoppaColors.surfaceBrandSolidDefault,
              padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s6),
              alignment: Alignment.center,
              child: Text(t.banner!,
                  style: PoppaTypography.bodyMdMedium
                      .copyWith(color: PoppaColors.textPrimaryInverse)),
            ),
          Padding(
            padding: EdgeInsets.fromLTRB(PoppaSpacing.s16,
                t.banner != null ? PoppaSpacing.s10 : PoppaSpacing.s16,
                PoppaSpacing.s16, PoppaSpacing.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: PoppaSpacing.s12),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: PoppaColors.borderMainSecondary, width: 1)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(t.title,
                                style: PoppaTypography.headingH3.copyWith(color: textColor)),
                          ),
                          const SizedBox(width: PoppaSpacing.s8),
                          _tierTag(t.tier),
                        ],
                      ),
                      const SizedBox(height: PoppaSpacing.s8),
                      for (final p in t.perks)
                        Padding(
                          padding: const EdgeInsets.only(left: 5, bottom: 2),
                          child: Text('•  $p',
                              style: PoppaTypography.bodyMdRegular.copyWith(
                                  color: disabled
                                      ? PoppaColors.textDisabledDefault
                                      : PoppaColors.textSecondaryDefault)),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: PoppaSpacing.s12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Early Bird',
                              style: PoppaTypography.bodySmBold.copyWith(
                                  color: disabled ? PoppaColors.textDisabledDefault : PoppaColors.textBrandDefault)),
                          Text('${_fmt(t.earlyBird)} บาท',
                              style: PoppaTypography.headingH3.copyWith(
                                  color: disabled ? PoppaColors.textDisabledDefault : PoppaColors.textBrandDefault)),
                          Row(
                            children: [
                              Text('ราคาปกติ ',
                                  style: PoppaTypography.bodySmRegular
                                      .copyWith(color: PoppaColors.textSecondaryDefault)),
                              Text('${_fmt(t.normal)} บาท',
                                  style: PoppaTypography.bodySmRegular.copyWith(
                                      color: PoppaColors.textSecondaryDefault,
                                      decoration: TextDecoration.lineThrough)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    if (!disabled) _stepper(i),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (!disabled) return card;
    return Stack(
      alignment: Alignment.center,
      children: [
        Opacity(opacity: 0.7, child: card),
        Transform.rotate(
          angle: -0.2618, // -15°
          child: Text('SOLD OUT',
              style: PoppaTypography.displaySm.copyWith(
                  color: PoppaColors.textBrandDefault.withValues(alpha: 0.3),
                  fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _tierTag(String tier) {
    final vip = tier == 'VIP';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s10, vertical: PoppaSpacing.s4),
      decoration: BoxDecoration(
        color: vip ? PoppaColors.surfaceBrandSolidSubtle50 : PoppaColors.surfaceMainSecondary,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
      ),
      child: Text(tier,
          style: PoppaTypography.labelMdMedium.copyWith(
              color: vip ? PoppaColors.textBrandDefault : PoppaColors.textPrimaryDefault)),
    );
  }

  Widget _stepper(int i) {
    return Row(
      children: [
        _circleBtn(LucideIcons.minus,
            filled: false,
            onTap: _qty[i] > 0 ? () => setState(() => _qty[i]--) : null),
        SizedBox(
          width: 32,
          child: Text('${_qty[i]}',
              textAlign: TextAlign.center,
              style: PoppaTypography.headingH3
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ),
        _circleBtn(LucideIcons.plus, filled: true, onTap: () => setState(() => _qty[i]++)),
      ],
    );
  }

  Widget _circleBtn(IconData icon, {required bool filled, VoidCallback? onTap}) {
    final enabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(PoppaSpacing.s8),
        decoration: BoxDecoration(
          color: filled && enabled
              ? PoppaColors.surfaceBrandSolidDefault
              : PoppaColors.surfaceMainDisabled,
          shape: BoxShape.circle,
        ),
        child: Icon(icon,
            size: 16,
            color: filled && enabled
                ? PoppaColors.iconPrimaryInverse
                : (enabled ? PoppaColors.iconPrimaryDefault : PoppaColors.iconDisabledDefault)),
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
                Text('${_fmt(_total)} บาท',
                    style: PoppaTypography.headingH4
                        .copyWith(color: PoppaColors.textBrandDefault)),
                const SizedBox(height: PoppaSpacing.s2),
                Text('ยอดรวมทั้งหมด $_count รายการ',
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
              enabled: _count > 0,
              onPressed: widget.onNext,
            ),
          ),
        ],
      ),
    );
  }

  String _fmt(int n) {
    final s = n.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}
