import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/api_response.dart';
import 'package:first_clean/core/network/envelope.dart';
import 'package:first_clean/features/addresses/data/models/address_model.dart';
import 'package:first_clean/features/addresses/data/models/new_address_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AddressesRemoteDataSource {
  const AddressesRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<AddressModel>> getMyAddresses() async {
    final response = await _dio.get<Map<String, dynamic>>(
      Endpoints.myAddresses,
    );
    return ApiResponse.fromJson(
      response.data!,
      AddressModel.listFromJson,
    ).requireData;
  }

  Future<void> create(NewAddressModel address) async {
    final response = await _dio.post<Object?>(
      Endpoints.createAddress,
      data: address.toJson(),
    );
    Envelope.accepted(response.data);
  }
}
