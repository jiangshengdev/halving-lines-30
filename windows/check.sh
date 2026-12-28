#!/usr/bin/env bash
# This supplement reads already-built Sharp.Exact. It does not rebuild the large tables.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "$here/../lean"
if ! test -s .lake/build/lib/lean/Sharp/Exact.olean; then
  echo 'Build the pinned project first with python3 -B sharp.py exact in lean/.' >&2
  exit 1
fi
lean --version
out=$(mktemp -d .lake/windows.XXXXXXXX)
search=$(lake env printenv LEAN_PATH)
export LEAN_PATH="$out:$search"
flags=(-j1 -s65536 -DElab.async=false -DwarningAsError=true -DautoImplicit=false)
lean "${flags[@]}" -o "$out/Replay.olean" Replay.lean
lean "${flags[@]}" -R "$here" "$here/Trace.lean"
lean "${flags[@]}" -R "$here" -o "$out/Sensitivity.olean" "$here/Sensitivity.lean"
lean -j1 -s65536 --run Replay.lean Sensitivity \
  H30.Review.six H30.Review.all49 H30.Review.included \
  H30.Review.comparison H30.Review.impossible
echo 'PASS dependency inventory and five supplemental theorem roots'
