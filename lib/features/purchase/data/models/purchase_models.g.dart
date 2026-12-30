// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchase_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountTokenResponseModel _$AccountTokenResponseModelFromJson(
  Map<String, dynamic> json,
) => _AccountTokenResponseModel(accountToken: json['accountToken'] as String);

Map<String, dynamic> _$AccountTokenResponseModelToJson(
  _AccountTokenResponseModel instance,
) => <String, dynamic>{'accountToken': instance.accountToken};

_TicketCountResponseModel _$TicketCountResponseModelFromJson(
  Map<String, dynamic> json,
) => _TicketCountResponseModel(
  count: (json['count'] as num).toInt(),
  adCount: (json['adCount'] as num?)?.toInt() ?? 0,
  adMax: (json['adMax'] as num?)?.toInt() ?? 5,
  trialCount: (json['trialCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TicketCountResponseModelToJson(
  _TicketCountResponseModel instance,
) => <String, dynamic>{
  'count': instance.count,
  'adCount': instance.adCount,
  'adMax': instance.adMax,
  'trialCount': instance.trialCount,
};
