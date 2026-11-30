// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderDetailsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderDetailsState()';
}


}

/// @nodoc
class $OrderDetailsStateCopyWith<$Res>  {
$OrderDetailsStateCopyWith(OrderDetailsState _, $Res Function(OrderDetailsState) __);
}


/// Adds pattern-matching-related methods to [OrderDetailsState].
extension OrderDetailsStatePatterns on OrderDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderDetailsLoading value)?  loading,TResult Function( OrderDetailsLoaded value)?  loaded,TResult Function( OrderDetailsFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderDetailsLoading() when loading != null:
return loading(_that);case OrderDetailsLoaded() when loaded != null:
return loaded(_that);case OrderDetailsFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderDetailsLoading value)  loading,required TResult Function( OrderDetailsLoaded value)  loaded,required TResult Function( OrderDetailsFailed value)  failed,}){
final _that = this;
switch (_that) {
case OrderDetailsLoading():
return loading(_that);case OrderDetailsLoaded():
return loaded(_that);case OrderDetailsFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderDetailsLoading value)?  loading,TResult? Function( OrderDetailsLoaded value)?  loaded,TResult? Function( OrderDetailsFailed value)?  failed,}){
final _that = this;
switch (_that) {
case OrderDetailsLoading() when loading != null:
return loading(_that);case OrderDetailsLoaded() when loaded != null:
return loaded(_that);case OrderDetailsFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( OrderDetails details)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderDetailsLoading() when loading != null:
return loading();case OrderDetailsLoaded() when loaded != null:
return loaded(_that.details);case OrderDetailsFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( OrderDetails details)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case OrderDetailsLoading():
return loading();case OrderDetailsLoaded():
return loaded(_that.details);case OrderDetailsFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( OrderDetails details)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case OrderDetailsLoading() when loading != null:
return loading();case OrderDetailsLoaded() when loaded != null:
return loaded(_that.details);case OrderDetailsFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class OrderDetailsLoading implements OrderDetailsState {
  const OrderDetailsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderDetailsState.loading()';
}


}




/// @nodoc


class OrderDetailsLoaded implements OrderDetailsState {
  const OrderDetailsLoaded(this.details);
  

 final  OrderDetails details;

/// Create a copy of OrderDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailsLoadedCopyWith<OrderDetailsLoaded> get copyWith => _$OrderDetailsLoadedCopyWithImpl<OrderDetailsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailsLoaded&&(identical(other.details, details) || other.details == details));
}


@override
int get hashCode {
    return Object.hash(runtimeType,details);
}

@override
String toString() {
    return 'OrderDetailsState.loaded(details: $details)';
}


}

/// @nodoc
abstract mixin class $OrderDetailsLoadedCopyWith<$Res> implements $OrderDetailsStateCopyWith<$Res> {
  factory $OrderDetailsLoadedCopyWith(OrderDetailsLoaded value, $Res Function(OrderDetailsLoaded) _then) = _$OrderDetailsLoadedCopyWithImpl;
@useResult
$Res call({
 OrderDetails details
});


$OrderDetailsCopyWith<$Res> get details;

}
/// @nodoc
class _$OrderDetailsLoadedCopyWithImpl<$Res>
    implements $OrderDetailsLoadedCopyWith<$Res> {
  _$OrderDetailsLoadedCopyWithImpl(this._self, this._then);

  final OrderDetailsLoaded _self;
  final $Res Function(OrderDetailsLoaded) _then;

/// Create a copy of OrderDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? details = null,}) {
  return _then(OrderDetailsLoaded(
null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as OrderDetails,
  ));
}

/// Create a copy of OrderDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OrderDetailsCopyWith<$Res> get details {
  
  return $OrderDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}
}

/// @nodoc


class OrderDetailsFailed implements OrderDetailsState {
  const OrderDetailsFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of OrderDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderDetailsFailedCopyWith<OrderDetailsFailed> get copyWith => _$OrderDetailsFailedCopyWithImpl<OrderDetailsFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderDetailsFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'OrderDetailsState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OrderDetailsFailedCopyWith<$Res> implements $OrderDetailsStateCopyWith<$Res> {
  factory $OrderDetailsFailedCopyWith(OrderDetailsFailed value, $Res Function(OrderDetailsFailed) _then) = _$OrderDetailsFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$OrderDetailsFailedCopyWithImpl<$Res>
    implements $OrderDetailsFailedCopyWith<$Res> {
  _$OrderDetailsFailedCopyWithImpl(this._self, this._then);

  final OrderDetailsFailed _self;
  final $Res Function(OrderDetailsFailed) _then;

/// Create a copy of OrderDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(OrderDetailsFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of OrderDetailsState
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
