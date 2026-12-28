# Teo’s even-dimensional spherical-shell heat-kernel conjecture: exact four constants

Two independent mathematical/source audits passed; direct prior screening found no matching full all-even-D evaluation. No device or physical-performance claim. The result concerns the exact spectral regularization in the source.

## 1. Source and prior

L. P. Teo, *Finite temperature Casimir effect on spherical shells in (D+1)-dimensional spacetime and its high temperature limit*, J. Math. Phys. 54 (2013), DOI10.1063/1.4824466, latest and only arXiv:1305.2240v1 https://arxiv.org/abs/1305.2240, direct PDF https://arxiv.org/pdf/1305.2240. The source's Section IV, printed p.13 (PDF index12, lines2171–2173), explicitly conjectures the following heat coefficients for every even spatial D: 0, −1, −1, +1 for scalar Dirichlet (D), scalar Neumann (N), electromagnetic perfectly conducting (PC), and electromagnetic infinitely permeable (IP), respectively, based on D=4,6,8. We prove the full conjecture in the source's D≥3 range, hence every even D≥4 and every radius a>0. Do not extrapolate D=2: the source's vector multiplicity formula has (D−3)! and its zeta decomposition assumes D≥3; the ν=0 mode would need separate handling.

Source Eq.(26) is its already-derived analytic continuation of spectral zeta, and Section IV gives exact heat coefficient formulas. All spectral reduction and Debye asymptotics are PRIOR from the source; our proof evaluates the conjectural coefficient exactly using explicit angular multiplicity polynomials and Hurwitz zeta trivial zeros.

Priority search Dec28 2026: live GitHub blakestone-x/math exact 1305.2240 zero. Direct WRS 13,749 papers, 13,943 versions, exact 1305.2240 and Casimir spherical shell zero; Diderot 330 papers, Casimir zero; Luminary all-papers index 918 lines has three Casimir-aperture/Dirichlet-screen papers, distinct from spherical-shell constant; trureturing current conjectures exact 1305.2240 no matching text; indexed Hexagon/Zenodo/AI Proof Watch exact ID no relevant result. Conventional exact author/source and even-dimensional coefficient searches retrieve source and earlier author's *Casimir effect of the electromagnetic field in D-dimensional spherically symmetric cavities*, arXiv:1003.5986, numerical Tables III–VIII through D=9, including p15 discussion that interior/exterior relation fails at index D. No full all-even evaluation there located. The earlier Teo general-cavity arXiv1304.7557, DOI10.1063/1.4812560, establishes PC/IP correspondence to relative/absolute one-form boundary conditions and cancellation of lower coefficients by opposite normal orientation (Sec. V), not the explicit all-even topological coefficient here. General heat-kernel and zeta-regularization techniques are classical; see also Teo references, Fang–Strohmaier Ann. Henri Poincaré 2022 (DOI10.1007/s00023-021-01119-z), and Dowker arXiv:math/0601334 (different spherical geometry/coexact middle forms). No first generic zeta identity or heat-invariant claim. Provisional priority, not exhaustive.

## 2. Exact reduction using source Section IV

Write spatial D=2m with integer m≥2. Source equations (11),(13)–(15), pp.4–5, give scalar and transverse-electric angular multiplicities

    b_D(l)=(2l+D−2)(l+D−3)!/[(D−2)! l!],
    h_D(l)=l(l+D−2)(2l+D−2)(l+D−4)!/[(D−3)!(l+1)!].

Put ν=l+(D−2)/2=l+m−1. Source p7 expands b_D(l)=Y(ν)=Σ_j y_j ν^j and h_D(l)=X(ν)=Σ_j x_j ν^j, j≤D−2. (For b_D the constant coefficient is zero.) Section IV after Eq.(26) gives

    c_D^D = −(1/2) Σ_j y_j ζ_H(−j;m−1) − odd-index Debye sum,
    c_D^N = +(1/2) Σ_j y_j ζ_H(−j;m) − odd-index Debye sum −1/2,
    c_D^PC= −(1/2) Σ_j (x_j−y_j) ζ_H(−j;m) − odd-index Debye sum,
    c_D^IP= +(1/2) Σ_j (x_j−y_j) ζ_H(−j;m) − odd-index Debye sum.

Here each Debye sum is exactly a sum over i=1,…,floor((D−1)/2) of coefficients y_{2i−1} or x_{2i−1} times finite sums of d_{2i,k},m_{2i,k}(c); see printed pp.10–13. No evaluation of those Debye coefficients is needed for even D because X,Y are even polynomials (proved below). The Neumann exceptional −1/2 must be retained: source Eq.(12) handles the l=0 channel by replacing a Robin term with the Dirichlet Bessel product of order D/2. We use the resulting exact Section IV expression, not a generic all-mode Robin formula. The coefficient indexed D equals ζ(a;0) in their convention, from Eq.(3) and the regularized heat expansion; the high-T coefficient of T log T is −c_D as stated in Eq.(10) and after it.

## 3. Polynomials and regularized sums

From the factorial expressions, with empty products interpreted as1,

    Y(ν)= 2ν²/(2m−2)! · Π_{j=1}^{m−2}(ν²−j²).                  (1)

Indeed (l+D−3)!/l! expands into factors (l+1)…(l+2m−3), corresponding to ν+j for j=2−m,…,m−2. The leading angular factor is 2ν. Thus Y(0)=0, Y(k)=0 for integers 1≤k≤m−2 and Y(m−1)=b_D(0)=1.

For m≥3,
    X(ν)= 2ν²(ν²−(m−1)²)/(2m−3)! · Π_{j=1}^{m−3}(ν²−j²).    (2)

Indeed l(l+D−2)=ν²−(m−1)², angular factor2ν, and (l+D−4)!/(l+1)! expands as (l+2)…(l+2m−4), i.e. factors ν+j, j=3−m,…,m−3. In particular X(0)=0, X(k)=0 for 1≤k≤m−3, X(m−1)=0, and X(m−2)=−1. To verify the latter without approximation, evaluate the polynomial at l=−1, where the original factorial expression is also defined: numerator (−1)(D−3)(D−4)(D−5)! and denominator (D−3)!·0!, giving −1. For the critical m=2 (D=4), the factorial ratio is instead 1/(l+1)=1/ν, cancels the leading ν factor, and the polynomial is

    X(ν)=2(ν²−1),                    Y(ν)=ν².                  (3)

So X(0)=−2 and X(1)=0 in this special dimension. These formulas prove the exact evenness of X,Y in every case, killing all source's odd-index Debye sums.

For any even polynomial P(ν)=Σ_j p_j ν^j with j even, integer M≥1,
    Z(P;M):=Σ_j p_j ζ_H(−j;M)
           =−P(0)/2−Σ_{k=1}^{M−1}P(k).                      (4)
Indeed ζ_H(s;M)=ζ_R(s)−Σ_{k=1}^{M−1}k^{−s} by analytic continuation, ζ_R(0)=−1/2 and ζ_R(−2r)=0 for positive integer r. Thus finite subtraction plus constant coefficient gives (4). This is an exact standard zeta identity, no summation manipulation outside convergent region beyond its meromorphic continuation.

Now (1) immediately gives
    Z(Y;m−1)=0,      Z(Y;m)=−1.
For m≥3 the only nonzero value of X among k=1,…,m−1 is X(m−2)=−1, and X(0)=0, so Z(X;m)=1. For m=2, X(0)=−2, X(1)=0, again Z(X;2)=1. Therefore in all cases Z(X−Y;m)=1−(−1)=2.

Insert these three finite constants into Section IV:
    c_D^D=−1/2·0=0,
    c_D^N=+1/2·(−1)−1/2=−1,
    c_D^PC=−1/2·2=−1,
    c_D^IP=+1/2·2=+1.

This is independent of radius (as expected for a dimensionless constant coefficient), proves the source's entire even-dimensional conjecture, and reproduces its numerical D=4,6,8 table. Its asserted high-temperature expansion thus has exact T log T coefficients (0,+1,+1,−1) respectively, **within the source's already-derived zeta regularization and renormalization**. Dirichlet has no such term, but its T term need not vanish. No assertion about the remaining temperature-order coefficient, Casimir force sign, finite free energy without regularization, or arbitrary geometry in this note.

## 4. Distinct mathematical insight

The seemingly dimension-dependent Debye-polynomial problem requires none of the Debye recursion: all its possible contributions are odd angular indices, absent in even spatial dimension, and the surviving zeta values count precisely missing low angular modes. The exceptional low-degree cases are essential: X has nonzero constant at D=4, and the scalar Neumann zero-angular-mode replacement contributes a separate −1/2. A separate geometric/topological generalization may be possible through full-form heat trace and subtraction of harmonic forms; its scope is not assumed here.

## General smooth-shell coexact topology

[All smooth Euclidean shell finite-enclosure theorem](Smooth-Shell-Coexact-Betti-Constants.md): explicit positive-mode coexact form constants in terms of alternating Betti-number sums for all degrees, with disconnected topology and absolute/relative boundary conditions. In even dimension the scalar and physical vector constants become (0,−b0,−b0,b0−b1) of the interface. Classical inside/outside parity (Bordag et al. 2001 Eq3.65), local heat invariants, Teo’s geometric Hodge framework and Mayer–Vietoris explicitly credited. Two mathematical audits ([prior](Audit-Smooth-Shell-Prior.md), [geometry](Audit-Smooth-Shell-Geometry.md)). Finite enclosing ball spectral differences only; no new parity principle, exterior free-energy limit or physical force claim.

## Kernel-checked all-even-dimensional coefficient calculation

[33 Lean declarations](TeoShell-Lean/README.md) check the literal source angular factorial polynomial identities and all four truncated zeta expression constants for D=2n+4, using actual Mathlib Riemann zeta trivial zeros and integer-shift Hurwitz continuation. Independently rebuilt, 66 standard-only axiom reports, no admissions. Source spectral/heat continuation and topology companion remain audited prose.
