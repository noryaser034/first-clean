// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_selection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ItemSelectionState {

 Item get item; ItemService get service; int get quantity;
/// Create a copy of ItemSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemSelectionStateCopyWith<ItemSelectionState> get copyWith => _$ItemSelectionStateCopyWithImpl<ItemSelectionState>(this as ItemSelectionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ItemSelectionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemSelectionState&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.service, _this.service) || other.service == _this.service)&&(identical(other.quantity, _this.quantity) || other.quantity == _this.quantity));
}


@override
int get hashCode {
  final _this = this as ItemSelectionState;
  return Object.hash(runtimeType,_this.item,_this.service,_this.quantity);
}

@override
String toString() {
  final _this = this as ItemSelectionState;
  return 'ItemSelectionState(item: ${_this.item}, service: ${_this.service}, quantity: ${_this.quantity})';
}


}

/// @nodoc
abstract mixin class $ItemSelectionStateCopyWith<$Res>  {
  factory $ItemSelectionStateCopyWith(ItemSelectionState value, $Res Function(ItemSelectionState) _then) = _$ItemSelectionStateCopyWithImpl;
@useResult
$Res call({
 Item item, ItemService service, int quantity
});


$ItemCopyWith<$Res> get item;$ItemServiceCopyWith<$Res> get service;

}
/// @nodoc
class _$ItemSelectionStateCopyWithImpl<$Res>
    implements $ItemSelectionStateCopyWith<$Res> {
  _$ItemSelectionStateCopyWithImpl(this._self, this._then);

  final ItemSelectionState _self;
  final $Res Function(ItemSelectionState) _then;

/// Create a copy of ItemSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? item = null,Object? service = null,Object? quantity = null,}) {
  return _then(ItemSelectionState(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item,service: null == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as ItemService,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ItemSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res> get item {
  
  return $ItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of ItemSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemServiceCopyWith<$Res> get service {
  
  return $ItemServiceCopyWith<$Res>(_self.service, (value) {
    return _then(_self.copyWith(service: value));
  });
}
}


/// Adds pattern-matching-related methods to [ItemSelectionState].
extension ItemSelectionStatePatterns on ItemSelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemSelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _ItemSelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _ItemSelectionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Item item,  ItemService service,  int quantity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemSelectionState() when $default != null:
return $default(_that.item,_that.service,_that.quantity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Item item,  ItemService service,  int quantity)  $default,) {final _that = this;
switch (_that) {
case _ItemSelectionState():
return $default(_that.item,_that.service,_that.quantity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Item item,  ItemService service,  int quantity)?  $default,) {final _that = this;
switch (_that) {
case _ItemSelectionState() when $default != null:
return $default(_that.item,_that.service,_that.quantity);case _:
  return null;

}
}

}

/// @nodoc


class _ItemSelectionState extends ItemSelectionState {
  const _ItemSelectionState({required this.item, required this.service, this.quantity = 1}): super._();
  

@override final  Item item;
@override final  ItemService service;
@override@JsonKey() final  int quantity;

/// Create a copy of ItemSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemSelectionStateCopyWith<_ItemSelectionState> get copyWith => __$ItemSelectionStateCopyWithImpl<_ItemSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemSelectionState&&(identical(other.item, item) || other.item == item)&&(identical(other.service, service) || other.service == service)&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item,service,quantity);
}

@override
String toString() {
    return 'ItemSelectionState(item: $item, service: $service, quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$ItemSelectionStateCopyWith<$Res> implements $ItemSelectionStateCopyWith<$Res> {
  factory _$ItemSelectionStateCopyWith(_ItemSelectionState value, $Res Function(_ItemSelectionState) _then) = __$ItemSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 Item item, ItemService service, int quantity
});


@override $ItemCopyWith<$Res> get item;@override $ItemServiceCopyWith<$Res> get service;

}
/// @nodoc
class __$ItemSelectionStateCopyWithImpl<$Res>
    implements _$ItemSelectionStateCopyWith<$Res> {
  __$ItemSelectionStateCopyWithImpl(this._self, this._then);

  final _ItemSelectionState _self;
  final $Res Function(_ItemSelectionState) _then;

/// Create a copy of ItemSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? item = null,Object? service = null,Object? quantity = null,}) {
  return _then(_ItemSelectionState(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item,service: null == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as ItemService,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ItemSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res> get item {
  
  return $ItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of ItemSelectionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemServiceCopyWith<$Res> get service {
  
  return $ItemServiceCopyWith<$Res>(_self.service, (value) {
    return _then(_self.copyWith(service: value));
  });
}
}

// dart format on
