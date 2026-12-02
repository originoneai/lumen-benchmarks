#!/usr/bin/env bash
# Independent verification script for OriginOne Lumen (Pure GLM-5.4)
# on Adyen / HuggingFace DABstep (450 hidden test tasks).
#
# Usage:
#   1. Offline integrity & arithmetic consistency check:
#        ./verify.sh
#   2. Live cross-check against official Hugging Face Hub task_scores:
#        ./verify.sh --verify-hf
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

echo "=== 1. Verifying SHA-256 checksums ==="
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c CHECKSUMS.sha256
else
  shasum -a 256 -c CHECKSUMS.sha256
fi

echo "=== 2. Verifying metadata.json & family_breakdown.json consistency ==="
python3 - <<'PY'
import json, hashlib

meta = json.load(open("metadata.json", "r", encoding="utf-8"))
fb = json.load(open("family_breakdown.json", "r", encoding="utf-8"))

# Verify artifact hash inside metadata.json
fb_sha = hashlib.sha256(open("family_breakdown.json", "rb").read()).hexdigest()
assert meta["artifact_sha256"]["family_breakdown.json"] == fb_sha, "family_breakdown.json SHA-256 mismatch in metadata.json"

# Verify family sums
fams = fb["hard_families"]
assert len(fams) == 22, f"Expected 22 hard sub-families, got {len(fams)}"
hard_tot = sum(f["total"] for f in fams)
hard_hub = sum(f["official_hub_correct"] for f in fams)
hard_loc = sum(f["local_math_correct"] for f in fams)
core_fams = [f for f in fams if f["group"] == "unambiguous_core"]
amb_fams = [f for f in fams if f["group"] == "semantic_ambiguity"]
core_tot = sum(f["total"] for f in core_fams)
core_hub = sum(f["official_hub_correct"] for f in core_fams)
amb_tot = sum(f["total"] for f in amb_fams)
amb_hub = sum(f["official_hub_correct"] for f in amb_fams)

assert hard_tot == 378 == meta["hard_tasks"], f"Hard total mismatch: {hard_tot}"
assert hard_hub == 298 == meta["official_hub_results"]["hard_correct"], f"Hard hub mismatch: {hard_hub}"
assert hard_loc == 371 == meta["hard_breakdown_summary"]["local_mathematical_verification_hard_378"]["correct"]
assert core_tot == 283 == meta["hard_breakdown_summary"]["unambiguous_core_official_hub"]["total"]
assert core_hub == 279 == meta["hard_breakdown_summary"]["unambiguous_core_official_hub"]["correct"]
assert amb_tot == 95 == meta["hard_breakdown_summary"]["semantic_ambiguity_families_official_hub"]["total"]
assert amb_hub == 19 == meta["hard_breakdown_summary"]["semantic_ambiguity_families_official_hub"]["correct"]
assert round(core_hub * 100 / core_tot, 2) == 98.59
assert round(hard_hub * 100 / hard_tot, 2) == 78.84
assert round(hard_loc * 100 / hard_tot, 2) == 98.15
assert meta["official_hub_results"]["easy_correct"] == 62 and meta["official_hub_results"]["easy_total"] == 72
assert round(62 * 100 / 72, 2) == 86.11

print(f"Consistency PASS: Core Hard={core_hub}/{core_tot} ({100*core_hub/core_tot:.2f}%), Local Math Hard={hard_loc}/{hard_tot} ({100*hard_loc/hard_tot:.2f}%), Official Hub Easy=62/72 (86.11%), Hard={hard_hub}/{hard_tot} ({100*hard_hub/hard_tot:.2f}%).")
PY

if [ "${1:-}" = "--verify-hf" ]; then
  echo "=== 3. Live cross-checking against official Hugging Face Hub task_scores ==="
  python3 - <<'PY'
import json, hashlib, urllib.request

meta = json.load(open("metadata.json", "r", encoding="utf-8"))
url = meta["official_hub_provenance"]["task_scores_jsonl_url"]
exp_sha = meta["official_hub_provenance"]["official_task_scores_sha256"]

raw = urllib.request.urlopen(url, timeout=30).read()
got_sha = hashlib.sha256(raw).hexdigest()
assert got_sha == exp_sha, f"HF Hub task_scores SHA-256 mismatch: got {got_sha}, expected {exp_sha}"

rows = [json.loads(line) for line in raw.decode("utf-8").splitlines() if line.strip()]
easy = [r for r in rows if r["level"] == "easy"]
hard = [r for r in rows if r["level"] == "hard"]
e_ok = sum(1 for r in easy if r["score"])
h_ok = sum(1 for r in hard if r["score"])

assert len(rows) == 450, f"Expected 450 rows, got {len(rows)}"
assert e_ok == meta["official_hub_results"]["easy_correct"] and len(easy) == 72
assert h_ok == meta["official_hub_results"]["hard_correct"] and len(hard) == 378
print(f"HF Hub live verification PASS: SHA-256 exact match ({got_sha[:16]}...), Easy={e_ok}/72 ({100*e_ok/72:.2f}%), Hard={h_ok}/378 ({100*h_ok/378:.2f}%).")
PY
else
  echo ""
  echo "Offline verification complete. To cross-check live against Adyen's Hugging Face Hub task_scores:"
  echo "  ./verify.sh --verify-hf"
fi
