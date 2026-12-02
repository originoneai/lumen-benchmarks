# BIRD-Interact (`birdsql/dii-v1-muscle` `public-200`) — OriginOne Lumen

[![Official Reward](https://img.shields.io/badge/Official_Normalized_Reward-83.33%25_(17.50%2F21)-brightgreen)](#headline-official-metrics)
[![Rank](https://img.shields.io/badge/Official_DII_Public--200-%231_Solo-gold)](#comparison-against-official-dii-public-200-leaderboard)
[![Replay Verified](https://img.shields.io/badge/Replay_Trace_Verified-21%2F21-informational)](#independent-verification)

## Evaluation Summary

- **System**: **OriginOne Lumen**
- **Backbone Model**: `gpt-6.1-sol`
- **Official User Simulator**: Official `prompts_v4` (`BIRD-Interact-ADK` + `dii_harbor`) powered by `gpt-6-luna` (zero ground-truth leakage)
- **Official Benchmark Split**: [`birdsql/dii-v1-muscle`](https://huggingface.co/datasets/birdsql/dii-v1-muscle) (`public-200` release, **21 / 21** complete public-GT PostgreSQL tasks across 12 databases: 14 Query + 7 Management tasks; 2-phase protocol: Phase 1 = `0.7`, Phase 2 = `0.3`, full task = `1.0`)
- **Independent Replay Verification**: All **`21 / 21`** tasks passed official `replay_trace` verification against PostgreSQL 14.

---

## Headline Official Metrics

| Metric | Value |
| :--- | ---: |
| **Official Normalized Reward** (`P1=0.7`, `P2=0.3`) | **`83.33%` (`17.50 / 21`)** |
| **Phase 1 Pass Rate** | **`90.48%` (`19 / 21`)** |
| **Phase 2 Pass Rate** (Overall / Conditional on P1 Pass) | **`66.67%` (`14 / 21`)** / `73.68%` (`14 / 19`) |
| **Full Task Completion Rate** (`reward == 1.0`) | **`66.67%` (`14 / 21`)** |
| **Official `replay_trace` Verified** | **`21 / 21`** |

---

## Comparison Against Official `dii-v1-muscle` (`public-200`) Leaderboard

Matching the official `birdsql/dii-v1-muscle` `public-200` protocol (`gpt-6-luna` `prompts_v4` User Simulator, `21 / 21` `replay_trace` verified):

| System / Model | Official BIRD-Interact Score (%) | Delta vs. OriginOne Lumen |
| :--- | ---: | ---: |
| **OriginOne Lumen (`gpt-6.1-sol`)** | **`83.33%` (`17.50 / 21`)** | **—** |
| Claude Opus 5.5 (`max`) | `80.00%` | `-3.33 pp` |
| GPT-6 Astra (`max`) | `70.48%` | `-12.85 pp` |
| GPT-6.1 Sol (`high`) *(same backbone baseline)* | `67.62%` | **`-15.71 pp`** |
| DeepSeek V4.1 Flash (`max`) | `57.62%` | `-25.71 pp` |
| GLM-5.3 (`max`) | `48.10%` | `-35.23 pp` |
| GLM-5.3 Flash (`max`) | `43.81%` | `-39.52 pp` |
| GPT-5.6 Sol (`high`) | `43.33%` | `-40.00 pp` |
| Qwen 3.8 Max (`max`) | `40.00%` | `-43.33 pp` |

---

## Breakdowns

### By Category

| Category | n | Normalized Reward | Phase 1 Pass | Phase 2 Pass |
| :--- | ---: | ---: | ---: | ---: |
| `Management` (CRUD) | 7 | **`85.7%`** | `85.7%` | **`85.7%`** |
| `Query` | 14 | `82.1%` | **`92.9%`** | `57.1%` |

### By Difficulty

| Difficulty | n | Normalized Reward | Phase 1 Pass | Phase 2 Pass |
| :--- | ---: | ---: | ---: | ---: |
| `Simple` | 5 | **`94.0%`** | **`100.0%`** | `80.0%` |
| `Moderate` | 7 | **`91.4%`** | **`100.0%`** | `71.4%` |
| `Challenging` | 9 | `71.1%` | `77.8%` | `55.6%` |

### Per-Task Official Verdicts (`21 / 21`)

| # | Task ID | Database | Category | Difficulty | Phase 1 | Phase 2 | Reward | Replay |
| ---: | :--- | :--- | :--- | :--- | :---: | :---: | ---: | :---: |
| 1 | `interact-credit-6` | `credit` | Query | Moderate | PASS | PASS | `1.0` | OK |
| 2 | `interact-credit-m-3` | `credit` | Management | Simple | PASS | PASS | `1.0` | OK |
| 3 | `interact-cross-db-5` | `cross_db` | Query | Moderate | PASS | FAIL | `0.7` | OK |
| 4 | `interact-cybermarket-m-2` | `cybermarket` | Management | Moderate | PASS | PASS | `1.0` | OK |
| 5 | `interact-disaster-2` | `disaster` | Query | Moderate | PASS | PASS | `1.0` | OK |
| 6 | `interact-disaster-8` | `disaster` | Query | Moderate | PASS | PASS | `1.0` | OK |
| 7 | `interact-fake-m-1` | `fake` | Management | Challenging | FAIL | — | `0.0` | OK |
| 8 | `interact-insider-3` | `insider` | Query | Challenging | FAIL | — | `0.0` | OK |
| 9 | `interact-insider-4` | `insider` | Query | Challenging | PASS | PASS | `1.0` | OK |
| 10 | `interact-insider-5` | `insider` | Query | Challenging | PASS | PASS | `1.0` | OK |
| 11 | `interact-museum-m-4` | `museum` | Management | Simple | PASS | PASS | `1.0` | OK |
| 12 | `interact-polar-3` | `polar` | Query | Challenging | PASS | FAIL | `0.7` | OK |
| 13 | `interact-polar-m-5` | `polar` | Management | Simple | PASS | PASS | `1.0` | OK |
| 14 | `interact-robot-3` | `robot` | Query | Challenging | PASS | PASS | `1.0` | OK |
| 15 | `interact-robot-9` | `robot` | Query | Challenging | PASS | FAIL | `0.7` | OK |
| 16 | `interact-robot-m-5` | `robot` | Management | Challenging | PASS | PASS | `1.0` | OK |
| 17 | `interact-solar-6` | `solar` | Query | Moderate | PASS | FAIL | `0.7` | OK |
| 18 | `interact-solar-7` | `solar` | Query | Moderate | PASS | PASS | `1.0` | OK |
| 19 | `interact-vaccine-8` | `vaccine` | Query | Challenging | PASS | PASS | `1.0` | OK |
| 20 | `interact-virtual-3` | `virtual` | Query | Simple | PASS | FAIL | `0.7` | OK |
| 21 | `interact-virtual-m-1` | `virtual` | Management | Simple | PASS | PASS | `1.0` | OK |

---

## Independent Verification

- Public verification checks SHA-256 integrity of `summary.json`, `results.jsonl`, `metadata.json`, and `TRACE_CHECKSUMS.sha256`, and recomputes all aggregate metrics directly from `results.jsonl`:
  ```bash
  cd benchmarks/bird-interact-dii-public200
  ./verify.sh
  ```
- **Official Replay Traces**: To protect proprietary dialogue strategies while guaranteeing tamper-proof auditability, the SHA-256 cryptographic commitments of all 21 official `dii-interact-v2` `events.jsonl` replay traces are published in [`TRACE_CHECKSUMS.sha256`](TRACE_CHECKSUMS.sha256). Complete trace bundles matching these exact SHA-256 hashes are provided directly to official BIRD-Interact benchmark maintainers upon verification request (`originoneai@gmail.com`).
