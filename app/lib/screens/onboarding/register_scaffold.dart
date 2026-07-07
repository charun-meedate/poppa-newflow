import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Shared chrome for register/onboarding form screens: the orange gradient
/// background, status bar, an optional translucent circular back button, and a
/// white rounded (r24) card holding the screen's content.
class RegisterScaffold extends StatelessWidget {
  const RegisterScaffold({
    super.key,
    required this.card,
    this.showBack = true,
    this.onBack,
    this.cardExpands = true,
  });

  final Widget card;
  final bool showBack;
  final VoidCallback? onBack;

  /// When true the card fills remaining height (flex); else it hugs content.
  final bool cardExpands;

  static const gradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFA652), Color(0xFFFF5900)],
  );

  @override
  Widget build(BuildContext context) {
    final cardWrap = Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.all(Radius.circular(PoppaRadius.r24)),
      ),
      clipBehavior: Clip.antiAlias,
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s20, vertical: PoppaSpacing.s24),
      child: card,
    );

    return DecoratedBox(
      decoration: const BoxDecoration(gradient: gradient),
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
          if (showBack)
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: PoppaSpacing.s8, vertical: PoppaSpacing.s16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: onBack ?? () => Navigator.of(context).maybePop(),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                          color: PoppaColors.surfaceOverlay50pct, shape: BoxShape.circle),
                      child: const Icon(LucideIcons.arrowLeft,
                          size: 20, color: PoppaColors.iconPrimaryInverse),
                    ),
                  ),
                ],
              ),
            )
          else
            const SizedBox(height: PoppaSpacing.s16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                  PoppaSpacing.s8, 0, PoppaSpacing.s8, PoppaSpacing.s24),
              child: cardExpands
                  ? cardWrap
                  : Align(alignment: Alignment.topCenter, child: cardWrap),
            ),
          ),
        ],
      ),
    );
  }
}

/// Standard register-card header: bold title + secondary subtitle.
class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(thaiWrap(title),
            style: PoppaTypography.headingH2
                .copyWith(color: PoppaColors.textPrimaryDefault)),
        const SizedBox(height: PoppaSpacing.s8),
        Text(thaiWrap(subtitle),
            style: PoppaTypography.bodyMdRegular
                .copyWith(color: PoppaColors.textSecondaryDefault)),
      ],
    );
  }
}
