import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/catalog_fixtures.dart';

void main() {
  setUp(configureDependencies);
  tearDown(getIt.reset);

  test('maps items, services and the lowest price', () async {
    useCatalog();
    final result = await getIt<CatalogRepository>().getItems();
    final items = result.getOrElse((_) => []);
    expect(items, hasLength(8));
    expect(items.first.minPrice, 15);
    expect(items.first.services.first.itemServiceID, 0);
    expect(items.first.services.first.price, 25.0);
    expect(items.last.minPrice, isNull);
  });

  test('maps a server error to a failure', () async {
    useCatalog(status: 500, body: {'message': 'boom'});
    final result = await getIt<CatalogRepository>().getItems();
    expect(result, left<Failure, Object>(const Failure.server()));
  });

  test('maps an unsuccessful body to a failure', () async {
    useCatalog(body: {'isSuccess': false, 'message': 'closed'});
    final result = await getIt<CatalogRepository>().getItems();
    expect(
      result,
      left<Failure, Object>(const Failure.api(serverMessage: 'closed')),
    );
  });
}
