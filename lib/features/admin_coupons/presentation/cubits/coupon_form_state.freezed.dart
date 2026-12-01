// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CouponFormState {

 DiscountType get type; CouponStatus get status; DateTime? get expiry;
/// Create a copy of CouponFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CouponFormStateCopyWith<CouponFormState> get copyWith => _$CouponFormStateCopyWithImpl<CouponFormState>(this as CouponFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CouponFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponFormState&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expiry, _this.expiry) || other.expiry == _this.expiry));
}


@override
int get hashCode {
  final _this = this as CouponFormState;
  return Object.hash(runtimeType,_this.type,_this.status,_this.expiry);
}

@override
String toString() {
  final _this = this as CouponFormState;
  return 'CouponFormState(type: ${_this.type}, status: ${_this.status}, expiry: ${_this.expiry})';
}


}

/// @nodoc
abstract mixin class $CouponFormStateCopyWith<$Res>  {
  factory $CouponFormStateCopyWith(CouponFormState value, $Res Function(CouponFormState) _then) = _$CouponFormStateCopyWithImpl;
@useResult
$Res call({
 DiscountType type, CouponStatus status, DateTime? expiry
});


$CouponStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$CouponFormStateCopyWithImpl<$Res>
    implements $CouponFormStateCopyWith<$Res> {
  _$CouponFormStateCopyWithImpl(this._self, this._then);

  final CouponFormState _self;
  final $Res Function(CouponFormState) _then;

/// Create a copy of CouponFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? status = null,Object? expiry = freezed,}) {
  return _then(CouponFormState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DiscountType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CouponStatus,expiry: freezed == expiry ? _self.expiry : expiry // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of CouponFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CouponStatusCopyWith<$Res> get status {
  
  return $CouponStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [CouponFormState].
extension CouponFormStatePatterns on CouponFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CouponFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CouponFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CouponFormState value)  $default,){
final _that = this;
switch (_that) {
case _CouponFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CouponFormState value)?  $default,){
final _that = this;
switch (_that) {
case _CouponFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DiscountType type,  CouponStatus status,  DateTime? expiry)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CouponFormState() when $default != null:
return $default(_that.type,_that.status,_that.expiry);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DiscountType type,  CouponStatus status,  DateTime? expiry)  $default,) {final _that = this;
switch (_that) {
case _CouponFormState():
return $default(_that.type,_that.status,_that.expiry);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DiscountType type,  CouponStatus status,  DateTime? expiry)?  $default,) {final _that = this;
switch (_that) {
case _CouponFormState() when $default != null:
return $default(_that.type,_that.status,_that.expiry);case _:
  return null;

}
}

}

/// @nodoc


class _CouponFormState extends CouponFormState {
  const _CouponFormState({this.type = DiscountType.percentage, this.status = const CouponStatus.editing(), this.expiry}): super._();
  

@override@JsonKey() final  DiscountType type;
@override@JsonKey() final  CouponStatus status;
@override final  DateTime? expiry;

/// Create a copy of CouponFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CouponFormStateCopyWith<_CouponFormState> get copyWith => __$CouponFormStateCopyWithImpl<_CouponFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CouponFormState&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.expiry, expiry) || other.expiry == expiry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,status,expiry);
}

@override
String toString() {
    return 'CouponFormState(type: $type, status: $status, expiry: $expiry)';
}


}

/// @nodoc
abstract mixin class _$CouponFormStateCopyWith<$Res> implements $CouponFormStateCopyWith<$Res> {
  factory _$CouponFormStateCopyWith(_CouponFormState value, $Res Function(_CouponFormState) _then) = __$CouponFormStateCopyWithImpl;
@override @useResult
$Res call({
 DiscountType type, CouponStatus status, DateTime? expiry
});


@override $CouponStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$CouponFormStateCopyWithImpl<$Res>
    implements _$CouponFormStateCopyWith<$Res> {
  __$CouponFormStateCopyWithImpl(this._self, this._then);

  final _CouponFormState _self;
  final $Res Function(_CouponFormState) _then;

/// Create a copy of CouponFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? status = null,Object? expiry = freezed,}) {
  return _then(_CouponFormState(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as DiscountType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CouponStatus,expiry: freezed == expiry ? _self.expiry : expiry // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of CouponFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CouponStatusCopyWith<$Res> get status {
  
  return $CouponStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
