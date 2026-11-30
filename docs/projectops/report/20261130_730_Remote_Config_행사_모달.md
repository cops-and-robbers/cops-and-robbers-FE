<!-- projectops:report -->
# 🚀 [기능추가][홈] Remote Config 행사 모달

## 개요

홈 화면에 들어오면 행사 안내 모달을 띄운다. 모양, 그림, 문구, 버튼, 이동할 곳, 기간, 다시 보지 않기 방식을 Remote Config `home_event_modal` 값 하나(JSON)로 바꾼다. 행사 때마다 앱을 배포하지 않기 위해서다. 값이 비어 있으면(기본) 아무것도 뜨지 않으므로, 이 버전이 나가도 어드민에서 값을 넣기 전까지는 지금과 같다.

기본 틀은 **카드형**(그림 + 칩 + 제목 + 설명 + 버튼)이다. 칸을 비우면 그 줄이 사라져서, 그림만 넣으면 이미지형, 그림을 빼면 글형이 된다. 그림형(`poster`), 꽉 찬 그림 + 버튼(`full`), 아래 시트(`position: bottom`)는 값 하나로 고른다.

## 기능 흐름

```mermaid
flowchart TD
    A(["앱을 켜고 홈 진입"]) --> B["안전 안내 닫힘 + 진행 중 게임 확인 끝"]
    B --> C{"이번 실행에서 이미 확인?"}
    C -->|예| Z(["띄우지 않음"])
    C -->|아니오| D{"값을 읽을 수 있음?"}
    D -->|아니오| Z
    D -->|예| E{"기간 안 + 다시 보지 않기 기록 없음?"}
    E -->|아니오| Z
    E -->|예| F{"그림이 있음?"}
    F -->|예| G{"그림 받기 성공?"}
    G -->|아니오| Z
    G -->|예| H{"아직 홈이 맨 위?"}
    F -->|아니오| H
    H -->|아니오| Z
    H -->|예| I(["모달 표시"])
    I -->|버튼·그림| J(["앱 안 화면 또는 https 주소로 이동"])
    I -->|다시 보지 않기| K(["기록 저장"])
    I -->|닫기·바깥·뒤로| L(["기록 없이 닫기"])
```

## 설정값

`home_event_modal` (String, JSON). 기본값은 빈 문자열이다.

```json
{
  "id": "xmas-2026",
  "style": "card",
  "position": "center",
  "image": {"url": "https://...", "ratio": "16:9"},
  "badge": {"ko": "12.20 (토) ~ 12.25 (목)"},
  "title": {"ko": "...", "en": "...", "ja": "..."},
  "body": {"ko": "..."},
  "button": {"label": {"ko": "보러 가기"}, "link": "/community"},
  "dismiss": "forever",
  "from": "2026-12-20T00:00:00+09:00",
  "until": "2026-12-26T00:00:00+09:00"
}
```

| 칸 | 값 | 비우면 |
|---|---|---|
| `id` | 행사 식별값. 바뀌면 닫았던 사람에게도 다시 뜬다 | 띄우지 않음 |
| `style` | `card`(기본) · `poster` · `full` | 카드 |
| `position` | `center`(기본) · `bottom` | 가운데 |
| `image.url` | https 그림 주소 | 그림 칸 숨김. `poster`·`full`은 띄우지 않음 |
| `image.ratio` | `16:9`(기본) · `4:5` · `1:1` | 16:9 |
| `badge` · `title` · `body` | 언어별 문구 | 그 줄 숨김. 그림도 제목도 없으면 띄우지 않음 |
| `button.label` | 언어별 버튼 글자 | 버튼 숨김(`poster`는 그림을 누르면 이동) |
| `button.link` | 앱 안 경로 또는 https 주소 | 버튼 숨김 |
| `dismiss` | `forever`(다시 보지 않기) · `today`(오늘은 다시 보지 않기) · `none`(닫기만) | forever |
| `from` · `until` | ISO 8601 시각 | 그쪽 기간이 열려 있음 |

**이동할 수 있는 앱 안 화면**: `/home`, `/home/notices`, `/home/create-session`, `/community`, `/community/create`, `/community/{모집글 번호}`, `/mypage`, `/mypage/credits`. 그 밖의 경로는 버튼을 숨긴다. 탭 첫 화면(`/home`, `/community`, `/mypage`)은 탭을 바꾸고, 나머지는 위에 쌓는다.

**언어**: 사용자 언어 → 영어 → 한국어 순서로 찾는다.

## 변경 사항

### 설정 읽기와 규칙
- `lib/features/session/domain/entities/home_event_modal.dart` (신규): 모달 엔티티와 모양·자리·다시 보지 않기·비율 enum, 언어별 문구(`LocalizedText`)
- `lib/features/session/domain/entities/home_event_link.dart` (신규): 이동할 곳. 앱 안 허용 경로와 https만 받는다
- `lib/features/session/domain/home_event_rules.dart` (신규): 기간과 다시 보지 않기 기록으로 띄울지 판단
- `lib/features/session/data/models/home_event_modal_model.dart` (신규): JSON을 읽어 엔티티로. 모르는 값은 기본값, 띄울 수 없는 값은 null
- `lib/features/session/data/datasources/home_event_local_datasource.dart` (신규): 닫은 기록(SharedPreferences). 다시 보지 않기는 최근 20개 id, 오늘은 다시 보지 않기는 마지막 하나
- `lib/core/services/remote_config/remote_config_keys.dart`, `remote_config_service.dart`: `home_event_modal` 키, 기본값, getter

### 화면
- `lib/features/session/presentation/widgets/home_event_modal_view.dart` (신규): 카드·그림형·꽉 찬 그림, 가운데·아래 시트
- `lib/features/session/presentation/pages/home_page.dart`: 안전 안내를 닫고 진행 중 게임 확인이 끝난 뒤 행사 모달을 띄운다. 로그아웃 때 "이번 실행에서 확인함" 표시를 함께 지운다
- `lib/l10n/app_{ko,en,ja}.arb`: `homeEventDontShowAgain`(다시 보지 않기), `homeEventSemanticsLabel`(행사 안내). 닫기와 오늘은 다시 보지 않기는 기존 키를 쓴다

### 테스트
- `test/features/session/data/models/home_event_modal_model_test.dart` (9개): 전체 칸, 기본값, 빈 값·JSON 아님, id 없음, 그림형인데 그림 없음, 그림도 제목도 없음, http 그림, 허용하지 않는 링크, 모르는 모양
- `test/features/session/domain/home_event_rules_test.dart` (15개): 다시 보지 않기·오늘·닫기만, 다른 행사로 바뀜, 기간, 언어 대체 순서, 링크 허용 목록, 탭 첫 화면
- `test/features/session/data/datasources/home_event_local_datasource_test.dart` (4개): 다시 켜도 기록 유지, 다음 행사는 뜸, 날짜가 바뀌면 오늘 기록 풀림, 기록 개수 제한
- `test/features/session/presentation/widgets/home_event_modal_view_test.dart` (7개): 칸 채움과 숨김, 아래 띠 세 가지, 언어, 다른 화면이 올라오면 닫힘

## 주요 구현 내용

- **값 하나(JSON)로 묶었다.** 이슈에서는 값 네 개(`modal_enabled` 등)를 제안했지만, 문구가 언어별로 늘고 모양·버튼·기간까지 들어가면 값이 열 개를 넘는다. 어드민이 한 번에 저장해도 앱이 그 사이 값을 섞어 읽지 않게 하나로 묶었다. 켜고 끄기는 값을 비우거나 채우는 것으로 한다.
- **칸이 비면 줄이 사라진다.** 웹 행사 설정(dongsim-web `lib/event/settings.ts`)과 같은 규칙이다. 그래서 모양 다섯 가지를 따로 만들지 않고 카드 하나와 그림형 두 가지로 덮는다.
- **그림은 다 받은 뒤 띄운다.** 그림을 못 받으면 띄우지 않는다(이슈 요구). 빈 카드가 뜨거나 그림이 늦게 채워지며 카드가 커지는 것도 막는다.
- **창이 겹치지 않게 순서를 정했다.** 안전 안내가 뜨는 날에는 그것을 닫은 뒤에, 진행 중 게임으로 보내는 경우에는 띄우지 않는다. 그림을 받는 사이 다른 탭으로 갔어도 띄우지 않는다.
- **다른 화면이 모달 위로 올라오면 모달을 닫는다.** 초대 링크로 대기방에 가거나, 알림으로 모집글을 열거나, 점검 화면으로 바뀌면 그 화면이 모달 위에 쌓인다. 그대로 두면 돌아왔을 때 지난 모달이 다시 보여서, 라우터가 바뀔 때마다 모달이 맨 위가 아니면 지운다(닫기로 본다).
- **이번 실행에 한 번만 본다.** 홈 탭을 오갈 때마다 다시 뜨지 않게, 안전 안내와 같은 방식(정적 표시)을 썼다.
- **이동할 곳은 허용 목록만.** 어드민에 잘못 적은 경로로 빈 화면이 뜨거나, 게임·대기방처럼 참가 상태가 필요한 화면에 들어가는 것을 막는다.
- **디자인 토큰.** 카드 틀은 `DialogCard`와 같은 값(좌우 36, 모서리 24, 안쪽 24, 흰 배경), 가운데는 공용 다이얼로그 애니메이션과 배리어(`DialogAnimation`), 버튼은 `AppButton`, 글자는 `AppTextStyles`, 색은 `AppColors`만 쓴다. `DialogCard`는 안쪽 여백이 고정이라 그림을 카드 끝까지 채울 수 없어 같은 토큰으로 직접 그렸다.

## 주의사항

- **어드민 화면은 웹 저장소 일이다.** `/admin/app-config`에 이 값을 고치는 탭이 필요하다(웹 저장소에 따로 이슈). 그 전까지는 Firebase 콘솔에 JSON을 직접 넣어야 한다.
- **옛 버전 앱에는 뜨지 않는다.** 모든 사용자에게 보여야 하는 행사라면 최소 버전을 올린다.
- **그림 비율은 세 가지만 받는다.** 어드민 올리기 기준을 16:9, 4:5, 1:1로 맞춰야 한다.
- 노출 수와 누른 수 집계는 이슈 범위에서 뺐다.
- 시각은 기기 시각 기준이다. 오늘은 다시 보지 않기의 하루도 기기 날짜로 센다.
- 전체 테스트 2222개 통과, 2개 실패(`app_icons_test` 경로 리터럴 가드, `device_location_fallback_test` 좌표 가드). 둘 다 main에서도 윈도우에서만 실패하는 기존 가드라 이번 변경과 관계없다. 바뀐 파일은 `dart format`과 `flutter analyze` 지적 없음. 새 문구는 `_lint_tone.py` 위반 없음.
- 실기기 확인은 아직 하지 않았다. Firebase 콘솔에 값을 넣어 홈에서 모양별로 확인해야 한다.
