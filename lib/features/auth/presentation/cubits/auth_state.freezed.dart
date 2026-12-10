// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthState()';
}


}

/// @nodoc
class $AuthStateCopyWith<$Res>  {
$AuthStateCopyWith(AuthState _, $Res Function(AuthState) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AuthIdle value)?  idle,TResult Function( AuthSubmitting value)?  submitting,TResult Function( AuthAuthenticated value)?  authenticated,TResult Function( AuthRegistered value)?  registered,TResult Function( AuthFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AuthIdle() when idle != null:
return idle(_that);case AuthSubmitting() when submitting != null:
return submitting(_that);case AuthAuthenticated() when authenticated != null:
return authenticated(_that);case AuthRegistered() when registered != null:
return registered(_that);case AuthFailed() when failed != null:
return failed(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AuthIdle value)  idle,required TResult Function( AuthSubmitting value)  submitting,required TResult Function( AuthAuthenticated value)  authenticated,required TResult Function( AuthRegistered value)  registered,required TResult Function( AuthFailed value)  failed,}){
final _that = this;
switch (_that) {
case AuthIdle():
return idle(_that);case AuthSubmitting():
return submitting(_that);case AuthAuthenticated():
return authenticated(_that);case AuthRegistered():
return registered(_that);case AuthFailed():
return failed(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AuthIdle value)?  idle,TResult? Function( AuthSubmitting value)?  submitting,TResult? Function( AuthAuthenticated value)?  authenticated,TResult? Function( AuthRegistered value)?  registered,TResult? Function( AuthFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AuthIdle() when idle != null:
return idle(_that);case AuthSubmitting() when submitting != null:
return submitting(_that);case AuthAuthenticated() when authenticated != null:
return authenticated(_that);case AuthRegistered() when registered != null:
return registered(_that);case AuthFailed() when failed != null:
return failed(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  submitting,TResult Function( Session session)?  authenticated,TResult Function( bool isRateLimited)?  registered,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AuthIdle() when idle != null:
return idle();case AuthSubmitting() when submitting != null:
return submitting();case AuthAuthenticated() when authenticated != null:
return authenticated(_that.session);case AuthRegistered() when registered != null:
return registered(_that.isRateLimited);case AuthFailed() when failed != null:
return failed(_that.failure);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  submitting,required TResult Function( Session session)  authenticated,required TResult Function( bool isRateLimited)  registered,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case AuthIdle():
return idle();case AuthSubmitting():
return submitting();case AuthAuthenticated():
return authenticated(_that.session);case AuthRegistered():
return registered(_that.isRateLimited);case AuthFailed():
return failed(_that.failure);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  submitting,TResult? Function( Session session)?  authenticated,TResult? Function( bool isRateLimited)?  registered,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case AuthIdle() when idle != null:
return idle();case AuthSubmitting() when submitting != null:
return submitting();case AuthAuthenticated() when authenticated != null:
return authenticated(_that.session);case AuthRegistered() when registered != null:
return registered(_that.isRateLimited);case AuthFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AuthIdle extends AuthState {
  const AuthIdle(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthState.idle()';
}


}




/// @nodoc


class AuthSubmitting extends AuthState {
  const AuthSubmitting(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSubmitting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthState.submitting()';
}


}




/// @nodoc


class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.session): super._();
  

 final  Session session;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthAuthenticatedCopyWith<AuthAuthenticated> get copyWith => _$AuthAuthenticatedCopyWithImpl<AuthAuthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthAuthenticated&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode {
    return Object.hash(runtimeType,session);
}

@override
String toString() {
    return 'AuthState.authenticated(session: $session)';
}


}

/// @nodoc
abstract mixin class $AuthAuthenticatedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory $AuthAuthenticatedCopyWith(AuthAuthenticated value, $Res Function(AuthAuthenticated) _then) = _$AuthAuthenticatedCopyWithImpl;
@useResult
$Res call({
 Session session
});


$SessionCopyWith<$Res> get session;

}
/// @nodoc
class _$AuthAuthenticatedCopyWithImpl<$Res>
    implements $AuthAuthenticatedCopyWith<$Res> {
  _$AuthAuthenticatedCopyWithImpl(this._self, this._then);

  final AuthAuthenticated _self;
  final $Res Function(AuthAuthenticated) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(AuthAuthenticated(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as Session,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCopyWith<$Res> get session {
  
  return $SessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

/// @nodoc


class AuthRegistered extends AuthState {
  const AuthRegistered({this.isRateLimited = false}): super._();
  

@JsonKey() final  bool isRateLimited;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthRegisteredCopyWith<AuthRegistered> get copyWith => _$AuthRegisteredCopyWithImpl<AuthRegistered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthRegistered&&(identical(other.isRateLimited, isRateLimited) || other.isRateLimited == isRateLimited));
}


@override
int get hashCode {
    return Object.hash(runtimeType,isRateLimited);
}

@override
String toString() {
    return 'AuthState.registered(isRateLimited: $isRateLimited)';
}


}

/// @nodoc
abstract mixin class $AuthRegisteredCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory $AuthRegisteredCopyWith(AuthRegistered value, $Res Function(AuthRegistered) _then) = _$AuthRegisteredCopyWithImpl;
@useResult
$Res call({
 bool isRateLimited
});




}
/// @nodoc
class _$AuthRegisteredCopyWithImpl<$Res>
    implements $AuthRegisteredCopyWith<$Res> {
  _$AuthRegisteredCopyWithImpl(this._self, this._then);

  final AuthRegistered _self;
  final $Res Function(AuthRegistered) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isRateLimited = null,}) {
  return _then(AuthRegistered(
isRateLimited: null == isRateLimited ? _self.isRateLimited : isRateLimited // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AuthFailed extends AuthState {
  const AuthFailed(this.failure): super._();
  

 final  Failure failure;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthFailedCopyWith<AuthFailed> get copyWith => _$AuthFailedCopyWithImpl<AuthFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AuthState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AuthFailedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory $AuthFailedCopyWith(AuthFailed value, $Res Function(AuthFailed) _then) = _$AuthFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AuthFailedCopyWithImpl<$Res>
    implements $AuthFailedCopyWith<$Res> {
  _$AuthFailedCopyWithImpl(this._self, this._then);

  final AuthFailed _self;
  final $Res Function(AuthFailed) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AuthFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
