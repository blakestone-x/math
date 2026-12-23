# Petaluma random knots: all finite-type scaling limits

## Result
Conjecture 5 in Even-Zohar, Hass, Linial and Nowik, *Invariants of Random Knots and Links* (Discrete & Computational Geometry, 2016), asks whether the normalized value of every real finite-type knot invariant converges weakly in the Petaluma model.

This manuscript proves that for each invariant (v) of order at most (m), (v(K_{2n+1})/n^m) has a limiting distribution. It also establishes:
- joint convergence for any finite collection of invariants and convergence of all joint polynomial moments;
- exact polynomial formulas in (n) for unnormalized mixed moments, with degrees bounded by the summed invariant orders;
- a finite even Wiener-chaos representation of each limit (hence every limit is either constant or absolutely continuous);
- nonconstant, absolutely continuous limits for the Casson and order-three invariants, by the previously known limiting variances.

The proof combines two established topological results, trivial-petal deletion and the classical Goussarov–Polyak–Viro Gauss diagram theorem, with a new exact diagonal/independent averaging expansion and a canonical ordered-kernel limit argument. No assumption about extension to virtual knots is required.

## Files
- [Manuscript (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Complementary mathematical audit](COMPLEMENTARY-AUDIT.md)
- [Independent mathematical audit](COLD-AUDIT.md)
- [Literature and priority check](PRIOR-ART.md)
- [SHA-256 manifest](SHA256SUMS)

## Status and limitations
Analytical proof with internal independent mathematical review; not external peer review or Lean formalization. A density is not explicitly evaluated, and positive limiting variance is not asserted for every invariant. The original random variables are discrete and no total variation convergence to a continuous law is claimed. Priority remains provisional; see the dated literature check. The established knot-theoretic ingredients and prior low-order moment formulas are fully credited.

Primary source: [arXiv:1411.3308v3](https://arxiv.org/abs/1411.3308), Conjecture 5; [DOI](https://doi.org/10.1007/s00454-016-9798-y).
