import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Onboarding questionnaire screen (Figma "Register" 1:5804, step 1/7).
///
/// Composed from the Poppa design system: status bar, a translucent circular
/// back button, a white-track progress bar, the question illustration, and a
/// card with the heading + radio choice tiles + primary "ต่อไป" button.
/// One onboarding quiz question (Figma Register quiz frames 1:5804–1:5948).
class OnboardingQuestion {
  const OnboardingQuestion({
    required this.title,
    required this.options,
    required this.illustration,
    this.nextLabel = 'ต่อไป',
  });

  final String title;
  final List<String> options;
  final String illustration; // asset filename under assets/illustrations/
  final String nextLabel;
}

class OnboardingQuestionScreen extends StatefulWidget {
  const OnboardingQuestionScreen({
    super.key,
    this.question = _defaultQuestion,
    this.step = 1,
    this.total = 7,
    this.onNext,
    this.onBack,
  });

  final OnboardingQuestion question;
  final int step;
  final int total;
  final VoidCallback? onNext;
  final VoidCallback? onBack;

  static const _defaultQuestion = OnboardingQuestion(
    title: 'วันว่างในอุดมคติของคุณเป็น แบบไหน ?',
    options: [
      'พักผ่อนเงียบๆ อยู่กับตัวเอง',
      'ทำกิจกรรมเบา ๆ แบบสบาย ๆ',
      'ทำหลายอย่างสลับกันทั้งวัน',
      'ออกไปทำกิจกรรมที่ได้ขยับร่างกาย',
      'ทำกิจกรรมที่ท้าทายหรือใช้พลังเต็มที่',
    ],
    illustration: 'onboarding_q1.png',
  );

  @override
  State<OnboardingQuestionScreen> createState() =>
      _OnboardingQuestionScreenState();
}

class _OnboardingQuestionScreenState extends State<OnboardingQuestionScreen> {
  int _selected = 0;

  @override
  void didUpdateWidget(OnboardingQuestionScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.question != widget.question) _selected = 0;
  }

  @override
  Widget build(BuildContext context) {
    final options = widget.question.options;
    return Stack(
          fit: StackFit.expand,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFFFA652), Color(0xFFFF5900)],
                ),
              ),
            ),
            // Illustration
            Positioned(
              top: 100,
              left: 10,
              right: 10,
              child: AspectRatio(
                aspectRatio: 1536 / 1024,
                child: Image.asset(
                  'assets/illustrations/${widget.question.illustration}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Status bar (dark content on orange)
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: PoppaStatusBar(),
            ),
            // Header: back button + progress
            Positioned(
              top: 47,
              left: 8,
              right: 8,
              height: 72,
              child: _Header(
                  step: widget.step, total: widget.total, onBack: widget.onBack),
            ),
            // Content card
            Positioned(
              top: 312,
              left: 8,
              right: 8,
              child: _QuestionCard(
                title: widget.question.title,
                options: options,
                selected: _selected,
                nextLabel: widget.question.nextLabel,
                onSelect: (i) => setState(() => _selected = i),
                onNext: widget.onNext,
              ),
            ),
          ],
        );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.step, required this.total, this.onBack});
  final int step;
  final int total;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: onBack,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: PoppaColors.surfaceOverlay50pct,
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.arrowLeft,
                  size: 20, color: PoppaColors.iconPrimaryInverse),
            ),
          ),
        ),
        Center(
          child: SizedBox(
            width: 162,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$step/$total',
                    style: PoppaTypography.bodySmBold
                        .copyWith(color: PoppaColors.textPrimaryInverse)),
                const SizedBox(height: PoppaSpacing.s4),
                _ProgressBar(progress: step / total),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 14,
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary, // white track
        borderRadius: BorderRadius.circular(PoppaRadius.r24),
      ),
      padding: const EdgeInsets.all(2),
      child: Align(
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: progress.clamp(0.0, 1.0),
          child: Container(
            height: 10,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFDECC), Color(0xFFFF5900)],
              ),
              borderRadius: BorderRadius.circular(PoppaRadius.r24),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.title,
    required this.options,
    required this.selected,
    required this.nextLabel,
    required this.onSelect,
    this.onNext,
  });

  final String title;
  final List<String> options;
  final int selected;
  final String nextLabel;
  final ValueChanged<int> onSelect;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: PoppaColors.surfaceMainPrimary,
        borderRadius: BorderRadius.circular(PoppaRadius.r24),
      ),
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(thaiWrap(title),
              style: PoppaTypography.headingH2
                  .copyWith(color: PoppaColors.textPrimaryDefault)),
          const SizedBox(height: PoppaSpacing.s24),
          for (int i = 0; i < options.length; i++) ...[
            PoppaChoiceTile(
              label: options[i],
              type:
                  i == selected ? PoppaChoiceType.select : PoppaChoiceType.normal,
              control:
                  PoppaRadio(selected: i == selected, onTap: () => onSelect(i)),
              onTap: () => onSelect(i),
            ),
            if (i != options.length - 1) const SizedBox(height: PoppaSpacing.s8),
          ],
          const SizedBox(height: PoppaSpacing.s24),
          PoppaButton(
            label: nextLabel,
            size: PoppaButtonSize.medium,
            fullWidth: true,
            onPressed: onNext,
          ),
        ],
      ),
    );
  }
}
