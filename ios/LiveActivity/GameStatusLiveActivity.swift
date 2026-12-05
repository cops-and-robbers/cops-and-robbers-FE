import ActivityKit
import SwiftUI
import WidgetKit

@main
struct LiveActivityBundle: WidgetBundle {
  var body: some Widget {
    GameStatusLiveActivity()
  }
}

struct GameStatusLiveActivity: Widget {
  var body: some WidgetConfiguration {
    ActivityConfiguration(for: GameStatusAttributes.self) { context in
      GameStatusCard(
        model: context.cardModel,
        appIcon: context.appIcon,
        character: context.character
      )
      .activityBackgroundTint(context.theme.background)
      .activitySystemActionForegroundColor(context.theme.primary)
    } dynamicIsland: { context in
      // 다이내믹 아일랜드 배경은 항상 검정 — 팀과 무관하게 밝은 글자, 강조색만 팀을 따른다.
      let accent = context.theme.accent
      return DynamicIsland {
        // 펼침 위쪽은 아일랜드 모서리가 둥글어 붙여 두면 잘린다 — 좌우·위로 띄운다.
        DynamicIslandExpandedRegion(.leading) {
          context.islandCharacter
            .frame(height: 44)
            .padding(.leading, 8)
            .padding(.top, 8)
        }
        DynamicIslandExpandedRegion(.trailing) {
          if context.isStale {
            Text(context.attributes.gameOverLabel)
              .font(.cardFont(15))
              .foregroundColor(.white)
          } else {
            // 타이머는 최대 폭을 잡고 왼쪽 정렬돼 가운데에 떠 보이므로, 오른쪽 끝에 붙이고 무엇의 숫자인지 라벨을 위에 단다.
            VStack(alignment: .trailing, spacing: 2) {
              Text(context.attributes.remainingTimeLabel)
                .font(.cardFont(12))
                .foregroundColor(Color(hex: 0x93A2B3))  // AppColors.black400
              CountdownText(until: context.state.endAt)
                .font(.cardFont(24))
                .foregroundColor(accent)
                .multilineTextAlignment(.trailing)
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(.trailing, 8)
            .padding(.top, 8)
          }
        }
        DynamicIslandExpandedRegion(.bottom) {
          if !context.isStale {
            IslandDetail(context: context, accent: accent)
          }
        }
      } compactLeading: {
        context.islandCharacter
          .frame(width: 22, height: 22)
      } compactTrailing: {
        if context.isStale {
          Image(systemName: "flag.checkered")
            .foregroundColor(accent)
        } else {
          // 타이머 Text는 폭을 주지 않으면 가능한 최대 폭을 잡아 아일랜드가 화면 끝까지 늘어난다.
          // 52 = 최대 게임 시간(180분)의 "2:59:59"가 들어가는 폭. 카드가 사라지던 원인은 frame이 아니었다(archiveTooLarge).
          CountdownText(until: context.state.endAt)
            .font(.cardFont(14))
            .foregroundColor(accent)
            .multilineTextAlignment(.trailing)
            .frame(maxWidth: 52)
        }
      } minimal: {
        context.character
          .resizable()
          .scaledToFit()
          .frame(width: 22, height: 22)
      }
    }
  }
}

/// 다이내믹 아일랜드 펼침 아래쪽 — 남은 도둑·위치 공개와 진행 막대.
private struct IslandDetail: View {
  let context: ActivityViewContext<GameStatusAttributes>
  let accent: Color

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      HStack(spacing: 10) {
        if let alive = context.state.aliveRobbers {
          Text(
            "\(context.attributes.remainingRobbersLabel) "
              + robbersCount(alive: alive, total: context.state.totalRobbers)
          )
        }
        if let reveal = context.state.nextRevealAt {
          HStack(spacing: 4) {
            Text(context.attributes.locationRevealLabel)
            CountdownText(until: reveal)
          }
        }
      }
      .font(.cardFont(13))
      .foregroundColor(Color(hex: 0x93A2B3))  // AppColors.black400 — 어두운 배경의 보조 글자
      // 구역 축소 (#668) — 아일랜드는 폭이 좁아 아랫줄에 둔다
      if let label = context.state.shrinkLabel, let at = context.state.nextShrinkAt {
        HStack(spacing: 4) {
          Text(label)
          CountdownText(until: at)
        }
        .font(.cardFont(13))
        .foregroundColor(Color(hex: 0x93A2B3))  // AppColors.black400
      }
      ProgressView(
        timerInterval: context.state.startAt...max(context.state.startAt, context.state.endAt),
        countsDown: false
      ) {
        EmptyView()
      } currentValueLabel: {
        EmptyView()
      }
      .tint(accent)
    }
  }
}

extension ActivityViewContext where Attributes == GameStatusAttributes {
  var cardModel: GameStatusCardModel {
    GameStatusCardModel(
      title: attributes.title,
      teamLabel: state.teamLabel ?? attributes.teamLabel,
      remainingTimeLabel: attributes.remainingTimeLabel,
      remainingRobbersLabel: attributes.remainingRobbersLabel,
      locationRevealLabel: attributes.locationRevealLabel,
      gameOverLabel: attributes.gameOverLabel,
      theme: theme,
      startAt: state.startAt,
      endAt: state.endAt,
      nextRevealAt: state.nextRevealAt,
      aliveRobbers: state.aliveRobbers,
      totalRobbers: state.totalRobbers,
      isStale: isStale,
      shrinkLabel: state.shrinkLabel,
      nextShrinkAt: state.nextShrinkAt
    )
  }

  /// 앱 아이콘은 언어마다 글자가 달라(경도 / Cops and Robbers) 앱 언어로 고른다.
  var appIcon: Image {
    let code = ["ko", "ja"].contains(attributes.localeCode) ? attributes.localeCode : "en"
    return Image("app_icon_\(code)")
  }

  /// 팀·테마는 state가 우선(감염으로 게임 중에 바뀐다, #757). 없으면 처음 만들 때의 팀 값.
  var theme: GameStatusTheme {
    .of(
      isDark: state.isDark ?? attributes.isRobberTeam,
      accent: state.accentArgb.map { Color(hex: UInt32(truncatingIfNeeded: $0) & 0xFFFFFF) }
    )
  }

  var character: Image {
    let fallback = attributes.isRobberTeam ? "robber" : "police"
    // 모르는 이름(새 모드를 모르는 확장 기능)은 그림이 비지 않게 기존 그림으로 둔다.
    let key = state.characterKey.flatMap { ["police", "robber", "zombie", "survivor"].contains($0) ? $0 : nil }
    return Image("character_\(key ?? fallback)")
  }

  /// 아일랜드 왼쪽에 두는 캐릭터 — 그림이 왼쪽을 보고 있어 좌우를 뒤집어 아일랜드 안쪽을 보게 한다.
  /// 잠금 화면 카드는 캐릭터가 오른쪽 끝이라 원본 방향이 이미 안쪽이다.
  var islandCharacter: some View {
    character
      .resizable()
      .scaledToFit()
      .scaleEffect(x: -1, y: 1)
  }
}

// 프리뷰 전용 샘플 — 실제 문구는 Dart(ARB)가 넘긴다. stale은 previewContext(_:isStale:viewKind:)(iOS 16.2+)로 주입.
struct GameStatusLiveActivity_Previews: PreviewProvider {
  static func attributes(robber: Bool) -> GameStatusAttributes {
    GameStatusAttributes(
      title: "경찰과도둑",
      remainingTimeLabel: "남은 시간",
      remainingRobbersLabel: "남은 도둑",
      locationRevealLabel: "위치 공개",
      gameOverLabel: "게임 종료",
      isRobberTeam: robber,
      teamLabel: robber ? "도둑" : "경찰",
      localeCode: "ko"
    )
  }
  static let normal = GameStatusAttributes.ContentState(
    startAt: .now.addingTimeInterval(-10 * 60),
    endAt: .now.addingTimeInterval(20 * 60),
    nextRevealAt: .now.addingTimeInterval(3 * 60),
    aliveRobbers: 3,
    totalRobbers: 5
  )
  static let noRobbers = GameStatusAttributes.ContentState(
    startAt: normal.startAt, endAt: normal.endAt, nextRevealAt: normal.nextRevealAt,
    aliveRobbers: nil, totalRobbers: nil
  )
  /// 좀비 모드: 감염자가 명단에서 빠져 전체 수 없이 남은 생존자 수만 온다
  static let zombieRoom = GameStatusAttributes.ContentState(
    startAt: normal.startAt, endAt: normal.endAt, nextRevealAt: normal.nextRevealAt,
    aliveRobbers: 7, totalRobbers: nil,
    teamLabel: "좀비", characterKey: "zombie", isDark: true, accentArgb: 0xFF73C9A6
  )
  /// 같은 방의 생존자 — 밝은 판·파랑 (감염되면 위 state로 바뀐다)
  static let survivorRoom = GameStatusAttributes.ContentState(
    startAt: normal.startAt, endAt: normal.endAt, nextRevealAt: normal.nextRevealAt,
    aliveRobbers: 7, totalRobbers: nil,
    teamLabel: "생존자", characterKey: "survivor", isDark: false, accentArgb: 0xFF0088FF
  )
  static let noReveal = GameStatusAttributes.ContentState(
    startAt: normal.startAt, endAt: normal.endAt, nextRevealAt: nil, aliveRobbers: 3, totalRobbers: 5
  )

  static var previews: some View {
    Group {
      attributes(robber: false).previewContext(normal, viewKind: .content)
        .previewDisplayName("경찰")
      attributes(robber: true).previewContext(normal, viewKind: .content)
        .previewDisplayName("도둑")
      attributes(robber: false).previewContext(noRobbers, viewKind: .content)
        .previewDisplayName("도둑 줄 없음 (이벤트 모드)")
      attributes(robber: false).previewContext(zombieRoom, viewKind: .content)
        .previewDisplayName("좀비 모드 — 좀비")
      attributes(robber: true).previewContext(survivorRoom, viewKind: .content)
        .previewDisplayName("좀비 모드 — 생존자")
      attributes(robber: true).previewContext(noReveal, viewKind: .content)
        .previewDisplayName("공개 줄 없음")
      attributes(robber: false).previewContext(normal, isStale: true, viewKind: .content)
        .previewDisplayName("stale — 게임 종료")
      attributes(robber: true).previewContext(normal, viewKind: .dynamicIsland(.expanded))
        .previewDisplayName("다이내믹 아일랜드 펼침")
      attributes(robber: false).previewContext(normal, isStale: true, viewKind: .dynamicIsland(.compact))
        .previewDisplayName("compact stale")
    }
  }
}
