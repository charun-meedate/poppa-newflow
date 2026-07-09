// Renders full app screens to PNG for visual + pixel comparison vs Figma.
//   flutter test test/golden/screen_render.dart  →  .pixel/flutter/<name>.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poppa_ui/poppa_ui.dart';

import 'package:poppa/screens/onboarding/onboarding_question_screen.dart';
import 'package:poppa/screens/onboarding/onboarding_flow.dart';
import 'package:poppa/screens/my_activities/my_activities_screen.dart';
import 'package:poppa/screens/my_activities/my_activities_status_screen.dart';
import 'package:poppa/screens/my_activities/ticket_detail_screen.dart';
import 'package:poppa/screens/payment/payment_method_screen.dart';
import 'package:poppa/screens/payment/payment_success_screen.dart';
import 'package:poppa/screens/chat/chat_screen.dart';
import 'package:poppa/screens/chat/chat_thread_screen.dart';
import 'package:poppa/screens/create_activity/create_activity_screen.dart';
import 'package:poppa/screens/profile/profile_edit_screen.dart';
import 'package:poppa/screens/profile/followers_screen.dart';
import 'package:poppa/screens/profile/daily_checkin_screen.dart';
import 'package:poppa/screens/profile/daily_quest_screen.dart';
import 'package:poppa/screens/profile/badges_screen.dart';
import 'package:poppa/screens/profile/level_rewards_screen.dart';
import 'package:poppa/screens/common/legal_screen.dart';
import 'package:poppa/app/app_state.dart';
import 'package:poppa/screens/match/match_screen.dart';
import 'package:poppa/screens/match/match_profile_screen.dart';
import 'package:poppa/screens/match/matches_list_screen.dart';
import 'package:poppa/screens/match/match_preferences_screen.dart';
import 'package:poppa/screens/payment/payment_review_screen.dart';
import 'package:poppa/screens/profile/profile_screen.dart';
import 'package:poppa/screens/search/search_discover_screen.dart';
import 'package:poppa/screens/home/home_screen.dart';
import 'package:poppa/screens/stories/stories_home_screen.dart';
import 'package:poppa/screens/create_post/discover_feed_screen.dart';
import 'package:poppa/screens/join_event/join_event_screen.dart';
import 'package:poppa/screens/post/post_feed_screen.dart';
import 'package:poppa/screens/post/post_empty_screen.dart';
import 'package:poppa/screens/post/post_report_sheet.dart';
import 'package:poppa/screens/join_event/join_event_ticket_screen.dart';
import 'package:poppa/screens/join_event/join_event_participants_screen.dart';
import 'package:poppa/screens/onboarding/register_flow_screens.dart';
import 'package:poppa/screens/onboarding/register_onboarding_screens.dart';
import 'package:poppa/screens/onboarding/register_profile_screens.dart';
import 'package:poppa/screens/onboarding/register_result_screens.dart';
import 'package:poppa/screens/onboarding/register_permission_screens.dart';
import 'package:poppa/screens/post/post_detail_screen.dart';
import 'package:poppa/screens/stories/story_viewer_screen.dart';
import 'package:poppa/screens/stories/story_settings_screen.dart';
import 'package:poppa/screens/create_post/create_post_composer_screen.dart';
import 'package:poppa/screens/home/home_group_screen.dart';
import 'package:poppa/screens/home/home_category_screen.dart';
import 'package:poppa/screens/home/home_community_screen.dart';
import 'package:poppa/screens/home/home_more_event_screen.dart';

const String _fontsDir =
    '/Users/charunmeedate/dev/poppa-newflow/packages/poppa_ui/fonts';
const String _lucideTtf =
    '/Users/charunmeedate/.pub-cache/hosted/pub.dev/lucide_icons_flutter-3.1.14+2/assets/lucide.ttf';
const String _materialIconsOtf =
    '/Users/charunmeedate/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf';

void _add(FontLoader l, String p) =>
    l.addFont(Future<ByteData>.value(ByteData.sublistView(File(p).readAsBytesSync())));

Future<void> _loadFonts() async {
  final gs = FontLoader('packages/poppa_ui/Google Sans');
  for (final f in const ['GoogleSans-Regular.ttf', 'GoogleSans-Medium.ttf', 'GoogleSans-Bold.ttf']) {
    _add(gs, '$_fontsDir/$f');
  }
  await gs.load();
  final lu = FontLoader('packages/lucide_icons_flutter/Lucide');
  _add(lu, _lucideTtf);
  await lu.load();
  // Material Icons (used by e.g. EventPosterCard's filled heart). Bundled in
  // the app via uses-material-design; load it here so the golden matches.
  final mi = FontLoader('MaterialIcons');
  _add(mi, _materialIconsOtf);
  await mi.load();
}

class _Screen {
  const _Screen(this.name, this.child, {this.scale = 3});
  final String name;
  final Widget child;
  final double scale;
}

final List<_Screen> _screens = [
  const _Screen('register__onboarding_q1', OnboardingQuestionScreen()),
  const _Screen('my_activities__main', MyActivitiesScreen()),
  const _Screen('payment__review', PaymentReviewScreen()),
  const _Screen('profile__main', ProfileScreen()),
  const _Screen('profile__activity', ProfileScreen(initialTab: 1)),
  const _Screen('search__discover', SearchDiscoverScreen()),
  const _Screen('home__main', HomeScreen()),
  const _Screen('stories__home', StoriesHomeScreen()),
  const _Screen('create_post__feed', DiscoverFeedScreen()),
  const _Screen('join_event__main', JoinEventScreen()),
  const _Screen('post__main', PostFeedScreen()),
  const _Screen('post__empty', PostEmptyScreen()),
  _Screen('post__report', Stack(children: [
    const PostFeedScreen(),
    const Positioned.fill(child: ColoredBox(color: PoppaColors.surfaceOverlay50pct)),
    const Align(alignment: Alignment.bottomCenter, child: PostReportSheet()),
  ])),
  _Screen('post__menu_report', Stack(children: [
    const PostFeedScreen(),
    const Positioned(right: 16, top: 200, child: MeatballPopup(isOwn: false)),
  ])),
  _Screen('post__menu_delete', Stack(children: [
    const PostFeedScreen(),
    const Positioned(right: 16, top: 200, child: MeatballPopup(isOwn: true)),
  ])),
  for (int i = 1; i < onboardingQuestions.length; i++)
    _Screen('register__onboarding_q${i + 1}',
        OnboardingQuestionScreen(
            question: onboardingQuestions[i], step: i + 1, total: 7)),
  const _Screen('join_event__tickets', JoinEventTicketScreen()),
  const _Screen('join_event__participants', JoinEventParticipantsScreen()),
  const _Screen('my_activities__populated', MyActivitiesScreen(activities: [
    ActivityItem(
      poster: 'paysuccess_event_poster.png',
      title: 'Awaken Bangkok Midnight Marathon 2025',
      location: 'ถนนสนามไชย, กรุงเทพมหานคร',
      date: 'อาทิตย์ 21 ธันวาคม 2025',
    ),
  ])),
  const _Screen('my_activities__status', MyActivitiesStatusScreen()),
  const _Screen('my_activities__status_empty', MyActivitiesStatusScreen(items: [])),
  const _Screen('my_activities__ticket', TicketDetailScreen()),
  const _Screen('payment__method', PaymentMethodScreen(amount: '3,400 บาท')),
  const _Screen('payment__success', PaymentSuccessScreen(
    eventTitle: 'Awaken Bangkok Midnight Marathon 2025',
    poster: 'payment_poster.png',
    date: 'อาทิตย์ 21 - จันทร์ 22 ธันวาคม 2025',
    amount: '3,400 บาท',
  )),
  const _Screen('chat__list', ChatScreen()),
  const _Screen('chat__thread', ChatThreadScreen(conversationId: 'c1')),
  const _Screen('create_activity__form', CreateActivityScreen()),
  const _Screen('profile__edit', ProfileEditScreen()),
  const _Screen('profile__followers', FollowersScreen()),
  const _Screen('profile__achievement_checkin', DailyCheckInScreen()),
  const _Screen('profile__achievement_quest', DailyQuestScreen()),
  const _Screen('profile__achievement_badges', BadgesScreen()),
  const _Screen('profile__achievement_rewards', LevelRewardsScreen()),
  const _Screen('legal__terms', LegalScreen(title: 'ข้อกำหนดและเงื่อนไขการให้บริการ')),
  const _Screen('match__deck', MatchScreen()),
  const _Screen('match__profile', MatchProfileScreen(
    profile: MatchProfile(
      id: 'm0', name: 'มิ้นท์', age: 25, avatar: 'search_avatar.jpg',
      photo: 'register_slide1.jpg', bio: 'ชอบวิ่งยามเช้าและตามหาคาเฟ่ใหม่ ๆ 🏃‍♀️☕',
      event: 'Awaken Bangkok Midnight Marathon 2025',
      interests: ['วิ่ง', 'คาเฟ่', 'ดนตรี'], distanceKm: 3),
  )),
  const _Screen('match__matches', MatchesListScreen()),
  const _Screen('match__prefs', MatchPreferencesScreen()),
  const _Screen('register__gender', RegisterGenderScreen()),
  const _Screen('register__interests', RegisterInterestsScreen()),
  const _Screen('register__otp', RegisterOtpScreen()),
  const _Screen('register__loading', RegisterLoadingScreen()),
  const _Screen('post__detail', PostDetailScreen()),
  const _Screen('post__detail_liked', PostDetailScreen(liked: true, showLoadMore: true)),
  const _Screen('stories__viewer', StoryViewerScreen()),
  const _Screen('stories__viewer_owner', StoryViewerScreen(showViewers: true)),
  const _Screen('stories__viewer_report', StoryViewerScreen(showReport: true)),
  const _Screen('stories__settings', StorySettingsScreen()),
  const _Screen('create_post__composer', CreatePostComposerScreen()),
  const _Screen('home__group', HomeGroupScreen()),
  const _Screen('home__category', HomeCategoryScreen()),
  const _Screen('home__community', HomeCommunityScreen()),
  const _Screen('home__more_event', HomeMoreEventScreen()),
  // Register flow — full prototype screens.
  const _Screen('register__splash', RegisterSplashScreen()),
  const _Screen('register__intro', RegisterIntroScreen()),
  const _Screen('register__phone', RegisterPhoneScreen()),
  const _Screen('register__terms', RegisterTermsScreen()),
  const _Screen('register__location', RegisterLocationPermissionScreen()),
  const _Screen('register__upload', RegisterUploadScreen()),
  const _Screen('register__birthdate', RegisterBirthdateScreen()),
  const _Screen('register__character', RegisterCharacterIntroScreen()),
  const _Screen('register__wolf_intro', RegisterWolfIntroScreen()),
  const _Screen('register__wolf_details', RegisterWolfDetailsScreen()),
  const _Screen('register__notification', RegisterNotificationPermissionScreen()),
];

void main() {
  testWidgets('render screens', (tester) async {
    // Draw the Figma mock status bar (9:41 + icons) so goldens match the
    // artboards; the real app leaves this off and uses the OS status bar.
    PoppaStatusBar.mockMode = true;
    await _loadFonts();
    tester.view.physicalSize = const Size(2000, 4000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final s in _screens) {
      final key = GlobalKey();
      await tester.runAsync(() async {
        await tester.pumpWidget(MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: PoppaTheme.light,
          home: Align(
            alignment: Alignment.topLeft,
            child: RepaintBoundary(
              key: key,
              child: Material(
                type: MaterialType.transparency,
                child: SizedBox(width: 390, height: 844, child: s.child),
              ),
            ),
          ),
        ));
        // Decode every illustration asset before capturing (else they paint
        // blank). Precaching all is simpler than tracking per-screen usage.
        final illustrations = Directory('assets/illustrations')
            .listSync()
            .whereType<File>()
            .where((f) =>
                (f.path.endsWith('.png') || f.path.endsWith('.jpg')) &&
                f.lengthSync() > 0);
        for (final f in illustrations) {
          final rel = 'assets/illustrations/${f.uri.pathSegments.last}';
          // onError swallows asset load failures (e.g. partially-written files)
          // instead of letting them surface as test exceptions.
          await precacheImage(AssetImage(rel), key.currentContext!,
              onError: (_, _) {});
        }
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        final boundary =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await boundary.toImage(pixelRatio: s.scale);
        final png = (await image.toByteData(format: ui.ImageByteFormat.png))!;
        final dir = Directory('.pixel/flutter')..createSync(recursive: true);
        File('${dir.path}/${s.name}.png').writeAsBytesSync(png.buffer.asUint8List());
        image.dispose();
        // ignore: avoid_print
        print('rendered ${s.name} ${boundary.size}');
      });
      expect(tester.takeException(), isNull, reason: s.name);
    }
  });
}
