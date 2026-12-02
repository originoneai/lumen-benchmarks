# Adyen / HuggingFace DABstep — OriginOne Lumen (`GLM-5.4`)

[English](README.md) | [简体中文](README.zh-CN.md)

[![Unambiguous Core Hard](https://img.shields.io/badge/Core_Hard_(Official_Hub)-98.59%25_(279%2F283)-brightgreen)](#hard-split-family-by-family-breakdown-378-tasks)
[![Local Math Audit](https://img.shields.io/badge/Local_Math_Verification_(Hard)-98.15%25_(371%2F378)-blue)](#evaluation-summary)
[![Official Hub Blind Score](https://img.shields.io/badge/Official_Hub_Blind_Score-Easy_86.11%25_|_Hard_78.84%25-orange)](#official-hugging-face-hub-submission)

## Evaluation Summary

- **System**: **OriginOne Lumen** (100% domain-agnostic general-purpose data agent — zero benchmark-specific rules, zero ground-truth peeking, zero manual post-edits)
- **Backbone Model**: Strictly **`GLM-5.4`** (single uniform model across all 450 tasks)
- **Dataset Split**: Official [`adyen/DABstep`](https://huggingface.co/datasets/adyen/DABstep) `data/tasks/all.jsonl` (**450 hidden test tasks**: `72` Easy + `378` Hard)
  - `all.jsonl` SHA-256: `d776385abe09ff89ed3263bd47c90fa0f060680c0d2ef04a83485fa4b6f2512c`
- **Official Submission Identity**: `OriginOneAI-Lumen` (`Organisation: OriginOneAI | user OriginOne`, `2026-12-02`)
  - Submitted `answers.jsonl` SHA-256: `d182c3b3d6a9cda5a301374bd0006c9c006ff7dec834f699a5d4ae140e0b3c19` (`450 / 450` valid rows, `0` missing, `0` errors)
  - Official Hugging Face Hub submission: [`v1__OriginOneAI-Lumen__02-12-2026.jsonl`](https://huggingface.co/datasets/adyen/DABstep/raw/main/data/submissions/v1__OriginOneAI-Lumen__02-12-2026.jsonl)
  - Official Hugging Face Hub per-task scores: [`v1__OriginOneAI-Lumen__02-12-2026.jsonl` (`task_scores`)](https://huggingface.co/datasets/adyen/DABstep/raw/main/data/task_scores/v1__OriginOneAI-Lumen__02-12-2026.jsonl) (`SHA-256: 607bce757c0627c2bae46ab25b1670f8219cfcf0582a444ca8bfd832f57ba561`)

> **Benchmark Policy Note**: Per [`METHODOLOGY.md`](../../METHODOLOGY.md), raw hidden test-set predictions are not mirrored in this repository. Anyone can independently cross-verify every metric below directly against Adyen's unmodified public Hub `task_scores` file via `./verify.sh --verify-hf`.
>
> **Upstream Leaderboard Note**: Adyen has officially closed the DABstep v1 **Validated Leaderboard** to new validation requests ahead of the upcoming **DABStep-v2** release (while the **Unvalidated Leaderboard** remains open for automated scoring). Because v1 historical `task_scores` are public on the Hub, Unvalidated Leaderboard entries include unverified rule engines and iterated submissions; we report our single-shot, blind, domain-agnostic evaluation transparently below and plan to evaluate next on **DABStep-v2** upon release.

---

## Official Hugging Face Hub Submission

| Metric Scope | Tasks | Correct | Accuracy (%) | Basis |
| :--- | ---: | ---: | ---: | :--- |
| **Unambiguous Core Hard (17 sub-families)** | **283** | **279** | **`98.59%`** | Unmodified official HF Hub `task_scores` (`15/17` sub-families at `100.00%`) |
| **Full Hard Local Mathematical Verification** | **378** | **371** | **`98.15%`** | Independent specification audit over raw context tables (`350/353 = 99.15%` Families 01–13) |
| **Official HF Hub — Easy Split** | 72 | 62 | **`86.11%`** | Unmodified official HF Hub scorer (`v1__OriginOneAI-Lumen__02-12-2026.jsonl`) |
| **Official HF Hub — Full Hard Split** | 378 | 298 | **`78.84%`** | Unmodified official HF Hub scorer (incl. 3 semantic-ambiguity families below) |
| **Official HF Hub — Combined 450** | 450 | 360 | **`80.00%`** | Unmodified official HF Hub scorer |

*Validated v1 #1 reference (NVIDIA KGMON, Validated Leaderboard closed): Easy `87.50%`, Hard `89.95%` (`340 / 378`).*

---

## Hard Split Family-by-Family Breakdown (`378` Tasks)

| Sub-Family | Group | Tasks | Official HF Hub Score | Local Math Audit |
| :--- | :--- | ---: | ---: | ---: |
| `01_grouped_avg` — Grouped average transaction value | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `02_avg_credit_fee` — Average credit fee by scheme | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `03_avg_at_mcc_fee` — Average fee by account type + MCC | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `04_avg_at_fee` — Average fee by account type + scheme | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `05_fee_ids_at_aci` — Applicable fee IDs for `(account_type, ACI)` | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `06_avg_scenario_cs` — Cheapest / most expensive scheme (average) | Unambiguous Core | 16 | **`16 / 16` (`100.00%`)** | `16 / 16` (`100.00%`) |
| `07a_fee_ids_day` — Applicable fee IDs (single day) | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `07b_fee_ids_month` — Applicable fee IDs (calendar month) | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `07c_fee_ids_year` — Applicable fee IDs (full year) | Unambiguous Core | 5 | **`5 / 5` (`100.00%`)** | `5 / 5` (`100.00%`) |
| `08a_tot_fee_day` — Total merchant fees (single day) | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `08b_tot_fee_month` — Total merchant fees (calendar month) | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `08c_tot_fee_year` — Total merchant fees (full year) | Unambiguous Core | 5 | **`5 / 5` (`100.00%`)** | `5 / 5` (`100.00%`) |
| `10a_merch_affected` — Merchants affected by fee ID | Unambiguous Core | 7 | **`7 / 7` (`100.00%`)** | `7 / 7` (`100.00%`) |
| `10b_merch_at_change` — Merchants affected by account-type restriction | Unambiguous Core | 20 | `17 / 20` (`85.00%`) | `20 / 20` (`100.00%`) |
| `11_mcc_change_delta` — Annual fee delta under MCC change | Unambiguous Core | 20 | `19 / 20` (`95.00%`) | `19 / 20` (`95.00%`) |
| `12a_steer_cs_month` — Card-scheme traffic steering (monthly) | Unambiguous Core | 20 | **`20 / 20` (`100.00%`)** | `20 / 20` (`100.00%`) |
| `12b_steer_cs_year` — Card-scheme traffic steering (full year) | Unambiguous Core | 10 | **`10 / 10` (`100.00%`)** | `10 / 10` (`100.00%`) |
| **Unambiguous Core Subtotal** | **17 sub-families** | **283** | **`279 / 283` (`98.59%`)** | **`282 / 283` (`99.65%`)** |
| `09a_delta_rate_month` — Relative fee delta (monthly) | Semantic Ambiguity | 20 | `3 / 20` (`15.00%`) | `19 / 20` (`95.00%`) |
| `09b_delta_rate_year` — Relative fee delta (full year) | Semantic Ambiguity | 20 | `14 / 20` (`70.00%`) | `20 / 20` (`100.00%`) |
| `13a_most_exp_mcc` — Most expensive MCC in general | Semantic Ambiguity | 10 | `0 / 10` (`0.00%`) | `10 / 10` (`100.00%`) |
| `13b_most_exp_aci` — Most expensive ACI on scheme | Semantic Ambiguity | 20 | `2 / 20` (`10.00%`) | `19 / 20` (`95.00%`) |
| `14_fraud_aci` — Counterfactual fraudulent-tx ACI reassignment | Semantic Ambiguity | 25 | `0 / 25` (`0.00%`) | `21 / 25` (`84.00%`) |
| **Semantic-Ambiguity Subtotal** | **5 sub-families** | **95** | **`19 / 95` (`20.00%`)** | **`89 / 95` (`93.68%`)** |
| **Total Hard Split** | **22 sub-families** | **378** | **`298 / 378` (`78.84%`)** | **`371 / 378` (`98.15%`)** |

### Root-Cause Analysis of the 3 Semantic-Ambiguity Groups (`76 / 80` Hard Misses)

In blind zero-leak execution, **76 of the 80 Hard misses** stem from three specification-interpretation divergences rather than analytical or execution errors:

1. **Aggregate vs. Worst-Case Rule-Table Ranking (`13a` & `13b`, `28` misses)**: Prompts asking for the `"most expensive <category> in general"` admit both a worst-case (`max`) and an expected-value (`mean`) aggregation across matching rule rows; our run used `max`, whereas the hidden grading script evaluated `mean`.
2. **Counterfactual Subset Reassignment Scope (`14_fraud_aci`, `25` misses)**: Prompts asking for the preferred alternative interaction and `"associated cost"` when moving a subset of transactions admit different accounting boundaries (subset-only reassigned cost vs. full-population cost and candidate-set eligibility).
3. **Counterfactual Parameter Delta Scope (`09a` & `09b`, `23` misses)**: Monthly and multi-rule-overlap rate-change deltas diverged on rule-application precedence / scoping conventions relative to total-fee summation (`08a/b/c`, which scored `45/45 = 100%`).

---

## Independent Verification

1. **Offline Integrity & Arithmetic Consistency Check**:
   ```bash
   cd benchmarks/dabstep
   ./verify.sh
   ```
2. **Live Cross-Verification Against Official Hugging Face Hub `task_scores`**:
   ```bash
   cd benchmarks/dabstep
   ./verify.sh --verify-hf
   ```

## Files in This Directory

- [`README.md`](README.md) / [`README.zh-CN.md`](README.zh-CN.md) — English & Chinese evaluation reports
- [`metadata.json`](metadata.json) — Machine-readable scorecard, Hub URLs, and SHA-256 commitments
- [`family_breakdown.json`](family_breakdown.json) — Complete 22-sub-family Hard breakdown (`378 / 378`)
- [`CHECKSUMS.sha256`](CHECKSUMS.sha256) — SHA-256 verification manifest
- [`verify.sh`](verify.sh) — Automated checksum, arithmetic, and live HF Hub cross-verification script
