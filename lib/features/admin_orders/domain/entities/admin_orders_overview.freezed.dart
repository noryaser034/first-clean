// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_orders_overview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrdersOverview {

 List<AdminOrderSummary> get orders; List<OrderStatus> get statuses;
/// Create a copy of AdminOrdersOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrdersOverviewCopyWith<AdminOrdersOverview> get copyWith => _$AdminOrdersOverviewCopyWithImpl<AdminOrdersOverview>(this as AdminOrdersOverview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminOrdersOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrdersOverview&&const DeepCollectionEquality().equals(other.orders, _this.orders)&&const DeepCollectionEquality().equals(other.statuses, _this.statuses));
}


@override
int get hashCode {
  final _this = this as AdminOrdersOverview;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.orders),const DeepCollectionEquality().hash(_this.statuses));
}

@override
String toString() {
  final _this = this as AdminOrdersOverview;
  return 'AdminOrdersOverview(orders: ${_this.orders}, statuses: ${_this.statuses})';
}


}

/// @nodoc
abstract mixin class $AdminOrdersOverviewCopyWith<$Res>  {
  factory $AdminOrdersOverviewCopyWith(AdminOrdersOverview value, $Res Function(AdminOrdersOverview) _then) = _$AdminOrdersOverviewCopyWithImpl;
@useResult
$Res call({
 List<AdminOrderSummary> orders, List<OrderStatus> statuses
});




}
/// @nodoc
class _$AdminOrdersOverviewCopyWithImpl<$Res>
    implements $AdminOrdersOverviewCopyWith<$Res> {
  _$AdminOrdersOverviewCopyWithImpl(this._self, this._then);

  final AdminOrdersOverview _self;
  final $Res Function(AdminOrdersOverview) _then;

/// Create a copy of AdminOrdersOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orders = null,Object? statuses = null,}) {
  return _then(AdminOrdersOverview(
orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<AdminOrderSummary>,statuses: null == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminOrdersOverview].
extension AdminOrdersOverviewPatterns on AdminOrdersOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrdersOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrdersOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrdersOverview value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrdersOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrdersOverview value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrdersOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<AdminOrderSummary> orders,  List<OrderStatus> statuses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrdersOverview() when $default != null:
return $default(_that.orders,_that.statuses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<AdminOrderSummary> orders,  List<OrderStatus> statuses)  $default,) {final _that = this;
switch (_that) {
case _AdminOrdersOverview():
return $default(_that.orders,_that.statuses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<AdminOrderSummary> orders,  List<OrderStatus> statuses)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrdersOverview() when $default != null:
return $default(_that.orders,_that.statuses);case _:
  return null;

}
}

}

/// @nodoc


class _AdminOrdersOverview implements AdminOrdersOverview {
  const _AdminOrdersOverview({required  List<AdminOrderSummary> orders, required  List<OrderStatus> statuses}): _orders = orders,_statuses = statuses;
  

 final  List<AdminOrderSummary> _orders;
@override List<AdminOrderSummary> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

 final  List<OrderStatus> _statuses;
@override List<OrderStatus> get statuses {
  if (_statuses is EqualUnmodifiableListView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_statuses);
}


/// Create a copy of AdminOrdersOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrdersOverviewCopyWith<_AdminOrdersOverview> get copyWith => __$AdminOrdersOverviewCopyWithImpl<_AdminOrdersOverview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrdersOverview&&const DeepCollectionEquality().equals(other.orders, _orders)&&const DeepCollectionEquality().equals(other.statuses, _statuses));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders),const DeepCollectionEquality().hash(_statuses));
}

@override
String toString() {
    return 'AdminOrdersOverview(orders: $orders, statuses: $statuses)';
}


}

/// @nodoc
abstract mixin class _$AdminOrdersOverviewCopyWith<$Res> implements $AdminOrdersOverviewCopyWith<$Res> {
  factory _$AdminOrdersOverviewCopyWith(_AdminOrdersOverview value, $Res Function(_AdminOrdersOverview) _then) = __$AdminOrdersOverviewCopyWithImpl;
@override @useResult
$Res call({
 List<AdminOrderSummary> orders, List<OrderStatus> statuses
});




}
/// @nodoc
class __$AdminOrdersOverviewCopyWithImpl<$Res>
    implements _$AdminOrdersOverviewCopyWith<$Res> {
  __$AdminOrdersOverviewCopyWithImpl(this._self, this._then);

  final _AdminOrdersOverview _self;
  final $Res Function(_AdminOrdersOverview) _then;

/// Create a copy of AdminOrdersOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orders = null,Object? statuses = null,}) {
  return _then(_AdminOrdersOverview(
orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<AdminOrderSummary>,statuses: null == statuses ? _self._statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,
  ));
}


}

// dart format on
