// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orders_filter_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OrdersFilterState {

 OrderSource get source; String get query; bool get isSearching; int? get statusId;
/// Create a copy of OrdersFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrdersFilterStateCopyWith<OrdersFilterState> get copyWith => _$OrdersFilterStateCopyWithImpl<OrdersFilterState>(this as OrdersFilterState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OrdersFilterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrdersFilterState&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.isSearching, _this.isSearching) || other.isSearching == _this.isSearching)&&(identical(other.statusId, _this.statusId) || other.statusId == _this.statusId));
}


@override
int get hashCode {
  final _this = this as OrdersFilterState;
  return Object.hash(runtimeType,_this.source,_this.query,_this.isSearching,_this.statusId);
}

@override
String toString() {
  final _this = this as OrdersFilterState;
  return 'OrdersFilterState(source: ${_this.source}, query: ${_this.query}, isSearching: ${_this.isSearching}, statusId: ${_this.statusId})';
}


}

/// @nodoc
abstract mixin class $OrdersFilterStateCopyWith<$Res>  {
  factory $OrdersFilterStateCopyWith(OrdersFilterState value, $Res Function(OrdersFilterState) _then) = _$OrdersFilterStateCopyWithImpl;
@useResult
$Res call({
 OrderSource source, String query, bool isSearching, int? statusId
});




}
/// @nodoc
class _$OrdersFilterStateCopyWithImpl<$Res>
    implements $OrdersFilterStateCopyWith<$Res> {
  _$OrdersFilterStateCopyWithImpl(this._self, this._then);

  final OrdersFilterState _self;
  final $Res Function(OrdersFilterState) _then;

/// Create a copy of OrdersFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? query = null,Object? isSearching = null,Object? statusId = freezed,}) {
  return _then(OrdersFilterState(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as OrderSource,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,isSearching: null == isSearching ? _self.isSearching : isSearching // ignore: cast_nullable_to_non_nullable
as bool,statusId: freezed == statusId ? _self.statusId : statusId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrdersFilterState].
extension OrdersFilterStatePatterns on OrdersFilterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrdersFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrdersFilterState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrdersFilterState value)  $default,){
final _that = this;
switch (_that) {
case _OrdersFilterState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrdersFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _OrdersFilterState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OrderSource source,  String query,  bool isSearching,  int? statusId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrdersFilterState() when $default != null:
return $default(_that.source,_that.query,_that.isSearching,_that.statusId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OrderSource source,  String query,  bool isSearching,  int? statusId)  $default,) {final _that = this;
switch (_that) {
case _OrdersFilterState():
return $default(_that.source,_that.query,_that.isSearching,_that.statusId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OrderSource source,  String query,  bool isSearching,  int? statusId)?  $default,) {final _that = this;
switch (_that) {
case _OrdersFilterState() when $default != null:
return $default(_that.source,_that.query,_that.isSearching,_that.statusId);case _:
  return null;

}
}

}

/// @nodoc


class _OrdersFilterState extends OrdersFilterState {
  const _OrdersFilterState({this.source = OrderSource.all, this.query = '', this.isSearching = false, this.statusId}): super._();
  

@override@JsonKey() final  OrderSource source;
@override@JsonKey() final  String query;
@override@JsonKey() final  bool isSearching;
@override final  int? statusId;

/// Create a copy of OrdersFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrdersFilterStateCopyWith<_OrdersFilterState> get copyWith => __$OrdersFilterStateCopyWithImpl<_OrdersFilterState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrdersFilterState&&(identical(other.source, source) || other.source == source)&&(identical(other.query, query) || other.query == query)&&(identical(other.isSearching, isSearching) || other.isSearching == isSearching)&&(identical(other.statusId, statusId) || other.statusId == statusId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,query,isSearching,statusId);
}

@override
String toString() {
    return 'OrdersFilterState(source: $source, query: $query, isSearching: $isSearching, statusId: $statusId)';
}


}

/// @nodoc
abstract mixin class _$OrdersFilterStateCopyWith<$Res> implements $OrdersFilterStateCopyWith<$Res> {
  factory _$OrdersFilterStateCopyWith(_OrdersFilterState value, $Res Function(_OrdersFilterState) _then) = __$OrdersFilterStateCopyWithImpl;
@override @useResult
$Res call({
 OrderSource source, String query, bool isSearching, int? statusId
});




}
/// @nodoc
class __$OrdersFilterStateCopyWithImpl<$Res>
    implements _$OrdersFilterStateCopyWith<$Res> {
  __$OrdersFilterStateCopyWithImpl(this._self, this._then);

  final _OrdersFilterState _self;
  final $Res Function(_OrdersFilterState) _then;

/// Create a copy of OrdersFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? query = null,Object? isSearching = null,Object? statusId = freezed,}) {
  return _then(_OrdersFilterState(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as OrderSource,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,isSearching: null == isSearching ? _self.isSearching : isSearching // ignore: cast_nullable_to_non_nullable
as bool,statusId: freezed == statusId ? _self.statusId : statusId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
