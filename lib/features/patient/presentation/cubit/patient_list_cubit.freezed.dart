// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'patient_list_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PatientListState {

 List<PatientEntity> get patients; bool get isLoading; bool get isActionInProgress; String? get errorMessage; int? get lastCreatedPatientId;
/// Create a copy of PatientListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PatientListStateCopyWith<PatientListState> get copyWith => _$PatientListStateCopyWithImpl<PatientListState>(this as PatientListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PatientListState&&const DeepCollectionEquality().equals(other.patients, patients)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isActionInProgress, isActionInProgress) || other.isActionInProgress == isActionInProgress)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.lastCreatedPatientId, lastCreatedPatientId) || other.lastCreatedPatientId == lastCreatedPatientId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(patients),isLoading,isActionInProgress,errorMessage,lastCreatedPatientId);

@override
String toString() {
  return 'PatientListState(patients: $patients, isLoading: $isLoading, isActionInProgress: $isActionInProgress, errorMessage: $errorMessage, lastCreatedPatientId: $lastCreatedPatientId)';
}


}

/// @nodoc
abstract mixin class $PatientListStateCopyWith<$Res>  {
  factory $PatientListStateCopyWith(PatientListState value, $Res Function(PatientListState) _then) = _$PatientListStateCopyWithImpl;
@useResult
$Res call({
 List<PatientEntity> patients, bool isLoading, bool isActionInProgress, String? errorMessage, int? lastCreatedPatientId
});




}
/// @nodoc
class _$PatientListStateCopyWithImpl<$Res>
    implements $PatientListStateCopyWith<$Res> {
  _$PatientListStateCopyWithImpl(this._self, this._then);

  final PatientListState _self;
  final $Res Function(PatientListState) _then;

/// Create a copy of PatientListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? patients = null,Object? isLoading = null,Object? isActionInProgress = null,Object? errorMessage = freezed,Object? lastCreatedPatientId = freezed,}) {
  return _then(_self.copyWith(
patients: null == patients ? _self.patients : patients // ignore: cast_nullable_to_non_nullable
as List<PatientEntity>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isActionInProgress: null == isActionInProgress ? _self.isActionInProgress : isActionInProgress // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,lastCreatedPatientId: freezed == lastCreatedPatientId ? _self.lastCreatedPatientId : lastCreatedPatientId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PatientListState].
extension PatientListStatePatterns on PatientListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PatientListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PatientListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PatientListState value)  $default,){
final _that = this;
switch (_that) {
case _PatientListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PatientListState value)?  $default,){
final _that = this;
switch (_that) {
case _PatientListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PatientEntity> patients,  bool isLoading,  bool isActionInProgress,  String? errorMessage,  int? lastCreatedPatientId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PatientListState() when $default != null:
return $default(_that.patients,_that.isLoading,_that.isActionInProgress,_that.errorMessage,_that.lastCreatedPatientId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PatientEntity> patients,  bool isLoading,  bool isActionInProgress,  String? errorMessage,  int? lastCreatedPatientId)  $default,) {final _that = this;
switch (_that) {
case _PatientListState():
return $default(_that.patients,_that.isLoading,_that.isActionInProgress,_that.errorMessage,_that.lastCreatedPatientId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PatientEntity> patients,  bool isLoading,  bool isActionInProgress,  String? errorMessage,  int? lastCreatedPatientId)?  $default,) {final _that = this;
switch (_that) {
case _PatientListState() when $default != null:
return $default(_that.patients,_that.isLoading,_that.isActionInProgress,_that.errorMessage,_that.lastCreatedPatientId);case _:
  return null;

}
}

}

/// @nodoc


class _PatientListState extends PatientListState {
  const _PatientListState({final  List<PatientEntity> patients = const [], this.isLoading = false, this.isActionInProgress = false, this.errorMessage, this.lastCreatedPatientId}): _patients = patients,super._();
  

 final  List<PatientEntity> _patients;
@override@JsonKey() List<PatientEntity> get patients {
  if (_patients is EqualUnmodifiableListView) return _patients;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_patients);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isActionInProgress;
@override final  String? errorMessage;
@override final  int? lastCreatedPatientId;

/// Create a copy of PatientListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PatientListStateCopyWith<_PatientListState> get copyWith => __$PatientListStateCopyWithImpl<_PatientListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PatientListState&&const DeepCollectionEquality().equals(other._patients, _patients)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isActionInProgress, isActionInProgress) || other.isActionInProgress == isActionInProgress)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.lastCreatedPatientId, lastCreatedPatientId) || other.lastCreatedPatientId == lastCreatedPatientId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_patients),isLoading,isActionInProgress,errorMessage,lastCreatedPatientId);

@override
String toString() {
  return 'PatientListState(patients: $patients, isLoading: $isLoading, isActionInProgress: $isActionInProgress, errorMessage: $errorMessage, lastCreatedPatientId: $lastCreatedPatientId)';
}


}

/// @nodoc
abstract mixin class _$PatientListStateCopyWith<$Res> implements $PatientListStateCopyWith<$Res> {
  factory _$PatientListStateCopyWith(_PatientListState value, $Res Function(_PatientListState) _then) = __$PatientListStateCopyWithImpl;
@override @useResult
$Res call({
 List<PatientEntity> patients, bool isLoading, bool isActionInProgress, String? errorMessage, int? lastCreatedPatientId
});




}
/// @nodoc
class __$PatientListStateCopyWithImpl<$Res>
    implements _$PatientListStateCopyWith<$Res> {
  __$PatientListStateCopyWithImpl(this._self, this._then);

  final _PatientListState _self;
  final $Res Function(_PatientListState) _then;

/// Create a copy of PatientListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? patients = null,Object? isLoading = null,Object? isActionInProgress = null,Object? errorMessage = freezed,Object? lastCreatedPatientId = freezed,}) {
  return _then(_PatientListState(
patients: null == patients ? _self._patients : patients // ignore: cast_nullable_to_non_nullable
as List<PatientEntity>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isActionInProgress: null == isActionInProgress ? _self.isActionInProgress : isActionInProgress // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,lastCreatedPatientId: freezed == lastCreatedPatientId ? _self.lastCreatedPatientId : lastCreatedPatientId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
