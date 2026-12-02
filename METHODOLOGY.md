# Evaluation & Independent Verification Policy

This document specifies the evaluation integrity rules and verification procedures for benchmark results published in `originoneai/lumen-benchmarks`.

---

## 1. Evaluation Standards

Every published benchmark entry follows five strict rules:

1. **Uniform Single-Build Execution**: Each published score is produced by a single uniform release of **OriginOne Lumen** and a single disclosed backbone LLM across the entire evaluation split — zero cherry-picking, zero union across separate runs, and zero manual post-editing of outputs.
2. **Unmodified Official Evaluators**: All metrics are produced exclusively by unmodified official evaluation suites (`bird-bench/mini_dev` `evaluation_ex.py` / `evaluation_f1.py`, official `dii_harbor` / `BIRD-Interact-ADK` `replay_trace`, official `cubedevinc/semantic-layer-benchmark` evaluation criteria, official `Spider2` `evaluate.py`, official `ucbepic/DataAgentBench` `validate.py`, and official `DABstep` `scorer.py`).
3. **Full Dataset & Backbone Disclosure**: Every benchmark directory discloses the exact upstream dataset source, split size, SHA-256 dataset fingerprint (where applicable), and backbone LLM used.
4. **Honest Leaderboard Context**: Comparison tables report official baseline and top-ranked numbers as published by the respective benchmark maintainers.
5. **Closed-Source Black-Box Disclosure**: OriginOne Lumen is evaluated as a closed-source commercial product. Internal architecture, system design, prompts, orchestration, and implementation details are proprietary and intentionally excluded from this repository.

---

## 2. Public Verifiability vs. Proprietary Boundary

| Artifact Category | Published? | Purpose |
| :--- | :---: | :--- |
| Final predictions on public evaluation splits (e.g., `predict_mini_dev_sqlite.json`, `results.jsonl`) | **Yes** | Allows independent re-execution of unmodified official evaluators to confirm scores. For natural-language analytical answers (UCB DAB), trailing methodology commentary paragraphs are uniformly stripped while preserving complete factual answers and recording `raw_answer_sha256` of the verbatim scored string on every row. |
| Unmodified official evaluator logs (`eval_ex.txt`, `eval_f1.txt`) & SHA-256 manifests | **Yes** | Tamper-evident verification matching official submissions. |
| Cryptographic SHA-256 commitments (`TRACE_CHECKSUMS.sha256`) for all interactive replay traces | **Yes** | Published for every BIRD-Interact suite and head-to-head system to guarantee tamper-proof pre-commitment; complete trace files matching these hashes are provided directly to official benchmark maintainers for replay verification upon request. |
| Hidden test-set predictions for blind leaderboards | **No** | Prevents benchmark contamination and respects official leaderboard rules. |
| Proprietary internals (architecture, prompts, intermediate traces, runtime telemetry, tuning details) | **No** | Proprietary intellectual property of OriginOne AI; omitted from public artifacts. |

---

## 3. Verification Standard

Every directory under `benchmarks/<track>/` includes:
- `README.md` — Scorecard, dataset provenance, and official comparison
- `metadata.json` / `manifest.json` — Machine-readable official metrics and fingerprints
- `CHECKSUMS.sha256` — SHA-256 integrity manifest for all published files
- `verify.sh` — Self-contained script to verify checksums, schemas, and aggregate metrics
