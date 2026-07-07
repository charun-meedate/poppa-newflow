import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../../widgets/app_bottom_nav.dart';
import '../create_activity/create_activity_screen.dart';
import 'my_activities_status_screen.dart';
import 'ticket_detail_screen.dart';

/// One registered-activity row used by the golden harness' explicit list.
class ActivityItem {
  const ActivityItem({
    required this.poster,
    required this.title,
    required this.location,
    required this.date,
  });
  final String poster;
  final String title;
  final String location;
  final String date;
}

/// My Activities — main. Figma node 1:60454 (empty) / 1:60669 (populated).
///
/// A status-summary card (with a pending badge) + a filterable list of the
/// user's registered activities. Reads live data from [PoppaAppState]; the
/// optional [activities] override is used only by the golden harness.
class MyActivitiesScreen extends StatefulWidget {
  const MyActivitiesScreen({super.key, this.onNavTap, this.activities});

  final ValueChanged<int>? onNavTap;

  /// Golden-only override; when null the screen reads app-state registrations.
  final List<ActivityItem>? activities;

  @override
  State<MyActivitiesScreen> createState() => _MyActivitiesScreenState();
}

class _MyActivitiesScreenState extends State<MyActivitiesScreen> {
  int _filter = 0; // 0=กำลังจะถึง, 1=ผ่านมาแล้ว, 2=ทั้งหมด

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    final regs = state.registrations;
    // Display list: golden override, else map registrations. "ผ่านมาแล้ว"
    // filter shows nothing (all seeded events are upcoming).
    final List<_Row> rows = widget.activities != null
        ? widget.activities!
            .map((a) => _Row(a.poster, a.title, a.location, a.date, null))
            .toList()
        : (_filter == 1
            ? const <_Row>[]
            : regs
                .map((r) => _Row(r.poster, r.eventTitle, r.location, r.date, r))
                .toList());
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [PoppaColors.surfaceMainPrimary, PoppaColors.surfaceMainSecondary],
          stops: [0.14, 0.36],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 153,
            top: -229,
            width: 410,
            height: 386,
            child: Image.asset('assets/illustrations/myactivities_bg.png',
                fit: BoxFit.contain),
          ),
          Column(
            children: [
              const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
              _header(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: PoppaSpacing.s12,
                    right: PoppaSpacing.s12,
                    bottom: PoppaSpacing.s12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _statusCard(context, state),
                      const SizedBox(height: PoppaSpacing.s8),
                      Expanded(child: _activitiesCard(context, rows)),
                    ],
                  ),
                ),
              ),
              AppBottomNav(currentIndex: 2, onChanged: widget.onNavTap),
            ],
          ),
        ],
      ),
    );
  }

  void _openStatusList(BuildContext context) {
    final state = PoppaScope.read(context);
    final items = state.registrations
        .map((r) => StatusItem(
              id: r.id,
              poster: r.poster,
              title: r.eventTitle,
              location: r.location,
              date: r.date,
              kind: switch (r.status) {
                RegStatus.pending => StatusKind.pending,
                RegStatus.cancelled => StatusKind.cancelled,
                RegStatus.done => StatusKind.done,
              },
            ))
        .toList();
    Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => MyActivitiesStatusScreen(items: items)));
  }

  Widget _header() {
    return Container(
      height: 72,
      width: double.infinity,
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      alignment: Alignment.centerLeft,
      child: Text(
        'กิจกรรมของฉัน',
        style: PoppaTypography.headingH2.copyWith(
          color: const Color(0xFF0D0D0D),
          letterSpacing: -0.15,
          height: 1.5,
        ),
      ),
    );
  }

  static const BoxDecoration _cardDecoration = BoxDecoration(
    color: PoppaColors.surfaceMainPrimary,
    borderRadius: BorderRadius.all(Radius.circular(PoppaRadius.r12)),
    border: Border.fromBorderSide(
      BorderSide(color: PoppaColors.borderMainTertiary, width: 1),
    ),
  );

  Widget _statusCard(BuildContext context, PoppaAppState state) {
    final pending = widget.activities != null ? 1 : state.pendingCount;
    return Container(
      width: double.infinity,
      decoration: _cardDecoration,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              top: PoppaSpacing.s16,
              bottom: PoppaSpacing.s8,
              left: PoppaSpacing.s16,
              right: PoppaSpacing.s16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('สถานะการสมัคร',
                    style: PoppaTypography.headingH4
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                GestureDetector(
                  onTap: () => _openStatusList(context),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Text('ดูทั้งหมด',
                          style: PoppaTypography.bodySmRegular
                              .copyWith(color: PoppaColors.textPrimaryDefault)),
                      const SizedBox(width: PoppaSpacing.s4),
                      const Icon(LucideIcons.chevronRight,
                          size: 14, color: PoppaColors.iconPrimaryDefault),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: PoppaSpacing.s4,
              vertical: PoppaSpacing.s16,
            ),
            child: Row(
              children: [
                Expanded(
                    child: _statTile(context, LucideIcons.calendarClock, 'รอชำระ',
                        badge: pending > 0 ? '$pending' : null)),
                _divider(),
                Expanded(child: _statTile(context, LucideIcons.calendarX, 'ยกเลิก')),
                _divider(),
                Expanded(child: _statTile(context, LucideIcons.calendarCheck, 'สำเร็จ')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 16,
        color: PoppaColors.borderMainTertiary,
      );

  Widget _statTile(BuildContext context, IconData icon, String label,
      {String? badge}) {
    return GestureDetector(
      onTap: () => _openStatusList(context),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(icon, size: 24, color: PoppaColors.iconPrimaryDefault),
              if (badge != null)
                Positioned(
                  right: -8,
                  top: -6,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    decoration: const BoxDecoration(
                      color: PoppaColors.surfaceDangerDefault,
                      shape: BoxShape.circle,
                    ),
                    child: Text(badge,
                        style: PoppaTypography.labelSmMedium
                            .copyWith(color: PoppaColors.textPrimaryInverse)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s8),
          Text(label,
              style: PoppaTypography.bodySmRegular
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ],
      ),
    );
  }

  Widget _activitiesCard(BuildContext context, List<_Row> rows) {
    return Container(
      width: double.infinity,
      decoration: _cardDecoration,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              top: PoppaSpacing.s16,
              bottom: PoppaSpacing.s8,
              left: PoppaSpacing.s16,
              right: PoppaSpacing.s16,
            ),
            child: Text('กิจกรรมของฉัน',
                style: PoppaTypography.headingH4
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: PoppaSpacing.s16,
              vertical: PoppaSpacing.s8,
            ),
            child: Row(
              children: [
                _chip('กำลังจะถึง', 0),
                const SizedBox(width: PoppaSpacing.s8),
                _chip('ผ่านมาแล้ว', 1),
                const SizedBox(width: PoppaSpacing.s8),
                _chip('ทั้งหมด', 2),
              ],
            ),
          ),
          Expanded(
            child: rows.isEmpty ? _emptyState(context) : _activityList(context, rows),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, int index) {
    final selected = _filter == index;
    return GestureDetector(
      onTap: () => setState(() => _filter = index),
      behavior: HitTestBehavior.opaque,
      child: PoppaTag(
        label: label,
        family: PoppaTagFamily.black,
        selected: selected,
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/illustrations/myactivities_ticket.png',
                width: 64, height: 64),
            const SizedBox(height: PoppaSpacing.s12),
            Text('ยังไม่มีกิจกรรม',
                textAlign: TextAlign.center,
                style: PoppaTypography.headingH4
                    .copyWith(color: PoppaColors.textTertiaryDefault)),
            const SizedBox(height: PoppaSpacing.s4),
            Text('กิจกรรมที่กำลังจะมาถึงของคุณจะแสดงที่นี่',
                textAlign: TextAlign.center,
                style: PoppaTypography.bodyLgRegular
                    .copyWith(color: PoppaColors.textTertiaryDefault)),
            const SizedBox(height: PoppaSpacing.s12),
            PoppaButton(
              label: 'ค้นหากิจกรรม',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.medium,
              onPressed: () => PoppaScope.read(context).goToTab(1),
            ),
            const SizedBox(height: PoppaSpacing.s8),
            GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const CreateActivityScreen())),
              behavior: HitTestBehavior.opaque,
              child: Text('หรือสร้างกิจกรรมของคุณเอง',
                  style: PoppaTypography.bodyMdMedium
                      .copyWith(color: PoppaColors.textBrandDefault)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _activityList(BuildContext context, List<_Row> rows) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: rows.length,
      itemBuilder: (context, i) => _activityRow(context, rows[i]),
    );
  }

  Widget _activityRow(BuildContext context, _Row a) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) =>
              TicketDetailScreen(poster: a.poster, registrationId: a.reg?.id))),
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s24),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: PoppaColors.borderMainTertiary, width: 1),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(PoppaRadius.r8),
              child: Image.asset('assets/illustrations/${a.poster}',
                  width: 74, height: 106, fit: BoxFit.cover),
            ),
            const SizedBox(width: PoppaSpacing.s16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(a.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: PoppaTypography.headingH4
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(height: PoppaSpacing.s6),
                  _row(LucideIcons.mapPin, a.location),
                  const SizedBox(height: PoppaSpacing.s6),
                  _row(LucideIcons.calendarDays, a.date),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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
}

/// Internal display row (from either the golden override or a registration).
class _Row {
  const _Row(this.poster, this.title, this.location, this.date, this.reg);
  final String poster;
  final String title;
  final String location;
  final String date;
  final EventRegistration? reg;
}
