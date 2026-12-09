# 贡献指南

感谢你对 `wuthesis` 的关注！本文件说明仓库的组织方式、开发流程与发布规范。

## 仓库结构约定

- `src/` 是类文件（`wuthesis.cls`、`wuthesis.def`）的**唯一源目录**。
- `Thesis/`、`Proposal/` 中的类文件是同步生成的副本，用于保证每个示例目录
  可以独立编译、上传 Overleaf / TexPage，或打包发布。
- **不要直接修改** `Thesis/wuthesis.cls`、`Proposal/wuthesis.cls` 等副本；
  修改 `src/` 后运行：

  ```bash
  make sync      # 同步副本
  make check     # 校验副本一致性
  ```

- CI 会在每个 PR 上运行 `make check`，副本不一致会导致检查失败。

## 修改类文件

1. 编辑 `src/wuthesis.cls` 或 `src/wuthesis.def`；
2. `make sync`；
3. 编译两个示例，确认没有新增错误：

   ```bash
   make thesis
   make proposal
   ```

4. 提交 `src/` 与同步后的副本（三者应一起出现在 diff 中）。

## 版本号

版本号遵循[语义化版本](https://semver.org/lang/zh-CN/)：

- **MAJOR**：不兼容的接口或版式变更；
- **MINOR**：新增功能、新增选项，向下兼容；
- **PATCH**：问题修复与文档更新。

版本信息分布在两处，发布前需保持一致：

| 位置 | 说明 |
| --- | --- |
| `VERSION` | 纯文本版本号，供脚本与 CI 使用 |
| `src/wuthesis.cls`、`src/wuthesis.def` 中的 `\GetIdInfo $Id: ...$` | 写入 PDF 元数据与 `\ProvidesExplClass` |

更新版本时：

1. 修改 `VERSION`；
2. 修改 `src/` 中两个 `\GetIdInfo` 行的版本号与日期；
3. `make sync`；
4. 在 `CHANGELOG.md` 中新增对应条目；
5. 提交后打标签 `vX.Y.Z`。

## 提交与 PR

- 一个 PR 尽量只做一件事（修复 / 功能 / 文档分开）；
- 提交信息使用清晰的祈使句，例如 `fix: 页眉缺少章编号`；
- PR 描述中说明：改动内容、影响的示例（Thesis / Proposal / 两者）、
  是否已本地编译验证；
- 不要提交编译产物（`.aux`、`.log`、`.pdf` 等），仓库已通过 `.gitignore` 忽略。

## 发布流程

1. 确认 `make check`、`make thesis`、`make proposal` 均通过；
2. 更新 `VERSION`、`\GetIdInfo`、`CHANGELOG.md` 并合并；
3. 打标签并推送：

   ```bash
   git tag -a v0.1.0 -m "wuthesis v0.1.0"
   git push origin v0.1.0
   ```

4. `.github/workflows/release.yml` 会自动编译示例、生成
   `dist/wuthesis-v<版本>-<日期>.zip`，并附加到 GitHub Release。

## 首次发布到 GitHub

如果这是一个尚未初始化的本地目录，可以按下面的步骤发布：

```bash
git init
git add .
git commit -m "Initial import of wuthesis v0.1.0"
git branch -M master
git remote add origin <your-repository-url>
git push -u origin master
```

本项目的正式仓库为
[https://github.com/sliuwl/WestlakeThesis](https://github.com/sliuwl/WestlakeThesis)。

推送后，可以在 GitHub 仓库的 **Actions** 页面查看编译结果，在 **Releases** 页面查看发布包；
`README.md` 中的版本徽章与 `CITATION.cff` 均为静态信息，发布新版本时请一并更新。

## 报告问题

请通过 GitHub Issues 反馈，并尽量附上：

- 使用的 TeX Live 版本与编译引擎（XeLaTeX / LuaLaTeX）；
- 最小可复现示例（MWE）；
- 完整的 `.log` 中相关报错片段。
