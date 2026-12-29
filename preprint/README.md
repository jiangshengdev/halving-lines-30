# The maximum number of halving lines on 30 points

Jiang Sheng · *A computer-assisted proof with a Lean 4 formalization* · [Hexagon 2612.10105v1](https://hexagonmath.org/2612.10105v1) · [Canonical PDF](https://hexagonmath.org/pdf/2612.10105v1)

[halving-lines.tex](halving-lines.tex) is the exact manuscript source submitted for Hexagon v1. The original filename was `halving-lines-30-v2.tex`. The suffix referred to a local revision before publication. The draft wording and date remain as submitted.

[halving-lines.pdf](halving-lines.pdf) is the author's original 11-page local compilation, preserved byte for byte. For the platform-stamped publication, use the canonical PDF above.

## Reproduce the checks

Run these commands from the repository root with Python 3 and a TeX distribution providing pdfLaTeX and the packages listed in the source.

```sh
sha256sum --check --strict --quiet SHA256SUMS
python3 preprint/anc/check_witness.py | diff -u preprint/anc/witness-receipt.txt -
./preprint/build.sh
```

The Python check enumerates the 4,060 triples and 435 point pairs in Adam Henriksson's configuration Q. It verifies general position and counts 70 halving lines. An empty diff means the output matches the archived receipt.

The script runs pdfLaTeX twice in a fresh temporary directory and prints the output path. The archived PDF stays untouched. TeX versions and build metadata can affect the PDF bytes.

## Formal proof

The universal upper bound and the matching construction are formalized in the [proof snapshot](https://github.com/jiangshengdev/halving-lines-30/tree/e1664c055436df976706a2aee1c1f8eaae580ddc) at commit `e1664c055436df976706a2aee1c1f8eaae580ddc`. Its 302-entry manifest has SHA-256 `ed9e9c3c1956707fd37fd70a10759010690c4d51dfc679a050674543be581a71`. The current manifest appends the seven preprint files.

See the [verification guide at that commit](https://github.com/jiangshengdev/halving-lines-30/blob/e1664c055436df976706a2aee1c1f8eaae580ddc/audit/README.md) for the full proof replay and [LICENSE.md](LICENSE.md) for attribution and reuse.
