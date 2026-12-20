// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arrest_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArrestResponseModel _$ArrestResponseModelFromJson(Map<String, dynamic> json) =>
    _ArrestResponseModel(
      robberNickname: json['robberNickname'] as String,
      remainingThieves: (json['remainingThieves'] as num).toInt(),
    );

Map<String, dynamic> _$ArrestResponseModelToJson(
  _ArrestResponseModel instance,
) => <String, dynamic>{
  'robberNickname': instance.robberNickname,
  'remainingThieves': instance.remainingThieves,
};
