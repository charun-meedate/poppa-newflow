import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'story_report_sheet.dart';

/// Full-screen story viewer. Figma 1:17318 (base) / 1:17337 (owner variant
/// with a viewers bar). Full-bleed media, auto-advancing 3-segment progress,
/// tap zones (prev/next), hold-to-pause, swipe-down to dismiss.
class StoryViewerScreen extends StatefulWidget {
  const StoryViewerScreen({
    super.key,
    this.username = 'Golf Verstapddffdcdcdfffdfdfd',
    this.time = '2 ชม.',
    this.segments = 3,
    this.current = 0,
    this.showViewers = false,
    this.showReport = false,
  });

  final String username;
  final String time;
  final int segments;
  final int current;

  /// Owner variant — shows the black "viewers" bar at the bottom.
  final bool showViewers;

  /// Report variant — shows the "report this story" reasons sheet.
  final bool showReport;

  @override
  State<StoryViewerScreen> createState() => _StoryViewerScreenState();
}

class _StoryViewerScreenState extends State<StoryViewerScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late int _seg = widget.current;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..addStatusListener((s) {
        if (s == AnimationStatus.completed) _next();
      });
    _ctrl.addListener(() {
      if (mounted) setState(() {});
    });
    // Overlays (report / viewers) start paused.
    if (!widget.showReport && !widget.showViewers) _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _next() {
    if (!mounted) return;
    if (_seg < widget.segments - 1) {
      setState(() => _seg++);
      _ctrl.forward(from: 0);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _prev() {
    if (_seg > 0) {
      setState(() => _seg--);
      _ctrl.forward(from: 0);
    } else {
      _ctrl.forward(from: 0);
    }
  }

  void _pause() => _ctrl.stop();
  void _resume() {
    if (!_ctrl.isAnimating) _ctrl.forward();
  }

  void _openReport() {
    _pause();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0x00000000),
      barrierColor: PoppaColors.surfaceOverlay50pct,
      isScrollControlled: true,
      builder: (sheetCtx) => StoryReportSheet(
        onSelect: (_) {
          Navigator.of(sheetCtx).pop();
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
              content: Text('รับเรื่องรายงานแล้ว'),
              duration: Duration(seconds: 2)));
        },
      ),
    ).then((_) {
      if (mounted) _resume();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceStrongPrimary,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/illustrations/storyview_media.png', fit: BoxFit.cover),
          // Tap zones (prev / next) + hold-to-pause + swipe-down dismiss.
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _prev,
                  onLongPressStart: (_) => _pause(),
                  onLongPressEnd: (_) => _resume(),
                  onVerticalDragEnd: (d) {
                    if ((d.primaryVelocity ?? 0) > 200) Navigator.of(context).maybePop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: const SizedBox.expand(),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: _next,
                  onLongPressStart: (_) => _pause(),
                  onLongPressEnd: (_) => _resume(),
                  onVerticalDragEnd: (d) {
                    if ((d.primaryVelocity ?? 0) > 200) Navigator.of(context).maybePop();
                  },
                  behavior: HitTestBehavior.opaque,
                  child: const SizedBox.expand(),
                ),
              ),
            ],
          ),
          Column(
            children: [
              const PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    PoppaSpacing.s16, PoppaSpacing.s16, PoppaSpacing.s16, 0),
                child: Column(
                  children: [
                    _progress(),
                    const SizedBox(height: PoppaSpacing.s8),
                    _header(context),
                  ],
                ),
              ),
            ],
          ),
          if (widget.showViewers)
            const Align(alignment: Alignment.bottomCenter, child: _ViewersBar()),
          if (widget.showViewers) ...[
            const Positioned.fill(child: ColoredBox(color: PoppaColors.surfaceOverlay30pct)),
            const Align(alignment: Alignment.bottomCenter, child: _ManageSheet()),
          ],
          if (widget.showReport) ...[
            const Positioned.fill(child: ColoredBox(color: PoppaColors.surfaceOverlay50pct)),
            const Align(alignment: Alignment.bottomCenter, child: StoryReportSheet()),
          ],
        ],
      ),
    );
  }

  Widget _progress() {
    return Row(
      children: [
        for (int i = 0; i < widget.segments; i++) ...[
          if (i > 0) const SizedBox(width: PoppaSpacing.s4),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(PoppaRadius.rounded),
              child: LinearProgressIndicator(
                minHeight: 4,
                value: i < _seg
                    ? 1.0
                    : i == _seg
                        ? _ctrl.value
                        : 0.0,
                backgroundColor: PoppaColors.surfaceStrongQuaternary,
                valueColor: const AlwaysStoppedAnimation(
                    PoppaColors.surfaceBrandSolidDefault),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        const PoppaImage.avatar(size: 40),
        const SizedBox(width: 7),
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(widget.username,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PoppaTypography.bodySmMedium
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
              ),
              const SizedBox(width: PoppaSpacing.s8),
              Text(widget.time,
                  style: PoppaTypography.bodyXsRegular
                      .copyWith(color: PoppaColors.textSecondaryDefault)),
            ],
          ),
        ),
        const SizedBox(width: PoppaSpacing.s16),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _openReport,
          child: const Icon(LucideIcons.ellipsis,
              size: 20, color: PoppaColors.iconPrimaryInverse),
        ),
        const SizedBox(width: PoppaSpacing.s16),
        GestureDetector(
          onTap: () => Navigator.of(context).maybePop(),
          behavior: HitTestBehavior.opaque,
          child: const Icon(LucideIcons.x, size: 20, color: PoppaColors.iconPrimaryInverse),
        ),
      ],
    );
  }
}

class _ViewersBar extends StatelessWidget {
  const _ViewersBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 80,
      color: PoppaColors.surfaceStrongPrimary,
      padding: const EdgeInsets.symmetric(horizontal: PoppaSpacing.s16),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 28,
                  child: Stack(
                    children: [
                      for (int i = 0; i < 3; i++)
                        Positioned(
                          left: i * 16,
                          child: Container(
                            padding: const EdgeInsets.all(2),
                            decoration: const BoxDecoration(
                                color: PoppaColors.surfaceMainPrimary, shape: BoxShape.circle),
                            child: const PoppaImage.avatar(size: 24),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: PoppaSpacing.s4),
                Text('คนดูสตอรี่',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: PoppaTypography.bodySmRegular
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
              ],
            ),
          ),
          const Spacer(),
          const Icon(LucideIcons.ellipsis, size: 20, color: PoppaColors.iconPrimaryInverse),
        ],
      ),
    );
  }
}

class _ManageSheet extends StatelessWidget {
  const _ManageSheet();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(PoppaRadius.r24)),
      ),
      padding: const EdgeInsets.only(bottom: PoppaSpacing.s24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8, bottom: 2),
            width: 36,
            height: 5,
            decoration: BoxDecoration(
              color: const Color(0x4D3C3C43),
              borderRadius: BorderRadius.circular(2.5),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(PoppaSpacing.s16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      _circle(LucideIcons.arrowLeft, () => Navigator.of(context).maybePop()),
                      Expanded(
                        child: Text('จัดการสตอรี่',
                            textAlign: TextAlign.center,
                            style: PoppaTypography.headingH4
                                .copyWith(color: PoppaColors.textPrimaryDefault)),
                      ),
                      _circle(LucideIcons.x, () => Navigator.of(context).maybePop()),
                    ],
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      Text('รายงาน',
                          style: PoppaTypography.bodyMdRegular
                              .copyWith(color: PoppaColors.textPrimaryDefault)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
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
        decoration: const BoxDecoration(
            color: PoppaColors.surfaceMainSecondary, shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: PoppaColors.iconPrimaryDefault),
      ),
    );
  }
}
