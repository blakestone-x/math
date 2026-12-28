# Addendum: exact negative-type semimetric cardinal extremum; sharper metric bound

Dependent on the separately audited [sharp half-cardinality theorem](Sharp-Half-Cardinality.md). Two independent mathematical audits and an additional check passed; external review/priority provisional. Same-program extension, not separate named source solve. As noted in Gomi–Tsuji arXiv2608.15720v2 §1, a semimetric here means positive symmetric distances off diagonal and zero diagonal, without triangle inequality. Ordinary magnitude bound n for this class already prior; present result only for small-scale limit.

## Exact semimetric supremum

For every n≥2 the maximum of small-scale limit L over n-point negative-type semimetrics is exactly n/2; for n=1 it is1. Upper proved in parent. For n=2 ordinary pair gives L=1. For n≥3 take r=n−2 and the regular simplex of r+1 unit vectors x_i in R^r centered at zero (Σx_i=0; Σx_ix_i^T=(r+1)I/r), plus zero itself. Define d squared Euclidean distances; distinct, symmetric positive off-diagonal, CND, generally violates triangle (outer distance²=2(r+1)/r>2 times unit center distance²). The affine evaluation subspace V1 has dimension r+1=n−1, and the mass-zero affine-annihilating vector w with outer entries1/(r+1) and center entry−1 spans its one-dimensional orthogonal complement. Its quadratic moment T=Σw_i x_i x_i^T=I/r nonzero, so V2=R^n and K=2. Exact grade parent gives L=1+(1/2)||Proj_{span T} I||_HS²=1+r/2=n/2. Alternatively, use 2×2 symmetry block with p=r+1 outer distances 2p/(p−1), cross1, singleton center. A_t=[1+(p−1)e^{−2pt/(p−1)}]/p =1−2t+2p/(p−1)t²+O(t³), B_t=1, C_t=e^−t. Then μ=(A+B−2C)/(AB−C²); denominator coefficient 2/(p−1), numerator coefficient (p+1)/(p−1), ratio (p+1)/2=n/2. This is fully explicit actual maximum in semimetric class, not honest metrics. Roff–Yoshinaga join technique credited.

## Sharper upper for honest metrics

For n≥3, any metric of negative type satisfies L≤(n−1)/2. If K=1 the limit1 and bound obvious; if K≥3 parent weighted bound ≤(n+1−ceil(K/2))/2≤(n−1)/2. Remains K=2. Exact grade formula gives
 L=1+(1/2)||Proj_M I_r||_HS²,
 M={Σ_i w_i x_i x_i^T : w∈H2},
where H2=V1⊥ since K2. To prove ||Proj_M I_r||²≤n−3, consider any nonzero w∈H2; its positive and negative support P,N each have at least two points. Indeed w annihilates affine coordinates and constants so group-normalized means coincide. If P singleton, its point is convex combination of other distinct sites (and similarly for N), impossible because squared distances obey triangle, equivalent every angle at any site being nonobtuse: take dot product of purported zero convex weighted sum of rays from that site with a ray having positive coefficient. All terms nonnegative, its own strictly positive. Thus every site extreme.

Let common total positive/negative mass a>0 and common barycenter c. For T=Σ w_i x_i x_i^T∈M, expand about c by zero affine sums:
 T = A−B,
 A=Σ_{i∈P}w_i (x_i−c)(x_i−c)^T,
 B=Σ_{i∈N}(−w_i)(x_i−c)(x_i−c)^T.
Both PSD of ranks at most |P|−1 and |N|−1, respectively, since their centered vectors have nontrivial weighted dependence. Positive inertia of T at most rank A (otherwise positive subspace intersects ker A); negative inertia at most rank B. Since each support has at least two, both ranks are at most n−3. If tr T≥0, then tr T≤sum positive eigenvalues≤sqrt(n−3)||T||_HS; if tr T<0 apply to −T. Hence |<I,T>|≤sqrt(n−3)||T||_HS for all T in M, proving projection bound. L≤1+(n−3)/2=(n−1)/2. This sharpened honest-metric bound still not matched exactly in finite n, and no claim of finite maximizer or optimal lower additive constant. Main sharp leading coefficient1/2 unaffected. Source Gomi/Asao prior credit as in parent.


[Audit 1](Audit-Semimetric-Energy.md) · [Audit 2](Audit-Semimetric-Prior.md) · [Additional audit](Audit-Semimetric-Root.md).