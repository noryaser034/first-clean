// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutState {

 String get couponCode; CouponStage get couponStage; CheckoutStatus get status; bool get agreedToDynamicPricing;
/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutStateCopyWith<CheckoutState> get copyWith => _$CheckoutStateCopyWithImpl<CheckoutState>(this as CheckoutState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckoutState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutState&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&(identical(other.couponStage, _this.couponStage) || other.couponStage == _this.couponStage)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.agreedToDynamicPricing, _this.agreedToDynamicPricing) || other.agreedToDynamicPricing == _this.agreedToDynamicPricing));
}


@override
int get hashCode {
  final _this = this as CheckoutState;
  return Object.hash(runtimeType,_this.couponCode,_this.couponStage,_this.status,_this.agreedToDynamicPricing);
}

@override
String toString() {
  final _this = this as CheckoutState;
  return 'CheckoutState(couponCode: ${_this.couponCode}, couponStage: ${_this.couponStage}, status: ${_this.status}, agreedToDynamicPricing: ${_this.agreedToDynamicPricing})';
}


}

/// @nodoc
abstract mixin class $CheckoutStateCopyWith<$Res>  {
  factory $CheckoutStateCopyWith(CheckoutState value, $Res Function(CheckoutState) _then) = _$CheckoutStateCopyWithImpl;
@useResult
$Res call({
 String couponCode, CouponStage couponStage, CheckoutStatus status, bool agreedToDynamicPricing
});


$CheckoutStatusCopyWith<$Res> get status;

}
/// @nodoc
class _$CheckoutStateCopyWithImpl<$Res>
    implements $CheckoutStateCopyWith<$Res> {
  _$CheckoutStateCopyWithImpl(this._self, this._then);

  final CheckoutState _self;
  final $Res Function(CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? couponCode = null,Object? couponStage = null,Object? status = null,Object? agreedToDynamicPricing = null,}) {
  return _then(CheckoutState(
couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,couponStage: null == couponStage ? _self.couponStage : couponStage // ignore: cast_nullable_to_non_nullable
as CouponStage,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CheckoutStatus,agreedToDynamicPricing: null == agreedToDynamicPricing ? _self.agreedToDynamicPricing : agreedToDynamicPricing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutStatusCopyWith<$Res> get status {
  
  return $CheckoutStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [CheckoutState].
extension CheckoutStatePatterns on CheckoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckoutState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckoutState value)  $default,){
final _that = this;
switch (_that) {
case _CheckoutState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckoutState value)?  $default,){
final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String couponCode,  CouponStage couponStage,  CheckoutStatus status,  bool agreedToDynamicPricing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.couponCode,_that.couponStage,_that.status,_that.agreedToDynamicPricing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String couponCode,  CouponStage couponStage,  CheckoutStatus status,  bool agreedToDynamicPricing)  $default,) {final _that = this;
switch (_that) {
case _CheckoutState():
return $default(_that.couponCode,_that.couponStage,_that.status,_that.agreedToDynamicPricing);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String couponCode,  CouponStage couponStage,  CheckoutStatus status,  bool agreedToDynamicPricing)?  $default,) {final _that = this;
switch (_that) {
case _CheckoutState() when $default != null:
return $default(_that.couponCode,_that.couponStage,_that.status,_that.agreedToDynamicPricing);case _:
  return null;

}
}

}

/// @nodoc


class _CheckoutState extends CheckoutState {
  const _CheckoutState({this.couponCode = '', this.couponStage = CouponStage.editing, this.status = const CheckoutStatus.idle(), this.agreedToDynamicPricing = false}): super._();
  

@override@JsonKey() final  String couponCode;
@override@JsonKey() final  CouponStage couponStage;
@override@JsonKey() final  CheckoutStatus status;
@override@JsonKey() final  bool agreedToDynamicPricing;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckoutStateCopyWith<_CheckoutState> get copyWith => __$CheckoutStateCopyWithImpl<_CheckoutState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckoutState&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&(identical(other.couponStage, couponStage) || other.couponStage == couponStage)&&(identical(other.status, status) || other.status == status)&&(identical(other.agreedToDynamicPricing, agreedToDynamicPricing) || other.agreedToDynamicPricing == agreedToDynamicPricing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,couponCode,couponStage,status,agreedToDynamicPricing);
}

@override
String toString() {
    return 'CheckoutState(couponCode: $couponCode, couponStage: $couponStage, status: $status, agreedToDynamicPricing: $agreedToDynamicPricing)';
}


}

/// @nodoc
abstract mixin class _$CheckoutStateCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$CheckoutStateCopyWith(_CheckoutState value, $Res Function(_CheckoutState) _then) = __$CheckoutStateCopyWithImpl;
@override @useResult
$Res call({
 String couponCode, CouponStage couponStage, CheckoutStatus status, bool agreedToDynamicPricing
});


@override $CheckoutStatusCopyWith<$Res> get status;

}
/// @nodoc
class __$CheckoutStateCopyWithImpl<$Res>
    implements _$CheckoutStateCopyWith<$Res> {
  __$CheckoutStateCopyWithImpl(this._self, this._then);

  final _CheckoutState _self;
  final $Res Function(_CheckoutState) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? couponCode = null,Object? couponStage = null,Object? status = null,Object? agreedToDynamicPricing = null,}) {
  return _then(_CheckoutState(
couponCode: null == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String,couponStage: null == couponStage ? _self.couponStage : couponStage // ignore: cast_nullable_to_non_nullable
as CouponStage,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CheckoutStatus,agreedToDynamicPricing: null == agreedToDynamicPricing ? _self.agreedToDynamicPricing : agreedToDynamicPricing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckoutStatusCopyWith<$Res> get status {
  
  return $CheckoutStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
