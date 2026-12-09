# wuthesis Makefile
#
# 常用目标：
#   make            # 同步类文件并编译 thesis 与 proposal
#   make thesis     # 编译 Thesis/thesis.tex
#   make proposal   # 编译 Proposal/proposal.tex
#   make sync       # 把 src/ 的类文件复制到 Thesis/ 与 Proposal/
#   make check      # 检查副本是否与 src/ 一致（CI 使用）
#   make guide      # 由 UserGuide.md 重新生成 UserGuide.pdf
#   make dist       # 生成可发布的 zip（dist/）
#   make clean      # 清理编译产物

SHELL := /bin/bash
VERSION := $(shell cat VERSION)

.PHONY: all thesis proposal sync check guide dist clean

all: sync thesis proposal

sync:
	@scripts/sync-class.sh

check:
	@scripts/sync-class.sh --check

guide:
	@scripts/build-userguide-pdf.sh

thesis:
	cd Thesis && latexmk -xelatex -interaction=nonstopmode -halt-on-error thesis.tex

proposal:
	cd Proposal && latexmk -xelatex -interaction=nonstopmode -halt-on-error proposal.tex

dist: sync
	@scripts/package-release.sh

clean:
	-cd Thesis && latexmk -C thesis.tex
	-cd Proposal && latexmk -C proposal.tex
	rm -rf dist
