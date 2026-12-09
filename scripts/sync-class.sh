#!/usr/bin/env bash
# 将 src/ 下的类文件同步到各示例目录（Thesis/、Proposal/）。
#
# 仓库中只有 src/wuthesis.cls 与 src/wuthesis.def 是“源文件”；
# Thesis/ 和 Proposal/ 中的副本是为了让每个目录都能独立编译
# （本地直接 xelatex、Overleaf 单目录上传、发布 zip）。
# 修改类文件后请运行本脚本，CI 会用 --check 校验副本是否一致。
#
# 用法：
#   scripts/sync-class.sh          复制 src/ 到 Thesis/ 和 Proposal/
#   scripts/sync-class.sh --check  只检查，不修改；不一致时退出码为 1

set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

check=false
case "${1:-}" in
  "") ;;
  --check) check=true ;;
  *)
    echo "用法: $0 [--check]" >&2
    exit 2
    ;;
esac

files=(wuthesis.cls wuthesis.def)
targets=(Thesis Proposal)
status=0

for dir in "${targets[@]}"; do
  for file in "${files[@]}"; do
    src="$root/src/$file"
    dst="$root/$dir/$file"
    if ! [ -f "$dst" ]; then
      echo "缺少文件: $dir/$file" >&2
      status=1
      continue
    fi
    if $check; then
      if ! cmp -s "$src" "$dst"; then
        echo "副本不一致: $dir/$file（请运行 scripts/sync-class.sh）" >&2
        status=1
      fi
    else
      cp "$src" "$dst"
      echo "已同步: $file -> $dir/"
    fi
  done
done

if $check && [ "$status" -eq 0 ]; then
  echo "类文件副本一致。"
fi

exit "$status"
