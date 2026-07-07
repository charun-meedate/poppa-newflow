import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

import '../../app/app_state.dart';
import '../chat/chat_thread_screen.dart';

/// Celebratory "แมตช์กันแล้ว!" overlay shown when a like is mutual. Offers to
/// message the match or keep swiping.
Future<void> showMatchOverlay(BuildContext context, MatchProfile p) {
  final state = PoppaScope.read(context);
  return showDialog<void>(
    context: context,
    barrierColor: PoppaColors.surfaceOverlay50pct,
    builder: (dctx) => Dialog(
      backgroundColor: const Color(0x00000000),
      insetPadding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Container(
        padding: const EdgeInsets.all(PoppaSpacing.s24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(PoppaRadius.r24),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFA652), Color(0xFFFF5900)],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('แมตช์กันแล้ว!',
                style: PoppaTypography.displaySm
                    .copyWith(color: PoppaColors.textPrimaryInverse)),
            const SizedBox(height: PoppaSpacing.s4),
            Text('คุณและ ${p.name} ถูกใจกันทั้งคู่ 💛',
                textAlign: TextAlign.center,
                style: PoppaTypography.bodyLgRegular
                    .copyWith(color: PoppaColors.textPrimaryInverse)),
            const SizedBox(height: PoppaSpacing.s24),
            SizedBox(
              height: 96,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    left: 60,
                    child: _ring('assets/illustrations/${state.userAvatar}'),
                  ),
                  Positioned(
                    right: 60,
                    child: _ring('assets/illustrations/${p.avatar}'),
                  ),
                  const Icon(Icons.favorite,
                      size: 36, color: PoppaColors.iconPrimaryInverse),
                ],
              ),
            ),
            const SizedBox(height: PoppaSpacing.s24),
            SizedBox(
              width: double.infinity,
              child: PoppaButton(
                label: 'ส่งข้อความ',
                type: PoppaButtonType.secondary,
                size: PoppaButtonSize.large,
                fullWidth: true,
                onPressed: () {
                  final id = state.ensureConversation(p.name, p.avatar);
                  Navigator.of(dctx).pop();
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => ChatThreadScreen(conversationId: id)));
                },
              ),
            ),
            const SizedBox(height: PoppaSpacing.s8),
            TextButton(
              onPressed: () => Navigator.of(dctx).pop(),
              child: Text('ปัดต่อ',
                  style: PoppaTypography.buttonMd
                      .copyWith(color: PoppaColors.textPrimaryInverse)),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _ring(String asset) {
  return Container(
    padding: const EdgeInsets.all(3),
    decoration: const BoxDecoration(
        color: PoppaColors.surfaceMainPrimary, shape: BoxShape.circle),
    child: PoppaImage.avatar(image: AssetImage(asset), size: 84),
  );
}
