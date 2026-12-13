# Beyond a square root for rare planar distances

[**Read the 32-page review draft**](beyond-square-root.pdf) · [LaTeX](beyond-square-root.tex) · [BibTeX](beyond-square-root.bib) · [Source ledger](dependencies.md)

Prepared for Blake Stone. AI-assisted mathematical research draft, not externally refereed or formally verified. This is a unified exposition of [the asymptotic result](https://github.com/blakestone-x/math/blob/daa24ebd1e340753989a090b33abc62c51cdf629/Erdos-132-convex-lattice/rare-distance-beyond-square-root-growth-1789/theorem.md), not a claim to settle every finite cardinality of [Erdős–Pach #132](https://www.erdosproblems.com/132). No priority claim is made.

## Result

For a set $A$ of $n$ distinct planar points, let $K(A)$ count positive distances realized by at least one and at most $n$ **unordered** pairs. Equality at the threshold counts as rare. Write $F_J$ for the graph on $A$ consisting of **all** pairs at its $J$ largest distinct distances.

* Along every sequence with $n\to\infty$, $K(A)\le n/128$, $J\to\infty$ and $J=O(n^{10001/20000})$, one has $e(F_J)=o(nJ)$. In particular all but $o(J)$ distances in that prefix are rare.
* Unconditionally, $\min_{|A|=n} K(A)/n^{10001/20000}\to\infty$. This is a growth theorem without an evaluated onset. Its exponent exceeds $1/2$ by $1/20000$.

The first claim would fail without some restriction on the configuration: the long-distance graph of a regular polygon can have nearly $nJ$ edges, although all its distances are rare.

## How to review the proof

Start with the diagram on p. 2. The proof first bounds the multiplicity of translations and obtains short rank windows. It then estimates how many normalized copies can have small union and how different shapes can have the same distance records. The ordinary estimate is used **before** deleting exceptional anchors. This gives the local circle cap needed for the rotation estimate. The stronger bound then rules out the linear, conic and remaining sparse cases. No main-pool tests are removed with the exceptional anchors.

The [1789 source packet](https://github.com/blakestone-x/math/blob/daa24ebd1e340753989a090b33abc62c51cdf629/Erdos-132-convex-lattice/rare-distance-beyond-square-root-growth-1789/dependencies.md) is unchanged. The draft makes the following changes explicit:

1. Section 3 pads the **bound** on the violation degree to $B=\max(B_0,\lceil n^{2/5}\rceil)$ before constructing any groups. The longer gaps retain the required slope property. This treats short growing prefixes without appealing to a weaker exponent theorem.
2. Appendix A proves the [heavy-circle theorem](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) and supplies a uniform upper circle cutoff $n^{.751}$ without deleting circles from the eligible sites. Section 7 and the script here use the revised endpoint in both high rows. Only the last expression in (S2) and the third in each of (S3) and (S4) rise by $.001$ there.
3. Lemma 8 isolates the equal-center obstruction at the first stage, without imposing later multiplicity bounds on the first stage. The ordinary and clean-anchor arguments share this lemma. The local conic selection proof uses the fixed values $\theta=.27$ and $\varepsilon_0=1/50000$ rather than a variable tradeoff.

The [source ledger](dependencies.md) pins component files and their SHA-256 digests. The paper derives the internal geometric steps in place; cited mathematical theorems, including the incidence and distinct-distance bounds, remain external inputs.

## Reproduce the exact ledger

Python 3.9 or newer, standard library only, assertions enabled:

```sh
python3 -B verify.py > actual.txt && cmp actual.txt replay.txt
```

[verify.py](verify.py) uses exact rational arithmetic for both $\alpha=1/2$ and $\alpha=10001/20000$ and also checks finite examples of the equal-center count. At the latter exponent the final sparse comparison gives $-191/3500000$ and the clean pin exceeds the dangerous-center threshold by $17/560000$. See [replay.txt](replay.txt). The script is a check of arithmetic and finite examples, not a machine proof of the analytic reductions. Appendix A has a [separate diagnostic](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/verify.py) and [expected output](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/replay.txt).

## Rebuild the PDF

Use a current TeX Live installation with pdfLaTeX, BibTeX, Latin Modern, AMS packages, mathtools, microtype, geometry, fancyhdr, booktabs, TikZ and hyperref. Run in this directory:

```sh
export SOURCE_DATE_EPOCH=1797120000 FORCE_SOURCE_DATE=1
pdflatex -halt-on-error beyond-square-root.tex
bibtex beyond-square-root
pdflatex -halt-on-error beyond-square-root.tex
pdflatex -halt-on-error beyond-square-root.tex
```

TeX versions and font installations can change the PDF bytes. The exact arithmetic replay does not depend on TeX.
