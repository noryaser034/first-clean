// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_price_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ItemPriceState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPriceState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemPriceState()';
}


}

/// @nodoc
class $ItemPriceStateCopyWith<$Res>  {
$ItemPriceStateCopyWith(ItemPriceState _, $Res Function(ItemPriceState) __);
}


/// Adds pattern-matching-related methods to [ItemPriceState].
extension ItemPriceStatePatterns on ItemPriceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ItemPriceIdle value)?  idle,TResult Function( ItemPriceSaving value)?  saving,TResult Function( ItemPriceSaved value)?  saved,TResult Function( ItemPriceFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ItemPriceIdle() when idle != null:
return idle(_that);case ItemPriceSaving() when saving != null:
return saving(_that);case ItemPriceSaved() when saved != null:
return saved(_that);case ItemPriceFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ItemPriceIdle value)  idle,required TResult Function( ItemPriceSaving value)  saving,required TResult Function( ItemPriceSaved value)  saved,required TResult Function( ItemPriceFailed value)  failed,}){
final _that = this;
switch (_that) {
case ItemPriceIdle():
return idle(_that);case ItemPriceSaving():
return saving(_that);case ItemPriceSaved():
return saved(_that);case ItemPriceFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ItemPriceIdle value)?  idle,TResult? Function( ItemPriceSaving value)?  saving,TResult? Function( ItemPriceSaved value)?  saved,TResult? Function( ItemPriceFailed value)?  failed,}){
final _that = this;
switch (_that) {
case ItemPriceIdle() when idle != null:
return idle(_that);case ItemPriceSaving() when saving != null:
return saving(_that);case ItemPriceSaved() when saved != null:
return saved(_that);case ItemPriceFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  saving,TResult Function()?  saved,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ItemPriceIdle() when idle != null:
return idle();case ItemPriceSaving() when saving != null:
return saving();case ItemPriceSaved() when saved != null:
return saved();case ItemPriceFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  saving,required TResult Function()  saved,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case ItemPriceIdle():
return idle();case ItemPriceSaving():
return saving();case ItemPriceSaved():
return saved();case ItemPriceFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  saving,TResult? Function()?  saved,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case ItemPriceIdle() when idle != null:
return idle();case ItemPriceSaving() when saving != null:
return saving();case ItemPriceSaved() when saved != null:
return saved();case ItemPriceFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class ItemPriceIdle extends ItemPriceState {
  const ItemPriceIdle(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPriceIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemPriceState.idle()';
}


}




/// @nodoc


class ItemPriceSaving extends ItemPriceState {
  const ItemPriceSaving(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPriceSaving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemPriceState.saving()';
}


}




/// @nodoc


class ItemPriceSaved extends ItemPriceState {
  const ItemPriceSaved(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPriceSaved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ItemPriceState.saved()';
}


}




/// @nodoc


class ItemPriceFailed extends ItemPriceState {
  const ItemPriceFailed(this.failure): super._();
  

 final  Failure failure;

/// Create a copy of ItemPriceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemPriceFailedCopyWith<ItemPriceFailed> get copyWith => _$ItemPriceFailedCopyWithImpl<ItemPriceFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemPriceFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'ItemPriceState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ItemPriceFailedCopyWith<$Res> implements $ItemPriceStateCopyWith<$Res> {
  factory $ItemPriceFailedCopyWith(ItemPriceFailed value, $Res Function(ItemPriceFailed) _then) = _$ItemPriceFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$ItemPriceFailedCopyWithImpl<$Res>
    implements $ItemPriceFailedCopyWith<$Res> {
  _$ItemPriceFailedCopyWithImpl(this._self, this._then);

  final ItemPriceFailed _self;
  final $Res Function(ItemPriceFailed) _then;

/// Create a copy of ItemPriceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(ItemPriceFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of ItemPriceState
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
