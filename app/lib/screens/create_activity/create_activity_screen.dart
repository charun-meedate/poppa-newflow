import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Create Activity (organizer). Not in Figma — built consistent with the design
/// system so organizers can publish an event end-to-end: cover, title,
/// category, date, location, fee, description → publish confirmation.
class CreateActivityScreen extends StatefulWidget {
  const CreateActivityScreen({super.key});

  @override
  State<CreateActivityScreen> createState() => _CreateActivityScreenState();
}

class _CreateActivityScreenState extends State<CreateActivityScreen> {
  final _title = TextEditingController();
  final _location = TextEditingController();
  final _fee = TextEditingController();
  final _desc = TextEditingController();
  int _category = 0;
  bool _hasCover = false;
  DateTime? _date;

  static const _categories = ['วิ่ง', 'ปั่นจักรยาน', 'โยคะ', 'ฟิตเนส', 'อื่นๆ'];

  @override
  void dispose() {
    _title.dispose();
    _location.dispose();
    _fee.dispose();
    _desc.dispose();
    super.dispose();
  }

  bool get _canPublish => _title.text.trim().isNotEmpty && _date != null;

  Future<void> _pickDate() async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 730)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _publish() {
    final d = _date!;
    PoppaScope.read(context).publishEvent(AppEvent(
      id: 'e${DateTime.now().microsecondsSinceEpoch}',
      title: _title.text.trim(),
      category: _categories[_category],
      date: '${d.day}/${d.month}/${d.year}',
      location: _location.text.trim().isEmpty ? 'กรุงเทพมหานคร' : _location.text.trim(),
      fee: _fee.text.trim().isEmpty ? 'ฟรี' : '${_fee.text.trim()} บาท',
    ));
    showDialog<void>(
      context: context,
      builder: (dctx) => AlertDialog(
        backgroundColor: PoppaColors.surfaceMainPrimary,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                  color: PoppaColors.surfaceSuccessSubtle, shape: BoxShape.circle),
              child: const Icon(LucideIcons.check,
                  size: 36, color: PoppaColors.iconSuccessDefault),
            ),
            const SizedBox(height: PoppaSpacing.s16),
            Text('เผยแพร่กิจกรรมแล้ว',
                style: PoppaTypography.headingH4
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
            const SizedBox(height: PoppaSpacing.s4),
            Text('กิจกรรมของคุณพร้อมให้ผู้อื่นค้นพบและเข้าร่วม',
                textAlign: TextAlign.center,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textSecondaryDefault)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dctx).pop();
              Navigator.of(context).maybePop();
            },
            child: Text('เสร็จสิ้น',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textBrandDefault)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'สร้างกิจกรรม',
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              children: [
                _cover(),
                const SizedBox(height: PoppaSpacing.s16),
                _label('ชื่อกิจกรรม'),
                _textField(_title, 'เช่น Bangkok Night Run 2026'),
                const SizedBox(height: PoppaSpacing.s16),
                _label('หมวดหมู่'),
                _categoryChips(),
                const SizedBox(height: PoppaSpacing.s16),
                _label('วันที่จัดงาน'),
                _dateField(),
                const SizedBox(height: PoppaSpacing.s16),
                _label('สถานที่'),
                _textField(_location, 'เช่น สวนลุมพินี, กรุงเทพมหานคร'),
                const SizedBox(height: PoppaSpacing.s16),
                _label('ค่าสมัคร (บาท)'),
                _textField(_fee, 'เช่น 500', keyboard: TextInputType.number),
                const SizedBox(height: PoppaSpacing.s16),
                _label('รายละเอียด'),
                _textField(_desc, 'อธิบายรายละเอียดกิจกรรม...', maxLines: 5),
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
              label: 'เผยแพร่กิจกรรม',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.large,
              fullWidth: true,
              enabled: _canPublish,
              onPressed: _canPublish ? _publish : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _cover() {
    return GestureDetector(
      onTap: () => setState(() => _hasCover = true),
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          color: PoppaColors.surfaceMainSecondary,
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
          border: Border.all(color: PoppaColors.borderMainTertiary, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: _hasCover
            ? Image.asset('assets/illustrations/payment_poster.png',
                fit: BoxFit.cover, width: double.infinity)
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(LucideIcons.imagePlus,
                      size: 32, color: PoppaColors.iconSecondaryDefault),
                  const SizedBox(height: PoppaSpacing.s8),
                  Text('เพิ่มรูปโปสเตอร์',
                      style: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textSecondaryDefault)),
                ],
              ),
      ),
    );
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(bottom: PoppaSpacing.s8),
        child: Text(t,
            style: PoppaTypography.labelMdMedium
                .copyWith(color: PoppaColors.textSecondaryDefault)),
      );

  Widget _textField(TextEditingController c, String hint,
      {int maxLines = 1, TextInputType? keyboard}) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s12),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainSecondary,
        borderRadius: BorderRadius.circular(PoppaRadius.r12),
      ),
      child: TextField(
        controller: c,
        maxLines: maxLines,
        keyboardType: keyboard,
        onChanged: (_) => setState(() {}),
        style: PoppaTypography.bodyLgRegular
            .copyWith(color: PoppaColors.textPrimaryDefault),
        decoration: InputDecoration.collapsed(
          hintText: hint,
          hintStyle: PoppaTypography.bodyLgRegular
              .copyWith(color: PoppaColors.textTertiaryDefault),
        ),
      ),
    );
  }

  Widget _categoryChips() {
    return Wrap(
      spacing: PoppaSpacing.s8,
      runSpacing: PoppaSpacing.s8,
      children: [
        for (int i = 0; i < _categories.length; i++)
          GestureDetector(
            onTap: () => setState(() => _category = i),
            behavior: HitTestBehavior.opaque,
            child: PoppaTag(
              label: _categories[i],
              family: PoppaTagFamily.black,
              selected: _category == i,
            ),
          ),
      ],
    );
  }

  Widget _dateField() {
    final label = _date == null
        ? 'เลือกวันที่'
        : '${_date!.day}/${_date!.month}/${_date!.year}';
    return GestureDetector(
      onTap: _pickDate,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s14),
        decoration: BoxDecoration(
          color: PoppaColors.surfaceMainSecondary,
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
        ),
        child: Row(
          children: [
            const Icon(LucideIcons.calendarDays,
                size: 20, color: PoppaColors.iconPrimaryDefault),
            const SizedBox(width: PoppaSpacing.s8),
            Text(label,
                style: PoppaTypography.bodyLgRegular.copyWith(
                    color: _date == null
                        ? PoppaColors.textTertiaryDefault
                        : PoppaColors.textPrimaryDefault)),
          ],
        ),
      ),
    );
  }
}
