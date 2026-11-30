import 'package:first_clean/core/theme/app_theme.dart';
import 'package:first_clean/core/widgets/app_text_field.dart';
import 'package:first_clean/features/kit/presentation/pages/kit_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders every shared widget without overflow', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: const KitPage(),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    final field = find.descendant(
      of: find.byType(AppTextField).first,
      matching: find.byType(InputDecorator),
    );
    expect(tester.getSize(field).height, moreOrLessEquals(46, epsilon: 1));
  });
}
