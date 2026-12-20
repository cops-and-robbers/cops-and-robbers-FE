// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agreement_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgreementResponseModel _$AgreementResponseModelFromJson(
  Map<String, dynamic> json,
) => _AgreementResponseModel(
  termsOfServiceAgreed: json['termsOfServiceAgreed'] as bool,
  privacyPolicyAgreed: json['privacyPolicyAgreed'] as bool,
  locationTermsAgreed: json['locationTermsAgreed'] as bool,
  marketingAgreed: json['marketingAgreed'] as bool,
  termsAgreedAt: json['termsAgreedAt'] as String?,
  marketingAgreedAt: json['marketingAgreedAt'] as String?,
);

Map<String, dynamic> _$AgreementResponseModelToJson(
  _AgreementResponseModel instance,
) => <String, dynamic>{
  'termsOfServiceAgreed': instance.termsOfServiceAgreed,
  'privacyPolicyAgreed': instance.privacyPolicyAgreed,
  'locationTermsAgreed': instance.locationTermsAgreed,
  'marketingAgreed': instance.marketingAgreed,
  'termsAgreedAt': instance.termsAgreedAt,
  'marketingAgreedAt': instance.marketingAgreedAt,
};
