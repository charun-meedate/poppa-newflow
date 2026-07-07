import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'app/app_state.dart';
import 'screens/onboarding/onboarding_flow.dart';

void main() => runApp(const PoppaApp());

class PoppaApp extends StatefulWidget {
  const PoppaApp({super.key});

  @override
  State<PoppaApp> createState() => _PoppaAppState();
}

class _PoppaAppState extends State<PoppaApp> {
  final PoppaAppState _state = PoppaAppState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Poppa',
      debugShowCheckedModeBanner: false,
      theme: PoppaTheme.light.copyWith(
        // Smooth, modern page transitions across all platforms.
        pageTransitionsTheme: const PageTransitionsTheme(builders: {
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        }),
      ),
      // Screens draw their own chrome (status bar, gradients) as raw Stacks
      // rather than Scaffolds, so provide a transparent Material ancestor for
      // every route — otherwise Text renders with the "no Material" yellow
      // underline. The PoppaScope wraps ABOVE the Navigator so every route,
      // including full-screen routes pushed above MainShell, can read/write
      // shared app state.
      builder: (context, child) => PoppaScope(
        state: _state,
        child: Material(
          type: MaterialType.transparency,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: const OnboardingFlow(),
    );
  }
}
