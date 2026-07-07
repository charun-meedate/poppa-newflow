import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';

/// Edit profile ("แก้ไขโปรไฟล์"). Not a distinct Figma frame — built consistent
/// with the design system. Edits name + bio and writes back to [PoppaAppState].
class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  late final TextEditingController _name;
  late final TextEditingController _bio;

  @override
  void initState() {
    super.initState();
    final state = PoppaScope.read(context);
    _name = TextEditingController(text: state.userName);
    _bio = TextEditingController(text: state.userBio);
  }

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    super.dispose();
  }

  void _save() {
    PoppaScope.read(context).setProfile(
        name: _name.text.trim().isEmpty ? 'Phoenix' : _name.text.trim(),
        bio: _bio.text);
    Navigator.of(context).maybePop();
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
        content: Text('บันทึกโปรไฟล์แล้ว'), duration: Duration(seconds: 1)));
  }

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'แก้ไขโปรไฟล์',
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: Column(
                children: [
                  Center(
                    child: SizedBox(
                      width: 96,
                      height: 96,
                      child: Stack(
                        children: [
                          PoppaImage.avatar(
                            image: AssetImage(
                                'assets/illustrations/${state.userAvatar}'),
                            size: 96,
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: GestureDetector(
                              onTap: () =>
                                  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                                      const SnackBar(
                                          content: Text('เลือกรูปโปรไฟล์'),
                                          duration: Duration(seconds: 1))),
                              behavior: HitTestBehavior.opaque,
                              child: Container(
                                width: 32,
                                height: 32,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: PoppaColors.surfaceBrandSolidDefault,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: PoppaColors.surfaceMainPrimary,
                                      width: 2),
                                ),
                                child: const Icon(LucideIcons.camera,
                                    size: 16,
                                    color: PoppaColors.iconPrimaryInverse),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: PoppaSpacing.s24),
                  _field('ชื่อ', _name),
                  const SizedBox(height: PoppaSpacing.s16),
                  _field('เกี่ยวกับฉัน', _bio, maxLines: 4),
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
                left: PoppaSpacing.s16, right: PoppaSpacing.s16,
                top: PoppaSpacing.s12, bottom: PoppaSpacing.s40),
            child: PoppaButton(
              label: 'บันทึก',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.large,
              fullWidth: true,
              onPressed: _save,
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(String label, TextEditingController ctrl, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: PoppaTypography.labelMdMedium
                .copyWith(color: PoppaColors.textSecondaryDefault)),
        const SizedBox(height: PoppaSpacing.s8),
        Container(
          padding: const EdgeInsets.symmetric(
              horizontal: PoppaSpacing.s16, vertical: PoppaSpacing.s12),
          decoration: BoxDecoration(
            color: PoppaColors.surfaceMainSecondary,
            borderRadius: BorderRadius.circular(PoppaRadius.r12),
          ),
          child: TextField(
            controller: ctrl,
            maxLines: maxLines,
            style: PoppaTypography.bodyLgRegular
                .copyWith(color: PoppaColors.textPrimaryDefault),
            decoration: const InputDecoration.collapsed(hintText: ''),
          ),
        ),
      ],
    );
  }
}
