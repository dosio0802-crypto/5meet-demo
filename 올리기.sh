#!/bin/zsh
# 오밑 시연 홈페이지 갱신: 최신 1.7 결과물을 index.html로 복사해 공개 저장소에 올림
# 주소: https://dosio0802-crypto.github.io/5meet-demo/  (반영까지 1~2분)
set -e
cd "${0:A:h}"
SRC=~/Desktop/프로그램/5MEET_v1.7.0.html
[ -f ~/Desktop/5MEET_v1.7.0.html ] && SRC=~/Desktop/5MEET_v1.7.0.html
grep -q "1OdAu" "$SRC" && { echo "시트 주소가 들어 있어 멈춤"; exit 1; }
cp "$SRC" index.html
git add index.html
git commit -m "시연 홈페이지 갱신 $(date +%y%m%d_%H%M)" || { echo "바뀐 것 없음"; exit 0; }
git push
echo "올림: https://dosio0802-crypto.github.io/5meet-demo/"
