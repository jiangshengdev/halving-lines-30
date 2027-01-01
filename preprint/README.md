# The maximum number of halving lines on 30 points

**Version 3 · 1 January 2027** · [Jiang Sheng](https://orcid.org/0009-0006-4414-2264) (family name Jiang, given name Sheng)

[Author-compiled PDF, 10 pages](halving-lines.pdf) · [Source](halving-lines.tex) · [AMS template](amsart-template.tex) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

[Hexagon 2612.10105v3](https://hexagonmath.org/2612.10105v3) · [Stamped PDF](https://hexagonmath.org/pdf/2612.10105v3) · [Published source](https://hexagonmath.org/src/2612.10105v3)

Hexagon published version 3 on 1 January 2027. The PDF in this directory is the author compilation without the platform stamp. The paper has not undergone human peer review. The mathematical results and [MIT-licensed proof snapshot](https://github.com/jiangshengdev/halving-lines-30/tree/e1664c055436df976706a2aee1c1f8eaae580ddc) are unchanged. The revision confirms the [CC BY 4.0 license](LICENSE.md), clarifies the limits of model identification and links the original [witness checker](anc/check_witness.py) and [receipt](anc/witness-receipt.txt). Both are also available as [v1 attachments](https://hexagonmath.org/src/2612.10105v1/files). The checker covers attainment only.

For mathematical corrections or problems reproducing the proof, [open a GitHub issue](https://github.com/jiangshengdev/halving-lines-30/issues) or email [jiangshengdev@outlook.com](mailto:jiangshengdev@outlook.com). Include the paper version and section or the proof commit, command and diagnostic. Remove private details before posting.

## Previous version 2

[Hexagon 2612.10105v2](https://hexagonmath.org/2612.10105v2) · [Stamped PDF](https://hexagonmath.org/pdf/2612.10105v2) · [Submitted source](https://hexagonmath.org/src/2612.10105v2) · [Archived Git edition](https://github.com/jiangshengdev/halving-lines-30/tree/9fea781b2e24cf92905094c1d91bd1942c0ebe9d/preprint)

Hexagon published v2 on 29 December 2026. The archive preserves the earlier author compilation without the platform stamp. Cite version 3 and the exact proof revision separately.

## Current Git edition

The A4 layout keeps one-inch margins and centered page numbers. Setting `\footskip` to 24 pt moves the page numbers down by about 4.22 mm while keeping the text in place.

| File | SHA-256 |
| --- | --- |
| [halving-lines.tex](halving-lines.tex) | `b1163b65ebeb6831ff1f7e4cbdb8a22514d034de77ae76bf046792b04233cc5d` |
| [halving-lines.pdf](halving-lines.pdf) | `4e51da20eca70099eb77a95de65abe483c6b0c2b51c9b62a6c76eb9680e9db26` |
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
