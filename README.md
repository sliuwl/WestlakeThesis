# wuthesis

**西湖大学学位论文 LaTeX 模板**

仓库：<https://github.com/sliuwl/WestlakeThesis>

![version](https://img.shields.io/badge/version-0.1.0-blue)
![LaTeX](https://img.shields.io/badge/LaTeX-XeLaTeX%20%7C%20LuaLaTeX-008080)
![license](https://img.shields.io/badge/license-LPPL--1.3c-lightgrey)
![language](https://img.shields.io/badge/language-Chinese-red)
[![Build](https://github.com/sliuwl/WestlakeThesis/actions/workflows/build.yml/badge.svg)](https://github.com/sliuwl/WestlakeThesis/actions/workflows/build.yml)

`wuthesis` 是一个面向西湖大学本科、硕士、博士学位论文与开题报告的 LaTeX 模板。
它基于 [fduthesis](https://github.com/stone-zeng/fduthesis) 改写，使用 `ctexbook`
排版中文，支持 XeLaTeX 与 LuaLaTeX 编译。

## 特性

- 符合西湖大学论文格式要求的封面、页眉、页码与章节样式；
- 同时提供**毕业论文**（`Thesis/`）与**开题报告**（`Proposal/`）两套示例；
- 页眉与章标题完全一致（编号章显示“第 X 章 标题”）；
- 参考文献支持 BibTeX（`Thesis`）与 biblatex + Biber（`Proposal`）两种后端；
- 提供 `Makefile`、本地 `latexmkrc` 与 GitHub Actions，编译流程可复现。

## 目录结构

```text
.
├── src/                    # 类文件源目录（唯一的维护入口）
│   ├── wuthesis.cls
│   └── wuthesis.def
├── Thesis/                 # 毕业论文示例（可直接编译）
│   ├── thesis.tex
│   ├── thesis.bib
│   ├── wuthesis.cls        # 由 src/ 同步生成，请勿直接修改
│   └── wuthesis.def
├── Proposal/               # 开题报告示例（可直接编译）
│   ├── proposal.tex
│   ├── proposal.bib
│   ├── wuthesis.cls        # 由 src/ 同步生成，请勿直接修改
│   └── wuthesis.def
├── UserGuide/              # 用户手册（Markdown 与配图）
├── scripts/                # 维护脚本（同步类文件、打包发布）
├── .github/workflows/      # CI：编译检查与 Release
├── Makefile
├── VERSION                 # 当前版本号
└── CHANGELOG.md
```

> `Thesis/` 与 `Proposal/` 中保留类文件副本，是为了让每个目录都能独立编译
> （本地直接 `xelatex`、Overleaf 单目录上传、发布 zip）。
> **修改类文件时请只改 `src/`，然后运行 `make sync`。**

## 快速开始

### 在线编译

- **TexPage（国内推荐）**：服务器位于国内，访问与编译较稳定。
  详见 [User Guide](UserGuide/UserGuide.md)。
- **Overleaf**：导入 zip 后把编译器改为 XeLaTeX。

### 本地编译

需要完整的 TeX Live（含 `ctex`、`fontspec`、`xeCJK` 等宏包）以及 XeLaTeX。

```bash
# 方式一：使用 Makefile
make thesis      # 编译 Thesis/thesis.tex
make proposal    # 编译 Proposal/proposal.tex

# 方式二：进入示例目录手动编译
cd Thesis
xelatex thesis
bibtex  thesis
xelatex thesis

cd ../Proposal
xelatex proposal
biber   proposal
xelatex proposal
```

`Thesis/` 与 `Proposal/` 中的 `latexmkrc` 已把编译器设为 XeLaTeX，
因此也可以直接运行 `latexmk`。

## 维护

```bash
make sync    # 把 src/ 的类文件同步到 Thesis/ 与 Proposal/
make check   # 检查副本是否一致（CI 使用）
make guide   # 由 UserGuide.md 重新生成 UserGuide.pdf
make dist    # 生成 dist/wuthesis-v<版本>-<日期>.zip
make clean   # 清理编译产物
```

版本号记录在 `VERSION` 中，并写入 `src/wuthesis.cls` 与 `src/wuthesis.def`
的 `\GetIdInfo`。发布新版本时请同步更新 `CHANGELOG.md`，再打 `vX.Y.Z` 标签；
GitHub Actions 会编译示例并生成发布包。详见 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 维护者

本项目由 **刘仕（Shi Liu）** 维护。

- GitHub: [@sliuwl](https://github.com/sliuwl)
- 问题反馈与贡献：请通过 GitHub Issues 或 Pull Requests 提交。

## 许可证

本项目以 [LaTeX Project Public License 1.3c](LICENSE)（LPPL-1.3c）发布。
模板改编自 fduthesis（作者：曾祥东 / Xiangdong Zeng），在此致谢。

## 致谢

- [fduthesis](https://github.com/stone-zeng/fduthesis)：本模板的源头；
- [CTeX](https://ctan.org/pkg/ctex)：中文排版支持；
- 所有为本模板提出建议与反馈的老师、同学。
