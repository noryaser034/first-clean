import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/features/admin_coupons/data/datasources/coupons_remote_data_source.dart';
import 'package:first_clean/features/admin_coupons/data/repositories/coupons_repository_impl.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/coupon.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/discount_type.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';

void main() {
  late AdminBackend backend;
  late CouponsRepositoryImpl repository;

  setUp(() {
    backend = AdminBackend();
    repository = CouponsRepositoryImpl(
      CouponsRemoteDataSource(
        DioFactory.create([])..httpClientAdapter = backend.adapter,
      ),
    );
  });

  test('sends null for empty optional fields', () async {
    await repository.create(
      const Coupon(code: 'FIRST20', type: DiscountType.fixed, value: 20),
    );
    expect(backend.sentTo(Endpoints.adminCreateCoupon), {
      'code': 'FIRST20',
      'discountType': 'Fixed',
      'discountValue': 20,
      'maxUses': null,
      'expiryDate': null,
    });
  });

  test('writes the expiry in server time', () async {
    await repository.create(
      Coupon(
        code: 'FIRST20',
        type: DiscountType.percentage,
        value: 20,
        maxUses: 100,
        expiry: DateTime.utc(2026, 12, 31, 21, 59, 59).toLocal(),
      ),
    );
    expect(backend.sentTo(Endpoints.adminCreateCoupon), {
      'code': 'FIRST20',
      'discountType': 'Percentage',
      'discountValue': 20,
      'maxUses': 100,
      'expiryDate': '2026-12-31T22:59:59.000',
    });
  });
}
