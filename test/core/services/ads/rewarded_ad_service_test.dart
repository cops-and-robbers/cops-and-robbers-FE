import 'dart:async';

import 'package:cops_and_robbers/core/services/ads/rewarded_ad_service.dart';
import 'package:flutter_test/flutter_test.dart';

/// 광고 SDK 경계 대체
class _FakeAd implements LoadedRewarded {
  int shown = 0;
  bool disposed = false;

  @override
  Future<RewardedAdResult> show() async {
    shown++;
    return RewardedAdResult.earned;
  }

  @override
  void dispose() => disposed = true;
}

void main() {
  RewardedAdService service({
    required RewardedLoader loader,
    bool adsEnabled = true,
    bool sdkReady = true,
    Duration loadTimeout = const Duration(seconds: 1),
  }) => RewardedAdService(
    isAdsEnabled: () => adsEnabled,
    ensureInitialized: () async => sdkReady,
    loader: loader,
    loadTimeout: loadTimeout,
  );

  test('ad_carries_the_players_token_when_shown', () async {
    final tokens = <String>[];
    final ad = _FakeAd();

    final result = await service(
      loader: (_, userId) async {
        tokens.add(userId);
        return ad;
      },
    ).show(userId: 'token-1', canShow: () => true);

    expect(result, RewardedAdResult.earned);
    expect(tokens, ['token-1']);
  });

  test('result_is_unavailable_when_no_ad_is_filled', () async {
    final result = await service(loader: (_, _) async => null)
        .show(userId: 't', canShow: () => true);

    expect(result, RewardedAdResult.unavailable);
  });

  test('result_is_unavailable_when_loading_throws', () async {
    final result = await service(
      loader: (_, _) async => throw StateError('sdk'),
    ).show(userId: 't', canShow: () => true);

    expect(result, RewardedAdResult.unavailable);
  });

  test('no_ad_is_shown_when_ads_are_switched_off', () async {
    final ad = _FakeAd();
    final result = await service(
      loader: (_, _) async => ad,
      adsEnabled: false,
    ).show(userId: 't', canShow: () => true);

    expect(result, RewardedAdResult.unavailable);
    expect(ad.shown, 0);
  });

  // 유럽에서 광고 동의를 거절했거나 SDK 초기화가 실패한 경우
  test('no_ad_is_shown_when_sdk_is_not_ready', () async {
    final ad = _FakeAd();
    final result = await service(
      loader: (_, _) async => ad,
      sdkReady: false,
    ).show(userId: 't', canShow: () => true);

    expect(result, RewardedAdResult.unavailable);
    expect(ad.shown, 0);
  });

  // 광고를 불러오는 사이 방장이 게임을 시작해 화면이 넘어간 상황
  test('loaded_ad_is_dropped_when_player_left_while_it_was_loading', () async {
    final ad = _FakeAd();
    final result = await service(loader: (_, _) async => ad)
        .show(userId: 't', canShow: () => false);

    expect(result, RewardedAdResult.dismissed);
    expect(ad.shown, 0);
    expect(ad.disposed, isTrue);
  });

  test('late_ad_is_dropped_when_loading_takes_too_long', () async {
    final ad = _FakeAd();
    final loading = Completer<LoadedRewarded?>();
    final result = await service(
      loader: (_, _) => loading.future,
      loadTimeout: const Duration(milliseconds: 10),
    ).show(userId: 't', canShow: () => true);
    expect(result, RewardedAdResult.unavailable);

    loading.complete(ad);
    await pumpEventQueue();

    expect(ad.shown, 0);
    expect(ad.disposed, isTrue);
  });

  test('player_is_not_stuck_when_sdk_never_finishes_starting', () async {
    final result = await RewardedAdService(
      isAdsEnabled: () => true,
      ensureInitialized: () => Completer<bool>().future,
      loader: (_, _) async => _FakeAd(),
      loadTimeout: const Duration(milliseconds: 10),
    ).show(userId: 't', canShow: () => true);

    expect(result, RewardedAdResult.unavailable);
  });
}
