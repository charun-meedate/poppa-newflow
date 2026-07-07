import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';
import 'package:widgetbook/widgetbook.dart';

final WidgetbookComponent choiceComponent = WidgetbookComponent(
  name: 'Choice',
  useCases: [
    WidgetbookUseCase(name: 'Controls', builder: (_) => const _Controls()),
    WidgetbookUseCase(name: 'Choice tile', builder: (_) => const _Tiles()),
    WidgetbookUseCase(name: 'Options list', builder: (_) => const _Options()),
  ],
);

class _Controls extends StatefulWidget {
  const _Controls();
  @override
  State<_Controls> createState() => _ControlsState();
}

class _ControlsState extends State<_Controls> {
  final Set<String> _on = {'cb-md', 'rd-md', 'cc-lg', 'sn-md'};

  bool sel(String k) => _on.contains(k);
  VoidCallback tog(String k) => () =>
      setState(() => _on.contains(k) ? _on.remove(k) : _on.add(k));

  @override
  Widget build(BuildContext context) {
    Widget row(String title, List<Widget> children) => Padding(
          padding: const EdgeInsets.only(bottom: PoppaSpacing.s24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: PoppaTypography.bodySmBold
                      .copyWith(color: PoppaColors.textSecondaryDefault)),
              const SizedBox(height: PoppaSpacing.s12),
              Wrap(spacing: PoppaSpacing.s24, runSpacing: PoppaSpacing.s16, crossAxisAlignment: WrapCrossAlignment.center, children: children),
            ],
          ),
        );

    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(PoppaSpacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            row('Checkbox (sm, md)', [
              PoppaCheckbox(selected: sel('cb-sm'), size: PoppaControlSize.sm, onTap: tog('cb-sm')),
              PoppaCheckbox(selected: sel('cb-md'), onTap: tog('cb-md')),
            ]),
            row('Radio (sm, md)', [
              PoppaRadio(selected: sel('rd-sm'), size: PoppaControlSize.sm, onTap: tog('rd-sm')),
              PoppaRadio(selected: sel('rd-md'), onTap: tog('rd-md')),
            ]),
            row('Check circle (sm, md, lg)', [
              PoppaCheckCircle(selected: sel('cc-sm'), size: PoppaControlSize.sm, onTap: tog('cc-sm')),
              PoppaCheckCircle(selected: sel('cc-md'), onTap: tog('cc-md')),
              PoppaCheckCircle(selected: sel('cc-lg'), size: PoppaControlSize.lg, onTap: tog('cc-lg')),
            ]),
            ColoredBox(
              color: PoppaColors.surfaceStrongPrimary,
              child: Padding(
                padding: const EdgeInsets.all(PoppaSpacing.s16),
                child: row('Selection number (on dark — sm, md, lg)', [
                  PoppaSelectionNumber(number: 1, selected: sel('sn-sm'), size: PoppaControlSize.sm, onTap: tog('sn-sm')),
                  PoppaSelectionNumber(number: 2, selected: sel('sn-md'), onTap: tog('sn-md')),
                  PoppaSelectionNumber(number: 3, selected: sel('sn-lg'), size: PoppaControlSize.lg, onTap: tog('sn-lg')),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tiles extends StatefulWidget {
  const _Tiles();
  @override
  State<_Tiles> createState() => _TilesState();
}

class _TilesState extends State<_Tiles> {
  int _selected = 1;
  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainSecondary,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(PoppaSpacing.s24),
        child: Column(
          children: [
            for (int i = 0; i < 3; i++) ...[
              PoppaChoiceTile(
                label: ['Normal', 'Selected', 'Error'][i],
                type: i == 1 ? PoppaChoiceType.select : (i == 2 ? PoppaChoiceType.error : PoppaChoiceType.normal),
                control: PoppaRadio(selected: _selected == i, onTap: () => setState(() => _selected = i)),
                onTap: () => setState(() => _selected = i),
              ),
              const SizedBox(height: PoppaSpacing.s12),
            ],
          ],
        ),
      ),
    );
  }
}

class _Options extends StatelessWidget {
  const _Options();
  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(PoppaSpacing.s16),
        child: Column(
          children: [
            PoppaOptionTile(label: 'แก้ไข', leading: const Icon(Icons.edit_outlined, size: 16, color: PoppaColors.iconPrimaryDefault), onTap: () {}),
            PoppaOptionTile(label: 'แชร์', leading: const Icon(Icons.ios_share_rounded, size: 16, color: PoppaColors.iconPrimaryDefault), onTap: () {}),
            PoppaOptionTile(label: 'ลบ (critical)', leading: const Icon(Icons.delete_outline_rounded, size: 16, color: PoppaColors.iconDangerDefault), onTap: () {}),
            const PoppaOptionTile(label: 'Disabled', leading: Icon(Icons.block, size: 16, color: PoppaColors.iconPrimaryDefault), enabled: false),
          ],
        ),
      ),
    );
  }
}
