import 'package:first_clean/core/config/validation_strings.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/auth/presentation/auth_strings.dart';
import 'package:first_clean/features/auth/presentation/widgets/country_code_box.dart';
import 'package:first_clean/features/auth/presentation/widgets/email_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_driver.dart';

void main() {
  setUp(configureFakeBackend);
  tearDown(getIt.reset);

  EditableText field(WidgetTester tester) =>
      tester.widget(find.byType(EditableText).first);

  Future<void> toggle(WidgetTester tester, String link) async {
    await tester.ensureVisible(find.text(link));
    await tester.pump();
    await tester.tap(find.text(link));
    await tester.pumpAndSettle();
  }

  testWidgets('the link opens email mode', (tester) async {
    await open(tester);
    expect(field(tester).keyboardType, TextInputType.phone);
    await submit(tester);
    expect(find.text(ValidationStrings.requiredPhone), findsOneWidget);
    await toggle(tester, AuthStrings.useEmail);
    expect(field(tester).keyboardType, TextInputType.emailAddress);
    expect(field(tester).focusNode.hasFocus, isTrue);
    expect(find.byType(CountryCodeBox), findsNothing);
    expect(find.byType(EmailIcon), findsOneWidget);
    expect(find.text(ValidationStrings.requiredPhone), findsNothing);
  });

  testWidgets('the link returns to an empty phone field', (tester) async {
    await open(tester);
    await toggle(tester, AuthStrings.useEmail);
    await fill(tester, ['0101', 'secret12']);
    await submit(tester);
    expect(find.text(ValidationStrings.invalidEmail), findsOneWidget);
    await toggle(tester, AuthStrings.usePhone);
    expect(field(tester).keyboardType, TextInputType.phone);
    expect(field(tester).controller.text, isEmpty);
    expect(find.byType(CountryCodeBox), findsOneWidget);
  });

  testWidgets('email mode fits a small screen', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await open(tester);
    tester.view.physicalSize = const Size(320, 568);
    await tester.pumpAndSettle();
    await toggle(tester, AuthStrings.useEmail);
    expect(find.byType(EmailIcon), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
