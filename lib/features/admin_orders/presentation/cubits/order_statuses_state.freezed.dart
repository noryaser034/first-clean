// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_statuses_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrderStatusesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatusesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderStatusesState()';
}


}

/// @nodoc
class $OrderStatusesStateCopyWith<$Res>  {
$OrderStatusesStateCopyWith(OrderStatusesState _, $Res Function(OrderStatusesState) __);
}


/// Adds pattern-matching-related methods to [OrderStatusesState].
extension OrderStatusesStatePatterns on OrderStatusesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OrderStatusesIdle value)?  idle,TResult Function( OrderStatusesLoading value)?  loading,TResult Function( OrderStatusesLoaded value)?  loaded,TResult Function( OrderStatusesFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OrderStatusesIdle() when idle != null:
return idle(_that);case OrderStatusesLoading() when loading != null:
return loading(_that);case OrderStatusesLoaded() when loaded != null:
return loaded(_that);case OrderStatusesFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OrderStatusesIdle value)  idle,required TResult Function( OrderStatusesLoading value)  loading,required TResult Function( OrderStatusesLoaded value)  loaded,required TResult Function( OrderStatusesFailed value)  failed,}){
final _that = this;
switch (_that) {
case OrderStatusesIdle():
return idle(_that);case OrderStatusesLoading():
return loading(_that);case OrderStatusesLoaded():
return loaded(_that);case OrderStatusesFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OrderStatusesIdle value)?  idle,TResult? Function( OrderStatusesLoading value)?  loading,TResult? Function( OrderStatusesLoaded value)?  loaded,TResult? Function( OrderStatusesFailed value)?  failed,}){
final _that = this;
switch (_that) {
case OrderStatusesIdle() when idle != null:
return idle(_that);case OrderStatusesLoading() when loading != null:
return loading(_that);case OrderStatusesLoaded() when loaded != null:
return loaded(_that);case OrderStatusesFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  loading,TResult Function( List<OrderStatus> statuses)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OrderStatusesIdle() when idle != null:
return idle();case OrderStatusesLoading() when loading != null:
return loading();case OrderStatusesLoaded() when loaded != null:
return loaded(_that.statuses);case OrderStatusesFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  loading,required TResult Function( List<OrderStatus> statuses)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case OrderStatusesIdle():
return idle();case OrderStatusesLoading():
return loading();case OrderStatusesLoaded():
return loaded(_that.statuses);case OrderStatusesFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  loading,TResult? Function( List<OrderStatus> statuses)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case OrderStatusesIdle() when idle != null:
return idle();case OrderStatusesLoading() when loading != null:
return loading();case OrderStatusesLoaded() when loaded != null:
return loaded(_that.statuses);case OrderStatusesFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class OrderStatusesIdle extends OrderStatusesState {
  const OrderStatusesIdle(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatusesIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderStatusesState.idle()';
}


}




/// @nodoc


class OrderStatusesLoading extends OrderStatusesState {
  const OrderStatusesLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatusesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OrderStatusesState.loading()';
}


}




/// @nodoc


class OrderStatusesLoaded extends OrderStatusesState {
  const OrderStatusesLoaded( List<OrderStatus> statuses): _statuses = statuses,super._();
  

 final  List<OrderStatus> _statuses;
 List<OrderStatus> get statuses {
  if (_statuses is EqualUnmodifiableListView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_statuses);
}


/// Create a copy of OrderStatusesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderStatusesLoadedCopyWith<OrderStatusesLoaded> get copyWith => _$OrderStatusesLoadedCopyWithImpl<OrderStatusesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatusesLoaded&&const DeepCollectionEquality().equals(other.statuses, _statuses));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_statuses));
}

@override
String toString() {
    return 'OrderStatusesState.loaded(statuses: $statuses)';
}


}

/// @nodoc
abstract mixin class $OrderStatusesLoadedCopyWith<$Res> implements $OrderStatusesStateCopyWith<$Res> {
  factory $OrderStatusesLoadedCopyWith(OrderStatusesLoaded value, $Res Function(OrderStatusesLoaded) _then) = _$OrderStatusesLoadedCopyWithImpl;
@useResult
$Res call({
 List<OrderStatus> statuses
});




}
/// @nodoc
class _$OrderStatusesLoadedCopyWithImpl<$Res>
    implements $OrderStatusesLoadedCopyWith<$Res> {
  _$OrderStatusesLoadedCopyWithImpl(this._self, this._then);

  final OrderStatusesLoaded _self;
  final $Res Function(OrderStatusesLoaded) _then;

/// Create a copy of OrderStatusesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statuses = null,}) {
  return _then(OrderStatusesLoaded(
null == statuses ? _self._statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,
  ));
}


}

/// @nodoc


class OrderStatusesFailed extends OrderStatusesState {
  const OrderStatusesFailed(this.failure): super._();
  

 final  Failure failure;

/// Create a copy of OrderStatusesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderStatusesFailedCopyWith<OrderStatusesFailed> get copyWith => _$OrderStatusesFailedCopyWithImpl<OrderStatusesFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatusesFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'OrderStatusesState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OrderStatusesFailedCopyWith<$Res> implements $OrderStatusesStateCopyWith<$Res> {
  factory $OrderStatusesFailedCopyWith(OrderStatusesFailed value, $Res Function(OrderStatusesFailed) _then) = _$OrderStatusesFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$OrderStatusesFailedCopyWithImpl<$Res>
    implements $OrderStatusesFailedCopyWith<$Res> {
  _$OrderStatusesFailedCopyWithImpl(this._self, this._then);

  final OrderStatusesFailed _self;
  final $Res Function(OrderStatusesFailed) _then;

/// Create a copy of OrderStatusesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(OrderStatusesFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of OrderStatusesState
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
