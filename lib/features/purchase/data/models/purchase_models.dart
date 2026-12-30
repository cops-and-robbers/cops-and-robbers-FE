import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_models.freezed.dart';
part 'purchase_models.g.dart';

// 서버 API는 아직 없다. 아래 모양은 앱이 제안한 안이다 (#768, #816).

/// `GET /api/purchases/account-token` 응답
@freezed
abstract class AccountTokenResponseModel with _$AccountTokenResponseModel {
  const factory AccountTokenResponseModel({required String accountToken}) =
      _AccountTokenResponseModel;

  factory AccountTokenResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AccountTokenResponseModelFromJson(json);
}

/// `GET /api/purchases/tickets` 응답
///
/// [count]는 프리미엄 티켓이고, 쓴 티켓이 환불되면 음수일 수 있다.
/// [adCount]는 광고 티켓, [adMax]는 모아 둘 수 있는 광고 티켓 수다.
/// [trialCount]는 처음 한 번 받는 맛보기 티켓이다. 모르는 서버면 0이다 (#818)
@freezed
abstract class TicketCountResponseModel with _$TicketCountResponseModel {
  const factory TicketCountResponseModel({
    required int count,
    @Default(0) int adCount,
    @Default(5) int adMax,
    @Default(0) int trialCount,
  }) = _TicketCountResponseModel;

  factory TicketCountResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TicketCountResponseModelFromJson(json);
}
