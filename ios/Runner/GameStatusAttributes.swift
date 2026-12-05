import ActivityKit
import Foundation

/// 게임 현황 Live Activity의 데이터. 앱(Runner)과 확장 기능(LiveActivity)이 같이 컴파일한다.
///
/// 라벨은 Dart(ARB)가 만든 문구를 그대로 받는다 — 확장 기능에 문자열 리소스를 두지 않는다.
struct GameStatusAttributes: ActivityAttributes {
  public struct ContentState: Codable, Hashable {
    var startAt: Date
    var endAt: Date
    var nextRevealAt: Date?
    var aliveRobbers: Int?
    var totalRobbers: Int?
    /// 구역 축소를 켠 게임의 다음 축소 시각 (#668). 없으면 줄을 숨긴다. 이전 Activity도 디코딩되게 optional.
    var nextShrinkAt: Date? = nil
    /// 축소 카운트다운 앞 라벨. 게임 중에 앱을 업데이트해 이전 Activity를 이어받아도 보이도록
    /// attributes(처음 만들 때 고정)가 아니라 state에 둔다.
    var shrinkLabel: String? = nil
    /// 팀 표시·그림·테마 (#757). 좀비 모드는 게임 중 감염으로 팀이 바뀌므로 attributes(고정)가 아니라 state에 둔다.
    /// 없으면(이전 버전이 만든 Activity) attributes의 팀 값으로 그린다.
    var teamLabel: String? = nil
    var characterKey: String? = nil
    var isDark: Bool? = nil
    /// 강조색 ARGB — Dart가 AppColors 값을 그대로 넘긴다.
    var accentArgb: Int? = nil
  }

  var title: String
  var remainingTimeLabel: String
  var remainingRobbersLabel: String
  var locationRevealLabel: String
  var gameOverLabel: String
  /// 처음 만들 때의 팀·언어. 팀은 state에 값이 없을 때만 쓴다(#757) — 언어별 앱 아이콘은 여기서 고른다.
  var isRobberTeam: Bool
  var teamLabel: String
  var localeCode: String
  /// 재실행 시 같은 게임을 찾는다. 이전 버전의 Activity도 디코딩할 수 있게 optional.
  var gameId: Int? = nil
}
