# 印尼 Tier-A 门店基线预测（Weather MCP + 季节模型）

| 字段 | 内容 |
|------|------|
| 记录日期 | 2026-07-07 |
| 项目周期 | 2026-06 ～ 进行中 |
| 业务域 | 海外增长 · ID WA 私域 · 活动 uplift 基线 |
| 状态 | draft |
| 标签 | 基线预测, Weather MCP, XGBoost, holdout, 印尼 |
| 来源对话 | [印尼基线预测](85665e99-6d45-4406-990c-20101712b71d) |

## 背景与问题

印尼竞猜卡活动需回答「无活动干预时销量/领券/核销会是多少」，才能评估 uplift。需建立可复用的基线预测链路，并防控数据泄漏。

## 我的职责与行动

- 自建 **weather MCP**（Open-Meteo 历史温湿度），合并 9 家 Tier-A 门店日销售面板
- 对比 XGBoost Poisson、HistGradientBoosting、**seasonal_weather** 等模型
- 沉淀数据泄漏防控与「全站 → 私域」三层预测架构
- 输出 `id_holdout_report.py` 与评估 CSV

## 量化结果

| 指标 | 结果 | 口径/备注 |
|------|------|-----------|
| 门店面板 | **9 店 × 94 天** | 846 行日粒度 |
| 核销预测 MAE | **2.98**/店·日 | seasonal_weather 最优（6 月测试窗） |
| 领券全国 MAE | **71.4**/日 | 同模型 |
| 训练/测试 | 180 / 63 行 | 6 月 holdout |

## 技能与工具

Python、XGBoost、季节模型、Weather MCP、holdout 评估、活动 uplift 设计

## 简历 bullet 草稿

1. 为印尼 WA 竞猜卡活动搭建 **无干预基线预测**链路，自建 Weather MCP 合并 9 店×94 天销售面板，核销预测 MAE **2.98**/店·日
2. 对比 XGBoost 与季节+天气模型，沉淀 holdout 评估与数据泄漏防控规范，支撑活动 uplift 量化复盘

## 关联项目

- [数据驱动活动策划](2026-06-30-data-driven-activity-planning.md)（印尼竞猜卡企划）
- [增长方法论三件套](2026-07-02-growth-methodology-trio.md)（A/B uplift 对照）

## 待补充

- 竞猜卡上线后实际 uplift vs 预测基线
- 模型是否接入 weekly 流水线
