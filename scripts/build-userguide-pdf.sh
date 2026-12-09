#!/usr/bin/env bash
# 由 UserGuide/UserGuide.md 生成 UserGuide.pdf。
#
# 依赖：pandoc + XeLaTeX。
# 中文字体默认为 macOS 自带的 Songti SC；Linux 可用：
#   CJK_MAIN_FONT="Noto Serif CJK SC" scripts/build-userguide-pdf.sh
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
font=${CJK_MAIN_FONT:-Songti SC}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# GitHub alert 语法在 pandoc 中按普通引用排版，这里换成可读的提示语
sed -e 's/^> \[!TIP\]/> **提示**/' \
    -e 's/^> \[!NOTE\]/> **注意**/' \
    "$root/UserGuide/UserGuide.md" > "$tmp/UserGuide.md"
cp -R "$root/UserGuide/images" "$tmp/images"

cd "$tmp"
pandoc UserGuide.md -o "$root/UserGuide.pdf" \
  --pdf-engine=xelatex \
  -V CJKmainfont="$font" \
  -V geometry:margin=2.2cm \
  -V colorlinks=true

echo "已生成: $root/UserGuide.pdf"
