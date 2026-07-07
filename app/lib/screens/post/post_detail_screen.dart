import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'post_report_sheet.dart';

/// Post detail with comments. Figma 1:24907 (base) / 1:24930 (liked +
/// load-more). Author lives in the top bar; media is a swipeable pager with a
/// 1/N counter + dots; full caption; a live comment list with a working
/// composer; fixed bottom like/comment bar.
class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({
    super.key,
    this.author = 'Max Verstappen',
    this.time = '2 วัน',
    this.liked = false,
    this.showLoadMore = false,
  });

  final String author;
  final String time;
  final bool liked;
  final bool showLoadMore;

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  static const _caption =
      'Running transforms mind and body in ways few activities can match. With every stride, stress melts away and clarity takes its place, teaching patience, resilience, and joy of pushing past your limits. Running transforms mind and body in ways few activities can match. With every stride, stress melts away and clarity takes its place, teaching patience, resilience, and joy of pushing past your limits.';

  static const _media = [
    'assets/illustrations/createpost_activity.jpg',
    'assets/illustrations/home_post_activity1.png',
    'assets/illustrations/home_post_activity2.png',
  ];

  final _pageCtrl = PageController();
  final _commentCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  final _commentFocus = FocusNode();

  late bool _liked = widget.liked;
  int _likes = 320;
  bool _following = false;
  int _page = 0;

  final List<List<String>> _comments = [
    ['Alex Albon', '4 สัปดาห์',
      'ร่วมเป็นส่วนหนึ่งในการเขียนประวัติศาสตร์บทใหม่ของเมืองมหานครแห่งประเทศ กับนักวิ่งผู้กล้าท้าทาย ที่เชื่อว่าจุดหมายไม่ใช่เพียงเส้นชัย', 'ดู 6 การตอบกลับเพิ่มเติม', 'createpost_avatar1.png'],
    ['Lando Norris', '2 สัปดาห์',
      'เจาะลึกถึงความเร็วและความมุ่งมั่นของนักแข่งที่ไม่มีที่สิ้นสุด เขาจะทำให้คุณรู้สึกถึงแรงบันดาลใจที่ไม่เหมือนใคร', 'ดู 4 การตอบกลับเพิ่มเติม', 'home_avatar1.png'],
    ['Charles Leclerc', '1 สัปดาห์',
      'นำเสนอเรื่องราวของนักแข่งดาวรุ่งที่มุ่งมั่นสู่ชัยชนะ พร้อมยกระดับมาตรฐานใหม่ในโลกของการแข่งขัน', 'ดู 5 การตอบกลับเพิ่มเติม', 'home_avatar2.png'],
  ];

  @override
  void dispose() {
    _pageCtrl.dispose();
    _commentCtrl.dispose();
    _scrollCtrl.dispose();
    _commentFocus.dispose();
    super.dispose();
  }

  double _heartScale = 1.0;
  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
      _heartScale = 1.35;
    });
    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) setState(() => _heartScale = 1.0);
    });
  }

  void _sendComment() {
    final text = _commentCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _comments.add(['Phoenix', 'ตอนนี้', text, '', 'createpost_avatar1.png']);
      _commentCtrl.clear();
    });
    _commentFocus.unfocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(_scrollCtrl.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }

  void _replyTo(String name) {
    _commentCtrl.text = '@$name ';
    _commentCtrl.selection = TextSelection.fromPosition(
        TextPosition(offset: _commentCtrl.text.length));
    _commentFocus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          _topBar(context),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollCtrl,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: PoppaSpacing.s8),
                  _mediaPager(),
                  const SizedBox(height: PoppaSpacing.s12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
                    child: Text(_caption,
                        style: PoppaTypography.bodyMdRegular
                            .copyWith(color: PoppaColors.textPrimaryDefault)),
                  ),
                  const SizedBox(height: PoppaSpacing.s16),
                  const Divider(height: 1, color: PoppaColors.borderMainSecondary),
                  Padding(
                    padding: const EdgeInsets.all(PoppaSpacing.s16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ความคิดเห็น (${_comments.length})',
                            style: PoppaTypography.headingH4
                                .copyWith(color: PoppaColors.textPrimaryDefault)),
                        const SizedBox(height: PoppaSpacing.s16),
                        for (final c in _comments) ...[
                          _comment(c[0], c[1], c[2], c[3], c[4]),
                          const SizedBox(height: PoppaSpacing.s16),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _bottomBar(),
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).maybePop(),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40, height: 40, alignment: Alignment.center,
              decoration: const BoxDecoration(
                  color: PoppaColors.surfaceMainSecondary, shape: BoxShape.circle),
              child: const Icon(LucideIcons.arrowLeft,
                  size: 20, color: PoppaColors.iconPrimaryDefault),
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          const PoppaImage.avatar(
              image: AssetImage('assets/illustrations/createpost_avatar2.png'),
              size: 40),
          const SizedBox(width: PoppaSpacing.s8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.author,
                    style: PoppaTypography.headingH5
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                Text(widget.time,
                    style: PoppaTypography.bodySmRegular
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
              ],
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          PoppaButton(
            label: _following ? 'กำลังติดตาม' : 'Follow',
            type: _following
                ? PoppaButtonType.secondary
                : PoppaButtonType.secondary,
            size: PoppaButtonSize.small,
            onPressed: () => setState(() => _following = !_following),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          Builder(
            builder: (context) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                final box = context.findRenderObject() as RenderBox?;
                final anchor = box == null
                    ? Offset(MediaQuery.of(context).size.width - 16, 100)
                    : box.localToGlobal(box.size.topRight(Offset.zero));
                showPostMeatballMenu(context, anchor: anchor);
              },
              child: const Icon(LucideIcons.ellipsis,
                  size: 20, color: PoppaColors.iconPrimaryDefault),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mediaPager() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s8),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(PoppaRadius.r12),
            child: Stack(
              children: [
                AspectRatio(
                  aspectRatio: 1,
                  child: PageView.builder(
                    controller: _pageCtrl,
                    itemCount: _media.length,
                    onPageChanged: (i) => setState(() => _page = i),
                    itemBuilder: (_, i) => Image.asset(_media[i],
                        fit: BoxFit.cover, width: double.infinity),
                  ),
                ),
                Positioned(
                  top: PoppaSpacing.s8, right: PoppaSpacing.s8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: PoppaSpacing.s8, vertical: PoppaSpacing.s4),
                    decoration: BoxDecoration(
                      color: PoppaColors.surfaceOverlay50pct,
                      borderRadius: BorderRadius.circular(PoppaRadius.rounded),
                    ),
                    child: Text('${_page + 1}/${_media.length}',
                        style: PoppaTypography.labelSmMedium
                            .copyWith(color: PoppaColors.textPrimaryInverse)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: PoppaSpacing.s12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int i = 0; i < _media.length; i++) ...[
                if (i > 0) const SizedBox(width: PoppaSpacing.s6),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: i == _page ? 8 : 6,
                  height: i == _page ? 8 : 6,
                  decoration: BoxDecoration(
                    color: i == _page
                        ? PoppaColors.surfaceBrandSolidDefault
                        : PoppaColors.surfaceStrongQuaternary,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _comment(String name, String time, String body, String more, String avatar) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PoppaImage.avatar(
            image: AssetImage('assets/illustrations/$avatar'), size: 32),
        const SizedBox(width: PoppaSpacing.s8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(name,
                      style: PoppaTypography.bodySmBold
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(width: PoppaSpacing.s8),
                  Text(time,
                      style: PoppaTypography.bodySmRegular
                          .copyWith(color: PoppaColors.textTertiaryDefault)),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _commentOptions(name),
                    behavior: HitTestBehavior.opaque,
                    child: const Icon(LucideIcons.ellipsis,
                        size: 16, color: PoppaColors.iconPrimaryDefault),
                  ),
                ],
              ),
              const SizedBox(height: PoppaSpacing.s4),
              Text(body,
                  style: PoppaTypography.bodyMdRegular
                      .copyWith(color: PoppaColors.textPrimaryDefault)),
              const SizedBox(height: PoppaSpacing.s4),
              GestureDetector(
                onTap: () => _replyTo(name),
                behavior: HitTestBehavior.opaque,
                child: Text('ตอบกลับ',
                    style: PoppaTypography.bodySmMedium
                        .copyWith(color: PoppaColors.textSecondaryDefault)),
              ),
              if (more.isNotEmpty) ...[
                const SizedBox(height: PoppaSpacing.s12),
                GestureDetector(
                  onTap: () => _replyTo(name),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Container(width: 32, height: 1, color: PoppaColors.borderMainSecondary),
                      const SizedBox(width: PoppaSpacing.s8),
                      const Icon(LucideIcons.chevronDown, size: 14, color: PoppaColors.iconSecondaryDefault),
                      const SizedBox(width: PoppaSpacing.s4),
                      Text(more,
                          style: PoppaTypography.bodySmMedium
                              .copyWith(color: PoppaColors.textSecondaryDefault)),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  void _commentOptions(String name) {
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
            _sheetRow(sheetCtx, LucideIcons.reply, 'ตอบกลับ', () => _replyTo(name)),
            _sheetRow(sheetCtx, LucideIcons.flag, 'รายงานความคิดเห็น',
                () => _toast('รับเรื่องรายงานแล้ว')),
            const SizedBox(height: PoppaSpacing.s16),
          ],
        ),
      ),
    );
  }

  Widget _sheetRow(BuildContext sheetCtx, IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: () {
        Navigator.of(sheetCtx).pop();
        onTap();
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

  void _toast(String msg) => ScaffoldMessenger.maybeOf(context)
      ?.showSnackBar(SnackBar(content: Text(msg), duration: const Duration(seconds: 1)));

  Widget _bottomBar() {
    return Container(
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        border: Border(top: BorderSide(color: PoppaColors.borderMainSecondary, width: 1)),
      ),
      padding: const EdgeInsets.only(
          left: PoppaSpacing.s16, right: PoppaSpacing.s16,
          top: PoppaSpacing.s12, bottom: PoppaSpacing.s32),
      child: Row(
        children: [
          GestureDetector(
            onTap: _toggleLike,
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                AnimatedScale(
                  scale: _heartScale,
                  duration: const Duration(milliseconds: 120),
                  curve: Curves.easeOut,
                  child: Icon(_liked ? Icons.favorite : LucideIcons.heart,
                      size: 20,
                      color: _liked ? PoppaColors.iconDangerDefault : PoppaColors.iconPrimaryDefault),
                ),
                const SizedBox(width: PoppaSpacing.s4),
                Text('$_likes',
                    style: PoppaTypography.bodyMdMedium
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
              ],
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          GestureDetector(
            onTap: () => _commentFocus.requestFocus(),
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                const Icon(LucideIcons.messageCircle, size: 20, color: PoppaColors.iconPrimaryDefault),
                const SizedBox(width: PoppaSpacing.s4),
                Text('${_comments.length}',
                    style: PoppaTypography.bodyMdMedium
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
              ],
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s12),
              decoration: BoxDecoration(
                color: PoppaColors.surfaceMainSecondary,
                borderRadius: BorderRadius.circular(PoppaRadius.r12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentCtrl,
                      focusNode: _commentFocus,
                      minLines: 1,
                      maxLines: 3,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendComment(),
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textPrimaryDefault),
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s12),
                        border: InputBorder.none,
                        hintText: 'แสดงความคิดเห็น',
                        hintStyle: PoppaTypography.bodyMdRegular
                            .copyWith(color: PoppaColors.textTertiaryDefault),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _sendComment,
                    behavior: HitTestBehavior.opaque,
                    child: const Icon(LucideIcons.send,
                        size: 18, color: PoppaColors.iconBrandDefault),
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
