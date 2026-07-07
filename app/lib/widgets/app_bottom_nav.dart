import 'package:flutter/widgets.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// The app's bottom navigation, shared across Home / My Activities / Profile /
/// etc. so every flow shows an identical, consistent tab bar (Figma "Navbar").
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.currentIndex, this.onChanged});

  final int currentIndex;
  final ValueChanged<int>? onChanged;

  // Index order is stable (screens hard-code currentIndex): หาคู่ is appended
  // last (index 5) so existing 0–4 don't shift. Labels kept short so 6 tabs fit.
  static const List<PoppaNavBarItem> items = [
    PoppaNavBarItem(icon: LucideIcons.house, activeIcon: LucideIcons.house, label: 'หน้าแรก'),
    PoppaNavBarItem(icon: LucideIcons.compass, activeIcon: LucideIcons.compass, label: 'สำรวจ'),
    PoppaNavBarItem(icon: LucideIcons.calendarFold, activeIcon: LucideIcons.calendarFold, label: 'กิจกรรม'),
    PoppaNavBarItem(icon: LucideIcons.messageCircle, activeIcon: LucideIcons.messageCircle, label: 'ข้อความ'),
    PoppaNavBarItem(icon: LucideIcons.user, activeIcon: LucideIcons.user, label: 'โปรไฟล์'),
    PoppaNavBarItem(icon: LucideIcons.heartHandshake, activeIcon: LucideIcons.heartHandshake, label: 'หาคู่'),
  ];

  @override
  Widget build(BuildContext context) {
    return PoppaNavBar(
      items: items,
      currentIndex: currentIndex,
      onChanged: onChanged ?? (_) {},
    );
  }
}
