# A spinning cluster forces a light scalar near c=1

A conditional, effective genus-one implication for review. **No claim of
an unconditional gap bound**, of existence of these spectra, or of
positivity of OPE data.

## Statement

Use the hypotheses and normalizations of [1207, Setup](https://github.com/blakestone-x/math/blob/ed8f3b961687eae24a5d7ad56c3a8eef8eba9a3a/Math-Physics/near-c1-light-cone-1207/README.md)
except that **no lower bound on nonvacuum dimensions is assumed** here.
Thus S and T hold, the ordinary unique vacuum contributes the signed
four terms after stripping eta, all other terms are long with h,h̄>0 and
integer spin, and there is absolute thermal convergence at every positive
inverse temperature. Require each occupied nonvacuum weight pair to have
total coefficient ≥1/4 (in particular, positive integer multiplicities
work). Parity symmetry is not required.

Put a=(c−1)/24, 0<a≤10⁻¹⁰⁰, N=log₁₀(1/a). Choose any integers p,q
with |p|<q≤10^(N/100) and set

    b = gcd(|p|,q),     L = (q²−p²)/b,      E = L² N²,
    η = b(q−|p|)/(1000 q E N),             g = 1/(5 L² N).

Count nonvacuum primaries **with their coefficients** of spin pq and
|Δ−(p²+q²)/2|≤η. Add one to this count only for (p,q)=(0,2), for the
positive vacuum term at (h,h̄)=(1,1).

**If this adjusted count is ≥4, there is a nonvacuum scalar with Δ<g.**

The centres in (h,h̄) are ((q+p)²/4,(q−p)²/4). For p=0 this means
four scalar copies within 1/(1000 q N³) of q²/2, or **three** when q=2,
force a scalar below 1/(5 q² N). For example at a=10⁻¹⁰⁰, three within
5·10⁻¹⁰ of Δ=2 force a scalar below 1/2000. For (p,q)=(1,2), four
spin-two copies within 1/(18000 N³) of Δ=5/2 force a scalar below
1/(45N). Both spin signs are covered separately. The proof does not
apply to |p|=q: the determinant used below vanishes.

## Context and dependencies

[Benjamin, Langhoff, Li and Thaler](https://arxiv.org/abs/2611.07011)
use numerical modular bootstrap with integrality and report rigorous
exclusions at selected parameters. [Huang](https://hexagonmath.org/pdf/2611.00300v1)
claims qualitative gap closure for the parity-symmetric integral class.
In particular §5.10, Proposition 5.23 and Theorem 5.25 use a common
fixed four-scalar frequency and exclude displacement O(a^α) for each
fixed α>0 along hypothetical uniformly gapped sequences. The shift in
that paper is twice ours. We use that positive peak idea, not Huang's
classification or full theorem. The point here is a two-direction
determinant argument for spinning clusters, an inverse-log-cubed window
at each fixed peak, a growing range of simultaneous tests, and a
shrinking gap threshold conditional on a cluster. No priority claim.

We rely on the modular test identity and sinc construction of
[1207, Proof](https://github.com/blakestone-x/math/blob/ed8f3b961687eae24a5d7ad56c3a8eef8eba9a3a/Math-Physics/near-c1-light-cone-1207/README.md).
Its [scalar anchor note](https://github.com/blakestone-x/math/blob/ed8f3b961687eae24a5d7ad56c3a8eef8eba9a3a/Math-Physics/near-c1-light-cone-1207/anchor.md)
is the predecessor; we give the bounds for the new range explicitly.

## 1. The positive peak

Assume the count hypothesis but no scalar below g. Then every nonvacuum
Δ≥g, since a nonscalar has Δ≥1. Write

    t = 1/(10 E),   s = t/4,   d = 2√a,   M = 6/s = 240 E.

Here q≤L≤q²: writing j=|p|, one has b≤q−j. Thus
N²≤E≤N²·10^(.04N). In particular g−2a≥.9g and 4πa/s<1.
For P(s)=Σ_nonvac w exp(−2πsΔ), with w the spectral coefficient,
thermal S as in 1207 gives P(s)≤M. Indeed,

    s⁻¹ exp(−2π(g−2a)(1/s−s)) ≤ 40 E exp(−40 N) < 1/2,

since 1/s−s≥39E and gE=N/5. The positive thermal exponent
4πa(1/s−s)<1. These inequalities and other uniform estimates are
checked below.

As in 1207, let x=±√(h−a), y=±√(h̄−a) with independent signs;
Z=(u,v)=(x−y,x+y). Write Z⁰ for the corresponding unshifted point.
Let μ, μ⁰ sum these sign averages with the coefficients, including
the four vacuum monomials with signs +,−,−,+. With the swapped
Fourier transform 𝓢 of 1207, set

    K(Z) = exp(−πt(u²+v²)) sin²(π(qu+pv)),
    J_C(Z) = exp(−π((u−C₁)²+(v−C₂)²)/t),   A = (p,q),
    𝓢K = t⁻¹(J_0/2 − J_A/4 − J_{−A}/4).

The swapped variables in 𝓢 give precisely these centres. Starting
the Gaussian differentiation argument of 1207 at z=w=t proves
μ[K]=μ[𝓢K], with the same thermal convergence justification.

For completeness the shift estimate is

    |μ⁰[K−𝓢K]| ≤ 1000 d t⁻²(M+4).                            (1)

The Euclidean length of Z−Z⁰ in complex two-space is ≤d by the
parallelogram identity. Along the joining segment W let X=|Re W|.
Then |Im W|≤d and X²≥Δ−d². The gradient norm of K is at most

    (4πq+2πt(X+d)) exp(4πqd+πtd²) exp(−πtX²).

Use X exp(−πtX²/2)≤1/√t, t,d≤1, and both
exp(4πqd+πtd²), exp(πtd²/2)<3 to bound this by
230 q exp(−πtΔ/2). For J_C put Y=|Re W−C|. Its gradient norm is
at most

    (2π/t)(Y+d) exp(πd²/t) exp(−πY²/t)
        ≤ (40/t) exp(−πY²/(2t)),

since exp(πd²/t)<3 and Y exp(−πY²/(2t))≤√t.
If Δ≥18q² then Y≥√(2Δ)−3q≥√(Δ/2). Otherwise
exp(πtΔ/2)≤exp(9πt q²)<3. Thus the gradient of 𝓢K is bounded by
120 t⁻² exp(−πtΔ/2). Integrating, using q≤t⁻² and P(t/4)≤M,
proves (1), even for imaginary momenta.

At the centre the positive square roots are (q+p)/2 and (q−p)/2.
Each selected state differs by ≤η/2 in each weight since its spin
is exact. Its positive unshifted roots therefore differ by at most
η/(q−|p|) from those at the centre. Put

    ε = η/(q−|p|) = b/(1000 q E N).

Two of the four sign choices are within Euclidean distance 3ε of A
and −A respectively (in fact 2ε suffices). Thus each unit of selected
mass costs at least exp(−9πε²/t)/(8t) at the negative peaks of 𝓢K.
Four units cancel the central origin 1/(2t) up to 9πε²/(2t²).
This includes the extra unit at (1,1) when prescribed. All other
negative peaks with positive weights can be discarded.

The other positive central peaks cost ≤(P(1/t)+exp(−4π/t))/(2t).
The two negative vacuum terms have unshifted points (±1,±1) at
squared distance ≥1 from ±A by integrality and |p|<q, so cost at
most exp(−π/t)/t together. All vacuum terms vanish on unshifted K.
As g≤1/5, (1) and P(1/t)≤M exp(−2πg(1/t−s)) give

    Σ_nonvac w average K(Z⁰) ≤ B,
    B = 1000 d t⁻²(M+4) + 9πε²/(2t²)
          + (M+3)t⁻¹ exp(−2πg(1/t−s)).                       (2)

## 2. Extracting one common grid without parity

On every nonvacuum sign choice through Δ≤E, since w≥1/4,
exp(2πtE)<3 and sin²(πz)≥4 dist(z,ℤ)² on the real line,

    dist(qu⁰+pv⁰,ℤ)² ≤ 12 B.

Changing the sign of y swaps u⁰ and v⁰, so the same bound holds for
pu⁰+qv⁰. This is not a parity assumption on (h,h̄). Taking the
integer combination with coefficients q/b and −p/b yields

    dist(Lu⁰,ℤ)² ≤ 48 (q/b)² B < δ²,       δ = 1/(2N).          (3)

The strict inequality is checked in §4. For a nonzero projection the
approximant cannot be zero: a scalar gives L|u⁰|≥L√(2g)=√(2/(5N));
a nonscalar gives |u⁰v⁰|≥1 so L|u⁰|≥L/√(2E)=1/(√2 N).
Both exceed δ. The three non-origin vacuum terms pass this grid exactly
when their projections are nonzero, since L is integral.

## 3. The sinc contradiction

Take k=⌊2N/5⌋, R=kL, Q=(δ+Ld)/(1−δ−Ld). Use the 1207 test

    F(z)=z² exp(−πz²) sinc(Lz)^(2k),    H(z)=z² F(z),
    G(u,v)=F(u) Ĥ(v) − H(u) F̂(v)

with sinc(z)=sin(πz)/(πz), continuous at zero, and hats denoting
ordinary Fourier transforms. Thus μ[G]=0 and the sign-averaged
origin is ≤−a/[5(6R)^5]. No frequency 1 needs to be appended,
because the null terms already pass (3).

To recall the pointwise estimates of 1207, the sinc power is a
characteristic function supported in frequency on |Y|≤R. For each
translate in the transforms put W₀=(Re u)²+(Re v−Y)².
The combined polynomial and Gaussian bound is

    5(1+W₀)³ exp(−πW₀) exp(π(2d²+2Rd)),

with an additional factor Q^(2k) for terms passing (3) with nonzero
projection. Zero unshifted projections give u=0 identically.
Here exp(π(2d²+2Rd))<3. Thus through Δ≤E and on the null terms,
|G|≤15 Q^(2k). The positive mass through E is ≤exp(2πsE)M<3M.
On Δ>E,

    √W₀ ≥ √(2Δ−4a)−R ≥ (1.4−0.4)√Δ,

and (1+W₀)³ exp(−πW₀/2)≤8. So |G|≤120 exp(−πΔ/2).
Consequently modularity would require

    a/[5(6R)^5] ≤ 15(3M+3) Q^(2k)
                   +120 M exp(−2π(1/4−s)E).                  (4)

## 4. Uniform arithmetic

Use 3<π<22/7, 2<e<3, exp(12/5)>10 by the positive partial sum
through degree seven, and 2<log(10)<12/5. At both tail exponents
in (2) and (4), the positive magnitude exceeds (12/5)·4N since
1/t−s≥9E, gE=N/5, 1/4−s≥1/5 and E≥100N. Replace the exponentials
by 10^(−4N).

Multiplying B by 192(q/b)² N², the three terms in (2) are bounded
in order by

    192·200000·241 N⁸ 10^(−.36N),
    192·(9π/2)·100/10⁶,
    192·2410 N⁶ 10^(−3.90N).

Indeed M+4≤241 E, (q/b)²≤10^(.02N) and E≤N²10^(.04N).
The sum is <0.28, proving (3).

Also NLd≤.01, hence Q≤1/N. Since 2k≥.78N and N≥100,
Q^(2k)≤10^(−1.56N). Divide the right side of (4) by its left
and use 6R≤3LN to bound the ratio by

    5·3⁵ N⁷ [15·723·10^(−.42N) + 120·240·10^(−2.86N)] < 10⁻¹⁹.

This contradiction proves the assertion.

All decaying bounds here are uniform for real N≥100. For clarity,
a common envelope for auxiliary small terms is via U=10^(.01N),
E≤N²U⁴, q≤U, R≤NU². For the thermal prefactor use
40 E exp(−40N)≤40 N²10^(.04N−16N). The remaining small terms
are positive sums of constants times N^j 10^(−αN) with 0≤j≤8
and α≥.36, decreasing by logarithmic differentiation. The attached
`verify.py` checks the endpoint bounds by exact rational arithmetic,
not the analytic modular identity or CFT existence.

In particular these estimates do **not** force the count hypothesis.
Four convergent copies with splitting of order 1/N may still miss the
1/N³ window. Nor does compactness at fixed dimension control moving
high-energy peaks. These are precisely limits of this local criterion.
