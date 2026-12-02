#!/usr/bin/env bash
# Independent verification script for OriginOne Lumen on BIRD-Interact (dii-v1-muscle public-200)
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

echo "=== 1. Verifying SHA-256 checksums ==="
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c CHECKSUMS.sha256
else
  shasum -a 256 -c CHECKSUMS.sha256
fi

echo "=== 2. Auditing 21/21 task verdicts, trace hash commitments, summary.json & metadata.json ==="
python3 - <<'PY'
import json, re

summary = json.load(open("summary.json", encoding="utf-8"))
meta = json.load(open("metadata.json", encoding="utf-8"))
rows = [json.loads(line) for line in open("results.jsonl", encoding="utf-8") if line.strip()]
trace_lines = [l.strip() for l in open("TRACE_CHECKSUMS.sha256", encoding="utf-8") if l.strip()]

assert len(rows) == 21, f"Expected 21 tasks, got {len(rows)}"
assert len(trace_lines) == 21, f"Expected 21 trace SHA-256 commitments, got {len(trace_lines)}"

trace_ids = set()
for ln in trace_lines:
    m = re.match(r"^[0-9a-f]{64}  traces/([^/]+)/events\.jsonl$", ln)
    assert m, f"Bad commitment line: {ln}"
    trace_ids.add(m.group(1))
assert trace_ids == {r["task_id"] for r in rows}, "TRACE_CHECKSUMS.sha256 task IDs mismatch results.jsonl"

total_reward = round(sum(float(r["reward"]) for r in rows), 4)
p1_pass = sum(1 for r in rows if r["phase1_passed"])
p2_pass = sum(1 for r in rows if r["phase2_passed"])
replay_ok = sum(1 for r in rows if r["replay_verified"])
norm_pct = round(total_reward / len(rows) * 100.0, 2)
p1_pct = round(p1_pass / len(rows) * 100.0, 2)
p2_pct = round(p2_pass / len(rows) * 100.0, 2)

for r in rows:
    expected = (0.7 if r["phase1_passed"] else 0.0) + (0.3 if r["phase2_passed"] else 0.0)
    assert abs(float(r["reward"]) - expected) < 1e-6, f"Reward formula mismatch on {r['task_id']}"

m = summary["metrics"]
assert abs(total_reward - m["total_reward"]) < 1e-6
assert abs(norm_pct - m["official_normalized_reward_pct"]) < 1e-6
assert p1_pass == m["phase1_pass_count"] == 19
assert p2_pass == m["phase2_pass_count"] == 14
assert replay_ok == m["replay_verified_count"] == 21

assert abs(norm_pct - meta["official_normalized_reward_pct"]) < 1e-6
assert abs(total_reward - meta["total_reward"]) < 1e-6
assert abs(p1_pct - meta["phase1_pass_rate_pct"]) < 1e-6
assert abs(p2_pct - meta["phase2_pass_rate_pct"]) < 1e-6
assert meta["replay_verified"] == "21/21"

print(
    f"Audit PASS: 21/21 tasks, 21/21 trace SHA-256 commitments (1:1 ID parity), summary.json & metadata.json verified | "
    f"Official Normalized Reward = {norm_pct:.2f}% ({total_reward:.2f}/21) | "
    f"P1 = {p1_pass}/21 ({p1_pct:.2f}%) | P2 = {p2_pass}/21 ({p2_pct:.2f}%)."
)
PY
