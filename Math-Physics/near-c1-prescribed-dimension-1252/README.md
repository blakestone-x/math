# A local excess near a prescribed high dimension, or a light scalar

The [residue-class comparison](../near-c1-spin-residues-1244/README.md)
gave a cumulative crossing, possibly at very low dimension. Here every
tested class has an excess on an interval **containing a prescribed
high dimension**, under a scalar-gap alternative. We specify the
containing band, the enlargement allowed to the reference interval,
and an amount of excess. We do not prescribe the endpoints of the
witnessing interval, localize a single spin, or force a cluster at a
fixed low peak.

## 1. Setup and result

Use the genus-one model of 1244. Put a=(c−1)/24, 0<a≤10⁻¹⁰⁰,
N=log₁₀(1/a), τ=x+iy, y>0. Assume

    V(x,y)=|1−exp(2πiτ)|²,
    F(x,y)=V(x,y)+∫ exp(−2πyΔ+2πixJ) dμ(Δ,J),
    H(τ)=exp(4πay) F(x,y),
    H(τ+1)=H(τ),    H(τ)=|τ|⁻¹ H(−1/τ),

where μ is nonnegative on Δ>0, spin J is integral, Δ≥|J| and the
integral is absolutely convergent at each y. There is no coefficient
integrality, parity symmetry or uniform population hypothesis.
Write μ_r for its dimension measure restricted to J≡r modulo Q.

Let U be any finite convex combination of circle sums of radii
R∈[1,3], with the same exponential as in the integral for F and one
term per (m,n)∈ℤ² at Δ=(m²/R²+n²R²)/2, J=mn. Write ν_r for this
**raw** circle measure in class r, including the origin if applicable.
All intervals used in the conclusion are above 2, so their reference
counts agree with the Fock counts after removing V, without any
positivity assumption on that vacuum-subtracted reference at 2.

Take integers Q≥2, K≥100N and a real s with

    100 K a ≤ s ≤ 1/(20 Q² N).

Thus K≤1/(2000 a Q² N), precisely the feasibility condition on K
at given Q,N in addition to its lower bound. For any residue r, use
the arithmetic constants of 1244:

    c_d(r) = Σ_{0≤l<d, gcd(l,d)=1} exp(−2πirl/d),
    M_j = Σ_{d|Q} c_d(r)/d^(2j+1),   A=M₀,   B=M₁,
    λ=min(1,3B/(2A)).

Define

    X=K/(2πs),    b=4√(N/K),    δ=λ(a/s)X√(K/N).

**Theorem.** Either there is scalar mass at 0<Δ<2Q²sN, or for
every residue r and every such reference there is a closed interval I
with

    X ∈ I ⊆ [(1−b)X,(1+b)X],
    μ_r(I) > ν_r(I extended by δ at both ends) + B K^(3/2) a/(2Q s²).   (1)

The interval can depend on r and the reference. In particular each
residue gets the same target X, not necessarily the same endpoints.
Equivalently, for fixed feasible K,Q one may prescribe any real X in
[10KQ²N/π, 1/(200πa)] and take s=K/(2πX). The relative band shrinks
if K/N→∞ within the allowed range. For example at fixed Q and large
N, take K=ceil(N²), s=1/(2Q²N²). The scalar alternative is below
1/N, the target is KQ²N²/π and b≤4/√N.

For context, [Mukhametzhanov and Pal](https://arxiv.org/abs/2003.14316)
study high-energy window bounds including fixed spins. Our comparison
is instead with moving circle mixtures, for finite parameters near
c=1 and congruence classes of spins. No priority or physical existence
claim is made.

## 2. Complex temperature and a uniform error

Assume there is no scalar mass below g=2Q²sN. Since g≤1/10, all
terms of μ have Δ≥g. Set u=a/s and ρ=exp(−πN); then

    K≥10000,   Ku≤1/100,   Q²s≤1/2000,   ρ≤a=us.

Write W(y)=F(0,y) and P(y)=W(y)−V(0,y). For real
s/K≤y≤4Q²s we have

    y W(y)≤3,     P(1/y)≤1.                                    (2)

Indeed a/y≤1/100, 2y<1 and g/y≥N/2. By thermal S and positivity,

    P(1/y) ≤ exp(−πg/y) P(1/(2y))
           ≤ exp(−πN/2) 2y (1+W(y)),
    y W(y) ≤ exp(4πa/y) (1+P(1/y)) ≤ 2(1+P(1/y)).

The first line uses W(1/(2y))≤2y W(2y) and P(2y)≤P(y).
Combining the lines with exp(−πN/2)≤1/100 proves (2).

For G=F,U,V use the projection

    G_r(w)=Q⁻¹ Σ_{j=0}^{Q−1} exp(−2πirj/Q) G(j/Q,w).

Complexify only the temperature: w replaces y in the exponential,
and V(x,w)=1−2 cos(2πx) exp(−2πw)+exp(−4πw). These are
holomorphic for Re w>0 by local thermal domination. For j/Q=l/d in
lowest terms, let an integral determinant-one matrix have bottom row
(d,−l) and top row (α,β). The exact cusp equation from §3 of 1244 is

    F(l/d,w) = (dw)⁻¹ exp(4πa(1/(d²w)−w)) F(α/d,1/(d²w)).     (3)

It holds for real w>0 by modularity and hence throughout the right
half-plane by the identity theorem. In particular we do not apply
an absolute-value modular multiplier to a complex temperature.
The same equation with a=0 holds for U by Poisson summation.

On the circle |w−s|=(1−1/K)s we have |w|≥s/K, |w|≤2s and

    Y=Re(1/(d²w)) ≥ 1/(2Q²s) ≥ 10N,

since |w|²<2s Re w. Thus the final F in (3) differs from 1 by
at most 4ρ: the vacuum costs ≤3ρ, and the other terms cost at most
exp(−πgY)P(Y/2)≤ρ by (2) at y=4Q²s and monotonicity of P.
The final U differs from 1 by at most 8ρ, since the circle sum away
from the origin is bounded in modulus by ((1+h)/(1−h))²−1 with
h=exp(−πY/9)≤ρ. This is uniform for R∈[1,3].

Define the analytic main term

    L(w) = (1/w) Σ_{d|Q} (c_d(r)/d) exp(4πa/(d²w))
         = Σ_{j≥0} M_j (4πa)^j/(j! w^(j+1)).

Grouping the Q phases in (3) by denominator gives

    s |Q F_r(w) − L(w)| ≤ 8KQρ + 52 Q a s,
    s |Q U_r(w) − A/w| ≤ 8KQρ.                              (4)

Indeed the exponential factor in (3) and the positive-power-of-1/w
exponential separately have modulus at most exp(4πKu)<2.
The additional cost in dropping exp(−4πaw) from the main term is
bounded using |exp(−4πaw)−1|≤26a|w|. The weights 1/d sum to at
most Q over the Q terms.

## 3. A differentiated comparison

For a holomorphic function use the functional

    L_K[G] = (−s)^K G^(K)(s)/K!,     Φ(x)=(2πs x)^K exp(−2πs x)/K!.

It integrates Φ against a Laplace measure, by thermal domination.
Cauchy's estimate costs at most (1−1/K)^(−K)≤4 times the contour
supremum (e.g. take logs and use K/(K−1)≤1.01). Thus (4) applies
to L_K of each difference with right sides multiplied by four.

By the finite divisor identity in §2 of 1244,

    M_j = Σ_{h|gcd(Q,r)} h^(−2j) ∏_{p prime, p|Q/h} (1−p^(−2j−1)).

In particular 0<A≤Q, 3/4≤B≤2, λA≤1.5B and all M_j are positive.
Termwise differentiation of the locally normally convergent series
therefore gives

    s L_K[L−A/w] = Σ_{j≥1} M_j (4πu)^j binom(K+j,j)/j!
                  ≥ 4πu(K+1) B.

Put p_K=Φ(X), the maximum of Φ. We have p_K≤2/√K: for Poisson
mean K the probability at K−j divided by that at K is
∏_{i=0}^{j−1}(1−i/K)≥1−j(j−1)/(2K)≥1/2 for 0≤j≤floor(√K).
Also p_K≤1. The kernel is increasing up to X, then decreasing.
At either endpoint of the stated band,

    Φ((1±b)X) ≤ exp(−K b²/(2(1+b))) ≤ ρ.

Indeed b≤.4 and b²K=16N; integrate t/(1±t) from 0 to b to
bound the logarithmic losses. In particular Φ(2)≤ρ, since the
lower endpoint is above 2.

Projection of the signed vacuum gives

    L_K[V_r] = 1_{r≡0} Φ(2) − (1_{r≡1}+1_{r≡−1}) Φ(1) ≤ ρ.

The origin vanishes. The estimates above now yield

    Qs ∫ Φ dμ_r ≥ Qs ∫ Φ dν_r + 4πu(K+1)B − 64KQρ − 208Qas − Qsρ,
    Qs ∫ Φ dν_r ≤ A + 32KQρ ≤ A+.001.                         (5)

## 4. Localizing the interval

Put Ψ=max(Φ−ρ,0). For x≥0,

    min(Φ(x),ρ) ≤ 5ρ exp(−2πs x/K).

Up to (1+b)X this follows from exp(1+b)<5, and afterwards
Φ(x)exp(2πs x/K) is decreasing since 1+b≥K/(K−1).
Using (2) at s/K, clipping the left side of (5) thus loses at
most 15QKρ. In particular

    Qs ∫ Ψ dμ_r ≥ Qs ∫ Φ dν_r + 12.5 B K u.                   (6)

Indeed 80KQρ≤80Qs Ku≤.02Ku, 208Qas≤.001Ku and
(4π−12.5)B≥.045. In particular p_K>ρ.

For ρ<t≤p_K the sets I_t={x≥0: Φ(x)≥t} are closed intervals
containing X and lying in the claimed band. Their δ-extensions lie
above 2 and within X[1−1.01b,1+1.01b] because
δ/(bX)=λ Ku/(4N)≤1/40000. On that larger band

    |(log Φ)'| = 2πs |X/x−1| ≤ 1.7 b · 2πs.

If x belongs to the extension of I_t, then t≤exp(6.8λKu) Φ(x)
by this bound and 2πsδ b=4λKu. Hence the total length of such
levels t for a fixed x is at most exp(6.8λKu) Φ(x).

Suppose every I_t fails (1). Integrate those failures over t
from ρ to p_K, using nonnegative integration in either order.
Since p_K≤2/√K, the proposed additive excess contributes at most
BKu after multiplication by Qs. Therefore

    Qs ∫ Ψ dμ_r ≤ exp(6.8λKu) Qs ∫ Φ dν_r + BKu.

But exp(6.8λKu)−1≤7.4λKu since Ku≤.01. By (5) the right
side is at most

    Qs ∫ Φ dν_r + [7.4 λ(A+.001)+B] Ku
      < Qs ∫ Φ dν_r + 12.2 B Ku,

using B≥3/4 and λA≤1.5B. This contradicts (6).

Run `python3 verify.py` for exact checks of the numerical
envelopes and sample identities. The proof does not rely on a
finite search over spectra.
