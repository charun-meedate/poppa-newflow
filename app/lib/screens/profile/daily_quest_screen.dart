import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Daily Quest — Achievement feature. Not a Figma frame; design-system-
/// consistent. Lets the user complete small daily tasks for XP.
class DailyQuestScreen extends StatefulWidget {
  const DailyQuestScreen({super.key});

  @override
  State<DailyQuestScreen> createState() => _DailyQuestScreenState();
}

class _DailyQuestScreenState extends State<DailyQuestScreen> {
  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'Daily Quest',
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
                    'ทำเควสประจำวันให้สำเร็จ รับ XP เพิ่ม!',
                    textAlign: TextAlign.center,
                    style: PoppaTypography.bodyMdRegular
                        .copyWith(color: PoppaColors.textTertiaryDefault),
                  ),
                  const SizedBox(height: PoppaSpacing.s16),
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
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r16),
        border: Border.all(color: PoppaColors.borderMainSecondary, width: 1),
      ),
      child: Column(
        children: [
          for (int i = 0; i < state.dailyQuests.length; i++) ...[
            _questRow(context, state.dailyQuests[i]),
            if (i < state.dailyQuests.length - 1)
              const Divider(height: 1, color: PoppaColors.borderMainTertiary),
          ],
          _footer(state),
        ],
      ),
    );
  }

  Widget _questRow(BuildContext context, DailyQuest quest) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: PoppaColors.surfaceMainSecondary,
              borderRadius: BorderRadius.circular(PoppaRadius.r12),
            ),
            child: Icon(quest.icon, size: 20, color: PoppaColors.iconBrandDefault),
          ),
          const SizedBox(width: PoppaSpacing.s12),
          Expanded(
            child: Text(quest.title,
                style: PoppaTypography.bodyMdMedium
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ),
          const SizedBox(width: PoppaSpacing.s8),
          Text('+${quest.xp} XP',
              style: PoppaTypography.bodySmBold
                  .copyWith(color: PoppaColors.textBrandDefault)),
          const SizedBox(width: PoppaSpacing.s12),
          GestureDetector(
            onTap: quest.done
                ? null
                : () {
                    PoppaScope.read(context).completeQuest(quest.id);
                    setState(() {});
                  },
            behavior: HitTestBehavior.opaque,
            child: quest.done
                ? Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: PoppaColors.surfaceBrandSolidDefault,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(LucideIcons.check,
                        size: 14, color: PoppaColors.iconPrimaryInverse),
                  )
                : Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: PoppaColors.surfaceMainPrimary,
                      shape: BoxShape.circle,
                      border: Border.all(color: PoppaColors.borderMainTertiary, width: 1),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _footer(PoppaAppState state) {
    final progress =
        state.questsTotal == 0 ? 0.0 : state.questsDone / state.questsTotal;
    return Padding(
      padding: const EdgeInsets.all(PoppaSpacing.s12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('ทำสำเร็จ ${state.questsDone}/${state.questsTotal}',
                  style: PoppaTypography.bodySmMedium
                      .copyWith(color: PoppaColors.textSecondaryDefault)),
              const Spacer(),
            ],
          ),
          const SizedBox(height: PoppaSpacing.s8),
          ClipRRect(
            borderRadius: BorderRadius.circular(PoppaRadius.rounded),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    Container(
                      height: 8,
                      width: constraints.maxWidth,
                      color: PoppaColors.surfaceMainSecondary,
                    ),
                    Container(
                      height: 8,
                      width: constraints.maxWidth * progress.clamp(0.0, 1.0),
                      color: PoppaColors.surfaceBrandSolidDefault,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
