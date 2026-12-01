import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/api_response.dart';
import 'package:first_clean/features/admin_users/data/models/person_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class PersonsRemoteDataSource {
  const PersonsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<PersonModel>> getAll() async {
    final response = await _dio.get<Map<String, dynamic>>(
      Endpoints.adminPersons,
    );
    return ApiResponse.fromJson(
      response.data!,
      PersonModel.listFromJson,
    ).requireData;
  }

  Future<PersonModel> getById(int personId) async {
    final response = await _dio.get<Map<String, dynamic>>(
      Endpoints.adminPerson(personId),
    );
    return ApiResponse.fromJson(
      response.data!,
      (json) => PersonModel.fromJson(json! as Map<String, dynamic>),
    ).requireData;
  }
}
