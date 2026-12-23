# Modified Galton–Watson trees: sub-Gaussian width under finite root mean

**Status: independent rediscovery; earlier result by Zixuan He, 3 December 2026.** The original mathematical proof passed independent internal audit; it is not externally peer-reviewed or Lean-certified. The theorem is not claimed as a new solution.

**[Priority correction and exact overlap](ERRATUM.md).** [He, *Sub-Gaussian width with only a finite-mean modified root*, WRS-P002690-v1](https://worldresearchstate.com/research/papers/WRS-P002690/v/1/) ([DOI](https://doi.org/10.5281/zenodo.24801954)), dated 3 December 2026, already establishes the same finite-root-mean sub-Gaussian width and all-positive-moment theorem using a matching forest-queue argument, including an infinite-root-mean counterexample. Give He priority for the result.

Source question: [Berzunza Ojeda and Janson, *The distance profile of rooted and unrooted simply generated trees*](https://doi.org/10.1017/S0963548321000304), Problems 9.3 and 9.4.

For critical ordinary offspring law p with finite nonzero variance and special root law q of finite mean, the conditioned width divided by √n has uniformly sub-Gaussian upper tails. All positive real moments converge to the Brownian-excursion width moments. Thus the root variance assumption is unnecessary. If even the root mean is omitted, a lacunary root law with ordinary offspring 0/2 gives normalized width diverging along a subsequence.

Our independent reconstruction controls negative cyclic intervals jointly with the exact conditioned random walk endpoint, then mixes over the root law. It is retained as a mathematical verification record, not a novelty claim. The ordinary width bound of Addario-Berry–Devroye–Janson and the fixed-component forest collapse from the source are also prior work.

[Historical proof PDF](Modified-Root-Width-SubGaussian.pdf) · [Historical LaTeX](Modified-Root-Width-SubGaussian.tex) · [Original internal mathematical audit](AUDIT.md) · [Priority correction](ERRATUM.md)

The historical proof and audit predate the later prior-art check and retain their original wording to preserve provenance. Read the correction before citing them. Compile the historical source with pdflatex twice to resolve references.
