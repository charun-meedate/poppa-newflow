import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'register_scaffold.dart';

/// iOS-style text (approximation — the real system uses SF Pro; the app font is
/// used here, matching how the mock status bar approximates the OS chrome).
const _iosTitle = TextStyle(
    fontFamily: PoppaTypography.fontFamily,
    fontSize: 17,
    height: 22 / 17,
    fontWeight: FontWeight.w700,
    color: Color(0xFF000000));
const _iosBody = TextStyle(
    fontFamily: PoppaTypography.fontFamily,
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w400,
    color: Color(0xFF8A8A8E));

/// iOS location-permission prompt (Figma 1:6011): frosted card with the app
/// icon, a map preview and the three allow/deny options, over the orange
/// gradient.
class RegisterLocationPermissionScreen extends StatelessWidget {
  const RegisterLocationPermissionScreen({super.key, this.onChoose});
  final VoidCallback? onChoose;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: RegisterScaffold.gradient),
      child: Stack(
        children: [
          const Positioned(
            top: 0, left: 0, right: 0,
            child: PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F7).withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _appIcon(),
                    const SizedBox(height: 16),
                    const Text('Allow “App Name” to use your location?',
                        style: _iosTitle),
                    const SizedBox(height: 8),
                    const Text(
                        'Your location will be used to show you nearby places, traffic updates, and find your location.',
                        style: _iosBody),
                    const SizedBox(height: 16),
                    _map(),
                    const SizedBox(height: 20),
                    _button('Allow Once', true),
                    const SizedBox(height: 8),
                    _button('Allow While Using App', true),
                    const SizedBox(height: 8),
                    _button('Don’t Allow', false),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _appIcon() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4DA2FF), Color(0xFF1E7BF6)],
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Icon(LucideIcons.navigation,
          size: 30, color: Color(0xFFFFFFFF)),
    );
  }

  Widget _map() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Stack(
        children: [
          Image.asset('assets/illustrations/register_loc_map.jpg',
              width: double.infinity, height: 150, fit: BoxFit.cover),
          Positioned(
            top: 8, left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFF).withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(LucideIcons.navigation, size: 12, color: Color(0xFF1E7BF6)),
                  SizedBox(width: 4),
                  Text('Precise: On',
                      style: TextStyle(
                          fontFamily: PoppaTypography.fontFamily,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E7BF6))),
                ],
              ),
            ),
          ),
          const Positioned.fill(
            child: Center(
              child: Icon(Icons.circle, size: 16, color: Color(0xFF1E7BF6)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _button(String label, bool bold) {
    return GestureDetector(
      onTap: onChoose,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF).withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label,
            style: TextStyle(
                fontFamily: PoppaTypography.fontFamily,
                fontSize: 17,
                fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
                color: const Color(0xFF000000))),
      ),
    );
  }
}

/// iOS notification-permission alert (Figma 1:5977).
class RegisterNotificationPermissionScreen extends StatelessWidget {
  const RegisterNotificationPermissionScreen({super.key, this.onChoose});
  final VoidCallback? onChoose;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: RegisterScaffold.gradient),
      child: Stack(
        children: [
          const Positioned(
            top: 0, left: 0, right: 0,
            child: PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('“Poppa” Would Like to Send You Notifications',
                        style: _iosTitle),
                    const SizedBox(height: 8),
                    const Text(
                        'Notifications may include alerts, sounds, and icon badges. These can be configured in Setting',
                        style: _iosBody),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(child: _button('Don’t Allow')),
                        const SizedBox(width: 12),
                        Expanded(child: _button('Allow')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _button(String label) {
    return GestureDetector(
      onTap: onChoose,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFE9E9EB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label,
            style: const TextStyle(
                fontFamily: PoppaTypography.fontFamily,
                fontSize: 17,
                fontWeight: FontWeight.w500,
                color: Color(0xFF000000))),
      ),
    );
  }
}
