import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOfflineOrderItems {
  const GetOfflineOrderItems(this._repository);

  final CatalogRepository _repository;

  Future<Either<Failure, List<Item>>> call() async {
    final result = await _repository.getItems();
    return result.map(
      (items) => [
        for (final item in items)
          if (item.offlineServices.isNotEmpty)
            item.copyWith(services: item.offlineServices),
      ],
    );
  }
}
