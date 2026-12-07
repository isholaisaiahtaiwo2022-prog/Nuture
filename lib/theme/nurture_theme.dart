import 'package:flutter/material.dart';

/// Semantic color tokens for Nurture's soft, warm pastel UI in both light and dark modes.
class NurturePalette extends ThemeExtension<NurturePalette> {
  const NurturePalette({
    required this.backgroundTop,
    required this.backgroundBottom,
    required this.cardSurface,
    required this.cardBorder,
    required this.peachTint,
    required this.peachGradientEnd,
    required this.yellowTint,
    required this.lavenderTint,
    required this.mintTint,
    required this.amberAccent,
    required this.amberAccentText,
    required this.mutedText,
    required this.navBackground,
    required this.urgentTint,
    required this.urgentAccent,
  });

  final Color backgroundTop;
  final Color backgroundBottom;
  final Color cardSurface;
  final Color cardBorder;
  final Color peachTint;
  final Color peachGradientEnd;
  final Color yellowTint;
  final Color lavenderTint;
  final Color mintTint;
  final Color amberAccent;
  final Color amberAccentText;
  final Color mutedText;
  final Color navBackground;
  final Color urgentTint;
  final Color urgentAccent;

  static const light = NurturePalette(
    backgroundTop: Color(0xFFFBF8F5),
    backgroundBottom: Color(0xFFF6F2EE),
    cardSurface: Color(0xFFFFFFFF),
    cardBorder: Color(0xFFEBE4DC),
    peachTint: Color(0xFFFBEDE8),
    peachGradientEnd: Color(0xFFF5DDD5),
    yellowTint: Color(0xFFFCF4D9),
    lavenderTint: Color(0xFFEEEAF9),
    mintTint: Color(0xFFE9F4EE),
    amberAccent: Color(0xFFF3BF3B),
    amberAccentText: Color(0xFF2B2313),
    mutedText: Color(0xFF6E655F),
    navBackground: Color(0xF5FFFFFF),
    urgentTint: Color(0xFFFDECEB),
    urgentAccent: Color(0xFFB33A3A),
  );

  static const dark = NurturePalette(
    backgroundTop: Color(0xFF161413),
    backgroundBottom: Color(0xFF11100F),
    cardSurface: Color(0xFF211E1C),
    cardBorder: Color(0xFF332E2A),
    peachTint: Color(0xFF342724),
    peachGradientEnd: Color(0xFF281F1D),
    yellowTint: Color(0xFF332D1B),
    lavenderTint: Color(0xFF282534),
    mintTint: Color(0xFF1E2C25),
    amberAccent: Color(0xFFF3BF3B),
    amberAccentText: Color(0xFF211A0B),
    mutedText: Color(0xFFA9A099),
    navBackground: Color(0xF5221F1D),
    urgentTint: Color(0xFF362020),
    urgentAccent: Color(0xFFF28B82),
  );

  @override
  NurturePalette copyWith({
    Color? backgroundTop,
    Color? backgroundBottom,
    Color? cardSurface,
    Color? cardBorder,
    Color? peachTint,
    Color? peachGradientEnd,
    Color? yellowTint,
    Color? lavenderTint,
    Color? mintTint,
    Color? amberAccent,
    Color? amberAccentText,
    Color? mutedText,
    Color? navBackground,
    Color? urgentTint,
    Color? urgentAccent,
  }) {
    return NurturePalette(
      backgroundTop: backgroundTop ?? this.backgroundTop,
      backgroundBottom: backgroundBottom ?? this.backgroundBottom,
      cardSurface: cardSurface ?? this.cardSurface,
      cardBorder: cardBorder ?? this.cardBorder,
      peachTint: peachTint ?? this.peachTint,
      peachGradientEnd: peachGradientEnd ?? this.peachGradientEnd,
      yellowTint: yellowTint ?? this.yellowTint,
      lavenderTint: lavenderTint ?? this.lavenderTint,
      mintTint: mintTint ?? this.mintTint,
      amberAccent: amberAccent ?? this.amberAccent,
      amberAccentText: amberAccentText ?? this.amberAccentText,
      mutedText: mutedText ?? this.mutedText,
      navBackground: navBackground ?? this.navBackground,
      urgentTint: urgentTint ?? this.urgentTint,
      urgentAccent: urgentAccent ?? this.urgentAccent,
    );
  }

  @override
  NurturePalette lerp(ThemeExtension<NurturePalette>? other, double t) {
    if (other is! NurturePalette) return this;
    return NurturePalette(
      backgroundTop: Color.lerp(backgroundTop, other.backgroundTop, t)!,
      backgroundBottom: Color.lerp(backgroundBottom, other.backgroundBottom, t)!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      peachTint: Color.lerp(peachTint, other.peachTint, t)!,
      peachGradientEnd: Color.lerp(peachGradientEnd, other.peachGradientEnd, t)!,
      yellowTint: Color.lerp(yellowTint, other.yellowTint, t)!,
      lavenderTint: Color.lerp(lavenderTint, other.lavenderTint, t)!,
      mintTint: Color.lerp(mintTint, other.mintTint, t)!,
      amberAccent: Color.lerp(amberAccent, other.amberAccent, t)!,
      amberAccentText: Color.lerp(amberAccentText, other.amberAccentText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      navBackground: Color.lerp(navBackground, other.navBackground, t)!,
      urgentTint: Color.lerp(urgentTint, other.urgentTint, t)!,
      urgentAccent: Color.lerp(urgentAccent, other.urgentAccent, t)!,
    );
  }
}

class NurtureTheme {
  static ThemeData lightTheme() {
    const scheme = ColorScheme.light(
      primary: Color(0xFFF3BF3B),
      onPrimary: Color(0xFF2B2313),
      secondary: Color(0xFFE7B6A8),
      onSecondary: Color(0xFF2B211E),
      surface: Color(0xFFFBF8F5),
      onSurface: Color(0xFF231F1D),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: NurturePalette.light.backgroundTop,
      extensions: const [NurturePalette.light],
      textTheme: _buildTextTheme(const Color(0xFF231F1D)),
    );
  }

  static ThemeData darkTheme() {
    const scheme = ColorScheme.dark(
      primary: Color(0xFFF3BF3B),
      onPrimary: Color(0xFF211A0B),
      secondary: Color(0xFF9F7A70),
      onSecondary: Color(0xFFF5EFEA),
      surface: Color(0xFF161413),
      onSurface: Color(0xFFF4EFEA),
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: NurturePalette.dark.backgroundTop,
      extensions: const [NurturePalette.dark],
      textTheme: _buildTextTheme(const Color(0xFFF4EFEA)),
    );
  }

  static TextTheme _buildTextTheme(Color primaryColor) {
    return TextTheme(
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -0.6,
        color: primaryColor,
      ),
      headlineMedium: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.4,
        color: primaryColor,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.25,
        color: primaryColor,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: primaryColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: primaryColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: primaryColor,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.9,
        color: primaryColor.withValues(alpha: 0.68),
      ),
    );
  }
}

extension NurtureThemeX on BuildContext {
  NurturePalette get palette =>
      Theme.of(this).extension<NurturePalette>() ?? NurturePalette.light;
}
