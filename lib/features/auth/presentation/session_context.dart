import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_cubit.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

extension SessionContext on BuildContext {
  Session? watchSession() => select<SessionCubit, Session?>(
    (cubit) => switch (cubit.state) {
      SessionSignedIn(:final session) => session,
      _ => null,
    },
  );
}
