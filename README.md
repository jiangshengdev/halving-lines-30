# The maximum number of halving lines on 30 points

[![H30 clean verification v2](https://github.com/jiangshengdev/halving-lines-30/actions/workflows/verify-h30.yml/badge.svg?branch=main)](https://github.com/jiangshengdev/halving-lines-30/actions/workflows/verify-h30.yml) · Latest manual run on `main` (may predate HEAD)

**[Version 3 manuscript](preprint/halving-lines.pdf) · 1 January 2027** · [TeX and version history](preprint/README.md)

This repository revision updates publication information and preserves the mathematics and [proof snapshot](https://github.com/jiangshengdev/halving-lines-30/tree/e1664c055436df976706a2aee1c1f8eaae580ddc). The preferred citation identifies the [published Hexagon v3](https://hexagonmath.org/2612.10105v3).

For mathematical corrections or problems reproducing the proof, [open a GitHub issue](https://github.com/jiangshengdev/halving-lines-30/issues) or email [jiangshengdev@outlook.com](mailto:jiangshengdev@outlook.com). Include the paper version and section or the proof commit, command and diagnostic. Remove private details before posting.

**The maximum is 70.** Take 30 distinct points in the real plane with no three collinear. A halving line has 14 points in each open half-plane. The two remaining points lie on the line. Lines count as subsets of the plane, so changing the equation of a line never increases the count.

[`H30.halving_lines_30_exact`](lean/Sharp/Exact.lean) states the result in Lean using `IsGreatest`. This proves both a universal upper bound and attainment. [Read the expanded statement and axiom report](audit/exact-audit.txt).

**Jiang Sheng** directed this AI-generated formalization. It has not undergone human peer review. See [roles and limitations](CONTRIBUTIONS.md), [MIT license](LICENSE), [attribution and third-party terms](NOTICE.md) and [citation metadata](CITATION.cff).

## Paper and proof

[Jiang Sheng](https://orcid.org/0009-0006-4414-2264), [The maximum number of halving lines on 30 points](https://hexagonmath.org/2612.10105v3), Hexagon 2612.10105v3, 1 January 2027. Read the [official PDF](https://hexagonmath.org/pdf/2612.10105v3) or the [author-compiled v3 manuscript](preprint/halving-lines.pdf). The [preprint directory](preprint/README.md) includes the [TeX source](preprint/halving-lines.tex), previous editions and [CC BY 4.0 terms](preprint/LICENSE.md).

Cite the paper and the [proof snapshot](https://github.com/jiangshengdev/halving-lines-30/tree/e1664c055436df976706a2aee1c1f8eaae580ddc) separately. The MIT-licensed software version 1.0.0 identifies the historical formalization at `e1664c055436df976706a2aee1c1f8eaae580ddc`.

The Lean proof was committed on 28 December 2026. The [comparison snapshot](https://github.com/jiangshengdev/halving-lines-30/tree/1c1473c7e58907f65d8c978e1bf7a3b66f9650b9/lean) retains `Sharp.Exact` and repackages numerical certificates. The companion preprint explains the earlier proof. The statement in the [historical README](https://github.com/jiangshengdev/halving-lines-30/blob/1c1473c7e58907f65d8c978e1bf7a3b66f9650b9/README.md) that no paper accompanies the result is now out of date.

The [updated source and comparison metadata](lean/formalization.yaml) describes the frozen comparison. Its `Solution` and `Challenge` modules belong to that snapshot. Use the commands below to reproduce the proof on `main`.

## Reproduce

Use an isolated Linux x86-64 environment with Bash, Git, GNU coreutils, Python 3.12, a C++17 compiler, and the official Lean 4.37.0 Linux distribution (including Lake and leanc) on PATH. The verifier fetches pinned sources from GitHub. Budget several hours, 16 GiB of memory and at least 12 GiB of temporary disk in addition to the toolchain. From a clean checkout run

```bash
env -u CI SHARP_JOBS=2 ./verify.sh --source --parallel-replay
```

This command verifies the manifest, rebuilds from source in a fresh directory, generates numerical certificates, and runs **all three** strict replays. The default builds dependencies from source. For the scoped official Mathlib cache use `env -u CI ./verify.sh --cache`. Both profiles compile all project sources afresh. The command above uses two workers for the large proofs, then overlaps the two large replays. For lower memory use, run `env -u CI ./verify.sh` to use one worker and serial replays. Do not use `CI=false` as a substitute for removing the variable. [Verification guide](audit/README.md) · [Manual CI definition](.github/workflows/verify-h30.yml) · [Full file manifest](SHA256SUMS).

## Where the proof lives

1. **Lower bound.** [Adam Henriksson's configuration Q](https://hexagonmath.org/2612.07622v1) already gives 70. [The integer checks](lean/H30/HenrikssonQ.lean) establish distinctness, noncollinearity and the directed pair count. [The transfer proof](lean/H30/Lower70.lean) proves `H30.lower70` for real affine lines.
2. **Geometry to words.** [Geometry](lean/H30/Geometry.lean) orders exchanges after a shear and resolves parallel events. [Affine](lean/H30/Affine.lean) identifies distinct qualifying lines with their endpoint pairs. The count is the number of exchanges across the middle position of a reversal.
3. **Upper bound.** [Deletion](lean/H30/Deletion.lean) removes three labels. The [first bound](lean/H30.lean) is 71. Assuming 71, [balance](lean/Sharp/Balance.lean) and [group budgets](lean/Sharp/Split.lean) restrict the three arcs on 27 labels. [Case analysis](lean/Sharp/Cases.lean), [alignment](lean/Sharp/Align.lean) and [joining](lean/Sharp/JoinFinal.lean) connect actual events to the finite tests. [AllPrices](lean/Sharp/AllPrices.lean) assembles the bounds. `H30.word_upper70` holds for arbitrary sweeps, without assuming realizability or an initial partition.
4. **Finite lists.** [`H30.Literal.list_exact`](word/ExactList.lean) gives the same maximum for the number of occurrences of 15 in a length-435 list of adjacent swaps reversing 30 labels. [FiniteReversal](word/FiniteReversal.lean) shows why the length and final positions suffice. This formulation shares the central upper bound.

The proof uses checked-in small certificates and regenerates large numerical proposals. All their required inequalities are proved in Lean. Source comments sometimes name historical generators for already materialized declarations. No such generator is required beyond the ones included here. The project makes no priority claim.
