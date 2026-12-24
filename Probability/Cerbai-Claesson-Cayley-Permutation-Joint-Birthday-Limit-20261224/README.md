# Random Cayley permutations: joint birthday and multi-scale limit laws

**Status:** independently internally audited theorem; priority provisional; not externally peer reviewed or Lean-verified.

Joint limits for the image size, recurrent vertices and cycle scales of a uniformly random Cayley permutation: recurrent count on √(n/log 2) scale is Rayleigh with all positive moments; the ranked cycle lengths converge in ℓ¹ to Rayleigh times an independent PD(0,1) sequence; fixed cycle counts are independent Poisson and the cycle count satisfies a CLT, jointly with the independent image-size Gaussian fluctuation. The weighted Dobiński representation and compatible image tilt give the joint argument. No weak-component mass result claimed.

**Prior work:** Cerbai–Claesson's exact counts and 1/e derangement theorem, He's forest-bijection answer, Hansen–Jaworski's conditional birthday identity (Section 3 Lemma 1), and classical uniform permutation laws are credited. The ordered-block/Fubini image-size marginal and generating function are classical: the [2011 Ekhad–Zeilberger note](https://sites.math.rutgers.edu/~zeilberg/mamarim/mamarimPDF/osp.pdf) reports the same leading mean and variance and experimental normality; classical quasi-powers of the ordered-block generating function give the marginal Gaussian. No novelty is claimed for the marginal alone or the conditional birthday identity. The joint compatible limit is the distinct candidate.

- [PDF manuscript](paper.pdf) · [Prior-corrected LaTeX source](paper.tex) · [Frozen initial mathematically audited source](frozen-audited.tex)
- [Independent mathematical audits 1](AUDIT-1.md) and [2](AUDIT-2.md)
- [Attribution delta audits 1](DELTA-AUDIT-1.md) and [2](DELTA-AUDIT-2.md) · [prior gate](PRIOR-ART.md)

The PDF layout/attribution source `paper-layout.tex` adds a separate explicit classical marginal credit and geometry settings only. No proof line changed. Compile twice with `pdflatex -jobname=paper paper-layout.tex`; integrity `sha256sum -c SHA256SUMS`. No external acceptance claimed.
