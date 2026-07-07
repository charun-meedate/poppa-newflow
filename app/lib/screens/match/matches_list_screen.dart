import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../chat/chat_thread_screen.dart';
import 'match_profile_screen.dart';

/// "คู่ของฉัน" — people who like you + confirmed matches. Tapping a match opens
/// the chat thread.
class MatchesListScreen extends StatelessWidget {
  const MatchesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    final matches = state.matches;
    final likesYou = state.matchDeck
        .where((p) =>
            state.likesYou(p.id) &&
            !state.passedProfiles.contains(p.id) &&
            !matches.any((m) => m.id == p.id))
        .toList();
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'คู่ของฉัน',
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: (matches.isEmpty && likesYou.isEmpty)
                ? _empty()
                : ListView(
                    padding: const EdgeInsets.all(PoppaSpacing.s16),
                    children: [
                      if (likesYou.isNotEmpty) ...[
                        _sectionTitle('ถูกใจคุณ', likesYou.length),
                        const SizedBox(height: PoppaSpacing.s12),
                        SizedBox(
                          height: 120,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: likesYou.length,
                            separatorBuilder: (_, _) => const SizedBox(width: PoppaSpacing.s12),
                            itemBuilder: (context, i) => _likeYouCard(context, likesYou[i]),
                          ),
                        ),
                        const SizedBox(height: PoppaSpacing.s24),
                      ],
                      _sectionTitle('แมตช์ของคุณ', matches.length),
                      const SizedBox(height: PoppaSpacing.s12),
                      if (matches.isEmpty)
                        Text('ยังไม่มีแมตช์ ลองปัดถูกใจดูสิ 💛',
                            style: PoppaTypography.bodyMdRegular
                                .copyWith(color: PoppaColors.textTertiaryDefault))
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: matches.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: PoppaSpacing.s12,
                            crossAxisSpacing: PoppaSpacing.s12,
                            childAspectRatio: 0.72,
                          ),
                          itemBuilder: (context, i) => _matchCard(context, matches[i]),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String t, int n) => Text('$t ($n)',
      style: PoppaTypography.headingH4.copyWith(color: PoppaColors.textPrimaryDefault));

  Widget _likeYouCard(BuildContext context, MatchProfile p) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => MatchProfileScreen(profile: p))),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 88,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(PoppaRadius.r12),
              child: Image.asset('assets/illustrations/${p.photo}',
                  width: 88, height: 92, fit: BoxFit.cover),
            ),
            const SizedBox(height: PoppaSpacing.s4),
            Text(p.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: PoppaTypography.bodySmMedium
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ],
        ),
      ),
    );
  }

  Widget _matchCard(BuildContext context, MatchProfile p) {
    return GestureDetector(
      onTap: () {
        final id = PoppaScope.read(context).ensureConversation(p.name, p.avatar);
        Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => ChatThreadScreen(conversationId: id)));
      },
      behavior: HitTestBehavior.opaque,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(PoppaRadius.r16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/illustrations/${p.photo}', fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0xCC000000)],
                ),
              ),
            ),
            Positioned(
              left: PoppaSpacing.s12,
              right: PoppaSpacing.s12,
              bottom: PoppaSpacing.s12,
              child: Row(
                children: [
                  Expanded(
                    child: Text('${p.name}, ${p.age}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: PoppaTypography.headingH5
                            .copyWith(color: PoppaColors.textPrimaryInverse)),
                  ),
                  const Icon(LucideIcons.messageCircle,
                      size: 18, color: PoppaColors.iconPrimaryInverse),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _empty() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(LucideIcons.messageCircleHeart,
              size: 64, color: PoppaColors.iconTertiaryDefault),
          const SizedBox(height: PoppaSpacing.s12),
          Text('ยังไม่มีคู่',
              style: PoppaTypography.bodyLgMedium
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
          const SizedBox(height: PoppaSpacing.s4),
          Text('เริ่มปัดหาคู่ที่ไปงานเดียวกันกับคุณ',
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
        ],
      ),
    );
  }
}
