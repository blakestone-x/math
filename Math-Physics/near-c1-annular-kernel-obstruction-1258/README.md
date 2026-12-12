# A sign obstruction to scalar-by-scalar positivity for local tests

Can one remove the light-scalar alternative from the
[local modular comparison, 1252](../near-c1-prescribed-dimension-1252/README.md)
by choosing a different test with a nonnegative response to
*each* dual light scalar? For the equal-weight projector onto
spin zero modulo Q, there is a quantitative obstruction. For
even spin a **single adverse scalar interval** works for all
nonnegative tests in the band, including the clipped kernel;
the actual unclipped derivative is also adverse there.

This is a statement about test functions and individual dual
contributions, **not** a modular counterexample. It does not
preclude a proof combining different cusps or spins in other
ways, exploiting correlations in the spectrum, or using a test
with significant positive tails.

## 1. The response

Use 1252's exact cusp equation and ranges

    a=(c−1)/24 ∈ (0,10⁻¹⁰⁰],  N=log₁₀(1/a),
    integers Q≥2, K≥100N,  100Ka≤s≤1/(20Q²N),
    X=K/(2πs),   g=2Q²sN,   h=2a+s/(8K),   b=4√(N/K)≤.4.

Let Δ'≥2a denote a dual scalar dimension, E'=Δ'−2a, and set

    t=4π√(X E'),   C=Σ_{d|Q} φ(d)/d,
    R_Q(t,u)=Σ_{d|Q} (φ(d)/d) J₀(t√u/d)       (u≥0),

where φ is Euler's totient. For one scalar the contribution to
the **unnormalized** spin-zero-class projection QF₀(w) in 1252 is

    Σ_{d|Q} φ(d)/(dw) exp(−4πaw − 2πE'/(d²w))
       = 2π ∫₀^∞ exp(−2πw(E+2a)) R_Q(t,E/X) dE.                (1)

Indeed the projection is the sum at the Q cusps j/Q; reduction to
denominator d occurs φ(d) times and the dual scalar has no phase.
For Re w>0 the identity follows from

    J₀(z) = Σ_{j≥0} (−z²/4)^j/(j!)²
          = (1/π) ∫₀^π cos(z cos θ) dθ,

by averaging the cosine series and integrating the resulting power
series in E against the exponential (absolute series bounded after
integration by an exponential in E'/Re w). See also
[DLMF 10.9.1](https://dlmf.nist.gov/10.9.E1). Thus |R_Q|≤C.
We only invert **one scalar** at a time. No interchange of an
infinite dual spectrum with this inverse transform is assumed.

Take a real integrable test f(u) on [0,∞), positive only in
[.59,1.41] up to null sets, normalized by ∫ f=1. The original
test coordinate is u=(Δ−2a)/X. This range includes the shifted
1252 band [(1−b)X,(1+b)X] since 2a/X<.01. Define

    D_f(t)=∫₀^∞ f(u) R_Q(t,u) du,       L=∫₀^∞ max(f,0) du ≥ 1.

By (1) the response to a test f((Δ−2a)/X) on Δ≥2a has the
sign of D_f(t). Nonnegative annular tests have L=1. We allow
signed minorants of positive integral after normalization; the
support restriction is only on their positive part.

## 2. A quantitative obstruction at every modulus

For every such test there is a t with

    1/√L ≤ t ≤ 40 Q log(QL),       D_f(t) ≤ −C/(320 L Q² log(QL)),    (2)

where log is natural. If L≤exp(.4N), this adverse scalar has
2a<Δ'<g. For a **nonnegative** test one always has h<Δ'<g.

To prove this put z=QL, σ²=64Q² log z, T=σ√(24 log z).
For the Gaussian-weighted integral

    I = ∫₀^∞ t exp(−t²/(2σ²)) D_f(t)/C dt

the same Laplace identity as in (1), with variable t², gives

    I = (σ²/C) Σ_{d|Q} (φ(d)/d) ∫ f(u) exp(−σ²u/(2d²)) du
      ≤ σ² L exp(−.59 σ²/(2Q²)) ≤ σ² L z^(−18) < .001/L.

Fubini is justified by |R_Q|≤C. The last estimate uses
64 log z / z^16 < .001 at z=2 and decreasing thereafter.
The absolute contribution beyond T is at most
2Lσ² z^(−12)<.1/L by 128 log z / z^10 < .1 for z≥2.

On [0,1/√L], J₀(v)≥1−v²/4 by the angular integral. Use this
lower bound on the positive part and J₀≤1 on the negative part.
Thus D_f(t)/C≥1−1.41 L t²/4≥.64. The damping there is ≥.99,
since σ²≥256 log 2>88. This segment contributes at least .3168/L.
If D_f(t)/C>−.2/(Lσ²) throughout [1/√L,T], the remaining middle
segment contributes at least −.2/L. These bounds contradict the
upper bound on I, giving (2) as T<40Q log z.

For the upper dimension, feasibility gives Q²≤1/(2000aKN),
hence log Q≤(log 10)N/2. When log L≤.4N this gives log z≤1.56N.
As Xg=KQ²N/π,

    E'/g ≤ 100(log z)²/(πKN) < .78,      2a/g<.01.

For L=1, t²≤π cannot be adverse: each Bessel argument v then
has v²/4≤1.41π/4<1.12. On 0≤x≤1.12 the alternating series gives
J₀(2√x)≥1−x+x²/4−x³/36>0 (the polynomial is decreasing).
Thus t²>π and Δ'>2a+1/(16πX)=h.

## 3. A universal adverse interval for the even class

When Q=2 one has, **simultaneously for all** 4.2≤t≤4.5 and
.59≤u≤1.41,

    R₂(t,u) = J₀(t√u) + (1/2) J₀(t√u/2) ≤ −.10.                (3)

Consequently every nonnegative test above has D_f(t)≤−.10
throughout that interval. It lies strictly inside h<Δ'<g,
by t²>π and the upper bound of §2 with L=1.

Here is a small rational certificate. Set x=t²u/4, so
2.60≤x≤7.14. Alternating tails after index eight bound R₂
from above by

    P(x)=Σ_{j=0}^8 (−x)^j (1+1/(2·4^j))/(j!)².

Write P(2.60+4.54y)=Σ p_k y^k. Its degree-eight Bernstein
coefficients β_j=Σ_{k=0}^j p_k binom(j,k)/binom(8,k) are
bounded above, in order, by

    −(102,241,306,323,307,271,205,165,125)/1000.

The basis functions binom(8,j)y^j(1−y)^(8−j) are nonnegative
and sum to one on [0,1], proving (3). The accompanying rational
check verifies each coefficient inequality.

Even the actual derivative in 1252, without clipping or dropping
the factor exp(−4πaw), is adverse. Write
L_K[G]=(−s)^K G^(K)(s)/K! and let G be the left side of (1) at
Q=2. Differentiating (1), which is absolutely justified near s,
gives

    s L_K[G] = E[ 1_{Z≥4πsa} R₂(t, Z/K−2a/X) ],

with the integrand taken as zero below the cutoff, where Z has
density z^K exp(−z)/K! for z≥0. For |Z−K|≤.4K the indicator
is one and (3) applies. The complement has probability
≤(K+2)/(.4K)²<.001 by E[(Z−K)²]=K+2. Since C=3/2,

    s L_K[G] ≤ −.10 + 1.60 · .001 < −.098

throughout the same interval. Thus a negative scalar response
is intrinsic to this derivative, not an artifact of bounding
the Cauchy contour.

Run `python3 verify.py` for the exact finite inequalities.
