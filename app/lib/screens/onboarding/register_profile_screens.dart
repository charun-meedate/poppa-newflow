import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'register_scaffold.dart';

// ── Upload photo + profile name (Figma 1:5981) ───────────────────────────────

class RegisterUploadScreen extends StatefulWidget {
  const RegisterUploadScreen({super.key, this.onNext});
  final VoidCallback? onNext;

  @override
  State<RegisterUploadScreen> createState() => _RegisterUploadScreenState();
}

class _RegisterUploadScreenState extends State<RegisterUploadScreen> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasName = _name.text.trim().isNotEmpty;
    return RegisterScaffold(
      showBack: false,
      card: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const RegisterHeader(
            title: 'อัพโหลดรูปและตั้งชื่อโปรไฟล์',
            subtitle: 'เลือกรูปภาพและระบุชื่อที่คุณต้องการให้ผู้อื่นเห็น',
          ),
          const SizedBox(height: PoppaSpacing.s40),
          Center(child: _avatarPicker()),
          const SizedBox(height: PoppaSpacing.s32),
          _nameField(hasName),
          const Spacer(),
          PoppaButton(
            label: 'ต่อไป',
            size: PoppaButtonSize.medium,
            fullWidth: true,
            enabled: hasName,
            onPressed: hasName ? widget.onNext : null,
          ),
        ],
      ),
    );
  }

  Widget _avatarPicker() {
    return GestureDetector(
      onTap: () => ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          const SnackBar(
              content: Text('เลือกรูปโปรไฟล์'),
              duration: Duration(seconds: 1))),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
      width: 120,
      height: 132,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: const BoxDecoration(
              color: PoppaColors.surfaceMainSecondary,
              shape: BoxShape.circle,
            ),
            child: const Icon(LucideIcons.user,
                size: 48, color: PoppaColors.iconSecondaryDefault),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s6),
              decoration: BoxDecoration(
                color: PoppaColors.surfaceMainPrimary,
                borderRadius: BorderRadius.circular(PoppaRadius.rounded),
                boxShadow: const [
                  BoxShadow(
                      color: Color(0x1A000000), blurRadius: 8, offset: Offset(0, 2)),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(LucideIcons.plus,
                      size: 16, color: PoppaColors.iconPrimaryDefault),
                  const SizedBox(width: PoppaSpacing.s4),
                  Text('เพิ่ม',
                      style: PoppaTypography.buttonMd
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _nameField(bool hasName) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s14),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        border: Border.all(color: PoppaColors.borderStrongQuaternary, width: 1),
      ),
      child: TextField(
        controller: _name,
        onChanged: (_) => setState(() {}),
        cursorColor: PoppaColors.surfaceBrandSolidDefault,
        style: PoppaTypography.bodyMdRegular
            .copyWith(color: PoppaColors.textPrimaryDefault),
        decoration: InputDecoration.collapsed(
          hintText: 'ชื่อโปรไฟล์',
          hintStyle: PoppaTypography.bodyMdRegular
              .copyWith(color: PoppaColors.textTertiaryDefault),
        ),
      ),
    );
  }
}

// ── Birthday picker (Figma 1:6045) ───────────────────────────────────────────

const _thMonths = [
  'มกราคม', 'กุมภาพันธ์', 'มีนาคม', 'เมษายน', 'พฤษภาคม', 'มิถุนายน',
  'กรกฎาคม', 'สิงหาคม', 'กันยายน', 'ตุลาคม', 'พฤศจิกายน', 'ธันวาคม',
];

class RegisterBirthdateScreen extends StatefulWidget {
  const RegisterBirthdateScreen({super.key, this.onNext, this.onBack});
  final VoidCallback? onNext;
  final VoidCallback? onBack;

  @override
  State<RegisterBirthdateScreen> createState() => _RegisterBirthdateScreenState();
}

class _RegisterBirthdateScreenState extends State<RegisterBirthdateScreen> {
  // Default selection matches Figma: 17 มีนาคม 2006.
  late final _dayCtrl = FixedExtentScrollController(initialItem: 16); // day 17
  late final _monthCtrl = FixedExtentScrollController(initialItem: 2); // มีนาคม
  late final _yearCtrl = FixedExtentScrollController(initialItem: 2006 - 1970);

  @override
  void dispose() {
    _dayCtrl.dispose();
    _monthCtrl.dispose();
    _yearCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterScaffold(
      onBack: widget.onBack,
      card: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const RegisterHeader(
            title: 'วันเกิดของคุณ',
            subtitle:
                'ใช้เพื่อยืนยันอายุและแนะนำกิจกรรมที่เหมาะกับคุณ ข้อมูลนี้จะไม่แสดงต่อสาธารณะ',
          ),
          const SizedBox(height: PoppaSpacing.s48),
          _DatePicker(
            dayCtrl: _dayCtrl,
            monthCtrl: _monthCtrl,
            yearCtrl: _yearCtrl,
          ),
          const Spacer(),
          PoppaButton(
            label: 'ต่อไป',
            size: PoppaButtonSize.medium,
            fullWidth: true,
            onPressed: widget.onNext,
          ),
        ],
      ),
    );
  }
}

class _DatePicker extends StatelessWidget {
  const _DatePicker({
    required this.dayCtrl,
    required this.monthCtrl,
    required this.yearCtrl,
  });
  final FixedExtentScrollController dayCtrl;
  final FixedExtentScrollController monthCtrl;
  final FixedExtentScrollController yearCtrl;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 202,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Center selection highlight band (Figma "Month and year overlap").
          Center(
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: PoppaColors.surfaceBrandSolidSubtle50, // #fff7f2
                borderRadius: BorderRadius.circular(PoppaRadius.r12),
              ),
            ),
          ),
          Row(
            children: [
              const SizedBox(width: 56),
              _wheel(
                controller: dayCtrl,
                width: 20,
                align: TextAlign.center,
                count: 31,
                label: (i) => '${i + 1}',
              ),
              const SizedBox(width: 37), // 113-56-20
              _wheel(
                controller: monthCtrl,
                width: 84,
                align: TextAlign.left,
                count: 12,
                label: (i) => _thMonths[i],
              ),
              const SizedBox(width: 37), // 234-113-84
              _wheel(
                controller: yearCtrl,
                width: 44,
                align: TextAlign.left,
                count: 100,
                label: (i) => '${1970 + i}',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _wheel({
    required FixedExtentScrollController controller,
    required double width,
    required TextAlign align,
    required int count,
    required String Function(int) label,
  }) {
    return SizedBox(
      width: width,
      height: 202,
      child: ShaderMask(
        shaderCallback: (rect) => const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x00000000),
            Color(0xFF000000),
            Color(0xFF000000),
            Color(0x00000000),
          ],
          stops: [0.0, 0.32, 0.68, 1.0],
        ).createShader(rect),
        blendMode: BlendMode.dstIn,
        child: ListWheelScrollView.useDelegate(
          controller: controller,
          itemExtent: 30,
          diameterRatio: 100, // nearly flat, like the Figma list
          physics: const FixedExtentScrollPhysics(),
          childDelegate: ListWheelChildBuilderDelegate(
            childCount: count,
            builder: (context, i) => Align(
              alignment: align == TextAlign.center
                  ? Alignment.center
                  : Alignment.centerLeft,
              child: Text(
                label(i),
                textAlign: align,
                style: PoppaTypography.bodyLgRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── "Find your character" quiz intro (Figma 1:6321) ──────────────────────────

class RegisterCharacterIntroScreen extends StatelessWidget {
  const RegisterCharacterIntroScreen({super.key, this.onStart, this.onBack});
  final VoidCallback? onStart;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return RegisterScaffold(
      showBack: false,
      card: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text.rich(
            TextSpan(children: [
              TextSpan(
                  text: 'ค้นหา',
                  style: PoppaTypography.headingH2
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
              TextSpan(
                  text: 'คาแรกเตอร์',
                  style: PoppaTypography.headingH2
                      .copyWith(color: PoppaColors.textBrandDefault)),
              TextSpan(
                  text: 'ของคุณ',
                  style: PoppaTypography.headingH2
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
            ]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Text('ตอบคำถามเพื่อค้นหาว่าคุณคือคาแรกเตอร์ไหน',
              textAlign: TextAlign.center,
              style: PoppaTypography.bodyLgRegular
                  .copyWith(color: PoppaColors.textSecondaryDefault)),
          Expanded(
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 320,
                    height: 320,
                    decoration: const BoxDecoration(
                      color: PoppaColors.surfaceBrandTransparent10pct, // #ff59001a
                      shape: BoxShape.circle,
                    ),
                  ),
                  Image.asset('assets/illustrations/register_character.png',
                      fit: BoxFit.contain),
                ],
              ),
            ),
          ),
          PoppaButton(
            label: 'เริ่มกันเลย !',
            size: PoppaButtonSize.medium,
            fullWidth: true,
            onPressed: onStart,
          ),
        ],
      ),
    );
  }
}
