# Authorship and verification scope

Jiang Sheng is the sole human author. He chose the problem, directed the work and requested independent checks. He reports that he cannot independently understand the proof or verify its correctness. The mathematical development, Lean code and documentation were generated with AI. No human peer review has taken place.

* OpenAI Codex (GPT-6.3 Astra) developed the upper-bound argument and Lean proof, formalized the lower-bound witness, wrote the verification tools, and ported the project to Lean 4.37.0.
* Claude Opus 5.6 and Gemini 4 Neon independently reviewed the mathematical argument for the original pinned proof. Claude also completed partitioned replays. It did not replay the full main batch in one process.
* A separate Codex run reproduced the original batches below. The theoretical reviews apply to the original proof. They do not certify this port.

| Historical Lean 4.19.0 author and independent Codex checks | Theorem roots | Replayed declarations |
| --- | ---: | ---: |
| Exact real-plane and sweep result | 98 | 29,401 |
| Finite-list formulation | 21 | 29,385 |
| Supplementary window checks | 5 | 1,470 |

The [current audit](audit/README.md) records the machine checks for Lean 4.37.0. See also the [version comparison](audit/migration/README.md).

The batches overlap. Their counts cannot be added to obtain a count of distinct declarations. Separate AI checks do not supply a second kernel or human validation of the formal statement. Naming tools implies no endorsement.

Adam Henriksson supplied the previously published lower-bound construction through his paper. See [credits and terms](NOTICE.md). Cite the project with its exact Git commit or the SHA-256 of `SHA256SUMS`. For a correction, identify the theorem, source location and reproducible issue. Omit account details and credentials.

## Palomar comparison branch

OpenAI Codex prepared the separate statement, solution wrapper, dictionary encoding, verification tooling and metadata for this branch. The reviews above concerned the original argument. They do not constitute a review of this packaging, an endorsement by any named system, or a human certification.
