import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/envelope.dart';
import 'package:first_clean/features/admin_items/data/models/new_service_model.dart';
import 'package:first_clean/features/admin_items/data/models/service_change_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AdminItemsRemoteDataSource {
  const AdminItemsRemoteDataSource(this._dio);

  static const _itemName = 'itemName';

  final Dio _dio;

  Future<void> createItem(String itemName) async => _accept(
    await _dio.post(Endpoints.adminCreateItem, data: {_itemName: itemName}),
  );

  Future<void> createService(NewServiceModel service) async => _accept(
    await _dio.post(Endpoints.adminCreateService, data: service.toJson()),
  );

  Future<void> updateService(ServiceChangeModel change) async => _accept(
    await _dio.put(Endpoints.adminUpdateService, data: change.toJson()),
  );

  Future<void> deleteItem(int itemId) async =>
      _accept(await _dio.put(Endpoints.adminDeleteItem(itemId)));

  void _accept(Response<Object?> response) => Envelope.accepted(response.data);
}
