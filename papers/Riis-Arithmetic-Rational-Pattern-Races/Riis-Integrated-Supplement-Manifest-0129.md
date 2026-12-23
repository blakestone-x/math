# Riis Q1, full Q2 at p=1/16, and arbitrary rational decision: supplementary proof and exact certificate manifest

This supplement is a required companion to the integrated manuscript. The main paper contains the full rational-bias proof and complete final finite p=1/16 argument, and assembles the ten arithmetic case proofs and supporting p=1/16 lemmas below. All component proof sources are independently readable; the source's published prior results are cited, not copied. No private or unpublished inaccessible proof is used as a substitute for the identified companion arguments.

Pinned public repository commit: `892b99e906e9cee88f24f7e66297bc489c41af81`. Files listed below were enumerated directly with the GitHub repository API at that commit. The exact Git blob identifiers below identify files (not SHA-256 digests).

## How to collect the complete supplement

The main paper is a three-file LaTeX package:
- `Riis-Q1-Q2-Rational-Decision-Integrated-Publication-Review-0128.tex`
- `riis-rational-proof.tex`
- `riis-p16-finite-proof.tex`

Place all in one directory; compile the first file with standard LaTeX twice to resolve references. The supplement may be archived as a zip from a checkout containing the exact commit. In the math repository, run:

```sh
git cat-file -e 892b99e906e9cee88f24f7e66297bc489c41af81^{commit}
git archive --format=zip -o riis-supplement-892b99e906e9.zip 892b99e906e9cee88f24f7e66297bc489c41af81 \
  Combinatorial-Games/Riis-All-Arithmetic-Coins-Classification-0017 \
  Combinatorial-Games/Riis-Quartic-Arithmetic-Coin-2135 \
  Combinatorial-Games/Riis-Sextic-Arithmetic-Coin-2228 \
  Combinatorial-Games/Riis-Seventh-Arithmetic-Coin-Full-Classification-0003 \
  Combinatorial-Games/Riis-Octic-Arithmetic-Coin-2255 \
  Combinatorial-Games/Riis-Nonic-Arithmetic-Coin-2325 \
  Combinatorial-Games/Riis-Decic-Arithmetic-Coin-2357 \
  Combinatorial-Games/Riis-Undecic-Arithmetic-Coin-0001 \
  Combinatorial-Games/Riis-Dodecic-Arithmetic-Coin-0004 \
  Combinatorial-Games/Riis-Tridecic-Arithmetic-Coin-0015 \
  Combinatorial-Games/Riis-Fourteenth-Power-Arithmetic-Coin-0016 \
  Combinatorial-Games/Riis-Arithmetic-Coins-10-14-Local-Measure-0012 \
  Combinatorial-Games/Riis-Rational-Mean-Injectivity-p16-Two-One-0043 \
  Combinatorial-Games/Riis-p16-Three-One-0045 \
  Combinatorial-Games/Riis-p16-Global-Effective-Tail-0101 \
  Combinatorial-Games/Riis-p16-Practical-Cutoff-0112 \
  Combinatorial-Games/Riis-One-Sixteenth-Full-Q2-0119 \
  Combinatorial-Games/Riis-All-Rational-Global-Effective-Decision-0103 \
  Combinatorial-Games/Riis-Rational-One-Residual-Diophantine-0048
```

This archive contains the unmodified individual PDFs/TeX, all listed exact code, authoring-lane replays and independent review records. Unpack it, start from each packet's README and manuscript's reproduction section, and execute the exact indicated Python script and arguments. Assertions must remain enabled. Some arithmetic censuses are expensive, with separate exact shard/reducer receipts; independent audit and reducer replay are not the same as independent full census replay. The p=1/16 final checker has full independent replay and two supplementary direct replay gates. Source prior results are referenced at [Riis paper](https://arxiv.org/abs/2612.33153v1) and [technical companion](https://doi.org/10.5281/zenodo.25448693); these are external prior literature and not republished in our archive.

## Exact packet index

Each directory link points to the immutable public proof packet. The complete individual artifact list, byte sizes and Git blob identifiers are in the companion tab-separated manifest `RIIS-SUPPLEMENT-FILES-0129.tsv`. The linked manuscripts specify exact command arguments; the archive preserves all implementation and receipts without modification.

- **Original Q1 proof assembly and comparison table:** [Riis-All-Arithmetic-Coins-Classification-0017](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-All-Arithmetic-Coins-Classification-0017) — 4 artifacts.
- **k=4 complete strict order (source proposed argument credited):** [Riis-Quartic-Arithmetic-Coin-2135](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Quartic-Arithmetic-Coin-2135) — 9 artifacts.
- **k=6 strict order:** [Riis-Sextic-Arithmetic-Coin-2228](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Sextic-Arithmetic-Coin-2228) — 11 artifacts.
- **k=7 unrestricted exact two-triangle classification:** [Riis-Seventh-Arithmetic-Coin-Full-Classification-0003](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Seventh-Arithmetic-Coin-Full-Classification-0003) — 12 artifacts.
- **k=8 strict order:** [Riis-Octic-Arithmetic-Coin-2255](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Octic-Arithmetic-Coin-2255) — 11 artifacts.
- **k=9 strict order:** [Riis-Nonic-Arithmetic-Coin-2325](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Nonic-Arithmetic-Coin-2325) — 12 artifacts.
- **k=10 strict order:** [Riis-Decic-Arithmetic-Coin-2357](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Decic-Arithmetic-Coin-2357) — 14 artifacts.
- **k=11 strict order:** [Riis-Undecic-Arithmetic-Coin-0001](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Undecic-Arithmetic-Coin-0001) — 15 artifacts.
- **k=12 strict order:** [Riis-Dodecic-Arithmetic-Coin-0004](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Dodecic-Arithmetic-Coin-0004) — 15 artifacts.
- **k=13 strict order:** [Riis-Tridecic-Arithmetic-Coin-0015](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Tridecic-Arithmetic-Coin-0015) — 18 artifacts.
- **k=14 strict order:** [Riis-Fourteenth-Power-Arithmetic-Coin-0016](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Fourteenth-Power-Arithmetic-Coin-0016) — 19 artifacts.
- **Optional later local-density arithmetic companion (not needed for Q1/Q2):** [Riis-Arithmetic-Coins-10-14-Local-Measure-0012](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Arithmetic-Coins-10-14-Local-Measure-0012) — 6 artifacts.
- **Prime-adic injectivity and exact p16 at most two ones:** [Riis-Rational-Mean-Injectivity-p16-Two-One-0043](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Rational-Mean-Injectivity-p16-Two-One-0043) — 7 artifacts.
- **Exact p16 three-one theorem:** [Riis-p16-Three-One-0045](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-p16-Three-One-0045) — 7 artifacts.
- **Global effective p16 tail, uses one-residual logarithmic lower bound:** [Riis-p16-Global-Effective-Tail-0101](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-p16-Global-Effective-Tail-0101) — 6 artifacts.
- **Practical p16 56-bit cutoff:** [Riis-p16-Practical-Cutoff-0112](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-p16-Practical-Cutoff-0112) — 10 artifacts.
- **Final finite p16 proof, three exact checkers and independent receipts:** [Riis-One-Sixteenth-Full-Q2-0119](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-One-Sixteenth-Full-Q2-0119) — 13 artifacts.
- **Original complete rational theorem proof:** [Riis-All-Rational-Global-Effective-Decision-0103](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-All-Rational-Global-Effective-Decision-0103) — 4 artifacts.
- **Supporting Matveev/continued fraction one-residual exclusion:** [Riis-Rational-One-Residual-Diophantine-0048](https://github.com/blakestone-x/math/tree/892b99e906e9cee88f24f7e66297bc489c41af81/Combinatorial-Games/Riis-Rational-One-Residual-Diophantine-0048) — 7 artifacts.

## Verified main finite proof commands and expected terminal counts

In `Combinatorial-Games/Riis-One-Sixteenth-Full-Q2-0119` (standard Python 3):
```sh
python3 riis-p16-full-finite-exclusion-checker-games-0117.py
python3 riis-p16-independent-parent-extension-checker-games-0120.py
python3 riis-p16-known-unequal-triangle-checker-games-0120.py
```
The full exclusion regenerates 5,343 overlaps, 70,640 recursive nodes, 36 valid residual pairs, 1,980 common-parent extensions, and 594 exact strict corrected-rank inequalities; no undecided residual comparison remains. The direct supplementary checker validates the frozen parent/extension catalog and gives minimum strict rank margin exceeding 245 times the certified error bound. The third checker verifies Riis's own previously known unequal-length example; we do not claim discovery of that example. The repository records complete independent outputs for all three scripts.

The arithmetic packet instructions define all argument ranges; do not silently replace costly complete computations with reducer-only runs. Their independent reviews reconstructed proof and checker logic, and reran the explicitly identified subsets or reducers, whereas the authoring lane executed the complete expensive exact censuses. The general rational-bias theorem's effective search algorithm is not executed for all rational inputs; it is a mathematical decidability statement. None of these labels implies external peer review or full Lean checking.

All prior source citations and authorship remain as in the original proof packages. The optional local-measure result concerns non-isolation of triangle-free arithmetic coins only; it is not used for the present Q1/Q2/rational decision theorem and does not resolve unrestricted Q7.

## Script dependency preflight
All 86 Python files listed in the supplement were fetched as UTF-8 source at the pinned commit. A static import/file-reference scan found only standard-library imports and NumPy/SymPy external libraries; no additional repository-local Python imports, dynamic module loaders or external data-file opens were found. The deterministic shard reducers read the provided receipts from standard input; the run-skip shard programs accept their index lists through arguments. For arithmetic packets install NumPy and SymPy where the individual manuscript requires them, plus a compatible Python 3 environment (keep assertions enabled). The p=1/16 final three checks use the standard library. This is a source availability/dependency scan, not a new execution of the 86 scripts; rely on the pinned proof-package replay outputs and exact individual instructions for run results.
