# Independent cold audit: Teo even-dimensional spherical-shell heat constant

**Disposition: mathematical and source-scope PASS** on exact7957B `README.md`. No authorship overlap.

## Direct source

Primary arXiv:1305.2240v1 PDF https://arxiv.org/pdf/1305.2240, journal DOI10.1063/1.4824466. Printed p13 (PDF index12 lines2171–2173) explicitly conjectures all even D values (0,−1,−1,+1) for scalar Dirichlet, scalar Neumann, perfectly conducting EM and infinitely permeable EM, based on numerical D=4,6,8. Section IV exact constant-term formulas directly checked:
- printed p10 PDF index9 lines1655–1675: −(1/2)Σ y_j ζ_H(−j;(D−2)/2) minus sum weighted by y_{2i−1}.
- printed p11 index10 lines1797–1823: +(1/2)Σ y_j ζ_H(−j;D/2), minus odd-index Debye sums, and additional −1/2.
- printed p12 index11 lines1948–1974: −(1/2)Σ (x_j−y_j)ζ_H(−j;D/2), minus odd-index sums.
- printed p13 index12 lines2110–2139: +(1/2)Σ (x_j−y_j)ζ_H(−j;D/2), minus odd-index sums.
These are exactly the frozen formulas and sign convention. Eq(11) printed p4 lines399–400 is b_D(l)=(2l+D−2)(l+D−3)!/((D−2)!l!), Eq(13)–(15) printed p5 lines461–505 gives both EM sectors starting l=1 and h_D(l)=l(l+D−2)(2l+D−2)(l+D−4)!/((D−3)!(l+1)!). Eq(12) p4–5 lines439–461 replaces scalar Neumann l=0 by Dirichlet order D/2. The text around χ(c,ν) at lines436–440 appears to interchange zero/nonzero in prose, but Eq(12) is explicit and Section IV's additional −1/2 is correct; frozen proof uses these direct equations. Eq(10) printed p4 explicitly says T ln T coefficient −ĉ_D; remaining terms are not part of this proof. Scope D≥3 before restricting even D; no D2 claim.

## Independent polynomial reconstruction

Set D=2m≥4, ν=l+m−1. In b_D factorial ratio from l+1 to l+2m−3, ν shifts run from 2−m to m−2, i.e. symmetric around zero with central ν. Multiplying by (2l+D−2)=2ν gives Y(ν)=2ν²/(2m−2)! ×∏_{j=1}^{m−2}(ν²−j²). Thus it is even, vanishes at integer 0,…,m−2, and Y(m−1)=b_D(0)=1. (For m=2, Y=ν², same conclusion.)

For h_D, l(l+D−2)=ν²−(m−1)². For m≥3 the factorial ratio (l+2)…(l+2m−4) corresponds ν shifts 3−m,…,m−3, again central ν plus symmetric pairs. Multiplying 2ν gives X(ν)=2ν²(ν²−(m−1)²)/(2m−3)! ×∏_{j=1}^{m−3}(ν²−j²). It is even, zeros at 0,…,m−3 and m−1. Evaluate remaining point ν=m−2 (l=−1): h_D(−1)=[−(D−3)(D−4)(D−5)!]/[(D−3)!·0!]=−1 (all factorials legitimate D≥6). In m=2, original ratio l!/(l+1)!=1/(l+1)=1/ν; multiplication by angular 2ν cancels it and X(ν)=2(ν²−1). Here X(0)=−2 and X(1)=0. Thus evenness also holds in low dimension, but X(0) cannot be omitted. All odd-index x,y coefficients vanish and therefore no Debye term of Section IV survives. This avoids relying on the source's slightly stronger parity statement at lines2168–2169 (it says nonzero iff same parity, which should only be needed in the implication different parity ⇒ zero).

For any even polynomial P and integer M≥1, independently derive Z(P;M)=Σ p_j ζ_H(−j;M)=−P(0)/2−Σ_{1≤k<M}P(k) by Hurwitz–Riemann finite subtraction and trivial ζ_R(−2j)=0 (j≥1), ζ_R(0)=−1/2. Hence Z(Y;m−1)=0, Z(Y;m)=−1. For X and m≥3, the finite sum through m−1 is exactly −1 and constant zero, so Z(X;m)=1. For m=2, finite X(1)=0 and constant −2 yields same 1. Thus Z(X−Y;m)=2, and insertion into the checked formulas gives exactly (0,−1,−1,+1), including Neumann's separate −1/2. T ln T coefficients reverse signs by source Eq10. Radius absent in these constant terms.

## Prior and scope

This is a source-derived analytic evaluation of its explicit formulas, not a rederivation of spectral zeta or proofs of Debye asymptotic continuation. Author's direct WRS, Diderot, related Teo papers and indexed registries were recorded; I rechecked primary source wording. No new claim for arbitrary geometry, general heat coefficient, sign of force, absence of T term for Dirichlet, or nonregularized free energy. No physical claim. No mandatory mathematical edits.
