// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReportRequestModel _$ReportRequestModelFromJson(Map<String, dynamic> json) =>
    _ReportRequestModel(
      gameId: (json['gameId'] as num).toInt(),
      reportedParticipantId: (json['reportedParticipantId'] as num).toInt(),
      messageContent: json['messageContent'] as String,
      reportType: json['reportType'] as String,
      etcReason: json['etcReason'] as String?,
    );

Map<String, dynamic> _$ReportRequestModelToJson(_ReportRequestModel instance) =>
    <String, dynamic>{
      'gameId': instance.gameId,
      'reportedParticipantId': instance.reportedParticipantId,
      'messageContent': instance.messageContent,
      'reportType': instance.reportType,
      'etcReason': instance.etcReason,
    };

_CommunityPostReportRequestModel _$CommunityPostReportRequestModelFromJson(
  Map<String, dynamic> json,
) => _CommunityPostReportRequestModel(
  postId: (json['postId'] as num).toInt(),
  reportType: json['reportType'] as String,
  etcReason: json['etcReason'] as String?,
);

Map<String, dynamic> _$CommunityPostReportRequestModelToJson(
  _CommunityPostReportRequestModel instance,
) => <String, dynamic>{
  'postId': instance.postId,
  'reportType': instance.reportType,
  'etcReason': instance.etcReason,
};

_CommunityCommentReportRequestModel
_$CommunityCommentReportRequestModelFromJson(Map<String, dynamic> json) =>
    _CommunityCommentReportRequestModel(
      commentId: (json['commentId'] as num).toInt(),
      reportType: json['reportType'] as String,
      etcReason: json['etcReason'] as String?,
    );

Map<String, dynamic> _$CommunityCommentReportRequestModelToJson(
  _CommunityCommentReportRequestModel instance,
) => <String, dynamic>{
  'commentId': instance.commentId,
  'reportType': instance.reportType,
  'etcReason': instance.etcReason,
};

_CommunityChatReportRequestModel _$CommunityChatReportRequestModelFromJson(
  Map<String, dynamic> json,
) => _CommunityChatReportRequestModel(
  chatMessageId: (json['chatMessageId'] as num).toInt(),
  reportType: json['reportType'] as String,
  etcReason: json['etcReason'] as String?,
);

Map<String, dynamic> _$CommunityChatReportRequestModelToJson(
  _CommunityChatReportRequestModel instance,
) => <String, dynamic>{
  'chatMessageId': instance.chatMessageId,
  'reportType': instance.reportType,
  'etcReason': instance.etcReason,
};
