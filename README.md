# GTA VI 체형 미리보기

Save Garage 체형 슬라이더를 3D로 미리 보는 웹페이지.

**원작·제작자: [Save Garage](https://savegarage.dev) by NotHGM.** 이 저장소는 Save Garage의 3D 자료와 코드(GPL v3)를 가져와 만든 비공식 팬 도구입니다. 3D 자료는 Save Garage 서버에서 불러오며, 이 저장소에는 게임 자료가 없습니다.

## 쓰는 법 (친구에게 보낼 때)
1. 압축 파일을 받아 아무 폴더에 풀기 (GitHub에서는 Code → Download ZIP)
2. `열기.bat` 더블클릭 → 브라우저가 http://127.0.0.1:8775/ 로 열림. 검은 창은 쓰는 동안 켜 두고, 다 쓰면 닫기
3. Python 설치 필요 없음. Save Garage가 깔려 있으면 그 안의 Python을, 없으면 Windows 기본 PowerShell을 씀
- `index.html`을 직접 더블클릭하면 3D 파일을 못 불러옴. 꼭 `열기.bat`으로 열기
- "Windows의 PC 보호" 창이 뜨면 「추가 정보 → 실행」

## 웹에 올리기
정적 파일만 올리면 됨. 서버 코드 필요 없음. GitHub Pages(저장소 Settings → Pages → main 브랜치 / root)로 바로 열 수 있음.
- 올릴 것: `index.html`, `sliders.json`, `models.json`, `clothes.json`, `vendor/` 폴더 전체
- 안 올려도 됨: `server.py`, `열기.bat`, `README.md`
- 3D 모델·옷·썸네일은 https://savegarage.dev/assets3d/ 에서 브라우저가 직접 불러옴 (모델 파일을 우리 서버에 올리지 않음)

## 출처·라이선스
- 3D 자료, 체형 슬라이더 표, 머리카락·피부 렌더링, 게임 대기 자세: Save Garage (NotHGM), GNU GPL v3 — `vendor/savegarage/LICENSE`, `NOTICE`
- three.js (MIT), meshoptimizer (MIT)
- 이 페이지도 GPL v3. 공개하면 소스(이 폴더)도 함께 공개해야 함.
- 사람이 많이 쓰면 savegarage.dev 서버 트래픽을 쓰게 되므로 공개 전에 NotHGM에게 알리는 것을 권장.

## 데이터 다시 만들기
`sliders.json`은 Save Garage `engine/bodysliders.json` + `ui/i18n/ko.json`, `models.json`·`clothes.json`은
savegarage.dev `assets3d/manifest.json`·`npc/index.json`·`thumbs/manifest.json`에서 뽑음. Save Garage 업데이트로
옷이 늘면 다시 뽑아야 함.

## 추정인 부분
슬라이더 ↔ 게임 체형 컨트롤 짝 중 가슴 높이(gcchestheight), 가슴 리프트(gcbreastheight), 허벅지 위쪽 너비(gchipwidth),
옆구리(gcmuscle/weightmuffin)는 이름으로 추정. 기타 컨트롤 3개는 미리보기 없음.
