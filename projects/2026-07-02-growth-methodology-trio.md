# 增长方法论三件套（A/B 模板 + 群健康度 + 用户画像）

| 字段 | 内容 |
|------|------|
| 记录日期 | 2026-07-02 |
| 项目周期 | 2026-07 ～ 2026-09（阶段 B） |
| 业务域 | 海外增长 · 方法论 · 全国家私域 |
| 状态 | draft |
| 标签 | 增长分析, A/B实验, 群健康度, 用户画像, PLQ, 活动配置 |

## 背景与问题

专项活动此前缺少统一实验框架：success line 事后改、群是否健康无固定看板、活动配置不基于用户结构。需要将 Pampas / PLQ v2 实践沉淀为可复用模板。

## 我的职责与行动

- 设计 **A/B 实验标准模板**（L1～L5 指标分层 + 基线/uplift + 事前 success criteria）
- 设计 **群健康度指标 GHS**（池子减法 + 30d 活跃 + PLQ 运营包 + 告警阈值）
- 设计 **国家×渠道用户画像模板**（Pulse + PLQ + 活动配置映射表）
- MY 微信首版实装：`build_my_loyalty_layers.py`、Bitable 同步、Pampas 企划 L5 对照
- 写入 ROADMAP §1.5 与 `docs/templates/` 三份定稿文档

## 量化结果

| 指标 | 结果 | 口径/备注 |
|------|------|-----------|
| A/B 模板 | v1 定稿 | 首案例：Pampas L1～L5 |
| GHS 子项 | MY 活跃率 **63.7%** | 135/212，30d |
| PLQ 运营包 | 核心 65 / 待唤醒 62 / 拉回 20 | MY 微信 2026-07-02 |
| 画像实装 | MY × 微信 ✅ | ID × WA 过渡中 |
| 模板文件 | 3 份 | abtest / group-health / portrait |

## 技能与工具

实验设计、PLQ v2、Pulse/TTR、本地底库滚算、飞书企划自动化、指标字典维护

## 简历 bullet 草稿

1. 沉淀海外私域 **A/B 实验标准模板**（L1～L5 分层 + 事前 success line），统一 Pampas 等专项活动的基线对照与 uplift 复盘口径
2. 设计 **群健康度 GHS**（触达率、30d 活跃、PLQ 运营包），MY 微信活跃率 63.7%、核心维护包 65 人，支撑活动立项与周复盘
3. 建立 **国家×渠道用户画像** 模板（Pulse + PLQ 七类 + 活动配置映射），将画像信号直接映射到券力度与玩法选择，避免 8 折新品类失效

## 原始素材 / 备注

- 模板：`D:/cotti-data/docs/templates/`
- **Pampas 实验卡片（已填）**：`data/meta/experiments/EXP-MY-WX-PAMPAS-20260701.md`
- ROADMAP：`§1.5 增长方法论三件套`
- skill：`cotti-my-wechat-segments`
- **待补充**：Pampas L5 首跑复盘数字；GHS 合成指数 v1.1；ID WA PLQ 迁移完成
