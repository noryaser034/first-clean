// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'persons_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PersonsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PersonsState()';
}


}

/// @nodoc
class $PersonsStateCopyWith<$Res>  {
$PersonsStateCopyWith(PersonsState _, $Res Function(PersonsState) __);
}


/// Adds pattern-matching-related methods to [PersonsState].
extension PersonsStatePatterns on PersonsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PersonsLoading value)?  loading,TResult Function( PersonsLoaded value)?  loaded,TResult Function( PersonsFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonsLoading() when loading != null:
return loading(_that);case PersonsLoaded() when loaded != null:
return loaded(_that);case PersonsFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PersonsLoading value)  loading,required TResult Function( PersonsLoaded value)  loaded,required TResult Function( PersonsFailed value)  failed,}){
final _that = this;
switch (_that) {
case PersonsLoading():
return loading(_that);case PersonsLoaded():
return loaded(_that);case PersonsFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PersonsLoading value)?  loading,TResult? Function( PersonsLoaded value)?  loaded,TResult? Function( PersonsFailed value)?  failed,}){
final _that = this;
switch (_that) {
case PersonsLoading() when loading != null:
return loading(_that);case PersonsLoaded() when loaded != null:
return loaded(_that);case PersonsFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Person> persons)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonsLoading() when loading != null:
return loading();case PersonsLoaded() when loaded != null:
return loaded(_that.persons);case PersonsFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Person> persons)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case PersonsLoading():
return loading();case PersonsLoaded():
return loaded(_that.persons);case PersonsFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Person> persons)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case PersonsLoading() when loading != null:
return loading();case PersonsLoaded() when loaded != null:
return loaded(_that.persons);case PersonsFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PersonsLoading implements PersonsState {
  const PersonsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PersonsState.loading()';
}


}




/// @nodoc


class PersonsLoaded implements PersonsState {
  const PersonsLoaded( List<Person> persons): _persons = persons;
  

 final  List<Person> _persons;
 List<Person> get persons {
  if (_persons is EqualUnmodifiableListView) return _persons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_persons);
}


/// Create a copy of PersonsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonsLoadedCopyWith<PersonsLoaded> get copyWith => _$PersonsLoadedCopyWithImpl<PersonsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonsLoaded&&const DeepCollectionEquality().equals(other.persons, _persons));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_persons));
}

@override
String toString() {
    return 'PersonsState.loaded(persons: $persons)';
}


}

/// @nodoc
abstract mixin class $PersonsLoadedCopyWith<$Res> implements $PersonsStateCopyWith<$Res> {
  factory $PersonsLoadedCopyWith(PersonsLoaded value, $Res Function(PersonsLoaded) _then) = _$PersonsLoadedCopyWithImpl;
@useResult
$Res call({
 List<Person> persons
});




}
/// @nodoc
class _$PersonsLoadedCopyWithImpl<$Res>
    implements $PersonsLoadedCopyWith<$Res> {
  _$PersonsLoadedCopyWithImpl(this._self, this._then);

  final PersonsLoaded _self;
  final $Res Function(PersonsLoaded) _then;

/// Create a copy of PersonsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? persons = null,}) {
  return _then(PersonsLoaded(
null == persons ? _self._persons : persons // ignore: cast_nullable_to_non_nullable
as List<Person>,
  ));
}


}

/// @nodoc


class PersonsFailed implements PersonsState {
  const PersonsFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of PersonsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonsFailedCopyWith<PersonsFailed> get copyWith => _$PersonsFailedCopyWithImpl<PersonsFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonsFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PersonsState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PersonsFailedCopyWith<$Res> implements $PersonsStateCopyWith<$Res> {
  factory $PersonsFailedCopyWith(PersonsFailed value, $Res Function(PersonsFailed) _then) = _$PersonsFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PersonsFailedCopyWithImpl<$Res>
    implements $PersonsFailedCopyWith<$Res> {
  _$PersonsFailedCopyWithImpl(this._self, this._then);

  final PersonsFailed _self;
  final $Res Function(PersonsFailed) _then;

/// Create a copy of PersonsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PersonsFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of PersonsState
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
