# Modified Galton–Watson trees: sub-Gaussian width under finite root mean

**Status:** independently internally audited (PASS); not externally peer-reviewed or Lean-certified. Novelty remains provisional.

Source: [Berzunza Ojeda and Janson, The distance profile of rooted and unrooted simply generated trees](https://doi.org/10.1017/S0963548321000304), Problems 9.3 and 9.4.

Both questions receive full answers. For critical ordinary offspring law p with finite nonzero variance and special root law q of finite mean, the conditioned width divided by √n has uniformly sub-Gaussian upper tails. All positive real moments converge to the Brownian-excursion width moments. Thus the root variance assumption is unnecessary. If even the root mean is omitted, a lacunary root law with ordinary offspring 0/2 gives normalized width diverging along a subsequence.

The new argument controls negative cyclic intervals jointly with the exact conditioned random walk endpoint, then mixes over the root law. The ordinary width bound of Addario-Berry–Devroye–Janson and the fixed-component forest collapse from the source are credited.

[Proof PDF](Modified-Root-Width-SubGaussian.pdf) · [LaTeX](Modified-Root-Width-SubGaussian.tex) · [Internal audit](AUDIT.md)

Compile with pdflatex Modified-Root-Width-SubGaussian.tex, twice to resolve references.

