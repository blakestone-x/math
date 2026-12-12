# A necessary quadratic response to thermal S near c=1

**Conditional rigidity, not an unconditional gap theorem.** A regular
first-order deformation of the long spectrum at the equal radius-1 /
radius-2 mixture cannot satisfy thermal modular invariance if all
dimension velocities grow subquadratically. The precise obstruction is
a signed thermal mean with coefficient 4π². Velocities here are
derivatives in **a=(c−1)/24**, never in inverse temperature.

## 1. Hypotheses and claim

For y>0 write

    V(y)=(1−exp(−2πy))²,
    P_a(y)=Σ_nonvac w exp(−2πyΔ),
    H_a(y)=exp(4πay)[V(y)+P_a(y)].

This is the eta-stripped ordinary vacuum plus long-character spectrum at
τ=iy; the four signed vacuum terms are kept together as V. See
[Benjamin et al., (4)–(12)](https://arxiv.org/html/2611.07011v1).
Take any sequence a→0 through positive values with absolute thermal
convergence and exact S,

    H_a(y)=y⁻¹ H_a(1/y)       for every y>0.

No spin or parity input is used in the argument. Set

    C_R(y)=Σ_{m,n∈ℤ} exp(−πy(m²/R²+n²R²)),
    F(y)=[C_1(y)+C_2(y)]/2,      F(y)−V(y)=Σ_j w_j exp(−2πy d_j).

The last expression is a sum with w_j>0 and d_j>0; equal dimensions
may be split into labels, finitely many in each bounded range.
Indeed nonzero lattice vectors pair under negation, the origin is
removed, two units at dimension 1 are added and one unit at 2 is
removed (radius 1 alone supplies two units at 2 after averaging).
Thus d_j≥1/8. We count Fock terms after removing the ordinary vacuum,
not irreducible c=1 Virasoro multiplicities. By one-dimensional
Gaussian Poisson summation in each index C_R(y)=y⁻¹ C_R(1/y).

Let U_a be any thermal reference with U_a(y)=y⁻¹ U_a(1/y) and
U_a(y)→F(y) pointwise. It may simply equal F. It can also be a moving
combination of circle sums: changing radii or normalized mixture
weights leaves the homogeneous S equation intact. The reference
need not be differentiable.

**Response hypothesis.** At each fixed y>0 assume

    [P_a(y)−(U_a(y)−V(y))]/a  →  A(y) − 2πy X(y),               (1)
    A(y)=Σ_j α_j exp(−2πy d_j),     X(y)=Σ_j w_j ξ_j exp(−2πy d_j).

The coefficients and velocities are real, and both series are absolutely
convergent at every y>0. Assume
|α_j|≤C w_j (1+d_j)^r for some common C and 0≤r<1. In a matched
fixed-multiplicity deformation α_j=0; ξ_j is the dimension slope
relative to the reference. More generally (1) specifies the
required first-order expansion, not just pointwise velocities of
individual low states.

**Conclusion.** As s decreases to zero,

    Σ_j w_j (−ξ_j) exp(−2πs d_j)  ∼  2 s⁻³,                    (2)

    [Σ_j w_j (−ξ_j) exp(−2πs d_j)] /
    [Σ_j w_j d_j² exp(−2πs d_j)]  →  4π².                      (3)

In particular limsup as d_j→∞ of (−ξ_j)/d_j² is at least 4π².
Thus (1) is impossible with |ξ_j|≤C′(1+d_j)^p uniformly over
labels for any fixed p<2, or even with ξ_j=o(d_j²).
The statement does not imply that quadratic slopes suffice.

## 2. Proof

Subtract U_a from H_a, divide by a and pass to the limit at fixed
y and 1/y. The only derivative of the explicit central shift gives
4πy F(y), so

    D(y)=4πy F(y)+A(y)−2πy X(y),       D(y)=y⁻¹ D(1/y).

As y→∞, F(y)=1+O(exp(−κy)) and A(y),X(y)=O(exp(−κy)) for some
κ>0, by the positive minimum d_j and absolute convergence at y=1.
It follows that s²D(s)→4π as s↓0. Also F(s)∼1/s, and

    |A(s)| ≤ C_r s^(−r) [F(s/2)−V(s/2)] = O(s^(−1−r)),

since (1+d)^r exp(−πs d)≤const_r s^(−r) for 0<s≤1, d≥0.
Multiplying D(s) by s² therefore gives (2) with the indicated sign.

For the denominator differentiate **in s only here**, at positive s:

    Σ_j w_j d_j² exp(−2πs d_j) = [∂²_s F(s)−∂²_s V(s)]/(4π²).

All differentiations converge locally uniformly by Gaussian decay.
For y≥1 the first two derivatives of F(y) and F(y)−1 itself are
exponentially small, by summability of polynomial Gaussian moments.
Differentiating F(s)=s⁻¹ F(1/s) twice then gives
∂²_s F(s)=2s⁻³+O(s⁻⁵ exp(−κ/s)); ∂²_s V(s) stays bounded.
This proves (3). Contributions from any bounded set of d_j become
negligible after division, so an eventual strict upper bound below
4π² for (−ξ_j)/d_j² would contradict (3).

## 3. What regularity is needed?

For example, take U_a=F and a common labeling of the long terms
w_j(a), Δ_j(a) with w_j(0)=w_j and Δ_j(0)=d_j. Suppose their
difference quotients in a tend to α_j and ξ_j and, uniformly in
small a and **all** labels, satisfy

    |w_j(a)−w_j|/a ≤ C w_j (1+d_j)^r,
    |Δ_j(a)−d_j|/a ≤ C (1+d_j)^P,      Δ_j(a)≥c₀ d_j−C,

where c₀>0 and P is finite and nonnegative. For fixed y, separate
the coefficient change times the new exponential and the exponential
change times w_j. The mean value theorem gives a summable majorant
C_y w_j(1+d_j)^(P+r) exp(−2πy min(1,c₀)d_j).
Thus (1) follows by dominated convergence. Two such expansions with
the same limiting labels may also be subtracted. In particular a
finite set of exceptional dimension motions and ordinary smooth
radius changes with positive weights on a fixed finite list of circle
sums have at most linear dimension velocities: for fixed radius R,

    |∂_R (m²/R²+n²R²)/2| ≤ (2/R)·(m²/R²+n²R²)/2.

Smooth changes of circle coefficients with positive limiting weights
give bounded relative coefficient slopes. A common motion of the spectrum and reference, even if not
differentiable, cancels in their difference in (1).
None of these regular effects can supply (2).

No derivative interchange is asserted for an arbitrary admissible
sequence. Statewise convergence at fixed energy, or even separate
differentiability of each label without a thermal bound on the
difference quotients, need not imply (1): high-energy terms may
contribute to the limit. The order of limits here is first a→0 at
each fixed temperature, then s↓0. The argument assumes no physical
classification of c=1 theories or formal spectra.
