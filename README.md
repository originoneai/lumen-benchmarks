# OriginOne Lumen — Public Benchmark Results

[English](README.md) | [简体中文](README.zh-CN.md)

[![License](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![BIRD-Interact](https://img.shields.io/badge/BIRD--Interact_DII_Public--200-83.33%25_(%231_Solo)-gold)](benchmarks/bird-interact-dii-public200/)
[![BIRD Mini-Dev SQLite](https://img.shields.io/badge/BIRD_Mini--Dev_SQLite_(GLM--5.4)-90.60%25_EX-brightgreen)](benchmarks/bird-mini-dev-sqlite/)
[![Contoso Semantic Layer](https://img.shields.io/badge/Contoso_Semantic_Layer_(DeepSeek--Flash)-90.91%25_Analytical-blue)](benchmarks/contoso-semantic-layer/)
[![OSS Head-to-Head](https://img.shields.io/badge/OSS_5--Track_Head--to--Head-66.02%25_vs_42.58%25-purple)](benchmarks/open-source-head-to-head/)
[![DABstep](https://img.shields.io/badge/DABstep_(GLM--5.4)-98.59%25_Core_Hard_|_78.84%25_Hub_Hard-teal)](benchmarks/dabstep/)

Official public benchmark results, verifiable prediction files, official evaluator logs, and SHA-256 verification manifests for **OriginOne Lumen** — OriginOne AI's enterprise data agent platform.

> **Verification Policy**: Every published score is backed by a single uniform evaluation run, unmodified official evaluators, and SHA-256 verified black-box artifacts so any researcher or leaderboard maintainer can independently confirm result authenticity. See [`METHODOLOGY.md`](METHODOLOGY.md) for details.

---

## Verified Public Benchmark Scoreboard

| Benchmark | Split & Dialect | Backbone Model | Official Score | Leaderboard Reference | Verifiable Artifacts |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **[BIRD-Interact](benchmarks/bird-interact-dii-public200/)** (`birdsql/dii-v1-muscle`) | `public-200` (21 PG14 tasks) | `gpt-6.1-sol` + official `gpt-6-luna` UserSim | **`83.33%` Normalized Reward** (`17.50/21` · P1 `90.48%` · P2 `66.67%` · `21/21` replay verified) | **#1 Solo** (+3.33 pp over `Claude Opus 5.5` `80.00%`; +15.71 pp over `GPT-6.1 Sol` `67.62%`) | [Report](benchmarks/bird-interact-dii-public200/README.md) · [`TRACE_CHECKSUMS.sha256`](benchmarks/bird-interact-dii-public200/TRACE_CHECKSUMS.sha256) · [`verify.sh`](benchmarks/bird-interact-dii-public200/verify.sh) |
| **[BIRD Mini-Dev](benchmarks/bird-mini-dev-sqlite/)** (`birdsql/bird_mini_dev`) | `2026-10-28` Release · SQLite (500 queries) | **`GLM-5.4`** (single model) | **`90.60%` Official EX** (`453/500`) · **`90.29%` Soft-F1** · `99.8%` Executable | **#2 Overall / #1 Non-Claude & Open/Chinese Model** (beats `Claude Opus 5.5` `90.00%` & `GPT-6.1 Sol` `88.00%`; behind `Exec-repair + Opus 5.5` `93.40%`) | [Report](benchmarks/bird-mini-dev-sqlite/README.md) · [`predict_mini_dev_sqlite.json`](benchmarks/bird-mini-dev-sqlite/predict_mini_dev_sqlite.json) · [`eval_ex.txt`](benchmarks/bird-mini-dev-sqlite/eval_ex.txt) · [`verify.sh`](benchmarks/bird-mini-dev-sqlite/verify.sh) |
| **[Contoso Semantic Layer](benchmarks/contoso-semantic-layer/)** (`cubedevinc/semantic-layer-benchmark`) | Contoso 100 · PostgreSQL (`n=99` excl. upstream `q33` timeout) | **`DeepSeek-Flash`** (single model) | **`90.91%` Cube ANALYTICAL** (`90/99`) · **`69.70%` STRICT** (`69/99`) · `100%` Executable | Beats Official Cube Baselines (`GPT-5.4 + Sem` `74.7%` by `+16.21 pp`; `Opus 4.7 + Sem` `78.8%` by `+12.11 pp`) | [Report](benchmarks/contoso-semantic-layer/README.md) · [`results.jsonl`](benchmarks/contoso-semantic-layer/results.jsonl) · [`verify.sh`](benchmarks/contoso-semantic-layer/verify.sh) |
| **[Open-Source 5-Track Head-to-Head](benchmarks/open-source-head-to-head/)** (BIRD / Spider2 / DAB / DABstep / BIRD-Interact) | 5 public tracks · `248` tasks/system (`1,240` tasks audited across all 5 systems) | Controlled `GLM-5.3-Flash` (+ per-track refs) | **`66.02%` Controlled `GLM-5.3-Flash`** *(single uniform build across all 5 tracks)* | **#1 on All 5 Tracks** vs. `DB-GPT v0.8.3` (`42.58%`), `Wren AI v0.18.0` (`16.00%` native / `44.22%` diag), `JimuChatBI 1.2.0` (`15.83%` audited / `16.37%` raw), `SuperSonic master` (`0.00%`) | [Report](benchmarks/open-source-head-to-head/README.md) · [中文详报](benchmarks/open-source-head-to-head/README.zh-CN.md) · [`manifest.json`](benchmarks/open-source-head-to-head/manifest.json) · [`verify.sh`](benchmarks/open-source-head-to-head/verify.sh) |
| **[DABstep](benchmarks/dabstep/)** (`adyen/DABstep`) | Hidden test set (`450` tasks: `72` Easy + `378` Hard) | **`GLM-5.4`** (single model) | **`98.59%` Core Hard** (`279/283` official Hub) · **`98.15%` Local Math Hard** (`371/378`) · **Official Hub Blind**: Easy `86.11%` (`62/72`), Hard `78.84%` (`298/378`) | Published on official HF Hub (`OriginOneAI-Lumen`); v1 Validated LB closed ahead of `DABStep-v2` (Validated `#1` NVIDIA KGMON: `87.50%` / `89.95%`) | [Report](benchmarks/dabstep/README.md) · [中文详报](benchmarks/dabstep/README.zh-CN.md) · [`family_breakdown.json`](benchmarks/dabstep/family_breakdown.json) · [`verify.sh`](benchmarks/dabstep/verify.sh) |

---

## Quick Verification

Verify SHA-256 integrity and metric consistency across all published benchmark directories:

```bash
./benchmarks/bird-mini-dev-sqlite/verify.sh
./benchmarks/bird-interact-dii-public200/verify.sh
./benchmarks/contoso-semantic-layer/verify.sh
./benchmarks/open-source-head-to-head/verify.sh
./benchmarks/dabstep/verify.sh
```

To re-run unmodified official [`bird-bench/mini_dev`](https://github.com/bird-bench/mini_dev) `evaluation_ex.py` and `evaluation_f1.py` directly against our published predictions, see [`benchmarks/bird-mini-dev-sqlite/README.md`](benchmarks/bird-mini-dev-sqlite/README.md#independent-verification).

---

## Repository Layout

```text
.
├── README.md                                  # English overview & scoreboard
├── README.zh-CN.md                            # 简体中文总览与成绩单
├── METHODOLOGY.md                             # Evaluation & verification policy
├── docs/
│   └── ROADMAP.md                             # Upcoming public benchmark tracks
└── benchmarks/
    ├── bird-mini-dev-sqlite/                  # BIRD Mini-Dev SQLite (90.60% EX, GLM-5.4)
    ├── bird-interact-dii-public200/           # BIRD-Interact DII public-200 (83.33%, #1 Solo)
    ├── contoso-semantic-layer/                # Contoso Semantic Layer (90.91% Analytical, DeepSeek-Flash)
    ├── open-source-head-to-head/              # 5-System OSS Head-to-Head (66.02% controlled GLM-5.3-Flash)
    └── dabstep/                               # Adyen/HF DABstep (98.59% Core Hard / 98.15% Local Math / 78.84% Hub Hard)
```

## Contact

- **Organization**: OriginOne AI ([github.com/originoneai](https://github.com/originoneai))
- **Benchmark Verification Inquiries**: `originoneai@gmail.com`
- **License**: [Apache-2.0](LICENSE)
