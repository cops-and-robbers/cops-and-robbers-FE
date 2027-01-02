# 도메인 용어집 (Glossary)

> LLM 번역 시 **반드시** 이 용어집의 번역을 따를 것 (일관성이 최우선)
> 새 용어가 발견되면 본 문서에 먼저 추가한 뒤 다음 배치 번역 시 함께 보낸다

## 게임 도메인 핵심 용어

| ko                      | en              | ja               | 비고                                 |
| ----------------------- | --------------- | ---------------- | ------------------------------------ |
| 경찰                    | Cops            | 警察 (けいさつ)  | 팀명 — 항상 단수 취급                |
| 도둑                    | Robber          | 泥棒 (どろぼう)  | 팀명 — 복수: Robbers                 |
| 체포                    | Arrest          | 逮捕             | 동사: arrest / 逮捕する              |
| 술래 (임시)             | Seeker          | 鬼 (おに)        | 술래잡기 모드의 경찰 팀 표시 이름 — 임시, 확정 전 변경 가능 |
| 도망자 (임시)           | Hider           | 隠れる人 (かくれるひと) | 술래잡기 모드의 도둑 팀 표시 이름 — 임시 |
| 술래잡기 (임시)         | Hide and Seek   | かくれんぼ       | 게임 모드 이름 — 임시. 다른 모드는 경찰과 도둑 / Cops and Robbers / 警察と泥棒 |
| 좀비 | Zombie | ゾンビ | 좀비 모드의 경찰 팀 표시 이름. 게임 모드 이름도 좀비 |
| 생존자 | Survivor | 生存者 | 좀비 모드의 도둑 팀 표시 이름 |
| 감염 | Infect / Infection | 感染 | 좀비에게 잡혀 좀비팀이 되는 것 |
| 현상수배 | Wanted | 指名手配 | 게임 모드 이름 |
| 보안관 | Sheriff | 保安官 | 현상수배 모드의 경찰 팀 표시 이름 |
| 수배범 | Fugitive | 指名手配犯 | 현상수배 모드의 도둑 팀 표시 이름 — 늘 1명이라 "팀"을 붙이지 않음 |
| 현상금 | Bounty | 懸賞金 | 판마다 잡은 사람이나 버틴 수배범이 받는 점수 |
| 좌표 | Grid | 座標 | 플로팅 메뉴 항목 — 전체 이름은 좌표 격자 / Coordinate grid / 座標グリッド |
| 위성 | Satellite | 衛星 | 지도 위 버튼 — 위성 사진 지도 켜고 끄기 |
| 내 QR | My QR | マイQR | 플로팅 메뉴 항목 — QR을 보여 주는 쪽 |
| 증거보드 | Evidence | 証拠ボード | 이벤트 게임 플로팅 메뉴 항목 |
| 탈옥                    | Jailbreak       | 脱獄             | 단어 — 동사 표현은 escape / 脱獄する |
| 탈출                    | Escape          | 脱出             | 일반적 탈출 (탈옥과 구분)            |
| 감옥                    | Jail            | 牢屋 (ろうや)    | 게임 구역 명칭                       |
| 운동장 / 플레이그라운드 | Playground      | プレイグラウンド | 게임 영역 명칭 — 외래어 그대로       |
| 방장                    | Host            | ホスト           | 게임 생성자                          |
| 대기실                  | Waiting room    | 待機室           | 게임 시작 전 로비                    |
| 초대 코드               | Invite code     | 招待コード       | 6자리 영문/숫자                      |
| 게임                    | Game            | ゲーム           |                                      |
| 게임 생성               | Create game     | ゲーム作成       | 버튼 라벨                            |
| 게임 참여               | Join game       | ゲーム参加       | 버튼 라벨                            |
| 라운드                  | Round           | ラウンド         | 게임 1회 단위                        |
| 게임 영역 / 구역        | Game area       | ゲームエリア     | playground + jail 묶음               |
| 출동                    | Move out        | 出動             | 경찰이 도둑 추격 시작                |
| 무전 | Radio | 無線 | 경찰 팀 음성(PTT). "상희 무전 중" = "Sanghee on radio" = "サンヒ 無線中" |
| 위치 공개               | Location reveal | 位置公開         | 주기적으로 도둑 위치 공개            |
| 발자국                  | Footprint       | 足跡 (あしあと)  | 도둑이 남기는 위치 흔적              |
| 신고                    | Report          | 通報             | 유저 신고                            |
| 차단                    | Block           | ブロック         | 유저 차단                            |
| 닉네임                  | Nickname        | ニックネーム     |                                      |
| 준비                    | Ready           | 準備完了         | 대기실에서의 준비 완료 상태          |
| 승리                    | Victory         | 勝利             | 게임 결과                            |
| 패배                    | Defeat          | 敗北             | 게임 결과                            |

## 상태/역할 용어

| ko              | en          | ja         | 비고      |
| --------------- | ----------- | ---------- | --------- |
| 살아있음 (활성) | Alive       | 生存中     | 도둑 상태 |
| 수감됨          | Jailed      | 収監中     | 도둑 상태 |
| 게임 종료       | Game over   | ゲーム終了 |           |
| 게임 시작       | Game start  | ゲーム開始 |           |
| 진행 중         | In progress | 進行中     |           |
| 대기 중         | Waiting     | 待機中     |           |

## UI 공통 용어

| ko         | en          | ja           | 비고                 |
| ---------- | ----------- | ------------ | -------------------- |
| 확인       | Confirm     | 確認         | 다이얼로그 긍정 버튼 |
| 취소       | Cancel      | キャンセル   | 현재 ARB에 이 값을 쓰는 키 없음 — buttonCancel/buttonClose 모두 '닫기'. 진행 중인 작업을 되돌리는 버튼이 생기면 그때 신규 키 추가 |
| 닫기       | Close       | 閉じる       | 다이얼로그 부정 버튼 (buttonCancel). buttonCancel은 buttonClose의 레거시 별칭 |
| 저장       | Save        | 保存         |                      |
| 삭제       | Delete      | 削除         |                      |
| 수정       | Edit        | 編集         |                      |
| 새로고침   | Refresh     | 更新         |                      |
| 업데이트   | Update      | アップデート | 앱 업데이트          |
| 설정       | Settings    | 設定         |                      |
| 시작하기   | Get started | 始める       | 온보딩 등            |
| 다음       | Next        | 次へ         |                      |
| 이전       | Previous    | 前へ         |                      |
| 건너뛰기   | Skip        | スキップ     |                      |
| 더보기     | More        | もっと見る   |                      |
| 입력하세요 | Enter ...   | 入力してください | placeholder          |
| 재연결     | Reconnect   | 再接続       | WebSocket 등         |
| 연결 중    | Connecting  | 接続中       |                      |

## 커뮤니티 용어

| ko     | en      | ja       | 비고                                                                                                  |
| ------ | ------- | -------- | ----------------------------------------------------------------------------------------------------- |
| 댓글   | Comment | コメント | 게시글에 다는 1단                                                                                     |
| 대댓글 | Reply   | 返信     | 댓글에 다는 2단 (2단 고정 — DEC-0034). **"답글"로 쓰지 않는다**; en·ja에는 대응하는 별도 낱말이 없어 reply/返信 그대로 |

## 시간/단위 용어

| ko       | en              | ja        | 비고                                         |
| -------- | --------------- | --------- | -------------------------------------------- |
| 분       | min / minutes   | 分        | `{count}분` → `{count} min` / `{count}分`    |
| 초       | sec / seconds   | 秒        |                                              |
| 시간     | hour / hours    | 時間      |                                              |
| 명       | person / people | 人 (にん) | `{count}명` → `{count} people` / `{count}人` |
| 반경     | Radius          | 半径      | 지도 구역                                    |
| m (미터) | m               | m         | 단위는 그대로                                |
| km       | km              | km        |                                              |

## 시스템/네트워크 용어

| ko          | en                    | ja               | 비고           |
| ----------- | --------------------- | ---------------- | -------------- |
| 네트워크    | Network               | ネットワーク     |                |
| 서버        | Server                | サーバー         |                |
| 인증        | Authentication / Auth | 認証             |                |
| 로그인      | Sign in / Log in      | ログイン         | "Sign in" 우선 |
| 로그아웃    | Sign out / Log out    | ログアウト       |                |
| 회원 탈퇴   | Delete account        | 退会             |                |
| 권한        | Permission            | 権限             |                |
| 위치        | Location              | 位置             |                |
| 위치 서비스 | Location services     | 位置情報サービス |                |
| 점검        | Maintenance           | メンテナンス     | 서버 점검      |
| 알림        | Notification          | 通知             |                |

## 스페인어(es) 용어 — 중남미 중립

스페인과 중남미가 같은 문구를 쓴다. 지역마다 뜻이 갈리는 말은 피한다. 원어민 검수 전 초안이다 (#797).

| ko | es |
| --- | --- |
| 경찰 | Policía / Policías |
| 도둑 | Ladrón / Ladrones |
| 체포 | Atrapar |
| 술래 (임시) | Buscador |
| 도망자 (임시) | Escondido |
| 술래잡기 (임시) | Escondidas |
| 좀비 | Zombi |
| 생존자 | Sobreviviente |
| 감염 | Infectar / Infección |
| 현상수배 | Se busca |
| 보안관 | Alguacil |
| 수배범 | Fugitivo |
| 현상금 | Recompensa |
| 좌표 | Cuadrícula |
| 위성 | Satélite |
| 내 QR | Mi QR |
| 증거보드 | Pruebas |
| 탈옥 | Escapar |
| 감옥 | Cárcel |
| 운동장 / 플레이그라운드 | Zona de juego |
| 방장 | Anfitrión |
| 대기실 | Sala |
| 초대 코드 | Código de invitación |
| 게임 | Partida |
| 게임 생성 | Crear sala |
| 게임 참여 | Entrar |
| 게임 영역 / 구역 | Zona de juego |
| 출동 | Salir |
| 무전 | Radio |
| 위치 공개 | Mostrar la ubicación |
| 신고 | Reportar |
| 차단 | Bloquear |
| 닉네임 | Apodo |
| 승리 | Victoria |
| 패배 | Derrota |
| 공지 | Aviso |
| 휴대폰 | Teléfono |

## 번역 톤 가이드

- **ko**: 친근한 존댓말 ("~해주세요", "~예요/~이에요"), 마침표 안 찍음
- **en**: Sentence case, friendly but not overly casual ("Please try again", not "Try again pls")
- **ja**: です/ます체 (정중체), 마침표(。) 안 찍음, 외래어는 카타카나
- **es**: 한 사람에게는 tú, 여럿에게는 ustedes(vosotros 금지). 물음표·느낌표는 앞뒤로 ¿? ¡!, 끝 마침표 안 찍음. '잡다'는 atrapar(`coger`는 중남미에서 비속어라 금지), 휴대폰은 teléfono(móvil·celular 금지)

## 특수 표기 규칙

- placeholder `{nickname}`, `{count}`, `$minutes` 등은 **번역하지 않고 그대로 유지**
- 아이콘 마커 `@icon_police`, `@icon_robber` 같은 것도 **그대로 유지**
- 줄바꿈 `\n`은 위치 그대로 유지 (한국어 문장 길이와 영어/일본어 길이가 달라도 줄바꿈 위치는 원문 따름)
- 마침표 정책: 문장 끝 `.` `。` 제거. 단 여러 문장이 이어질 때 사이의 마침표는 의미상 필요하면 유지
