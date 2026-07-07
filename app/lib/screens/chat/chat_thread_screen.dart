import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// A 1:1 chat thread. Not in Figma — built consistent with the design system
/// (Poppa tokens). Message bubbles (mine = brand, theirs = grey) + an input
/// bar wired to [PoppaAppState.sendMessage].
class ChatThreadScreen extends StatefulWidget {
  const ChatThreadScreen({super.key, required this.conversationId});

  final String conversationId;

  @override
  State<ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends State<ChatThreadScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      PoppaScope.read(context).markRead(widget.conversationId);
      _jumpToBottom();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _jumpToBottom() {
    if (_scroll.hasClients) {
      _scroll.jumpTo(_scroll.position.maxScrollExtent);
    }
  }

  void _send() {
    final text = _controller.text;
    if (text.trim().isEmpty) return;
    PoppaScope.read(context).sendMessage(widget.conversationId, text);
    _controller.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _jumpToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    final convo = state.conversation(widget.conversationId);
    if (convo == null) {
      return const ColoredBox(color: PoppaColors.surfaceMainPrimary);
    }
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          _header(context, convo),
          const Divider(height: 1, color: PoppaColors.borderMainSecondary),
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              itemCount: convo.messages.length,
              itemBuilder: (context, i) => _bubble(convo, convo.messages[i]),
            ),
          ),
          _inputBar(),
        ],
      ),
    );
  }

  Widget _header(BuildContext context, Conversation convo) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                  color: PoppaColors.surfaceMainSecondary, shape: BoxShape.circle),
              child: const Icon(LucideIcons.arrowLeft,
                  size: 20, color: PoppaColors.iconPrimaryDefault),
            ),
          ),
          const SizedBox(width: PoppaSpacing.s8),
          PoppaImage.avatar(
              image: AssetImage('assets/illustrations/${convo.avatar}'), size: 40),
          const SizedBox(width: PoppaSpacing.s8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(convo.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PoppaTypography.headingH5
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                Text(convo.online ? 'ออนไลน์' : 'ออฟไลน์',
                    style: PoppaTypography.bodyXsRegular.copyWith(
                        color: convo.online
                            ? PoppaColors.textSuccessDefault
                            : PoppaColors.textSecondaryDefault)),
              ],
            ),
          ),
          _circle(LucideIcons.phone,
              () => _toast('กำลังโทร... 📞')),
          const SizedBox(width: PoppaSpacing.s8),
          _circle(LucideIcons.ellipsisVertical, _showThreadMenu),
        ],
      ),
    );
  }

  void _toast(String msg) => ScaffoldMessenger.maybeOf(context)
      ?.showSnackBar(SnackBar(content: Text(msg), duration: const Duration(seconds: 1)));

  void _showThreadMenu() {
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
            _menuRow(sheetCtx, LucideIcons.userX, 'บล็อกผู้ใช้', 'บล็อกแล้ว'),
            _menuRow(sheetCtx, LucideIcons.bellOff, 'ปิดการแจ้งเตือน', 'ปิดการแจ้งเตือนแล้ว'),
            _menuRow(sheetCtx, LucideIcons.flag, 'รายงาน', 'รับเรื่องรายงานแล้ว'),
            const SizedBox(height: PoppaSpacing.s16),
          ],
        ),
      ),
    );
  }

  Widget _menuRow(BuildContext sheetCtx, IconData icon, String label, String done) {
    return GestureDetector(
      onTap: () {
        Navigator.of(sheetCtx).pop();
        _toast(done);
      },
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
            horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s16),
        child: Row(
          children: [
            Icon(icon, size: 20, color: PoppaColors.iconPrimaryDefault),
            const SizedBox(width: PoppaSpacing.s12),
            Text(label,
                style: PoppaTypography.bodyLgRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ],
        ),
      ),
    );
  }

  Widget _circle(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        child: Icon(icon, size: 20, color: PoppaColors.iconPrimaryDefault),
      ),
    );
  }

  Widget _bubble(Conversation convo, ChatMessage m) {
    final mine = m.fromMe;
    return Padding(
      padding: const EdgeInsets.only(bottom: PoppaSpacing.s12),
      child: Row(
        mainAxisAlignment: mine ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!mine) ...[
            PoppaImage.avatar(
                image: AssetImage('assets/illustrations/${convo.avatar}'), size: 28),
            const SizedBox(width: PoppaSpacing.s8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment:
                  mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s8),
                  decoration: BoxDecoration(
                    color: mine
                        ? PoppaColors.surfaceBrandSolidDefault
                        : PoppaColors.surfaceMainSecondary,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(PoppaRadius.r16),
                      topRight: const Radius.circular(PoppaRadius.r16),
                      bottomLeft: Radius.circular(mine ? PoppaRadius.r16 : PoppaRadius.r4),
                      bottomRight: Radius.circular(mine ? PoppaRadius.r4 : PoppaRadius.r16),
                    ),
                  ),
                  child: Text(m.text,
                      style: PoppaTypography.bodyMdRegular.copyWith(
                          color: mine
                              ? PoppaColors.textPrimaryInverse
                              : PoppaColors.textPrimaryDefault)),
                ),
                const SizedBox(height: PoppaSpacing.s2),
                Text(m.time,
                    style: PoppaTypography.bodyXsRegular
                        .copyWith(color: PoppaColors.textTertiaryDefault)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputBar() {
    return Container(
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        border: Border(top: BorderSide(color: PoppaColors.borderMainSecondary, width: 1)),
      ),
      padding: const EdgeInsets.only(
          left: PoppaSpacing.s16, right: PoppaSpacing.s16,
          top: PoppaSpacing.s8, bottom: PoppaSpacing.s32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Container(
              constraints: const BoxConstraints(minHeight: 44),
              padding: const EdgeInsets.symmetric(
                  horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s8),
              decoration: BoxDecoration(
                color: PoppaColors.surfaceMainSecondary,
                borderRadius: BorderRadius.circular(PoppaRadius.rounded),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textPrimaryDefault),
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        hintText: 'ส่งข้อความ...',
                        hintStyle: PoppaTypography.bodyMdRegular
                            .copyWith(color: PoppaColors.textTertiaryDefault),
                      ),
                    ),
                  ),
                  const Icon(LucideIcons.smile,
                      size: 20, color: PoppaColors.iconSecondaryDefault),
                ],
              ),
            ),
          ),
          const SizedBox(width: PoppaSpacing.s8),
          GestureDetector(
            onTap: _send,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                  color: PoppaColors.surfaceBrandSolidDefault, shape: BoxShape.circle),
              child: const Icon(LucideIcons.send,
                  size: 20, color: PoppaColors.iconPrimaryInverse),
            ),
          ),
        ],
      ),
    );
  }
}
