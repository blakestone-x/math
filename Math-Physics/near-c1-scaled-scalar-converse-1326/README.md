# Exact classification of finite scaled scalar limits in a modular measure model

## 1. The question and answer

Use the model of [1306, §1](../near-c1-intermediate-scalar-separation-1306/README.md).
For $a=(c-1)/24\downarrow0$ and $\tau=x+iy$, $y>0$, require

    V=|1−exp(2πiτ)|²,     F=V+∫ exp(−2πyΔ+2πixJ) dμₐ(Δ,J),
    H(τ)=exp(4πay) F(x,y),   H(τ+1)=H(τ),   H(τ)=|τ|⁻¹ H(−1/τ).

The measure is nonnegative, $\Delta>0$, $J\in\mathbb Z$,
$\Delta\ge |J|$, with absolute thermal convergence for each $y>0$.
Require $W_a=F(0,1)$ uniformly bounded, **not** bounded by a prescribed
numerical constant.

Push the scalar ($J=0$) part of $e^{-2\pi\Delta}\mu_a$ forward by
$u=\Delta/a$ to $[0,\infty]$. Take any subsequential weak limit and
discard its possible atom at infinity. Which measures remain?

**Theorem.** The answer is exactly the finite positive Borel measures
$\lambda$ on $[0,\infty)$ with

    L=λ([0,∞)),                ∫ u dλ(u) ≤ 2(1+L).             (1)

Necessity is [1306, §§2–3](../near-c1-intermediate-scalar-separation-1306/README.md).
For sufficiency we construct parity-symmetric examples with
$W_a\to(1+L)U_1(i)$, where $U_R$ is the raw circle sum below.
No finite-support assumption is needed; even an atom at $u=0$ is allowed
in the limit.

This converse is for **positive measures**. It uses a continuous
component and nonvacuum terms at $\Delta=|J|=1$. It is not a construction
with integer multiplicities, strictly positive nonvacuum chiral weights or
a physical CFT. The finite scaled measure does not record the support
of a component whose mass tends to zero.

### Provenance

The scalar Poincaré method, positive image density for a single
negative shifted energy, and circle repair of a negative threshold
atom are prior work: [Keller and Maloney, §§4.1–4.2, (72)–(75)](https://arxiv.org/pdf/1407.6008#page=21).
We work with an absolutely convergent difference rather than separately
regularizing the two seeds. The step needed here is positivity for
**mixed signs** of the shifted energies $a(u-2)$, including arbitrarily
large positive ones, with just the aggregate condition (1). We give the
calculation from scratch, without a priority claim. For ordinary vacuum
conventions and the distinction from integrality tests see
[Benjamin et al., (5)–(12)](https://arxiv.org/html/2611.07011v1).

## 2. Absolutely convergent completion

First let $\sigma$ be a positive measure supported on a compact
subset of $(0,\infty)$ with mass $L$, satisfying (1) in place of
$\lambda$. It may depend on $a$. Put $\omega=\delta_0+\sigma$,
$B=1+L$, $0<a<1/4$, and define

    f(v) = ∫ [exp(2πa(2−u)v)−1] dω(u),
    P(τ) = Σ_{(d,l)} |dτ+l|⁻¹ f(y/|dτ+l|²),

over primitive integer pairs modulo simultaneous sign: $(0,1)$ and
$d\ge1$, $l\in\mathbb Z$, $(d,l)=1$. On $0<v\le A$,

    |f(v)| ≤ 2πav exp(4πaA) ∫ |2−u| dω ≤ 8πav B exp(4πaA).   (2)

On any compact set of $\tau$, $|d\tau+l|^2$ is uniformly comparable
to $d^2+l^2$, and the heights $y/|d\tau+l|^2$ are bounded. Thus
the majorant is a constant times $(d^2+l^2)^{-3/2}$, summable in
two dimensions. In particular $P(i)=O(aB)$ uniformly in the support.
Right multiplication of primitive rows by
$\left(\begin{smallmatrix}p&q\\r&s\end{smallmatrix}\right)\in
{\rm SL}_2(\mathbb Z)$ permutes them up to sign, so

    P((pτ+q)/(rτ+s)) = |rτ+s| P(τ).

Let $R=\sqrt{1-a}$ and set

    U_R(τ) = Σ_{m,n∈ℤ} exp[−πy(m²/R²+n²R²)+2πixmn],
    H(τ) = B U_R(τ) + P(τ).                                    (3)

The same modular law holds for $U_R$ by Poisson summation:
the Gaussian matrix has diagonal $y/R^2,yR^2$ and off-diagonal
$-ix$, determinant $|\tau|^2$, and inverse equal to the matrix
at $-1/\tau$ after swapping coordinates. Translation is immediate.

The identity row contributes $f(y)$, whose constant $-B$ cancels the
circle origin. After multiplication by $e^{-4\pi ay}$ what remains from
this row and the origin is exactly one vacuum leading term plus the
assigned scalars $\Delta=au$ of measure $\sigma$. All other circle
terms have $\Delta=2a+(m^2/R^2+n^2R^2)/2\ge2a+|mn|$.
In particular $(0,\pm2)$ supplies mass $2B$ at $\Delta=2,J=0$.
Subtracting the full $V$ removes the leading unit, subtracts one of
these scalar units and **adds** mass one at each of $\Delta=1,J=\pm1$.
It remains to prove positivity of every mode of the nonidentity rows.

## 3. Mode inversion

Write $E=\Delta-2a$. For $E>|J|$ define

    X₊ = 2π√(a(E+J)),       X₋ = 2π√(a(E−J)),
    C_b(z) = cosh(√b z) for b≥0,    cos(√(−b) z) for b<0,
    c_d(J) = Σ_{l mod d, (l,d)=1} exp(2πiJl/d).

The nonidentity rows of $P$ have Fourier coefficient at spin $J$
equal to $\int_{|J|}^\infty e^{-2\pi y E}\rho_J(E)\,dE$, where

    ρ_J(E) = 2/√(E²−J²) ∫ Σ_{d≥1} c_d(J)/d
               × [C_{2−u}(X₊/d) C_{2−u}(X₋/d) − 1] dω(u).     (4)

Indeed collect $l$ modulo $d$, then unfold the intervals by
$z=x+l/d$. This gives $c_d(J)/d$ multiplying the Fourier integral
on the line with phase $e^{-2\pi iJz}$ and integrand
$(z^2+y^2)^{-1/2}f(y/[d^2(z^2+y^2)])$. For $b=2-u$ expand in
powers of $2\pi ab/d^2$, starting with $m=1$. The $m$-th kernel is

    y^m/(z²+y²)^(m+1/2)
       = 2^(−m) Σ_{k=0}^m binom(m,k)
            (y+iz)^(−k−1/2) (y−iz)^(−(m−k)−1/2).

For the product in this sum the Fourier integral is

    2π² ∫_{|J|}^∞ exp(−2πyE)
          [π(E−J)]^(k−1/2) [π(E+J)]^(m−k−1/2)
          / [Γ(k+1/2) Γ(m−k+1/2)] dE.

To see this, use the two gamma integrals with positive variables
$p,q$ and phase $e^{iz(q-p)}$. Fourier inversion gives $2\pi$ times
their difference density at $q-p=2\pi J$; put
$p=\pi(E-J), q=\pi(E+J)$. Inversion holds pointwise: the product
is integrable for $m\ge1$, and the difference density is continuous.
Indeed at least one of the two gamma kernels extended by zero is
bounded and continuous, and the other is integrable. Combining
$(2\pi ab/d^2)^m/m!$ and
$\Gamma(k+1/2)=(2k)!\sqrt\pi/(4^k k!)$ gives exactly the product
of the two even series in (4) with the joint constant omitted.

For fixed $a,y$ the support of $\omega$ is bounded. Replacing $b$
by $|b|$ and $c_d$ by its absolute bound $d$ gives an integrable
majorant before Fourier transformation: the summed integrand for
each $d$ is $O_{a,y,\omega}(d^{-2}(z^2+y^2)^{-3/2})$. After
transformation each power kernel is nonnegative; its integral with
the thermal weight is at most the original line integral of the
kernel by the triangle inequality. Thus all these exchanges at fixed
$J$ are absolute. No bound uniform in the support is needed here.

## 4. The mixed-energy inequality

For all real $t,b$ we claim

    Σ_{d≥1} c_d(J)/d [C_b(t/d)−1] ≥ (bt²/2) A_J,
    A_J = Σ_{d≥1} c_d(J)/d³ > 0.                              (5)

By inclusion-exclusion over units,
$c_d(J)=\sum_{h\mid d,\ h\mid J}h\,\mu_{\rm ar}(d/h)$ with
$\mu_{\rm ar}$ the arithmetic Möbius function. Every positive
$h$ divides zero. Hence for any function $g$ continuous and
$O(z^2)$ at zero,

    Σ_{d≥1} c_d(J) g(t/d)/d
       = Σ_{h|J} Σ_{n≥1} μ_ar(n) g(t/(hn))/n.

The double series is absolutely convergent by comparison with
$\sum_{h,n} h^{-2}n^{-3}$. In particular,
$A_J=(\sum_{h\mid J}h^{-2})/\zeta(3)>0$ by the absolutely
convergent Euler product.

Use $g(z)=C_b(z)-1-bz^2/2$. Then $g\ge0$ and
$g(nz)\ge n^2g(z)$ for integers $n\ge1$. For $b\ge0$ this follows
from the nonnegative power series. For $b<0$ put $w=\sqrt{-b}\,z$:
$g(z)=w^2/2-(1-\cos w)$, and
$1-\cos(nw)\le n^2(1-\cos w)$ by the finite geometric sum.
Consequently the inner sum is at least

    g(t/h) [1−Σ_{n≥2} n^(−3)] = (2−ζ(3))g(t/h) ≥ 0,

proving (5). Apply the product identity for $C_b$ to (4), averaging
(5) at $t=X_++X_-$ and $X_+-X_-$. The integral and sum in (4),
before the prefactor $2/\sqrt{E^2-J^2}$, are at least

    (X₊²+X₋²) A_J/2 × ∫ (2−u) dω(u) ≥ 0

by (1). In fact the vacuum has $b=2$ and a strictly positive
higher-order remainder at $X_++X_->0$, so every density is positive
in the open region, even at equality in (1).

For each $y>0$ the nonidentity rows are a continuous periodic function
of $x$ by (2). All Fourier coefficients just found are nonnegative.
At zero, Fejér sums converge to the value of this function and their
nonnegative weights increase to one. Hence the full series is absolutely
summable, with that thermal mass, and reconstructs the function everywhere.
This proves (3) has the required representation after the shift and
vacuum subtraction, with no unaccounted threshold distribution.

## 5. Passing to arbitrary finite measures and an equality example

For general $\lambda$ satisfying (1), take $\sigma=\sigma_a$ to be
its pushforward by

    u ↦ uₐ = (1−a) min(u, a^(−1/2)) + a.

Its compact support lies in $(0,\infty)$ and
$\int u_a\,d\lambda\le(1-a)2B+aL\le2B$. Thus the construction applies
at each $a$, using the bounded-support argument **before** the limit.
At $i$ the entire nonidentity component has thermal mass
$e^{-4\pi a}(P(i)-f(1))=O(aB)$ by (2). The residual circle terms and
the spin-one terms stay a fixed distance away from $\Delta=0$ and
so can contribute only at infinity on the scaled axis. Their thermal
masses converge by uniform Gaussian domination. The assigned scalar
part acts on a continuous compactification test $\phi$ by

    ∫ exp(−2πa uₐ) φ(uₐ) dλ(u) → ∫ φ(u) dλ(u)

by bounded convergence. Thus the finite part of the weak limit is
exactly $\lambda$, and (2)–(3) give the stated limit of $W_a$.

For $\lambda=\delta_4$ one can simply set $\sigma=\delta_4$ for
every $a$. Then $B=2$, (1) is saturated and the seed is
$2(\cosh(4\pi av)-1)$. There is an assigned unit scalar at $4a$,
but also a continuous scalar density for **every** $\Delta>2a$.
This is sharpness for the scaled **measure** bound, not attainment
of a spectral gap of $4a$. Even $\lambda=0$ does not imply a fixed gap
in this class.

Run `python3 verify.py` for exact algebra checks. The argument above, not
a finite scan, supplies inversion, positivity and convergence.
