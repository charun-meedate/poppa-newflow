import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'ticket_detail_screen.dart';

/// Registration-status kind → its coloured pill.
enum StatusKind { pending, cancelled, done }

/// One row in the registration-status list.
class StatusItem {
  const StatusItem({
    required this.poster,
    required this.title,
    required this.location,
    required this.date,
    required this.kind,
    this.id,
  });
  final String? id;
  final String poster;
  final String title;
  final String location;
  final String date;
  final StatusKind kind;
}

/// My Activities — registration status list ("สถานะการสมัคร"). Figma 1:60741
/// (populated) / 1:60770 (empty). Back + centered title, 4 filter tabs
/// (ทั้งหมด / รอชำระ / ยกเลิก / สำเร็จ), then a list of status cards.
class MyActivitiesStatusScreen extends StatefulWidget {
  const MyActivitiesStatusScreen({super.key, this.items = _demo});

  final List<StatusItem> items;

  static const _demo = [
    StatusItem(
      poster: 'payment_poster.png',
      title: 'Awaken Bangkok Midnight Marathon 2025',
      location: 'ถนนสนามไชย, กรุงเทพมหานคร',
      date: 'อาทิตย์ 21 - จันทร์ 22 ธันวาคม 2025',
      kind: StatusKind.pending,
    ),
    StatusItem(
      poster: 'paysuccess_event_poster.png',
      title: 'Awaken Bangkok Midnight Marathon 2025',
      location: 'ถนนสนามไชย, กรุงเทพมหานคร',
      date: 'อาทิตย์ 21 - จันทร์ 22 ธันวาคม 2025',
      kind: StatusKind.cancelled,
    ),
    StatusItem(
      poster: 'payment_poster.png',
      title: 'Awaken Bangkok Midnight Marathon 2025',
      location: 'ถนนสนามไชย, กรุงเทพมหานคร',
      date: 'อาทิตย์ 21 - จันทร์ 22 ธันวาคม 2025',
      kind: StatusKind.done,
    ),
    StatusItem(
      poster: 'paysuccess_event_poster.png',
      title: 'Awaken Bangkok Midnight Marathon 2025',
      location: 'ถนนสนามไชย, กรุงเทพมหานคร',
      date: 'อาทิตย์ 21 - จันทร์ 22 ธันวาคม 2025',
      kind: StatusKind.cancelled,
    ),
  ];

  @override
  State<MyActivitiesStatusScreen> createState() => _MyActivitiesStatusScreenState();
}

class _MyActivitiesStatusScreenState extends State<MyActivitiesStatusScreen> {
  int _tab = 0;
  static const _tabs = ['ทั้งหมด', 'รอชำระ', 'ยกเลิก', 'สำเร็จ'];
  static const _tabKinds = [null, StatusKind.pending, StatusKind.cancelled, StatusKind.done];

  @override
  Widget build(BuildContext context) {
    final filter = _tabKinds[_tab];
    final visible = filter == null
        ? widget.items
        : widget.items.where((i) => i.kind == filter).toList();
    return ColoredBox(
      color: PoppaColors.surfaceMainSecondary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'สถานะการสมัคร',
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          _tabBar(),
          Expanded(
            child: visible.isEmpty
                ? _empty()
                : ListView.separated(
                    padding: const EdgeInsets.all(PoppaSpacing.s12),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: PoppaSpacing.s12),
                    itemBuilder: (context, i) => _statusCard(context, visible[i]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _tabBar() {
    return Container(
      color: PoppaColors.surfaceMainPrimary,
      child: Row(
        children: [
          for (int i = 0; i < _tabs.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _tab = i),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: PoppaSpacing.s12),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: i == _tab
                            ? PoppaColors.borderBrandDefault
                            : PoppaColors.borderMainTertiary,
                        width: i == _tab ? 2 : 1,
                      ),
                    ),
                  ),
                  child: Text(
                    _tabs[i],
                    textAlign: TextAlign.center,
                    style: (i == _tab
                            ? PoppaTypography.labelMdMedium
                            : PoppaTypography.labelMdRegular)
                        .copyWith(
                      color: i == _tab
                          ? PoppaColors.textBrandDefault
                          : PoppaColors.textSecondaryDefault,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _empty() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(LucideIcons.calendarClock,
              size: 64, color: PoppaColors.iconTertiaryDefault),
          const SizedBox(height: PoppaSpacing.s12),
          Text('ยังไม่มีการสมัครกิจกรรม',
              style: PoppaTypography.bodyLgMedium
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
          const SizedBox(height: PoppaSpacing.s4),
          Text('สถานะการสมัครทั้งหมดจะแสดงที่นี่',
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textTertiaryDefault)),
        ],
      ),
    );
  }

  Widget _statusCard(BuildContext context, StatusItem s) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) =>
              TicketDetailScreen(poster: s.poster, registrationId: s.id))),
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: const BoxDecoration(
          color: PoppaColors.surfaceMainPrimary,
          borderRadius: BorderRadius.all(Radius.circular(PoppaRadius.r12)),
          border: Border.fromBorderSide(
            BorderSide(color: PoppaColors.borderMainTertiary, width: 1),
          ),
        ),
        padding: const EdgeInsets.all(PoppaSpacing.s16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(PoppaRadius.r8),
              child: Image.asset('assets/illustrations/${s.poster}',
                  width: 96, height: 136, fit: BoxFit.cover),
            ),
            const SizedBox(width: PoppaSpacing.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StatusPill(kind: s.kind),
                  const SizedBox(height: PoppaSpacing.s8),
                  Text(s.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: PoppaTypography.headingH4
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(height: PoppaSpacing.s6),
                  _iconLine(LucideIcons.mapPin, s.location),
                  const SizedBox(height: PoppaSpacing.s6),
                  _iconLine(LucideIcons.calendarDays, s.date),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconLine(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: PoppaColors.iconPrimaryDefault),
        const SizedBox(width: PoppaSpacing.s8),
        Expanded(
          child: Text(text,
              style: PoppaTypography.bodyMdRegular
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ),
      ],
    );
  }
}

/// Coloured status pill (Figma "Label" — warning/danger/success filled).
class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.kind});
  final StatusKind kind;

  @override
  Widget build(BuildContext context) {
    late final Color bg;
    late final Color fg;
    late final String label;
    switch (kind) {
      case StatusKind.pending:
        bg = PoppaColors.surfaceWarningSubtle;
        fg = PoppaColors.textWarningDefault;
        label = 'รอชำระ';
      case StatusKind.cancelled:
        bg = PoppaColors.surfaceDangerSubtle;
        fg = PoppaColors.textDangerDefault;
        label = 'ยกเลิก';
      case StatusKind.done:
        bg = PoppaColors.surfaceSuccessSubtle;
        fg = PoppaColors.textSuccessDefault;
        label = 'สำเร็จ';
    }
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s10, vertical: PoppaSpacing.s4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
      ),
      child: Text(label,
          style: PoppaTypography.labelMdMedium.copyWith(color: fg)),
    );
  }
}
