# Exact generic spectral-orbit scalar measurement threshold

For any nontrivial compact semialgebraic family X of fixed-trace Hermitian matrices over R, C or H, let D be the dimension of its actual normalized secant directions. Choose independent scalar measurements from any prescribed nonconstant Hermitian spectral orbits, which need not share spectra.

**Exactly D+1 measurements are generically sufficient and necessary:** above D, a uniformly bi-Lipschitz map holds on an open dense full-measure set; at or below D, actual noninjectivity holds on a nonempty open set. The key hyperplane-span lemma uses real Schur–Horn, relative-interior diagonal freedom, and sign/phase averaging. No assertion is made that every exceptional smaller tuple must fail.

For rank-k projectors in F^M, r=min(k,M−k), the exact threshold is ℓ r(2M−2r−1)+r, where ℓ is the real dimension of F. In particular this gives the generic chordal metric resolving threshold when anchors also have rank k.

**Complete fixed-spectrum signal classification:** For a single signal spectral orbit, write s for the number of distinct eigenvalues, p for largest multiplicity, h=max(0,2p−M), and w(j)=j+ℓj(j−1)/2. The generic threshold is zero for s=1; the projector formula above for s=2 with r the smaller multiplicity; and w(M)−w(h)−1 for s≥3. The proof uses the common Hermitian commutant and normalized difference dimension. Wright and Gupta–Hare's older orbital-convolution results, including the underlying multiplicity inequality, are credited explicitly.

This extends the projective setting of [Lv–Lei–Hu](https://arxiv.org/abs/2612.19786) and complements established upper-bound and topology results of [Kech–Wolf](https://arxiv.org/abs/1507.00903) and [Heinosaari–Mazzarella–Wolf](https://arxiv.org/abs/1109.5478). No jointly normalized POVM or orthonormal-basis restriction is claimed. For higher-rank Grassmannians the metric is chordal, not intrinsic geodesic. See manuscript.tex for exact theorems and proofs.

In particular, for any fixed-spectrum Hermitian orbit with the Frobenius distance and anchors in that same orbit, the identical generic threshold follows because all points have the same Frobenius norm. This is a chordal distance statement.

[Complete six-page proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)
