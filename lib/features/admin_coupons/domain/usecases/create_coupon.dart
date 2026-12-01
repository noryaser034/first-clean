import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/coupon.dart';
import 'package:first_clean/features/admin_coupons/domain/repositories/coupons_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class CreateCoupon {
  const CreateCoupon(this._repository);

  final CouponsRepository _repository;

  Future<Either<Failure, Unit>> call(Coupon coupon) =>
      _repository.create(coupon);
}
