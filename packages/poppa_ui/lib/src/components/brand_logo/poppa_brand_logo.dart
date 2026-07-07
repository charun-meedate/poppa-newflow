import 'package:flutter/widgets.dart';

/// Third-party brand logos from the Figma "Brand logo" page — social sign-in
/// (Apple/Google/LINE/Facebook/Messenger) and Thai payment/banking marks.
///
/// These are official partner logos: respect their native aspect ratio (set
/// [height], not a square box) and never recolor. Pick the white variant on
/// dark backgrounds.
enum PoppaBrand {
  appleBlack,
  appleWhite,
  google,
  lineIcon,
  lineWordmark,
  facebookBlue,
  facebookWhite,
  messengerBlue,
  messengerBlack,
  messengerWhite,
  thaiQrMark,
  thaiQrFull,
  promptpay,
  trueMoney,
  bankKplus,
  bankScb,
  bankBbl,
  bankKma,
  bankNext,
}

/// Renders a [PoppaBrand] logo (bundled PNG @4x). Provide [height]; width
/// follows the logo's native aspect ratio.
class PoppaBrandLogo extends StatelessWidget {
  const PoppaBrandLogo(this.brand, {super.key, this.height = 24});

  final PoppaBrand brand;
  final double height;

  static const Map<PoppaBrand, String> _assets = {
    PoppaBrand.appleBlack: 'apple_black',
    PoppaBrand.appleWhite: 'apple_white',
    PoppaBrand.google: 'google',
    PoppaBrand.lineIcon: 'line_icon',
    PoppaBrand.lineWordmark: 'line_wordmark',
    PoppaBrand.facebookBlue: 'facebook_blue',
    PoppaBrand.facebookWhite: 'facebook_white',
    PoppaBrand.messengerBlue: 'messenger_blue',
    PoppaBrand.messengerBlack: 'messenger_black',
    PoppaBrand.messengerWhite: 'messenger_white',
    PoppaBrand.thaiQrMark: 'thai_qr_mark',
    PoppaBrand.thaiQrFull: 'thai_qr_full',
    PoppaBrand.promptpay: 'promptpay',
    PoppaBrand.trueMoney: 'truemoney',
    PoppaBrand.bankKplus: 'bank_kplus',
    PoppaBrand.bankScb: 'bank_scb',
    PoppaBrand.bankBbl: 'bank_bbl',
    PoppaBrand.bankKma: 'bank_kma',
    PoppaBrand.bankNext: 'bank_next',
  };

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/brand/${_assets[brand]!}.png',
      package: 'poppa_ui',
      height: height,
      fit: BoxFit.contain,
    );
  }
}
