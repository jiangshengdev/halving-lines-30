# The maximum number of halving lines on 30 points

**The maximum is 70.** Take 30 distinct points of the real plane with no three collinear. A halving line has 14 points in each open half-plane. The remaining two points lie on the line. Equations defining the same subset of the plane describe one line.

This is a **Palomar comparison candidate** for a result in discrete geometry. Halving lines describe changes in which half of a point set a rotating direction selects. The question asks how often that selection can change. A construction giving 70 lines leaves a separate extremal question. Can any other configuration give more? The upper bound rules this out for all real point sets in general position, including sets with parallel segments and arbitrary convex hulls.

## Compared statement

[Challenge.lean](lean/Challenge.lean) uses only Mathlib and states `PalomarH30.maximum`. The determinant condition excludes collinear triples. Each counted object is a subset defined by a real affine equation with nonzero normal. The biconditional requires the finite set to contain exactly the qualifying lines. `IsGreatest` asserts both attainment and a universal bound. The one intentional Challenge hole supplies the statement for comparison.

[Solution.lean](lean/Solution.lean) applies [H30.halving_lines_30_exact](lean/Sharp/Exact.lean) at precisely this type. It does not import Challenge. [Comparator](lean/comparator.json) compares this one theorem. Its permitted axioms are `propext`, `Quot.sound` and `Classical.choice`. There are no assumed numerical bounds or data correctness hypotheses. [Metadata](lean/formalization.yaml) records the sources, scope and review.

**Jiang Sheng** directed this AI-generated work and reports that he cannot independently understand or validate the proof. There has been no human peer review. [Contributions and limitations](CONTRIBUTIONS.md) · [MIT license](LICENSE) · [Reused materials and CC BY 4.0 witness](NOTICE.md) · [Citation](CITATION.cff). No paper accompanies the 30-point result. Novelty has not been established.

## Check this branch

Start from a fresh checkout. Use the official Lean 4.37.0 Linux x86-64 release with Lake, leanexport, con-ron and NanoDa on PATH. The local comparison also requires Linux user namespaces, bubblewrap, Bash, GNU coreutils, Python 3 and Git. Allow several hours and ample disk space. The [full mechanical preflight](.github/workflows/palomar-h30.yml) uses Palomar's pinned workflow on the standard public GitHub runner. A local run does not substitute for the protected workflow. This branch is for verification only.

```bash
./verify.sh
```

The script checks [the manifest](SHA256SUMS), expands the packed certificate streams and checks their original digests, builds both modules, exports the compared declaration and kernel primitives, then runs Lake Comparator, con-ron and NanoDa. For the Lake comparison alone use `cd lean && lake comparator --config comparator.json`. After changing binary inputs use a new checkout or clear project outputs. Lake's module trace need not detect an external binary change.

### Certificate representation

The [original public source](https://github.com/jiangshengdev/halving-lines-30/tree/e1664c055436df976706a2aee1c1f8eaae580ddc) generated large files during a custom build. Here the 38 [dictionaries](lean/Sharp/Pages) store the same 1,902 byte strings, sharing repeated subintervals. The old names beginning with `../.lake/` are lookup keys. A clean Lake build uses the committed dictionaries alone. [PageReader](lean/PageReader.lean) elaborates the bytes as sums of shifted natural numbers, allowing export without decimal conversion of a single multi-megabyte literal. The 18 smaller H28 files retain their original bytes and use the H28 bounded-literal reader. The proof checks the numerical proposals in Lean. The reader is a metaprogram and supplies no theorem.

Run `python3 -I -B -S lean/tools/pages.py` to reconstruct each ordered stream and compare its length-prefixed SHA-256 against [the original records](audit/generated.txt). The packer uses little-endian 32-bit lengths and indices. A nonzero node length precedes literal bytes. A zero length precedes the indices of two earlier nodes, low part first. After the counted node list, a counted list of length-prefixed names selects the root indices. Repacking uses the original generators with their data-only switches and the packer's `--pack` flag. The generator output is unnecessary for comparison.

### Earlier release

The [release CI](https://github.com/jiangshengdev/halving-lines-30/actions/runs/52232939232) and [archived audit](audit/README.md) describe the original three replay batches. Those counts belong to the original terms. The new data encoding changes the terms and may change dependency counts. To reproduce the historical run, check out that commit and follow its instructions. The compatibility command `./verify.sh --source --parallel-replay` runs the original script from that exact Git archive and requires the parent commit in local history. It makes no claim about the Palomar comparison.

## Where the proof lives

1. **Lower bound.** [Adam Henriksson's configuration Q](https://hexagonmath.org/2612.07622v1) already gives 70. [The integer checks](lean/H30/HenrikssonQ.lean) establish distinctness, noncollinearity and the directed pair count. [The transfer proof](lean/H30/Lower70.lean) proves `H30.lower70` for real affine lines.
2. **Geometry to words.** [Geometry](lean/H30/Geometry.lean) orders exchanges after a shear and resolves parallel events. [Affine](lean/H30/Affine.lean) identifies distinct qualifying lines with their endpoint pairs. The count is the number of exchanges across the middle position of a reversal.
3. **Upper bound.** [Deletion](lean/H30/Deletion.lean) removes three labels. The [first bound](lean/H30.lean) is 71. Assuming 71, [balance](lean/Sharp/Balance.lean) and [group budgets](lean/Sharp/Split.lean) restrict the three arcs on 27 labels. [Case analysis](lean/Sharp/Cases.lean), [alignment](lean/Sharp/Align.lean) and [joining](lean/Sharp/JoinFinal.lean) connect actual events to the finite tests. [AllPrices](lean/Sharp/AllPrices.lean) assembles the bounds. `H30.word_upper70` holds for arbitrary sweeps, without assuming realizability or an initial partition.
4. **Finite lists.** [`H30.Literal.list_exact`](word/ExactList.lean) gives the same maximum for the number of occurrences of 15 in a length-435 list of adjacent swaps reversing 30 labels. [FiniteReversal](word/FiniteReversal.lean) shows why the length and final positions suffice. This formulation shares the central upper bound.

This branch stores the large numerical proposals in packed dictionaries. Three sparse-chain modules raise Lean’s local left-shift evaluation limit so that elaboration can compare the resulting terms. This changes no theorem or kernel rule. All their required inequalities are proved in Lean. Source comments sometimes name historical generators for already materialized declarations. No such generator is required beyond the ones included here. This snapshot contains no separate manuscript and makes no priority claim.
