import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Generic legal / policy content screen (Terms, Privacy). Not a distinct Figma
/// frame — a design-system-consistent scrollable document view so the various
/// "ข้อกำหนด"/"นโยบายความเป็นส่วนตัว" links have a real destination.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.title});

  final String title;

  static const _body =
      'POPPA ("แอปพลิเคชัน") ให้บริการแพลตฟอร์มสำหรับค้นหาและเข้าร่วมกิจกรรมกีฬาและไลฟ์สไตล์ '
      'การใช้งานแอปพลิเคชันถือว่าคุณยอมรับข้อกำหนดและเงื่อนไขทั้งหมดที่ระบุไว้ในเอกสารนี้\n\n'
      '1. การใช้งานบัญชี\n'
      'คุณต้องให้ข้อมูลที่ถูกต้องและเป็นปัจจุบันในการสมัครใช้งาน และรับผิดชอบต่อการรักษาความปลอดภัยของบัญชีของคุณ\n\n'
      '2. เนื้อหาของผู้ใช้\n'
      'เนื้อหาที่คุณโพสต์ต้องไม่ละเมิดสิทธิของผู้อื่น ไม่ผิดกฎหมาย และเป็นไปตามมาตรฐานชุมชนของเรา\n\n'
      '3. การชำระเงินและการลงทะเบียนกิจกรรม\n'
      'ค่าธรรมเนียมการเข้าร่วมกิจกรรมเป็นไปตามที่ผู้จัดงานกำหนด การคืนเงินขึ้นอยู่กับนโยบายของแต่ละกิจกรรม\n\n'
      '4. ความเป็นส่วนตัว\n'
      'เราเก็บรวบรวมและใช้ข้อมูลของคุณตามนโยบายความเป็นส่วนตัว เพื่อมอบประสบการณ์ที่ดีที่สุดในการใช้งาน\n\n'
      '5. การเปลี่ยนแปลงข้อกำหนด\n'
      'เราอาจปรับปรุงข้อกำหนดเหล่านี้เป็นครั้งคราว การใช้งานต่อเนื่องถือว่าคุณยอมรับข้อกำหนดที่ปรับปรุงแล้ว';

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: PoppaColors.surfaceMainPrimary,
      child: Column(
        children: [
          const PoppaStatusBar(style: PoppaStatusBarStyle.onLight),
          PoppaTopNavBar(
            title: title,
            alignment: PoppaTopNavAlignment.center,
            trailingIcon: null,
            onLeading: () => Navigator.of(context).maybePop(),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(PoppaSpacing.s16),
              child: Text(_body,
                  style: PoppaTypography.bodyMdRegular.copyWith(
                      color: PoppaColors.textPrimaryDefault, height: 1.6)),
            ),
          ),
        ],
      ),
    );
  }
}
