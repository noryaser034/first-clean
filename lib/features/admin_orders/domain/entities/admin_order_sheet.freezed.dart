// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_sheet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrderSheet {

 AdminOrderDetails get details; List<OrderStatus> get itemStatuses; Set<int> get dynamicItemIds;
/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderSheetCopyWith<AdminOrderSheet> get copyWith => _$AdminOrderSheetCopyWithImpl<AdminOrderSheet>(this as AdminOrderSheet, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminOrderSheet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderSheet&&(identical(other.details, _this.details) || other.details == _this.details)&&const DeepCollectionEquality().equals(other.itemStatuses, _this.itemStatuses)&&const DeepCollectionEquality().equals(other.dynamicItemIds, _this.dynamicItemIds));
}


@override
int get hashCode {
  final _this = this as AdminOrderSheet;
  return Object.hash(runtimeType,_this.details,const DeepCollectionEquality().hash(_this.itemStatuses),const DeepCollectionEquality().hash(_this.dynamicItemIds));
}

@override
String toString() {
  final _this = this as AdminOrderSheet;
  return 'AdminOrderSheet(details: ${_this.details}, itemStatuses: ${_this.itemStatuses}, dynamicItemIds: ${_this.dynamicItemIds})';
}


}

/// @nodoc
abstract mixin class $AdminOrderSheetCopyWith<$Res>  {
  factory $AdminOrderSheetCopyWith(AdminOrderSheet value, $Res Function(AdminOrderSheet) _then) = _$AdminOrderSheetCopyWithImpl;
@useResult
$Res call({
 AdminOrderDetails details, List<OrderStatus> itemStatuses, Set<int> dynamicItemIds
});


$AdminOrderDetailsCopyWith<$Res> get details;

}
/// @nodoc
class _$AdminOrderSheetCopyWithImpl<$Res>
    implements $AdminOrderSheetCopyWith<$Res> {
  _$AdminOrderSheetCopyWithImpl(this._self, this._then);

  final AdminOrderSheet _self;
  final $Res Function(AdminOrderSheet) _then;

/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? details = null,Object? itemStatuses = null,Object? dynamicItemIds = null,}) {
  return _then(AdminOrderSheet(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as AdminOrderDetails,itemStatuses: null == itemStatuses ? _self.itemStatuses : itemStatuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,dynamicItemIds: null == dynamicItemIds ? _self.dynamicItemIds : dynamicItemIds // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}
/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminOrderDetailsCopyWith<$Res> get details {
  
  return $AdminOrderDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdminOrderSheet].
extension AdminOrderSheetPatterns on AdminOrderSheet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminOrderSheet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminOrderSheet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminOrderSheet value)  $default,){
final _that = this;
switch (_that) {
case _AdminOrderSheet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminOrderSheet value)?  $default,){
final _that = this;
switch (_that) {
case _AdminOrderSheet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AdminOrderDetails details,  List<OrderStatus> itemStatuses,  Set<int> dynamicItemIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminOrderSheet() when $default != null:
return $default(_that.details,_that.itemStatuses,_that.dynamicItemIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AdminOrderDetails details,  List<OrderStatus> itemStatuses,  Set<int> dynamicItemIds)  $default,) {final _that = this;
switch (_that) {
case _AdminOrderSheet():
return $default(_that.details,_that.itemStatuses,_that.dynamicItemIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AdminOrderDetails details,  List<OrderStatus> itemStatuses,  Set<int> dynamicItemIds)?  $default,) {final _that = this;
switch (_that) {
case _AdminOrderSheet() when $default != null:
return $default(_that.details,_that.itemStatuses,_that.dynamicItemIds);case _:
  return null;

}
}

}

/// @nodoc


class _AdminOrderSheet implements AdminOrderSheet {
  const _AdminOrderSheet({required this.details, required  List<OrderStatus> itemStatuses,  Set<int> dynamicItemIds = const <int>{}}): _itemStatuses = itemStatuses,_dynamicItemIds = dynamicItemIds;
  

@override final  AdminOrderDetails details;
 final  List<OrderStatus> _itemStatuses;
@override List<OrderStatus> get itemStatuses {
  if (_itemStatuses is EqualUnmodifiableListView) return _itemStatuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_itemStatuses);
}

 final  Set<int> _dynamicItemIds;
@override@JsonKey() Set<int> get dynamicItemIds {
  if (_dynamicItemIds is EqualUnmodifiableSetView) return _dynamicItemIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_dynamicItemIds);
}


/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminOrderSheetCopyWith<_AdminOrderSheet> get copyWith => __$AdminOrderSheetCopyWithImpl<_AdminOrderSheet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminOrderSheet&&(identical(other.details, details) || other.details == details)&&const DeepCollectionEquality().equals(other.itemStatuses, _itemStatuses)&&const DeepCollectionEquality().equals(other.dynamicItemIds, _dynamicItemIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,details,const DeepCollectionEquality().hash(_itemStatuses),const DeepCollectionEquality().hash(_dynamicItemIds));
}

@override
String toString() {
    return 'AdminOrderSheet(details: $details, itemStatuses: $itemStatuses, dynamicItemIds: $dynamicItemIds)';
}


}

/// @nodoc
abstract mixin class _$AdminOrderSheetCopyWith<$Res> implements $AdminOrderSheetCopyWith<$Res> {
  factory _$AdminOrderSheetCopyWith(_AdminOrderSheet value, $Res Function(_AdminOrderSheet) _then) = __$AdminOrderSheetCopyWithImpl;
@override @useResult
$Res call({
 AdminOrderDetails details, List<OrderStatus> itemStatuses, Set<int> dynamicItemIds
});


@override $AdminOrderDetailsCopyWith<$Res> get details;

}
/// @nodoc
class __$AdminOrderSheetCopyWithImpl<$Res>
    implements _$AdminOrderSheetCopyWith<$Res> {
  __$AdminOrderSheetCopyWithImpl(this._self, this._then);

  final _AdminOrderSheet _self;
  final $Res Function(_AdminOrderSheet) _then;

/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? details = null,Object? itemStatuses = null,Object? dynamicItemIds = null,}) {
  return _then(_AdminOrderSheet(
details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as AdminOrderDetails,itemStatuses: null == itemStatuses ? _self._itemStatuses : itemStatuses // ignore: cast_nullable_to_non_nullable
as List<OrderStatus>,dynamicItemIds: null == dynamicItemIds ? _self._dynamicItemIds : dynamicItemIds // ignore: cast_nullable_to_non_nullable
as Set<int>,
  ));
}

/// Create a copy of AdminOrderSheet
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminOrderDetailsCopyWith<$Res> get details {
  
  return $AdminOrderDetailsCopyWith<$Res>(_self.details, (value) {
    return _then(_self.copyWith(details: value));
  });
}
}

// dart format on
