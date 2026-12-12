# One separable Fourier test against light-cone localization near c=1

Research note for review. This is a conditional obstruction to a particular
spectrum shape, **not** an unconditional gap bound or a CFT existence result.
It uses only genus-one data; neither parity nor multiplicity integrality is
needed for the estimate.

## Setup

Write a=(c−1)/24 (half the shift used by Huang), 0<a≤1/4. Take a torus
partition function satisfying S and T with a unique vacuum, ordinary vacuum
factor (1−q)(1−q̄) after removing the eta denominators, and positive-weight
long nonvacuum characters, h,h̄>0. Denote the dimensions and spins by
Δ=h+h̄≥g>2a and s=h−h̄∈ℤ, including both spin signs in the sum. Require
absolute thermal convergence at every positive inverse temperature.
The argument allows positive real spectral weights. No extra chiral
characters with null subtractions are included. Equivalently after removing
the eta factors write the sum, for Re z, Re w>0, as

    H(z,w) = Σ* d exp(−2π[z(h−a)+w(h̄−a)]),
    H(z,w) = (zw)^(−1/2) H(1/z,1/w).

Here the star adds four points (0,0),(1,0),(0,1),(1,1) with weights
+1,−1,−1,+1. The square root uses separate principal roots. The second
identity first holds for w=conj(z) by S and the eta transformation, then
throughout by holomorphic uniqueness (or Taylor series in z and w).

## Explicit exclusion criterion

Take a finite list of positive reals λ including 1. Define S₀=Σλ,
λmax=max λ. For every primary with Δ≤E consider both real projections

    u₀ = √h + √h̄    and    u₀ = √h − √h̄.

The localization hypothesis is that **each nonzero projection** has some
λ in the list for which dist(λu₀,ℤ excluding zero) ≤ δ. Different
projections need not use the same λ. No condition is imposed above E.

For any positive integer k and real 0<r<1, 0<t<b=(1−r)², put

    d₀ = 2√a,   R = k S₀,   q₀ = δ + λmax d₀,   Q = q₀/(1−q₀),
    D = t^(−1) exp(−2π(t^(−1)−t)(g−2a)),
    M = t^(−1) exp(4πa(t^(−1)−t))/(1−D),
    C = 5 r^(−3) exp(π(2d₀² + 2Rd₀ + 4a + R²/r)).

**Claim.** If q₀≤1/2 and D<1, localization forces

    a/[5(6R)^5] ≤ C [(M+3) Q^(2k) + M exp(−2π(b−t)E)].        (1)

Reversing this inequality strictly excludes the localized class. All
constants are deliberately conservative. The gap assumption for M can also
be supplied by localization itself: if E≥1 and δ≤1/2, a scalar with
Δ≤E has √(2Δ)≥1/(2λmax), and nonscalars have Δ≥1 by integer spin.
Thus g=1/(8λmax²) suffices if it meets g>2a.

## Proof

Give x=±√(h−a), y=±√(h̄−a) independent signs of equal weight, allowing
imaginary roots. Write u=x−y, v=x+y. Superscript 0 means use the same
signs but set a=0. Then

    |u−u⁰|, |v−v⁰| ≤ d₀,     |Im u|,|Im v| ≤ d₀,
    (Re u)²+(Re v)² ≥ 2Δ−4a.

These follow from |√(z−a)−√z|≤√a for real z≥0, also when z<a.
Let μ be summation with the starred weights and the sign averages.

With the one-dimensional Fourier transform using exp(−2πiξz), modular S
gives μ[f]=μ[𝓢f] for the tests below, where

    𝓢f(u,v) = ∫∫ exp(−2πi(uv′+vu′)) f(u′,v′) du′ dv′.

Indeed in x,y coordinates the kernel and measure are
2 exp(−4πi(xx′−yy′)) dx′dy′, so the transform of
exp(−2π[z x²+w y²]) is precisely the reciprocal Gaussian in the
identity for H above, including its factor. Differentiate in z,w at 1
to generate arbitrary polynomials in x²,y² times the Gaussian. Terms
odd in x or y vanish on both sides by sign symmetry. This proves the
identity for every polynomial times the Gaussian. To extend it to a
polynomial times the Gaussian times an exponential linear in x,y,
differentiate in the exponential coefficients at 0 and use analyticity:
on the sum side the majorant is a polynomial in 1+Δ times
exp(−2πΔ+O(1+√Δ)) locally uniformly in those coefficients. On the
transformed side Gaussian completion of squares gives the same type of
majorant, also for imaginary momenta. Both are summable by thermal
convergence. Integrating either side against bounded measures on compact
sets of frequencies is therefore legitimate.

Use sinc(z)=sin(πz)/(πz), sinc(0)=1, and form

    A(z)=∏ sinc(λz)^(2k),    F(z)=z² exp(−πz²) A(z),   B(z)=z² F(z).
    G(u,v)=F(u) B̂(v) − B(u) F̂(v).

Here A(z)=E exp(2πiYz) for a sum Y of 2k independent uniforms on
[−λ/2,λ/2] per λ, so |Y|≤R. B̂ and F̂ are averages of translated
polynomial Gaussians. Thus F(u)B̂(v) belongs to the test class above,
and its 𝓢 transform is B(u)F̂(v) by Fourier inversion and evenness.
Consequently μ[G]=0.

At (h,h̄)=(0,0), half the signs give u=0 and zero, the others give
u=±2i√a, v=0. Their overall average is

    −2a exp(4πa) A(2i√a) [B̂(0)+4a F̂(0)] ≤ −2a B̂(0).

Both integrals are positive since A is nonnegative on the real line;
A(2i√a)≥1. For |z|≤1/(6R), A(z)≥1/2 by the cosine average and
exp(−πz²)≥1/2 since R≥1. Integrating z⁴/4 on this interval gives
B̂(0)≥1/[10(6R)^5].

For the nonvacuum summands and three null terms, u⁰=0 implies u=0
exactly (equal h,h̄ and equal signs, excluding the origin). Otherwise
localization supplies a nonzero integer n with |λu−n|≤q₀. This holds
also for the null terms since then |u⁰| is 1 or 2 and 1 is in the list.
Because sinc(λu)=(−1)^n (λu−n) sinc(λu−n)/(λu), we have

    |A(u)|≤exp(2πR d₀) Q^(2k).

Without localization the same estimate holds omitting Q^(2k).

For clarity on tails: the Gaussian transforms in F̂(v), B̂(v) have
argument z=v−Y and respective polynomial factors
1/(2π)−z² and z⁴−3z²/π+3/(4π²). For each Y put
N=(Re u)²+(Re v−Y)². Then |z|²,|u|²≤N+1, so the two combined
polynomial products in G have total absolute value ≤5(N+1)³.
Gaussian moduli are ≤exp(−πN+2πd₀²) jointly. Use

    (N+1)³ exp(−πrN)≤r^(−3),
    N≥(1−r)(2Δ−4a)−R²/r

(the first follows from 1+rN≤exp(rN); the second by Young's inequality).
Hence |G|≤C exp(−2πbΔ), with an extra factor Q^(2k) on localized terms
and the null terms.

Finally set P(t)=Σ_nonvac d exp(−2πtΔ), V(t)=(1−exp(−2πt))².
Thermal S gives

    V(t)+P(t)=t^(−1)exp(4πa(t^(−1)−t))[V(1/t)+P(1/t)].

Bound V(1/t)≤1, V(t)≥0, and
P(1/t)≤exp(−2πg(t^(−1)−t))P(t), obtaining P(t)≤M. In the
uncontrolled tail Δ>E extract exp(−2π(b−t)E) before using this
bound. Adding all terms against the negative origin contribution proves (1).

## Rate and geometric scope

Fix g>0, U>1/(2π) and Σλ≤S* independent of a. The entire list may move
with a. Write L=log(1/a). Take r sufficiently small, then t sufficiently
small, that m=2π((1−r)²−t)U−1>0 and D<1/2 for all small a. Choose
κ>0 with πκ²(S*)²/r<m/2, k=floor(κ√L), E=U L. Then
log C≤(m/2)L+o(L) and M=O(1). For δ=exp(−K√L), any
2κK>1+m/2 gives log Q≤−K√L+o(1). Both terms on the right of (1)
are exponentially smaller than a times any inverse power of L, which
contradicts the left. Thus some projection must miss the nonzero
integer test at that tolerance for all sufficiently small a.

A radius ρ corresponds to signed unshifted lattice coordinates
(P,Q)=((m/ρ+nρ)/2,(m/ρ−nρ)/2) with m,n integers; include ρ and
1/ρ in the list. Both signed projections then pass exactly when nonzero.
If an approximating lattice point has the same spin and squared norm
within η of Δ, then the two squared coordinates differ from h,h̄
by at most η/2, so the projections differ by at most √(2η). A zero
target projection means spin zero, hence the true projection with the
corresponding signs is also zero, unless the target is the origin; this
is impossible when η<g. This gives δ=λmax√(2η). In particular any
fixed number of independently moving radii in a compact subset of
(0,∞) is covered without separation conditions, with a stretched-
exponential rather than power-of-a tolerance (choose K large enough).

## Prior work and limits

- Benjamin, Langhoff, Li & Thaler, [arXiv:2611.07011v1](https://arxiv.org/html/2611.07011v1),
  Eqs. (6)–(12), numerical integrality windows. The related Note Added
  papers [Poland](https://arxiv.org/abs/2610.39106),
  [Nakayama](https://arxiv.org/abs/2611.03217), and
  [Kousvos–Piazza–Vichi](https://arxiv.org/abs/2611.03565) concern
  Virasoro blocks and/or correlator bounds, not this test.
- Tzu-Chen Huang, [Hexagon 2611.00300v1](https://hexagonmath.org/2611.00300v1),
  [PDF](https://hexagonmath.org/pdf/2611.00300v1), §§2,4,5–7. This
  preprint already claims qualitative closure for the integral,
  parity-symmetric, no-extra-chiral class; not independently audited
  here. Its Thms. 4.22–4.23 exclude power-rate localization on fixed
  lattices plus one moving radius. Its Gaussian and sinc methods are
  direct prior context. The distinction to check here is the single
  explicit antisymmetric test, independent projected grids, simultaneous
  moving lists, explicit constants and stretched-exponential tolerance.
  No priority claim beyond that comparison.
- This inequality alone does not imply localization. Huang's later
  steps argue by contradiction to obtain it along hypothetical gapped
  sequences, using integrality and classification. No effective way to
  force the localization hypotheses at a given c follows here. In
  particular a generic spectrum need not lie on any such finite grid.
  No evolution to an actual CFT, crossing of OPE data, or solution of
  string theory is asserted.

**Exact arithmetic example.** Run `python3 check.py`. At a=10⁻⁴⁰,
λ-list {1}, E=220, δ=10⁻¹⁷, k=2, r=1/2, t=1/8, the inequality fails
by a factor exceeding two million even with conservative rational
bounds. Here localization implies g=1/8. This is deliberately a
stress test of the existence of an effective certificate, not a useful
empirical value of c. The checker verifies only the substitution, not
the analytic argument.
