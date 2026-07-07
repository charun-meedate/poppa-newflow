import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import 'match_overlay.dart';

/// Full profile detail for a "หาคู่" candidate. Photo header + about, event,
/// interests, and pass/like actions.
class MatchProfileScreen extends StatelessWidget {
  const MatchProfileScreen({super.key, required this.profile});

  final MatchProfile profile;

  void _decide(BuildContext context, bool like) {
    final state = PoppaScope.read(context);
    if (like) {
      final matched = state.likeProfile(profile);
      Navigator.of(context).maybePop();
      if (matched) showMatchOverlay(context, profile);
    } else {
      state.passProfile(profile);
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      AspectRatio(
                        aspectRatio: 3 / 4,
                        child: Image.asset('assets/illustrations/${profile.photo}',
                            fit: BoxFit.cover, width: double.infinity),
                      ),
                      const Positioned(
                        top: 0, left: 0, right: 0,
                        child: PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
                      ),
                      Positioned(
                        top: 47 + PoppaSpacing.s8,
                        left: PoppaSpacing.s16,
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).maybePop(),
                          behavior: HitTestBehavior.opaque,
                          child: Container(
                            width: 40, height: 40, alignment: Alignment.center,
                            decoration: const BoxDecoration(
                                color: PoppaColors.surfaceOverlay50pct, shape: BoxShape.circle),
                            child: const Icon(LucideIcons.arrowLeft,
                                size: 20, color: PoppaColors.iconPrimaryInverse),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(PoppaSpacing.s16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(profile.name,
                                style: PoppaTypography.headingH1
                                    .copyWith(color: PoppaColors.textPrimaryDefault)),
                            const SizedBox(width: PoppaSpacing.s8),
                            Text('${profile.age}',
                                style: PoppaTypography.headingH3
                                    .copyWith(color: PoppaColors.textSecondaryDefault)),
                            const Spacer(),
                            if (PoppaScope.of(context).likesYou(profile.id))
                              _badge('ถูกใจคุณ'),
                          ],
                        ),
                        const SizedBox(height: PoppaSpacing.s8),
                        _row(LucideIcons.mapPin, 'ห่างจากคุณ ${profile.distanceKm} กม.'),
                        const SizedBox(height: PoppaSpacing.s8),
                        _row(LucideIcons.calendarHeart, 'กำลังจะไป ${profile.event}'),
                        const SizedBox(height: PoppaSpacing.s16),
                        Text('เกี่ยวกับฉัน',
                            style: PoppaTypography.headingH4
                                .copyWith(color: PoppaColors.textPrimaryDefault)),
                        const SizedBox(height: PoppaSpacing.s4),
                        Text(profile.bio,
                            style: PoppaTypography.bodyMdRegular.copyWith(
                                color: PoppaColors.textSecondaryDefault, height: 1.5)),
                        const SizedBox(height: PoppaSpacing.s16),
                        Text('ความสนใจ',
                            style: PoppaTypography.headingH4
                                .copyWith(color: PoppaColors.textPrimaryDefault)),
                        const SizedBox(height: PoppaSpacing.s8),
                        Wrap(
                          spacing: PoppaSpacing.s8,
                          runSpacing: PoppaSpacing.s8,
                          children: [
                            for (final i in profile.interests)
                              PoppaTag(label: i, family: PoppaTagFamily.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _actions(context),
        ],
      ),
    );
  }

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s10, vertical: PoppaSpacing.s4),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceBrandSolidSubtle50,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite, size: 12, color: PoppaColors.iconBrandDefault),
          const SizedBox(width: PoppaSpacing.s4),
          Text(text,
              style: PoppaTypography.labelMdMedium
                  .copyWith(color: PoppaColors.textBrandDefault)),
        ],
      ),
    );
  }

  Widget _row(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: PoppaColors.iconSecondaryDefault),
        const SizedBox(width: PoppaSpacing.s8),
        Expanded(
          child: Text(text,
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ),
      ],
    );
  }

  Widget _actions(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        border: Border(top: BorderSide(color: PoppaColors.borderMainSecondary, width: 1)),
      ),
      padding: const EdgeInsets.only(
          left: PoppaSpacing.s24, right: PoppaSpacing.s24,
          top: PoppaSpacing.s12, bottom: PoppaSpacing.s40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _btn(Icons.close, 64, PoppaColors.iconPrimaryDefault,
              PoppaColors.surfaceMainSecondary, () => _decide(context, false)),
          _btn(Icons.favorite, 64, PoppaColors.iconPrimaryInverse,
              PoppaColors.surfaceBrandSolidDefault, () => _decide(context, true)),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, double size, Color fg, Color bg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: size, height: size, alignment: Alignment.center,
        decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
        child: Icon(icon, size: size * 0.42, color: fg),
      ),
    );
  }
}
