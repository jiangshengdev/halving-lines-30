#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset CI LEAN_PATH LEAN_SRC_PATH LEAN_SYSROOT LEAN_OPTS
sha256sum --check --strict --quiet SHA256SUMS
if (($#)); then
    # The earlier release's verification modes belong to that exact commit.
    case "$1" in
        --source|--cache|--parallel-replay|--packages) ;;
        *) echo "Use ./verify.sh for this Palomar tree" >&2; exit 2 ;;
    esac
    base=e1664c055436df976706a2aee1c1f8eaae580ddc
    echo "Historical release verification for $base only. For Palomar run ./verify.sh with no arguments."
    work=$(mktemp -d)
    trap 'rm -rf -- "$work"' EXIT
    git archive "$base" | tar -x -C "$work"
    "$work/verify.sh" "$@"
    exit
fi
python3 -I -B -S lean/tools/pages.py
cd lean
export MATHLIB_NO_CACHE_ON_UPDATE=1
export LEAN_NUM_THREADS=${LEAN_NUM_THREADS:-2}
lake build Challenge Solution
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
# Same primitive list and names as Lake.CLI.Check.compareIt for this config.
targets=(Quot Quot.mk Quot.lift Quot.ind PalomarH30.maximum propext Quot.sound Classical.choice
  Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor
  Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce Nat String
  String.mk Char optParam autoParam semiOutParam outParam)
for m in Challenge Solution; do
  lake env leanexport "$m" -- "${targets[@]}" >"$work/$m.jsonl"
done
sha256sum "$work/Challenge.jsonl" "$work/Solution.jsonl"
judge() {
  lake comparator --config comparator.json \
    --challenge-from-export "$work/$1.jsonl" --solution-from-export "$work/$2.jsonl"
}
judge Challenge Solution
con-ron --jobs=2 --verified "$work/Solution.jsonl"
python3 -I -B -S - "$work" <<'PY'
from pathlib import Path
import json, sys
d = Path(sys.argv[1])
(d / "nano.json").write_text(json.dumps({
    "use_stdin": False, "export_file_path": str((d / "Solution.jsonl").resolve()),
    "permitted_axioms": ["propext","Quot.sound","Classical.choice"],
    "unpermitted_axiom_hard_error": False, "num_threads": 2,
    "nat_extension": True, "string_extension": True
}))
PY
nanoda_bin "$work/nano.json"
echo 'PASS local comparison and both external checks'
