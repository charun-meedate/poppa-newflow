import 'package:flutter/material.dart';

import '../../app/main_shell.dart';
import 'onboarding_question_screen.dart';
import 'register_flow_screens.dart';
import 'register_onboarding_screens.dart';
import 'register_permission_screens.dart';
import 'register_profile_screens.dart';
import 'register_result_screens.dart';

/// The 7-step onboarding quiz (Figma Register quiz frames 1:5804–1:5948).
/// Q2–Q7 content is filled from Figma extraction.
const List<OnboardingQuestion> onboardingQuestions = [
  OnboardingQuestion(
    title: 'วันว่างในอุดมคติของคุณเป็น แบบไหน ?',
    options: [
      'พักผ่อนเงียบๆ อยู่กับตัวเอง',
      'ทำกิจกรรมเบา ๆ แบบสบาย ๆ',
      'ทำหลายอย่างสลับกันทั้งวัน',
      'ออกไปทำกิจกรรมที่ได้ขยับร่างกาย',
      'ทำกิจกรรมที่ท้าทายหรือใช้พลังเต็มที่',
    ],
    illustration: 'onboarding_q1.png',
  ),
  OnboardingQuestion(
    title: 'เวลาคุณอยาก “รีเซ็ตตัวเอง” คุณจะ...',
    options: [
      'นอนพัก / อยู่เฉยๆ',
      'ทำอะไรเบา ๆ ให้ผ่อนคลาย',
      'เปลี่ยนบรรยากาศเล็กน้อย',
      'ขยับร่างกายให้รู้สึกสดชื่น',
      'ทำอะไรที่ intense เพื่อปล่อยพลัง',
    ],
    illustration: 'onboarding_q2.png',
  ),
  OnboardingQuestion(
    title: 'คุณชอบใช้ช่วงเวลากับคนอื่น แบบไหน ?',
    options: [
      'ไม่ค่อยอยากมีคนรบกวน',
      'อยู่กับคนสนิทบ้าง',
      'แล้วแต่สถานการณ์',
      'ชอบมีเพื่อนร่วมกิจกรรม',
      'ชอบอยู่ในกลุ่มหรือสังคมใหญ่',
    ],
    illustration: 'onboarding_q3.png',
  ),
  OnboardingQuestion(
    title: 'อะไรทำให้คุณรู้สึก “สนุก” กับกิจกรรมมากขึ้น',
    options: [
      'ได้อยู่คนเดียว',
      'บรรยากาศสบาย ๆ',
      'กิจกรรมที่น่าสนใจ',
      'มีเพื่อนหรือคนรู้จัก',
      'มีคนเยอะ / มี Interaction',
    ],
    illustration: 'onboarding_q4.png',
  ),
  OnboardingQuestion(
    title: 'คุณจัดการกิจกรรมในชีวิตอย่างไร',
    options: [
      'ไม่วางแผนเลย',
      'ปล่อยตามอารมณ์',
      'มีคร่าว ๆ ',
      'วางแผนล่วงหน้า',
      'มีตารางชัดเจน',
    ],
    illustration: 'onboarding_q5.png',
  ),
  OnboardingQuestion(
    title: 'คุณรู้สึกอย่างไรกับการลองสิ่งใหม่',
    options: [
      'ไม่ค่อยสนใจ',
      'ถ้าจำเป็นค่อยลอง',
      'แล้วแต่โอกาส',
      'สนใจและอยากลอง',
      'ตื่นเต้นกับของใหม่เสมอ',
    ],
    illustration: 'onboarding_q6.png',
  ),
  OnboardingQuestion(
    title: 'ถ้าเห็นกิจกรรมใหม่ในแอป คุณจะ...',
    options: [
      'เลื่อนผ่าน',
      'ดูเฉย ๆ',
      'สนใจแต่ยังไม่ไป',
      'ชวนเพื่อนไป',
      'ไปเองหรือ Join ทันที',
    ],
    illustration: 'onboarding_q7.png',
    nextLabel: 'ดูผลลัพธ์กันเลย !',
  ),
];

/// Drives the entire Register flow as a realistic prototype, in the exact
/// Figma order (section 1:5803):
///   splash → 3 intro slides → phone login → OTP → terms → location permission
///   → upload photo → birthday → gender → interests → character intro
///   → 7 quiz questions → analyzing → WOLF result → WOLF details
///   → notification permission → app shell (Home).
///
/// Every screen advances via [_next]; hardware/gesture back and in-screen back
/// buttons call [_back]. Steps are a flat list so back works across the whole
/// flow.
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key, this.questions = onboardingQuestions});

  final List<OnboardingQuestion> questions;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  int _index = 0;

  late final List<Widget Function()> _steps = _buildSteps();

  void _next() {
    if (_index < _steps.length - 1) {
      setState(() => _index++);
    } else {
      _finish();
    }
  }

  void _back() {
    if (_index > 0) {
      setState(() => _index--);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _finish() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (_) => false,
    );
  }

  List<Widget Function()> _buildSteps() {
    final steps = <Widget Function()>[
      () => RegisterSplashScreen(onDone: _next),
      () => RegisterIntroScreen(onDone: _next),
      () => RegisterPhoneScreen(onSendOtp: _next),
      () => RegisterOtpScreen(onDone: _next, onBack: _back),
      () => RegisterTermsScreen(onAccept: _next),
      () => RegisterLocationPermissionScreen(onChoose: _next),
      () => RegisterUploadScreen(onNext: _next),
      () => RegisterBirthdateScreen(onNext: _next, onBack: _back),
      () => RegisterGenderScreen(onNext: _next, onBack: _back),
      () => RegisterInterestsScreen(onNext: _next),
      () => RegisterCharacterIntroScreen(onStart: _next),
    ];
    // 7 quiz questions.
    for (var i = 0; i < widget.questions.length; i++) {
      final q = widget.questions[i];
      final step = i + 1;
      steps.add(() => OnboardingQuestionScreen(
            question: q,
            step: step,
            total: widget.questions.length,
            onNext: _next,
            onBack: _back,
          ));
    }
    steps.addAll([
      () => RegisterLoadingScreen(onDone: _next),
      () => RegisterWolfIntroScreen(onDetails: _next),
      () => RegisterWolfDetailsScreen(onStart: _next),
      () => RegisterNotificationPermissionScreen(onChoose: _next),
    ]);
    return steps;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: KeyedSubtree(
          key: ValueKey(_index),
          child: _steps[_index](),
        ),
      ),
    );
  }
}
