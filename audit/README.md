# What the verifier checks

> Historical release instructions for [e1664c05](https://github.com/jiangshengdev/halving-lines-30/tree/e1664c055436df976706a2aee1c1f8eaae580ddc). Use the [branch instructions](../README.md) for the Palomar comparison.


Use `env -u CI ./verify.sh` from the repository root. It checks [all release files](../SHA256SUMS) except the checksum file itself. Record `sha256sum SHA256SUMS` separately or pin the Git commit. An unsigned manifest alone cannot authenticate a source. Use a disposable environment because building runs source code.

The [driver](../lean/tools/verify.py) copies only the [listed inputs](inputs.sha256) into an empty directory, fetches the nine Git revisions in the lock file, checks their tracked status, and builds the base modules with Lake. It checks the pinned Lean version, disables automatic cache downloads and clears inherited Lean search paths. The [workflow](../.github/workflows/verify-h30.yml) also checks the official Linux archive digest. The pinned [Mathlib tactic](https://github.com/leanprover-community/mathlib4/blob/b19a33db3379b26e9dd8e640ee93c4f0548fca0a/Mathlib/Tactic/Says.lean#L90-L100) tests whether `CI` exists, even if empty. The wrapper removes it before building dependencies.

The default and `--source` modes start with fresh dependency sources. With `--cache`, Lake additionally requests the official cache for the Mathlib imports. With `--packages /absolute/path/to/packages` it reuses an existing dependency directory, checking revisions and tracked status before and after the build. Only use that option with trusted build artifacts. No profile accepts existing project outputs. Every profile uses the same strict comparisons. To run the verifier mutation tests use

```bash
set -euo pipefail
env -u CI SHARP_JOBS=2 ./verify.sh --source --parallel-replay 2>&1 | tee /tmp/h30-verification.log
python3 -I -B -S audit/negative.py /tmp/h30-verification.log
```

[sharp.py](../lean/sharp.py) builds 177 additional proof modules in dependency order. C++ and Python propose values. The readers construct natural-number literals. The proof terms include the necessary checks. [generated.txt](generated.txt) records sorted source digests and 38 groups of 1,902 literal reads totaling 3,123,400,320 bytes. Each group hashes the concatenation of each file's 8-byte little-endian length followed by its contents in read order. Parallel scheduling and elapsed times are excluded from comparison. In a fresh directory the build removes temporary generated pages after the consuming module compiles. Each large literal is embedded in the module. The `--parallel-replay` option starts the list batch after all 177 modules and the main direct audit have finished. The list and exact batches each use a distinct kernel starting from an empty environment. Output is presented in the same order in both scheduling modes.

[Four negative controls](../lean/Sharp/Controls.lean) check an inflated page value, a bad digit link, a smaller ceiling and a missing ticket. They are audited separately from the theorem dependency chain. [Verifier tests](negative.py) alter actual successful receipts and a temporary copy of the witness source and require rejection.

| Batch | Statement, axiom or route checks | Empty-environment replay | Roots | Declarations |
|---|---|---|---:|---:|
| Exact | [report](exact-audit.txt) | [receipt](exact-replay.txt) | 98 | 32,482 |
| Windows | [report](windows-audit.txt) | [receipt](windows-replay.txt) | 5 | 1,633 |
| Literal | [report](literal-audit.txt) | [receipt](literal-replay.txt) | 21 | 32,465 |

These strict expected reports were extracted from prior successful verification runs. All three replays must match, including headers, root names, order and axiom arrays. [Replay.lean](../lean/Replay.lean) imports compiled constants as data, collects the transitive dependencies of theorem roots, and starts a fresh kernel environment at trust level zero. It checks that each declaration was replayed, each root is a theorem and its axioms are contained in `propext`, `Classical.choice` and `Quot.sound`. The three integer checks use no axioms. The same Lean kernel implementation performs all checks. Kernel checking does not establish that a formal statement matches an intended informal question.

[Trace.lean](../windows/Trace.lean) checks which parts of the reduction the real-plane and word theorems actually use. The [sensitivity check](../windows/Sensitivity.lean) tests the auxiliary 49-row formulation separately. It supplies no premise to the main result. [Finite lists](../word/ExactList.lean) use the same sweep bound and an additional equivalence proof.

For development only, in a disposable copy with the locked dependencies already built, these commands run each batch without the outer clean-environment and strict comparison checks.

```bash
cd lean
unset CI
lake build H30 H30.Lower70 H28.Finite.DataLoader
python3 -B -S sharp.py exact
bash ../windows/check.sh
bash ../word/verify.sh full
```

To repeat just the main kernel replay on those compiled modules, use `lake env lean -j1 -s65536 --run Replay.lean $(cat Sharp/exact.roots)` in `lean/`.
