import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'register_scaffold.dart';

// ── Loading / analyzing (1:5972) ─────────────────────────────────────────────

/// Full-bleed "analyzing" screen shown after the quiz. Auto-advances via
/// [onDone] after a short delay (the Figma graphic is an animated loader).
class RegisterLoadingScreen extends StatefulWidget {
  const RegisterLoadingScreen({super.key, this.onDone});
  final VoidCallback? onDone;

  @override
  State<RegisterLoadingScreen> createState() => _RegisterLoadingScreenState();
}

class _RegisterLoadingScreenState extends State<RegisterLoadingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))
        ..repeat();

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 2200), () {
      if (mounted) widget.onDone?.call();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: RegisterScaffold.gradient),
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          // Loader pinned to the Figma positions: graphic 215×215 at y=282,
          // caption baseline at y=506 (both measured from the screen top; the
          // status bar above is 47px tall, so subtract it inside this Expanded).
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  top: 282 - 47,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: RotationTransition(
                      turns: _c,
                      child: Image.asset(
                          'assets/illustrations/register_loading.png',
                          width: 215, height: 215),
                    ),
                  ),
                ),
                Positioned(
                  top: 506 - 47,
                  left: 0,
                  right: 0,
                  child: Text('กำลังวิเคราะห์ข้อมูล...',
                      textAlign: TextAlign.center,
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textPrimaryInverse)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Gender select (1:6083) ───────────────────────────────────────────────────

class RegisterGenderScreen extends StatefulWidget {
  const RegisterGenderScreen({super.key, this.onNext, this.onBack});
  final VoidCallback? onNext;
  final VoidCallback? onBack;

  @override
  State<RegisterGenderScreen> createState() => _RegisterGenderScreenState();
}

class _RegisterGenderScreenState extends State<RegisterGenderScreen> {
  static const _options = ['ชาย', 'หญิง', 'อื่น ๆ', 'ไม่ต้องการระบุ'];
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return RegisterScaffold(
      onBack: widget.onBack,
      card: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const RegisterHeader(
            title: 'เพศของคุณ',
            subtitle:
                'เลือกเพศเพื่อช่วยให้เราแนะนำกิจกรรมและชุมชนที่เหมาะกับคุณ ข้อมูลนี้จะไม่แสดงต่อสาธารณะ',
          ),
          const SizedBox(height: PoppaSpacing.s32),
          for (int i = 0; i < _options.length; i++) ...[
            PoppaChoiceTile(
              label: _options[i],
              type: i == _selected ? PoppaChoiceType.select : PoppaChoiceType.normal,
              control: PoppaRadio(selected: i == _selected, onTap: () => setState(() => _selected = i)),
              onTap: () => setState(() => _selected = i),
            ),
            if (i != _options.length - 1) const SizedBox(height: PoppaSpacing.s8),
          ],
          const Spacer(),
          const SizedBox(height: PoppaSpacing.s32),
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

// ── Interests select (1:6266) ────────────────────────────────────────────────

class _InterestGroup {
  const _InterestGroup(this.name, this.desc, this.tags);
  final String name;
  final String desc;
  final List<String> tags;
}

class RegisterInterestsScreen extends StatefulWidget {
  const RegisterInterestsScreen({super.key, this.onNext});
  final VoidCallback? onNext;

  @override
  State<RegisterInterestsScreen> createState() => _RegisterInterestsScreenState();
}

class _RegisterInterestsScreenState extends State<RegisterInterestsScreen> {
  static const _groups = [
    _InterestGroup('Active', 'กิจกรรมเคลื่อนไหว', [
      'วิ่งมาราธอน', 'Fun Run', 'Trail', 'ปั่นจักรยานทางเรียบ', 'เสือภูเขา',
      'โยคะ', 'พิลาทิส', 'แบดมินตัน', 'เทนนิส', 'ฟุตบอล',
    ]),
    _InterestGroup('Wellness', 'สุขภาวะที่ดีทั้งกายใจ', [
      'Ice bath', 'ฝึกสมาธิ', 'กำหนดลมหายใจ', 'Soundhealing',
    ]),
    _InterestGroup('Creative', 'ความคิดสร้างสรรค์ และแรงบันดาลใจ', [
      'คลับหนังสือ', 'Inspiring talk', 'ศิลปะ', 'ดนตรี', 'ถ่ายรูป',
    ]),
    _InterestGroup('Social', 'เชื่อมต่อกับสังคม', [
      'Brunch club', 'Matcha party', 'Travel group', 'Community', 'อาสาสมัคร',
    ]),
  ];

  final Set<String> _selected = {'วิ่งมาราธอน', 'เสือภูเขา', 'Ice bath'};

  @override
  Widget build(BuildContext context) {
    return RegisterScaffold(
      showBack: false,
      card: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const RegisterHeader(
            title: 'คุณสนใจกิจกรรมแบบไหน',
            subtitle: 'เลือกสิ่งที่คุณสนใจ เพื่อให้เราคัดสรรกิจกรรมและชุมชนที่ใช่สำหรับคุณ',
          ),
          const SizedBox(height: PoppaSpacing.s24),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final g in _groups) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(g.name,
                            style: PoppaTypography.headingH4
                                .copyWith(color: PoppaColors.textPrimaryDefault)),
                        const SizedBox(width: PoppaSpacing.s4),
                        Flexible(
                          child: Text(g.desc,
                              style: PoppaTypography.bodyMdRegular
                                  .copyWith(color: PoppaColors.textSecondaryDefault)),
                        ),
                      ],
                    ),
                    const SizedBox(height: PoppaSpacing.s8),
                    Wrap(
                      spacing: PoppaSpacing.s8,
                      runSpacing: PoppaSpacing.s8,
                      children: [
                        for (final t in g.tags)
                          PoppaTag(
                            label: t,
                            selected: _selected.contains(t),
                            onTap: () => setState(() =>
                                _selected.contains(t) ? _selected.remove(t) : _selected.add(t)),
                          ),
                      ],
                    ),
                    const SizedBox(height: PoppaSpacing.s24),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: PoppaSpacing.s8),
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

// ── OTP entry (1:6244) ───────────────────────────────────────────────────────

class RegisterOtpScreen extends StatefulWidget {
  const RegisterOtpScreen({super.key, this.onDone, this.onBack});
  final VoidCallback? onDone;
  final VoidCallback? onBack;

  @override
  State<RegisterOtpScreen> createState() => _RegisterOtpScreenState();
}

class _RegisterOtpScreenState extends State<RegisterOtpScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterScaffold(
      onBack: widget.onBack,
      card: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('กรอกรหัส OTP',
              style: PoppaTypography.headingH2
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
          const SizedBox(height: PoppaSpacing.s8),
          Text('เราได้ส่งรหัส OTP 6 หลัก ให้คุณทาง',
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textSecondaryDefault)),
          const SizedBox(height: PoppaSpacing.s2),
          Row(
            children: [
              Text('+66 98-765-4321',
                  style: PoppaTypography.bodyMdRegular
                      .copyWith(color: PoppaColors.textSecondaryDefault)),
              const SizedBox(width: PoppaSpacing.s8),
              GestureDetector(
                onTap: widget.onBack,
                behavior: HitTestBehavior.opaque,
                child: Text('เปลี่ยน',
                    style: PoppaTypography.linkMd
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
              ),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s24),
          _otpBoxes(),
          const SizedBox(height: PoppaSpacing.s12),
          GestureDetector(
            onTap: () => ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                const SnackBar(
                    content: Text('ส่งรหัส OTP อีกครั้งแล้ว'),
                    duration: Duration(seconds: 1))),
            behavior: HitTestBehavior.opaque,
            child: Text('ส่งอีกครั้งได้ใน 15 วินาที',
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textSecondaryDefault)),
          ),
        ],
      ),
    );
  }

  Widget _otpBoxes() {
    return Stack(
      children: [
        Row(
          children: [
            for (int i = 0; i < 6; i++) ...[
              if (i > 0) const SizedBox(width: PoppaSpacing.s8),
              Expanded(child: _box(i)),
            ],
          ],
        ),
        // Invisible field capturing input across all boxes.
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: _controller,
              focusNode: _focus,
              keyboardType: TextInputType.number,
              maxLength: 6,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (v) {
                setState(() {});
                if (v.length == 6) widget.onDone?.call();
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _box(int i) {
    final text = _controller.text;
    final filled = i < text.length;
    final focused = i == text.length;
    return GestureDetector(
      onTap: () => _focus.requestFocus(),
      child: Container(
        height: 58,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: PoppaColors.surfaceMainPrimary,
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
          border: Border.all(
            color: focused
                ? PoppaColors.borderStrongSecondary // #404040
                : PoppaColors.borderStrongQuaternary, // #d4d4d4
            width: 1,
          ),
        ),
        child: Text(filled ? text[i] : (focused ? '|' : ''),
            style: PoppaTypography.headingH4
                .copyWith(color: PoppaColors.textPrimaryDefault)),
      ),
    );
  }
}
