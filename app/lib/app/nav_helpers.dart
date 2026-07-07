import 'package:flutter/widgets.dart';

import 'app_state.dart';

/// Bottom-nav handler for full-screen routes pushed ABOVE the shell: pop back to
/// the shell, then switch to the tapped tab. Lets deep screens' AppBottomNav
/// behave like the shell's.
void shellTabFromPushed(BuildContext context, int index) {
  final state = PoppaScope.read(context);
  Navigator.of(context).popUntil((r) => r.isFirst);
  state.goToTab(index);
}
