# The shortest and second-largest distances: a sharp 9/7 limit

[**Read the 10-page manuscript**](nine-sevenths.pdf) · [LaTeX](nine-sevenths.tex) · [BibTeX](nine-sevenths.bib) · [Proof and verification ledger](dependencies.md)

For $n$ distinct points in the plane, let $M$ count unordered pairs at the shortest distance and $N$ those at the second-largest **distinct** distance. How large can both counts be at once?

$$
\sup_{|X|=n}\min\{M(X),N(X)\}=\frac{9n}{7}+O(\sqrt n).
$$

Thus the limit asked about in [Clemen, Dumitrescu and Liu, Problem 1.6](https://link.springer.com/content/pdf/10.1007/s10474-025-01562-y.pdf#page=3) exists and equals $9/7$. Their question asks only for the limsup. The paper combines two arguments:

- [Lower bound](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md), page 2: the closest pairs of two staggered even rings run between the rings. Match their distance with a triangular lattice patch. For every $n\ge10{,}000$ the smaller count is at least $9n/7-(3/7)\sqrt{12n/7}-18$.
- [Upper bound](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/theorem.md), pages 3–9: the number of shortest edges near the boundary depends on how close $N$ is to its own upper bound. A [count of diameter leaves and unit contacts](https://github.com/blakestone-x/math/blob/beb10345e2bea3f4c099ffd5d5621a1a2ea37be8/Erdos-132-convex-lattice/joint-shortest-second-longest-multiplicities-1872/leaf-charge.md) gives $4N+3M\le9n+O(\sqrt n)$. Figure 1 on page 3 illustrates the two key restrictions.

This resolves the asymptotic question for **these two ranks**. It neither gives the exact finite optimum nor settles [the Erdős–Pach question](https://ems.press/content/serial-article-files/53597#page=65) about finding two rare distances. Prepared for Blake Stone as an AI-assisted research draft. Internal checks are not external peer review or formal verification. No priority claim is made.

## Reproduce the diagnostics

Use Python 3.10 or newer, standard library only, assertions enabled. The four scripts are unchanged copies of the two source packets’ checks, listed in the [ledger](dependencies.md).

```sh
set -e
for check in lower upper cross exact; do
  python3 -B "$check.py"
done > actual.txt
cmp actual.txt replay.txt
```

The [expected output](replay.txt) tests finite calculations and combinatorial models. The geometric proof does not rely on the range of any computation.

## Rebuild the paper

Use TeX Live with pdfLaTeX, BibTeX, Latin Modern, AMS packages, mathtools, microtype, geometry, fancyhdr, booktabs, TikZ and hyperref:

```sh
export TZ=UTC SOURCE_DATE_EPOCH=1797120000 FORCE_SOURCE_DATE=1
pdflatex -halt-on-error nine-sevenths.tex
bibtex nine-sevenths
pdflatex -halt-on-error nine-sevenths.tex
pdflatex -halt-on-error nine-sevenths.tex
```

TeX distributions and installed fonts can affect PDF bytes, not the arithmetic replay.
