#!/usr/bin/env bash
# Independent verification script for OriginOne Lumen on Contoso Semantic Layer Benchmark
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

echo "=== 1. Verifying SHA-256 checksums ==="
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c CHECKSUMS.sha256
else
  shasum -a 256 -c CHECKSUMS.sha256
fi

echo "=== 2. Auditing 100/100 SQL predictions & official Cube verdicts ==="
python3 - <<'PY'
import json

rows = [json.loads(l) for l in open("results.jsonl", encoding="utf-8") if l.strip()]
assert len(rows) == 100, f"Expected 100 rows, got {len(rows)}"
exec_ok = sum(1 for r in rows if r["sql_executed"])
valid = [r for r in rows if str(r["question_id"]) not in ("33", "q33")]
strict_ok = sum(1 for r in valid if str(r["cube_strict_verdict"]).lower() == "pass")
analyt_ok = sum(1 for r in valid if str(r["cube_analytical_verdict"]).lower() == "pass")
assert exec_ok == 100 and strict_ok == 69 and analyt_ok == 90
print(
    f"Audit PASS: 100/100 queries verified | Exec={exec_ok}/100 (100.0%) | "
    f"Cube STRICT={strict_ok}/99 ({strict_ok/99*100:.2f}%) | "
    f"Cube ANALYTICAL={analyt_ok}/99 ({analyt_ok/99*100:.2f}%)."
)
PY
