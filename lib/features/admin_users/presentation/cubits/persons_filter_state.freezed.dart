// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'persons_filter_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PersonsFilterState {

 PersonGroup get group; String get query;
/// Create a copy of PersonsFilterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonsFilterStateCopyWith<PersonsFilterState> get copyWith => _$PersonsFilterStateCopyWithImpl<PersonsFilterState>(this as PersonsFilterState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PersonsFilterState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonsFilterState&&(identical(other.group, _this.group) || other.group == _this.group)&&(identical(other.query, _this.query) || other.query == _this.query));
}


@override
int get hashCode {
  final _this = this as PersonsFilterState;
  return Object.hash(runtimeType,_this.group,_this.query);
}

@override
String toString() {
  final _this = this as PersonsFilterState;
  return 'PersonsFilterState(group: ${_this.group}, query: ${_this.query})';
}


}

/// @nodoc
abstract mixin class $PersonsFilterStateCopyWith<$Res>  {
  factory $PersonsFilterStateCopyWith(PersonsFilterState value, $Res Function(PersonsFilterState) _then) = _$PersonsFilterStateCopyWithImpl;
@useResult
$Res call({
 PersonGroup group, String query
});




}
/// @nodoc
class _$PersonsFilterStateCopyWithImpl<$Res>
    implements $PersonsFilterStateCopyWith<$Res> {
  _$PersonsFilterStateCopyWithImpl(this._self, this._then);

  final PersonsFilterState _self;
  final $Res Function(PersonsFilterState) _then;

/// Create a copy of PersonsFilterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? group = null,Object? query = null,}) {
  return _then(PersonsFilterState(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as PersonGroup,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonsFilterState].
extension PersonsFilterStatePatterns on PersonsFilterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonsFilterState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonsFilterState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonsFilterState value)  $default,){
final _that = this;
switch (_that) {
case _PersonsFilterState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonsFilterState value)?  $default,){
final _that = this;
switch (_that) {
case _PersonsFilterState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PersonGroup group,  String query)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonsFilterState() when $default != null:
return $default(_that.group,_that.query);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PersonGroup group,  String query)  $default,) {final _that = this;
switch (_that) {
case _PersonsFilterState():
return $default(_that.group,_that.query);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PersonGroup group,  String query)?  $default,) {final _that = this;
switch (_that) {
case _PersonsFilterState() when $default != null:
return $default(_that.group,_that.query);case _:
  return null;

}
}

}

/// @nodoc


class _PersonsFilterState extends PersonsFilterState {
  const _PersonsFilterState({this.group = PersonGroup.all, this.query = ''}): super._();
  

@override@JsonKey() final  PersonGroup group;
@override@JsonKey() final  String query;

/// Create a copy of PersonsFilterState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonsFilterStateCopyWith<_PersonsFilterState> get copyWith => __$PersonsFilterStateCopyWithImpl<_PersonsFilterState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonsFilterState&&(identical(other.group, group) || other.group == group)&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,group,query);
}

@override
String toString() {
    return 'PersonsFilterState(group: $group, query: $query)';
}


}

/// @nodoc
abstract mixin class _$PersonsFilterStateCopyWith<$Res> implements $PersonsFilterStateCopyWith<$Res> {
  factory _$PersonsFilterStateCopyWith(_PersonsFilterState value, $Res Function(_PersonsFilterState) _then) = __$PersonsFilterStateCopyWithImpl;
@override @useResult
$Res call({
 PersonGroup group, String query
});




}
/// @nodoc
class __$PersonsFilterStateCopyWithImpl<$Res>
    implements _$PersonsFilterStateCopyWith<$Res> {
  __$PersonsFilterStateCopyWithImpl(this._self, this._then);

  final _PersonsFilterState _self;
  final $Res Function(_PersonsFilterState) _then;

/// Create a copy of PersonsFilterState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? group = null,Object? query = null,}) {
  return _then(_PersonsFilterState(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as PersonGroup,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
