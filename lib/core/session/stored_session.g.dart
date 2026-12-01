// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoredSession _$StoredSessionFromJson(Map<String, dynamic> json) =>
    _StoredSession(
      accessToken: json['accessToken'] as String,
      login: json['login'] as String,
      refreshToken: json['refreshToken'] as String?,
      lastName: json['lastName'] as String?,
      email: json['email'] as String?,
    );

Map<String, dynamic> _$StoredSessionToJson(_StoredSession instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'login': instance.login,
      'refreshToken': instance.refreshToken,
      'lastName': instance.lastName,
      'email': instance.email,
    };
