# Finite-delay Brownian filters: exact full-path, semimartingale and Markov classification

For arbitrary finite distinct nonnegative real delays with largest active lag L>0 and nonzero signed coefficients, define increment variance v=Σc², coefficient sum C=Σc and grouped autocorrelations a(d)=Σ_{ℓ_j−ℓ_i=d} c_i c_j. Let d* be the earliest positive d with a(d) nonzero (infinity if absent).

- Two full path laws on a positive finite horizon [0,T] are mutually absolutely continuous exactly when v and all a(d) for 0<d<T agree; otherwise mutually singular.
- A filter is a semimartingale in its own usually augmented natural filtration exactly when T≤d*, with bracket vt on that horizon.
- It is Markov exactly when T≤d* and C²=v.

The cutoff uses the first **nonzero grouped autocorrelation**, so exact cancellations and equality at the horizon are handled. The negative cases are detected by deterministic dyadic lagged cross-variation, or failure of the Gaussian Markov covariance identity. These results complement [joint finite-level-set equivalence for arbitrary real-delay filters](https://github.com/blakestone-x/math/tree/86569c38341ed76fb31a12e35387275a430d45de/Probability/Brownian-Finite-Real-Delay-Filters-Joint-Level-Set-Equivalence-0806), where even globally singular path laws have the same finite level-set measure classes.

Existing Gaussian moving-average and Gaussian semimartingale theories are explicitly credited. This is a structural finite-filter classification, not a new named conjecture solution. Two independent exact internal audits passed; external review and priority confirmation remain outstanding.

- [Proof PDF](paper.pdf)
- [TeX source](paper.tex)
- [Audit](AUDIT.md)
- [Complementary audit](AUDIT-COMPLEMENT.md)
- [Prior art](PRIOR-ART.md)
