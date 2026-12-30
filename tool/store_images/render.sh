#!/bin/sh
# 스토어 이미지를 만든다. 사용: sh tool/store_images/render.sh [언어 ...]  (언어를 안 주면 captions/ 전체)
set -e
cd "$(dirname "$0")"
DIR=$(pwd)
OUT=$(cd ../.. && pwd)/store_images
LANGS=${*:-$(ls captions | sed 's/\.json$//' | tr '\n' ' ')}
LOG=$(mktemp)
{ printf 'const DIR = %s, OUT = %s, LANGS = %s;\n' \
    "$(printf %s "$DIR" | python3 -c 'import json,sys;print(json.dumps(sys.stdin.read()))')" \
    "$(printf %s "$OUT" | python3 -c 'import json,sys;print(json.dumps(sys.stdin.read()))')" \
    "$(printf %s "$LANGS" | python3 -c 'import json,sys;print(json.dumps(sys.stdin.read().split()))')"
  cat <<'JS'
const fs = await import("fs");
const { pathToFileURL } = await import("url");
const url = (p) => pathToFileURL(p).href;
const task = await createTaskSpace("store images");
const page = task.page("p1");
await page.goto(url(DIR + "/template.html"));
await page.waitForFunction(() => typeof window.draw === "function");
// 화면이 그대로면 새 프레임이 안 나와 captureScreenshot 이 응답 없이 멈춘다. 안 보이는 1px 애니메이션으로 계속 그리게 한다
await page.evaluate(() => {
  const dot = document.createElement("div");
  dot.style.cssText = "position:fixed;left:0;top:0;width:1px;height:1px;background:#fff;pointer-events:none;z-index:9999";
  document.documentElement.append(dot);
  dot.animate([{ opacity: 0.001 }, { opacity: 0.002 }], { duration: 100, iterations: Infinity });
});
for (const lang of LANGS) {
  const captions = JSON.parse(fs.readFileSync(`${DIR}/captions/${lang}.json`, "utf8"));
  await page.evaluate((l) => { document.documentElement.lang = l; }, lang);
  for (const platform of ["android", "ios"]) {
    const [width, height] = await page.evaluate((p) => LAYOUT[p].size, platform);
    await page.cdp("Emulation.setDeviceMetricsOverride", { width, height, deviceScaleFactor: 1, mobile: false });
    fs.mkdirSync(`${OUT}/${lang}/${platform}`, { recursive: true });
    const count = await page.evaluate((p) => LAYOUT[p].frames.length, platform);
    for (const old of fs.readdirSync(`${OUT}/${lang}/${platform}`)) fs.rmSync(`${OUT}/${lang}/${platform}/${old}`);
    for (let index = 0; index < count; index++) {
      const missing = await page.evaluate((a) => window.draw(a), { platform, index, captions, screens: url(`${DIR}/screens/${lang}`) });
      const { data } = await page.cdp("Page.captureScreenshot", { format: "png" });
      const file = `${OUT}/${lang}/${platform}/${String(index + 1).padStart(2, "0")}.png`;
      fs.writeFileSync(file, Buffer.from(data, "base64"));
      for (const m of missing) console.log(`MISSING screens/${lang}/${m}.png`);
    }
    console.log("OK", lang, platform);
  }
}
await task.finish({ keep: [] });
console.log("DONE");
JS
} | ego-browser nodejs 2>&1 | tee "$LOG"
grep -q '^DONE' "$LOG" || { echo "렌더링 실패"; exit 1; }

# 브라우저 캡처에는 모니터 색 프로필이 붙는다. 스토어가 프로필을 떼도 색이 그대로이게 sRGB JPEG로 바꾼다
SRGB="/System/Library/ColorSync/Profiles/sRGB Profile.icc"
for lang in $LANGS; do
  for f in "$OUT/$lang"/*/*.png; do
    sips -m "$SRGB" -s format jpeg -s formatOptions 95 "$f" --out "${f%.png}.jpg" >/dev/null
    rm "$f"
  done
done

# 스토어 규격 확인: 정확한 크기, 알파 없음, sRGB, 8MB 이하
bad=0
for lang in $LANGS; do
  for pair in android:2160x3840 ios:1320x2868; do
    for f in "$OUT/$lang/${pair%:*}"/*.jpg; do
      got=$(sips -g pixelWidth -g pixelHeight -g hasAlpha -g profile "$f" | awk '/pixelWidth/{w=$2}/pixelHeight/{h=$2}/hasAlpha/{a=$2}/profile/{p=$2}END{print w"x"h" alpha="a" "p}')
      [ "$got" = "${pair#*:} alpha=no sRGB" ] && [ "$(wc -c < "$f")" -le 8388608 ] || { echo "BAD $f $got $(wc -c < "$f")B"; bad=1; }
    done
  done
done
if grep -q MISSING "$LOG"; then echo "캡처가 빠진 화면은 회색으로 남았어요. 올리기 전에 채워 주세요"; bad=1; fi
echo "결과: $OUT"
exit $bad
