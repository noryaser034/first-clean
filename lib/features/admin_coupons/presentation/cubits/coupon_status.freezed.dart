// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coupon_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CouponStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CouponStatus()';
}


}

/// @nodoc
class $CouponStatusCopyWith<$Res>  {
$CouponStatusCopyWith(CouponStatus _, $Res Function(CouponStatus) __);
}


/// Adds pattern-matching-related methods to [CouponStatus].
extension CouponStatusPatterns on CouponStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CouponEditing value)?  editing,TResult Function( CouponSaving value)?  saving,TResult Function( CouponSaved value)?  saved,TResult Function( CouponFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CouponEditing() when editing != null:
return editing(_that);case CouponSaving() when saving != null:
return saving(_that);case CouponSaved() when saved != null:
return saved(_that);case CouponFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CouponEditing value)  editing,required TResult Function( CouponSaving value)  saving,required TResult Function( CouponSaved value)  saved,required TResult Function( CouponFailed value)  failed,}){
final _that = this;
switch (_that) {
case CouponEditing():
return editing(_that);case CouponSaving():
return saving(_that);case CouponSaved():
return saved(_that);case CouponFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CouponEditing value)?  editing,TResult? Function( CouponSaving value)?  saving,TResult? Function( CouponSaved value)?  saved,TResult? Function( CouponFailed value)?  failed,}){
final _that = this;
switch (_that) {
case CouponEditing() when editing != null:
return editing(_that);case CouponSaving() when saving != null:
return saving(_that);case CouponSaved() when saved != null:
return saved(_that);case CouponFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  editing,TResult Function()?  saving,TResult Function()?  saved,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CouponEditing() when editing != null:
return editing();case CouponSaving() when saving != null:
return saving();case CouponSaved() when saved != null:
return saved();case CouponFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  editing,required TResult Function()  saving,required TResult Function()  saved,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case CouponEditing():
return editing();case CouponSaving():
return saving();case CouponSaved():
return saved();case CouponFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  editing,TResult? Function()?  saving,TResult? Function()?  saved,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case CouponEditing() when editing != null:
return editing();case CouponSaving() when saving != null:
return saving();case CouponSaved() when saved != null:
return saved();case CouponFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class CouponEditing implements CouponStatus {
  const CouponEditing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponEditing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CouponStatus.editing()';
}


}




/// @nodoc


class CouponSaving implements CouponStatus {
  const CouponSaving();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponSaving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CouponStatus.saving()';
}


}




/// @nodoc


class CouponSaved implements CouponStatus {
  const CouponSaved();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponSaved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CouponStatus.saved()';
}


}




/// @nodoc


class CouponFailed implements CouponStatus {
  const CouponFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of CouponStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CouponFailedCopyWith<CouponFailed> get copyWith => _$CouponFailedCopyWithImpl<CouponFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CouponFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'CouponStatus.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $CouponFailedCopyWith<$Res> implements $CouponStatusCopyWith<$Res> {
  factory $CouponFailedCopyWith(CouponFailed value, $Res Function(CouponFailed) _then) = _$CouponFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$CouponFailedCopyWithImpl<$Res>
    implements $CouponFailedCopyWith<$Res> {
  _$CouponFailedCopyWithImpl(this._self, this._then);

  final CouponFailed _self;
  final $Res Function(CouponFailed) _then;

/// Create a copy of CouponStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(CouponFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of CouponStatus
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
