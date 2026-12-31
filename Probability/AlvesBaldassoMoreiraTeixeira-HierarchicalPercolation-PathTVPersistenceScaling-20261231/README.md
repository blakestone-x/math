# Critical hierarchical Boolean dynamics: path scaling and persistence

**Result.** The full compact-time crossing process converges in total variation, with error \(O(\zeta^{-k})\), for every finite monotone Boolean seed at an interior critical fixed point with derivative \(\zeta>1\). This answers the first clause of Alves–Baldasso–Moreira–Teixeira's Open Problem 7 in [Percolation on hierarchical lattices](https://arxiv.org/abs/2606.11503), including the diamond example in [Physics Commons PC-91627](https://github.com/OpenRSI-Foundation/physics-commons/issues/15868).

The main mechanism is an exact renormalization on signed measures of whole càdlàg paths, not merely a two-point covariance calculation. Its derivative at the constant-path law is \(\zeta\) times the identity. The result gives the continuous persistence probability, exact expected switching intensity, a second factorial moment bound, and an exponential-mixture representation of persistence.

The pairwise covariance decays with exponent \(\alpha=-\log(\sum_i a_i^2)/\log\zeta\), approximately 1.27056 for the diamond. Persistence lies between \(p e^{-(1-p)T}\) and \(C(\log(2+T)/(1+T))^\alpha\); the upper bound uses the existing Hammond–Mossel–Pete exit-time inequality. The matching large-time asymptotic (the second clause of the source problem) is not claimed.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Technical audit and literature record](VERIFICATION.md)
