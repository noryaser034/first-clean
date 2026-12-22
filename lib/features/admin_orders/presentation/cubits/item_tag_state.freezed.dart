// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_tag_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ItemTagState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTagState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemTagState()';
}


}

/// @nodoc
class $ItemTagStateCopyWith<$Res>  {
$ItemTagStateCopyWith(ItemTagState _, $Res Function(ItemTagState) __);
}


/// Adds pattern-matching-related methods to [ItemTagState].
extension ItemTagStatePatterns on ItemTagState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ItemTagLoading value)?  loading,TResult Function( ItemTagFailed value)?  failed,TResult Function( ItemTagReady value)?  ready,TResult Function( ItemTagAssigned value)?  assigned,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ItemTagLoading() when loading != null:
return loading(_that);case ItemTagFailed() when failed != null:
return failed(_that);case ItemTagReady() when ready != null:
return ready(_that);case ItemTagAssigned() when assigned != null:
return assigned(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ItemTagLoading value)  loading,required TResult Function( ItemTagFailed value)  failed,required TResult Function( ItemTagReady value)  ready,required TResult Function( ItemTagAssigned value)  assigned,}){
final _that = this;
switch (_that) {
case ItemTagLoading():
return loading(_that);case ItemTagFailed():
return failed(_that);case ItemTagReady():
return ready(_that);case ItemTagAssigned():
return assigned(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ItemTagLoading value)?  loading,TResult? Function( ItemTagFailed value)?  failed,TResult? Function( ItemTagReady value)?  ready,TResult? Function( ItemTagAssigned value)?  assigned,}){
final _that = this;
switch (_that) {
case ItemTagLoading() when loading != null:
return loading(_that);case ItemTagFailed() when failed != null:
return failed(_that);case ItemTagReady() when ready != null:
return ready(_that);case ItemTagAssigned() when assigned != null:
return assigned(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Failure failure)?  failed,TResult Function( List<OrderTag> tags,  int? selectedId,  bool isAdding,  bool isAssigning,  Failure? failure)?  ready,TResult Function()?  assigned,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ItemTagLoading() when loading != null:
return loading();case ItemTagFailed() when failed != null:
return failed(_that.failure);case ItemTagReady() when ready != null:
return ready(_that.tags,_that.selectedId,_that.isAdding,_that.isAssigning,_that.failure);case ItemTagAssigned() when assigned != null:
return assigned();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Failure failure)  failed,required TResult Function( List<OrderTag> tags,  int? selectedId,  bool isAdding,  bool isAssigning,  Failure? failure)  ready,required TResult Function()  assigned,}) {final _that = this;
switch (_that) {
case ItemTagLoading():
return loading();case ItemTagFailed():
return failed(_that.failure);case ItemTagReady():
return ready(_that.tags,_that.selectedId,_that.isAdding,_that.isAssigning,_that.failure);case ItemTagAssigned():
return assigned();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Failure failure)?  failed,TResult? Function( List<OrderTag> tags,  int? selectedId,  bool isAdding,  bool isAssigning,  Failure? failure)?  ready,TResult? Function()?  assigned,}) {final _that = this;
switch (_that) {
case ItemTagLoading() when loading != null:
return loading();case ItemTagFailed() when failed != null:
return failed(_that.failure);case ItemTagReady() when ready != null:
return ready(_that.tags,_that.selectedId,_that.isAdding,_that.isAssigning,_that.failure);case ItemTagAssigned() when assigned != null:
return assigned();case _:
  return null;

}
}

}

/// @nodoc


class ItemTagLoading extends ItemTagState {
  const ItemTagLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTagLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemTagState.loading()';
}


}




/// @nodoc


class ItemTagFailed extends ItemTagState {
  const ItemTagFailed(this.failure): super._();
  

 final  Failure failure;

/// Create a copy of ItemTagState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTagFailedCopyWith<ItemTagFailed> get copyWith => _$ItemTagFailedCopyWithImpl<ItemTagFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTagFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ItemTagState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ItemTagFailedCopyWith<$Res> implements $ItemTagStateCopyWith<$Res> {
  factory $ItemTagFailedCopyWith(ItemTagFailed value, $Res Function(ItemTagFailed) _then) = _$ItemTagFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ItemTagFailedCopyWithImpl<$Res>
    implements $ItemTagFailedCopyWith<$Res> {
  _$ItemTagFailedCopyWithImpl(this._self, this._then);

  final ItemTagFailed _self;
  final $Res Function(ItemTagFailed) _then;

/// Create a copy of ItemTagState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ItemTagFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ItemTagState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class ItemTagReady extends ItemTagState {
  const ItemTagReady({required  List<OrderTag> tags, this.selectedId, this.isAdding = false, this.isAssigning = false, this.failure}): _tags = tags,super._();
  

 final  List<OrderTag> _tags;
 List<OrderTag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  int? selectedId;
@JsonKey() final  bool isAdding;
@JsonKey() final  bool isAssigning;
 final  Failure? failure;

/// Create a copy of ItemTagState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTagReadyCopyWith<ItemTagReady> get copyWith => _$ItemTagReadyCopyWithImpl<ItemTagReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTagReady&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.selectedId, selectedId) || other.selectedId == selectedId)&&(identical(other.isAdding, isAdding) || other.isAdding == isAdding)&&(identical(other.isAssigning, isAssigning) || other.isAssigning == isAssigning)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_tags),selectedId,isAdding,isAssigning,failure);
}

@override
String toString() {
    return 'ItemTagState.ready(tags: $tags, selectedId: $selectedId, isAdding: $isAdding, isAssigning: $isAssigning, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ItemTagReadyCopyWith<$Res> implements $ItemTagStateCopyWith<$Res> {
  factory $ItemTagReadyCopyWith(ItemTagReady value, $Res Function(ItemTagReady) _then) = _$ItemTagReadyCopyWithImpl;
@useResult
$Res call({
 List<OrderTag> tags, int? selectedId, bool isAdding, bool isAssigning, Failure? failure
});


$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$ItemTagReadyCopyWithImpl<$Res>
    implements $ItemTagReadyCopyWith<$Res> {
  _$ItemTagReadyCopyWithImpl(this._self, this._then);

  final ItemTagReady _self;
  final $Res Function(ItemTagReady) _then;

/// Create a copy of ItemTagState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tags = null,Object? selectedId = freezed,Object? isAdding = null,Object? isAssigning = null,Object? failure = freezed,}) {
  return _then(ItemTagReady(
tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<OrderTag>,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as int?,isAdding: null == isAdding ? _self.isAdding : isAdding // ignore: cast_nullable_to_non_nullable
as bool,isAssigning: null == isAssigning ? _self.isAssigning : isAssigning // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of ItemTagState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class ItemTagAssigned extends ItemTagState {
  const ItemTagAssigned(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTagAssigned);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemTagState.assigned()';
}


}




// dart format on
