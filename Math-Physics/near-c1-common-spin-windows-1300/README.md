# Every sufficiently high center has a common spin-class window

## 1. Scope and result

Consider the same genus-one model as
[1252](../near-c1-prescribed-dimension-1252/README.md). Write
$a=(c-1)/24$, $\tau=x+iy$ with $y>0$, and assume

    V(x,y)=|1−exp(2πiτ)|²,
    F(x,y)=V(x,y)+∫ exp(−2πyΔ+2πixJ) dμ(Δ,J),
    H(τ)=exp(4πay) F(x,y),
    H(τ+1)=H(τ),      H(τ)=|τ|⁻¹ H(−1/τ).

The measure is nonnegative on $\Delta>0$, spin $J$ is integral,
$\Delta\ge |J|$, and the integral converges absolutely for all $y>0$.
Let $W=F(0,1)$. There is no gap, integrality of weights, spin reversal,
or uniform population bound assumed. These are explicit hypotheses,
including the ordinary vacuum and a nonnegative remainder with the
displayed exponential kernels. They are not an assertion that all
possible null-state subtractions leave such a remainder.

For the character conventions see
[Benjamin, Langhoff, Li and Thaler, arXiv:2611.07011v1, (5)–(12)](https://arxiv.org/html/2611.07011v1);
their reduced partition function corresponds to $\sqrt y H$ and
they group opposite spins. For related high-energy window results,
including fixed spins and Virasoro primaries, see
[Mukhametzhanov and Pal, SciPost Phys. 8, 088 (2020)](https://doi.org/10.21468/SciPostPhys.8.6.088).
Our windows grow with energy. We give an explicit threshold uniform
in the stated parameters near $c=1$, not a fixed-spin or gap theorem.

Take an integer $Q\ge2$ with $0<aQ^2\le10^{-5}$. Write $\mu_r$
for the dimension measure at $J\equiv r\pmod Q$. Let $\nu_r$
be any finite convex mixture of raw circle counts, one term for
each pair of integers $(m,n)$ with $mn\equiv r\pmod Q$ at
$\Delta=(m^2/R^2+n^2R^2)/2$, radius $1\le R\le3$.
Set $I_0(z)=\sum_{j\ge0}(z^2/4)^j/(j!)^2$ and use natural logs.

**Theorem.** For every real $X$ such that

    Z = 4π√(2aX) ≥ 2 log(1000 Q (W+4)),

write $I_b=[X-bQ\sqrt X,X+bQ\sqrt X]$. Then simultaneously for
every residue and reference,

    μ_r(I₁₃) > ν_r(I₂₆) + √X I₀(Z).                              (1)

All endpoints are prescribed. This is farther out in energy than
[1263](../near-c1-interlaced-targets-1263/interlacing.md); it does
not replace the results there closer to the origin. For fixed
$Q,W_0$ and $W\le W_0$, take
$X_0=\log^2(1000Q(W_0+4))/(8\pi^2 a)$. In $[X_0,2X_0]$ choose
centers starting at $X_0$ spaced by $80 Q\sqrt{X_0}$. Even the larger
intervals are disjoint since $52\sqrt2<80$. Thus at least
$\sqrt{X_0}/(80Q)$ centers work, of order $a^{-1/2}$ with **no**
population-dependent exponent. Existence of such a physical family
is not assumed or proved.

## 2. Exact shifted moments at cusps

Set

    K = 2 ceil(πX/(8Q²)),       s = K/(2πX),
    Φσ(t) = (2πσt)^K exp(−2πσt)/K!,      σ=s or s(1±1/√K).

Here $Z>16$, so $X>70000Q^2$, $K>10000$,
$1/(8Q^2)\le s\le1/(4Q^2)$ and $\sigma\le1/(2Q^2)$.
The even $K$ makes $\Phi_\sigma$ nonnegative even for negative
arguments. Crucially we differentiate **H**, not F, to keep the
shift $t=\Delta-2a$.

Project $H$ at $x=j/Q$ with weights $e^{-2\pi i r j/Q}$, summing
over $0\le j<Q$ without dividing by $Q$. At a reduced $j/Q=l/d$,
choose $\alpha,\beta$ with $-\alpha l-\beta d=1$. The modular
equations give

    H(l/d+iy) = (dy)⁻¹ H(α/d+i/(d²y)).

Indeed use the matrix with rows $(\alpha,\beta),(d,-l)$;
the generators S and T give this transformation since the
absolute denominators multiply. Apply
$\sigma(-\sigma)^K\partial_y^K/K!$ at $y=\sigma$ on both sides.
All finite derivatives commute with integration locally in $y>0$
by exponential domination. On the original side the contribution
of the measure is

    P(σ)=Qσ ∫ Φσ(Δ−2a) dμ_r.

On the dual side a term of dimension $\Delta$ contributes its two
phases (projection and spin), times

    (1/d) exp(−x) L_K(x),     x = 2π(Δ−2a)/(d²σ),
    L_K(x)=Σ_{j=0}^K binom(K,j)(−x)^j/j!.

Indeed take the coefficient of $z^K$ with $y=\sigma(1-z)$ in
$(1-z)^{-1}\exp(-x/(1-z))$ and expand the exponential after
factoring out $e^{-x}$.

For $x\ge0$ the classical Laguerre bound
$|e^{-x}L_K(x)|\le e^{-x/2}$ follows directly. In complex Gaussian
measure $e^{-|z|^2}d^2z/\pi$, the vector $z^K/\sqrt{K!}$ has
norm one; so does its translate
$e^{tz-t^2/2}(z-t)^K/\sqrt{K!}$ for $t=\sqrt x$, by completing
the square. Their inner product is $e^{-x/2}L_K(x)$ by monomial
orthogonality (expand the exponential under Gaussian domination).
Apply Cauchy–Schwarz.

## 3. The positive part of the dual response

For $\Delta<2a$ every spin is zero. Include the constant vacuum
term as mass one at zero and denote the resulting restriction to
$[0,2a)$ by $\omega$. Its total projected dual contribution is

    D(σ) = ∫ T(2π(2a−Δ)/σ) dω,
    T(v) = Σ_{j≥0} M_j binom(K+j,j) v^j/j!,
    M_j = Σ_{d|Q} c_d(r)/d^(2j+1),
    c_d(r) = Σ_{0≤l<d, gcd(l,d)=1} exp(−2πirl/d).

To see this, expand $\exp(v/[d^2(1-z)])$ before coefficient
extraction. Although the cusp phases have signs, Möbius inversion
of the coprimality condition gives

    M_j = Σ_{h|gcd(Q,r)} h^(−2j) ∏_{p prime, p|Q/h}(1−p^(−2j−1)).

In detail $c_d(r)=\sum_{h\mid\gcd(d,r)}h\,\mu_{\rm ar}(d/h)$
with the arithmetic Möbius function. Hence $A=M_0>0$ and for
$j\ge1$, $3/4\le M_j\le2$, by the $h=1$ term and
$\sum_{n\ge2}n^{-3}\le1/4$, $\sum_{n\ge1}n^{-2}\le2$.

Writing $z=2\sqrt{Kv}$, we get for $v\ge0$

    A+(3/4)(I₀(z)−1) ≤ T(v) ≤ A+2(exp(v) I₀(z)−1).             (2)

For the lower estimate use $\binom{K+j}j\ge K^j/j!$; for the
upper one, the series with all $M_j=1$ is $e^v L_K(-v)$ and
$\binom Kj\le K^j/j!$. In particular with $B=I_0(Z)$,

    D(s) ≥ (3/4)(B−1),          B ≥ exp(Z/2)/3 ≥ 1000Q(W+4)/3.  (3)

The vacuum supplies the first inequality because $Z=2\sqrt{4\pi Ka/s}$.
The angular average of $e^{Z\cos\theta}$ equals $I_0(Z)$ by
expanding in $e^{\pm i\theta}$ and taking the constant term;
one third of the circle has $\cos\theta\ge1/2$.

We need the uniform comparison $D(\sigma)\le4D(s)$. It suffices by
positivity of the $M_j$ to replace $v=2\pi(2a-\Delta)/s$ by
$v'=\lambda^2 v$, where $\lambda=(1-1/\sqrt K)^{-1/2}$.
Here $v\le4\pi a/s<.002$, $\lambda^2\le100/99$,
$\lambda-1\le1/\sqrt K$, and $(\lambda-1)z<.1$.
Angular averaging gives

    I₀(λz)−1 ≤ λ² exp((λ−1)z) (I₀(z)−1).

Indeed average cosh in place of exp by symmetry, and apply
$\cosh t-1=t^2\int_0^1(1-u)\cosh(ut)\,du$ and
$\cosh(\lambda ut)\le e^{(\lambda-1)|t|}\cosh(ut)$.
Since $e^{v'}-1\le2v'\le3v\le3(I_0(z)-1)/K$,

    exp(v′) I₀(λz)−1 ≤ 1.2 (I₀(z)−1).

Now (2) gives $T(v')\le4T(v)$ as required.

## 4. Errors and direct localization

For the remaining dual dimensions $\Delta\ge2a$, the Laguerre
bound gives $e^{-x/2}\le e^{-2\pi(\Delta-2a)}\le2e^{-2\pi\Delta}$
since $d^2\sigma\le1/2$. The three signed nonconstant vacuum terms
have total absolute weight three, and
$\int e^{-2\pi\Delta}d\mu\le W$. Summing over all cusps therefore
costs at most $2Q(W+3)$. The original vacuum costs at most $5Q\sigma$:
the negative argument $-2a$ gives $\Phi_\sigma(-2a)\le2$ since
$4\pi\sigma a<.01$, and each other weight is a Poisson probability.
Consequently

    |P(σ)−D(σ)| ≤ 4Q(W+4) ≤ D(s)/20                            (4)

by (3). Thus $P(s)\ge.95 D(s)$ and $P(\sigma)\le5D(s)$.

For $t=\Delta-2a\le X(1-10/\sqrt K)$, the ratio
$\Phi_s(t)/\Phi_{s(1+1/\sqrt K)}(t)$ is at most $e^{-9}$,
interpreted by continuity at zero. Indeed its logarithm is
$-K\log(1+1/\sqrt K)+2\pi st/\sqrt K\le1/2-10$.
For $t\ge X(1+10/\sqrt K)$ the analogous ratio with minus sign
is at most $e^{-9}$ by $-\log(1-x)\le x+x^2$ for $0\le x\le.01$.
Since $s/\sigma\le2$, the two tails together cost at most
$20e^{-9}D(s)<.01D(s)$ in $P(s)$.

The retained dimensions lie in $I_{13}$ as
$10X/\sqrt K\le 10\sqrt{4/\pi}\,Q\sqrt X$ and $2a<Q\sqrt X$.
Their kernel is at most $2/\sqrt K$: the maximum occurs at
$2\pi st=K$, where the Poisson probability at $K-j$ divided by
the one at $K$ equals $\prod_{i=0}^{j-1}(1-i/K)\ge1/2$ for
$0\le j\le\lfloor\sqrt K\rfloor$. Hence

    μ_r(I₁₃) ≥ .9 D(s) √K/(2Qs) > 2D(s) √X > (B+400Q) √X.

Here $\sqrt K/(Qs)=\sqrt{2\pi X}/(Q\sqrt s)>5\sqrt X$,
and the last inequality uses (3).

Finally each circle is a lattice of covolume one in coordinates
$(m/R,nR)$, with centered fundamental rectangles of circumradius
less than 2. For radii $r_\pm=\sqrt{2(X\pm26Q\sqrt X)}$ we have
$2<r_-<r_+<2\sqrt X$. The raw count even without restricting spin
is bounded by the area

    π[(r₊+2)²−(r₋−2)²] ≤ π(104Q+16)√X < 400Q√X.

This remains true under convex mixing and proves (1).

Run `python3 verify.py` for exact checks of the identities and
numerical envelopes. The proof is analytic; no spectrum is sampled.
