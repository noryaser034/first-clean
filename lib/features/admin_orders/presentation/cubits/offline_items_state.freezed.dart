// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offline_items_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfflineItemsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineItemsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineItemsState()';
}


}

/// @nodoc
class $OfflineItemsStateCopyWith<$Res>  {
$OfflineItemsStateCopyWith(OfflineItemsState _, $Res Function(OfflineItemsState) __);
}


/// Adds pattern-matching-related methods to [OfflineItemsState].
extension OfflineItemsStatePatterns on OfflineItemsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OfflineItemsLoading value)?  loading,TResult Function( OfflineItemsLoaded value)?  loaded,TResult Function( OfflineItemsFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OfflineItemsLoading() when loading != null:
return loading(_that);case OfflineItemsLoaded() when loaded != null:
return loaded(_that);case OfflineItemsFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OfflineItemsLoading value)  loading,required TResult Function( OfflineItemsLoaded value)  loaded,required TResult Function( OfflineItemsFailed value)  failed,}){
final _that = this;
switch (_that) {
case OfflineItemsLoading():
return loading(_that);case OfflineItemsLoaded():
return loaded(_that);case OfflineItemsFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OfflineItemsLoading value)?  loading,TResult? Function( OfflineItemsLoaded value)?  loaded,TResult? Function( OfflineItemsFailed value)?  failed,}){
final _that = this;
switch (_that) {
case OfflineItemsLoading() when loading != null:
return loading(_that);case OfflineItemsLoaded() when loaded != null:
return loaded(_that);case OfflineItemsFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Item> items)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OfflineItemsLoading() when loading != null:
return loading();case OfflineItemsLoaded() when loaded != null:
return loaded(_that.items);case OfflineItemsFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Item> items)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case OfflineItemsLoading():
return loading();case OfflineItemsLoaded():
return loaded(_that.items);case OfflineItemsFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Item> items)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case OfflineItemsLoading() when loading != null:
return loading();case OfflineItemsLoaded() when loaded != null:
return loaded(_that.items);case OfflineItemsFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class OfflineItemsLoading implements OfflineItemsState {
  const OfflineItemsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineItemsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineItemsState.loading()';
}


}




/// @nodoc


class OfflineItemsLoaded implements OfflineItemsState {
  const OfflineItemsLoaded( List<Item> items): _items = items;
  

 final  List<Item> _items;
 List<Item> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of OfflineItemsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineItemsLoadedCopyWith<OfflineItemsLoaded> get copyWith => _$OfflineItemsLoadedCopyWithImpl<OfflineItemsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineItemsLoaded&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'OfflineItemsState.loaded(items: $items)';
}


}

/// @nodoc
abstract mixin class $OfflineItemsLoadedCopyWith<$Res> implements $OfflineItemsStateCopyWith<$Res> {
  factory $OfflineItemsLoadedCopyWith(OfflineItemsLoaded value, $Res Function(OfflineItemsLoaded) _then) = _$OfflineItemsLoadedCopyWithImpl;
@useResult
$Res call({
 List<Item> items
});




}
/// @nodoc
class _$OfflineItemsLoadedCopyWithImpl<$Res>
    implements $OfflineItemsLoadedCopyWith<$Res> {
  _$OfflineItemsLoadedCopyWithImpl(this._self, this._then);

  final OfflineItemsLoaded _self;
  final $Res Function(OfflineItemsLoaded) _then;

/// Create a copy of OfflineItemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(OfflineItemsLoaded(
null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Item>,
  ));
}


}

/// @nodoc


class OfflineItemsFailed implements OfflineItemsState {
  const OfflineItemsFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of OfflineItemsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineItemsFailedCopyWith<OfflineItemsFailed> get copyWith => _$OfflineItemsFailedCopyWithImpl<OfflineItemsFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineItemsFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'OfflineItemsState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OfflineItemsFailedCopyWith<$Res> implements $OfflineItemsStateCopyWith<$Res> {
  factory $OfflineItemsFailedCopyWith(OfflineItemsFailed value, $Res Function(OfflineItemsFailed) _then) = _$OfflineItemsFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$OfflineItemsFailedCopyWithImpl<$Res>
    implements $OfflineItemsFailedCopyWith<$Res> {
  _$OfflineItemsFailedCopyWithImpl(this._self, this._then);

  final OfflineItemsFailed _self;
  final $Res Function(OfflineItemsFailed) _then;

/// Create a copy of OfflineItemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(OfflineItemsFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of OfflineItemsState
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
