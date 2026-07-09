import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Daily Check-in — Achievement feature. Not a Figma frame; design-system-
/// consistent. Shows the current week's check-in streak and lets the user
/// check in for today to earn XP.
class DailyCheckInScreen extends StatefulWidget {
  const DailyCheckInScreen({super.key});

  @override
  State<DailyCheckInScreen> createState() => _DailyCheckInScreenState();
}

class _DailyCheckInScreenState extends State<DailyCheckInScreen> {
  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'Daily Check-in',
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            onLeading: () => Navigator.of(context).maybePop(),
            trailingIcon: LucideIcons.info,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: Column(
                children: [
                  Text(
                    'เช็คอินต่อเนื่อง เพื่อรับรางวัลพิเศษ!',
                    textAlign: TextAlign.center,
                    style: PoppaTypography.bodyMdRegular
                        .copyWith(color: PoppaColors.textTertiaryDefault),
                  ),
                  const SizedBox(height: PoppaSpacing.s24),
                  _card(context, state),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, PoppaAppState state) {
    return Container(
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r16),
        border: Border.all(color: PoppaColors.borderMainSecondary, width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (int i = 0; i < _days.length; i++) _dayColumn(i, state),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s24),
          if (!state.checkedInToday)
            PoppaButton(
              label: 'เช็คอินวันนี้',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.large,
              fullWidth: true,
              onPressed: () {
                PoppaScope.read(context).checkInToday();
                setState(() {});
              },
            )
          else
            const PoppaButton(
              label: 'เช็คอินแล้ววันนี้',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.large,
              fullWidth: true,
              enabled: false,
              onPressed: null,
            ),
          if (state.checkedInToday) ...[
            const SizedBox(height: PoppaSpacing.s8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(LucideIcons.check, size: 16, color: PoppaColors.iconSuccessDefault),
                const SizedBox(width: PoppaSpacing.s4),
                Text('เช็คอินแล้ววันนี้!',
                    style: PoppaTypography.bodySmRegular
                        .copyWith(color: PoppaColors.textSuccessDefault)),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _dayColumn(int i, PoppaAppState state) {
    final status = state.weekCheckins[i];
    final isToday = status == CheckinStatus.today;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_days[i],
            style: PoppaTypography.bodySmMedium
                .copyWith(color: PoppaColors.textSecondaryDefault)),
        const SizedBox(height: PoppaSpacing.s8),
        _circle(status),
        const SizedBox(height: PoppaSpacing.s8),
        Icon(LucideIcons.gift,
            size: 16,
            color: isToday
                ? PoppaColors.iconBrandDefault
                : PoppaColors.iconDisabledDefault),
      ],
    );
  }

  Widget _circle(CheckinStatus status) {
    switch (status) {
      case CheckinStatus.checked:
        return Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: PoppaColors.surfaceBrandTransparent10pct,
            shape: BoxShape.circle,
          ),
          child: const Icon(LucideIcons.check, size: 18, color: PoppaColors.iconBrandDefault),
        );
      case CheckinStatus.today:
        return Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: PoppaColors.surfaceBrandSolidDefault,
            shape: BoxShape.circle,
          ),
          child: const Icon(LucideIcons.gift, size: 18, color: PoppaColors.iconPrimaryInverse),
        );
      case CheckinStatus.future:
        return Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: PoppaColors.surfaceMainPrimary,
            shape: BoxShape.circle,
            border: Border.all(color: PoppaColors.borderMainTertiary, width: 1),
          ),
        );
    }
  }
}
