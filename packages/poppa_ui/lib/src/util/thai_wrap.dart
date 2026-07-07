/// Thai line-break helpers.
///
/// Flutter's text layout has no Thai dictionary word-segmentation, so it breaks
/// Thai runs at *arbitrary* grapheme boundaries (greedy char-fill). The Figma
/// designs instead break only at the spaces the designer inserted between
/// phrases. [thaiWrap] reproduces that: it glues every maximal run of
/// non-space characters together with U+2060 WORD JOINER so the only remaining
/// break opportunities are the real spaces — matching Figma's wrap points.
library;

import 'package:characters/characters.dart';

const String _wordJoiner = '⁠';

/// Returns [text] with word-joiners inserted between adjacent non-space
/// characters so line breaks can occur only at explicit spaces (Figma model).
String thaiWrap(String text) {
  if (text.isEmpty) return text;
  final buffer = StringBuffer();
  final chars = text.characters.toList();
  for (var i = 0; i < chars.length; i++) {
    final current = chars[i];
    buffer.write(current);
    if (i == chars.length - 1) break;
    final next = chars[i + 1];
    // Only insert a joiner between two non-space characters. Keep real spaces
    // (and any char adjacent to a space) as valid break points.
    if (current.trim().isNotEmpty && next.trim().isNotEmpty) {
      buffer.write(_wordJoiner);
    }
  }
  return buffer.toString();
}
