## 🗒️ 설명

**iOS 배포 때 dSYM을 Crashlytics에 자동으로 올리도록 고쳐 주세요.** 지금은 올리는 단계가 없어서, 비정상 종료 보고서에서 네이티브 코드의 함수 이름과 줄 번호를 볼 수 없어요.

12월 29일에 Firebase가 4.3.24 (453)의 dSYM 누락을 메일로 알렸고, 콘솔을 보니 다섯 빌드가 `누락(필수)` 상태예요.

| 버전 | 누락된 UUID | 이벤트 수 |
|---|---|---|
| 4.3.8 (437) | `F2F84FC0-6DAB-33FB-A819-CDAA6DBF1D25` | 23 |
| 4.3.14 (442) | `5AF42F31-4DFD-3E72-A7E7-6154282524CB` | 2 |
| 4.3.16 (445) | `0ADCE599-0A95-37F6-A7BC-5DDF37A8EA32` | 32 |
| 4.3.24 (452) | `D9A255EB-1B70-3661-A073-83F76A0E8ED3` | 1 |
| 4.3.24 (453) | `6DEA3F67-43A5-3A6E-AF9B-8E72825C70FA` | 15 |

<br>

## 🔍 원인

dSYM은 만들어지지만 Crashlytics로 보내지 않고, 빌드가 끝나면 사라져요. **업로드 단계는 중간에 빠진 게 아니라 처음부터 없었어요.** 2026-01-01에 Crashlytics를 추가한 뒤로 커밋 기록 어디에도 없어요. 빌드와 배포는 이 단계 없이도 성공해서 드러나지 않았어요.

| 단계 | 지금 상태 | 위치 |
|---|---|---|
| 생성 | 정상. Release가 `dwarf-with-dsym`이에요 | `project.pbxproj:596` |
| Crashlytics 업로드 | **없음.** Xcode 빌드 단계에도, 배포 워크플로우에도 없어요 | `project.pbxproj:384-460`, `PROJECT-FLUTTER-IOS-TESTFLIGHT.yaml` |
| 보관 | 없음. IPA만 하루 보관하고 dSYM이 든 `Runner.xcarchive`는 남기지 않아요 | `PROJECT-FLUTTER-IOS-TESTFLIGHT.yaml:456` |

`ExportOptions.plist`의 `uploadSymbols`는 App Store Connect로 보내는 설정이라 Crashlytics와는 상관없어요.

<br>

## 🔄 재현 방법

1. `deploy` 브랜치 배포로 iOS 빌드를 TestFlight에 올려요
2. 그 빌드에서 오류나 비정상 종료가 Crashlytics에 기록돼요
3. Firebase 콘솔 > Crashlytics > dSYM 탭에 그 버전이 `누락(필수)`로 나와요

<br>

## 📸 참고 자료

Firebase 콘솔의 누락된 dSYM 목록 (2026-12-29)

![crashlytics-missing-dsym](https://github.com/cops-and-robbers/cops-and-robbers-FE/releases/download/qa-evidence/issue_20261229-171732_crashlytics-missing-dsym.png)

<br>

## ✅ 예상 동작

- 배포할 때마다 그 빌드의 dSYM이 Crashlytics에 올라가요
- 비정상 종료 보고서에 함수 이름, 파일, 줄 번호가 보여요

<br>

## 🛠️ 수정 계획

CI/CD의 iOS 배포 워크플로우 `PROJECT-FLUTTER-IOS-TESTFLIGHT.yaml` 한 파일만 고쳐요. 앱 코드와 Xcode 프로젝트는 바꾸지 않아요.

| 순서 | `build-ios` 작업의 단계 | 변경 |
|---|---|---|
| 1 | Create Archive | 그대로 |
| 2 | dSYM을 CI 산출물로 보관 | **추가.** 30일 보관 |
| 3 | dSYM을 Crashlytics에 업로드 | **추가.** 실패하면 경고를 남기고 배포는 계속 |
| 4 | Export IPA, Upload IPA artifact | 그대로 |

- **아카이브 뒤에 올리는 이유**: `Runner.xcarchive/dSYMs`에 본 앱, Live Activity, 프레임워크의 dSYM이 모두 모여 있어 한 번에 올릴 수 있어요
- **보관을 먼저 하는 이유**: 업로드가 실패해도 보관한 파일로 다시 올릴 수 있어요
- **새 비밀값은 필요 없어요**: 저장소에 있는 `ios/Runner/GoogleService-Info.plist`를 써요

> [!IMPORTANT]
> Firebase 공식 문서의 CocoaPods 경로(`$PODS_ROOT/FirebaseCrashlytics/upload-symbols`)는 쓸 수 없어요. #742에서 Swift Package Manager로 바꿔서, CI에서는 `DerivedData/Runner-*/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/upload-symbols`에 있어요. 폴더 이름의 뒷부분은 고정값으로 적지 말고 찾아서 써야 해요.

<br>

## 🚧 작업목록

- [ ] dSYM 보관 단계 추가
- [ ] Crashlytics 업로드 단계 추가 (도구나 dSYM을 찾지 못해도 경고로 표시)
- [ ] 새 버전을 배포해 확인
- [ ] 누락된 다섯 빌드는 복구하지 않고 콘솔에서 경고 숨기기

<br>

## 🏁 완료 조건

- [ ] 배포 로그에 dSYM 업로드 성공이 남아요 (증거: Actions 실행 링크와 로그)
- [ ] 새 빌드에서 시험 비정상 종료를 내면 함수 이름과 줄 번호가 보여요 (증거: Crashlytics 캡처)
- [ ] 새 빌드가 dSYM 탭의 `누락(필수)`에 나오지 않아요 (증거: 콘솔 캡처)
- [ ] CI 산출물에서 dSYM을 내려받을 수 있어요 (증거: 산출물 목록)
- [ ] 새 단계를 넣은 뒤에도 TestFlight 배포가 성공해요 (증거: Actions 실행 링크)

<br>

## ⚙️ 환경 정보

- **OS**: iOS
- **빌드**: GitHub Actions `PROJECT-iOS-TestFlight-Deploy`, Xcode 27.2
- **패키지**: `firebase_crashlytics` 6.2.0, `firebase-ios-sdk` 13.3.0

<br>

## 📌 참고

- 누락된 다섯 빌드를 복구하지 않는 까닭: 개발 Mac의 Xcode 아카이브에 같은 UUID가 없고, 최근 배포 4건의 CI 산출물도 남아 있지 않아요. 이 빌드들의 오류는 계속 함수 이름 없이 보여요
- 범위 밖: Mac에서 직접 만든 아카이브의 dSYM 자동 업로드. 배포는 CI로 하므로 넣지 않아요
- `누락(선택사항)`으로 나온 4.3.16의 두 UUID는 `livekit_ffi`(`89C47F42-…`)와 `Flutter`(`4C4C445B-…`) 프레임워크예요
- Firebase 안내: https://firebase.google.com/docs/crashlytics/flutter/get-deobfuscated-reports

<br>

## 🙋‍♂️ 담당자

- **프론트엔드**: EM-H20
