import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// A single swipeable profile card in the "หาคู่" deck. Full-bleed photo with a
/// bottom gradient, name/age, distance, the event they're attending, bio, and
/// interest chips. Shows LIKE / NOPE stamps while being dragged.
class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.profile,
    this.likeOpacity = 0,
    this.nopeOpacity = 0,
  });

  final MatchProfile profile;
  final double likeOpacity;
  final double nopeOpacity;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(PoppaRadius.r24),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/illustrations/${profile.photo}', fit: BoxFit.cover),
          // Bottom gradient for text legibility.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [Color(0x00000000), Color(0xE6000000)],
              ),
            ),
          ),
          // Distance pill (top-left).
          Positioned(
            top: PoppaSpacing.s16,
            left: PoppaSpacing.s16,
            child: _pill(LucideIcons.mapPin, 'ห่าง ${profile.distanceKm} กม.'),
          ),
          // Info block (bottom).
          Positioned(
            left: PoppaSpacing.s16,
            right: PoppaSpacing.s16,
            bottom: PoppaSpacing.s16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Flexible(
                      child: Text(profile.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: PoppaTypography.headingH1
                              .copyWith(color: PoppaColors.textPrimaryInverse)),
                    ),
                    const SizedBox(width: PoppaSpacing.s8),
                    Text('${profile.age}',
                        style: PoppaTypography.headingH3
                            .copyWith(color: PoppaColors.textPrimaryInverse)),
                  ],
                ),
                const SizedBox(height: PoppaSpacing.s8),
                _pill(LucideIcons.calendarHeart, profile.event, dark: true),
                const SizedBox(height: PoppaSpacing.s8),
                Text(profile.bio,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: PoppaTypography.bodyMdRegular
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
                const SizedBox(height: PoppaSpacing.s8),
                Wrap(
                  spacing: PoppaSpacing.s6,
                  runSpacing: PoppaSpacing.s6,
                  children: [
                    for (final i in profile.interests) _interest(i),
                  ],
                ),
              ],
            ),
          ),
          // LIKE / NOPE stamps.
          Positioned(
            top: 40,
            left: 24,
            child: Opacity(opacity: likeOpacity, child: _stamp('ถูกใจ', PoppaColors.iconSuccessDefault)),
          ),
          Positioned(
            top: 40,
            right: 24,
            child: Opacity(opacity: nopeOpacity, child: _stamp('ผ่าน', PoppaColors.iconDangerDefault)),
          ),
        ],
      ),
    );
  }

  Widget _pill(IconData icon, String text, {bool dark = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s10, vertical: PoppaSpacing.s6),
      decoration: BoxDecoration(
        color: dark ? PoppaColors.surfaceOverlay50pct : PoppaColors.surfaceOverlay30pct,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: PoppaColors.iconPrimaryInverse),
          const SizedBox(width: PoppaSpacing.s4),
          Flexible(
            child: Text(text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PoppaTypography.labelSmMedium
                    .copyWith(color: PoppaColors.textPrimaryInverse)),
          ),
        ],
      ),
    );
  }

  Widget _interest(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s10, vertical: PoppaSpacing.s4),
      decoration: BoxDecoration(
        color: const Color(0x33FFFFFF),
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
        border: Border.all(color: const Color(0x66FFFFFF), width: 1),
      ),
      child: Text(label,
          style: PoppaTypography.labelSmMedium
              .copyWith(color: PoppaColors.textPrimaryInverse)),
    );
  }

  Widget _stamp(String text, Color color) {
    return Transform.rotate(
      angle: -0.3,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(PoppaRadius.r8),
          border: Border.all(color: color, width: 4),
        ),
        child: Text(text,
            style: PoppaTypography.headingH2.copyWith(color: color)),
      ),
    );
  }
}
