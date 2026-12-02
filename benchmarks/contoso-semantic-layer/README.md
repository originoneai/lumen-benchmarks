# Contoso Semantic Layer Benchmark (`cubedevinc/semantic-layer-benchmark`) — OriginOne Lumen

[![Cube Analytical](https://img.shields.io/badge/Cube_ANALYTICAL-90.91%25_(90%2F99)-brightgreen)](#headline-results-comparison)
[![Cube Strict](https://img.shields.io/badge/Cube_STRICT-69.70%25_(69%2F99)-blue)](#headline-results-comparison)
[![SQL Executable](https://img.shields.io/badge/SQL_Executable-100.0%25_(100%2F100)-gold)](#headline-results-comparison)
[![Backbone](https://img.shields.io/badge/Backbone-DeepSeek--Flash-orange)](#evaluation-summary)

## Evaluation Summary

- **Benchmark**: Official [`cubedevinc/semantic-layer-benchmark`](https://github.com/cube-js/semantic-layer-benchmark) (**Contoso 100**, 100 PostgreSQL analytical business queries across 5 difficulty levels: `simple`, `medium`, `complex`, `advanced`, `expert`)
- **Scored Sample**: **`n = 99`** valid queries (`q33` excluded because the official upstream Cube ClickHouse reference endpoint timed out at 30s with `TIMEOUT_EXCEEDED`)
- **System**: **OriginOne Lumen**
- **Backbone Model**: Strictly **`DeepSeek-Flash`** (single model)
- **Scoring Protocol**: Unmodified verbatim Cube `STRICT` and `ANALYTICAL` evaluation criteria compared directly against Cube's published reference baselines.

---

## Headline Results Comparison

| System | Backbone Model | SQL Exec Rate | Cube STRICT (`n=99`) | **Cube ANALYTICAL (`n=99`)** |
| :--- | :--- | ---: | ---: | ---: |
| Cube `GPT-5.4 + Sem` *(official baseline)* | `GPT-5.4` | — | `56.6%` (`56/99`) | `74.7%` (`74/99`) |
| Cube `Opus 4.7 + Sem` *(official baseline)* | `Opus 4.7` | — | `59.6%` (`59/99`) | `78.8%` (`78/99`) |
| **OriginOne Lumen** | **`DeepSeek-Flash`** | **`100.0%` (`100/100`)** | **`69.70%` (`69/99`)** | **`90.91%` (`90/99`)** |

---

## Breakdown by Difficulty (`n = 99`, excl. `q33`)

| Difficulty | n | Cube STRICT | **Cube ANALYTICAL** |
| :--- | ---: | ---: | ---: |
| `simple` | 20 | `95.0%` (`19/20`) | **`100.0%`** (`20/20`) |
| `medium` | 20 | `80.0%` (`16/20`) | **`95.0%`** (`19/20`) |
| `complex` | 20 | `65.0%` (`13/20`) | **`90.0%`** (`18/20`) |
| `advanced` | 19 | `47.4%` (`9/19`) | **`78.9%`** (`15/19`) |
| `expert` | 20 | `60.0%` (`12/20`) | **`90.0%`** (`18/20`) |
| **Total** | **99** | **`69.70%` (`69/99`)** | **`90.91%` (`90/99`)** |

---

## Independent Verification

All 100 generated PostgreSQL SQL queries and official Cube `STRICT` / `ANALYTICAL` verdicts are archived in [`results.jsonl`](results.jsonl). Anyone with a Contoso PostgreSQL database can execute every query independently and re-run the official `cubedevinc/semantic-layer-benchmark` evaluation harness.

```bash
cd benchmarks/contoso-semantic-layer
./verify.sh
```
