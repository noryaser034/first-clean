// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_orders_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminOrdersState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrdersState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminOrdersState()';
}


}

/// @nodoc
class $AdminOrdersStateCopyWith<$Res>  {
$AdminOrdersStateCopyWith(AdminOrdersState _, $Res Function(AdminOrdersState) __);
}


/// Adds pattern-matching-related methods to [AdminOrdersState].
extension AdminOrdersStatePatterns on AdminOrdersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminOrdersLoading value)?  loading,TResult Function( AdminOrdersLoaded value)?  loaded,TResult Function( AdminOrdersFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminOrdersLoading() when loading != null:
return loading(_that);case AdminOrdersLoaded() when loaded != null:
return loaded(_that);case AdminOrdersFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminOrdersLoading value)  loading,required TResult Function( AdminOrdersLoaded value)  loaded,required TResult Function( AdminOrdersFailed value)  failed,}){
final _that = this;
switch (_that) {
case AdminOrdersLoading():
return loading(_that);case AdminOrdersLoaded():
return loaded(_that);case AdminOrdersFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminOrdersLoading value)?  loading,TResult? Function( AdminOrdersLoaded value)?  loaded,TResult? Function( AdminOrdersFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AdminOrdersLoading() when loading != null:
return loading(_that);case AdminOrdersLoaded() when loaded != null:
return loaded(_that);case AdminOrdersFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( AdminOrdersOverview overview)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminOrdersLoading() when loading != null:
return loading();case AdminOrdersLoaded() when loaded != null:
return loaded(_that.overview);case AdminOrdersFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( AdminOrdersOverview overview)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case AdminOrdersLoading():
return loading();case AdminOrdersLoaded():
return loaded(_that.overview);case AdminOrdersFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( AdminOrdersOverview overview)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case AdminOrdersLoading() when loading != null:
return loading();case AdminOrdersLoaded() when loaded != null:
return loaded(_that.overview);case AdminOrdersFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AdminOrdersLoading implements AdminOrdersState {
  const AdminOrdersLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrdersLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminOrdersState.loading()';
}


}




/// @nodoc


class AdminOrdersLoaded implements AdminOrdersState {
  const AdminOrdersLoaded(this.overview);
  

 final  AdminOrdersOverview overview;

/// Create a copy of AdminOrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrdersLoadedCopyWith<AdminOrdersLoaded> get copyWith => _$AdminOrdersLoadedCopyWithImpl<AdminOrdersLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrdersLoaded&&(identical(other.overview, overview) || other.overview == overview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,overview);
}

@override
String toString() {
    return 'AdminOrdersState.loaded(overview: $overview)';
}


}

/// @nodoc
abstract mixin class $AdminOrdersLoadedCopyWith<$Res> implements $AdminOrdersStateCopyWith<$Res> {
  factory $AdminOrdersLoadedCopyWith(AdminOrdersLoaded value, $Res Function(AdminOrdersLoaded) _then) = _$AdminOrdersLoadedCopyWithImpl;
@useResult
$Res call({
 AdminOrdersOverview overview
});


$AdminOrdersOverviewCopyWith<$Res> get overview;

}
/// @nodoc
class _$AdminOrdersLoadedCopyWithImpl<$Res>
    implements $AdminOrdersLoadedCopyWith<$Res> {
  _$AdminOrdersLoadedCopyWithImpl(this._self, this._then);

  final AdminOrdersLoaded _self;
  final $Res Function(AdminOrdersLoaded) _then;

/// Create a copy of AdminOrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? overview = null,}) {
  return _then(AdminOrdersLoaded(
null == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as AdminOrdersOverview,
  ));
}

/// Create a copy of AdminOrdersState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdminOrdersOverviewCopyWith<$Res> get overview {
  
  return $AdminOrdersOverviewCopyWith<$Res>(_self.overview, (value) {
    return _then(_self.copyWith(overview: value));
  });
}
}

/// @nodoc


class AdminOrdersFailed implements AdminOrdersState {
  const AdminOrdersFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of AdminOrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminOrdersFailedCopyWith<AdminOrdersFailed> get copyWith => _$AdminOrdersFailedCopyWithImpl<AdminOrdersFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminOrdersFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AdminOrdersState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AdminOrdersFailedCopyWith<$Res> implements $AdminOrdersStateCopyWith<$Res> {
  factory $AdminOrdersFailedCopyWith(AdminOrdersFailed value, $Res Function(AdminOrdersFailed) _then) = _$AdminOrdersFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AdminOrdersFailedCopyWithImpl<$Res>
    implements $AdminOrdersFailedCopyWith<$Res> {
  _$AdminOrdersFailedCopyWithImpl(this._self, this._then);

  final AdminOrdersFailed _self;
  final $Res Function(AdminOrdersFailed) _then;

/// Create a copy of AdminOrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AdminOrdersFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AdminOrdersState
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
