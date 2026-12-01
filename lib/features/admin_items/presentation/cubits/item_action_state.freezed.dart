// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_action_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ItemActionState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemActionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemActionState()';
}


}

/// @nodoc
class $ItemActionStateCopyWith<$Res>  {
$ItemActionStateCopyWith(ItemActionState _, $Res Function(ItemActionState) __);
}


/// Adds pattern-matching-related methods to [ItemActionState].
extension ItemActionStatePatterns on ItemActionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ItemActionIdle value)?  idle,TResult Function( ItemActionRunning value)?  running,TResult Function( ItemActionDone value)?  done,TResult Function( ItemActionFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ItemActionIdle() when idle != null:
return idle(_that);case ItemActionRunning() when running != null:
return running(_that);case ItemActionDone() when done != null:
return done(_that);case ItemActionFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ItemActionIdle value)  idle,required TResult Function( ItemActionRunning value)  running,required TResult Function( ItemActionDone value)  done,required TResult Function( ItemActionFailed value)  failed,}){
final _that = this;
switch (_that) {
case ItemActionIdle():
return idle(_that);case ItemActionRunning():
return running(_that);case ItemActionDone():
return done(_that);case ItemActionFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ItemActionIdle value)?  idle,TResult? Function( ItemActionRunning value)?  running,TResult? Function( ItemActionDone value)?  done,TResult? Function( ItemActionFailed value)?  failed,}){
final _that = this;
switch (_that) {
case ItemActionIdle() when idle != null:
return idle(_that);case ItemActionRunning() when running != null:
return running(_that);case ItemActionDone() when done != null:
return done(_that);case ItemActionFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  running,TResult Function()?  done,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ItemActionIdle() when idle != null:
return idle();case ItemActionRunning() when running != null:
return running();case ItemActionDone() when done != null:
return done();case ItemActionFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  running,required TResult Function()  done,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case ItemActionIdle():
return idle();case ItemActionRunning():
return running();case ItemActionDone():
return done();case ItemActionFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  running,TResult? Function()?  done,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case ItemActionIdle() when idle != null:
return idle();case ItemActionRunning() when running != null:
return running();case ItemActionDone() when done != null:
return done();case ItemActionFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class ItemActionIdle extends ItemActionState {
  const ItemActionIdle(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemActionIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemActionState.idle()';
}


}




/// @nodoc


class ItemActionRunning extends ItemActionState {
  const ItemActionRunning(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemActionRunning);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemActionState.running()';
}


}




/// @nodoc


class ItemActionDone extends ItemActionState {
  const ItemActionDone(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemActionDone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemActionState.done()';
}


}




/// @nodoc


class ItemActionFailed extends ItemActionState {
  const ItemActionFailed(this.failure): super._();
  

 final  Failure failure;

/// Create a copy of ItemActionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemActionFailedCopyWith<ItemActionFailed> get copyWith => _$ItemActionFailedCopyWithImpl<ItemActionFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemActionFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ItemActionState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ItemActionFailedCopyWith<$Res> implements $ItemActionStateCopyWith<$Res> {
  factory $ItemActionFailedCopyWith(ItemActionFailed value, $Res Function(ItemActionFailed) _then) = _$ItemActionFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ItemActionFailedCopyWithImpl<$Res>
    implements $ItemActionFailedCopyWith<$Res> {
  _$ItemActionFailedCopyWithImpl(this._self, this._then);

  final ItemActionFailed _self;
  final $Res Function(ItemActionFailed) _then;

/// Create a copy of ItemActionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ItemActionFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ItemActionState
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
