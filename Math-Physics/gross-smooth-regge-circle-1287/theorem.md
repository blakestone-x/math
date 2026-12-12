# One ordered-fan circle test removes the smooth cyclic ambiguity

## 1. Published hypothesis and scope

[Qu Cao, *Analytic Dual Resonance and the String Bootstrap*,
arXiv:2610.01101v1, Appendix V, p. 13, Eqs. (S36)–(S39)](https://arxiv.org/pdf/2610.01101v1#page=13)
uses a **mean of the modulus** on complex circles, including after
taking fixed-level residues. Here one such slice, at even one choice
of the other variables, suffices for the residual smooth ambiguity of
[batch 1277](../gross-smooth-maximal-partial-1277/theorem.md).
We do not assume Cao's full bootstrap or claim to prove that a
physical model satisfies the Regge hypothesis.

Use the literal cyclic short-chord model of 1277:
P_N=exp(Σ_{k=1}^N g(u_{k,k+2})) with repeated chords counted at
N=4. Take g real and C∞ on [0,1], g(0)=g(1)=0. Assume the
zero-transfer mixed-level positivity tests of
[1272](../gross-cyclic-finite-jet-1272/theorem.md) through every
level, or equivalently take **g flat at both endpoints**. As shown
in 1277 even the full one-transfer family of maximal-cut tests
cannot further distinguish these functions.

The ordered fan at N=5 in Cao's notation is (13,14). His first
two fan coordinates are s₂=X₁₃ and s₃=X₁₄, not their negatives.
Take the first residue at level one, X₁₃=−1, and put w=X₁₄.
The remaining data are

    a=κ₂=X₂₄,    b=κ₃=X₃₅,    h=−c₂₄,    X₂₅=a+b+h.            (1)

The last equality is precisely (S36). At D=2, j=1, p=3 in
(S37) there is no spectator fan coordinate left. The domain is

    0<Re a<1,      0<Re b<1,       Re h>0.                       (2)

Write F_g(w) for the coefficient of (X₁₃+1)^(−1) at these fixed
spectators. In the sign convention X₁₃=−s used in 1277 this
coefficient is lim_{s→1}(1−s) A₅; w is the negative of the
second Cheung–Remmen s-like invariant. The earlier diagnostic
of 1277 used (a,b,h)=(1,1,0), **outside** (2). We do not apply
a bound at that point by continuity.

For r_n=n+1/2 put

    M_n(F)=(1/(2π))∫₀^{2π} |F(r_n exp(iθ))| dθ.

Cao's (S38) requires this to tend to zero for each step before
the final cut, at all fixed preceding levels, locally uniformly
in the spectator domain. No uniformity in those levels is required.
This is not the modulus of a signed or complex mean.

**Theorem.** For every fixed triple in (2), the following are
equivalent in the smooth flat class above:

* g=0.
* M_n(F_g) tends to zero.
* M_n(F_g)=O(r_n^d) on **some unbounded subsequence**, for
  some fixed finite d≥0.

In particular, testing a single triple, for example
(X₂₄,X₃₅,X₂₅)=(1/2,1/2,2), suffices. Conversely for every
nonzero flat g, the circle means exceed every fixed power
eventually, while F_g−F₀ decays faster than any inverse power
as |w|→∞ on **Re w≥0**. This last statement concerns a specified
half-plane in X, not both real high-energy directions. An
[additional growth formula](growth.md) gives the exact limsup
exponential rate on the same circles.

## 2. The partial residue inside the domain

In the ordered coordinates x=u₁₃, y=u₁₄, the nonfan ratios
u₂₄,u₃₅,u₂₅ are (1−x)/(1−xy), (1−y)/(1−xy), 1−xy.
The positive measure is dx dy/[xy(1−x)(1−y)] as in 1277.
Consequently with v=X₁₃ the amplitude on this slice is

    ∫₀¹∫₀¹ x^(v−1) y^(w−1) (1−x)^(a−1) (1−y)^(b−1)
                         (1−xy)^h P₅(x,y) dx dy,                (3)

where log P₅ is the sum of g on x,y and the three nonfan ratios.
Use real logarithms for the positive bases of complex powers.
This converges absolutely for Re v,Re w>0 and (2): P₅ is
bounded, |(1−xy)^h|≤1, and the separate endpoint singularities
are integrable. The part x≥1/2 is entire in v for Re w>0.
On x≤1/2 the factor
(1−x)^(a−1)(1−xy)^h P₅(x,y) has uniform Taylor remainder
O(x²) after degree one because 1−xy≥1/2. Subtracting the
constant and linear terms continues (3) to Re v>−2 with
possible poles at 0,−1. The coefficient of (v+1)^(−1) is
the integrated linear term since ∫₀^{1/2} x^v dx=2^(−v−1)/(v+1).

Write d₀(y)=y(1−y) and E(y)=exp(g(y)+g(1−y)).
At x=0, P₅=E; the three nonfan x derivatives there are
y−1, d₀(y), −y. Flatness gives ∂ₓP₅(0,y)=E d₀ g'(1−y).
Differentiating the other two x-dependent factors gives
1−a−hy. Thus for Re w>0,

    F_g(w)=∫₀¹ y^(w−1) (1−y)^(b−1)
                   E(y) [1−a−hy+d₀(y)g'(1−y)] dy,
    F₀(w)=(1−a) Beta(w,b) − h Beta(w+1,b),
    H(w)=F_g(w)−F₀(w)=∫₀¹ y^(w−1) J(y) dy,                    (4)

    J(y)=(1−y)^(b−1)[(E(y)−1)(1−a−hy)+E(y)d₀(y)g'(1−y)].

In particular the string contribution **does not in general
vanish** on (2); it is subtracted explicitly. For a=b=1/2, h=1
it equals Beta(w,1/2)(1−2w)/(4w+2) by the beta recurrence.

The bracket in J is smooth and flat at both endpoints. The
factor (1−y)^(b−1) preserves this property after extension by
zero: any fixed number of differentiations costs only a finite
power of 1−y, absorbed by flatness. Thus H is entire by locally
uniform absolute convergence, even after w derivatives. Also
with u=−log y the integral is the Laplace transform of
J(exp(−u)), u≥0, which is flat at zero and rapidly decreasing
with all derivatives against every fixed exponential at infinity.
Integrating by parts arbitrarily often proves the claimed
inverse-power decay on the closed right half-plane.

## 3. The string circle bound and removal of the entire difference

Let β=Re b∈(0,1). Expanding (1−y)^(b−1) gives
c₀=1, c_k=∏_{i=1}^k(1−b/i). The bound
|1−b/i|²≤exp(−2β/i+|b|²/i²) implies
|c_k|≤C_b(k+1)^(−β). Therefore

    F₀(w)=Σ_{k≥0} c_k[(1−a)/(w+k) − h/(w+k+1)].                 (5)

The expansion is absolutely integrable term by term for Re w>0;
it converges normally off the nonpositive integers. On the
circle |w|=r_n the reverse triangle inequality bounds each
reciprocal by the inverse distance from r_n to the corresponding
integer. Splitting these integers into ≤r_n/2, between r_n/2
and 2r_n, and ≥2r_n gives bounds respectively

    O(r_n^(−β)),    O(r_n^(−β) log(2+r_n)),    O(r_n^(−β)).

Indeed the low denominators are ≥r_n/2, the middle coefficients
are O(r_n^(−β)) against a half-integer harmonic sum, and in the
tail one sums O(k^(−1−β)). The index shift in (5) changes only
constants. These bounds are locally uniform in (2) by keeping
β away from 0 and 1 and a,b,h bounded. Thus M_n(F₀)→0.

Suppose M_n(F_g)=O(r_n^d) along an unbounded subsequence.
By the triangle inequality the same holds for H. For every
integer k>d, Cauchy's formula bounds |[w^k]H| by
M_n(H)/r_n^k, hence that coefficient vanishes. Thus H is a
polynomial; rightward decay makes it zero. Evaluating (4) at
positive integer w gives every polynomial moment of J equal
to zero. By uniform polynomial approximation to the conjugate
of J on [0,1], J=0 everywhere.

## 4. Reflection at a single spectator triple

For 0<y<1, J=0 gives

    E d₀ g'(1−y)=−(E−1)(1−a−hy).

Reflect y to 1−y in this equation. Since d₀ and E are unchanged
and E'=E(g'(y)−g'(1−y)), subtraction gives

    d₀ E'= h(1−2y)(E−1).

Equivalently the derivative of (E−1)d₀^(−h) vanishes, with the
positive-base convention. Hence E−1=C d₀^h for a constant C.
Flatness as y↓0 rules out nonzero C since Re h is finite.
The original equation now gives g'=0 throughout (0,1), and
g(0)=0 finishes the proof.

Only the indicated portion of the published circle hypothesis
is used, not the other analytic dual-resonance conditions. This
is not an assertion that maximal-cut positivity implies such a
circle bound. In fact the nonzero smooth example in 1277 passes
those positivity tests and fails every polynomial circle-mean
bound here.

Run `python3 verify.py` for exact algebraic checks.
