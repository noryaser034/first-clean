import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/api_response.dart';
import 'package:first_clean/core/network/bare_dio.dart';
import 'package:first_clean/features/catalog/data/models/item_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CatalogRemoteDataSource {
  const CatalogRemoteDataSource(@bareDio this._dio);

  final Dio _dio;

  Future<List<ItemModel>> getItems() async {
    final response = await _dio.get<Map<String, dynamic>>(Endpoints.userItems);
    return ApiResponse.fromJson(
      response.data!,
      ItemModel.listFromJson,
    ).requireData;
  }
}
