# BIRD Mini-Dev (SQLite) — OriginOne Lumen (`GLM-5.4`)

[![Official EX](https://img.shields.io/badge/Official_EX-90.60%25_(453%2F500)-brightgreen)](#official-unmodified-evaluation-results)
[![Official Soft-F1](https://img.shields.io/badge/Official_Soft--F1-90.29%25-blue)](#official-unmodified-evaluation-results)
[![Backbone](https://img.shields.io/badge/Backbone-GLM--5.4-orange)](#evaluation-summary)

## Evaluation Summary

- **System**: **OriginOne Lumen**
- **Backbone Model**: Strictly **`GLM-5.4`** (single model across all 500 queries)
- **Dataset Split**: Official [`birdsql/bird_mini_dev`](https://huggingface.co/datasets/birdsql/bird_mini_dev) (`2026-10-28` release), `data/mini_dev_sqlite.jsonl` (**500 queries**, IDs `0`–`499`)
  - `mini_dev_sqlite.jsonl` SHA-256: `926af2a0d1b47e5d0d15a7aa8a34d4721007f4550a881555b6a89496b54a2606`
- **Predictions Artifact**: [`predict_mini_dev_sqlite.json`](predict_mini_dev_sqlite.json) (`500 / 500` single-line SQL entries, `499 / 500 = 99.8%` executable)
  - `predict_mini_dev_sqlite.json` SHA-256: `aa900505767cc48ea6c967062adcd8651e6cf560b0a87623ec71d82232f290fd`
- **Official Submission Status**: Submitted to the BIRD Mini-Dev leaderboard maintainers (`2026-12-02`, pending official listing update).

---

## Official Unmodified Evaluation Results

Evaluated using unmodified official [`bird-bench/mini_dev`](https://github.com/bird-bench/mini_dev) `evaluation/evaluation_ex.py` and `evaluation/evaluation_f1.py` (`--sql_dialect SQLite --meta_time_out 30.0`). Raw evaluator stdout logs are archived verbatim in [`eval_ex.txt`](eval_ex.txt) and [`eval_f1.txt`](eval_f1.txt).

| Official Metric | Simple (8) | Moderate (32) | Challenging (460) | **Total (500)** |
| :--- | ---: | ---: | ---: | ---: |
| **Execution Accuracy (EX)** | `87.50%` | **`96.88%`** | **`90.22%`** | **`90.60%` (`453 / 500`)** |
| **Soft-F1** | `87.50%` | `95.33%` | `89.99%` | **`90.29%`** |

### Comparison Against Published `2026-10-28` BIRD Mini-Dev SQLite Leaderboard

Reference baselines from the official [BIRD Mini-Dev Leaderboard](https://bird-bench.github.io/) (`2026-10-28` SQLite 500 release):

| System / Model | Official SQLite EX (%) | Delta vs. OriginOne Lumen |
| :--- | ---: | ---: |
| Execution-guided repair + Claude Opus 5.5 | `93.40%` | `+2.80 pp` |
| **OriginOne Lumen (`GLM-5.4`)** | **`90.60%` (`453 / 500`)** | **—** |
| Claude Opus 5.5 | `90.00%` (`450 / 500`) | `-0.60 pp` |
| GPT-6.1 Sol | `88.00%` (`440 / 500`) | `-2.60 pp` |
| Claude Sonnet 5.5 | `86.60%` (`433 / 500`) | `-4.00 pp` |
| GLM-5.3 | `51.40%` (`257 / 500`) | `-39.20 pp` |

---

## Per-Database Execution Accuracy (`500 / 500`)

| Database | Correct / Total | Official EX (%) |
| :--- | ---: | ---: |
| `superhero` | 50 / 50 | **100.0%** |
| `european_football_2` | 30 / 31 | `96.8%` |
| `financial` | 44 / 46 | `95.7%` |
| `formula_1` | 52 / 55 | `94.5%` |
| `thrombosis_prediction` | 79 / 86 | `91.9%` |
| `toxicology` | 28 / 32 | `87.5%` |
| `card_games` | 60 / 69 | `87.0%` |
| `student_club` | 32 / 37 | `86.5%` |
| `debit_card_specializing` | 12 / 14 | `85.7%` |
| `california_schools` | 41 / 49 | `83.7%` |
| `codebase_community` | 25 / 31 | `80.6%` |
| **Total** | **453 / 500** | **`90.60%`** |

---

## Independent Verification

1. **Offline Integrity Check (checksums + 500-key official format)**:
   ```bash
   cd benchmarks/bird-mini-dev-sqlite
   ./verify.sh
   ```
2. **Full Unmodified Official BIRD Evaluator Run**:
   Clone [`bird-bench/mini_dev`](https://github.com/bird-bench/mini_dev) and download the official `2026-10-28` SQLite databases from [`birdsql/bird_mini_dev`](https://huggingface.co/datasets/birdsql/bird_mini_dev), then run:
   ```bash
   BIRD_MINI_DEV_REPO=/path/to/mini_dev    BIRD_SQLITE_DB_DIR=/path/to/dev_databases    BIRD_GROUND_TRUTH_JSON=/path/to/mini_dev_sqlite.json    ./verify.sh --run-official
   ```

## Files in This Directory

- [`predict_mini_dev_sqlite.json`](predict_mini_dev_sqlite.json) — All 500 predicted SQL queries in official BIRD format
- [`eval_ex.txt`](eval_ex.txt) — Verbatim stdout from unmodified official `evaluation_ex.py`
- [`eval_f1.txt`](eval_f1.txt) — Verbatim stdout from unmodified official `evaluation_f1.py`
- [`metadata.json`](metadata.json) — Machine-readable scorecard and hashes
- [`CHECKSUMS.sha256`](CHECKSUMS.sha256) — SHA-256 verification manifest
- [`verify.sh`](verify.sh) — Automated checksum, format, and official evaluator script
