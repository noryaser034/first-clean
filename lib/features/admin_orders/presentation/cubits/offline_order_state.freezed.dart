// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offline_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfflineOrderState {

 List<CartLine> get lines; OfflineStatus get status; Item? get item; ItemService? get service;
/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineOrderStateCopyWith<OfflineOrderState> get copyWith => _$OfflineOrderStateCopyWithImpl<OfflineOrderState>(this as OfflineOrderState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OfflineOrderState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineOrderState&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.item, _this.item) || other.item == _this.item)&&(identical(other.service, _this.service) || other.service == _this.service));
}


@override
int get hashCode {
  final _this = this as OfflineOrderState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.lines),_this.status,_this.item,_this.service);
}

@override
String toString() {
  final _this = this as OfflineOrderState;
  return 'OfflineOrderState(lines: ${_this.lines}, status: ${_this.status}, item: ${_this.item}, service: ${_this.service})';
}


}

/// @nodoc
abstract mixin class $OfflineOrderStateCopyWith<$Res>  {
  factory $OfflineOrderStateCopyWith(OfflineOrderState value, $Res Function(OfflineOrderState) _then) = _$OfflineOrderStateCopyWithImpl;
@useResult
$Res call({
 List<CartLine> lines, OfflineStatus status, Item? item, ItemService? service
});


$OfflineStatusCopyWith<$Res> get status;$ItemCopyWith<$Res>? get item;$ItemServiceCopyWith<$Res>? get service;

}
/// @nodoc
class _$OfflineOrderStateCopyWithImpl<$Res>
    implements $OfflineOrderStateCopyWith<$Res> {
  _$OfflineOrderStateCopyWithImpl(this._self, this._then);

  final OfflineOrderState _self;
  final $Res Function(OfflineOrderState) _then;

/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lines = null,Object? status = null,Object? item = freezed,Object? service = freezed,}) {
  return _then(OfflineOrderState(
lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<CartLine>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OfflineStatus,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item?,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as ItemService?,
  ));
}
/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfflineStatusCopyWith<$Res> get status {
  
  return $OfflineStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $ItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemServiceCopyWith<$Res>? get service {
    if (_self.service == null) {
    return null;
  }

  return $ItemServiceCopyWith<$Res>(_self.service!, (value) {
    return _then(_self.copyWith(service: value));
  });
}
}


/// Adds pattern-matching-related methods to [OfflineOrderState].
extension OfflineOrderStatePatterns on OfflineOrderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfflineOrderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfflineOrderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfflineOrderState value)  $default,){
final _that = this;
switch (_that) {
case _OfflineOrderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfflineOrderState value)?  $default,){
final _that = this;
switch (_that) {
case _OfflineOrderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CartLine> lines,  OfflineStatus status,  Item? item,  ItemService? service)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfflineOrderState() when $default != null:
return $default(_that.lines,_that.status,_that.item,_that.service);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CartLine> lines,  OfflineStatus status,  Item? item,  ItemService? service)  $default,) {final _that = this;
switch (_that) {
case _OfflineOrderState():
return $default(_that.lines,_that.status,_that.item,_that.service);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CartLine> lines,  OfflineStatus status,  Item? item,  ItemService? service)?  $default,) {final _that = this;
switch (_that) {
case _OfflineOrderState() when $default != null:
return $default(_that.lines,_that.status,_that.item,_that.service);case _:
  return null;

}
}

}

/// @nodoc


class _OfflineOrderState extends OfflineOrderState {
  const _OfflineOrderState({ List<CartLine> lines = const <CartLine>[], this.status = const OfflineStatus.editing(), this.item, this.service}): _lines = lines,super._();
  

 final  List<CartLine> _lines;
@override@JsonKey() List<CartLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override@JsonKey() final  OfflineStatus status;
@override final  Item? item;
@override final  ItemService? service;

/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineOrderStateCopyWith<_OfflineOrderState> get copyWith => __$OfflineOrderStateCopyWithImpl<_OfflineOrderState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineOrderState&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.status, status) || other.status == status)&&(identical(other.item, item) || other.item == item)&&(identical(other.service, service) || other.service == service));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_lines),status,item,service);
}

@override
String toString() {
    return 'OfflineOrderState(lines: $lines, status: $status, item: $item, service: $service)';
}


}

/// @nodoc
abstract mixin class _$OfflineOrderStateCopyWith<$Res> implements $OfflineOrderStateCopyWith<$Res> {
  factory _$OfflineOrderStateCopyWith(_OfflineOrderState value, $Res Function(_OfflineOrderState) _then) = __$OfflineOrderStateCopyWithImpl;
@override @useResult
$Res call({
 List<CartLine> lines, OfflineStatus status, Item? item, ItemService? service
});


@override $OfflineStatusCopyWith<$Res> get status;@override $ItemCopyWith<$Res>? get item;@override $ItemServiceCopyWith<$Res>? get service;

}
/// @nodoc
class __$OfflineOrderStateCopyWithImpl<$Res>
    implements _$OfflineOrderStateCopyWith<$Res> {
  __$OfflineOrderStateCopyWithImpl(this._self, this._then);

  final _OfflineOrderState _self;
  final $Res Function(_OfflineOrderState) _then;

/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lines = null,Object? status = null,Object? item = freezed,Object? service = freezed,}) {
  return _then(_OfflineOrderState(
lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<CartLine>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OfflineStatus,item: freezed == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as Item?,service: freezed == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as ItemService?,
  ));
}

/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfflineStatusCopyWith<$Res> get status {
  
  return $OfflineStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemCopyWith<$Res>? get item {
    if (_self.item == null) {
    return null;
  }

  return $ItemCopyWith<$Res>(_self.item!, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of OfflineOrderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ItemServiceCopyWith<$Res>? get service {
    if (_self.service == null) {
    return null;
  }

  return $ItemServiceCopyWith<$Res>(_self.service!, (value) {
    return _then(_self.copyWith(service: value));
  });
}
}

// dart format on
