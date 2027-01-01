# Authorship and verification scope

For mathematical corrections or problems reproducing the proof, [open a GitHub issue](https://github.com/jiangshengdev/halving-lines-30/issues) or email [jiangshengdev@outlook.com](mailto:jiangshengdev@outlook.com). Include the paper version and section or the proof commit, command and diagnostic. Remove private details before posting.

Jiang Sheng is the sole human author. He chose the problem, directed the work and requested independent checks. He reports that he cannot independently understand the proof or verify its correctness. The mathematical development, Lean code and documentation were generated with AI. No human peer review has taken place.

* OpenAI Codex (GPT-6.3 Astra) developed the upper-bound argument and Lean proof, formalized the lower-bound witness, wrote the verification tools, and ported the project to Lean 4.37.0.
* Claude Opus 5.6 and Gemini Neon independently reviewed the mathematical argument for the original pinned proof. Claude also completed partitioned replays. It did not replay the full main batch in one process. The numerical designation previously used for Gemini was not independently verified. The product labels do not establish exact backend builds.
* A separate Codex run reproduced the original batches below. The theoretical reviews apply to the original proof. They do not certify this port.

| Historical Lean 4.19.0 author and independent Codex checks | Theorem roots | Replayed declarations |
| --- | ---: | ---: |
| Exact real-plane and sweep result | 98 | 29,401 |
| Finite-list formulation | 21 | 29,385 |
| Supplementary window checks | 5 | 1,470 |

The [current audit](audit/README.md) records the machine checks for Lean 4.37.0. See also the [version comparison](audit/migration/README.md).

The batches overlap. Their counts cannot be added to obtain a count of distinct declarations. Separate AI checks do not supply a second kernel or human validation of the formal statement. Naming tools implies no endorsement.

Adam Henriksson supplied the previously published lower-bound construction through his paper. See [credits and terms](NOTICE.md).

## Citation

Cite [Jiang Sheng](https://orcid.org/0009-0006-4414-2264), [The maximum number of halving lines on 30 points](https://hexagonmath.org/2612.10105v2), Hexagon 2612.10105v2, 29 December 2026, for the paper. Cite Henriksson separately for configuration Q.

For the formalization used in the paper, cite the [proof snapshot](https://github.com/jiangshengdev/halving-lines-30/tree/e1664c055436df976706a2aee1c1f8eaae580ddc) at `e1664c055436df976706a2aee1c1f8eaae580ddc`. Software version 1.0.0 refers to that historical snapshot. Version 2 refers to the preprint. For another checkout, give its exact Git commit or the SHA-256 of its `SHA256SUMS`.

For a correction, identify the theorem, source location and reproducible issue. Omit account details and credentials.
