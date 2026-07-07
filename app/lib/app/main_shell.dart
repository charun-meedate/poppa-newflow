import 'package:flutter/widgets.dart';

import 'app_state.dart';
import '../screens/home/home_screen.dart';
import '../screens/create_post/discover_feed_screen.dart';
import '../screens/my_activities/my_activities_screen.dart';
import '../screens/chat/chat_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/match/match_screen.dart';

/// The app's 5-tab shell. The active tab lives in [PoppaAppState.currentTab] so
/// any route — including full-screen routes pushed above the shell — can switch
/// tabs via `PoppaScope.read(context).goToTab(i)` (then pop back to the shell).
/// Each tab draws its own AppBottomNav; tapping a tab calls goToTab.
class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final state = PoppaScope.of(context);
    void go(int i) => state.goToTab(i);
    return IndexedStack(
      index: state.currentTab,
      children: [
        HomeScreen(onNavTap: go),
        DiscoverFeedScreen(onNavTap: go),
        MyActivitiesScreen(onNavTap: go),
        ChatScreen(onNavTap: go),
        ProfileScreen(onNavTap: go),
        MatchScreen(onNavTap: go),
      ],
    );
  }
}
