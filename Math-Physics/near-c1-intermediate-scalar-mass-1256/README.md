# A quantitative intermediate scalar band or local count excess

The [prescribed-dimension theorem, 1252](../near-c1-prescribed-dimension-1252/README.md)
allowed *any* mass near zero as the alternative to a local excess.
Here arbitrarily many sufficiently light scalars are harmless, and
in fact increase the intermediate mass needed to avoid the excess.

## 1. Statement

Use the exact genus-one model of 1252, §§1–2. Namely, with
a=(c−1)/24 in (0,10⁻¹⁰⁰], N=log₁₀(1/a), τ=x+iy, y>0, take

    V(x,y)=|1−exp(2πiτ)|²,
    F(x,y)=V(x,y)+∫ exp(−2πyΔ+2πixJ) dμ(Δ,J),
    H(τ)=exp(4πay) F(x,y),
    H(τ+1)=H(τ),    H(τ)=|τ|⁻¹ H(−1/τ).

The measure is nonnegative on Δ>0, J integral, Δ≥|J|, with
absolute convergence for all y>0. There is no uniform population
bound or integrality assumption on the masses. Use integers Q≥2,
K≥100N, a real s with 100Ka≤s≤1/(20Q²N), and a residue r modulo Q.

As in 1252 let μ_r be the dimension measure of spins congruent to r,
and ν_r that of any finite convex mixture of raw circle sums at radii
R∈[1,3], one term for each integer pair (m,n) at dimension
(m²/R²+n²R²)/2 and spin mn. Write

    c_d(r)=Σ_{0≤l<d, gcd(l,d)=1} exp(−2πirl/d),
    M_j=Σ_{d|Q} c_d(r)/d^(2j+1),   A=M₀,   B=M₁,   C=Σ_{d|Q} φ(d)/d,

where φ is Euler's totient. Put

    u=a/s,   X=K/(2πs),   b=4√(N/K),   δ=min(1,3B/(2A)) u X √(K/N),
    h=2a+min(1,A/B) s/(8K),    g=2Q²sN.

Let ℓ and m be the **scalar** (J=0) masses of (0,h) and [h,g),
respectively. Both are finite, and 0<h<g≤1/10.

**Theorem.** At least one of the following holds:

* There is a closed interval I containing X and lying in
  [(1−b)X,(1+b)X] such that

      μ_r(I) > ν_r(I extended by δ at both ends) + B K^(3/2) a/(2Q s²).

* The intermediate scalar band obeys

      m ≥ (B K u + A ℓ)/(5 C).                                  (1)

For r=0, A=C≥B, so the alternative requires at least a fifth
of the ultralight mass **plus** a positive amount. It suffices
to leave [2a+s/(8K),g) empty to force the local excess in that
class, even with no gap below it. This class includes all multiples
of Q, not only scalars.

For a simultaneous version, replace h by h*=2a+s/(16QK) and use
the corresponding masses ℓ*,m*. Either every residue has the local
excess (possibly different intervals), or

    m* ≥ ((3/4) K u + ℓ*/Q)/(5C).

Indeed §2 of [1244](../near-c1-spin-residues-1244/README.md) gives
3/4≤M_j≤2 for j≥1, and A≥∏_{p|Q}(1−1/p)≥1/Q, taking the
h=1 divisor there and using the distinct prime divisors p of Q.
Thus h*≤h in every class, m*≥m, ℓ*≤ℓ. The result concerns this
model, not existence of a physical spectrum or a forced fixed peak.

## 2. The dual scalar response

We follow 1252, with the same normalized differentiation
L_K[G]=(−s)^K G^(K)(s)/K!. The real cusp identity extends to
Re w>0 as there, by complexifying temperature only. For the
projection QF_r(w)=Σ_{j=0}^{Q−1} exp(−2πirj/Q) F(j/Q,w), one
dual scalar at dimension Δ contributes exp(−4πaw) times

    D_Δ(w) = (1/w) Σ_{d|Q} (c_d(r)/d) exp(−2π(Δ−2a)/(d²w)).

The leading dual vacuum has Δ=0 in this formula. We defer the common
factor exp(−4πaw) to the error estimate. Write v=2π(Δ−2a)/s.
Then

    T(Δ)=s L_K[D_Δ]
        = Σ_{j≥0} M_j (−v)^j binom(K+j,j)/j!.                   (2)

The exponential series and its derivatives converge normally on
compact subsets of the right half-plane, uniformly for 0≤Δ≤g,
so both differentiation and integration over these finite scalar
masses are valid. We claim

    T(0)≥A+4πu(K+1)B,    T(Δ)≥.21A for 0<Δ<h,
    |T(Δ)|≤C for Δ≥2a.                                         (3)

For Δ≤2a all terms in (2) are nonnegative by the divisor formula,
not by positivity at each cusp. For 2a<Δ<h put z=(K+1)v. Then
z≤.786 min(1,A/B), since K≥10000. The linear term has magnitude
Bz≤.786A. Starting at j=1 the absolute term ratio is at most

    (8/3) z (1+j/(K+1))/(j+1)² ≤ (8/3) · .786 · (1+1/10001)/4 < 1,

because the middle rational factor decreases with j. The alternating
sum is at least A−Bz≥.214A.

Finally for v≥0 one has

    T(Δ) = Σ_{d|Q} (c_d(r)/d)
           ∫₀^∞ (t^K exp(−t)/K!) J₀(2√(tv)/d) dt.              (4)

Indeed J₀(z) is the angular average of cos(z cos θ), so |J₀|≤1
on the real line and its series is Σ_{j≥0} (−z²/4)^j/(j!)²
by averaging the cosine series. See also
[DLMF 10.9.1](https://dlmf.nist.gov/10.9.E1). Termwise integration
gives (2), absolutely justified by the same binomial series at |v|
with |c_d(r)| in place of c_d(r). The gamma density integrates to
one, so |c_d(r)|≤φ(d) proves the final assertion.

## 3. Controlling errors without a light population bound

Put L=ℓ+m, ρ=exp(−πN)≤a=us, W(y)=F(0,y), P(y)=W(y)−V(0,y).
The terms below g are all scalars. For s/K≤y≤4Q²s the proof of
(2) in 1252 now gives

    P(1/y) ≤ L+exp(−πN/2) 2y (1+W(y)),
    y W(y) ≤ 2(1+P(1/y)),

since the remaining dimensions are ≥g, g/y≥N/2, and
W(1/(2y))≤2y W(2y)≤2y(1+W(y)) by thermal S and positivity.
Using exp(−πN/2)≤1/100 and y≤1/500 gives

    y W(y)≤3(1+L),    P(1/y)≤1+2L.                             (5)

The same contour |w−s|=(1−1/K)s as in 1252 satisfies
|w|≥s/K, |w|≤2s and Y=Re(1/(d²w))≥1/(2Q²s)≥10N for d|Q.
At a dual cusp the terms of dimension ≥g cost at most
exp(−πgY) P(Y/2)≤ρ(1+2L) by (5) and monotonicity. The two
nonconstant vacuum levels cost ≤3ρ. Let

    D(w)=D₀(w)+∫_{0<Δ<g, J=0} D_Δ(w) dμ.

The contour estimate becomes

    s |QF_r(w)−D(w)| ≤ (8KQρ+52Qas)(1+L).                     (6)

In fact the common cusp exponentials before or after dropping
exp(−4πaw) have modulus ≤exp(4πKu)<2. Dropping that factor
on D costs at most 26a|w| times |D(w)|≤2Q(1+L)/|w|.
The rest is bounded by 2KQ times the dual errors just obtained.
The raw circle sum U still satisfies s|QU_r(w)−A/w|≤8KQρ
by 1252; the reference is unchanged.

## 4. The local comparison

Set Φ(x)=(2πs x)^K exp(−2πs x)/K! and Ψ=(Φ−ρ)₊. As in 1252,
Cauchy's estimate multiplies (6) and the raw reference error by
at most four. The signed vacuum on the original side costs at most
Qsρ since Φ(2)≤ρ and the spin-one terms are subtracted in V.
Clipping Φ to Ψ on the actual side costs ≤15QKρ(1+L), since
min(Φ(x),ρ)≤5ρ exp(−2πs x/K) and (5) holds at y=s/K.
Thus (3) gives

    Qs ∫ Ψ dμ_r ≥ Qs ∫ Φ dν_r + 4π(K+1)u B + .21Aℓ − Cm
                  − (80KQρ+208Qas)(1+ℓ+m).                     (7)

The coefficient of the error satisfies

    80KQρ+208Qas ≤ .042 Ku/Q ≤ .021 Ku,
    .042 Ku/Q ≤ .001 A ≤ .001 C,

using Q²s≤1/2000, Ku≤.01, K≥10000, and A≥1/Q. In particular
this estimate absorbs the unknown ultralight population even when
Q is large. If (1) fails, (7) yields

    Qs ∫ Ψ dμ_r ≥ Qs ∫ Φ dν_r + 12.3 B K u,

since 4π−.021/(3/4)−1.001/5>12.3 and .209−1.001/5>0.
But the layer integral in §4 of 1252 gives a gain strictly less
than 12.2 B K u if no local interval succeeds. That argument only
uses the shape of Φ, the prescribed padding and the unchanged
reference bound Qs∫Φ dν_r≤A+.001. This contradiction proves
the theorem.

Run `python3 verify.py` for rational checks of the new bounds and
finite identity tests. The continuum argument does not rest on
sampling spectra.
