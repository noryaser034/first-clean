import 'dart:async';

import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

class SlowAuthRepository extends Fake implements AuthRepository {
  late final _restored = Completer<Either<Failure, Option<Session>>>();

  void finish() => _restored.complete(const Right(None()));

  @override
  Future<Either<Failure, Option<Session>>> restoreSession() => _restored.future;
}
