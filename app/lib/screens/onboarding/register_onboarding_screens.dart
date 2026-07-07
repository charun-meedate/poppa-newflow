import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../common/legal_screen.dart';
import 'register_scaffold.dart';

void _openLegal(BuildContext context, String title) => Navigator.of(context)
    .push(MaterialPageRoute(builder: (_) => LegalScreen(title: title)));

/// Opening splash (Figma 1:6159): full-bleed orange gradient + Poppa logo mark.
/// Auto-advances to the intro slides.
class RegisterSplashScreen extends StatefulWidget {
  const RegisterSplashScreen({super.key, this.onDone});
  final VoidCallback? onDone;

  @override
  State<RegisterSplashScreen> createState() => _RegisterSplashScreenState();
}

class _RegisterSplashScreenState extends State<RegisterSplashScreen> {
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) widget.onDone?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFA652), Color(0xFFFF5900)],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image(
              image: AssetImage(
                  'assets/illustrations/register_logo_mark_white.png'),
              width: 140, height: 143,
            ),
            SizedBox(height: PoppaSpacing.s16),
            Image(
              image:
                  AssetImage('assets/illustrations/register_wordmark_white.png'),
              width: 132, height: 33,
            ),
          ],
        ),
      ),
    );
  }
}

/// One intro slide's content (Figma 1:6162 / 6174 / 6186).
class IntroSlide {
  const IntroSlide({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
  });
  final String image;
  final String title;
  final String subtitle;
  final String buttonLabel;
}

const List<IntroSlide> registerIntroSlides = [
  IntroSlide(
    image: 'register_slide1.jpg',
    title: 'เชื่อมต่อกับผู้คน',
    subtitle: 'พบปะคนใหม่ ๆ  ผ่านกิจกรรมหลากหลายรูปแบบ',
    buttonLabel: 'ถัดไป',
  ),
  IntroSlide(
    image: 'register_slide2.jpg',
    title: 'ทุกก้าวเริ่มต้นได้ที่นี่',
    subtitle: 'เลือกสิ่งที่ใช่ แล้วออกไปสัมผัสประสบการณ์จริง',
    buttonLabel: 'ถัดไป',
  ),
  IntroSlide(
    image: 'register_slide3.jpg',
    title: 'พื้นที่ของคนไลฟ์สไตล์เดียวกัน',
    subtitle: 'เข้าร่วมและเป็นส่วนหนึ่งของชุมชนที่ใช่สำหรับคุณ',
    buttonLabel: 'เข้าใช้งาน',
  ),
];

/// The 3-slide intro carousel (swipe or tap the button). Figma 1:6162–6186.
class RegisterIntroScreen extends StatefulWidget {
  const RegisterIntroScreen({super.key, this.onDone});
  final VoidCallback? onDone;

  @override
  State<RegisterIntroScreen> createState() => _RegisterIntroScreenState();
}

class _RegisterIntroScreenState extends State<RegisterIntroScreen> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _advance() {
    if (_page < registerIntroSlides.length - 1) {
      _controller.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    } else {
      widget.onDone?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          controller: _controller,
          itemCount: registerIntroSlides.length,
          onPageChanged: (i) => setState(() => _page = i),
          itemBuilder: (_, i) => _SlideView(
            slide: registerIntroSlides[i],
            index: i,
            total: registerIntroSlides.length,
            onNext: _advance,
          ),
        ),
      ],
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({
    required this.slide,
    required this.index,
    required this.total,
    required this.onNext,
  });
  final IntroSlide slide;
  final int index;
  final int total;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset('assets/illustrations/${slide.image}', fit: BoxFit.cover),
        const Positioned(
          top: 0, left: 0, right: 0,
          child: PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
        ),
        // Bottom blur-gradient overlay (Figma: h346, transparent → black 70%).
        Positioned(
          left: 0, right: 0, bottom: 0, height: 346,
          child: ClipRect(
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x00000000), Color(0xB3000000)],
                  ),
                ),
              ),
            ),
          ),
        ),
        // Bottom content: title + subtitle + dots + button.
        Positioned(
          left: 0, right: 0, bottom: 0,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
                PoppaSpacing.s16, 0, PoppaSpacing.s16, PoppaSpacing.s48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(slide.title,
                    textAlign: TextAlign.center,
                    style: PoppaTypography.headingH1
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
                const SizedBox(height: PoppaSpacing.s8),
                Text(thaiWrap(slide.subtitle),
                    textAlign: TextAlign.center,
                    style: PoppaTypography.bodyLgRegular
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
                const SizedBox(height: PoppaSpacing.s40),
                _Dots(index: index, total: total),
                const SizedBox(height: PoppaSpacing.s40),
                PoppaButton(
                  label: slide.buttonLabel,
                  size: PoppaButtonSize.medium,
                  fullWidth: true,
                  onPressed: onNext,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Welcome / phone-login (Figma 1:6198): orange gradient with the white Poppa
/// logo, a white card holding the phone-number field, "ส่งรหัส OTP", social
/// sign-in buttons and the terms links.
class RegisterPhoneScreen extends StatelessWidget {
  const RegisterPhoneScreen({super.key, this.onSendOtp});
  final VoidCallback? onSendOtp;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: RegisterScaffold.gradient),
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                  left: PoppaSpacing.s8, right: PoppaSpacing.s8, bottom: PoppaSpacing.s24),
              child: Column(
                children: [
                  // Logo block (Figma 300px, vertically centered logo + wordmark).
                  SizedBox(
                    height: 300,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Image(
                            image: AssetImage(
                                'assets/illustrations/register_logo_mark_white.png'),
                            width: 116, height: 118,
                          ),
                          SizedBox(height: PoppaSpacing.s12),
                          Image(
                            image: AssetImage(
                                'assets/illustrations/register_wordmark_white.png'),
                            width: 99, height: 24,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s24),
                      decoration: BoxDecoration(
                        color: PoppaColors.surfaceMainPrimary,
                        borderRadius: BorderRadius.circular(PoppaRadius.r24),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Welcome text
                          Text('ยินดีต้อนรับ',
                              textAlign: TextAlign.center,
                              style: PoppaTypography.headingH2
                                  .copyWith(color: PoppaColors.textPrimaryDefault)),
                          const SizedBox(height: PoppaSpacing.s8),
                          Text('เข้าสู่ระบบหรือสมัครสมาชิกด้วยช่องทางที่ต้องการ',
                              textAlign: TextAlign.center,
                              style: PoppaTypography.bodyLgRegular
                                  .copyWith(color: PoppaColors.textPrimaryDefault)),
                          const SizedBox(height: PoppaSpacing.s32),
                          // Phone input
                          _PhoneField(),
                          const SizedBox(height: PoppaSpacing.s16),
                          PoppaButton(
                            label: 'ส่งรหัส OTP',
                            size: PoppaButtonSize.medium,
                            fullWidth: true,
                            onPressed: onSendOtp,
                          ),
                          const SizedBox(height: PoppaSpacing.s32),
                          _OrDivider(),
                          const SizedBox(height: PoppaSpacing.s32),
                          _SocialRow(onTap: onSendOtp),
                          const Spacer(),
                          _TermsText(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhoneField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s14),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
        border: Border.all(color: PoppaColors.borderStrongQuaternary, width: 1),
      ),
      child: Row(
        children: [
          const PoppaFlag('TH', size: 20),
          const SizedBox(width: PoppaSpacing.s8),
          Text('TH +66',
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textSecondaryDefault)),
          const SizedBox(width: PoppaSpacing.s16),
          Expanded(
            child: TextField(
              keyboardType: TextInputType.phone,
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textPrimaryDefault),
              decoration: InputDecoration.collapsed(
                hintText: 'เข้าสู่ระบบด้วยเบอร์โทรศัพท์',
                hintStyle: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textTertiaryDefault),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Container(height: 1, color: PoppaColors.borderMainTertiary),
    );
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
          child: Text('หรือ',
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ),
        line,
      ],
    );
  }
}

class _SocialRow extends StatelessWidget {
  const _SocialRow({this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _circle(
          bg: PoppaColors.surfaceSocialApplePrimary,
          padding: PoppaSpacing.s8,
          child: const PoppaBrandLogo(PoppaBrand.appleWhite, height: 32),
        ),
        const SizedBox(width: PoppaSpacing.s32),
        _circle(
          bg: PoppaColors.surfaceMainPrimary,
          border: true,
          padding: PoppaSpacing.s6,
          child: const PoppaBrandLogo(PoppaBrand.google, height: 36),
        ),
        const SizedBox(width: PoppaSpacing.s32),
        _circle(
          bg: PoppaColors.surfaceMainPrimary,
          padding: 0,
          child: const PoppaBrandLogo(PoppaBrand.lineIcon, height: 48),
        ),
      ],
    );
  }

  Widget _circle({
    required Color bg,
    required double padding,
    required Widget child,
    bool border = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 48,
        height: 48,
        padding: EdgeInsets.all(padding),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          border: border
              ? Border.all(color: PoppaColors.borderStrongQuaternary, width: 1)
              : null,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _TermsText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final base = PoppaTypography.bodyMdRegular
        .copyWith(color: PoppaColors.textSecondaryDefault);
    final link = base.copyWith(decoration: TextDecoration.underline);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: GestureDetector(
            onTap: () => _openLegal(context, 'ข้อกำหนดในการให้บริการ'),
            child: Text('ข้อกำหนดในการให้บริการ', style: link),
          ),
        ),
        Text(' และ', style: base),
        Flexible(
          child: GestureDetector(
            onTap: () => _openLegal(context, 'นโยบายความเป็นส่วนตัว'),
            child: Text(' นโยบายความเป็นส่วนตัว', style: link),
          ),
        ),
      ],
    );
  }
}

/// Terms & Conditions consent (Figma 1:6770 unchecked / 1:6808 checked): white
/// logo on the orange gradient with a bottom card holding the consent checkbox
/// and a "ต่อไป" button that enables once accepted.
class RegisterTermsScreen extends StatefulWidget {
  const RegisterTermsScreen({super.key, this.onAccept});
  final VoidCallback? onAccept;

  @override
  State<RegisterTermsScreen> createState() => _RegisterTermsScreenState();
}

class _RegisterTermsScreenState extends State<RegisterTermsScreen> {
  bool _accepted = false;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: RegisterScaffold.gradient),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const Positioned(
            top: 0, left: 0, right: 0,
            child: PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
          ),
          // Centered white logo in the upper area (Figma: y≈220 abs).
          const Positioned(
            top: 220, left: 0, right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image(
                  image: AssetImage(
                      'assets/illustrations/register_logo_mark_white.png'),
                  width: 116, height: 118,
                ),
                SizedBox(height: PoppaSpacing.s12),
                Image(
                  image: AssetImage(
                      'assets/illustrations/register_wordmark_white.png'),
                  width: 99, height: 24,
                ),
              ],
            ),
          ),
          // Bottom consent card.
          Positioned(
            left: PoppaSpacing.s8,
            right: PoppaSpacing.s8,
            bottom: PoppaSpacing.s24,
            child: Container(
              padding: const EdgeInsets.all(PoppaSpacing.s24),
              decoration: BoxDecoration(
                color: PoppaColors.surfaceMainPrimary,
                borderRadius: BorderRadius.circular(PoppaRadius.r24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('ข้อกำหนดและเงื่อนไขการใช้งาน',
                      style: PoppaTypography.headingH2
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(height: PoppaSpacing.s8),
                  Text(
                      thaiWrap(
                          'โปรดอ่านและยอมรับข้อกำหนดการใช้งาน และนโยบายคุ้มครองความเป็นส่วนตัว'),
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textSecondaryDefault)),
                  const SizedBox(height: PoppaSpacing.s40),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: PoppaCheckbox(
                          selected: _accepted,
                          onTap: () => setState(() => _accepted = !_accepted),
                        ),
                      ),
                      const SizedBox(width: PoppaSpacing.s8),
                      Expanded(child: _consentLabel()),
                    ],
                  ),
                  const SizedBox(height: PoppaSpacing.s16),
                  PoppaButton(
                    label: 'ต่อไป',
                    size: PoppaButtonSize.medium,
                    fullWidth: true,
                    enabled: _accepted,
                    onPressed: _accepted ? widget.onAccept : null,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _consentLabel() {
    final base = PoppaTypography.bodyMdRegular
        .copyWith(color: PoppaColors.textPrimaryDefault);
    final link = base.copyWith(decoration: TextDecoration.underline);
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text('ฉันยอมรับ', style: base),
        GestureDetector(
          onTap: () => _openLegal(context, 'ข้อกำหนดและเงื่อนไขการใช้งาน'),
          child: Text('ข้อกำหนดและเงื่อนไขการใช้งาน', style: link),
        ),
        Text(' และ', style: base),
        GestureDetector(
          onTap: () => _openLegal(context, 'นโยบายคุ้มครองความเป็นส่วนตัว'),
          child: Text('นโยบายคุ้มครองความเป็นส่วนตัว', style: link),
        ),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.index, required this.total});
  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(width: PoppaSpacing.s8),
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == index
                  ? PoppaColors.surfaceMainPrimary
                  : PoppaColors.surfaceMainPrimary.withValues(alpha: 0.4),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ],
    );
  }
}
