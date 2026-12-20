// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agreement_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgreementRequestModel _$AgreementRequestModelFromJson(
  Map<String, dynamic> json,
) => _AgreementRequestModel(
  termsOfService: json['termsOfService'] as bool,
  privacyPolicy: json['privacyPolicy'] as bool,
  locationTerms: json['locationTerms'] as bool,
  marketing: json['marketing'] as bool,
);

Map<String, dynamic> _$AgreementRequestModelToJson(
  _AgreementRequestModel instance,
) => <String, dynamic>{
  'termsOfService': instance.termsOfService,
  'privacyPolicy': instance.privacyPolicy,
  'locationTerms': instance.locationTerms,
  'marketing': instance.marketing,
};
