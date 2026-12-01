import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:first_clean/core/widgets/contact_row.dart';
import 'package:first_clean/features/admin_profile/presentation/pages/admin_profile_page.dart';
import 'package:first_clean/features/profile/presentation/pages/profile_details_page.dart';
import 'package:first_clean/features/profile/presentation/pages/profile_page.dart';
import 'package:first_clean/features/profile/presentation/profile_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_driver.dart';
import '../../support/auth_driver.dart';
import '../../support/fake_token.dart';
import '../../support/offline.dart';
import '../../support/stored_values.dart';

void main() {
  tearDown(getIt.reset);

  Future<void> openDetails(WidgetTester tester, String profile) async {
    await open(tester);
    await visit(tester, profile);
    await tester.ensureVisible(find.text(ProfileStrings.personalInfo));
    await tester.tap(find.text(ProfileStrings.personalInfo));
    await tester.pumpAndSettle();
  }

  List<String> rows(WidgetTester tester) => [
    for (final row in tester.widgetList<ContactRow>(find.byType(ContactRow)))
      row.text,
  ];

  testWidgets('a customer reads the name and phone offline', (tester) async {
    configureOffline('User');
    FlutterSecureStorage.setMockInitialValues(
      storedValues(fakeToken('User', name: 'محمد'), lastName: 'علي'),
    );
    await openDetails(tester, Routes.profile);
    expect(rows(tester), ['محمد علي', '01012345678']);
    expect(find.byType(TextField), findsNothing);
    expect(find.textContaining('@'), findsNothing);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(ProfilePage), findsOneWidget);
  });

  testWidgets('an admin reads the name and phone', (tester) async {
    configureAdmin();
    await openDetails(tester, Routes.adminProfile);
    expect(rows(tester), ['منى', '01012345678']);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AdminProfilePage), findsOneWidget);
  });

  testWidgets('shows only the phone when the name is unknown', (tester) async {
    configureAdmin();
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
    await open(tester);
    await visit(tester, Routes.profileDetails);
    expect(find.byType(ProfileDetailsPage), findsOneWidget);
    expect(rows(tester), ['01012345678']);
  });
}
