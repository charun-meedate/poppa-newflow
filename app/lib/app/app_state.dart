import 'package:flutter/material.dart' show RangeValues;
import 'package:flutter/widgets.dart';

/// Registration lifecycle state for an event the user signed up for.
enum RegStatus { pending, cancelled, done }

/// An event published by an organizer via Create Activity.
class AppEvent {
  const AppEvent({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.location,
    required this.fee,
    this.poster = 'payment_poster.png',
  });
  final String id;
  final String title;
  final String category;
  final String date;
  final String location;
  final String fee;
  final String poster;
}

/// A person shown in the "หาคู่" (find-a-match) deck — someone attending events.
class MatchProfile {
  const MatchProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.avatar,
    required this.photo,
    required this.bio,
    required this.event,
    required this.interests,
    required this.distanceKm,
  });
  final String id;
  final String name;
  final int age;
  final String avatar;
  final String photo;
  final String bio;
  final String event; // event they're attending
  final List<String> interests;
  final int distanceKm;
}

/// A community post shown in the feed. User-created posts are prepended to the
/// seeded feed so "create post → appears in สำรวจ" works end-to-end.
class FeedPost {
  FeedPost({
    required this.id,
    required this.avatar,
    required this.name,
    this.time = 'เมื่อสักครู่',
    required this.caption,
    this.media,
    this.likes = 0,
    this.comments = 0,
    this.liked = false,
    this.showFollow = false,
    this.isOwn = false,
  });

  final String id;
  final String avatar; // asset filename under assets/illustrations
  final String name;
  final String time;
  final String caption;
  final String? media; // asset path or null (text-only)
  int likes;
  int comments;
  bool liked;
  final bool showFollow;
  final bool isOwn;
}

/// An event the user has registered for (created when payment completes).
class EventRegistration {
  EventRegistration({
    required this.id,
    required this.eventTitle,
    required this.poster,
    required this.location,
    required this.date,
    required this.ticketType,
    required this.category,
    required this.price,
    required this.participants,
    this.status = RegStatus.pending,
  });

  final String id;
  final String eventTitle;
  final String poster;
  final String location;
  final String date;
  final String ticketType;
  final String category;
  final String price;
  final int participants;
  RegStatus status;
}

/// One chat message.
class ChatMessage {
  ChatMessage({required this.text, required this.fromMe, required this.time});
  final String text;
  final bool fromMe;
  final String time;
}

/// A conversation thread with another user.
class Conversation {
  Conversation({
    required this.id,
    required this.name,
    required this.avatar,
    required this.messages,
    this.unread = 0,
    this.online = false,
  });

  final String id;
  final String name;
  final String avatar;
  final List<ChatMessage> messages;
  int unread;
  final bool online;

  String get lastMessage => messages.isEmpty ? '' : messages.last.text;
  String get lastTime => messages.isEmpty ? '' : messages.last.time;
}

/// Single in-memory source of truth for the running prototype. Screens read it
/// via [PoppaScope.of] and mutate it through the methods below; listeners
/// rebuild automatically. No persistence — resets on restart, which is fine for
/// a navigable prototype.
class PoppaAppState extends ChangeNotifier {
  PoppaAppState() {
    _seed();
  }

  // Current user identity (from onboarding).
  String userName = 'Phoenix';
  String userAvatar = 'createpost_avatar1.png';
  String userBio =
      'ชอบออกไปใช้ชีวิตผ่านอีเวนต์ใหม่ ๆ 🎉 ทั้งวิ่ง คอนเสิร์ต คาเฟ่ และกิจกรรมสนุก ๆ เชื่อว่าทุกประสบการณ์ดี ๆ เริ่มจากการลองออกไปเจออะไรใหม่เสมอ ✨';

  void setProfile({String? name, String? bio}) {
    if (name != null && name.trim().isNotEmpty) userName = name.trim();
    if (bio != null) userBio = bio.trim();
    notifyListeners();
  }

  /// Events published by the organizer (Create Activity). Surfaced at the top of
  /// the Home event rail so "create activity → visible" works.
  final List<AppEvent> createdEvents = [];
  void publishEvent(AppEvent e) {
    createdEvents.insert(0, e);
    notifyListeners();
  }

  // Home location filter.
  String homeCity = 'กรุงเทพมหานคร';
  void setCity(String city) {
    if (city != homeCity) {
      homeCity = city;
      notifyListeners();
    }
  }

  /// Communities the user has joined (by name).
  final Set<String> joinedCommunities = {};
  bool isJoined(String name) => joinedCommunities.contains(name);
  void toggleJoin(String name) {
    if (!joinedCommunities.add(name)) joinedCommunities.remove(name);
    notifyListeners();
  }

  /// Active shell tab (0=Home,1=Explore,2=Activities,3=Chat,4=Profile). Kept in
  /// app state so any route — including full-screen routes pushed above the
  /// shell — can switch tabs via [goToTab].
  int currentTab = 0;

  void goToTab(int index) {
    if (index != currentTab) {
      currentTab = index;
      notifyListeners();
    }
  }

  final List<FeedPost> userPosts = [];
  final List<EventRegistration> registrations = [];
  final List<Conversation> conversations = [];

  // --- หาคู่ (find a match) ---
  final List<MatchProfile> matchDeck = [];
  final List<MatchProfile> matches = [];
  final Set<String> likedProfiles = {};
  final Set<String> passedProfiles = {};
  // People who already liked you → liking them back is an instant match.
  final Set<String> _likesYou = {'m0', 'm2', 'm4', 'm6'};

  bool likesYou(String id) => _likesYou.contains(id);

  /// Returns true if liking [p] produced a match.
  bool likeProfile(MatchProfile p) {
    likedProfiles.add(p.id);
    final match = _likesYou.contains(p.id);
    if (match && !matches.any((m) => m.id == p.id)) matches.insert(0, p);
    notifyListeners();
    return match;
  }

  void passProfile(MatchProfile p) {
    passedProfiles.add(p.id);
    notifyListeners();
  }

  /// Match preferences.
  RangeValues ageRange = const RangeValues(22, 35);
  double maxDistanceKm = 25;
  String matchGender = 'ทุกเพศ'; // ทุกเพศ | ชาย | หญิง
  void setPreferences({RangeValues? age, double? distance, String? gender}) {
    if (age != null) ageRange = age;
    if (distance != null) maxDistanceKm = distance;
    if (gender != null) matchGender = gender;
    notifyListeners();
  }

  void _seed() {
    conversations.addAll([
      Conversation(
        id: 'c1',
        name: 'Alex Albon',
        avatar: 'createpost_avatar1.png',
        online: true,
        messages: [
          ChatMessage(text: 'เจอกันที่งานวิ่งนะ! 🏃', fromMe: false, time: '09:30'),
          ChatMessage(text: 'ได้เลย เดี๋ยวเจอกันหน้างาน', fromMe: true, time: '09:32'),
          ChatMessage(text: 'อย่าลืมเอาเบอร์ BIB มาด้วยนะ', fromMe: false, time: '09:33'),
        ],
        unread: 1,
      ),
      Conversation(
        id: 'c2',
        name: 'Marvin McKinney',
        avatar: 'createpost_avatar2.png',
        messages: [
          ChatMessage(text: 'ขอบคุณสำหรับคำแนะนำครับ', fromMe: false, time: 'เมื่อวาน'),
        ],
      ),
      Conversation(
        id: 'c3',
        name: 'BKKmidnightmarathon',
        avatar: 'home_avatar1.png',
        messages: [
          ChatMessage(
              text: 'ยินดีต้อนรับสู่ Awaken Bangkok Midnight Marathon 2025!',
              fromMe: false,
              time: '2 วัน'),
        ],
      ),
    ]);

    createdEvents.addAll(const [
      AppEvent(id: 'me0', title: 'Awaken Bangkok Midnight Marathon 2025', category: 'วิ่ง', date: '21 ธ.ค. 25', location: 'ถนนสนามไชย, กรุงเทพฯ', fee: '700 บาท', poster: 'home_poster0.png'),
      AppEvent(id: 'me1', title: 'Chiang Mai Trail Challenge', category: 'วิ่งเทรล', date: '11 ม.ค. 26', location: 'ดอยสุเทพ, เชียงใหม่', fee: '1,200 บาท', poster: 'home_poster1.png'),
      AppEvent(id: 'me2', title: 'Sunset Beach Run Phuket', category: 'วิ่ง', date: '25 ม.ค. 26', location: 'หาดกะตะ, ภูเก็ต', fee: '900 บาท', poster: 'home_poster2.png'),
      AppEvent(id: 'me3', title: 'Bangkok Cycling Fondo 100', category: 'ปั่นจักรยาน', date: '8 ก.พ. 26', location: 'พุทธมณฑล, นครปฐม', fee: '1,500 บาท', poster: 'home_poster3.png'),
      AppEvent(id: 'me4', title: 'Riverside Morning Yoga', category: 'โยคะ', date: '15 ก.พ. 26', location: 'เจริญนคร, กรุงเทพฯ', fee: 'ฟรี', poster: 'home_poster4.png'),
      AppEvent(id: 'me5', title: 'HYROX Bangkok 2026', category: 'ฟิตเนส', date: '1 มี.ค. 26', location: 'ไบเทค บางนา, กรุงเทพฯ', fee: '2,000 บาท', poster: 'home_poster5.png'),
      AppEvent(id: 'me6', title: 'Khao Yai Ultra Trail', category: 'วิ่งเทรล', date: '14 มี.ค. 26', location: 'เขาใหญ่, นครราชสีมา', fee: '1,800 บาท', poster: 'home_poster6.png'),
      AppEvent(id: 'me7', title: 'City Night Fun Run 5K', category: 'วิ่ง', date: '22 มี.ค. 26', location: 'สยามสแควร์, กรุงเทพฯ', fee: '500 บาท', poster: 'home_poster7.png'),
      AppEvent(id: 'me8', title: 'Pilates & Wellness Retreat', category: 'พิลาทิส', date: '5 เม.ย. 26', location: 'หัวหิน, ประจวบฯ', fee: '2,500 บาท', poster: 'home_poster8.png'),
      AppEvent(id: 'me9', title: 'Pattaya Triathlon Series', category: 'ไตรกีฬา', date: '19 เม.ย. 26', location: 'จอมเทียน, ชลบุรี', fee: '3,000 บาท', poster: 'home_poster9.png'),
    ]);

    matchDeck.addAll(const [
      MatchProfile(id: 'm0', name: 'มิ้นท์', age: 25, avatar: 'search_avatar.jpg', photo: 'register_slide1.jpg', bio: 'ชอบวิ่งยามเช้าและตามหาคาเฟ่ใหม่ ๆ 🏃‍♀️☕', event: 'Awaken Bangkok Midnight Marathon 2025', interests: ['วิ่ง', 'คาเฟ่', 'ดนตรี'], distanceKm: 3),
      MatchProfile(id: 'm1', name: 'ต้นน้ำ', age: 28, avatar: 'home_avatar1.png', photo: 'register_slide2.jpg', bio: 'สายเทรลตัวจริง อยากมีเพื่อนซ้อมไปด้วยกัน 🏔️', event: 'Chiang Mai Trail Challenge', interests: ['วิ่งเทรล', 'แคมป์ปิ้ง', 'ถ่ายรูป'], distanceKm: 8),
      MatchProfile(id: 'm2', name: 'ฟ้า', age: 24, avatar: 'stories_avatar.jpg', photo: 'register_slide3.jpg', bio: 'โยคะทุกเย็น รักสุขภาพและต้นไม้ 🧘‍♀️🌿', event: 'Riverside Morning Yoga', interests: ['โยคะ', 'ต้นไม้', 'อาหารคลีน'], distanceKm: 5),
      MatchProfile(id: 'm3', name: 'เจได', age: 30, avatar: 'createpost_avatar2.png', photo: 'search_story_2.jpg', bio: 'ปั่นจักรยานทุกวันหยุด หาเพื่อนร่วมทริป 🚴', event: 'Bangkok Cycling Fondo 100', interests: ['ปั่นจักรยาน', 'กาแฟ', 'ท่องเที่ยว'], distanceKm: 12),
      MatchProfile(id: 'm4', name: 'ปูเป้', age: 26, avatar: 'search_story_3.jpg', photo: 'stories_media1.jpg', bio: 'HYROX & ฟิตเนส 💪 มองหาคู่ซ้อมที่จริงจังเหมือนกัน', event: 'HYROX Bangkok 2026', interests: ['ฟิตเนส', 'เวทเทรนนิ่ง', 'มื้อโปรตีน'], distanceKm: 6),
      MatchProfile(id: 'm5', name: 'กันต์', age: 29, avatar: 'home_avatar2.png', photo: 'stories_media2.jpg', bio: 'นักไตรกีฬา ว่าย-ปั่น-วิ่ง ครบ 🏊🚴🏃', event: 'Pattaya Triathlon Series', interests: ['ไตรกีฬา', 'ว่ายน้ำ', 'ทะเล'], distanceKm: 15),
      MatchProfile(id: 'm6', name: 'ไอซ์', age: 23, avatar: 'createpost_avatar1.png', photo: 'homecommunity_activity2.jpg', bio: 'สาย fun run เน้นสนุก ถ่ายรูปสวย ๆ 📸', event: 'City Night Fun Run 5K', interests: ['วิ่ง', 'ถ่ายรูป', 'คอนเสิร์ต'], distanceKm: 4),
      MatchProfile(id: 'm7', name: 'พลอย', age: 27, avatar: 'profile_avatar.png', photo: 'homecommunity_activity5.jpg', bio: 'พิลาทิส + เวลเนส รักการดูแลตัวเอง ✨', event: 'Pilates & Wellness Retreat', interests: ['พิลาทิส', 'สปา', 'โยคะ'], distanceKm: 9),
    ]);
  }

  // --- Posts ---
  void addPost(FeedPost post) {
    userPosts.insert(0, post);
    notifyListeners();
  }

  void toggleLike(FeedPost post) {
    post.liked = !post.liked;
    post.likes += post.liked ? 1 : -1;
    notifyListeners();
  }

  void removePost(FeedPost post) {
    userPosts.remove(post);
    notifyListeners();
  }

  // --- Registrations ---
  void registerEvent(EventRegistration reg) {
    registrations.insert(0, reg);
    notifyListeners();
  }

  void setRegistrationStatus(String id, RegStatus status) {
    for (final r in registrations) {
      if (r.id == id) r.status = status;
    }
    notifyListeners();
  }

  int get pendingCount =>
      registrations.where((r) => r.status == RegStatus.pending).length;

  // --- Chat ---
  Conversation? conversation(String id) {
    for (final c in conversations) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// Find an existing conversation by display name, or create one (used for the
  /// "แชท" button on a community/group page). Returns the conversation id.
  String ensureConversation(String name, String avatar) {
    for (final c in conversations) {
      if (c.name == name) return c.id;
    }
    final id = 'g${conversations.length}${name.hashCode}';
    conversations.insert(
      0,
      Conversation(
        id: id,
        name: name,
        avatar: avatar,
        messages: [
          ChatMessage(
              text: 'ยินดีต้อนรับสู่ $name! 👋', fromMe: false, time: 'ตอนนี้'),
        ],
      ),
    );
    notifyListeners();
    return id;
  }

  void sendMessage(String conversationId, String text) {
    final c = conversation(conversationId);
    if (c == null || text.trim().isEmpty) return;
    c.messages.add(ChatMessage(text: text.trim(), fromMe: true, time: 'ตอนนี้'));
    notifyListeners();
  }

  void markRead(String conversationId) {
    final c = conversation(conversationId);
    if (c != null && c.unread != 0) {
      c.unread = 0;
      notifyListeners();
    }
  }

  int get totalUnread =>
      conversations.fold(0, (n, c) => n + c.unread);
}

/// Inherited access to [PoppaAppState]. Wrap the app once (in MainShell/root)
/// and read anywhere with `PoppaScope.of(context)`. When no ancestor scope is
/// present (e.g. the golden-render harness renders single screens in isolation)
/// a shared default instance is returned so screens never crash.
class PoppaScope extends InheritedNotifier<PoppaAppState> {
  const PoppaScope({super.key, required PoppaAppState state, required super.child})
      : super(notifier: state);

  static PoppaAppState? _fallback;
  static PoppaAppState get _shared => _fallback ??= PoppaAppState();

  /// Subscribe to rebuilds on state changes.
  static PoppaAppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<PoppaScope>();
    return scope?.notifier ?? _shared;
  }

  /// Read without subscribing to rebuilds (for one-off mutations in callbacks).
  static PoppaAppState read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<PoppaScope>();
    return scope?.notifier ?? _shared;
  }
}
