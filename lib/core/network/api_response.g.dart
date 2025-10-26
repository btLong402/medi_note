// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApiResponse<T> _$ApiResponseFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _ApiResponse<T>(
  data: _$nullableGenericFromJson(json['data'], fromJsonT),
  message: json['message'] as String?,
  success: json['success'] as bool?,
  statusCode: (json['statusCode'] as num?)?.toInt(),
  pagination: json['pagination'] == null
      ? null
      : PaginationData.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ApiResponseToJson<T>(
  _ApiResponse<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'data': _$nullableGenericToJson(instance.data, toJsonT),
  'message': instance.message,
  'success': instance.success,
  'statusCode': instance.statusCode,
  'pagination': instance.pagination,
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);

_PaginationData _$PaginationDataFromJson(Map<String, dynamic> json) =>
    _PaginationData(
      currentPage: (json['currentPage'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
      totalRecords: (json['totalRecords'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PaginationDataToJson(_PaginationData instance) =>
    <String, dynamic>{
      'currentPage': instance.currentPage,
      'size': instance.size,
      'totalRecords': instance.totalRecords,
      'totalPages': instance.totalPages,
    };
