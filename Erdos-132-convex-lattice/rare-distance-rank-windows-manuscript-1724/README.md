# Ordered rank windows and rare planar distances

[Review PDF](rank-windows.pdf) · [LaTeX source](rank-windows.tex) · [BibTeX](rank-windows.bib)

Prepared for Blake Stone. AI-assisted research draft, not externally refereed. This ten-page supplement to [Rare distances in the plane: a four-elevenths bound](https://github.com/blakestone-x/math/blob/72a3160bdb5df309852572fcdd87641ee2887550/Erdos-132-convex-lattice/rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf) uses that paper's notation and lemmas, cited with the prefix RD. It consolidates the [all-placements argument](https://github.com/blakestone-x/math/blob/25a032f980ad472785ce8746d0b45dd72757248c/Erdos-132-convex-lattice/rare-distance-forty-one-over-102-growth-1712/theorem.md) and [ordered rank windows](https://github.com/blakestone-x/math/blob/8a22e4363e61d64a7296a9518e8d7a8d66113a52/Erdos-132-convex-lattice/rare-distance-three-sevenths-growth-1717/theorem.md) at the latter note's exponent. No additional gain, priority, formal verification or all-size resolution of Erdős–Pach #132 is claimed.

For a set $A$ of $n$ distinct planar points, let $K(A)$ count the positive distances occurring on at least one and at most $n$ unordered pairs. Write $f(n)=n^{317/734}/(\log(2n))^8$. The minimum of $K(A)/f(n)$ tends to infinity. In particular, $K(A)=\Omega(n^{3/7})$. The theorem bounds the number of pairs at the $J$ largest distinct distances when $K(A)\le n/128$, $J\to\infty$ and $J=O(f(n))$. Constants and onset are not evaluated.

## Reading guide

- §§1–3: theorem, local placements, common shape and the circumcenter sign.
- §§4–5: telescoping on a line and the three-point estimate in short rank windows.
- §6: concentration on circles about one center, using the four-dimensional family of record ellipses.
- §§7–8: three pins, trimming, motions with repeated owners and the final exponents.
- §9: pinned research notes, exact diagnostics and references.

## Rebuild

Use a current TeX Live installation including pdfLaTeX, Latin Modern, AMS, mathtools, microtype, TikZ, fancyhdr, booktabs, hyperref and BibTeX. From this directory run:

```sh
pdflatex -halt-on-error rank-windows.tex
bibtex rank-windows
pdflatex -halt-on-error rank-windows.tex
pdflatex -halt-on-error rank-windows.tex
```

The accompanying PDF was compiled with pdfTeX 1.40.26 (TeX Live 2025/dev/Debian), BibTeX 0.99d and a fixed UTC build date of 2026-12-13. Page breaks, metadata and byte hashes may vary by installation.

The Python 3 diagnostic scripts for [placements](https://github.com/blakestone-x/math/blob/25a032f980ad472785ce8746d0b45dd72757248c/Erdos-132-convex-lattice/rare-distance-forty-one-over-102-growth-1712/verify.py) and [rank windows](https://github.com/blakestone-x/math/blob/8a22e4363e61d64a7296a9518e8d7a8d66113a52/Erdos-132-convex-lattice/rare-distance-three-sevenths-growth-1717/verify.py) use assertions and exact arithmetic. Expected outputs: [placements](https://github.com/blakestone-x/math/blob/25a032f980ad472785ce8746d0b45dd72757248c/Erdos-132-convex-lattice/rare-distance-forty-one-over-102-growth-1712/replay.txt), [rank windows](https://github.com/blakestone-x/math/blob/8a22e4363e61d64a7296a9518e8d7a8d66113a52/Erdos-132-convex-lattice/rare-distance-three-sevenths-growth-1717/replay.txt). The proof is not an extrapolation from finite checks.
