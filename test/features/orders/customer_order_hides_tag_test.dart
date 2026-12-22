import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/router/routes.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../support/auth_driver.dart';
import '../../support/catalog_fixtures.dart';
import '../../support/checkout_fixtures.dart';
import '../../support/fake_adapter.dart';
import '../../support/fake_token.dart';
import '../../support/orders_backend.dart';
import '../../support/stored_values.dart';

const _detailsPath = '/api/User/Orders/GetDetails/104';

class _TaggedDetailsAdapter implements HttpClientAdapter {
  _TaggedDetailsAdapter(this._regular, this._tagged);

  final HttpClientAdapter _regular;
  final HttpClientAdapter _tagged;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) => (options.path == _detailsPath ? _tagged : _regular).fetch(
    options,
    requestStream,
    cancelFuture,
  );

  @override
  void close({bool force = false}) {}
}

void main() {
  setUp(() {
    configureDependencies();
    useCatalog();
    final backend = OrdersBackend();
    final taggedDetails = {
      ...fullDetailsJson,
      'items': [
        for (final item in fullDetailsJson['items']! as List)
          {...(item as Map<String, Object?>), 'tagCode': 'ZZ1'},
      ],
    };
    getIt<Dio>().httpClientAdapter = _TaggedDetailsAdapter(
      backend.adapter,
      FakeAdapter({_detailsPath: (status: 200, body: envelope(taggedDetails))}),
    );
    FlutterSecureStorage.setMockInitialValues(storedValues(fakeToken('User')));
  });
  tearDown(getIt.reset);

  testWidgets('a tagCode in the response never shows to the customer', (
    tester,
  ) async {
    await open(tester);
    getIt<GoRouter>().go(Routes.order(104));
    await tester.pumpAndSettle();
    expect(find.text('قميص · غسيل وكوي'), findsOneWidget);
    expect(find.text('ZZ1'), findsNothing);
    expect(find.textContaining('ZZ1'), findsNothing);
  });
}
