import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../../widgets/app_bottom_nav.dart';
import 'chat_thread_screen.dart';

/// Chat / messages — conversation list. Not in Figma; built consistent with the
/// design system. Reads [PoppaAppState.conversations]; each row opens a thread.
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key, this.onNavTap});

  final ValueChanged<int>? onNavTap;

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    final convos = state.conversations;
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          _header(),
          Expanded(
            child: convos.isEmpty
                ? _empty()
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s8),
                    itemCount: convos.length,
                    separatorBuilder: (_, _) => const Padding(
                      padding: EdgeInsets.only(left: 72),
                      child: Divider(
                          height: 1, color: PoppaColors.borderMainSecondary),
                    ),
                    itemBuilder: (context, i) => _row(context, convos[i]),
                  ),
          ),
          AppBottomNav(currentIndex: 3, onChanged: onNavTap),
        ],
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(PoppaSpacing.s16, PoppaSpacing.s16,
          PoppaSpacing.s16, PoppaSpacing.s8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('ข้อความ',
              style: PoppaTypography.headingH2.copyWith(
                color: const Color(0xFF0D0D0D),
                letterSpacing: -0.15,
                height: 1.5,
              )),
          Builder(
            builder: (context) => GestureDetector(
              onTap: () => _newChat(context),
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: PoppaColors.surfaceMainSecondary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(LucideIcons.penLine,
                    size: 20, color: PoppaColors.iconPrimaryDefault),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _newChat(BuildContext context) {
    const contacts = [
      ['Alex Albon', 'createpost_avatar1.png'],
      ['Marvin McKinney', 'createpost_avatar2.png'],
      ['Lando Norris', 'home_avatar1.png'],
      ['Charles Leclerc', 'home_avatar2.png'],
      ['George Russell', 'home_avatar1.png'],
    ];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: PoppaColors.surfaceMainPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(PoppaRadius.r24)),
      ),
      builder: (sheetCtx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: PoppaSpacing.s12),
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: PoppaColors.surfaceStrongQuaternary,
                borderRadius: BorderRadius.circular(PoppaRadius.rounded),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: Row(children: [
                Text('เริ่มการสนทนาใหม่',
                    style: PoppaTypography.headingH4
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
              ]),
            ),
            for (final c in contacts)
              GestureDetector(
                onTap: () {
                  final id = PoppaScope.read(sheetCtx)
                      .ensureConversation(c[0], c[1]);
                  Navigator.of(sheetCtx).pop();
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => ChatThreadScreen(conversationId: id)));
                },
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s8),
                  child: Row(
                    children: [
                      PoppaImage.avatar(
                          image: AssetImage('assets/illustrations/${c[1]}'),
                          size: 44),
                      const SizedBox(width: PoppaSpacing.s12),
                      Text(c[0],
                          style: PoppaTypography.headingH5
                              .copyWith(color: PoppaColors.textPrimaryDefault)),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: PoppaSpacing.s16),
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
          const Icon(LucideIcons.messageCircle,
              size: 64, color: PoppaColors.iconTertiaryDefault),
          const SizedBox(height: PoppaSpacing.s12),
          Text('ยังไม่มีข้อความ',
              style: PoppaTypography.bodyLgMedium
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
          const SizedBox(height: PoppaSpacing.s4),
          Text('เริ่มพูดคุยกับเพื่อนนักวิ่งของคุณ',
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, Conversation c) {
    final unread = c.unread > 0;
    return GestureDetector(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => ChatThreadScreen(conversationId: c.id))),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s12),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                PoppaImage.avatar(
                    image: AssetImage('assets/illustrations/${c.avatar}'), size: 48),
                if (c.online)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: PoppaColors.surfaceSuccessDefault,
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: PoppaColors.surfaceMainPrimary, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: PoppaSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: PoppaTypography.headingH5
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(height: PoppaSpacing.s2),
                  Text(c.lastMessage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: (unread
                              ? PoppaTypography.bodySmMedium
                              : PoppaTypography.bodySmRegular)
                          .copyWith(
                              color: unread
                                  ? PoppaColors.textPrimaryDefault
                                  : PoppaColors.textSecondaryDefault)),
                ],
              ),
            ),
            const SizedBox(width: PoppaSpacing.s8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(c.lastTime,
                    style: PoppaTypography.bodyXsRegular
                        .copyWith(color: PoppaColors.textTertiaryDefault)),
                const SizedBox(height: PoppaSpacing.s4),
                if (unread)
                  Container(
                    constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: const BoxDecoration(
                      color: PoppaColors.surfaceBrandSolidDefault,
                      shape: BoxShape.circle,
                    ),
                    child: Text('${c.unread}',
                        style: PoppaTypography.labelSmMedium
                            .copyWith(color: PoppaColors.textPrimaryInverse)),
                  )
                else
                  const SizedBox(height: 18),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
