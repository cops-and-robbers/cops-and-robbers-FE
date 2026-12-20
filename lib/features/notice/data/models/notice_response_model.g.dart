// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoticeResponseModel _$NoticeResponseModelFromJson(Map<String, dynamic> json) =>
    _NoticeResponseModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      content: json['content'] as String,
      language: json['language'] as String?,
      requestedLanguage: json['requestedLanguage'] as String?,
      pinned: json['pinned'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$NoticeResponseModelToJson(
  _NoticeResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'content': instance.content,
  'language': instance.language,
  'requestedLanguage': instance.requestedLanguage,
  'pinned': instance.pinned,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};

_NoticeListResponseModel _$NoticeListResponseModelFromJson(
  Map<String, dynamic> json,
) => _NoticeListResponseModel(
  content: (json['content'] as List<dynamic>)
      .map((e) => NoticeResponseModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: PageInfoModel.fromJson(json['page'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NoticeListResponseModelToJson(
  _NoticeListResponseModel instance,
) => <String, dynamic>{
  'content': instance.content.map((e) => e.toJson()).toList(),
  'page': instance.page.toJson(),
};
