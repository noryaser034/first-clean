// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stored_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoredSession {

 String get accessToken; String get login; String? get refreshToken; String? get lastName; String? get email;
/// Create a copy of StoredSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoredSessionCopyWith<StoredSession> get copyWith => _$StoredSessionCopyWithImpl<StoredSession>(this as StoredSession, _$identity);

  /// Serializes this StoredSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoredSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoredSession&&(identical(other.accessToken, _this.accessToken) || other.accessToken == _this.accessToken)&&(identical(other.login, _this.login) || other.login == _this.login)&&(identical(other.refreshToken, _this.refreshToken) || other.refreshToken == _this.refreshToken)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.email, _this.email) || other.email == _this.email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoredSession;
  return Object.hash(runtimeType,_this.accessToken,_this.login,_this.refreshToken,_this.lastName,_this.email);
}



}

/// @nodoc
abstract mixin class $StoredSessionCopyWith<$Res>  {
  factory $StoredSessionCopyWith(StoredSession value, $Res Function(StoredSession) _then) = _$StoredSessionCopyWithImpl;
@useResult
$Res call({
 String accessToken, String login, String? refreshToken, String? lastName, String? email
});




}
/// @nodoc
class _$StoredSessionCopyWithImpl<$Res>
    implements $StoredSessionCopyWith<$Res> {
  _$StoredSessionCopyWithImpl(this._self, this._then);

  final StoredSession _self;
  final $Res Function(StoredSession) _then;

/// Create a copy of StoredSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? login = null,Object? refreshToken = freezed,Object? lastName = freezed,Object? email = freezed,}) {
  return _then(StoredSession(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,login: null == login ? _self.login : login // ignore: cast_nullable_to_non_nullable
as String,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StoredSession].
extension StoredSessionPatterns on StoredSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoredSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoredSession() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoredSession value)  $default,){
final _that = this;
switch (_that) {
case _StoredSession():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoredSession value)?  $default,){
final _that = this;
switch (_that) {
case _StoredSession() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String accessToken,  String login,  String? refreshToken,  String? lastName,  String? email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoredSession() when $default != null:
return $default(_that.accessToken,_that.login,_that.refreshToken,_that.lastName,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String accessToken,  String login,  String? refreshToken,  String? lastName,  String? email)  $default,) {final _that = this;
switch (_that) {
case _StoredSession():
return $default(_that.accessToken,_that.login,_that.refreshToken,_that.lastName,_that.email);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String accessToken,  String login,  String? refreshToken,  String? lastName,  String? email)?  $default,) {final _that = this;
switch (_that) {
case _StoredSession() when $default != null:
return $default(_that.accessToken,_that.login,_that.refreshToken,_that.lastName,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoredSession implements StoredSession {
  const _StoredSession({required this.accessToken, required this.login, this.refreshToken, this.lastName, this.email});
  factory _StoredSession.fromJson(Map<String, dynamic> json) => _$StoredSessionFromJson(json);

@override final  String accessToken;
@override final  String login;
@override final  String? refreshToken;
@override final  String? lastName;
@override final  String? email;

/// Create a copy of StoredSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoredSessionCopyWith<_StoredSession> get copyWith => __$StoredSessionCopyWithImpl<_StoredSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoredSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoredSession&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.login, login) || other.login == login)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,accessToken,login,refreshToken,lastName,email);
}



}

/// @nodoc
abstract mixin class _$StoredSessionCopyWith<$Res> implements $StoredSessionCopyWith<$Res> {
  factory _$StoredSessionCopyWith(_StoredSession value, $Res Function(_StoredSession) _then) = __$StoredSessionCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String login, String? refreshToken, String? lastName, String? email
});




}
/// @nodoc
class __$StoredSessionCopyWithImpl<$Res>
    implements _$StoredSessionCopyWith<$Res> {
  __$StoredSessionCopyWithImpl(this._self, this._then);

  final _StoredSession _self;
  final $Res Function(_StoredSession) _then;

/// Create a copy of StoredSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? login = null,Object? refreshToken = freezed,Object? lastName = freezed,Object? email = freezed,}) {
  return _then(_StoredSession(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,login: null == login ? _self.login : login // ignore: cast_nullable_to_non_nullable
as String,refreshToken: freezed == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
