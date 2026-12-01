#!/bin/sh
# 체험단 달력 재배포: 원본 아티팩트를 복사해 커밋·푸시하면 Pages가 같은 URL에 자동 반영한다.
set -e
cd "$(dirname "$0")"
cp ../../artifacts/체험단-일정-달력.html index.html
git add -A
git commit -m "체험단 일정 달력 갱신 $(date '+%Y-%m-%d %H:%M')" || echo "변경 없음"
git push origin main
echo "배포 반영: https://gil-pingping.github.io/calendar/"
