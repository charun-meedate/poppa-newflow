import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../payment/payment_review_screen.dart';
import '../payment/payment_method_screen.dart';
import '../payment/payment_success_screen.dart';
import 'join_event_participants_screen.dart';
import 'join_event_ticket_screen.dart';

/// Join event — event detail / register. Figma node 1:40285.
///
/// A fixed hero poster behind a scrolling white sheet (rounded top corners)
/// with sections separated by thin grey gaps, plus floating circular top-bar
/// buttons and a sticky price + "เข้าร่วม" CTA bar.
class JoinEventScreen extends StatelessWidget {
  const JoinEventScreen({super.key});

  static const Color _overlay = Color(0x80000000); // surfaceOverlay 50%
  static const Color _brandTint = Color(0x1AFF5900); // brand 10%

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 220,
                  child: Image.asset('assets/illustrations/joinevent_poster.png',
                      fit: BoxFit.cover),
                ),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 183),
                      _sheet(),
                    ],
                  ),
                ),
                Column(
                  children: [
                    const PoppaStatusBar(style: PoppaStatusBarStyle.onDark),
                    _topBar(context),
                  ],
                ),
              ],
            ),
          ),
          _ctaBar(context),
        ],
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(PoppaSpacing.s16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _circleButton(LucideIcons.arrowLeft,
              onTap: () => Navigator.of(context).maybePop()),
          const _FavButton(),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: const BoxDecoration(color: _overlay, shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: PoppaColors.iconPrimaryInverse),
      ),
    );
  }

  Widget _sheet() {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(PoppaRadius.r24)),
      child: ColoredBox(
        color: PoppaColors.surfaceMainSecondary,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _white(_headingBlock()),
            const SizedBox(height: PoppaSpacing.s4),
            _white(_detailsBlock()),
            const SizedBox(height: PoppaSpacing.s4),
            _white(_registrationPeriod()),
            const SizedBox(height: PoppaSpacing.s4),
            _white(_priceBlock()),
            const SizedBox(height: PoppaSpacing.s4),
            _white(_descriptionBlock()),
            const SizedBox(height: PoppaSpacing.s4),
            _white(_galleryBlock()),
            const SizedBox(height: PoppaSpacing.s4),
            _white(_organizerBlock()),
            const SizedBox(height: PoppaSpacing.s4),
            _white(_commentsBlock()),
          ],
        ),
      ),
    );
  }

  Widget _white(Widget child) =>
      ColoredBox(color: PoppaColors.surfaceMainPrimary, child: SizedBox(width: double.infinity, child: child));

  Widget _sectionPad(Widget child) =>
      Padding(padding: const EdgeInsets.all(PoppaSpacing.s16), child: child);

  Widget _heading(String text) => Text(text,
      style: PoppaTypography.headingH4.copyWith(color: PoppaColors.textPrimaryDefault));

  Widget _headingBlock() {
    return Padding(
      padding: const EdgeInsets.only(
          top: PoppaSpacing.s16, bottom: PoppaSpacing.s12,
          left: PoppaSpacing.s16, right: PoppaSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Awaken Bangkok Midnight Marathon 2025',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: PoppaTypography.headingH2
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
          const SizedBox(height: PoppaSpacing.s8),
          Row(
            children: [
              _grayPill('Active lifestyle'),
              const SizedBox(width: PoppaSpacing.s8),
              _grayPill('Running'),
              const SizedBox(width: PoppaSpacing.s8),
              _grayPill('Road Run'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _grayPill(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: PoppaSpacing.s8, vertical: PoppaSpacing.s4),
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainSecondary,
        borderRadius: BorderRadius.circular(PoppaRadius.rounded),
      ),
      child: Text(label,
          style: PoppaTypography.labelSmMedium
              .copyWith(color: PoppaColors.textPrimaryDefault)),
    );
  }

  Widget _iconRow(IconData icon, Widget content) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: PoppaColors.iconSecondaryDefault),
        const SizedBox(width: PoppaSpacing.s8),
        Expanded(child: content),
        const Icon(LucideIcons.chevronRight,
            size: 16, color: PoppaColors.iconSecondaryDefault),
      ],
    );
  }

  TextStyle get _body =>
      PoppaTypography.bodyMdRegular.copyWith(color: PoppaColors.textPrimaryDefault);

  Widget _detailsBlock() {
    return _sectionPad(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _iconRow(LucideIcons.mapPin, Text('ถนนสนามไชย, กรุงเทพมหานคร', style: _body)),
        const SizedBox(height: PoppaSpacing.s12),
        Row(
          children: [
            const Icon(LucideIcons.calendarDays, size: 16, color: PoppaColors.iconSecondaryDefault),
            const SizedBox(width: PoppaSpacing.s8),
            Expanded(child: Text('อาทิตย์ 21 ธันวาคม 2025', style: _body)),
          ],
        ),
        const SizedBox(height: PoppaSpacing.s12),
        _iconRow(LucideIcons.users, Text('ผู้เข้าร่วม 1,200 คน', style: _body)),
      ],
    ));
  }

  Widget _registrationPeriod() {
    return _sectionPad(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('ช่วงรับสมัคร'),
        const SizedBox(height: PoppaSpacing.s12),
        _periodRow('Early bird', '20 ก.ค. 2025  (19:00 น.) -', '20 ส.ค. 2025  (23.59 น.)'),
        const SizedBox(height: PoppaSpacing.s8),
        _periodRow('Regular', '20 ก.ค. 2025  (19:00 น.) -', '20 ส.ค. 2025  (23.59 น.)'),
      ],
    ));
  }

  Widget _periodRow(String label, String line1, String line2) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 88,
          child: Text(label,
              style: PoppaTypography.headingH5
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
        ),
        const SizedBox(width: PoppaSpacing.s16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(line1, style: _body),
              Text(line2, style: _body),
            ],
          ),
        ),
      ],
    );
  }

  Widget _priceBlock() {
    return _sectionPad(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('ระยะ และค่าธรรมเนียม'),
        const SizedBox(height: PoppaSpacing.s12),
        _priceTable('Regular', const [
          ['5 KM Fun Run', '700 บาท', '1,000 บาท'],
          ['10 KM Mini Marathon', '900 บาท', '1,200 บาท'],
          ['21.1 KM Half Marathon', '1,100 บาท', '1,400 บาท'],
          ['42.195 KM Marathon', '1,300 บาท', '1,600 บาท'],
        ]),
        const SizedBox(height: PoppaSpacing.s24),
        _priceTable('VIP', const [
          ['5 KM Fun Run', '2,000 บาท', '2,500 บาท'],
          ['10 KM Mini Marathon', '3,000 บาท', '3,500 บาท'],
          ['21.1 KM Half Marathon', '4,000 บาท', '4,500 บาท'],
          ['42.195 KM Marathon', '5,000 บาท', '5,500 บาท'],
        ]),
      ],
    ));
  }

  Widget _priceTable(String group, List<List<String>> rows) {
    final headStyle =
        PoppaTypography.headingH5.copyWith(color: PoppaColors.textPrimaryDefault);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: PoppaSpacing.s8, vertical: PoppaSpacing.s4),
                  decoration: BoxDecoration(
                    color: _brandTint,
                    borderRadius: BorderRadius.circular(PoppaRadius.r4),
                  ),
                  child: Text(group, style: headStyle),
                ),
              ),
            ),
            const SizedBox(width: PoppaSpacing.s16),
            Expanded(
              child: Text('Early bird',
                  textAlign: TextAlign.center,
                  style: PoppaTypography.headingH5
                      .copyWith(color: PoppaColors.textBrandDefault)),
            ),
            const SizedBox(width: PoppaSpacing.s16),
            Expanded(child: Text('ปกติ', textAlign: TextAlign.center, style: headStyle)),
          ],
        ),
        for (final r in rows) ...[
          const SizedBox(height: PoppaSpacing.s8),
          Row(
            children: [
              Expanded(child: Text(r[0], style: _body)),
              const SizedBox(width: PoppaSpacing.s16),
              Expanded(
                child: Text(r[1],
                    textAlign: TextAlign.center,
                    style: PoppaTypography.bodyMdRegular
                        .copyWith(color: PoppaColors.textBrandDefault)),
              ),
              const SizedBox(width: PoppaSpacing.s16),
              Expanded(child: Text(r[2], textAlign: TextAlign.center, style: _body)),
            ],
          ),
        ],
      ],
    );
  }

  Widget _descriptionBlock() {
    const paragraphs = [
      'Save The Date 21 Dec 2025!!',
      'เตรียมตัวให้พร้อม! "Awaken Bangkok Midnight Marathon 2025" กลับมาปลุกเมืองทั้งเมืองให้ตื่น!',
      '.',
      ' ขึ้นแท่นอีเวนต์วิ่งถนน มาตรฐานโลก ได้รับรอง World Athletics Road Race Label จาก World Athletics (WA) และได้การันตีเส้นทางการวิ่งที่ได้รับการวัดและรับรองตามมาตรฐานสากล จาก Association of International Marathons and Distance Races หรือ AIMS',
      '.',
      '“กรุงเทพฯ กับอภิวัฒน์ใหม่”',
      'เพราะ Awaken BMM ปีนี้ นี่ไม่ใช่เป็นแค่งานวิ่ง แต่มันคือการเคลื่อนไหวของคนยุคใหม่ เปิดบางกอก ด้วยมุมใหม่ สนุก ท้าทาย ปรับตัว แล้วไปให้สุดในแบบคุณ',
      '.',
      'Theme design',
      'ดีไซน์โมเดิร์น ล้ำสมัย มีความสนุก ขี้เล่น เฟรนลี่ ใช้โทนสีที่โดดเด่น มีสีสัน บ่งบอกตัวตนและมีเอกลักษณ์ที่ชัดเจน สื่อถึงความ สมกับเป็นเมืองมหานครของโลก',
    ];
    return _sectionPad(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('รายละเอียด'),
        const SizedBox(height: PoppaSpacing.s12),
        Text(paragraphs.join('\n'), style: _body),
        const SizedBox(height: PoppaSpacing.s12),
        _descImage('assets/illustrations/joinevent_desc1.jpg'),
        const SizedBox(height: PoppaSpacing.s12),
        _descImage('assets/illustrations/joinevent_desc2.png'),
        const SizedBox(height: PoppaSpacing.s12),
        _descImage('assets/illustrations/joinevent_desc3.png'),
      ],
    ));
  }

  Widget _descImage(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(PoppaRadius.r12),
      child: Image.asset(path, width: double.infinity, fit: BoxFit.cover),
    );
  }

  Widget _galleryBlock() {
    Widget sq(String f, double s) => ClipRRect(
          borderRadius: BorderRadius.circular(PoppaRadius.r12),
          child: Image.asset('assets/illustrations/$f',
              width: s, height: s, fit: BoxFit.cover),
        );
    return _sectionPad(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('รูปภาพ'),
        const SizedBox(height: PoppaSpacing.s12),
        SizedBox(
          height: 283,
          child: ClipRect(
            child: OverflowBox(
              maxWidth: double.infinity,
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  sq('joinevent_gallery1.png', 283),
                  const SizedBox(width: PoppaSpacing.s8),
                  Column(children: [
                    sq('joinevent_gallery2.png', 137.5),
                    const SizedBox(height: PoppaSpacing.s8),
                    sq('joinevent_gallery3.png', 137.5),
                  ]),
                  const SizedBox(width: PoppaSpacing.s8),
                  Column(children: [
                    sq('joinevent_gallery4.png', 137.5),
                    const SizedBox(height: PoppaSpacing.s8),
                    sq('joinevent_gallery5.png', 137.5),
                  ]),
                ],
              ),
            ),
          ),
        ),
      ],
    ));
  }

  Widget _organizerBlock() {
    return _sectionPad(Row(
      children: [
        const PoppaImage.avatar(
            image: AssetImage('assets/illustrations/joinevent_organizer.png'), size: 40),
        const SizedBox(width: PoppaSpacing.s8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ผู้จัดงาน',
                style: PoppaTypography.bodySmRegular
                    .copyWith(color: PoppaColors.textSecondaryDefault)),
            Text('BKKmidnightmarathon', style: _body),
          ],
        ),
      ],
    ));
  }

  Widget _commentsBlock() {
    const comments = [
      ['Brooklyn Simmons', '04/05/25'],
      ['Brooklyn Simmons', '4 สัปดาห์'],
      ['Brooklyn Simmons', '3 วัน'],
      ['Brooklyn Simmons', '2 นาที'],
      ['Brooklyn Simmons', '2 นาที'],
    ];
    return _sectionPad(Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('ความคิดเห็น (13)'),
        const SizedBox(height: PoppaSpacing.s12),
        for (int i = 0; i < comments.length; i++) ...[
          if (i > 0) const SizedBox(height: PoppaSpacing.s16),
          _comment(comments[i][0], comments[i][1]),
        ],
        const SizedBox(height: PoppaSpacing.s16),
        _commentInput(),
      ],
    ));
  }

  Widget _comment(String name, String time) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PoppaImage.avatar(size: 32),
        const SizedBox(width: PoppaSpacing.s8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(name,
                      style: PoppaTypography.bodySmBold
                          .copyWith(color: PoppaColors.textPrimaryDefault)),
                  const SizedBox(width: PoppaSpacing.s8),
                  Text(time,
                      style: PoppaTypography.bodySmRegular
                          .copyWith(color: PoppaColors.textTertiaryDefault)),
                  const Spacer(),
                  const Icon(LucideIcons.ellipsis,
                      size: 16, color: PoppaColors.iconPrimaryDefault),
                ],
              ),
              const SizedBox(height: PoppaSpacing.s4),
              Text(
                'Running transforms mind and body in ways few activities can match. With every stride',
                style: _body,
              ),
              const SizedBox(height: PoppaSpacing.s4),
              Text('ตอบกลับ',
                  style: PoppaTypography.bodySmMedium
                      .copyWith(color: PoppaColors.textSecondaryDefault)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _commentInput() => const _CommentBar();

  void _startRegistration(BuildContext context) {
    final nav = Navigator.of(context);
    final state = PoppaScope.read(context);
    const amount = '3,400 บาท';

    void completePayment() {
      // Record the registration so it appears in My Activities.
      state.registerEvent(EventRegistration(
        id: 'r${DateTime.now().microsecondsSinceEpoch}',
        eventTitle: 'Awaken Bangkok Midnight Marathon 2025',
        poster: 'payment_poster.png',
        location: 'ถนนสนามไชย, กรุงเทพมหานคร',
        date: 'อาทิตย์ 21 - จันทร์ 22 ธันวาคม 2025',
        ticketType: '5 KM Fun Run',
        category: 'Regular',
        price: amount,
        participants: 3,
        status: RegStatus.done,
      ));
      nav.push(MaterialPageRoute(
        builder: (_) => PaymentSuccessScreen(
          eventTitle: 'Awaken Bangkok Midnight Marathon 2025',
          poster: 'payment_poster.png',
          date: 'อาทิตย์ 21 - จันทร์ 22 ธันวาคม 2025',
          amount: amount,
          onViewTicket: () {
            nav.popUntil((r) => r.isFirst);
            state.goToTab(2); // My Activities
          },
          onHome: () {
            nav.popUntil((r) => r.isFirst);
            state.goToTab(0); // Home
          },
        ),
      ));
    }

    nav.push(MaterialPageRoute(
      builder: (_) => JoinEventTicketScreen(
        onNext: () => nav.push(MaterialPageRoute(
          builder: (_) => JoinEventParticipantsScreen(
            onNext: () => nav.push(MaterialPageRoute(
              builder: (_) => PaymentReviewScreen(
                onNext: () => nav.push(MaterialPageRoute(
                  builder: (_) => PaymentMethodScreen(
                      amount: amount, onPay: completePayment),
                )),
              ),
            )),
          ),
        )),
      ),
    ));
  }

  Widget _ctaBar(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        border: Border(
          top: BorderSide(color: PoppaColors.borderMainSecondary, width: 1),
        ),
      ),
      padding: const EdgeInsets.only(
          top: PoppaSpacing.s16, bottom: PoppaSpacing.s40,
          left: PoppaSpacing.s16, right: PoppaSpacing.s16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('700-1,600 บาท',
                    style: PoppaTypography.headingH4
                        .copyWith(color: PoppaColors.textBrandDefault)),
                const SizedBox(height: PoppaSpacing.s4),
                Text('อาทิตย์ 21 ธันวาคม 2025', style: _body),
              ],
            ),
          ),
          const SizedBox(width: PoppaSpacing.s16),
          SizedBox(
            width: 136,
            child: PoppaButton(
              label: 'เข้าร่วม',
              type: PoppaButtonType.primary,
              size: PoppaButtonSize.medium,
              fullWidth: true,
              onPressed: () => _startRegistration(context),
            ),
          ),
        ],
      ),
    );
  }
}

/// Favorite (heart) button in the event detail top bar — toggles filled/red.
class _FavButton extends StatefulWidget {
  const _FavButton();
  @override
  State<_FavButton> createState() => _FavButtonState();
}

class _FavButtonState extends State<_FavButton> {
  bool _fav = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _fav = !_fav),
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
            color: PoppaColors.surfaceOverlay50pct, shape: BoxShape.circle),
        child: Icon(_fav ? Icons.favorite : LucideIcons.heart,
            size: 20,
            color: _fav
                ? PoppaColors.iconDangerDefault
                : PoppaColors.iconPrimaryInverse),
      ),
    );
  }
}

/// Editable comment bar for the event detail — type + send shows confirmation.
class _CommentBar extends StatefulWidget {
  const _CommentBar();
  @override
  State<_CommentBar> createState() => _CommentBarState();
}

class _CommentBarState extends State<_CommentBar> {
  final _ctrl = TextEditingController();
  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _send() {
    if (_ctrl.text.trim().isEmpty) return;
    _ctrl.clear();
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(const SnackBar(
        content: Text('ส่งความคิดเห็นแล้ว'), duration: Duration(seconds: 1)));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const PoppaImage.avatar(size: 32),
        const SizedBox(width: PoppaSpacing.s12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: PoppaSpacing.s12, vertical: PoppaSpacing.s4),
            decoration: BoxDecoration(
              color: PoppaColors.surfaceMainSecondary,
              borderRadius: BorderRadius.circular(PoppaRadius.r12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctrl,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _send(),
                    style: PoppaTypography.bodyMdRegular
                        .copyWith(color: PoppaColors.textPrimaryDefault),
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      hintText: 'แสดงความคิดเห็น',
                      hintStyle: PoppaTypography.bodyMdRegular
                          .copyWith(color: PoppaColors.textTertiaryDefault),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: _send,
                  behavior: HitTestBehavior.opaque,
                  child: const Icon(LucideIcons.send,
                      size: 18, color: PoppaColors.iconBrandDefault),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
