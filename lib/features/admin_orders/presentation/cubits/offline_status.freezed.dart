// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offline_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfflineStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineStatus()';
}


}

/// @nodoc
class $OfflineStatusCopyWith<$Res>  {
$OfflineStatusCopyWith(OfflineStatus _, $Res Function(OfflineStatus) __);
}


/// Adds pattern-matching-related methods to [OfflineStatus].
extension OfflineStatusPatterns on OfflineStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OfflineEditing value)?  editing,TResult Function( OfflineSubmitting value)?  submitting,TResult Function( OfflineCreated value)?  created,TResult Function( OfflineFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OfflineEditing() when editing != null:
return editing(_that);case OfflineSubmitting() when submitting != null:
return submitting(_that);case OfflineCreated() when created != null:
return created(_that);case OfflineFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OfflineEditing value)  editing,required TResult Function( OfflineSubmitting value)  submitting,required TResult Function( OfflineCreated value)  created,required TResult Function( OfflineFailed value)  failed,}){
final _that = this;
switch (_that) {
case OfflineEditing():
return editing(_that);case OfflineSubmitting():
return submitting(_that);case OfflineCreated():
return created(_that);case OfflineFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OfflineEditing value)?  editing,TResult? Function( OfflineSubmitting value)?  submitting,TResult? Function( OfflineCreated value)?  created,TResult? Function( OfflineFailed value)?  failed,}){
final _that = this;
switch (_that) {
case OfflineEditing() when editing != null:
return editing(_that);case OfflineSubmitting() when submitting != null:
return submitting(_that);case OfflineCreated() when created != null:
return created(_that);case OfflineFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  editing,TResult Function()?  submitting,TResult Function( int orderId)?  created,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OfflineEditing() when editing != null:
return editing();case OfflineSubmitting() when submitting != null:
return submitting();case OfflineCreated() when created != null:
return created(_that.orderId);case OfflineFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  editing,required TResult Function()  submitting,required TResult Function( int orderId)  created,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case OfflineEditing():
return editing();case OfflineSubmitting():
return submitting();case OfflineCreated():
return created(_that.orderId);case OfflineFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  editing,TResult? Function()?  submitting,TResult? Function( int orderId)?  created,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case OfflineEditing() when editing != null:
return editing();case OfflineSubmitting() when submitting != null:
return submitting();case OfflineCreated() when created != null:
return created(_that.orderId);case OfflineFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class OfflineEditing implements OfflineStatus {
  const OfflineEditing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineEditing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineStatus.editing()';
}


}




/// @nodoc


class OfflineSubmitting implements OfflineStatus {
  const OfflineSubmitting();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineSubmitting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OfflineStatus.submitting()';
}


}




/// @nodoc


class OfflineCreated implements OfflineStatus {
  const OfflineCreated(this.orderId);
  

 final  int orderId;

/// Create a copy of OfflineStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineCreatedCopyWith<OfflineCreated> get copyWith => _$OfflineCreatedCopyWithImpl<OfflineCreated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineCreated&&(identical(other.orderId, orderId) || other.orderId == orderId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,orderId);
}

@override
String toString() {
    return 'OfflineStatus.created(orderId: $orderId)';
}


}

/// @nodoc
abstract mixin class $OfflineCreatedCopyWith<$Res> implements $OfflineStatusCopyWith<$Res> {
  factory $OfflineCreatedCopyWith(OfflineCreated value, $Res Function(OfflineCreated) _then) = _$OfflineCreatedCopyWithImpl;
@useResult
$Res call({
 int orderId
});




}
/// @nodoc
class _$OfflineCreatedCopyWithImpl<$Res>
    implements $OfflineCreatedCopyWith<$Res> {
  _$OfflineCreatedCopyWithImpl(this._self, this._then);

  final OfflineCreated _self;
  final $Res Function(OfflineCreated) _then;

/// Create a copy of OfflineStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? orderId = null,}) {
  return _then(OfflineCreated(
null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class OfflineFailed implements OfflineStatus {
  const OfflineFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of OfflineStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineFailedCopyWith<OfflineFailed> get copyWith => _$OfflineFailedCopyWithImpl<OfflineFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'OfflineStatus.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $OfflineFailedCopyWith<$Res> implements $OfflineStatusCopyWith<$Res> {
  factory $OfflineFailedCopyWith(OfflineFailed value, $Res Function(OfflineFailed) _then) = _$OfflineFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$OfflineFailedCopyWithImpl<$Res>
    implements $OfflineFailedCopyWith<$Res> {
  _$OfflineFailedCopyWithImpl(this._self, this._then);

  final OfflineFailed _self;
  final $Res Function(OfflineFailed) _then;

/// Create a copy of OfflineStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(OfflineFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of OfflineStatus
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
