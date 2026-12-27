# CLAUDE.md

**경찰과 도둑 (Cops and Robbers)**: 위치 기반 실시간 멀티플레이어 모바일 게임
Flutter 3.47.9 / Feature-First + Clean Architecture / Riverpod·Freezed·Retrofit / WebSocket STOMP

---

## 금지 규칙

- **`git push` 절대 금지** — 원격 push는 어떤 상황에서도 하지 않는다
- **커밋 자동 생성 금지** — 사용자가 명시적으로 요청할 때만 커밋한다
- **Co-Authored-By 태그 금지** — 커밋 메시지에 절대 추가하지 않는다
- **파일 삭제 시 사용자 허락 필수** — 확인 없이 삭제하지 않는다
- **답변은 항상 한국어** — 코드/커맨드 제외 모두 한국어
- **모르면 모른다고** — 확실하지 않은 내용은 추측하지 않는다
- **실무 수준 한국어 주석** — WHY 중심, 과하지 않게
- **UI 텍스트 한국어 하드코딩 금지** — 사용자에게 보이는 모든 문자열은 `lib/l10n/app_*.arb`에 추가 후 `AppLocalizations.of(context).keyName`으로 사용한다. 단, debugPrint/AppLogger/주석/assert 메시지는 한국어 허용
- **자동 생성 i18n 파일 직접 편집 금지** — `lib/l10n/app_localizations*.dart`는 ARB에서 생성. 수정은 ARB만, 코드는 `flutter gen-l10n` 으로 재생성

---

## 필수 명령어

```bash
flutter pub get                                                  # 의존성
dart run build_runner build --delete-conflicting-outputs         # 코드 생성 (필수)
flutter gen-l10n                                                 # i18n ARB → AppLocalizations 생성
flutter test && flutter analyze                                  # 테스트 / 린트
```

**코드 생성 실행 시점**: `@riverpod`·`@freezed`·`@RestApi`·`@JsonSerializable` 추가/수정 후, `.g.dart`·`.freezed.dart` 누락 시, "generated file not found" 에러 시
**i18n 생성 실행 시점**: `lib/l10n/app_*.arb` 추가/수정 후 (hot reload로는 반영 안 됨)
**문구 톤 검사**: ARB 문구 추가/수정 후 `python3 docs/i18n/_lint_tone.py` — 해요체·경어·마침표 위반 검출. 기준은 [docs/i18n/UX_WRITING.md](docs/i18n/UX_WRITING.md)
**번역 검수**: `app_en`·`app_ja`·`app_es.arb`나 그 원문을 고친 뒤 `python3 docs/i18n/_review.py review` — 바뀐 문구만 한국어로 되돌려 뜻과 자연스러움을 확인한다(로그인된 `claude` CLI 필요). 지적은 사용자에게 한국어로 보여 주고, 고칠지는 사용자가 정한다. AI 없이 변수·숫자만 볼 때는 `check`

---

## 참고 문서

- 작업 문서는 `docs/projectops/issue/`, `docs/pr/`, `docs/projectops/report/`, `docs/release-note/`에 저장한다.
- Superpowers 산출물은 `docs/superpowers/` 아래 `specs/`, `plans/`, `brainstorm/`, `sdd/`로 통일한다. 플러그인 기본 경로보다 이 규칙을 우선하며, 시각화 서버에도 이 경로를 전달한다.

**항상 로드되는 룰** (`.claude/rules/`)

- [Agents.md](.claude/rules/Agents.md) — **테스트 작성 룰 (최우선)**: Classist 스타일, 시스템 경계만 모킹, PR Red Flags

**필요할 때 자동으로 불러오는 스킬** (`.claude/skills/`) — 항상 로드하지 않아 컨텍스트를 아낀다

| 스킬 | 언제 |
|------|------|
| `flutter-architecture` | 계층 배치·의존성 판단, 설계 결정 근거 |
| `folder-structure` | 새 파일을 어디에 만들지 |
| `code-conventions` | 주석·로깅·에러 처리 작성 규칙 |
| `code-generation` | build_runner, `.g.dart` 관련 빌드 실패 |
| `api-integration` | 새 백엔드 API 연동 |
| `realtime-spec` | WebSocket STOMP 이벤트 payload |
| `ui-design-system` | 위젯 작성 — AppColors·AppTextStyles·팀 테마 |
| `design-patterns` | 새 기능 구조 설계 |
| `timer-architecture` | 타이머 로직 |
| `cicd-guide` | 배포 파이프라인·Secrets |
| `google-maps-setup` | 지도 API Key 설정 |
| `store-images` | 스토어 이미지(스크린샷+문구) 다시 만들기 |

**그 외**

- [docs/i18n/glossary.md](docs/i18n/glossary.md) — 도메인 용어집 (번역 시 반드시 준수)
- [api-docs.json](docs/api-docs.json) — API 명세 (OpenAPI 3.0.1, 백엔드 자동 생성 정본)
- [경찰과도둑\_PRD_2.md](docs/경찰과도둑_PRD_2.md) — 제품 요구사항

---

## 핵심 원칙 요약

- **에러 처리**: try-catch + Custom Exception (Either 패턴 금지)
- **컬러/타이포**: `AppColors`·`AppTextStyles` 직접 참조, `Theme.of(context)` 미사용 — `ui-design-system` 스킬
- **팀 테마**: `roleThemeProvider` + `isDarkMode` prop 전파 (시스템 다크모드 아님)
- **i18n**: 지원 로케일 `ko/en/ja/es` (ISO 639-1). ARB 정본 (`lib/l10n/app_*.arb`), 코드 자동 생성. Widget은 `AppLocalizations.of(context).key`, Notifier·Exception은 `messageKey` + `lookupAppLocalizations(locale)` 패턴. 용어 번역은 [docs/i18n/glossary.md](docs/i18n/glossary.md) 준수

---

## 워크플로우

- **새 기능 설계·구현** → Superpowers (브레인스톰 → 계획 → 실행)
- **코드 리뷰** → `/code-review`, 프로젝트 전용 `/review-flutter`
- **보안 감사** → `/security-review`, **security-engineer** 에이전트
- **버그 수정** → `superpowers:systematic-debugging`(원인 분석) → `superpowers:test-driven-development`(수정)
- **리팩토링** → `/refactor`
- **배포 전 체크** → `/predeploy-review`

> `everything-claude-code`(ECC) 플러그인은 비활성화되어 있다. `code-reviewer` /
> `refactor-clean` / `security-scan` / `e2e` 같은 ECC 명령은 더 이상 존재하지 않으니
> 호출하지 말 것.

### 테스트 워크플로우 우선순위

테스트 작성 시 룰이 충돌하면 다음 순서로 적용한다:

1. **[Agents.md](.claude/rules/Agents.md)** — 테스트 *내용* 게이트 **(최우선)**. 모킹 위치(시스템 경계만), Classist 스타일, 명명 규칙(`<subject>_<expected>_when_<condition>`), PR Red Flags
2. **`superpowers:test-driven-development`** — RED→GREEN→REFACTOR *순서* 강제. 코드 먼저 쓰면 삭제
