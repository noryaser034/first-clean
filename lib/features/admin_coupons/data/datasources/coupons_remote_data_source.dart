import 'package:dio/dio.dart';
import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/envelope.dart';
import 'package:first_clean/features/admin_coupons/data/models/coupon_model.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CouponsRemoteDataSource {
  const CouponsRemoteDataSource(this._dio);

  final Dio _dio;

  Future<void> create(CouponModel coupon) async {
    final response = await _dio.post<Object?>(
      Endpoints.adminCreateCoupon,
      data: coupon.toJson(),
    );
    Envelope.accepted(response.data);
  }
}
