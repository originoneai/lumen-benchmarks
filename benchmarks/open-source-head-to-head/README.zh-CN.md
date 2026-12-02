# 主流开源 Data Agent 横向实测对比（同底座 `GLM-5.3-Flash`，5 大系统 × 5 条公开赛道）

[English](README.md) | [简体中文](README.zh-CN.md)

[![Systems](https://img.shields.io/badge/Systems_Evaluated-5_(Lumen_%2B_4_OSS)-blue)](#一5-大系统--5-条公开赛道成绩总表严格同底座-glm-53-flash11-同题对齐)
[![Tasks](https://img.shields.io/badge/Audited_Tasks-1240_(248_x_5_Systems)-brightgreen)](#三公平性纪律与开源版本核实)
[![Backbone](https://img.shields.io/badge/Controlled_Backbone-GLM--5.3--Flash-orange)](#三公平性纪律与开源版本核实)
[![Audit Discrepancies](https://img.shields.io/badge/Independent_Audit_Diffs-0-informational)](#四一键核验)

本实测在同一 **`GLM-5.3-Flash`** 模型底座与完全一致的官方原版评测脚本下，将 **OriginOne Lumen** 与 4 个最新主流开源 Data Agent / ChatBI 项目——**DB-GPT（`v0.8.3`）**、**Wren AI（`v0.18.0`）**、**积木问数 / JimuChatBI（`1.2.0` / `JimuReport v2.5.6.1`）**、**SuperSonic（`master`）**——在 5 条国际公开赛道（每系统 `248` 题，5 系统合计 **`1,240` 条逐题黑盒结果**）上进行了真机实测与独立零误差复核。

---

## 一、5 大系统 × 5 条公开赛道成绩总表（严格同底座 `GLM-5.3-Flash`，1:1 同题对齐）

> **同口径与双指标公平披露原则**：本表全部 5 个系统均运行在**完全相同的 `248` 题**与 **`GLM-5.3-Flash`** 底座（BIRD-Interact 均使用同一 `GLM-5.3-Flash` 用户模拟器，UCB DataAgentBench 均采用 `Hints=No`）。对原生不支持 SQLite 或多源查询的开源项目，同时披露 **严格原生得分** 与 **无损镜像 / 诊断得分**。OriginOne Lumen 全部 `248/248` 题与 4 家开源项目全部 `992/992` 题均归档于 [`results/`](results/) 并由 [`verify.sh`](verify.sh) 逐条复算。

| 公开权威榜单 / 赛道 | 题集与官方评分器 | **OriginOne Lumen**<br>*(同底座 `GLM-5.3-Flash`)* | **DB-GPT `v0.8.3`**<br>(`react-agent` + `code_interpreter`) | **Wren AI `v0.18.0`**<br>(`wren-pydantic` + MDL) | **积木 / JimuChatBI `1.2.0`**<br>(`JimuReport v2.5.6.1`) | **SuperSonic `master`**<br>(`Headless BI + ChatBI`) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **1. BIRD-Interact**<br>*(PG14 两阶段多轮澄清 + CRUD)* | `dii-v1-muscle` **`21/21`**<br>官方 `replay_trace` 复核（`GLM-5.3-Flash` 模拟器） | **`76.67%`** *(16.10/21)* | **`37.14%`** *(7.80/21)* | **`40.00%`** *(8.40/21)* | **`0.00%`** *(0/21)* | **`0.00%`** *(0/21)* |
| **2. UCB `DataAgentBench`**<br>*(PG/SQLite/DuckDB/BSON，`Hints=No`)* | 核心多库 **`37/54`**<br>官方 `validate.py` | **`75.68%`** *(28/37)* | **`43.24%`** *(16/37)* | 原生 **`0.00%`**<br>*(诊断 **`37.84%`**)* | 审计 **`5.41%`** *(2/37)*<br>*(原始 `8.11%`，3/37)* | **`0.00%`** *(0/37)* |
| **3. Adyen/HF `DABstep`**<br>*(长业务手册 + 多表推理)* | 公开真值 `dev` **`10/10`**<br>官方 `scorer.py` | **`60.00%`** *(6/10)* | **`40.00%`** *(4/10)* | **`40.00%`** *(4/10)* | **`0.00%`** *(0/10)* | **`0.00%`** *(0/10)* |
| **4. Spider 2.0-Lite (SQLite)**<br>*(复杂企业级多表分析 SQL)* | 全 30 库分层 **`80/135`**<br>官方 `evaluate.py` | **`53.75%`** *(43/80)* | **`32.50%`** *(26/80)* | 原生 **`0.00%`**<br>*(DuckDB 镜像 **`51.25%`**)* | **`43.75%`** *(35/80)* | 原生 **`0.00%`**<br>*(PG17 镜像 **`1.25%`**)* |
| **5. BIRD SQLite（100 题抽样）**<br>*(精确执行匹配，11 个 BIRD 库)* | 全 11 库分层 **`100`** *(2024 抽样集)*<br>官方 `evaluation_ex.py` | **`64.00%`** *(64/100)* | **`60.00%`** *(60/100)* | 原生 **`0.00%`**<br>*(DuckDB 镜像 **`52.00%`**)* | **`30.00%`** *(30/100)* | 原生 **`0.00%`**<br>*(PG17 镜像 **`3.00%`**)* |
| **5 赛道宏平均（严格原生同口径）** | 单版本 5 赛道等权均分 | **`66.02%`** | **`42.58%`** *(开源原生 #1)* | **`16.00%`** *(含诊断: **`44.22%`**)* | **`15.83%`** *(原始 **`16.37%`**)* | **`0.00%`** *(含诊断: **`0.85%`**)* |

---

## 二、OriginOne Lumen 各赛道最新正式单模型打榜参考（口径差异逐项透明标注）

除上述单一版本严格同底座 `GLM-5.3-Flash` 横评外，下表列出 OriginOne Lumen 在各公开赛道的最新单模型正式打榜成绩（因各赛道的发布版本、底座模型、数据集版本或 `Hints` 协议口径不同，不强行混算跨口径宏均分）：

| 赛道 | 题集对齐说明 | OriginOne Lumen 正式成绩 | 底座模型与官方协议披露 | 归档文件 |
| :--- | :--- | :---: | :--- | :--- |
| **BIRD-Interact (PG14)** | 同一 `21/21` `dii-v1-muscle` | **`84.76%`**（`17.80/21`） | `GLM-5.3-Flash`（12 月新版）+ `GLM-5.3-Flash` 用户模拟器（`21/21` replay 复验） | [`results/originone_lumen/bird_interact/results_glm53flash.jsonl`](results/originone_lumen/bird_interact/results_glm53flash.jsonl) · [`TRACE_CHECKSUMS.sha256`](results/originone_lumen/bird_interact/TRACE_CHECKSUMS.sha256) |
| **BIRD-Interact (PG14)** | 同一 `21/21` `dii-v1-muscle` | **`83.33%`**（`17.50/21`，官方 #1 Solo） | `gpt-6.1-sol` + 官方 `gpt-6-luna` 用户模拟器（`21/21` replay 复验） | [`../bird-interact-dii-public200/`](../bird-interact-dii-public200/) |
| **UCB `DataAgentBench`** | 精确 `37/37` 核心多库子集 | **`83.78%`**（`31/37`） | `GLM-5.4` · 官方 DAB-54 Trial-0 Pass@1（`Hints=Yes`，区别于上表 `Hints=No`） | [`results/originone_lumen/dab/ucb_dab_37_glm54.jsonl`](results/originone_lumen/dab/ucb_dab_37_glm54.jsonl) |
| **Adyen/HF `DABstep`** | 精确同一 `10/10` 公开 `dev` | **`70.00%`**（`7/10`） | `GLM-5.4` · 官方原版 Adyen `scorer.py` | [`results/originone_lumen/dab/dabstep_dev_10_glm54.jsonl`](results/originone_lumen/dab/dabstep_dev_10_glm54.jsonl) |
| **Spider 2.0-Lite (SQLite)** | 精确同一 `80/80` 分层 ID | **`60.00%`**（`48/80`） | `GLM-5.4` · 官方原版 `evaluate.py`（零误差） | [`results/originone_lumen/spider2/results_80_glm54.jsonl`](results/originone_lumen/spider2/results_80_glm54.jsonl) |
| **BIRD Mini-Dev (SQLite)** | 官方 `2026-10-28` 全集（`500/500`，同 11 库） | **`90.60%`**（`453/500` EX · `90.29%` Soft-F1） | `GLM-5.4` · 官方新版全集（`92%` Challenging，不同于上表 2024 100 题抽样集） | [`../bird-mini-dev-sqlite/`](../bird-mini-dev-sqlite/) |

---

## 三、公平性纪律与开源版本核实

1. **上游源码零篡改**：4 个开源项目均按官方发布版本原封不动部署（`DB-GPT v0.8.3` `547882b8`、`Wren AI v0.18.0` `7ec42c34`、`JimuChatBI 1.2.0` / `JimuReport v2.5.6.1` `003a97e6`、`SuperSonic master` `e3928d09`）。
2. **统一拒答误判过滤口径**：全部 5 个系统在 UCB `DataAgentBench` 上的实质性作答均严格保留上游 `validate.py` 原始裁定；仅对明确拒绝作答却被上游 LLM 评分器误判通过的记录在审计列标记（`jimuchatbi/dab/results.jsonl` 的 `crmarenapro/query1` 返回“无法完成该需求...”），同时披露并复算原始分（`8.11%` / 宏均 `16.37%`）与审计分（`5.41%` / 宏均 `15.83%`）。
3. **全量 5 系统零误差复算与哈希承诺**：同底座 5 系统 `1,240` 条结果、Wren AI DuckDB 镜像（BIRD `52.0%` / `99.0%` exec、Spider2 `51.25%` / `95.0%` exec）、SuperSonic PG17 镜像、全部 `6 × 21` 条 BIRD-Interact 轨迹 SHA-256 承诺（`TRACE_CHECKSUMS.sha256`，横评 Lumen 侧按单题 `record.json` 归档、四家开源系统按 `events.jsonl` 归档，均支持榜单维护方索取逐字节核验）及全部最新单模型产物（含 DAB `raw_answer_sha256`）均由 [`verify.sh`](verify.sh) 逐条复算，0 误差。

---

## 四、一键核验

```bash
cd benchmarks/open-source-head-to-head
./verify.sh
```
