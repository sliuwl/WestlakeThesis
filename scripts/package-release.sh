#!/usr/bin/env bash
# 生成可发布的 zip 包：dist/wuthesis-v<版本>-<日期>.zip
#
# 包内包含：README、LICENSE、CHANGELOG、VERSION、UserGuide、Thesis、Proposal。
# Thesis/ 与 Proposal/ 中的类文件副本会先通过 sync-class.sh 从 src/ 同步，
# 保证发布包内每个目录都可以独立编译。

set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
version=$(cat "$root/VERSION")
date=$(date +%Y%m%d)
outdir="$root/dist"
zipname="wuthesis-v${version}-${date}.zip"

"$root/scripts/sync-class.sh"

mkdir -p "$outdir"
rm -f "$outdir/$zipname"

cd "$root"
zip -r "$outdir/$zipname" \
  README.md \
  LICENSE \
  CHANGELOG.md \
  VERSION \
  CITATION.cff \
  UserGuide \
  UserGuide.pdf \
  Thesis \
  Proposal \
  -x "*.DS_Store" \
     "*.aux" "*.bbl" "*.bcf" "*.blg" "*.fdb_latexmk" "*.fls" \
     "*.lof" "*.log" "*.lot" "*.out" "*.run.xml" "*.synctex.gz" \
     "*.toc" "*.xdv" "*.thm" \
     "Thesis/thesis.pdf" "Proposal/proposal.pdf"

echo "已生成: $outdir/$zipname"
