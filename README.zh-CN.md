# OriginOne Lumen — 公开权威榜单评测结果仓库

[English](README.md) | [简体中文](README.zh-CN.md)

[![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![BIRD-Interact](https://img.shields.io/badge/BIRD--Interact_DII_Public--200-83.33%25_(%231_Solo)-gold)](benchmarks/bird-interact-dii-public200/)
[![BIRD Mini-Dev SQLite](https://img.shields.io/badge/BIRD_Mini--Dev_SQLite_(GLM--5.4)-90.60%25_EX-brightgreen)](benchmarks/bird-mini-dev-sqlite/)
[![Contoso Semantic Layer](https://img.shields.io/badge/Contoso_Semantic_Layer_(DeepSeek--Flash)-90.91%25_Analytical-blue)](benchmarks/contoso-semantic-layer/)
[![OSS Head-to-Head](https://img.shields.io/badge/开源横向实测_5赛道-66.02%25_vs_42.58%25-purple)](benchmarks/open-source-head-to-head/README.zh-CN.md)
[![DABstep](https://img.shields.io/badge/DABstep_(GLM--5.4)-核心Hard_98.59%25_|_Hub_78.84%25-teal)](benchmarks/dabstep/README.zh-CN.md)

本仓库用于公开发布 **OriginOne Lumen**（元一智能企业级数据智能 Agent 平台）在国际权威 Data Agent / Text-to-SQL 榜单上的正式评测成绩、可独立复算的黑盒预测文件、官方原版评分日志与 SHA-256 校验清单。

> **核验原则**：本仓库每项成绩均来自单版本统一全量评测、未修改的官方评测脚本与 SHA-256 黑盒校验产物，确保外部研究者与榜单维护团队可独立复核真实性；系统内部架构与实现细节属于商业机密，不对外公开。详见 [`METHODOLOGY.md`](METHODOLOGY.md)。

---

## 已发布公开成绩总览

| 权威榜单 | 数据集与协议 | 底座模型 | 官方实测成绩 | 榜单对标参考 | 可独立核验产物 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **[BIRD-Interact](benchmarks/bird-interact-dii-public200/)** (`birdsql/dii-v1-muscle`) | `public-200`（全量 21 题 PG14） | `gpt-6.1-sol` + 官方 `gpt-6-luna` 用户模拟器 | **`83.33%` Normalized Reward**（`17.50/21` · P1 `90.48%` · P2 `66.67%` · `21/21` replay 复验） | **官方同协议独立第 1**（领先 `Claude Opus 5.5` `80.00%` `+3.33 pp`；领先同底座 `GPT-6.1 Sol` `67.62%` `+15.71 pp`） | [报告](benchmarks/bird-interact-dii-public200/README.md) · [`TRACE_CHECKSUMS.sha256`](benchmarks/bird-interact-dii-public200/TRACE_CHECKSUMS.sha256) · [`verify.sh`](benchmarks/bird-interact-dii-public200/verify.sh) |
| **[BIRD Mini-Dev](benchmarks/bird-mini-dev-sqlite/)** (`birdsql/bird_mini_dev`) | `2026-10-28` 版 · SQLite（500 题） | **`GLM-5.4`**（单模型） | **`90.60%` Official EX**（`453/500`）· **`90.29%` Soft-F1** · `99.8%` 可执行 | **总榜第 2 / 非 Claude 与国产模型第 1**（超越 `Claude Opus 5.5` `90.00%`、`GPT-6.1 Sol` `88.00%`；仅次于 `Exec-repair + Opus 5.5` `93.40%`） | [报告](benchmarks/bird-mini-dev-sqlite/README.md) · [`predict_mini_dev_sqlite.json`](benchmarks/bird-mini-dev-sqlite/predict_mini_dev_sqlite.json) · [`eval_ex.txt`](benchmarks/bird-mini-dev-sqlite/eval_ex.txt) · [`verify.sh`](benchmarks/bird-mini-dev-sqlite/verify.sh) |
| **[Contoso 语义层基准](benchmarks/contoso-semantic-layer/)** (`cubedevinc/semantic-layer-benchmark`) | Contoso 100 · PostgreSQL（`n=99`，剔除上游超时 `q33`） | **`DeepSeek-Flash`**（单模型） | **`90.91%` Cube ANALYTICAL**（`90/99`）· **`69.70%` STRICT**（`69/99`）· `100%` 可执行 | 超越 Cube 官方基线（`GPT-5.4 + Sem` `74.7%` `+16.21 pp`；`Opus 4.7 + Sem` `78.8%` `+12.11 pp`） | [报告](benchmarks/contoso-semantic-layer/README.md) · [`results.jsonl`](benchmarks/contoso-semantic-layer/results.jsonl) · [`verify.sh`](benchmarks/contoso-semantic-layer/verify.sh) |
| **[主流开源 5 赛道横向实测](benchmarks/open-source-head-to-head/README.zh-CN.md)** (BIRD / Spider2 / DAB / DABstep / BIRD-Interact) | 5 条公开赛道 · 每系统 `248` 题（5 系统 `1,240` 题全量复核） | 同底座 `GLM-5.3-Flash`（+ 分赛道单模型参考） | **严格同底座 `66.02%`**（单一版本统一全量评测） | **全部 5 条赛道第 1**（对比 `DB-GPT v0.8.3` `42.58%`、`Wren AI v0.18.0` `16.00%` 原生 / `44.22%` 诊断、`JimuChatBI 1.2.0` `15.83%` 审计 / `16.37%` 原始、`SuperSonic master` `0.00%`） | [中文详报](benchmarks/open-source-head-to-head/README.zh-CN.md) · [English](benchmarks/open-source-head-to-head/README.md) · [`manifest.json`](benchmarks/open-source-head-to-head/manifest.json) · [`verify.sh`](benchmarks/open-source-head-to-head/verify.sh) |
| **[DABstep](benchmarks/dabstep/README.zh-CN.md)** (`adyen/DABstep`) | 隐藏测试集（450 题：Easy `72` + Hard `378`） | **`GLM-5.4`**（单模型） | **明确核心 Hard `98.59%`**（`279/283` 官方 Hub）· **全量本地数学核验 `98.15%`**（`371/378`）· **官方 Hub 盲跑**：Easy `86.11%`（`62/72`）、Hard `78.84%`（`298/378`） | 已正式发布于官方 HF Hub（`OriginOneAI-Lumen`）；v1 Validated 榜官方已关闭待推 `DABStep-v2`（参考 Validated `#1` NVIDIA KGMON：`87.50%` / `89.95%`） | [中文详报](benchmarks/dabstep/README.zh-CN.md) · [English](benchmarks/dabstep/README.md) · [`family_breakdown.json`](benchmarks/dabstep/family_breakdown.json) · [`verify.sh`](benchmarks/dabstep/verify.sh) |

---

## 一键核验

```bash
./benchmarks/bird-mini-dev-sqlite/verify.sh
./benchmarks/bird-interact-dii-public200/verify.sh
./benchmarks/contoso-semantic-layer/verify.sh
./benchmarks/open-source-head-to-head/verify.sh
./benchmarks/dabstep/verify.sh
```

---

## 联系与许可

- **组织**：OriginOne AI（[github.com/originoneai](https://github.com/originoneai)）
- **榜单复核与合作联系**：`originoneai@gmail.com`
- **开源许可**：[Apache-2.0](LICENSE)
