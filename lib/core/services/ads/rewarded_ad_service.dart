import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../remote_config/remote_config_service.dart';
import 'ad_service.dart';
import 'ad_unit_ids.dart';

part 'rewarded_ad_service.g.dart';

enum RewardedAdResult {
  /// 끝까지 봤다. 티켓은 서버가 구글의 알림을 받아 넣는다
  earned,

  /// 중간에 닫았거나, 불러오는 사이 화면을 떠났다
  dismissed,

  /// 광고를 불러오거나 띄우지 못했다
  unavailable,
}

/// 불러온 보상형 광고 1건 — google_mobile_ads SDK 경계
abstract class LoadedRewarded {
  /// 광고를 띄우고 닫힐 때 결과를 돌려준다.
  Future<RewardedAdResult> show();

  void dispose();
}

/// 보상형 광고 로더. [userId]는 서버가 지급 대상을 찾는 값이다. 실패하면 null
typedef RewardedLoader = Future<LoadedRewarded?> Function(
  String adUnitId,
  String userId,
);

@Riverpod(keepAlive: true)
RewardedAdService rewardedAdService(Ref ref) {
  final adService = ref.watch(adServiceProvider);
  return RewardedAdService(
    isAdsEnabled: () => RemoteConfigService.instance.adsEnabled,
    ensureInitialized: () async {
      await adService.initialize();
      return adService.isInitialized;
    },
  );
}

/// 광고 티켓용 보상형 광고
///
/// 미리 받아 두지 않고 누를 때 불러온다. 만료된 광고나 옛 계정 값이 남지 않는다.
class RewardedAdService {
  RewardedAdService({
    required bool Function() isAdsEnabled,
    required Future<bool> Function() ensureInitialized,
    RewardedLoader? loader,
    Duration loadTimeout = const Duration(seconds: 15),
  }) : _isAdsEnabled = isAdsEnabled,
       _ensureInitialized = ensureInitialized,
       _loader = loader ?? _loadGmaRewarded,
       _loadTimeout = loadTimeout;

  final bool Function() _isAdsEnabled;
  final Future<bool> Function() _ensureInitialized;
  final RewardedLoader _loader;
  final Duration _loadTimeout;

  /// 광고를 불러와 띄운다. 띄우기 직전 [canShow]가 false면 광고를 버린다.
  Future<RewardedAdResult> show({
    required String userId,
    required bool Function() canShow,
  }) async {
    if (!_isAdsEnabled()) return RewardedAdResult.unavailable;

    var timedOut = false;
    Future<LoadedRewarded?> load() async {
      if (!await _ensureInitialized() || timedOut) return null;
      final ad = await _loader(AdUnitIds.ticketRewarded, userId);
      if (!timedOut) return ad;
      ad?.dispose();
      return null;
    }

    try {
      final ad = await load().timeout(
        _loadTimeout,
        onTimeout: () {
          timedOut = true;
          return null;
        },
      );
      if (ad == null) return RewardedAdResult.unavailable;
      if (!canShow()) {
        ad.dispose();
        return RewardedAdResult.dismissed;
      }
      return await ad.show();
    } catch (e) {
      debugPrint('[RewardedAdService] ⚠️ 보상형 광고 실패: $e');
      return RewardedAdResult.unavailable;
    }
  }
}

// ============================================================
// google_mobile_ads 실제 구현 (시스템 경계 — 단위 테스트 대상 아님)
// ============================================================

Future<LoadedRewarded?> _loadGmaRewarded(String adUnitId, String userId) async {
  final loading = Completer<RewardedAd?>();
  await RewardedAd.load(
    adUnitId: adUnitId,
    request: const AdRequest(),
    rewardedAdLoadCallback: RewardedAdLoadCallback(
      onAdLoaded: loading.complete,
      onAdFailedToLoad: (error) {
        debugPrint(
          '[RewardedAdService] ⚠️ 로드 실패: code=${error.code}, ${error.message}',
        );
        loading.complete(null);
      },
    ),
  );
  final ad = await loading.future;
  if (ad == null) return null;
  await ad.setServerSideOptions(ServerSideVerificationOptions(userId: userId));
  return _GmaLoadedRewarded(ad);
}

class _GmaLoadedRewarded implements LoadedRewarded {
  _GmaLoadedRewarded(this._ad);

  final RewardedAd _ad;

  @override
  Future<RewardedAdResult> show() async {
    final closed = Completer<RewardedAdResult>();
    var earned = false;
    void finish(RewardedAdResult result) {
      if (!closed.isCompleted) closed.complete(result);
    }

    _ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        finish(earned ? RewardedAdResult.earned : RewardedAdResult.dismissed);
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        debugPrint('[RewardedAdService] ⚠️ 표시 실패: ${error.message}');
        ad.dispose();
        finish(RewardedAdResult.unavailable);
      },
    );
    await _ad.show(onUserEarnedReward: (_, _) => earned = true);
    return closed.future;
  }

  @override
  void dispose() => unawaited(_ad.dispose());
}
