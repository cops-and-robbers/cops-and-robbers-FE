#!/bin/sh
# 앱의 실제 화면을 시뮬레이터에 띄워 screens/<언어>/<장면>.png로 찍는다.
# 사용: sh tool/store_images/capture.sh [언어 ...]   (언어를 안 주면 captions/ 전체)
#   SCENES="chat qr"  일부 장면만    SKIP_BUILD=1  앱 코드가 그대로일 때 빌드 생략
set -e
cd "$(dirname "$0")"
DIR=$(pwd)
ROOT=$(cd ../.. && pwd)
LANGS=${*:-$(ls captions | sed 's/\.json$//')}
SCENES=${SCENES:-splash map modes rules lobby radio chat teamchat location qr}
SIZE=1206x2622 # iPhone 18 Pro. layout.js의 화면 비율과 같다
# 깔려 있는 앱을 덮지 않게 다른 ID로 설치한다
APP_ID=com.elipair.copsandrobbers.storeimages
APP="$ROOT/build/store_images/capture/Runner.app"

UDID=$(xcrun simctl list devices booted | sed -nE 's/.*iPhone 18 Pro \(([0-9A-F-]{36})\).*/\1/p' | head -1)
[ -n "$UDID" ] || { echo "iPhone 18 Pro 시뮬레이터가 꺼져 있어요. 켜고 다시 실행하세요"; exit 1; }

# 겹쳐 돌면 앱과 시뮬레이터 설정이 뒤섞인다. 강제 종료로 남은 잠금은 주인이 없으면 넘겨받는다
LOCK="$ROOT/build/store_images/capture.pid"
mkdir -p "$(dirname "$LOCK")"
if [ -f "$LOCK" ] && kill -0 "$(cat "$LOCK")" 2>/dev/null; then echo "이미 찍는 중이에요 (pid $(cat "$LOCK"))"; exit 1; fi
echo $$ > "$LOCK"
trap 'rm -f "$LOCK"' EXIT

if [ -z "$SKIP_BUILD" ]; then
  # 시뮬레이터는 debug만 되므로 디버그 버튼(kDebugMode)은 define으로 숨긴다. 그러면 debug 전용 상태를
  # 보는 프레임워크 assert가 터져서, 실행할 때 --disable-dart-asserts로 함께 끈다
  (cd "$ROOT" && flutter build ios --simulator --debug -t tool/store_images/capture_main.dart --dart-define=dart.vm.profile=true)
  rm -rf "$APP" && mkdir -p "$(dirname "$APP")"
  cp -R "$ROOT/build/ios/iphonesimulator/Runner.app" "$APP"
  rm -rf "$APP/PlugIns" # 위젯 확장은 앱 ID가 달라지면 설치가 거부된다
  /usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier $APP_ID" "$APP/Info.plist"
  codesign --force --sign - "$APP"
fi
# 빌드가 중간에 끊기면 원래 ID가 남아 있을 수 있다. 그대로 깔면 개발용 앱을 덮는다
[ "$(/usr/libexec/PlistBuddy -c "Print :CFBundleIdentifier" "$APP/Info.plist")" = "$APP_ID" ] ||
  { echo "촬영용 앱이 온전하지 않아요. SKIP_BUILD 없이 다시 실행하세요"; exit 1; }

# 맥 키보드가 연결된 것으로 잡히면 화면 키보드가 접힌다. 찍는 동안만 접지 않게 하고 되돌린다
KB="com.apple.keyboard.preferences AutomaticMinimizationEnabled"
KB_OLD=$(xcrun simctl spawn "$UDID" defaults read $KB 2>/dev/null || true)
cleanup() {
  rm -f "$LOCK"
  if [ -n "$KB_OLD" ]; then xcrun simctl spawn "$UDID" defaults write $KB -bool "$([ "$KB_OLD" = 1 ] && echo YES || echo NO)"
  else xcrun simctl spawn "$UDID" defaults delete $KB; fi || true
  xcrun simctl terminate "$UDID" $APP_ID 2>/dev/null || true
  xcrun simctl uninstall "$UDID" $APP_ID || true
  xcrun simctl status_bar "$UDID" clear || true
  xcrun simctl location "$UDID" clear || true
}
trap cleanup EXIT
trap 'exit 1' INT TERM

xcrun simctl spawn "$UDID" defaults write $KB -bool NO
# 밀어서 쓰기 안내가 키보드를 덮지 않게 한다
xcrun simctl spawn "$UDID" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool YES
xcrun simctl location "$UDID" set 37.5503,127.0740
xcrun simctl status_bar "$UDID" override --time 9:41 --batteryState discharging --batteryLevel 100 \
  --wifiBars 3 --cellularBars 4 --cellularMode active --dataNetwork wifi

bad=0
for lang in $LANGS; do
  mkdir -p "screens/$lang"
  # 언어마다 새로 깐다. 지도 타일 캐시가 남으면 앞 언어의 지명이 섞여 나온다
  xcrun simctl uninstall "$UDID" $APP_ID
  xcrun simctl install "$UDID" "$APP"
  xcrun simctl privacy "$UDID" grant location-always $APP_ID
  TMP="$(xcrun simctl get_app_container "$UDID" $APP_ID data)/tmp"
  READY="$TMP/store_ready"
  mkdir -p "$TMP"
  for scene in $SCENES; do
    out="screens/$lang/$scene.png"
    rm -f "$READY" "$out" # 실패했는데 예전 캡처가 남아 성공처럼 보이지 않게
    python3 -c 'import json,sys; l,s=sys.argv[1:]; print(json.dumps({"lang":l,"scene":s,"app":json.load(open(f"captions/{l}.json",encoding="utf8"))["app"]}))' \
      "$lang" "$scene" > "$TMP/store_job.json"
    xcrun simctl launch --terminate-running-process "$UDID" $APP_ID \
      --disable-dart-asserts -AppleLanguages "($lang)" -AppleLocale "$lang" > /dev/null
    n=0
    while [ ! -s "$READY" ] && [ $n -lt 200 ]; do sleep 0.2; n=$((n + 1)); done
    # 앱이 아예 답하지 않으면 나머지 장면도 마찬가지라 바로 멈춘다
    [ -s "$READY" ] || { echo "FAIL $lang/$scene 앱이 40초 동안 답하지 않아요"; exit 1; }
    if [ "$(cat "$READY")" != ok ]; then echo "FAIL $lang/$scene"; head -8 "$READY"; bad=1; continue; fi
    xcrun simctl io "$UDID" screenshot "$out" 2> /dev/null
    got=$(sips -g pixelWidth -g pixelHeight "$out" | awk '/pixelWidth/{w=$2}/pixelHeight/{h=$2}END{print w"x"h}')
    if [ "$got" = $SIZE ]; then echo "OK $lang/$scene"; else echo "BAD $lang/$scene $got"; bad=1; fi
  done
done
exit $bad
