# A 13/25 exponent for rare planar distances

[**Read the 35-page review draft**](rare-13-25.pdf) · [LaTeX](rare-13-25.tex) · [BibTeX](rare-13-25.bib) · [Proof and source ledger](dependencies.md)

Prepared for Blake Stone. AI-assisted mathematical research draft, not externally refereed or formally verified. This paper gives a single proof of [the 13/25 theorem](https://github.com/blakestone-x/math/blob/aa72939d2b7e1405ad697fa7ccb87d7593063d73/Erdos-132-convex-lattice/rare-distance-13-over-25-growth-1842/theorem.md) on [Erdős–Pach #132](https://www.erdosproblems.com/132). No priority claim is made.

## Result

A positive distance is **rare** if at least one and at most $n$ unordered pairs in an $n$-point planar set realize it. Let $K(A)$ count distinct rare distances of $A$. Then

$$
\lim_{n\to\infty}\ \min_{|A|=n}\frac{K(A)}{n^{13/25}}=\infty.
$$

Thus every fixed multiple of $n^{.52}$ is eventually exceeded. This is an asymptotic result, not an evaluated cutoff, a nearly linear bound, or a proof of the two-distance assertion at every finite cardinality.

The proof gives more information when $K(A)\le n/128$: for any growing $J=O(n^{13/25})$, **all** pairs at the $J$ largest distinct distances together number $o(nJ)$. In particular all but $o(J)$ of these lengths are rare. The small-$K$ assumption matters here: a regular polygon has many rare lengths but can contribute nearly $nJ$ pairs.

## How the argument works

Start with the diagram on page 2. If there are too many long pairs, many small triangles and test points give triples of nearby distance ranks. They produce more repeated records than geometry permits:

* For triangles of different shapes, a comparison of conics limits how often the records agree. The argument runs both ways: a fixed test point and local conic can determine the opposing shape.
* For copies of one shape, restrict the test images to a common large set **before** choosing a point shared by many copies. This controls all rotation centers at once and leaves the possible anchors intact.

The [source ledger](dependencies.md) identifies the exact arguments and the [endpoint clarification](https://github.com/blakestone-x/math/blob/d31dd1bfb1a0dadeec251fa5d4510e476ec2c6c1/Erdos-132-convex-lattice/adaptive-pin-rotation-frequency-endpoint-note-1851/erratum.md) incorporated into §13. Appendix A proves the heavy-circle estimate. The manuscript derives its repository-specific steps in place and cites the external mathematical inputs where used.

## Exact arithmetic check

Use Python 3.9 or newer, standard library only, assertions enabled:

```sh
python3 -B verify.py > actual.txt && cmp actual.txt replay.txt
```

[verify.py](verify.py) checks the rational inequalities, including the continuous parameter condition, the margins after eight pins, and the two affine pieces of the final comparison. Its [expected output](replay.txt) includes the largest of the five final excesses, $-101/525000$. The script is not a machine proof of the analytic reductions.

## Rebuild the PDF

Use a current TeX Live installation with pdfLaTeX, BibTeX, Latin Modern, AMS packages, mathtools, microtype, geometry, fancyhdr, booktabs, TikZ and hyperref. Run in this directory:

```sh
export SOURCE_DATE_EPOCH=1797120000 FORCE_SOURCE_DATE=1
pdflatex -halt-on-error rare-13-25.tex
bibtex rare-13-25
pdflatex -halt-on-error rare-13-25.tex
pdflatex -halt-on-error rare-13-25.tex
```

TeX versions and font installations can change the PDF bytes. The arithmetic replay does not depend on TeX.
