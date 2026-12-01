// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_order_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrderState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminOrderState()';
}


}

/// @nodoc
class $AdminOrderStateCopyWith<$Res>  {
$AdminOrderStateCopyWith(AdminOrderState _, $Res Function(AdminOrderState) __);
}


/// Adds pattern-matching-related methods to [AdminOrderState].
extension AdminOrderStatePatterns on AdminOrderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminOrderLoading value)?  loading,TResult Function( AdminOrderLoaded value)?  loaded,TResult Function( AdminOrderFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminOrderLoading() when loading != null:
return loading(_that);case AdminOrderLoaded() when loaded != null:
return loaded(_that);case AdminOrderFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminOrderLoading value)  loading,required TResult Function( AdminOrderLoaded value)  loaded,required TResult Function( AdminOrderFailed value)  failed,}){
final _that = this;
switch (_that) {
case AdminOrderLoading():
return loading(_that);case AdminOrderLoaded():
return loaded(_that);case AdminOrderFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminOrderLoading value)?  loading,TResult? Function( AdminOrderLoaded value)?  loaded,TResult? Function( AdminOrderFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AdminOrderLoading() when loading != null:
return loading(_that);case AdminOrderLoaded() when loaded != null:
return loaded(_that);case AdminOrderFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( AdminOrderSheet sheet,  bool isOrderPending,  Set<int> pendingItems,  Failure? actionFailure)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminOrderLoading() when loading != null:
return loading();case AdminOrderLoaded() when loaded != null:
return loaded(_that.sheet,_that.isOrderPending,_that.pendingItems,_that.actionFailure);case AdminOrderFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( AdminOrderSheet sheet,  bool isOrderPending,  Set<int> pendingItems,  Failure? actionFailure)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case AdminOrderLoading():
return loading();case AdminOrderLoaded():
return loaded(_that.sheet,_that.isOrderPending,_that.pendingItems,_that.actionFailure);case AdminOrderFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( AdminOrderSheet sheet,  bool isOrderPending,  Set<int> pendingItems,  Failure? actionFailure)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case AdminOrderLoading() when loading != null:
return loading();case AdminOrderLoaded() when loaded != null:
return loaded(_that.sheet,_that.isOrderPending,_that.pendingItems,_that.actionFailure);case AdminOrderFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AdminOrderLoading implements AdminOrderState {
  const AdminOrderLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminOrderState.loading()';
}


}




/// @nodoc


class AdminOrderLoaded implements AdminOrderState {
  const AdminOrderLoaded(this.sheet, {this.isOrderPending = false,  Set<int> pendingItems = const <int>{}, this.actionFailure}): _pendingItems = pendingItems;
  

 final  AdminOrderSheet sheet;
@JsonKey() final  bool isOrderPending;
 final  Set<int> _pendingItems;
@JsonKey() Set<int> get pendingItems {
  if (_pendingItems is EqualUnmodifiableSetView) return _pendingItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pendingItems);
}

 final  Failure? actionFailure;

/// Create a copy of AdminOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderLoadedCopyWith<AdminOrderLoaded> get copyWith => _$AdminOrderLoadedCopyWithImpl<AdminOrderLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderLoaded&&(identical(other.sheet, sheet) || other.sheet == sheet)&&(identical(other.isOrderPending, isOrderPending) || other.isOrderPending == isOrderPending)&&const DeepCollectionEquality().equals(other.pendingItems, _pendingItems)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sheet,isOrderPending,const DeepCollectionEquality().hash(_pendingItems),actionFailure);
}

@override
String toString() {
    return 'AdminOrderState.loaded(sheet: $sheet, isOrderPending: $isOrderPending, pendingItems: $pendingItems, actionFailure: $actionFailure)';
}


}

/// @nodoc
abstract mixin class $AdminOrderLoadedCopyWith<$Res> implements $AdminOrderStateCopyWith<$Res> {
  factory $AdminOrderLoadedCopyWith(AdminOrderLoaded value, $Res Function(AdminOrderLoaded) _then) = _$AdminOrderLoadedCopyWithImpl;
@useResult
$Res call({
 AdminOrderSheet sheet, bool isOrderPending, Set<int> pendingItems, Failure? actionFailure
});


$AdminOrderSheetCopyWith<$Res> get sheet;$FailureCopyWith<$Res>? get actionFailure;

}
/// @nodoc
class _$AdminOrderLoadedCopyWithImpl<$Res>
    implements $AdminOrderLoadedCopyWith<$Res> {
  _$AdminOrderLoadedCopyWithImpl(this._self, this._then);

  final AdminOrderLoaded _self;
  final $Res Function(AdminOrderLoaded) _then;

/// Create a copy of AdminOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sheet = null,Object? isOrderPending = null,Object? pendingItems = null,Object? actionFailure = freezed,}) {
  return _then(AdminOrderLoaded(
null == sheet ? _self.sheet : sheet // ignore: cast_nullable_to_non_nullable
as AdminOrderSheet,isOrderPending: null == isOrderPending ? _self.isOrderPending : isOrderPending // ignore: cast_nullable_to_non_nullable
as bool,pendingItems: null == pendingItems ? _self._pendingItems : pendingItems // ignore: cast_nullable_to_non_nullable
as Set<int>,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of AdminOrderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminOrderSheetCopyWith<$Res> get sheet {
  
  return $AdminOrderSheetCopyWith<$Res>(_self.sheet, (value) {
    return _then(_self.copyWith(sheet: value));
  });
}/// Create a copy of AdminOrderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get actionFailure {
    if (_self.actionFailure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.actionFailure!, (value) {
    return _then(_self.copyWith(actionFailure: value));
  });
}
}

/// @nodoc


class AdminOrderFailed implements AdminOrderState {
  const AdminOrderFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of AdminOrderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrderFailedCopyWith<AdminOrderFailed> get copyWith => _$AdminOrderFailedCopyWithImpl<AdminOrderFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrderFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AdminOrderState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AdminOrderFailedCopyWith<$Res> implements $AdminOrderStateCopyWith<$Res> {
  factory $AdminOrderFailedCopyWith(AdminOrderFailed value, $Res Function(AdminOrderFailed) _then) = _$AdminOrderFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AdminOrderFailedCopyWithImpl<$Res>
    implements $AdminOrderFailedCopyWith<$Res> {
  _$AdminOrderFailedCopyWithImpl(this._self, this._then);

  final AdminOrderFailed _self;
  final $Res Function(AdminOrderFailed) _then;

/// Create a copy of AdminOrderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AdminOrderFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AdminOrderState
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
