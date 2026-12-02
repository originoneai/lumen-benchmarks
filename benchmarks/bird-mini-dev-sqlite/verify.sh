#!/usr/bin/env bash
# Independent verification script for OriginOne Lumen (Pure GLM-5.4)
# on BIRD Mini-Dev SQLite (2026-10-28 Release, 500 queries).
#
# Usage:
#   1. Verify artifact checksums & JSON integrity only (offline, no DB required):
#        ./verify.sh
#
#   2. Full official execution accuracy (EX) & Soft-F1 evaluation:
#        BIRD_MINI_DEV_REPO=/path/to/bird-bench-mini_dev \
#        BIRD_SQLITE_DB_DIR=/path/to/dev_databases \
#        BIRD_GROUND_TRUTH_JSON=/path/to/mini_dev_sqlite.json \
#        ./verify.sh --run-official
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

echo "=== 1. Verifying SHA-256 checksums ==="
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c CHECKSUMS.sha256
else
  shasum -a 256 -c CHECKSUMS.sha256
fi

echo "=== 2. Verifying prediction format (500 keys, 0 multiline SQLs) ==="
python3 - <<'PY'
import json

with open("predict_mini_dev_sqlite.json", "r", encoding="utf-8") as f:
    preds = json.load(f)

expected_keys = [str(i) for i in range(500)]
assert sorted(preds.keys(), key=int) == expected_keys, f"Expected keys 0..499, got {len(preds)}"

multiline = 0
missing_sep = 0
for k, v in preds.items():
    if "\n" in v or "\r" in v:
        multiline += 1
    if "\t----- bird -----\t" not in v:
        missing_sep += 1

assert multiline == 0, f"Found {multiline} multiline SQL entries"
assert missing_sep == 0, f"Found {missing_sep} entries missing official BIRD separator"
print("Format check PASS: 500/500 keys, 0 multiline SQLs, 100% official BIRD format.")
PY

if [ "${1:-}" = "--run-official" ]; then
  : "${BIRD_MINI_DEV_REPO:?Set BIRD_MINI_DEV_REPO to your cloned bird-bench/mini_dev directory}"
  : "${BIRD_SQLITE_DB_DIR:?Set BIRD_SQLITE_DB_DIR to the official dev_databases directory (trailing slash optional)}"
  : "${BIRD_GROUND_TRUTH_JSON:?Set BIRD_GROUND_TRUTH_JSON to official mini_dev_sqlite.json}"

  DB_ROOT="${BIRD_SQLITE_DB_DIR%/}/"
  GT_DIR="$(dirname "$BIRD_GROUND_TRUTH_JSON")/"
  PRED_DIR="$DIR/"

  echo "=== 3. Running unmodified official evaluation_ex.py ==="
  python3 "$BIRD_MINI_DEV_REPO/evaluation/evaluation_ex.py" \
    --predicted_sql_path "$PRED_DIR" \
    --ground_truth_path "$GT_DIR" \
    --db_root_path "$DB_ROOT" \
    --diff_json_path "$BIRD_GROUND_TRUTH_JSON" \
    --sql_dialect SQLite \
    --meta_time_out 30.0 \
    --num_cpus 8

  echo "=== 4. Running unmodified official evaluation_f1.py ==="
  python3 "$BIRD_MINI_DEV_REPO/evaluation/evaluation_f1.py" \
    --predicted_sql_path "$PRED_DIR" \
    --ground_truth_path "$GT_DIR" \
    --db_root_path "$DB_ROOT" \
    --diff_json_path "$BIRD_GROUND_TRUTH_JSON" \
    --sql_dialect SQLite \
    --meta_time_out 30.0 \
    --num_cpus 8
else
  echo ""
  echo "Offline verification complete. To re-run unmodified official BIRD evaluators:"
  echo "  BIRD_MINI_DEV_REPO=/path/to/mini_dev BIRD_SQLITE_DB_DIR=/path/to/dev_databases BIRD_GROUND_TRUTH_JSON=/path/to/mini_dev_sqlite.json ./verify.sh --run-official"
fi
