import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../common/legal_screen.dart';
import '../create_activity/create_activity_screen.dart';
import '../onboarding/onboarding_flow.dart';

/// Story archive / account "การตั้งค่าและกิจกรรม" settings menu (Figma 1:74150),
/// reached from the profile hamburger. Grouped icon menu rows.
class StorySettingsScreen extends StatelessWidget {
  const StorySettingsScreen({super.key});

  void _toast(BuildContext context, String msg) =>
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          SnackBar(content: Text(msg), duration: const Duration(seconds: 1)));

  void _openLegal(BuildContext context, String title) => Navigator.of(context)
      .push(MaterialPageRoute(builder: (_) => LegalScreen(title: title)));

  void _logout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dctx) => AlertDialog(
        backgroundColor: PoppaColors.surfaceMainPrimary,
        title: Text('ออกจากระบบ?',
            style: PoppaTypography.headingH4
                .copyWith(color: PoppaColors.textPrimaryDefault)),
        content: Text('คุณจะต้องเข้าสู่ระบบอีกครั้งเพื่อใช้งาน',
            style: PoppaTypography.bodyMdRegular
                .copyWith(color: PoppaColors.textSecondaryDefault)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dctx).pop(),
            child: Text('ยกเลิก',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textSecondaryDefault)),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dctx).pop();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const OnboardingFlow()),
                (r) => false,
              );
            },
            child: Text('ออกจากระบบ',
                style: PoppaTypography.buttonMd
                    .copyWith(color: PoppaColors.textDangerDefault)),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: 'การตั้งค่าและกิจกรรม',
            alignment: PoppaTopNavAlignment.center,
            leadingIcon: LucideIcons.arrowLeft,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Section(
                    label: 'กิจกรรม',
                    rows: [
                      _Row(
                          icon: LucideIcons.history,
                          label: 'คลังสตอรี่',
                          border: true,
                          onTap: () => _toast(context, 'คลังสตอรี่ของคุณ')),
                      _Row(
                          icon: LucideIcons.calendarPlus,
                          label: 'สร้างกิจกรรม',
                          onTap: () => Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => const CreateActivityScreen()))),
                    ],
                  ),
                  _Section(
                    label: 'ความปลอดภัยและสิทธิการใช้งาน',
                    rows: [
                      _Row(
                          icon: LucideIcons.user,
                          label: 'บัญชี',
                          border: true,
                          onTap: () => _toast(context, 'การตั้งค่าบัญชี')),
                      _Row(
                          icon: LucideIcons.shield,
                          label: 'นโยบายความเป็นส่วนตัว',
                          border: true,
                          onTap: () =>
                              _openLegal(context, 'นโยบายความเป็นส่วนตัว')),
                      _Row(
                          icon: LucideIcons.fileText,
                          label: 'ข้อกำหนดและเงื่อนไขการให้บริการ',
                          onTap: () => _openLegal(
                              context, 'ข้อกำหนดและเงื่อนไขการให้บริการ')),
                    ],
                  ),
                  _Section(
                    label: 'ระบบ',
                    rows: [
                      _Row(
                          icon: LucideIcons.logOut,
                          label: 'ออกจากระบบ',
                          onTap: () => _logout(context)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.label, required this.rows});
  final String label;
  final List<_Row> rows;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: PoppaSpacing.s12, right: PoppaSpacing.s12, top: PoppaSpacing.s12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: PoppaTypography.labelSmMedium
                  .copyWith(color: PoppaColors.textSecondaryDefault)),
          const SizedBox(height: PoppaSpacing.s4),
          ...rows,
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(
      {required this.icon, required this.label, this.border = false, this.onTap});
  final IconData icon;
  final String label;
  final bool border;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
      height: 48,
      decoration: border
          ? const BoxDecoration(
              border: Border(
                  bottom: BorderSide(
                      color: PoppaColors.borderMainSecondary, width: 1)))
          : null,
      child: Row(
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: Center(
                child: Icon(icon, size: 20, color: PoppaColors.iconPrimaryDefault)),
          ),
          const SizedBox(width: PoppaSpacing.s8),
          Expanded(
            child: Text(label,
                style: PoppaTypography.bodyMdRegular
                    .copyWith(color: PoppaColors.textPrimaryDefault)),
          ),
          const SizedBox(
            width: 40,
            height: 40,
            child: Center(
                child: Icon(LucideIcons.chevronRight,
                    size: 20, color: PoppaColors.iconPrimaryDefault)),
          ),
        ],
      ),
      ),
    );
  }
}
