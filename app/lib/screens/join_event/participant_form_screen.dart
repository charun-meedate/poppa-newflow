import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Participant details form ("กรอกข้อมูลผู้สมัคร"). Reached from the participants
/// step. Design-system-consistent form; saving pops back with a confirmation.
class ParticipantFormScreen extends StatefulWidget {
  const ParticipantFormScreen({super.key, this.index = 1});
  final int index;

  @override
  State<ParticipantFormScreen> createState() => _ParticipantFormScreenState();
}

class _ParticipantFormScreenState extends State<ParticipantFormScreen> {
  final _fields = <String, TextEditingController>{
    'ชื่อ': TextEditingController(),
    'นามสกุล': TextEditingController(),
    'เลขประจำตัวประชาชน': TextEditingController(),
    'อีเมล': TextEditingController(),
    'เบอร์โทรศัพท์': TextEditingController(),
    'ที่อยู่': TextEditingController(),
  };

  @override
  void dispose() {
    for (final c in _fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'ผู้สมัคร ${widget.index}',
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              children: [
                for (final e in _fields.entries) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: PoppaSpacing.s8),
                    child: Text(e.key,
                        style: PoppaTypography.labelMdMedium
                            .copyWith(color: PoppaColors.textSecondaryDefault)),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: PoppaSpacing.s16),
                    padding: const EdgeInsets.symmetric(
                        horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s12),
                    decoration: BoxDecoration(
                      color: PoppaColors.surfaceMainSecondary,
                      borderRadius: BorderRadius.circular(PoppaRadius.r12),
                    ),
                    child: TextField(
                      controller: e.value,
                      style: PoppaTypography.bodyLgRegular
                          .copyWith(color: PoppaColors.textPrimaryDefault),
                      decoration: InputDecoration.collapsed(
                        hintText: 'กรอก${e.key}',
                        hintStyle: PoppaTypography.bodyLgRegular
                            .copyWith(color: PoppaColors.textTertiaryDefault),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
                left: PoppaSpacing.s16, right: PoppaSpacing.s16,
                top: PoppaSpacing.s12, bottom: PoppaSpacing.s40),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: PoppaColors.borderMainSecondary, width: 1)),
            ),
            child: PoppaButton(
              label: 'บันทึก',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.large,
              fullWidth: true,
              onPressed: () {
                Navigator.of(context).maybePop();
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
                    content: Text('บันทึกข้อมูลผู้สมัครแล้ว'),
                    duration: Duration(seconds: 1)));
              },
            ),
          ),
        ],
      ),
    );
  }
}
