import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../../widgets/app_bottom_nav.dart';
import 'match_card.dart';
import 'match_overlay.dart';
import 'match_preferences_screen.dart';
import 'match_profile_screen.dart';
import 'matches_list_screen.dart';

/// "หาคู่" — find a partner at events. A swipeable deck of people attending
/// events. Not in Figma; built consistent with the Poppa design system.
class MatchScreen extends StatefulWidget {
  const MatchScreen({super.key, this.onNavTap});

  final ValueChanged<int>? onNavTap;

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> with SingleTickerProviderStateMixin {
  Offset _drag = Offset.zero;
  late final AnimationController _anim;
  Animation<Offset>? _fly;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 280))
      ..addListener(() {
        if (_fly != null) setState(() => _drag = _fly!.value);
      });
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  List<MatchProfile> get _deck {
    final s = PoppaScope.of(context);
    return s.matchDeck
        .where((p) => !s.likedProfiles.contains(p.id) && !s.passedProfiles.contains(p.id))
        .toList();
  }

  void _snapBack() {
    _fly = _anim.drive(Tween(begin: _drag, end: Offset.zero));
    _anim.forward(from: 0);
  }

  void _decide(MatchProfile p, bool like) {
    final w = MediaQuery.of(context).size.width;
    final target = Offset(like ? w * 1.4 : -w * 1.4, _drag.dy);
    _fly = _anim.drive(Tween(begin: _drag, end: target));
    _anim.forward(from: 0).then((_) {
      if (!mounted) return;
      _fly = null;
      _drag = Offset.zero;
      final state = PoppaScope.read(context);
      if (like) {
        final matched = state.likeProfile(p);
        if (matched && mounted) showMatchOverlay(context, p);
      } else {
        state.passProfile(p);
      }
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    final deck = _deck;
    return ColoredBox(
      color: PoppaColors.surfaceMainSecondary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          _header(context, state),
          Expanded(
            child: deck.isEmpty
                ? _empty()
                : Padding(
                    padding: const EdgeInsets.fromLTRB(
                        PoppaSpacing.s16, PoppaSpacing.s8, PoppaSpacing.s16, PoppaSpacing.s8),
                    child: _deckStack(deck),
                  ),
          ),
          if (deck.isNotEmpty) _actions(deck.first),
          AppBottomNav(currentIndex: 5, onChanged: widget.onNavTap),
        ],
      ),
    );
  }

  Widget _header(BuildContext context, PoppaAppState state) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          PoppaSpacing.s16, PoppaSpacing.s8, PoppaSpacing.s16, PoppaSpacing.s8),
      child: Row(
        children: [
          const Icon(LucideIcons.heartHandshake,
              size: 26, color: PoppaColors.iconBrandDefault),
          const SizedBox(width: PoppaSpacing.s8),
          Text('หาคู่',
              style: PoppaTypography.headingH2.copyWith(
                  color: const Color(0xFF0D0D0D), letterSpacing: -0.15, height: 1.5)),
          const Spacer(),
          _circleIcon(LucideIcons.slidersHorizontal, () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const MatchPreferencesScreen()))),
          const SizedBox(width: PoppaSpacing.s8),
          _matchesButton(context, state),
        ],
      ),
    );
  }

  Widget _matchesButton(BuildContext context, PoppaAppState state) {
    final n = state.matches.length;
    return GestureDetector(
      onTap: () => Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const MatchesListScreen())),
      behavior: HitTestBehavior.opaque,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 40, height: 40, alignment: Alignment.center,
            decoration: const BoxDecoration(
                color: PoppaColors.surfaceMainPrimary, shape: BoxShape.circle),
            child: const Icon(LucideIcons.messageCircleHeart,
                size: 20, color: PoppaColors.iconPrimaryDefault),
          ),
          if (n > 0)
            Positioned(
              right: -4, top: -4,
              child: Container(
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: const BoxDecoration(
                    color: PoppaColors.surfaceBrandSolidDefault, shape: BoxShape.circle),
                child: Text('$n',
                    style: PoppaTypography.labelSmMedium
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _circleIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40, height: 40, alignment: Alignment.center,
        decoration: const BoxDecoration(
            color: PoppaColors.surfaceMainPrimary, shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: PoppaColors.iconPrimaryDefault),
      ),
    );
  }

  Widget _deckStack(List<MatchProfile> deck) {
    return LayoutBuilder(builder: (context, c) {
      final top = deck.first;
      final w = c.maxWidth;
      final angle = (_drag.dx / w) * 0.35;
      final likeOpacity = (_drag.dx / 120).clamp(0.0, 1.0);
      final nopeOpacity = (-_drag.dx / 120).clamp(0.0, 1.0);
      return Stack(
        alignment: Alignment.center,
        children: [
          // Next card behind (scaled up as top card leaves).
          if (deck.length > 1)
            Transform.scale(
              scale: 0.94 + 0.06 * (_drag.dx.abs() / w).clamp(0.0, 1.0),
              child: MatchCard(profile: deck[1]),
            ),
          // Top card (draggable).
          Transform.translate(
            offset: _drag,
            child: Transform.rotate(
              angle: angle,
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => MatchProfileScreen(profile: top))),
                onPanUpdate: (d) => setState(() => _drag += d.delta),
                onPanEnd: (_) {
                  if (_drag.dx.abs() > 110) {
                    _decide(top, _drag.dx > 0);
                  } else {
                    _snapBack();
                  }
                },
                child: MatchCard(
                  profile: top,
                  likeOpacity: likeOpacity,
                  nopeOpacity: nopeOpacity,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _actions(MatchProfile top) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s24, vertical: PoppaSpacing.s12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _actionBtn(LucideIcons.x, 64, PoppaColors.iconPrimaryDefault,
              PoppaColors.surfaceMainPrimary, () => _decide(top, false)),
          _actionBtn(LucideIcons.star, 52, PoppaColors.iconPrimaryInverse,
              const Color(0xFF3B82F6), () => _decide(top, true)),
          _actionBtn(Icons.favorite, 64, PoppaColors.iconPrimaryInverse,
              PoppaColors.surfaceBrandSolidDefault, () => _decide(top, true)),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, double size, Color fg, Color bg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: size, height: size, alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Icon(icon, size: size * 0.42, color: fg),
      ),
    );
  }

  Widget _empty() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(LucideIcons.heartHandshake,
              size: 64, color: PoppaColors.iconTertiaryDefault),
          const SizedBox(height: PoppaSpacing.s12),
          Text('ดูครบทุกคนแล้ว',
              style: PoppaTypography.bodyLgMedium
                  .copyWith(color: PoppaColors.textSecondaryDefault)),
          const SizedBox(height: PoppaSpacing.s4),
          Text('กลับมาดูคนใหม่ ๆ ในกิจกรรมถัดไปนะ',
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
        ],
      ),
    );
  }
}
