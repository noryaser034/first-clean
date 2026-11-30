import 'package:first_clean/core/error/error_mapper.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:fpdart/fpdart.dart';

Future<Either<Failure, T>> guard<T>(Future<T> Function() request) async {
  try {
    return Right(await request());
  } on Object catch (error) {
    return Left(ErrorMapper.toFailure(error));
  }
}
