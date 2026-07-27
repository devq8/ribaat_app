import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:ribaat/main.dart';
import 'package:ribaat/theme/ribaat_theme.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Ribaat app starts with the themed Arabic shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RibaatApp());

    expect(find.text('رباط الحنابلة'), findsOneWidget);
    expect(find.text('بوابة الطالب'), findsOneWidget);
    expect(find.text('متابعة'), findsOneWidget);

    final context = tester.element(find.byType(RibaatHomePage));
    expect(Directionality.of(context), TextDirection.rtl);

    final theme = Theme.of(context);
    final tokens = RibaatThemeTokens.of(context);

    expect(theme.colorScheme.primary, RibaatTheme.green600);
    expect(tokens.surfacePage, RibaatTheme.paper50);
    expect(tokens.radiusLarge, 14);
  });
}
