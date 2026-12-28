# Lean 4.37.0 verification profile

The pinned Linux release is Lean 4.37.0, commit `8ace68f13a4e75a6379035dc8cb6366221ca8c1d`. Its official x86-64 Linux archive has SHA-256 `7b808df6098591a7f3ce1d473e7a6d55043683fc9fb35242db744ce871f25a43`. Mathlib is pinned to `b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. See [all nine dependency pins](../../lean/lake-manifest.json).

The 4.19.0 proof and this port have identical source statements for the real-plane exact maximum, the sweep bound, the finite-list maximum and the lower bound. The 30 coordinate pairs, the 18 static price files, and the digests of all 1,902 generated literal reads are unchanged. The order of theorem roots is unchanged in every batch. The three integer witness checks remain axiom-free. Decidable equality in the general-position test avoids additional dependencies from the integer Boolean equality instance.

| Empty-environment kernel audit | Roots | 4.19.0 declarations | 4.37.0 declarations |
| --- | ---: | ---: | ---: |
| Exact | 98 | 29,401 | 32,482 |
| Finite list | 21 | 29,385 | 32,465 |
| Windows | 5 | 1,470 | 1,633 |

These are transitive closure sizes. They depend on the specific elaborator, library bodies and generated proof terms. The migration uses Lean's module system and explicit public and meta imports. In particular, the list audit imports proof bodies explicitly for printing. The replay program reads theorem data at trust level zero, groups declarations in source module order and replays them from an empty kernel environment.

[Changes in direct axiom reports](changes.txt) record every changed set among the printed roots. For example, the list indexing implementation used by `H30.Join.deduction` reaches `Nat.hasNotBit` and the bitwise recursion proof. This includes `propext` via `eq_true` and `Classical.choice` via `WellFounded.fixF`. The proof of `H28.Finite.Bytes.spread` uses arithmetic lemmas that reach `Quot.sound` via function extensionality. These examples explain changes in supporting lemmas, without attributing every additional declaration to one cause. The principal roots still use exactly the three standard axioms.

The reference reports were obtained with fresh project outputs and the scoped official dependency cache. The [clean verifier](../../verify.sh) defaults to building dependencies from the locked sources. Both profiles require the same receipts. A different declaration count, missing proof body, changed generated input, wrong theorem order or unapproved axiom fails verification. The [guide](../README.md) gives the commands. This audit uses the official Lean kernel, with no claim of a second kernel implementation.
