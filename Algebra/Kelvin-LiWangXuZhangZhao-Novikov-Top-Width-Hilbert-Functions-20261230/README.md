# Exact Hilbert functions of top-width Novikov quotients

This extends the recent source [Li–Wang–Xu–Zhang–Zhang–Zhao, arXiv:2612.46331v1](https://arxiv.org/abs/2612.46331v1), which already establishes the range of ordinary GK dimensions of finitely generated Novikov algebras.

## Results

For the source's width-truncated one-generated algebra on one generator, and **every field** and width m≥1:

- The top layer decomposes under right multiplication into graded infinite free rays and singleton summands. In positive characteristic p, torsion occurs exactly when p divides m, with an explicit partition generating function. There is no higher torsion.
- A greedy finite-prefix test characterizes **every** possible Hilbert function of a homogeneous ideal contained in this layer, with an explicit construction realizing every allowed profile.
- For m≥2, exactly all pairs of lower and upper polynomial growth exponents in the interval [m−1,m] are realized, including distinct endpoints and nonintegral pairs.
- Any finitely generated homogeneous relative ideal in this layer leaves cumulative growth of order n^m unchanged for m≥2.

The proof uses a shift derivation, a characteristic-independent kernel calculation, and a degree-by-degree module decomposition. It uses no unproved conjecture and does not classify arbitrary ideals outside the specified top layer or make a finite-presentation claim.

## Verification and attribution

The source's basis, width truncation, and ordinary single-exponent realization are credited, as are Dzhumadil'daev–Löfwall's free Novikov realization and earlier oscillatory growth in other algebra classes by Petrogradsky and Greenfeld–Zelmanov. The result is one pooled source packet, independently reconstructed by two contributors and independently checked by three nonauthor analytical reviewers. External priority and peer review remain provisional.

- [Manuscript PDF](manuscript.pdf)
- [Editable manuscript](manuscript.tex)
- [Verification record](VERIFICATION.md)
- [Finite-field shift rank checker](modular-shift-checker.js)
- [Quotient profile checker](quotient-profile-checker.py)
