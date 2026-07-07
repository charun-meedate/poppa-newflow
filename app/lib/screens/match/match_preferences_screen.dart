import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// "ตัวกรองการหาคู่" — age range, distance, gender preferences.
class MatchPreferencesScreen extends StatefulWidget {
  const MatchPreferencesScreen({super.key});

  @override
  State<MatchPreferencesScreen> createState() => _MatchPreferencesScreenState();
}

class _MatchPreferencesScreenState extends State<MatchPreferencesScreen> {
  late RangeValues _age;
  late double _distance;
  late String _gender;
  bool _init = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_init) {
      final s = PoppaScope.read(context);
      _age = s.ageRange;
      _distance = s.maxDistanceKm;
      _gender = s.matchGender;
      _init = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'ตัวกรองการหาคู่',
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              children: [
                _rowLabel('อายุ', '${_age.start.round()} - ${_age.end.round()} ปี'),
                RangeSlider(
                  values: _age,
                  min: 18,
                  max: 60,
                  divisions: 42,
                  activeColor: PoppaColors.surfaceBrandSolidDefault,
                  labels: RangeLabels('${_age.start.round()}', '${_age.end.round()}'),
                  onChanged: (v) => setState(() => _age = v),
                ),
                const SizedBox(height: PoppaSpacing.s16),
                _rowLabel('ระยะทางสูงสุด', '${_distance.round()} กม.'),
                Slider(
                  value: _distance,
                  min: 1,
                  max: 100,
                  divisions: 99,
                  activeColor: PoppaColors.surfaceBrandSolidDefault,
                  label: '${_distance.round()}',
                  onChanged: (v) => setState(() => _distance = v),
                ),
                const SizedBox(height: PoppaSpacing.s16),
                Text('เพศที่สนใจ',
                    style: PoppaTypography.headingH5
                        .copyWith(color: PoppaColors.textPrimaryDefault)),
                const SizedBox(height: PoppaSpacing.s8),
                Row(
                  children: [
                    for (final g in const ['ทุกเพศ', 'ชาย', 'หญิง']) ...[
                      GestureDetector(
                        onTap: () => setState(() => _gender = g),
                        behavior: HitTestBehavior.opaque,
                        child: PoppaTag(
                            label: g,
                            family: PoppaTagFamily.black,
                            selected: _gender == g),
                      ),
                      const SizedBox(width: PoppaSpacing.s8),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
                left: PoppaSpacing.s16, right: PoppaSpacing.s16,
                top: PoppaSpacing.s12, bottom: PoppaSpacing.s40),
            child: PoppaButton(
              label: 'บันทึกตัวกรอง',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.large,
              fullWidth: true,
              onPressed: () {
                PoppaScope.read(context).setPreferences(
                    age: _age, distance: _distance, gender: _gender);
                Navigator.of(context).maybePop();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _rowLabel(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: PoppaTypography.headingH5
                .copyWith(color: PoppaColors.textPrimaryDefault)),
        Text(value,
            style: PoppaTypography.bodyMdMedium
                .copyWith(color: PoppaColors.textBrandDefault)),
      ],
    );
  }
}
