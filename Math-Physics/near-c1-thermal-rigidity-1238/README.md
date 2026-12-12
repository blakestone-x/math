# An all-scale count excess forced by exact thermal S

A non-asymptotic necessary condition near c=1. **No assumed gap,
integrality, parity, differentiability or statewise matching is used.**
This detects an excess of long-primary weight below some energy, not
a cluster at a prescribed spin or dimension.

## 1. Statement

Let a=(c−1)/24, 0<a≤10⁻¹⁰⁰, N=log₁₀(1/a). For y>0 define

    V(y)=(1−exp(−2πy))²,
    P_a(y)=∫ exp(−2πyΔ) dμ_a(Δ),     F_a(y)=V(y)+P_a(y),

where μ_a is a nonnegative measure on positive dimensions with finite
thermal integral for every y>0. For torus spectra this counts the
nonvacuum long terms with their coefficients, over all spins. Use
the ordinary vacuum and assume the exact thermal S equation

    F_a(y)=y⁻¹ exp(4πa(1/y−y)) F_a(1/y).                        (1)

Indeed exp(4πay) F_a(y) is the eta-stripped sum at τ=iy; see
[Benjamin et al., (4)–(12)](https://arxiv.org/html/2611.07011v1)
for the character conventions.

Choose **any finite convex combination** of circles with radii in
[1,3]:

    U(y)=Σ_i λ_i Σ_{m,n∈ℤ} exp(−πy(m²/R_i²+n²R_i²)),
    λ_i≥0,     Σ_i λ_i=1,      1≤R_i≤3.

Let μ₀ count the terms of U−V by dimension. More explicitly start
with the mixed weights at Δ=(m²/R_i²+n²R_i²)/2, remove the origin,
add two units at Δ=1 and subtract one unit at Δ=2. Require μ₀≥0
after grouping by dimension. This includes the equal mixture of
radius 1 with any R in [1,3], since the radius-1 summand alone
then supplies two units at Δ=2. These are reference **Fock** counts
after vacuum removal, not irreducible c=1 Virasoro counts. We need
no assumption that the reference is a physical CFT.

Write A_a(x)=μ_a((0,x]) and A₀(x)=μ₀((0,x]). Then for **every**

    100a ≤ s ≤ 1/(10N)

and every reference as above (even chosen separately for a and s),
there exists some 0<x≤N/s such that

    A_a(x) > A₀((1+a/s)x + a/s²).                              (2)

Thus at s=1/(10N) there is a strict excess by x≤10N² even allowing
the reference an extra 10Na·x+100N²a. At s=100a the enlargement
is x/100+1/(10000a), with x≤N/(100a). The witnessing x may change
with the scale and reference. If both counts are integral the excess
is at least one. In particular, a matching of all actual terms through
N/s into reference terms of equal available mass, with reference
dimensions never above (1+a/s)Δ+a/s², is impossible.

## 2. A truncated lower bound from positivity

Set u=a/s and E=N/s. We have

    10Na ≤ u ≤ 1/100,      s≤1/1000,
    exp(−πN) ≤ a ≤ u/1000.

The scale interval is nonempty since 1000N·10^(−N)≤1 for N≥100.
From (1), positivity and V(1/s)≥1−2 exp(−2π/s),

    s F_a(s) ≥ (1+4πu(1−s²)) (1−2 exp(−2π/s))
             ≥ (1+11u)(1−2u/1000).                             (3)

To control the upper tail, do **not** assume a uniform upper bound
on the number of light states. Rather, (1) gives

    F_a(s/2)/F_a(s)
        = 2 exp(4πu(1+s²/2)) F_a(2/s)/F_a(1/s) ≤ 4.             (4)

Indeed P_a(2/s)≤P_a(1/s), V(2/s)≤1 and 0<V(1/s)≤1, whence
the last F ratio is at most 1/V(1/s)≤4/3. The exponent is <1/4,
so its exponential is ≤4/3 by exp(z)≤1/(1−z) for 0≤z<1.
This relative bound works even when the positive thermal sum is
very large.

For Δ>E extract exp(−πsE) from the integrand before bounding by
P_a(s/2). Hence, using (3) and (4),

    T := V(s) + ∫_{(0,E]} exp(−2πsΔ) dμ_a(Δ)
       ≥ (1−4 exp(−πN)) F_a(s)
       ≥ (1−4u/1000)(1+11u)(1−2u/1000)/s
       ≥ (1+10u)/s.                                           (5)

## 3. What failure of (2) would imply

Suppose A_a(x)≤A₀((1+u)x+v) through E, with v=a/s².
For the measure μ_a restricted to (0,E] its cumulative count is
A_a(min(x,E)). By monotonicity of A₀ the same bound therefore holds
for that restricted count for all x≥0. Integrate against
2πs exp(−2πsx) dx for x≥0. Nonnegative integration in either order
(or layer cake) gives, with z=s/(1+u) and h=2πzv=2πu/(1+u),

    T−V(s) ≤ ∫ exp(−2πz max(Δ−v,0)) dμ₀(Δ)
           ≤ exp(h) [U(z)−V(z)].                               (6)

One must still handle the signed vacuum. Concavity of 1−exp(−2πy)
on y≥0 gives V(z)≥V(s)/(1+u)². Also h≥2u≥2 log(1+u), so
exp(h) V(z)≥V(s). Thus (6) gives simply T≤exp(h) U(z).

Poisson summation in the two circle coordinates gives
U(z)=z⁻¹ U(1/z). Since z≤1/(10N) and all radii are in [1,3],
put r=exp(−π/(9z))≤exp(−πN)≤u/1000. Then

    U(1/z) ≤ (Σ_{m∈ℤ} r^(m²))²
           ≤ ((1+r)/(1−r))² ≤ 1+8r ≤ 1+u/100.

Finally exp(h)≤1/(1−2πu)≤1+7u for u≤1/100. Consequently

    s T ≤ (1+7u)(1+u)(1+u/100) ≤ 1+9u,

contradicting (5). This proves (2).

## 4. Scope

The proof is a thermal comparison, not a classification argument.
In particular it applies if the reference radii or mixture weights
move with no prescribed regularity. It rules out certain uniform
one-sided approximations, including perturbations of size
O(a(1+Δ)) **with a common constant on all matched states** through
10N² for all sufficiently small a: the allowed enlargement at
s=1/(10N) already exceeds that size. But the excess might reflect
one or more unmatched states rather than displacement of any given
state. The argument does not put x in a fixed compact interval,
localize spin, or force the four-copy hypothesis of
[1229](../near-c1-spinning-clusters-1229/README.md). Neither a
vanishing gap bound nor failure of any exact modular spectrum follows
from it alone.

Run `python3 verify.py` for the rational constant bounds. The proof
holds for real N≥100; the verifier is not a sampling of spectra.
