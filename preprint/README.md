# The maximum number of halving lines on 30 points

[Jiang Sheng](https://orcid.org/0009-0006-4414-2264) · *A computer-assisted proof with a Lean 4 formalization* · [Hexagon 2612.10105v2](https://hexagonmath.org/2612.10105v2) · 29 December 2026 · [Official PDF](https://hexagonmath.org/pdf/2612.10105v2) · [Official source](https://hexagonmath.org/src/2612.10105v2)

[Read the 10-page A4 edition](halving-lines.pdf) · [LaTeX source](halving-lines.tex) · [Reusable AMS template](amsart-template.tex)

This Git edition applies the [H28 template](https://github.com/jiangshengdev/halving-lines-28/blob/90fa9aebb06d2fc2a28ffa7c8faeac55b18b3956/preprint/amsart-template.tex) to the 28 December 2026 manuscript. It preserves Jiang Sheng’s byline, mathematical text, citations, AI disclosures and [license and credits](LICENSE.md). Version 2 updates the typesetting. The checked-in PDF is the author’s local compilation. Use the official PDF above for the platform-stamped copy. The paper has not undergone human peer review.

## Current Git edition

The A4 layout keeps one-inch margins and centered page numbers. Setting `\footskip` to 24 pt moves the page numbers down by about 4.22 mm while keeping the text in place.

| File | SHA-256 |
| --- | --- |
| [halving-lines.tex](halving-lines.tex) | `05bb8b97593a007a3977cb9c59ab6558dc8fcb77386f884d789ff88d2a087387` |
| [halving-lines.pdf](halving-lines.pdf) | `f5bbaf9d74f08709b8ee22ff64d8cfdf90b996fad3f4d6e17f5a8b368c8e7804` |
| [amsart-template.tex](amsart-template.tex) | `01e9e66f1938ee0d15c14d812e924a06d637930ae2eb2ca3241618faeb207f98` |

## Archived v1 files

[Hexagon 2612.10105v1](https://hexagonmath.org/2612.10105v1) · [Official v1 PDF](https://hexagonmath.org/pdf/2612.10105v1)

The original submitted source and author-compiled PDF are preserved at commit `f814b4583e9823412574d6a0994ce9e0e39da641`.

| Original file | SHA-256 |
| --- | --- |
| [Submitted TeX source](https://github.com/jiangshengdev/halving-lines-30/blob/f814b4583e9823412574d6a0994ce9e0e39da641/preprint/halving-lines.tex) | `cd42676d2f9b1209ccd047a431d341feccdbda64d02df85dbc43a884a41d9303` |
| [Author’s 11-page local PDF](https://github.com/jiangshengdev/halving-lines-30/blob/f814b4583e9823412574d6a0994ce9e0e39da641/preprint/halving-lines.pdf) | `e951ea2883b8ef963ab3d510bde65b405d927ebf7ffc73d49b32525597ec4fa6` |

The original filename `halving-lines-30-v2.tex` referred to a local revision before publication. The draft wording and date remain as submitted.

## Reproduce the checks

Run these commands from the repository root with Python 3 and a TeX distribution providing pdfLaTeX and the packages listed in the source.

```sh
sha256sum --check --strict --quiet SHA256SUMS
python3 preprint/anc/check_witness.py | diff -u preprint/anc/witness-receipt.txt -
./preprint/build.sh
```

The Python check enumerates the 4,060 triples and 435 point pairs in Adam Henriksson's configuration Q. It verifies general position and counts 70 halving lines. An empty diff means the output matches the archived receipt.

The script runs pdfLaTeX twice in a fresh temporary directory and prints the output path. The checked-in PDF stays untouched. TeX versions and build metadata can affect the PDF bytes.

## Formal proof

The universal upper bound and the matching construction are formalized in the [proof snapshot](https://github.com/jiangshengdev/halving-lines-30/tree/e1664c055436df976706a2aee1c1f8eaae580ddc) at commit `e1664c055436df976706a2aee1c1f8eaae580ddc`. Its 302-entry manifest has SHA-256 `ed9e9c3c1956707fd37fd70a10759010690c4d51dfc679a050674543be581a71`. The current manifest covers the present checkout, including the preprint files and updated citation metadata.

See the [verification guide at that commit](https://github.com/jiangshengdev/halving-lines-30/blob/e1664c055436df976706a2aee1c1f8eaae580ddc/audit/README.md) for the full proof replay and [LICENSE.md](LICENSE.md) for attribution and reuse.
