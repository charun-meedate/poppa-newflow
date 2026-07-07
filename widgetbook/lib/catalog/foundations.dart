import 'package:flutter/material.dart';
import 'package:poppa_ui/poppa_ui.dart';

/// Formats a [Color] back to a Figma-style `#RRGGBB` / `#RRGGBBAA` string.
String hexOf(Color c) {
  final int v = c.toARGB32();
  final String rgb = (v & 0xFFFFFF).toRadixString(16).padLeft(6, '0');
  final int a = (v >> 24) & 0xFF;
  return a == 0xFF ? '#$rgb' : '#$rgb${a.toRadixString(16).padLeft(2, '0')}';
}

enum ColorTier { semantic, alias, global }

/// Renders a tier of color tokens as labelled swatches, grouped by prefix.
class ColorsCatalog extends StatelessWidget {
  const ColorsCatalog({super.key, required this.tier});

  final ColorTier tier;

  Map<String, Color> get _tokens => switch (tier) {
        ColorTier.semantic => PoppaColors.all,
        ColorTier.alias => PoppaAlias.all,
        ColorTier.global => PoppaPalette.all,
      };

  @override
  Widget build(BuildContext context) {
    // Group by everything before the final path segment.
    final Map<String, List<MapEntry<String, Color>>> groups = {};
    for (final e in _tokens.entries) {
      final parts = e.key.split('/');
      final group = parts.length > 1
          ? parts.sublist(0, parts.length - 1).join('/')
          : 'misc';
      groups.putIfAbsent(group, () => []).add(e);
    }

    return ListView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      children: [
        for (final group in groups.entries) ...[
          Padding(
            padding: const EdgeInsets.only(
              top: PoppaSpacing.s16,
              bottom: PoppaSpacing.s8,
            ),
            child: Text(group.key, style: PoppaTypography.headingH5),
          ),
          Wrap(
            spacing: PoppaSpacing.s12,
            runSpacing: PoppaSpacing.s12,
            children: [
              for (final e in group.value) _Swatch(name: e.key, color: e.value),
            ],
          ),
        ],
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.name, required this.color});

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final String shortName = name.split('/').last;
    return SizedBox(
      width: 140,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 56,
            decoration: BoxDecoration(
              color: color,
              borderRadius: PoppaRadius.br8,
              border: Border.all(color: PoppaColors.borderMainTertiary),
            ),
          ),
          const SizedBox(height: PoppaSpacing.s6),
          Text(shortName, style: PoppaTypography.bodySmMedium),
          Text(
            hexOf(color),
            style: PoppaTypography.bodyXsRegular
                .copyWith(color: PoppaColors.textTertiaryDefault),
          ),
        ],
      ),
    );
  }
}

/// Renders every text style as a specimen with its spec.
class TypographyCatalog extends StatelessWidget {
  const TypographyCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      children: [
        for (final e in PoppaTypography.all.entries)
          Padding(
            padding: const EdgeInsets.only(bottom: PoppaSpacing.s24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${e.key}  ·  ${e.value.fontSize!.toStringAsFixed(0)}/'
                  '${(e.value.height! * e.value.fontSize!).toStringAsFixed(0)}  ·  '
                  'w${e.value.fontWeight!.value}',
                  style: PoppaTypography.bodyXsRegular
                      .copyWith(color: PoppaColors.textTertiaryDefault),
                ),
                const SizedBox(height: PoppaSpacing.s4),
                Text('Poppa · พบป้า · Aa Bb 123', style: e.value),
              ],
            ),
          ),
      ],
    );
  }
}

class SpacingCatalog extends StatelessWidget {
  const SpacingCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      children: [
        for (final s in PoppaSpacing.all)
          Padding(
            padding: const EdgeInsets.only(bottom: PoppaSpacing.s12),
            child: Row(
              children: [
                SizedBox(
                  width: 56,
                  child: Text('${s.toStringAsFixed(0)}px',
                      style: PoppaTypography.bodySmMedium),
                ),
                Container(
                  width: s == 0 ? 1 : s,
                  height: 16,
                  color: PoppaColors.surfaceBrandSolidDefault,
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class RadiusCatalog extends StatelessWidget {
  const RadiusCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Wrap(
        spacing: PoppaSpacing.s24,
        runSpacing: PoppaSpacing.s24,
        children: [
          for (final r in PoppaRadius.all)
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: PoppaColors.surfaceBrandSolidSubtle100,
                    borderRadius: BorderRadius.circular(r),
                    border: Border.all(color: PoppaColors.borderBrandDefault),
                  ),
                ),
                const SizedBox(height: PoppaSpacing.s6),
                Text(r == PoppaRadius.rounded ? 'rounded' : '${r.toStringAsFixed(0)}px',
                    style: PoppaTypography.bodySmMedium),
              ],
            ),
        ],
      ),
    );
  }
}

class BorderWidthCatalog extends StatelessWidget {
  const BorderWidthCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(PoppaSpacing.s24),
      child: Wrap(
        spacing: PoppaSpacing.s24,
        runSpacing: PoppaSpacing.s24,
        children: [
          for (final w in PoppaBorderWidth.all)
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    borderRadius: PoppaRadius.br8,
                    border: Border.all(
                      color: PoppaColors.borderBrandDefault,
                      width: w,
                    ),
                  ),
                ),
                const SizedBox(height: PoppaSpacing.s6),
                Text('${w.toStringAsFixed(0)}px',
                    style: PoppaTypography.bodySmMedium),
              ],
            ),
        ],
      ),
    );
  }
}
