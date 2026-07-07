import 'package:flutter/material.dart';

import '../tokens/colors.dart';
import '../tokens/typography.dart';

/// Material [ThemeData] for the Poppa design system.
///
/// The design system is currently single-mode (light). Components reference
/// the [PoppaColors] / [PoppaTypography] tokens directly for pixel-exact
/// rendering; this theme wires the baseline (font family, default text color,
/// scaffold background, and a [ColorScheme] mapped to the exact brand tokens)
/// so plain Material widgets and the app shell also look on-brand.
abstract final class PoppaTheme {
  const PoppaTheme._();

  static ThemeData get light {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: PoppaColors.surfaceBrandSolidDefault,
      brightness: Brightness.light,
    ).copyWith(
      primary: PoppaColors.surfaceBrandSolidDefault,
      onPrimary: PoppaColors.textPrimaryInverse,
      surface: PoppaColors.surfaceMainPrimary,
      onSurface: PoppaColors.textPrimaryDefault,
      surfaceContainerLowest: PoppaColors.surfaceMainPrimary,
      surfaceContainerLow: PoppaColors.surfaceMainSecondary,
      surfaceContainer: PoppaColors.surfaceMainSecondary,
      surfaceContainerHigh: PoppaColors.surfaceMainTertiary,
      error: PoppaColors.surfaceDangerDefault,
      onError: PoppaColors.textPrimaryInverse,
      outline: PoppaColors.borderMainTertiary,
      outlineVariant: PoppaColors.borderMainSecondary,
    );

    final TextTheme textTheme = const TextTheme(
      displayLarge: PoppaTypography.displayLg,
      displayMedium: PoppaTypography.displayMd,
      displaySmall: PoppaTypography.displaySm,
      headlineLarge: PoppaTypography.headingH1,
      headlineMedium: PoppaTypography.headingH2,
      headlineSmall: PoppaTypography.headingH3,
      titleLarge: PoppaTypography.headingH4,
      titleMedium: PoppaTypography.headingH5,
      titleSmall: PoppaTypography.headingH6,
      bodyLarge: PoppaTypography.bodyLgRegular,
      bodyMedium: PoppaTypography.bodyMdRegular,
      bodySmall: PoppaTypography.bodySmRegular,
      labelLarge: PoppaTypography.labelMdMedium,
      labelMedium: PoppaTypography.labelSmMedium,
      labelSmall: PoppaTypography.bodyXsMedium,
    ).apply(
      bodyColor: PoppaColors.textPrimaryDefault,
      displayColor: PoppaColors.textPrimaryDefault,
      fontFamily: PoppaTypography.fontFamily,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: PoppaTypography.fontFamily,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: PoppaColors.surfaceMainPrimary,
      splashFactory: NoSplash.splashFactory,
      extensions: const <ThemeExtension<dynamic>>[PoppaColorScheme.light],
    );
  }
}

/// A [ThemeExtension] exposing the most-used semantic color roles, so widgets
/// can read them via `Theme.of(context).extension<PoppaColorScheme>()` and so
/// a future dark mode is a drop-in second instance.
@immutable
class PoppaColorScheme extends ThemeExtension<PoppaColorScheme> {
  const PoppaColorScheme({
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textBrand,
    required this.iconPrimary,
    required this.iconSecondary,
    required this.iconBrand,
    required this.surfacePrimary,
    required this.surfaceSecondary,
    required this.surfaceTertiary,
    required this.surfaceBrand,
    required this.borderPrimary,
    required this.borderSecondary,
    required this.borderBrand,
    required this.danger,
    required this.success,
    required this.warning,
    required this.information,
  });

  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;
  final Color textBrand;
  final Color iconPrimary;
  final Color iconSecondary;
  final Color iconBrand;
  final Color surfacePrimary;
  final Color surfaceSecondary;
  final Color surfaceTertiary;
  final Color surfaceBrand;
  final Color borderPrimary;
  final Color borderSecondary;
  final Color borderBrand;
  final Color danger;
  final Color success;
  final Color warning;
  final Color information;

  static const PoppaColorScheme light = PoppaColorScheme(
    textPrimary: PoppaColors.textPrimaryDefault,
    textSecondary: PoppaColors.textSecondaryDefault,
    textTertiary: PoppaColors.textTertiaryDefault,
    textDisabled: PoppaColors.textDisabledDefault,
    textBrand: PoppaColors.textBrandDefault,
    iconPrimary: PoppaColors.iconPrimaryDefault,
    iconSecondary: PoppaColors.iconSecondaryDefault,
    iconBrand: PoppaColors.iconBrandDefault,
    surfacePrimary: PoppaColors.surfaceMainPrimary,
    surfaceSecondary: PoppaColors.surfaceMainSecondary,
    surfaceTertiary: PoppaColors.surfaceMainTertiary,
    surfaceBrand: PoppaColors.surfaceBrandSolidDefault,
    borderPrimary: PoppaColors.borderMainPrimary,
    borderSecondary: PoppaColors.borderMainSecondary,
    borderBrand: PoppaColors.borderBrandDefault,
    danger: PoppaColors.surfaceDangerDefault,
    success: PoppaColors.surfaceSuccessDefault,
    warning: PoppaColors.surfaceWarningDefault,
    information: PoppaColors.surfaceInformationDefault,
  );

  @override
  PoppaColorScheme copyWith({
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? textBrand,
    Color? iconPrimary,
    Color? iconSecondary,
    Color? iconBrand,
    Color? surfacePrimary,
    Color? surfaceSecondary,
    Color? surfaceTertiary,
    Color? surfaceBrand,
    Color? borderPrimary,
    Color? borderSecondary,
    Color? borderBrand,
    Color? danger,
    Color? success,
    Color? warning,
    Color? information,
  }) {
    return PoppaColorScheme(
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      textBrand: textBrand ?? this.textBrand,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconSecondary: iconSecondary ?? this.iconSecondary,
      iconBrand: iconBrand ?? this.iconBrand,
      surfacePrimary: surfacePrimary ?? this.surfacePrimary,
      surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
      surfaceTertiary: surfaceTertiary ?? this.surfaceTertiary,
      surfaceBrand: surfaceBrand ?? this.surfaceBrand,
      borderPrimary: borderPrimary ?? this.borderPrimary,
      borderSecondary: borderSecondary ?? this.borderSecondary,
      borderBrand: borderBrand ?? this.borderBrand,
      danger: danger ?? this.danger,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      information: information ?? this.information,
    );
  }

  @override
  PoppaColorScheme lerp(ThemeExtension<PoppaColorScheme>? other, double t) {
    if (other is! PoppaColorScheme) return this;
    return PoppaColorScheme(
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textBrand: Color.lerp(textBrand, other.textBrand, t)!,
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t)!,
      iconSecondary: Color.lerp(iconSecondary, other.iconSecondary, t)!,
      iconBrand: Color.lerp(iconBrand, other.iconBrand, t)!,
      surfacePrimary: Color.lerp(surfacePrimary, other.surfacePrimary, t)!,
      surfaceSecondary: Color.lerp(surfaceSecondary, other.surfaceSecondary, t)!,
      surfaceTertiary: Color.lerp(surfaceTertiary, other.surfaceTertiary, t)!,
      surfaceBrand: Color.lerp(surfaceBrand, other.surfaceBrand, t)!,
      borderPrimary: Color.lerp(borderPrimary, other.borderPrimary, t)!,
      borderSecondary: Color.lerp(borderSecondary, other.borderSecondary, t)!,
      borderBrand: Color.lerp(borderBrand, other.borderBrand, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      information: Color.lerp(information, other.information, t)!,
    );
  }
}

/// Sugar for reading the Poppa semantic colors off a [BuildContext].
extension PoppaThemeContext on BuildContext {
  PoppaColorScheme get poppaColors =>
      Theme.of(this).extension<PoppaColorScheme>() ?? PoppaColorScheme.light;
}
