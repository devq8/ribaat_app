import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

@immutable
class RibaatThemeTokens extends ThemeExtension<RibaatThemeTokens> {
  const RibaatThemeTokens({
    required this.green900,
    required this.green800,
    required this.green700,
    required this.green600,
    required this.green500,
    required this.green400,
    required this.green300,
    required this.green200,
    required this.green100,
    required this.green50,
    required this.brown900,
    required this.brown800,
    required this.brown700,
    required this.brown600,
    required this.brown500,
    required this.brown400,
    required this.brown300,
    required this.brown200,
    required this.brown100,
    required this.ink900,
    required this.ink800,
    required this.ink700,
    required this.ink600,
    required this.ink500,
    required this.ink400,
    required this.ink300,
    required this.ink200,
    required this.ink100,
    required this.paper50,
    required this.paper0,
    required this.successForeground,
    required this.successBackground,
    required this.warningForeground,
    required this.warningBackground,
    required this.dangerForeground,
    required this.dangerBackground,
    required this.infoForeground,
    required this.infoBackground,
    required this.surfacePage,
    required this.surfaceCard,
    required this.surfaceSunken,
    required this.surfaceBrand,
    required this.surfaceBrandStrong,
    required this.surfaceAccent,
    required this.borderSubtle,
    required this.borderDefault,
    required this.borderStrong,
    required this.borderBrand,
    required this.focusRing,
    required this.radiusSmall,
    required this.radiusMedium,
    required this.radiusLarge,
    required this.space1,
    required this.space2,
    required this.space3,
    required this.space4,
    required this.space5,
    required this.space6,
    required this.space8,
    required this.shadowSmall,
    required this.shadowMedium,
    required this.shadowLarge,
  });

  final Color green900;
  final Color green800;
  final Color green700;
  final Color green600;
  final Color green500;
  final Color green400;
  final Color green300;
  final Color green200;
  final Color green100;
  final Color green50;

  final Color brown900;
  final Color brown800;
  final Color brown700;
  final Color brown600;
  final Color brown500;
  final Color brown400;
  final Color brown300;
  final Color brown200;
  final Color brown100;

  final Color ink900;
  final Color ink800;
  final Color ink700;
  final Color ink600;
  final Color ink500;
  final Color ink400;
  final Color ink300;
  final Color ink200;
  final Color ink100;
  final Color paper50;
  final Color paper0;

  final Color successForeground;
  final Color successBackground;
  final Color warningForeground;
  final Color warningBackground;
  final Color dangerForeground;
  final Color dangerBackground;
  final Color infoForeground;
  final Color infoBackground;

  final Color surfacePage;
  final Color surfaceCard;
  final Color surfaceSunken;
  final Color surfaceBrand;
  final Color surfaceBrandStrong;
  final Color surfaceAccent;

  final Color borderSubtle;
  final Color borderDefault;
  final Color borderStrong;
  final Color borderBrand;
  final Color focusRing;

  final double radiusSmall;
  final double radiusMedium;
  final double radiusLarge;

  final double space1;
  final double space2;
  final double space3;
  final double space4;
  final double space5;
  final double space6;
  final double space8;

  final List<BoxShadow> shadowSmall;
  final List<BoxShadow> shadowMedium;
  final List<BoxShadow> shadowLarge;

  static RibaatThemeTokens of(BuildContext context) {
    return Theme.of(context).extension<RibaatThemeTokens>()!;
  }

  @override
  RibaatThemeTokens copyWith({
    Color? green900,
    Color? green800,
    Color? green700,
    Color? green600,
    Color? green500,
    Color? green400,
    Color? green300,
    Color? green200,
    Color? green100,
    Color? green50,
    Color? brown900,
    Color? brown800,
    Color? brown700,
    Color? brown600,
    Color? brown500,
    Color? brown400,
    Color? brown300,
    Color? brown200,
    Color? brown100,
    Color? ink900,
    Color? ink800,
    Color? ink700,
    Color? ink600,
    Color? ink500,
    Color? ink400,
    Color? ink300,
    Color? ink200,
    Color? ink100,
    Color? paper50,
    Color? paper0,
    Color? successForeground,
    Color? successBackground,
    Color? warningForeground,
    Color? warningBackground,
    Color? dangerForeground,
    Color? dangerBackground,
    Color? infoForeground,
    Color? infoBackground,
    Color? surfacePage,
    Color? surfaceCard,
    Color? surfaceSunken,
    Color? surfaceBrand,
    Color? surfaceBrandStrong,
    Color? surfaceAccent,
    Color? borderSubtle,
    Color? borderDefault,
    Color? borderStrong,
    Color? borderBrand,
    Color? focusRing,
    double? radiusSmall,
    double? radiusMedium,
    double? radiusLarge,
    double? space1,
    double? space2,
    double? space3,
    double? space4,
    double? space5,
    double? space6,
    double? space8,
    List<BoxShadow>? shadowSmall,
    List<BoxShadow>? shadowMedium,
    List<BoxShadow>? shadowLarge,
  }) {
    return RibaatThemeTokens(
      green900: green900 ?? this.green900,
      green800: green800 ?? this.green800,
      green700: green700 ?? this.green700,
      green600: green600 ?? this.green600,
      green500: green500 ?? this.green500,
      green400: green400 ?? this.green400,
      green300: green300 ?? this.green300,
      green200: green200 ?? this.green200,
      green100: green100 ?? this.green100,
      green50: green50 ?? this.green50,
      brown900: brown900 ?? this.brown900,
      brown800: brown800 ?? this.brown800,
      brown700: brown700 ?? this.brown700,
      brown600: brown600 ?? this.brown600,
      brown500: brown500 ?? this.brown500,
      brown400: brown400 ?? this.brown400,
      brown300: brown300 ?? this.brown300,
      brown200: brown200 ?? this.brown200,
      brown100: brown100 ?? this.brown100,
      ink900: ink900 ?? this.ink900,
      ink800: ink800 ?? this.ink800,
      ink700: ink700 ?? this.ink700,
      ink600: ink600 ?? this.ink600,
      ink500: ink500 ?? this.ink500,
      ink400: ink400 ?? this.ink400,
      ink300: ink300 ?? this.ink300,
      ink200: ink200 ?? this.ink200,
      ink100: ink100 ?? this.ink100,
      paper50: paper50 ?? this.paper50,
      paper0: paper0 ?? this.paper0,
      successForeground: successForeground ?? this.successForeground,
      successBackground: successBackground ?? this.successBackground,
      warningForeground: warningForeground ?? this.warningForeground,
      warningBackground: warningBackground ?? this.warningBackground,
      dangerForeground: dangerForeground ?? this.dangerForeground,
      dangerBackground: dangerBackground ?? this.dangerBackground,
      infoForeground: infoForeground ?? this.infoForeground,
      infoBackground: infoBackground ?? this.infoBackground,
      surfacePage: surfacePage ?? this.surfacePage,
      surfaceCard: surfaceCard ?? this.surfaceCard,
      surfaceSunken: surfaceSunken ?? this.surfaceSunken,
      surfaceBrand: surfaceBrand ?? this.surfaceBrand,
      surfaceBrandStrong: surfaceBrandStrong ?? this.surfaceBrandStrong,
      surfaceAccent: surfaceAccent ?? this.surfaceAccent,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderDefault: borderDefault ?? this.borderDefault,
      borderStrong: borderStrong ?? this.borderStrong,
      borderBrand: borderBrand ?? this.borderBrand,
      focusRing: focusRing ?? this.focusRing,
      radiusSmall: radiusSmall ?? this.radiusSmall,
      radiusMedium: radiusMedium ?? this.radiusMedium,
      radiusLarge: radiusLarge ?? this.radiusLarge,
      space1: space1 ?? this.space1,
      space2: space2 ?? this.space2,
      space3: space3 ?? this.space3,
      space4: space4 ?? this.space4,
      space5: space5 ?? this.space5,
      space6: space6 ?? this.space6,
      space8: space8 ?? this.space8,
      shadowSmall: shadowSmall ?? this.shadowSmall,
      shadowMedium: shadowMedium ?? this.shadowMedium,
      shadowLarge: shadowLarge ?? this.shadowLarge,
    );
  }

  @override
  RibaatThemeTokens lerp(ThemeExtension<RibaatThemeTokens>? other, double t) {
    if (other is! RibaatThemeTokens) {
      return this;
    }

    return RibaatThemeTokens(
      green900: Color.lerp(green900, other.green900, t)!,
      green800: Color.lerp(green800, other.green800, t)!,
      green700: Color.lerp(green700, other.green700, t)!,
      green600: Color.lerp(green600, other.green600, t)!,
      green500: Color.lerp(green500, other.green500, t)!,
      green400: Color.lerp(green400, other.green400, t)!,
      green300: Color.lerp(green300, other.green300, t)!,
      green200: Color.lerp(green200, other.green200, t)!,
      green100: Color.lerp(green100, other.green100, t)!,
      green50: Color.lerp(green50, other.green50, t)!,
      brown900: Color.lerp(brown900, other.brown900, t)!,
      brown800: Color.lerp(brown800, other.brown800, t)!,
      brown700: Color.lerp(brown700, other.brown700, t)!,
      brown600: Color.lerp(brown600, other.brown600, t)!,
      brown500: Color.lerp(brown500, other.brown500, t)!,
      brown400: Color.lerp(brown400, other.brown400, t)!,
      brown300: Color.lerp(brown300, other.brown300, t)!,
      brown200: Color.lerp(brown200, other.brown200, t)!,
      brown100: Color.lerp(brown100, other.brown100, t)!,
      ink900: Color.lerp(ink900, other.ink900, t)!,
      ink800: Color.lerp(ink800, other.ink800, t)!,
      ink700: Color.lerp(ink700, other.ink700, t)!,
      ink600: Color.lerp(ink600, other.ink600, t)!,
      ink500: Color.lerp(ink500, other.ink500, t)!,
      ink400: Color.lerp(ink400, other.ink400, t)!,
      ink300: Color.lerp(ink300, other.ink300, t)!,
      ink200: Color.lerp(ink200, other.ink200, t)!,
      ink100: Color.lerp(ink100, other.ink100, t)!,
      paper50: Color.lerp(paper50, other.paper50, t)!,
      paper0: Color.lerp(paper0, other.paper0, t)!,
      successForeground:
          Color.lerp(successForeground, other.successForeground, t)!,
      successBackground:
          Color.lerp(successBackground, other.successBackground, t)!,
      warningForeground:
          Color.lerp(warningForeground, other.warningForeground, t)!,
      warningBackground:
          Color.lerp(warningBackground, other.warningBackground, t)!,
      dangerForeground:
          Color.lerp(dangerForeground, other.dangerForeground, t)!,
      dangerBackground:
          Color.lerp(dangerBackground, other.dangerBackground, t)!,
      infoForeground: Color.lerp(infoForeground, other.infoForeground, t)!,
      infoBackground: Color.lerp(infoBackground, other.infoBackground, t)!,
      surfacePage: Color.lerp(surfacePage, other.surfacePage, t)!,
      surfaceCard: Color.lerp(surfaceCard, other.surfaceCard, t)!,
      surfaceSunken: Color.lerp(surfaceSunken, other.surfaceSunken, t)!,
      surfaceBrand: Color.lerp(surfaceBrand, other.surfaceBrand, t)!,
      surfaceBrandStrong:
          Color.lerp(surfaceBrandStrong, other.surfaceBrandStrong, t)!,
      surfaceAccent: Color.lerp(surfaceAccent, other.surfaceAccent, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      borderBrand: Color.lerp(borderBrand, other.borderBrand, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      radiusSmall: lerpDouble(radiusSmall, other.radiusSmall, t)!,
      radiusMedium: lerpDouble(radiusMedium, other.radiusMedium, t)!,
      radiusLarge: lerpDouble(radiusLarge, other.radiusLarge, t)!,
      space1: lerpDouble(space1, other.space1, t)!,
      space2: lerpDouble(space2, other.space2, t)!,
      space3: lerpDouble(space3, other.space3, t)!,
      space4: lerpDouble(space4, other.space4, t)!,
      space5: lerpDouble(space5, other.space5, t)!,
      space6: lerpDouble(space6, other.space6, t)!,
      space8: lerpDouble(space8, other.space8, t)!,
      shadowSmall: BoxShadow.lerpList(shadowSmall, other.shadowSmall, t)!,
      shadowMedium: BoxShadow.lerpList(shadowMedium, other.shadowMedium, t)!,
      shadowLarge: BoxShadow.lerpList(shadowLarge, other.shadowLarge, t)!,
    );
  }
}

class RibaatTheme {
  const RibaatTheme._();

  static const Color green900 = Color(0xFF2E3A24);
  static const Color green800 = Color(0xFF3E4E32);
  static const Color green700 = Color(0xFF4F6140);
  static const Color green600 = Color(0xFF607247);
  static const Color green500 = Color(0xFF728759);
  static const Color green400 = Color(0xFF8FA079);
  static const Color green300 = Color(0xFFB2C0A2);
  static const Color green200 = Color(0xFFD4DCC9);
  static const Color green100 = Color(0xFFEBEFE4);
  static const Color green50 = Color(0xFFF5F7F0);

  static const Color brown900 = Color(0xFF4A3A22);
  static const Color brown800 = Color(0xFF63492A);
  static const Color brown700 = Color(0xFF79552F);
  static const Color brown600 = Color(0xFF8C5F35);
  static const Color brown500 = Color(0xFFA47846);
  static const Color brown400 = Color(0xFFBB9868);
  static const Color brown300 = Color(0xFFD3BC98);
  static const Color brown200 = Color(0xFFE7DBC4);
  static const Color brown100 = Color(0xFFF3EBDD);

  static const Color ink900 = Color(0xFF211F19);
  static const Color ink800 = Color(0xFF333026);
  static const Color ink700 = Color(0xFF494434);
  static const Color ink600 = Color(0xFF635C48);
  static const Color ink500 = Color(0xFF82795F);
  static const Color ink400 = Color(0xFFA69C81);
  static const Color ink300 = Color(0xFFC9BFA6);
  static const Color ink200 = Color(0xFFE2DAC5);
  static const Color ink100 = Color(0xFFEFEADB);
  static const Color paper50 = Color(0xFFFBF9F3);
  static const Color paper0 = Color(0xFFFFFEFA);

  static const Color red600 = Color(0xFFA6473B);
  static const Color red100 = Color(0xFFF4E3DF);
  static const Color amber600 = Color(0xFFA97A24);
  static const Color amber100 = Color(0xFFF3E7CC);
  static const Color blue600 = Color(0xFF3E6B7A);
  static const Color blue100 = Color(0xFFDEE9EB);

  static ThemeData get light {
    const tokens = RibaatThemeTokens(
      green900: green900,
      green800: green800,
      green700: green700,
      green600: green600,
      green500: green500,
      green400: green400,
      green300: green300,
      green200: green200,
      green100: green100,
      green50: green50,
      brown900: brown900,
      brown800: brown800,
      brown700: brown700,
      brown600: brown600,
      brown500: brown500,
      brown400: brown400,
      brown300: brown300,
      brown200: brown200,
      brown100: brown100,
      ink900: ink900,
      ink800: ink800,
      ink700: ink700,
      ink600: ink600,
      ink500: ink500,
      ink400: ink400,
      ink300: ink300,
      ink200: ink200,
      ink100: ink100,
      paper50: paper50,
      paper0: paper0,
      successForeground: Color(0xFF3E6B4A),
      successBackground: green100,
      warningForeground: amber600,
      warningBackground: amber100,
      dangerForeground: red600,
      dangerBackground: red100,
      infoForeground: blue600,
      infoBackground: blue100,
      surfacePage: paper50,
      surfaceCard: paper0,
      surfaceSunken: ink100,
      surfaceBrand: green600,
      surfaceBrandStrong: green800,
      surfaceAccent: brown600,
      borderSubtle: ink200,
      borderDefault: ink300,
      borderStrong: ink500,
      borderBrand: green500,
      focusRing: green500,
      radiusSmall: 6,
      radiusMedium: 10,
      radiusLarge: 14,
      space1: 4,
      space2: 8,
      space3: 12,
      space4: 16,
      space5: 20,
      space6: 24,
      space8: 32,
      shadowSmall: [
        BoxShadow(
          color: Color(0x0F211F19),
          blurRadius: 2,
          offset: Offset(0, 1),
        ),
      ],
      shadowMedium: [
        BoxShadow(
          color: Color(0x14211F19),
          blurRadius: 14,
          offset: Offset(0, 4),
        ),
      ],
      shadowLarge: [
        BoxShadow(
          color: Color(0x1F211F19),
          blurRadius: 32,
          offset: Offset(0, 12),
        ),
      ],
    );

    return _theme(tokens, Brightness.light);
  }

  static ThemeData get dark {
    const tokens = RibaatThemeTokens(
      green900: green900,
      green800: Color(0xFF55663F),
      green700: Color(0xFF94A87A),
      green600: Color(0xFF7C9161),
      green500: Color(0xFF7C9161),
      green400: green400,
      green300: green300,
      green200: Color(0xFF3D4A31),
      green100: Color(0xFF33402A),
      green50: Color(0xFF252D20),
      brown900: brown900,
      brown800: brown800,
      brown700: Color(0xFFC9A876),
      brown600: Color(0xFF96703F),
      brown500: brown500,
      brown400: brown400,
      brown300: brown300,
      brown200: Color(0xFF493924),
      brown100: Color(0xFF3D3020),
      ink900: Color(0xFFEDE6D6),
      ink800: Color(0xFFDCD3BF),
      ink700: Color(0xFFC4B99F),
      ink600: Color(0xFFC4B99F),
      ink500: Color(0xFF93876C),
      ink400: Color(0xFF81765F),
      ink300: Color(0xFF6B6551),
      ink200: Color(0xFF4A4536),
      ink100: Color(0xFF1B1913),
      paper50: Color(0xFF201E18),
      paper0: Color(0xFF2B2820),
      successForeground: Color(0xFF8FBB85),
      successBackground: Color(0xFF2B3B27),
      warningForeground: Color(0xFFD3A85C),
      warningBackground: Color(0xFF3A2F1C),
      dangerForeground: Color(0xFFD98A7C),
      dangerBackground: Color(0xFF3C2420),
      infoForeground: Color(0xFF7FB6C7),
      infoBackground: Color(0xFF1F323A),
      surfacePage: Color(0xFF201E18),
      surfaceCard: Color(0xFF2B2820),
      surfaceSunken: Color(0xFF1B1913),
      surfaceBrand: Color(0xFF6B8151),
      surfaceBrandStrong: Color(0xFF55663F),
      surfaceAccent: Color(0xFF96703F),
      borderSubtle: Color(0xFF3A362C),
      borderDefault: Color(0xFF4A4536),
      borderStrong: Color(0xFF6B6551),
      borderBrand: Color(0xFF7C9161),
      focusRing: Color(0xFF94A87A),
      radiusSmall: 6,
      radiusMedium: 10,
      radiusLarge: 14,
      space1: 4,
      space2: 8,
      space3: 12,
      space4: 16,
      space5: 20,
      space6: 24,
      space8: 32,
      shadowSmall: [
        BoxShadow(
          color: Color(0x330A0907),
          blurRadius: 2,
          offset: Offset(0, 1),
        ),
      ],
      shadowMedium: [
        BoxShadow(
          color: Color(0x400A0907),
          blurRadius: 14,
          offset: Offset(0, 4),
        ),
      ],
      shadowLarge: [
        BoxShadow(
          color: Color(0x520A0907),
          blurRadius: 32,
          offset: Offset(0, 12),
        ),
      ],
    );

    return _theme(tokens, Brightness.dark);
  }

  static ThemeData _theme(RibaatThemeTokens tokens, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: tokens.surfaceBrand,
      onPrimary: paper0,
      secondary: tokens.surfaceAccent,
      onSecondary: paper0,
      error: tokens.dangerForeground,
      onError: paper0,
      surface: tokens.surfaceCard,
      onSurface: tokens.ink900,
      tertiary: tokens.infoForeground,
      onTertiary: paper0,
      primaryContainer: tokens.green100,
      onPrimaryContainer: tokens.green800,
      secondaryContainer: tokens.brown100,
      onSecondaryContainer: tokens.brown800,
      errorContainer: tokens.dangerBackground,
      onErrorContainer: tokens.dangerForeground,
      surfaceContainerHighest: tokens.surfaceSunken,
      outline: tokens.borderDefault,
      outlineVariant: tokens.borderSubtle,
      shadow: isDark ? Colors.black : ink900,
      scrim: Colors.black54,
      inverseSurface: isDark ? paper0 : ink900,
      onInverseSurface: isDark ? ink900 : paper0,
      inversePrimary: tokens.green300,
    );

    final baseTextTheme = _textTheme(tokens);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(tokens.radiusMedium),
      borderSide: BorderSide(color: tokens.borderDefault),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: GoogleFonts.ibmPlexSansArabic().fontFamily,
      textTheme: baseTextTheme,
      primaryTextTheme: baseTextTheme,
      scaffoldBackgroundColor: tokens.surfacePage,
      canvasColor: tokens.surfacePage,
      dividerColor: tokens.borderSubtle,
      disabledColor: tokens.ink400,
      focusColor: tokens.focusRing.withValues(alpha: 0.18),
      hoverColor: tokens.green100.withValues(alpha: isDark ? 0.24 : 0.5),
      splashColor: tokens.green200.withValues(alpha: 0.35),
      highlightColor: tokens.green100.withValues(alpha: isDark ? 0.18 : 0.45),
      extensions: <ThemeExtension<dynamic>>[tokens],
      appBarTheme: AppBarTheme(
        backgroundColor: tokens.surfaceCard,
        foregroundColor: tokens.ink900,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        titleTextStyle: baseTextTheme.titleLarge?.copyWith(
          color: tokens.ink900,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: IconThemeData(color: tokens.ink600),
        actionsIconTheme: IconThemeData(color: tokens.ink600),
      ),
      cardTheme: CardThemeData(
        color: tokens.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shadowColor: tokens.shadowSmall.first.color,
        elevation: 1,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusLarge),
          side: BorderSide(color: tokens.borderSubtle),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: _filledButtonStyle(tokens, colorScheme),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: _filledButtonStyle(tokens, colorScheme),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled)
                ? tokens.ink400
                : tokens.green700,
          ),
          overlayColor: WidgetStatePropertyAll(tokens.green100),
          side: WidgetStateProperty.resolveWith(
            (states) => BorderSide(
              color: states.contains(WidgetState.disabled)
                  ? tokens.borderSubtle
                  : tokens.borderBrand,
            ),
          ),
          textStyle: WidgetStatePropertyAll(
            baseTextTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(tokens.radiusMedium),
            ),
          ),
          padding: WidgetStatePropertyAll(
            EdgeInsets.symmetric(
              horizontal: tokens.space5,
              vertical: tokens.space3,
            ),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: tokens.green700,
          textStyle: baseTextTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(tokens.radiusMedium),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: tokens.surfaceBrand,
        foregroundColor: paper0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusLarge),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: tokens.surfaceCard,
        contentPadding: EdgeInsets.symmetric(
          horizontal: tokens.space4,
          vertical: tokens.space3,
        ),
        labelStyle: baseTextTheme.bodyMedium?.copyWith(color: tokens.ink600),
        hintStyle: baseTextTheme.bodyMedium?.copyWith(color: tokens.ink500),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: tokens.focusRing, width: 2),
        ),
        errorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: tokens.dangerForeground),
        ),
        focusedErrorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: tokens.dangerForeground, width: 2),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: tokens.green700,
        unselectedLabelColor: tokens.ink600,
        indicatorColor: tokens.surfaceBrand,
        dividerColor: tokens.borderSubtle,
        labelStyle: baseTextTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        unselectedLabelStyle: baseTextTheme.titleSmall,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: tokens.surfaceSunken,
        selectedColor: tokens.green100,
        disabledColor: tokens.surfaceSunken,
        checkmarkColor: tokens.green700,
        deleteIconColor: tokens.ink600,
        labelStyle: baseTextTheme.labelMedium?.copyWith(color: tokens.ink600),
        secondaryLabelStyle:
            baseTextTheme.labelMedium?.copyWith(color: tokens.green700),
        side: BorderSide(color: tokens.borderSubtle),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        padding: EdgeInsets.symmetric(horizontal: tokens.space2),
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: tokens.green100,
        textColor: tokens.green700,
        textStyle: baseTextTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: tokens.surfaceBrand,
        linearTrackColor: tokens.surfaceSunken,
        circularTrackColor: tokens.surfaceSunken,
        refreshBackgroundColor: tokens.surfaceCard,
      ),
      dividerTheme: DividerThemeData(
        color: tokens.borderSubtle,
        space: 1,
        thickness: 1,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: tokens.surfaceCard,
        indicatorColor: tokens.green100,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => baseTextTheme.labelMedium?.copyWith(
            color: states.contains(WidgetState.selected)
                ? tokens.green700
                : tokens.ink600,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? tokens.green700
                : tokens.ink600,
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: tokens.surfaceCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusLarge),
        ),
        titleTextStyle: baseTextTheme.titleLarge?.copyWith(
          color: tokens.ink900,
          fontWeight: FontWeight.w700,
        ),
        contentTextStyle: baseTextTheme.bodyMedium?.copyWith(
          color: tokens.ink600,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: tokens.surfaceBrandStrong,
        contentTextStyle: baseTextTheme.bodyMedium?.copyWith(color: paper0),
        actionTextColor: tokens.green200,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMedium),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: tokens.focusRing,
        selectionColor: tokens.green200,
        selectionHandleColor: tokens.focusRing,
      ),
      visualDensity: VisualDensity.standard,
    );
  }

  static TextTheme _textTheme(RibaatThemeTokens tokens) {
    final plex = GoogleFonts.ibmPlexSansArabicTextTheme();
    TextStyle display(double size, double height, FontWeight weight) {
      return GoogleFonts.amiri(
        fontSize: size,
        height: height,
        fontWeight: weight,
        color: tokens.ink900,
      );
    }

    return plex.copyWith(
      displayLarge: display(48, 1.25, FontWeight.w700),
      displayMedium: display(36, 1.25, FontWeight.w700),
      displaySmall: display(28, 1.3, FontWeight.w700),
      headlineLarge: display(36, 1.25, FontWeight.w700),
      headlineMedium: display(28, 1.3, FontWeight.w700),
      headlineSmall: display(22, 1.35, FontWeight.w700),
      titleLarge: GoogleFonts.ibmPlexSansArabic(
        fontSize: 20,
        height: 1.45,
        fontWeight: FontWeight.w700,
        color: tokens.ink900,
      ),
      titleMedium: GoogleFonts.ibmPlexSansArabic(
        fontSize: 18,
        height: 1.5,
        fontWeight: FontWeight.w600,
        color: tokens.ink900,
      ),
      titleSmall: GoogleFonts.ibmPlexSansArabic(
        fontSize: 16,
        height: 1.55,
        fontWeight: FontWeight.w600,
        color: tokens.ink900,
      ),
      bodyLarge: GoogleFonts.ibmPlexSansArabic(
        fontSize: 16,
        height: 1.65,
        fontWeight: FontWeight.w400,
        color: tokens.ink900,
      ),
      bodyMedium: GoogleFonts.ibmPlexSansArabic(
        fontSize: 14,
        height: 1.55,
        fontWeight: FontWeight.w400,
        color: tokens.ink600,
      ),
      bodySmall: GoogleFonts.ibmPlexSansArabic(
        fontSize: 12,
        height: 1.55,
        fontWeight: FontWeight.w400,
        color: tokens.ink500,
      ),
      labelLarge: GoogleFonts.ibmPlexSansArabic(
        fontSize: 16,
        height: 1.4,
        fontWeight: FontWeight.w700,
        color: tokens.ink900,
      ),
      labelMedium: GoogleFonts.ibmPlexSansArabic(
        fontSize: 14,
        height: 1.4,
        fontWeight: FontWeight.w600,
        color: tokens.ink600,
      ),
      labelSmall: GoogleFonts.ibmPlexSansArabic(
        fontSize: 12,
        height: 1.4,
        fontWeight: FontWeight.w600,
        color: tokens.ink500,
      ),
    );
  }

  static ButtonStyle _filledButtonStyle(
    RibaatThemeTokens tokens,
    ColorScheme colorScheme,
  ) {
    return ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? tokens.surfaceSunken
            : tokens.surfaceBrand,
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.disabled) ? tokens.ink400 : paper0,
      ),
      overlayColor: WidgetStatePropertyAll(tokens.green700),
      elevation: const WidgetStatePropertyAll(0),
      textStyle: WidgetStatePropertyAll(
        GoogleFonts.ibmPlexSansArabic(
          fontSize: 16,
          height: 1.4,
          fontWeight: FontWeight.w700,
        ),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMedium),
        ),
      ),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(
          horizontal: tokens.space5,
          vertical: tokens.space3,
        ),
      ),
      side: WidgetStateProperty.resolveWith(
        (states) => BorderSide(
          color: states.contains(WidgetState.disabled)
              ? tokens.borderSubtle
              : colorScheme.primary,
        ),
      ),
    );
  }
}
