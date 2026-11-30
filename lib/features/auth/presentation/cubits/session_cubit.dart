import 'package:first_clean/core/session/session_expiry.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/domain/usecases/logout.dart';
import 'package:first_clean/features/auth/domain/usecases/restore_session.dart';
import 'package:first_clean/features/auth/presentation/cubits/session_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SessionCubit extends Cubit<SessionState> {
  SessionCubit(this._restoreSession, this._logout, this._expiry)
    : super(const SessionState.unknown()) {
    _expiry.addListener(_signOut);
  }

  final RestoreSession _restoreSession;
  final Logout _logout;
  final SessionExpiry _expiry;

  Future<void> restore({required Future<void> holdUntil}) async {
    final (result, _) = await (_restoreSession(), holdUntil).wait;
    final session = result.toOption().flatMap((stored) => stored);
    session.match(_signOut, start);
  }

  void start(Session session) => emit(SessionState.signedIn(session));

  Future<void> logout() async {
    await _logout();
    _signOut();
  }

  void _signOut() => emit(const SessionState.signedOut());

  @override
  Future<void> close() {
    _expiry.removeListener(_signOut);
    return super.close();
  }
}
