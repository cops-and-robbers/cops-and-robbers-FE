# Crashlytics dSYM 자동 업로드 추가

## 개요

iOS 배포 워크플로우에 dSYM 보관과 Crashlytics 업로드 단계를 넣었습니다. 지금까지는 올리는 단계가 처음부터 없어서, 비정상 종료 보고서에 네이티브 코드의 함수 이름과 줄 번호가 나오지 않았습니다. 실제 업로드가 되는지는 다음 배포에서 확인합니다.

## 기능 흐름

```mermaid
flowchart TD
  A[아카이브 생성] --> B[dSYM을 ios-dsyms 산출물로 30일 보관]
  B --> C{업로드 도구와 Runner.app.dSYM이 있는가}
  C -- 아니오 --> W[경고 남김]
  C -- 예 --> D{Crashlytics 업로드 성공}
  D -- 아니오 --> W
  D -- 예 --> E[IPA 생성과 TestFlight 배포]
  W --> E
```

## 변경 사항

| 파일 | 내용 |
|---|---|
| `PROJECT-FLUTTER-IOS-TESTFLIGHT.yaml` | `Create Archive` 뒤에 `Keep dSYMs as artifact`, `Upload dSYMs to Crashlytics` 단계 추가. 기존 줄은 그대로 |
| `docs/projectops/issue/…811…md` | 이슈 문서 |

앱 코드, Xcode 프로젝트, 비밀값은 바꾸지 않았습니다.

## 주요 구현 내용

- Firebase를 Swift Package Manager로 받아서 공식 문서의 CocoaPods 경로는 쓸 수 없습니다. 업로드 도구는 `DerivedData` 아래에서 찾아 씁니다.
- 아카이브의 `dSYMs` 폴더를 통째로 올려 본 앱, Live Activity, 프레임워크를 한 번에 처리합니다.
- 두 단계 모두 `continue-on-error`라 실패해도 배포는 계속됩니다. 업로드는 10분 제한이 있습니다.

## 테스트

워크플로우에서 업로드 스크립트를 꺼내 로컬에서 실행했습니다.

| 상황 | 결과 |
|---|---|
| 도구와 dSYM 있음 (가짜 도구) | 올바른 인자를 넘기고 완료 |
| 업로드 도구 없음 | 경고 후 단계 실패 |
| `Runner.app.dSYM` 없음 | 경고 후 단계 실패 |
| 실제 도구, 네트워크 차단 | 업로드 실패를 감지하고 경고 |

`actionlint`에서 새로 생긴 지적은 없습니다.

## 주의사항

- 운영 Firebase에 올라가지 않도록 실제 업로드는 로컬에서 시험하지 않았습니다. CI 실행도 아직 없습니다.
- 업로드가 실패해도 워크플로우는 성공으로 보입니다. 첫 배포 때 로그를 확인해야 합니다.
- 이미 누락된 다섯 빌드는 복구하지 않고 콘솔에서 경고를 숨깁니다.

## 머지 후 확인할 일

- [ ] 배포 로그에 dSYM 업로드 성공
- [ ] `ios-dsyms` 산출물 내려받기
- [ ] 시험 비정상 종료에서 함수 이름과 줄 번호 표시
- [ ] 새 빌드가 dSYM 탭의 `누락(필수)`에 없음
