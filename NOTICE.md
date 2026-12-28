# Rights and third-party notices

The [MIT License](LICENSE) covers the Lean formalization, project software, original documentation and generated computational certificates to the extent Jiang Sheng holds rights in them. The following third-party terms remain in effect.

## Lower-bound construction

Adam Henriksson, [A Counterexample to the Halving-Line Conjecture for Straight-Line Crossing Minimizers](https://hexagonmath.org/2612.07622v1), version 1, 25 December 2026, Appendix A, configuration Q. The source is marked [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/). The two coordinate columns are transcribed in order as Lean integer pairs in [HenrikssonQ.lean](lean/H30/HenrikssonQ.lean), without numerical changes. This credit applies to the construction. No endorsement is implied.

The verification and transcription into Lean were done for this project.

## Reused code and certificates

This work adapts the [H28 Lean code and verification tools](https://github.com/jiangshengdev/halving-lines-28/tree/0142fc7493bbbba475e6475d66f8d9d518290e05). That snapshot's [MIT grant](https://github.com/jiangshengdev/halving-lines-28/blob/0142fc7493bbbba475e6475d66f8d9d518290e05/CONTRIBUTIONS.md#reuse) covers the code and computational certificates. Its entire [license notice](https://github.com/jiangshengdev/halving-lines-28/blob/0142fc7493bbbba475e6475d66f8d9d518290e05/LICENSE), including Copyright (c) 2026 Jiang Sheng, is reproduced in [LICENSE](LICENSE). We retained the replay program and 18 binary price files, adapted the finite modules, and extended the build and verification procedures. No preprint is included.

## Build dependencies

The toolchain and dependencies are obtained separately. The [lock file](lean/lake-manifest.json) identifies the package revisions. See [upstream licenses](audit/dependencies.md). The official Lean distribution contains its own LICENSE and LICENSES files.

The Palomar branch adapts the bounded numeral reader, comparison procedure and workflow layout of the same H28 MIT snapshot. Its additional packed tables are lossless representations of this project's numerical certificates.
