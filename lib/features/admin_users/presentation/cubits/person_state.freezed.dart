// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'person_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PersonState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PersonState()';
}


}

/// @nodoc
class $PersonStateCopyWith<$Res>  {
$PersonStateCopyWith(PersonState _, $Res Function(PersonState) __);
}


/// Adds pattern-matching-related methods to [PersonState].
extension PersonStatePatterns on PersonState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PersonLoading value)?  loading,TResult Function( PersonLoaded value)?  loaded,TResult Function( PersonFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonLoading() when loading != null:
return loading(_that);case PersonLoaded() when loaded != null:
return loaded(_that);case PersonFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PersonLoading value)  loading,required TResult Function( PersonLoaded value)  loaded,required TResult Function( PersonFailed value)  failed,}){
final _that = this;
switch (_that) {
case PersonLoading():
return loading(_that);case PersonLoaded():
return loaded(_that);case PersonFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PersonLoading value)?  loading,TResult? Function( PersonLoaded value)?  loaded,TResult? Function( PersonFailed value)?  failed,}){
final _that = this;
switch (_that) {
case PersonLoading() when loading != null:
return loading(_that);case PersonLoaded() when loaded != null:
return loaded(_that);case PersonFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( Person person)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonLoading() when loading != null:
return loading();case PersonLoaded() when loaded != null:
return loaded(_that.person);case PersonFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( Person person)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case PersonLoading():
return loading();case PersonLoaded():
return loaded(_that.person);case PersonFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( Person person)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case PersonLoading() when loading != null:
return loading();case PersonLoaded() when loaded != null:
return loaded(_that.person);case PersonFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PersonLoading implements PersonState {
  const PersonLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PersonState.loading()';
}


}




/// @nodoc


class PersonLoaded implements PersonState {
  const PersonLoaded(this.person);
  

 final  Person person;

/// Create a copy of PersonState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonLoadedCopyWith<PersonLoaded> get copyWith => _$PersonLoadedCopyWithImpl<PersonLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonLoaded&&(identical(other.person, person) || other.person == person));
}


@override
int get hashCode {
    return Object.hash(runtimeType,person);
}

@override
String toString() {
    return 'PersonState.loaded(person: $person)';
}


}

/// @nodoc
abstract mixin class $PersonLoadedCopyWith<$Res> implements $PersonStateCopyWith<$Res> {
  factory $PersonLoadedCopyWith(PersonLoaded value, $Res Function(PersonLoaded) _then) = _$PersonLoadedCopyWithImpl;
@useResult
$Res call({
 Person person
});


$PersonCopyWith<$Res> get person;

}
/// @nodoc
class _$PersonLoadedCopyWithImpl<$Res>
    implements $PersonLoadedCopyWith<$Res> {
  _$PersonLoadedCopyWithImpl(this._self, this._then);

  final PersonLoaded _self;
  final $Res Function(PersonLoaded) _then;

/// Create a copy of PersonState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? person = null,}) {
  return _then(PersonLoaded(
null == person ? _self.person : person // ignore: cast_nullable_to_non_nullable
as Person,
  ));
}

/// Create a copy of PersonState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonCopyWith<$Res> get person {
  
  return $PersonCopyWith<$Res>(_self.person, (value) {
    return _then(_self.copyWith(person: value));
  });
}
}

/// @nodoc


class PersonFailed implements PersonState {
  const PersonFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of PersonState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonFailedCopyWith<PersonFailed> get copyWith => _$PersonFailedCopyWithImpl<PersonFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PersonState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PersonFailedCopyWith<$Res> implements $PersonStateCopyWith<$Res> {
  factory $PersonFailedCopyWith(PersonFailed value, $Res Function(PersonFailed) _then) = _$PersonFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PersonFailedCopyWithImpl<$Res>
    implements $PersonFailedCopyWith<$Res> {
  _$PersonFailedCopyWithImpl(this._self, this._then);

  final PersonFailed _self;
  final $Res Function(PersonFailed) _then;

/// Create a copy of PersonState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PersonFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of PersonState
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
