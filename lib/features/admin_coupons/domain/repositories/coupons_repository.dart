import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/coupon.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class CouponsRepository {
  Future<Either<Failure, Unit>> create(Coupon coupon);
}
