#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../lean"
mode=${1:-bridge}
case "$mode" in
  bridge|list|full) ;;
  *) echo 'Usage: bash ../word/verify.sh [bridge|list|full]' >&2; exit 2 ;;
esac
export LEAN_NUM_THREADS=2
lean --version
sha256sum ../word/FiniteReversal.lean ../word/FromSweep.lean ../word/List30.lean ../word/ExactList.lean ../word/Check30.lean
lake build H30.Counting H30.Schedule
out=$(mktemp -d .lake/literal.XXXXXXXX)
export LEAN_PATH="$(lake env printenv LEAN_PATH):$out"
opts=(-j1 -s65536 -DElab.async=false -DwarningAsError=true -DautoImplicit=false -R ../word)
lean "${opts[@]}" -o "$out/FiniteReversal.olean" ../word/FiniteReversal.lean
lean "${opts[@]}" -o "$out/FromSweep.olean" ../word/FromSweep.lean
roots=(
    H30.Literal.rank_swap
    H30.Literal.rank_idle
    H30.Literal.prefix_list
    H30.Literal.from_sweep
    H30.Literal.from_sweep30
    H30.Literal.same_counts
    H30.Literal.to_sweep30
    H30.Literal.to_sweep
    H30.Literal.Reversal.agrees
    H30.Literal.Reversal.rank_eq
    H30.Literal.Reversal.between
    H30.Literal.Reversal.onto
    H30.Literal.Reversal.each
    H30.Literal.Reversal.event_eq
    H30.Literal.count_entries
    H30.Literal.at_gate
    H30.Literal.pairs_card
)
if [[ "$mode" == bridge || "$mode" == list ]]; then
    lean -j1 -s65536 --run Replay.lean FromSweep "${roots[@]}"
fi
if [[ "$mode" != bridge ]]; then
    if [[ ! -f .lake/build/lib/lean/Sharp/Exact.olean ]]; then
        echo 'Run python3 -B sharp.py exact from lean/ before using list or full.' >&2
        exit 1
    fi
    lean "${opts[@]}" -o "$out/List30.olean" ../word/List30.lean
    lean "${opts[@]}" -o "$out/ExactList.olean" ../word/ExactList.lean
    lean "${opts[@]}" ../word/Check30.lean
    if [[ "$mode" == full ]]; then
        lean -j1 -s65536 --run Replay.lean ExactList H30.Literal.list_exact H30.Literal.list_upper70 H30.exact_words H30.word_upper70 "${roots[@]}"
    fi
fi
echo "PASS literal $mode"
