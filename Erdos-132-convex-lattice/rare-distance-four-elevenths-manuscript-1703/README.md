# Rare distances in the plane: a four-elevenths bound

[Review PDF](rare-distances.pdf) · [LaTeX source](rare-distances.tex) · [BibTeX](rare-distances.bib)

Prepared for Blake Stone. AI-assisted mathematical research draft, not externally refereed. The paper consolidates the argument in [research note 1693](https://github.com/blakestone-x/math/blob/509ef516ac49c16ae14a7ad28dbeb656f0c09cda/Erdos-132-convex-lattice/rare-distance-four-elevenths-growth-1693/theorem.md) and the supporting geometry. The exponent is unchanged. It makes no claim of priority, formal verification or an all-size resolution of Erdős–Pach #132.

A positive distance is rare if it occurs on at most $n$ unordered pairs of distinct points. The corollary gives $\Omega(n^{4/11}/(\log(2n))^{67/11})$ rare distances for every planar set of $n$ distinct points. Under the assumption of at most $n/128$ rare distances, the theorem bounds the number of edges in a growing prefix of the longest distances. The constants are not evaluated.

## Reading guide

- §§1–3: theorem, long-edge graph, support lines and local disk packing.
- §§4–5: quadratic comparison, aggregate collision count and four weighted point–circle transfers.
- §§6–7: rectangular motion estimate, trimming and two normalized pins.
- Appendix A: angular comparisons and the heavy-circle mass bound.
- Appendix B: shorter-prefix argument from the earlier cube-root proof, specialized to $J<n^{1/4}$.
- Appendix C: references, pinned research notes and diagnostic script.

## Rebuild

Use a current TeX Live installation including pdfLaTeX, Latin Modern, AMS, mathtools, microtype, TikZ, fancyhdr, booktabs, hyperref and BibTeX. From this directory run:

```sh
pdflatex -halt-on-error rare-distances.tex
bibtex rare-distances
pdflatex -halt-on-error rare-distances.tex
pdflatex -halt-on-error rare-distances.tex
```

The accompanying PDF was compiled with pdfTeX 1.40.26 (TeX Live 2025/dev/Debian), BibTeX 0.99d and a fixed UTC build date of 2026-12-13. Page breaks, metadata or byte hashes may vary by installation.

The [exact diagnostic script](https://github.com/blakestone-x/math/blob/509ef516ac49c16ae14a7ad28dbeb656f0c09cda/Erdos-132-convex-lattice/rare-distance-four-elevenths-growth-1693/verify.py) only checks the examples and exponent arithmetic. Running it with Python 3 and assertions enabled should produce [this output](https://github.com/blakestone-x/math/blob/509ef516ac49c16ae14a7ad28dbeb656f0c09cda/Erdos-132-convex-lattice/rare-distance-four-elevenths-growth-1693/replay.txt). The asymptotic proof does not depend on a computer search.
