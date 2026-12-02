# Open-Source Data Agent Head-to-Head Benchmark (`GLM-5.3-Flash`, 5 Systems × 5 Public Tracks)

[English](README.md) | [简体中文](README.zh-CN.md)

[![Systems](https://img.shields.io/badge/Systems_Evaluated-5_(Lumen_%2B_4_OSS)-blue)](#5-system--5-track-scoreboard-controlled-glm-53-flash)
[![Tasks](https://img.shields.io/badge/Audited_Tasks-1240_(248_x_5_Systems)-brightgreen)](#evaluation-protocol--fairness-rules)
[![Backbone](https://img.shields.io/badge/Controlled_Backbone-GLM--5.3--Flash-orange)](#evaluation-protocol--fairness-rules)
[![Audit Discrepancies](https://img.shields.io/badge/Independent_Audit_Diffs-0-informational)](#independent-verification)

Controlled, same-backbone (`GLM-5.3-Flash`) evaluation comparing **OriginOne Lumen** against four latest open-source Data Agent / ChatBI projects — **DB-GPT (`v0.8.3`)**, **Wren AI (`v0.18.0`)**, **JimuChatBI (`1.2.0` / `JimuReport v2.5.6.1`)**, and **SuperSonic (`master`)** — across **five public benchmarks** (`248` tasks per system, **`1,240` audited black-box evaluation rows** total across all 5 systems), executed using unmodified upstream code and official benchmark evaluators.

---

## 5-System × 5-Track Scoreboard (Controlled `GLM-5.3-Flash`, 1:1 Task Parity)

> **Fairness & Dual-Metric Policy**: All five systems in this table are evaluated on the **exact same `248` tasks** using **`GLM-5.3-Flash`** (including the same `GLM-5.3-Flash` User Simulator on BIRD-Interact and `Hints=No` on UCB DataAgentBench). For open-source projects lacking native SQLite or cross-engine connectors, both **strict native** and **lossless-mirror / diagnostic** scores are reported. All `248 / 248` OriginOne Lumen rows and all `992 / 992` open-source competitor rows are archived under [`results/`](results/) and recomputed by [`verify.sh`](verify.sh).

| Public Benchmark / Track | Exact Slice & Official Evaluator | **OriginOne Lumen**<br>*(Controlled `GLM-5.3-Flash`)* | **DB-GPT `v0.8.3`**<br>(`react-agent` + `code_interpreter`) | **Wren AI `v0.18.0`**<br>(`wren-pydantic` + MDL) | **JimuChatBI `1.2.0`**<br>(`JimuReport v2.5.6.1`) | **SuperSonic `master`**<br>(`Headless BI + ChatBI`) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **1. BIRD-Interact**<br>*(PG14 2-phase clarification + CRUD)* | `dii-v1-muscle` **`21 / 21`**<br>Official `replay_trace` verified (`GLM-5.3-Flash` UserSim) | **`76.67%`** *(16.10/21)* | **`37.14%`** *(7.80/21)* | **`40.00%`** *(8.40/21)* | **`0.00%`** *(0/21)* | **`0.00%`** *(0/21)* |
| **2. UCB `DataAgentBench`**<br>*(PG / SQLite / DuckDB / BSON, `Hints=No`)* | Core multi-DB **`37 / 54`**<br>Official `validate.py` | **`75.68%`** *(28/37)* | **`43.24%`** *(16/37)* | Native **`0.00%`**<br>*(Diag **`37.84%`**)* | Audited **`5.41%`** *(2/37)*<br>*(Raw `8.11%`, 3/37)* | **`0.00%`** *(0/37)* |
| **3. Adyen/HF `DABstep`**<br>*(Long business manuals + multi-table reasoning)* | Public GT `dev` **`10 / 10`**<br>Official `scorer.py` | **`60.00%`** *(6/10)* | **`40.00%`** *(4/10)* | **`40.00%`** *(4/10)* | **`0.00%`** *(0/10)* | **`0.00%`** *(0/10)* |
| **4. Spider 2.0-Lite (SQLite)**<br>*(Complex multi-table analytical SQL)* | Stratified 30-DB **`80 / 135`**<br>Official `evaluate.py` | **`53.75%`** *(43/80)* | **`32.50%`** *(26/80)* | Native **`0.00%`**<br>*(DuckDB mirror **`51.25%`**)* | **`43.75%`** *(35/80)* | Native **`0.00%`**<br>*(PG17 mirror **`1.25%`**)* |
| **5. BIRD SQLite (100-slice)**<br>*(Exact execution match, 11 BIRD DBs)* | Stratified 11-DB **`100`** *(2024 slice)*<br>Official `evaluation_ex.py` | **`64.00%`** *(64/100)* | **`60.00%`** *(60/100)* | Native **`0.00%`**<br>*(DuckDB mirror **`52.00%`**)* | **`30.00%`** *(30/100)* | Native **`0.00%`**<br>*(PG17 mirror **`3.00%`**)* |
| **5-Track Macro Average (Strict Native)** | Equal-weighted across 5 single-build tracks | **`66.02%`** | **`42.58%`** *(#1 OSS Native)* | **`16.00%`** *(with diag: **`44.22%`**)* | **`15.83%`** *(Raw **`16.37%`**)* | **`0.00%`** *(with diag: **`0.85%`**)* |

---

## Per-Track Latest Single-Model Official Submissions (Protocol Differences Explicitly Noted)

In addition to the single-build controlled `GLM-5.3-Flash` head-to-head above, the table below lists **OriginOne Lumen's** latest single-model official submissions on each track (intentionally NOT blended into a macro average because release versions, backbone models, dataset releases, or official `Hints` settings differ per track):

| Track | Exact Alignment | OriginOne Lumen Official Score | Backbone Model & Official Protocol Disclosure | Archived Artifact |
| :--- | :--- | :---: | :--- | :--- |
| **BIRD-Interact (PG14)** | Same `21 / 21` `dii-v1-muscle` | **`84.76%`** (`17.80/21`) | `GLM-5.3-Flash` (Dec release) + `GLM-5.3-Flash` UserSim (`21/21` replay verified) | [`results/originone_lumen/bird_interact/results_glm53flash.jsonl`](results/originone_lumen/bird_interact/results_glm53flash.jsonl) · [`TRACE_CHECKSUMS.sha256`](results/originone_lumen/bird_interact/TRACE_CHECKSUMS.sha256) |
| **BIRD-Interact (PG14)** | Same `21 / 21` `dii-v1-muscle` | **`83.33%`** (`17.50/21`, #1 Solo) | `gpt-6.1-sol` + official `gpt-6-luna` UserSim (`21/21` replay verified) | [`../bird-interact-dii-public200/`](../bird-interact-dii-public200/) |
| **UCB `DataAgentBench`** | Exact `37 / 37` core multi-DB slice | **`83.78%`** (`31/37`) | `GLM-5.4` · Official DAB-54 Trial-0 Pass@1 (`Hints=Yes`, vs. `Hints=No` above) | [`results/originone_lumen/dab/ucb_dab_37_glm54.jsonl`](results/originone_lumen/dab/ucb_dab_37_glm54.jsonl) |
| **Adyen/HF `DABstep`** | Exact `10 / 10` public `dev` | **`70.00%`** (`7/10`) | `GLM-5.4` · Official unmodified Adyen `scorer.py` | [`results/originone_lumen/dab/dabstep_dev_10_glm54.jsonl`](results/originone_lumen/dab/dabstep_dev_10_glm54.jsonl) |
| **Spider 2.0-Lite (SQLite)** | Exact `80 / 80` stratified IDs | **`60.00%`** (`48/80`) | `GLM-5.4` · Official unmodified `evaluate.py` (`0` diffs) | [`results/originone_lumen/spider2/results_80_glm54.jsonl`](results/originone_lumen/spider2/results_80_glm54.jsonl) |
| **BIRD Mini-Dev (SQLite)** | Official `2026-10-28` release (`500/500`, same 11 DBs) | **`90.60%`** (`453/500` EX · `90.29%` Soft-F1) | `GLM-5.4` · Full `2026-10-28` release (`92%` challenging; distinct from the 2024 100-slice above) | [`../bird-mini-dev-sqlite/`](../bird-mini-dev-sqlite/) |

---

## Evaluation Protocol & Fairness Rules

1. **Unmodified Upstream Source Code**: All four open-source systems were deployed cleanly from official upstream releases/commits (`DB-GPT v0.8.3` `547882b8`, `Wren AI v0.18.0` `7ec42c34`, `JimuChatBI 1.2.0` / `JimuReport v2.5.6.1` `003a97e6`, `SuperSonic master` `e3928d09`) with zero modifications to their core code.
2. **Strict Ground-Truth Isolation**: Gold SQL, ground-truth answers, and ambiguity specs were strictly isolated from every evaluated agent.
3. **Uniform Refusal-Only DAB Audit**: All substantive UCB `DataAgentBench` answers across all 5 systems retain verbatim upstream `validate.py` verdicts. Only explicit task refusals falsely accepted by the upstream LLM grader are flagged (`jimuchatbi/dab/results.jsonl`, `crmarenapro/query1`: `"无法完成该需求..."` -> `raw_correct: true`, `audited_correct: false`), and both raw (`8.11%` / `16.37%` macro) and audited (`5.41%` / `15.83%` macro) figures are reported and verified.
4. **Full 5-System Auditability & Trace Commitments**: Every controlled score (`1,240` tasks = `248 × 5` systems), every Wren AI DuckDB mirror (`BIRD` `52.0%` EX / `99.0%` exec; `Spider2` `51.25%` EX / `95.0%` exec) and SuperSonic PG17 mirror, all `6 × 21` BIRD-Interact SHA-256 trace commitments (`TRACE_CHECKSUMS.sha256` — hashing per-task `record.json` records for head-to-head Lumen runs and `events.jsonl` logs for the four open-source systems, all available on maintainer request), and every extracted latest slice (`raw_answer_sha256` on DAB) are independently verified by [`verify.sh`](verify.sh) with `0` discrepancies.

---

## Independent Verification

```bash
cd benchmarks/open-source-head-to-head
./verify.sh
```
