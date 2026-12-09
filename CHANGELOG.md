# Changelog

本文件记录 wuthesis 模板的所有重要变更。

格式参考 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)，
版本号遵循 [语义化版本](https://semver.org/lang/zh-CN/)。

## [Unreleased]

## [0.1.0] - 2026-12-09

### Added

- 整理为可持续维护的 GitHub 项目结构，补充 `README.md`、`CONTRIBUTING.md`、
  `CHANGELOG.md`、`CITATION.cff`、`.gitignore`、`.gitattributes`、`Makefile`
  以及 GitHub Actions 编译 / 发布工作流。
- 新增 `VERSION` 文件，类文件通过 `\GetIdInfo` 提供版本与日期信息。
- 新增 `src/` 作为类文件的唯一源目录，并通过 `scripts/sync-class.sh`
  同步到 `Thesis/` 与 `Proposal/`，由 CI 校验副本一致性。
- User Guide 新增 TexPage 在线编译方案（推荐国内用户使用）。

### Changed

- 页眉与章标题完全一致：编号章页眉显示“第X章 标题”，
  不再只显示标题（例如“第 2 章 数学基础”）。
- 合并 `Thesis/` 与 `Proposal/` 中已分叉的 `wuthesis.cls`：
  开题报告版式（左右页眉、页眉字体、章节首页样式）改由
  `type = proposal` 选项在单一类文件内控制。

### Fixed

- 修正 `wuthesis.def` 中 `\GetIdInfo` 误写为 `wuthesis.cls` 的问题。
- 修正 User Guide 拆分目录中失效的用户手册链接。
