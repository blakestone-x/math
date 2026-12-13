# The four planar clusters with equal areas and equal pressures

[Read the nine-page paper](equal.pdf) · [LaTeX source](equal.tex) · [Bibliography](references.bib)

Which finite planar bubble clusters can have every bounded face at the same pressure and enclosing the same area? For a connected equilibrium there are exactly **four possibilities**: a disk, a symmetric double, a symmetric triple and a regular six-petal flower with a hexagonal center. At common pressure one, each of the seven cells in the last shape has area $(3\sqrt3+2\pi)/7$. A disconnected equilibrium consists of disjoint copies of a single type at the same scale.

The theorem is about free stationary planar networks of unit-tension films meeting in threes at $120^\circ$. A cell means one connected complementary face, not the union of several pieces under a single label. We allow repeated exterior contacts in the hypotheses. Neither perimeter minimization nor stability is assumed or concluded. The result does not apply to periodic foams, infinite honeycombs or partitions with a container wall.

## Reading guide

- Pages 1–2 state the classification and a size-independent area gap.
- Pages 3–5 derive [the boundary and contact identities](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/local.md), including the step from three to four neighbors.
- Pages 6–7 prove [the classification](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/theorem.md) and describe every possible central hexagon in a six-petal flower.
- Page 8 proves a [sufficient area gap](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/gap.md), giving a second proof of the classification. A [separate result](https://github.com/blakestone-x/math/blob/bd74ea507336db40a5743bdae5e2de905aab68f1/Square-Partitions/sharp-common-pressure-area-spread-1904/theorem.md) gives the sharp gap and equality examples. The manuscript does not depend on it.
- Page 9 supplies an arithmetic detail for the first proof, the references and verification links. The [literature comparison](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/sources.md) explains the distinction from small-size minimization results.

The proof is analytic. For a separate algebra check, run `python3 -IB check.py` with assertions enabled on the [standard-library checker](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/check.py) and compare [its expected output](https://github.com/blakestone-x/math/blob/c9187dae67ee8b1abda4025e6380990226d58c10/Square-Partitions/equal-area-equal-pressure-classification-1888/replay.txt).

**Status.** AI-assisted research draft for mathematical review. The internal checks are neither external peer review nor formal proof verification. No claim of historical priority.

## Build

Use TeX Live with pdfLaTeX, BibTeX, Palatino/Pazo and Courier fonts, and TikZ. The three figures are vector drawings in the source. In a clean directory containing the two source files:

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797120000 FORCE_SOURCE_DATE=1
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape equal.tex
bibtex equal
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape equal.tex
pdflatex -interaction=nonstopmode -halt-on-error -no-shell-escape equal.tex
```

This PDF used pdfTeX 1.40.26. Fonts and package versions can affect line breaks and binary hashes.

