# An even-spin count excess from the cusp at one half

The all-spin comparison in [1238](../near-c1-thermal-rigidity-1238/README.md)
can be localized to even integer spins by testing a second cusp. The
same enlargement of the reference count survives, on a shorter scale
interval. **No gap, parity symmetry, integrality or uniform bound on the
population of light states is assumed.** This is a necessary condition
on a spectrum, not a claim that such a spectrum or physical CFT exists.

## 1. Statement and conventions

Let a=(c−1)/24, 0<a≤10⁻¹⁰⁰ and N=log₁₀(1/a). Write τ=x+iy with
y>0. Set

    V(x,y) = |1−exp(2πiτ)|²,
    F(x,y) = V(x,y) + ∫ exp(−2πyΔ+2πixJ) dμ(Δ,J),
    H(τ) = exp(4πay) F(x,y).

Here μ is nonnegative on positive dimensions with integer spin J,
Δ≥|J|, and the integral converges absolutely at each y. For a torus
spectrum μ counts the nonvacuum long terms, including coefficients;
H is the eta-stripped partition sum with the ordinary vacuum. See
[Benjamin et al., (4)–(12)](https://arxiv.org/html/2611.07011v1)
for character conventions. Assume exact T and S:

    H(τ+1)=H(τ),          H(τ)=|τ|⁻¹ H(−1/τ).

Take any finite convex combination U of circle sums of radii R in
[1,3], with one term per (m,n) in ℤ² of

    exp(−2πyΔ+2πixJ),     Δ=(m²/R²+n²R²)/2,    J=mn.

The reference counts are Fock counts after removing V, not the
recombined irreducible Virasoro multiplicities at c=1. Restrict the
actual and reference counts to **all even spins**:

* A(X) is μ on 0<Δ≤X and J even.
* B(X) takes the mixed circle count on 0<Δ≤X and mn even, then
  subtracts one if X≥2. This is the cumulative of a measure ν.
  Require ν≥0: the mixed even count at 2 must be at least one.
  For example any mixture with weight 1/2 on radius one qualifies.

For every such reference and every

    100a ≤ s ≤ 1/(40N)

there exists 0<X≤N/s with

    A(X) > B((1+a/s)X + a/s²).                                (1)

For instance at the largest scale parameter this gives X≤40N².
The witnessing X may depend on the reference and s. This does not
force an excess at any individual spin, much less a cluster in a
prescribed small dimension window.

In particular (1) rules out matching every actual even-spin term
through N/s into the available even-spin reference mass with reference
dimensions at most (1+a/s)Δ+a/s². For integral counts there must be
at least one unit of excess.

## 2. The second cusp without a population bound

Write F₀(y)=F(0,y), Fₕ(y)=F(1/2,y), and analogously for V,U.
Both evaluations are real even without spin reversal symmetry.
For γτ=−τ/(2τ−1), the matrix with rows (−1,0),(2,−1) acts as
S T² S. Its action on 1/2+is gives −1/2+i/(4s), so

    F₀(s)=s⁻¹ exp(4πa(1/s−s)) F₀(1/s),
    Fₕ(s)=(2s)⁻¹ exp(4πa(1/(4s)−s)) Fₕ(1/(4s)).              (2)

Let u=a/s, E=N/s, ρ=exp(−πN). The interval for s is nonempty since
4000 N·10^(−N)≤1. We have

    0<u≤1/100,   s≤1/4000,   ρ≤a≤u/4000.

Write P₀=F₀−V₀. Positivity, V₀(1/s)≥1−2ρ and (2) give

    s F₀(s) ≥ (1+12u)(1−2ρ) ≥ 1.

Also F₀(s/2)≤4F₀(s): the ratio from (2) is
2 exp(4πu(1+s²/2)) F₀(2/s)/F₀(1/s). The exponential is ≤4/3
since its exponent is below 1/4. The last ratio is at most
1/V₀(1/s)≤4/3 by monotonicity of P₀ and V₀(2/s)≤1.

At the half cusp, only odd-spin terms can reduce Fₕ below its
vacuum value. They have Δ≥1, so their total absolute contribution
at Y=1/(4s) is at most

    exp(−π/(4s)) P₀(1/(8s)) ≤ 9ρ s F₀(s).                     (3)

In fact the first equation of (2), now at 8s<1, shows that

    P₀(1/(8s)) ≤ F₀(1/(8s)) ≤ 8s F₀(8s)
                 ≤ 8s (1+F₀(s)) ≤ 9s F₀(s).

The penultimate step uses V₀(8s)≤1 and P₀(8s)≤P₀(s), not
monotonicity of the full sum. The last follows from 1/F₀(s)≤s.
This relative estimate is why no common upper bound on light-state
counts is needed.

Project by averaging F₀ and Fₕ. Write V₊=(V₀+Vₕ)/2=1+exp(−4πy).
Consider the truncated even sum

    T = V₊(s) + ∫_{0<Δ≤E, J even} exp(−2πsΔ) dμ.

The discarded tail is at most ρ P₀(s/2)≤4ρ F₀(s). At Y the
half-cusp vacuum is at least one. The factor exp(4πu(1/4−s²))
is between 1+3u and 2, so (2)–(3) imply

    s T ≥ (1/2−9ρ) s F₀(s) + (1+3u)/4
        ≥ (1/2−9ρ)(1+12u)(1−2ρ) + (1+3u)/4
        ≥ 3/4 + 6.7u.                                         (4)

Here 9ρ allows both the 4ρ thermal tail and 9ρ/2 from (3).

## 3. Reference upper bound

Suppose (1) fails. Put v=a/s², z=s/(1+u), h=2πzv=2πu/(1+u).
Then A(min(X,E))≤B((1+u)X+v) for all X≥0. At X=0 take the
right limit; beyond E the right side is nondecreasing by
nonnegativity of ν. Integrate against 2πs exp(−2πsX) dX:

    T−V₊(s) ≤ ∫ exp(−2πz max(Δ−v,0)) dν(Δ)
             ≤ exp(h) [U₊(z)−V₊(z)],                          (5)

where U₊=(U₀+Uₕ)/2. The second inequality removes
the clipping at zero using ν≥0. Since V₊ decreases and z≤s, (5)
gives T≤exp(h)U₊(z).

Poisson summation for each circle gives (2) with a=0: the complex
Gaussian matrix has diagonal y/R²,yR² and off-diagonal −ix,
determinant |τ|²; its inverse with coordinates swapped is the
matrix at −1/τ. Thus

    z U₊(z) = U₀(1/z)/2 + Uₕ(1/(4z))/4 ≤ (3/4)(1+8ρ).

Indeed both terms before their coefficients are bounded above by
U₀(1/(4z)). With r=exp(−π/(36z))≤ρ the latter is bounded by
(Σ_{m∈ℤ} r^(m²))² ≤ ((1+r)/(1−r))² ≤ 1+8r.
Finally exp(h)≤1/(1−2πu)≤1+7u. Hence

    s T ≤ (3/4)(1+7u)(1+u)(1+8ρ) ≤ 3/4+6.1u,

contradicting (4). This proves (1). All scales and mixture choices
are pointwise in the parameters; none require convergence of a family.

## 4. Signed-reference corollary

Inequality (1) remains true without ν≥0 **as a signed comparison**,
not a matching assertion. The only possible negative atom is at 2
and its negative part is at most one. Nonnegativity after grouping
by dimension alone need not suffice: at R=√(2+√3) the solutions
at Δ=2 are precisely |m|=|n|=1, all odd in spin. Indeed R² and
R⁻² are 2±√3, so comparison of the rational and irrational parts
forces this.

Under the same contrary assumption, the comparison extends beyond E
as before since E>2 and B is nondecreasing there. Apply the integral
identity separately to the positive and negative parts. In replacing
the clipped exponential with exp(h−2πzΔ), any loss is confined to the
negative mass at 2 if v>2, and is at most exp(h)−1. Thus the upper
bound for s T increases by at most 7su. Even with this addition the
same bound 3/4+6.1u holds, again contradicting (4).

Run `python3 verify.py` for exact checks of the constant estimates.
The proof of the modular and comparison statements is analytic.
