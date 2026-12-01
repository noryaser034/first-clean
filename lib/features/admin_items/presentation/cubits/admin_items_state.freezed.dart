// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_items_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminItemsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminItemsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminItemsState()';
}


}

/// @nodoc
class $AdminItemsStateCopyWith<$Res>  {
$AdminItemsStateCopyWith(AdminItemsState _, $Res Function(AdminItemsState) __);
}


/// Adds pattern-matching-related methods to [AdminItemsState].
extension AdminItemsStatePatterns on AdminItemsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminItemsLoading value)?  loading,TResult Function( AdminItemsLoaded value)?  loaded,TResult Function( AdminItemsFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminItemsLoading() when loading != null:
return loading(_that);case AdminItemsLoaded() when loaded != null:
return loaded(_that);case AdminItemsFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminItemsLoading value)  loading,required TResult Function( AdminItemsLoaded value)  loaded,required TResult Function( AdminItemsFailed value)  failed,}){
final _that = this;
switch (_that) {
case AdminItemsLoading():
return loading(_that);case AdminItemsLoaded():
return loaded(_that);case AdminItemsFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminItemsLoading value)?  loading,TResult? Function( AdminItemsLoaded value)?  loaded,TResult? Function( AdminItemsFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AdminItemsLoading() when loading != null:
return loading(_that);case AdminItemsLoaded() when loaded != null:
return loaded(_that);case AdminItemsFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Item> items,  int? expandedId)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminItemsLoading() when loading != null:
return loading();case AdminItemsLoaded() when loaded != null:
return loaded(_that.items,_that.expandedId);case AdminItemsFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Item> items,  int? expandedId)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case AdminItemsLoading():
return loading();case AdminItemsLoaded():
return loaded(_that.items,_that.expandedId);case AdminItemsFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Item> items,  int? expandedId)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case AdminItemsLoading() when loading != null:
return loading();case AdminItemsLoaded() when loaded != null:
return loaded(_that.items,_that.expandedId);case AdminItemsFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AdminItemsLoading implements AdminItemsState {
  const AdminItemsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminItemsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminItemsState.loading()';
}


}




/// @nodoc


class AdminItemsLoaded implements AdminItemsState {
  const AdminItemsLoaded( List<Item> items, {this.expandedId}): _items = items;
  

 final  List<Item> _items;
 List<Item> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  int? expandedId;

/// Create a copy of AdminItemsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminItemsLoadedCopyWith<AdminItemsLoaded> get copyWith => _$AdminItemsLoadedCopyWithImpl<AdminItemsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminItemsLoaded&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.expandedId, expandedId) || other.expandedId == expandedId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),expandedId);
}

@override
String toString() {
    return 'AdminItemsState.loaded(items: $items, expandedId: $expandedId)';
}


}

/// @nodoc
abstract mixin class $AdminItemsLoadedCopyWith<$Res> implements $AdminItemsStateCopyWith<$Res> {
  factory $AdminItemsLoadedCopyWith(AdminItemsLoaded value, $Res Function(AdminItemsLoaded) _then) = _$AdminItemsLoadedCopyWithImpl;
@useResult
$Res call({
 List<Item> items, int? expandedId
});




}
/// @nodoc
class _$AdminItemsLoadedCopyWithImpl<$Res>
    implements $AdminItemsLoadedCopyWith<$Res> {
  _$AdminItemsLoadedCopyWithImpl(this._self, this._then);

  final AdminItemsLoaded _self;
  final $Res Function(AdminItemsLoaded) _then;

/// Create a copy of AdminItemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,Object? expandedId = freezed,}) {
  return _then(AdminItemsLoaded(
null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Item>,expandedId: freezed == expandedId ? _self.expandedId : expandedId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class AdminItemsFailed implements AdminItemsState {
  const AdminItemsFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of AdminItemsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminItemsFailedCopyWith<AdminItemsFailed> get copyWith => _$AdminItemsFailedCopyWithImpl<AdminItemsFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminItemsFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AdminItemsState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AdminItemsFailedCopyWith<$Res> implements $AdminItemsStateCopyWith<$Res> {
  factory $AdminItemsFailedCopyWith(AdminItemsFailed value, $Res Function(AdminItemsFailed) _then) = _$AdminItemsFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AdminItemsFailedCopyWithImpl<$Res>
    implements $AdminItemsFailedCopyWith<$Res> {
  _$AdminItemsFailedCopyWithImpl(this._self, this._then);

  final AdminItemsFailed _self;
  final $Res Function(AdminItemsFailed) _then;

/// Create a copy of AdminItemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AdminItemsFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AdminItemsState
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
