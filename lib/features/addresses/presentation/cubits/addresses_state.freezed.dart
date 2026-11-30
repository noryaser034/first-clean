// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'addresses_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddressesState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddressesState()';
}


}

/// @nodoc
class $AddressesStateCopyWith<$Res>  {
$AddressesStateCopyWith(AddressesState _, $Res Function(AddressesState) __);
}


/// Adds pattern-matching-related methods to [AddressesState].
extension AddressesStatePatterns on AddressesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AddressesLoading value)?  loading,TResult Function( AddressesLoaded value)?  loaded,TResult Function( AddressesFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AddressesLoading() when loading != null:
return loading(_that);case AddressesLoaded() when loaded != null:
return loaded(_that);case AddressesFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AddressesLoading value)  loading,required TResult Function( AddressesLoaded value)  loaded,required TResult Function( AddressesFailed value)  failed,}){
final _that = this;
switch (_that) {
case AddressesLoading():
return loading(_that);case AddressesLoaded():
return loaded(_that);case AddressesFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AddressesLoading value)?  loading,TResult? Function( AddressesLoaded value)?  loaded,TResult? Function( AddressesFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AddressesLoading() when loading != null:
return loading(_that);case AddressesLoaded() when loaded != null:
return loaded(_that);case AddressesFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<Address> addresses,  int? selectedId)?  loaded,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AddressesLoading() when loading != null:
return loading();case AddressesLoaded() when loaded != null:
return loaded(_that.addresses,_that.selectedId);case AddressesFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<Address> addresses,  int? selectedId)  loaded,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case AddressesLoading():
return loading();case AddressesLoaded():
return loaded(_that.addresses,_that.selectedId);case AddressesFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<Address> addresses,  int? selectedId)?  loaded,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case AddressesLoading() when loading != null:
return loading();case AddressesLoaded() when loaded != null:
return loaded(_that.addresses,_that.selectedId);case AddressesFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AddressesLoading extends AddressesState {
  const AddressesLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AddressesState.loading()';
}


}




/// @nodoc


class AddressesLoaded extends AddressesState {
  const AddressesLoaded( List<Address> addresses, {this.selectedId}): _addresses = addresses,super._();
  

 final  List<Address> _addresses;
 List<Address> get addresses {
  if (_addresses is EqualUnmodifiableListView) return _addresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addresses);
}

 final  int? selectedId;

/// Create a copy of AddressesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressesLoadedCopyWith<AddressesLoaded> get copyWith => _$AddressesLoadedCopyWithImpl<AddressesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressesLoaded&&const DeepCollectionEquality().equals(other.addresses, _addresses)&&(identical(other.selectedId, selectedId) || other.selectedId == selectedId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_addresses),selectedId);
}

@override
String toString() {
    return 'AddressesState.loaded(addresses: $addresses, selectedId: $selectedId)';
}


}

/// @nodoc
abstract mixin class $AddressesLoadedCopyWith<$Res> implements $AddressesStateCopyWith<$Res> {
  factory $AddressesLoadedCopyWith(AddressesLoaded value, $Res Function(AddressesLoaded) _then) = _$AddressesLoadedCopyWithImpl;
@useResult
$Res call({
 List<Address> addresses, int? selectedId
});




}
/// @nodoc
class _$AddressesLoadedCopyWithImpl<$Res>
    implements $AddressesLoadedCopyWith<$Res> {
  _$AddressesLoadedCopyWithImpl(this._self, this._then);

  final AddressesLoaded _self;
  final $Res Function(AddressesLoaded) _then;

/// Create a copy of AddressesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? addresses = null,Object? selectedId = freezed,}) {
  return _then(AddressesLoaded(
null == addresses ? _self._addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<Address>,selectedId: freezed == selectedId ? _self.selectedId : selectedId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class AddressesFailed extends AddressesState {
  const AddressesFailed(this.failure): super._();
  

 final  Failure failure;

/// Create a copy of AddressesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressesFailedCopyWith<AddressesFailed> get copyWith => _$AddressesFailedCopyWithImpl<AddressesFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressesFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AddressesState.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AddressesFailedCopyWith<$Res> implements $AddressesStateCopyWith<$Res> {
  factory $AddressesFailedCopyWith(AddressesFailed value, $Res Function(AddressesFailed) _then) = _$AddressesFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AddressesFailedCopyWithImpl<$Res>
    implements $AddressesFailedCopyWith<$Res> {
  _$AddressesFailedCopyWithImpl(this._self, this._then);

  final AddressesFailed _self;
  final $Res Function(AddressesFailed) _then;

/// Create a copy of AddressesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AddressesFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of AddressesState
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
