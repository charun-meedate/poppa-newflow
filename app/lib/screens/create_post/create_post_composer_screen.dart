import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Create-post composer (opened from the feed's + FAB). The Figma exposes this
/// as an overlay rather than a distinct frame, so this is a design-system-
/// consistent composer: cancel/title/post bar, author row, a multiline body,
/// an optional image/location attachment, and a toolbar. Posting adds a
/// [FeedPost] to [PoppaAppState] so it appears at the top of the สำรวจ feed.
class CreatePostComposerScreen extends StatefulWidget {
  const CreatePostComposerScreen({super.key});

  @override
  State<CreatePostComposerScreen> createState() => _CreatePostComposerScreenState();
}

class _CreatePostComposerScreenState extends State<CreatePostComposerScreen> {
  final _controller = TextEditingController();
  String? _media;
  String? _location;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _canPost => _controller.text.trim().isNotEmpty || _media != null;

  void _post() {
    final state = PoppaScope.read(context);
    final caption = _controller.text.trim();
    state.addPost(FeedPost(
      id: 'p${DateTime.now().microsecondsSinceEpoch}',
      avatar: state.userAvatar,
      name: state.userName,
      caption: caption.isEmpty ? '📷' : caption,
      media: _media == null ? null : 'assets/illustrations/$_media',
      isOwn: true,
    ));
    Navigator.of(context).maybePop();
    // Jump to the Explore tab so the new post is visible.
    state.goToTab(1);
  }

  void _confirmDiscard() {
    if (!_canPost) {
      Navigator.of(context).maybePop();
      return;
    }
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: PoppaColors.surfaceMainPrimary,
        title: Text('ยกเลิกโพสต์?',
            style: PoppaTypography.headingH4
                .copyWith(color: PoppaColors.textPrimaryDefault)),
        content: Text('เนื้อหาที่เขียนไว้จะไม่ถูกบันทึก',
            style: PoppaTypography.bodyMdRegular
                .copyWith(color: PoppaColors.textSecondaryDefault)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: Text('เขียนต่อ',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textSecondaryDefault)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              Navigator.of(context).maybePop();
            },
            child: Text('ยกเลิก',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textDangerDefault)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          _topBar(context),
          const Divider(height: 1, color: PoppaColors.borderMainSecondary),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      PoppaImage.avatar(
                          image: AssetImage(
                              'assets/illustrations/${state.userAvatar}'),
                          size: 40),
                      const SizedBox(width: PoppaSpacing.s8),
                      Text(state.userName,
                          style: PoppaTypography.headingH5
                              .copyWith(color: PoppaColors.textPrimaryDefault)),
                    ],
                  ),
                  const SizedBox(height: PoppaSpacing.s12),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: _controller,
                            onChanged: (_) => setState(() {}),
                            maxLines: null,
                            minLines: 4,
                            style: PoppaTypography.bodyLgRegular
                                .copyWith(color: PoppaColors.textPrimaryDefault),
                            decoration: InputDecoration.collapsed(
                              hintText: 'คุณกำลังคิดอะไรอยู่?',
                              hintStyle: PoppaTypography.bodyLgRegular.copyWith(
                                  color: PoppaColors.textTertiaryDefault),
                            ),
                          ),
                          if (_location != null) ...[
                            const SizedBox(height: PoppaSpacing.s12),
                            _locationChip(),
                          ],
                          if (_media != null) ...[
                            const SizedBox(height: PoppaSpacing.s12),
                            _mediaPreview(),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          _toolbar(),
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return SizedBox(
      height: 72,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
        child: Row(
          children: [
            GestureDetector(
              onTap: _confirmDiscard,
              behavior: HitTestBehavior.opaque,
              child: const Icon(LucideIcons.x, size: 24, color: PoppaColors.iconPrimaryDefault),
            ),
            Expanded(
              child: Text('สร้างโพสต์',
                  textAlign: TextAlign.center,
                  style: PoppaTypography.headingH4
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
            ),
            PoppaButton(
              label: 'โพสต์',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.small,
              enabled: _canPost,
              onPressed: _canPost ? _post : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _locationChip() {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s6),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainSecondary,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(LucideIcons.mapPin, size: 16, color: PoppaColors.iconBrandDefault),
          const SizedBox(width: PoppaSpacing.s4),
          Text(_location!,
              style: PoppaTypography.bodySmMedium
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
          const SizedBox(width: PoppaSpacing.s4),
          GestureDetector(
            onTap: () => setState(() => _location = null),
            behavior: HitTestBehavior.opaque,
            child: const Icon(LucideIcons.x, size: 14, color: PoppaColors.iconSecondaryDefault),
          ),
        ],
      ),
    );
  }

  Widget _mediaPreview() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(PoppaRadius.r12),
      child: Stack(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Image.asset('assets/illustrations/$_media',
                fit: BoxFit.cover, width: double.infinity),
          ),
          Positioned(
            top: PoppaSpacing.s8,
            right: PoppaSpacing.s8,
            child: GestureDetector(
              onTap: () => setState(() => _media = null),
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                    color: PoppaColors.surfaceOverlay50pct, shape: BoxShape.circle),
                child: const Icon(LucideIcons.x,
                    size: 16, color: PoppaColors.iconPrimaryInverse),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _toolbar() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: PoppaColors.borderMainSecondary, width: 1)),
      ),
      padding: const EdgeInsets.only(
          left: PoppaSpacing.s16, right: PoppaSpacing.s16,
          top: PoppaSpacing.s12, bottom: PoppaSpacing.s32),
      child: Row(
        children: [
          _toolBtn(LucideIcons.image, () => setState(() => _media = 'createpost_activity.jpg')),
          const SizedBox(width: PoppaSpacing.s24),
          _toolBtn(LucideIcons.camera, () => setState(() => _media = 'createpost_activity.jpg')),
          const SizedBox(width: PoppaSpacing.s24),
          _toolBtn(LucideIcons.mapPin, () => setState(() => _location = 'กรุงเทพมหานคร')),
          const SizedBox(width: PoppaSpacing.s24),
          _toolBtn(LucideIcons.smile, () {
            _controller.text = '${_controller.text}😊';
            _controller.selection = TextSelection.fromPosition(
                TextPosition(offset: _controller.text.length));
            setState(() {});
          }),
        ],
      ),
    );
  }

  Widget _toolBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Icon(icon, size: 24, color: PoppaColors.iconPrimaryDefault),
    );
  }
}
