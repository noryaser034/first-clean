import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/features/admin_coupons/data/datasources/coupons_remote_data_source.dart';
import 'package:first_clean/features/admin_coupons/data/models/coupon_model.dart';
import 'package:first_clean/features/admin_coupons/domain/entities/coupon.dart';
import 'package:first_clean/features/admin_coupons/domain/repositories/coupons_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CouponsRepository)
class CouponsRepositoryImpl implements CouponsRepository {
  const CouponsRepositoryImpl(this._remote);

  final CouponsRemoteDataSource _remote;

  @override
  Future<Either<Failure, Unit>> create(Coupon coupon) => guard(() async {
    await _remote.create(CouponModel.fromEntity(coupon));
    return unit;
  });
}
