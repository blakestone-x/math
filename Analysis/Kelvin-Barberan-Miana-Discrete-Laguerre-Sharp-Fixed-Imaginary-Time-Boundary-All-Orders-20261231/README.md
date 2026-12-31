# Sharp fixed-imaginary-time growth for generalized discrete Laguerre semigroups

For every real order α>−1, write d=α+1 and w_n=(d)_n/n!. At fixed nonzero imaginary time t, the generalized discrete Laguerre semigroup satisfies

    ||W_d(r+it)||_{ℓ^p(w)→ℓ^p(w)} ≍ r^{−|1/p−1/2|},   r↓0,

uniformly for t in compact subsets of R\{0}, for every 1≤p≤∞. The Hilbert-space norm is exactly one. The same-space boundary operator is unbounded for p≠2. The ordinary d=1 result also holds on c0.

The proof tracks the damping in Barberán–Miana's Fourier row estimate and gives a matching lower bound by angular localization, stationary phase and polynomial-weight convolution.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Scope and prior.** [Barberán–Miana arXiv:2612.48219v1](https://arxiv.org/abs/2612.48219), Proposition 3.2(ii), Theorem 3.7, Proposition 3.8 and Remark 3.9 supply the exact kernel and interior method. The separate [Gaussian Weyl ray theorem](https://github.com/blakestone-x/math/tree/d0f5ff4925312d43eafed1ad309c45616a6a70d3/Analysis/BarberanMiana-DiscreteLaguerre-SharpComplexTimeWeylBounds-20261231) already solves the unshifted sector conjecture, with sharp endpoint ray suprema; the present estimate is local at fixed t, so these results are distinct. Classical Blaschke-power and Beurling–Helson estimates are credited, including the ordinary imaginary-time unboundedness transfer. No new global ray classification, exact prefactor or uniformity as t→0 or infinity is claimed. Two independent internal mathematical reviews passed; not externally refereed or Lean-formalized.
