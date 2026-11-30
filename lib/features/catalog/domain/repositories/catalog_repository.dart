import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class CatalogRepository {
  Future<Either<Failure, List<Item>>> getItems();
}
