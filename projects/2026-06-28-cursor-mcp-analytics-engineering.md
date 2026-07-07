# Cursor + MCP 海外增长数据分析工程体系

| 字段 | 内容 |
|------|------|
| 记录日期 | 2026-07-07 |
| 项目周期 | 2026-05 ～ 至今 |
| 业务域 | 海外增长 · AI 工程化 · 数据分析基础设施 |
| 状态 | ready |
| 标签 | Cursor, MCP, Skill, daVinci, Python, ROADMAP, GitHub |
| 来源对话 | [MCP 工程化](9eeaeff5-c796-4508-adff-b15b3dfce044) 等 |

## 背景与问题

海外增长分析依赖 Trino 取数 + Python 自动化，但个人口径难以复用、新人上手成本高；需将分析师经验沉淀为可执行的 AI 协作体系，并向 AI 应用部交付可推广方案。

## 我的职责与行动

- 搭建 **daVinci MCP** 三区（APAC/EU/NA）直连取数，自然语言 → 口径正确 SQL
- 沉淀 **9 个业务 Skill**（`cotti-overseas-sql`、local-csv-pull、feishu-push 等）+ **70+ Python 脚本**
- 编写 **ROADMAP 7 步成熟度模型**（步骤 1–5 基本完成）与 **AGENT-HANDOFF** 交接文档
- 自建 **weather MCP**（Open-Meteo）支撑预测类分析
- 同步 GitHub：`TheZ1997000/cotti-overseas-sql`、`TheZ1997000/career-portfolio`
- 形成「对话取数 → 本地底库滚算 → 飞书/Boss 推送」全链路 AI 协作范式

## 量化结果

| 指标 | 结果 | 口径/备注 |
|------|------|-----------|
| 业务 Skill | **9 个** | 含 SQL 口径、拉数、飞书、Boss |
| Python 脚本 | **70+** | `D:/cotti-data/scripts/` |
| ROADMAP 进度 | 步骤 1–5 完成 | 含 nightly/weekly 流水线 |
| MCP 服务 | daVinci + weather | 支撑取数与预测 |
| GitHub 仓库 | 2 个 | skills + portfolio |

## 技能与工具

Cursor Agent、MCP 协议、Python、Trino、Skill 工程、文档驱动开发

## 简历 bullet 草稿

1. 从 0 搭建 **Cursor + MCP** 海外增长分析工程体系，沉淀 9 个业务 Skill 与 70+ 脚本，实现「自然语言 → 口径正确 SQL → 自动化流水线」
2. 设计 **7 步成熟度 ROADMAP** 与 AGENT-HANDOFF 交接规范，支撑团队复用与个人知识资产 GitHub 同步
3. 落地 daVinci 三区 MCP 直连取数，将分析师口径固化为可执行 Skill，显著降低重复取数与口径偏差成本

## 关联项目

- [海外私域数据自动化平台](2026-06-26-overseas-private-domain-data-platform.md)（工程落地主体）
- [指标字典 v1](2026-06-30-metrics-dictionary-governance.md)（口径沉淀于 skill）
