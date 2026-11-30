// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CheckoutStatus()';
}


}

/// @nodoc
class $CheckoutStatusCopyWith<$Res>  {
$CheckoutStatusCopyWith(CheckoutStatus _, $Res Function(CheckoutStatus) __);
}


/// Adds pattern-matching-related methods to [CheckoutStatus].
extension CheckoutStatusPatterns on CheckoutStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CheckoutIdle value)?  idle,TResult Function( CheckoutSubmitting value)?  submitting,TResult Function( CheckoutPlaced value)?  placed,TResult Function( CheckoutFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CheckoutIdle() when idle != null:
return idle(_that);case CheckoutSubmitting() when submitting != null:
return submitting(_that);case CheckoutPlaced() when placed != null:
return placed(_that);case CheckoutFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CheckoutIdle value)  idle,required TResult Function( CheckoutSubmitting value)  submitting,required TResult Function( CheckoutPlaced value)  placed,required TResult Function( CheckoutFailed value)  failed,}){
final _that = this;
switch (_that) {
case CheckoutIdle():
return idle(_that);case CheckoutSubmitting():
return submitting(_that);case CheckoutPlaced():
return placed(_that);case CheckoutFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CheckoutIdle value)?  idle,TResult? Function( CheckoutSubmitting value)?  submitting,TResult? Function( CheckoutPlaced value)?  placed,TResult? Function( CheckoutFailed value)?  failed,}){
final _that = this;
switch (_that) {
case CheckoutIdle() when idle != null:
return idle(_that);case CheckoutSubmitting() when submitting != null:
return submitting(_that);case CheckoutPlaced() when placed != null:
return placed(_that);case CheckoutFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  submitting,TResult Function( OrderReceipt receipt)?  placed,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CheckoutIdle() when idle != null:
return idle();case CheckoutSubmitting() when submitting != null:
return submitting();case CheckoutPlaced() when placed != null:
return placed(_that.receipt);case CheckoutFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  submitting,required TResult Function( OrderReceipt receipt)  placed,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case CheckoutIdle():
return idle();case CheckoutSubmitting():
return submitting();case CheckoutPlaced():
return placed(_that.receipt);case CheckoutFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  submitting,TResult? Function( OrderReceipt receipt)?  placed,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case CheckoutIdle() when idle != null:
return idle();case CheckoutSubmitting() when submitting != null:
return submitting();case CheckoutPlaced() when placed != null:
return placed(_that.receipt);case CheckoutFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CheckoutIdle implements CheckoutStatus {
  const CheckoutIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CheckoutStatus.idle()';
}


}




/// @nodoc


class CheckoutSubmitting implements CheckoutStatus {
  const CheckoutSubmitting();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutSubmitting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CheckoutStatus.submitting()';
}


}




/// @nodoc


class CheckoutPlaced implements CheckoutStatus {
  const CheckoutPlaced(this.receipt);
  

 final  OrderReceipt receipt;

/// Create a copy of CheckoutStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutPlacedCopyWith<CheckoutPlaced> get copyWith => _$CheckoutPlacedCopyWithImpl<CheckoutPlaced>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutPlaced&&(identical(other.receipt, receipt) || other.receipt == receipt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,receipt);
}

@override
String toString() {
    return 'CheckoutStatus.placed(receipt: $receipt)';
}


}

/// @nodoc
abstract mixin class $CheckoutPlacedCopyWith<$Res> implements $CheckoutStatusCopyWith<$Res> {
  factory $CheckoutPlacedCopyWith(CheckoutPlaced value, $Res Function(CheckoutPlaced) _then) = _$CheckoutPlacedCopyWithImpl;
@useResult
$Res call({
 OrderReceipt receipt
});


$OrderReceiptCopyWith<$Res> get receipt;

}
/// @nodoc
class _$CheckoutPlacedCopyWithImpl<$Res>
    implements $CheckoutPlacedCopyWith<$Res> {
  _$CheckoutPlacedCopyWithImpl(this._self, this._then);

  final CheckoutPlaced _self;
  final $Res Function(CheckoutPlaced) _then;

/// Create a copy of CheckoutStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? receipt = null,}) {
  return _then(CheckoutPlaced(
null == receipt ? _self.receipt : receipt // ignore: cast_nullable_to_non_nullable
as OrderReceipt,
  ));
}

/// Create a copy of CheckoutStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderReceiptCopyWith<$Res> get receipt {
  
  return $OrderReceiptCopyWith<$Res>(_self.receipt, (value) {
    return _then(_self.copyWith(receipt: value));
  });
}
}

/// @nodoc


class CheckoutFailed implements CheckoutStatus {
  const CheckoutFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of CheckoutStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckoutFailedCopyWith<CheckoutFailed> get copyWith => _$CheckoutFailedCopyWithImpl<CheckoutFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CheckoutStatus.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CheckoutFailedCopyWith<$Res> implements $CheckoutStatusCopyWith<$Res> {
  factory $CheckoutFailedCopyWith(CheckoutFailed value, $Res Function(CheckoutFailed) _then) = _$CheckoutFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CheckoutFailedCopyWithImpl<$Res>
    implements $CheckoutFailedCopyWith<$Res> {
  _$CheckoutFailedCopyWithImpl(this._self, this._then);

  final CheckoutFailed _self;
  final $Res Function(CheckoutFailed) _then;

/// Create a copy of CheckoutStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CheckoutFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CheckoutStatus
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
