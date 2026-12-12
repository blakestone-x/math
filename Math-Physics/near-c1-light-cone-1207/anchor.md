# A finite scalar-count condition that forces localization

**Claim for review.** In the setup of README.md, assume integer
multiplicities, g=1/100, and 0<a=(c−1)/24≤10⁻¹⁰⁰. Then **at most two
scalar primaries**, counting multiplicity, can satisfy

    |Δ−2| ≤ a^(6/25).

No localization or upper bound on any other multiplicity is assumed.
No absolute gap bound follows: the cluster can simply be absent or split.
Parity is not needed. The constants are not optimized.

This uses the positive peak-budget idea of Huang §5, specialized to one
light-cone frequency, with the explicit separate obstruction from README.md.
The effective implication here is local. It is not an independent proof
of Huang's full theorem. Use `python3 anchor.py` for rational endpoint
checks; the uniform scaling is justified below.

## 1. A positive test and its shift error

Set N=log₁₀(1/a)≥100, E=7N, t=1/(200N), d=2√a, η=a^(6/25),
δ=a^(3/20). Use the notation of README.md and the test

    K(u,v)=exp(−πt(u²+v²)) sin²(2πu),
    𝓢K(u,v)=(1/t)[J₀/2−J₂/4−J₋₂/4],
    Jᵢ=exp(−π(u²+(v−i)²)/t)      (i is a real index).

The transform follows directly by expanding the sine square. The modular
identity μ[K]=μ[𝓢K] holds as in README.md with initial Gaussian at z=w=t
instead of z=w=1. Write μ⁰ for evaluation on unshifted real coordinates of
the *same* primaries and four signed vacuum terms, with the same sign
averaging. This is not assumed to be a modular measure.

For a single choice of signs the straight segment from Z⁰=(u⁰,v⁰) to
Z=(u,v) has length ≤d by the parallelogram identity. At any point W
of this segment, |Im W|≤d and |Re W|²≥Δ−d². The latter follows from
2Δ=|Z⁰|²≤2|Re W|²+2d². We claim

    |μ⁰[K−𝓢K]| ≤ 1000 d t^(−2) (P(t/4)+4).                 (A)

Here P is the positive thermal sum of README.md. Indeed, writing
X=|Re W|, the gradient norm of K is at most

    (4π+2πt(X+d)) exp(4πd+πtd²) exp(−πtX²).

Use X exp(−πtX²/2)≤1/√t, t,d≤1, and both
exp(4πd+πtd²), exp(πtd²/2) <3. This is at most
230 exp(−πtΔ/2). For the gradient of Jᵢ put Y=|Re W−(0,i)|.
Its norm is at most

    (2π/t)(Y+d) exp(πd²/t) exp(−πY²/t)
       ≤ (40/t) exp(−πY²/(2t)),

using exp(πd²/t)<3 and Y exp(−πY²/(2t))≤√t.
If Δ≥18 then Y≥√(2Δ)−3≥√(Δ/2). Otherwise exp(πtΔ/2)<3.
Thus the gradient of 𝓢K is bounded by
120 t^(−2) exp(−πtΔ/2). Integration along the segment and summation
prove (A), including the imaginary-momentum and signed null cases.

## 2. The four scalar contributions at the dual peaks

Assume at least three nonvacuum scalar copies in the claimed interval.
They combine with the +1 vacuum subtraction at (h,h̄)=(1,1) to give
four positive scalar summands there. For each, the two same-sign choices
give u⁰=0, v⁰=±√(2Δ), within η of ±2 since
|√(2Δ)−2|=2|Δ−2|/(√(2Δ)+2). Hence **each** contributes at least
exp(−πη²/t)/(8t) in absolute magnitude to the negative peaks of
μ⁰[𝓢K]. These four contributions cancel the origin term 1/(2t)
up to at most πη²/(2t²), by 1−exp(−x)≤x. All other negative peaks
from positive weights can only help.

The remaining positive central peaks cost at most
(P(1/t)+exp(−4π/t))/(2t), from the nonvacuum states and (1,1).
The two negative vacuum weights at (1,0),(0,1) have distance squared
at least 2 to the side peaks and cost at most exp(−2π/t)/t together.
All four vacuum terms vanish on unshifted K. Therefore, by (A),

    Σ_nonvac dⱼ average K(u⁰,v⁰) ≤ B,
    B = 1000 d t^(−2)(M+4) + πη²/(2t²)
         + (M+3)t^(−1) exp(−2πg(1/t−t/4)),               (B)

where M=6/(t/4) bounds P(t/4) by thermal S as in README.md:
D<1/2 and exp(4πa(4/t−t/4))<3. In (B) we also used
P(1/t)≤exp(−2πg(1/t−t/4)) P(t/4).

The endpoint arithmetic gives 3B<δ². Each nonzero multiplicity is ≥1.
For every signed primary projection with Δ≤E, nonnegativity,
sin²(πx)≥4 dist(x,ℤ)², and exp(2πtE)<3 imply

    dist(2u⁰,ℤ)² ≤ exp(2πtE) B ≤ 3B < δ².

The approximating integer cannot be zero when u⁰≠0: for spin zero
then |u⁰|=√(2Δ)≥√(2g), and for nonzero spin |u⁰v⁰|≥1 implies
|u⁰|≥1/√(2E). Both exceed δ. This proves the localization hypothesis
with the single λ=2, without assuming any preassigned lattice of states.

## 3. Exclusion and uniformity

Apply the G test of README.md with λ=2 (it already catches the null
terms), k=5, R=10, Q=(δ+2d)/(1−δ−2d), s=1/(10N) as thermal
parameter and M'=6/s. Again P(s)≤M'. We use the pointwise proof before
introducing r, with W₀=(Re u)²+(Re v−Y)², |Y|≤10. On Δ≤E and the
null terms, it bounds |G| by 15 Q^10, since
exp(π(2d²+2Rd))<3 and (1+W₀)³ exp(−πW₀)≤1.
There is weight ≤exp(2πsE)M'<3⁵M' below E.
On Δ>E, √W₀≥√(2Δ−4a)−R≥(1.4−0.4)√Δ.
Thus |G|≤120 exp(−πΔ/2) by (1+W₀)³ exp(−πW₀/2)≤8.
Modularity and the negative origin estimate in README.md would force

    a/[5·60⁵] ≤ 15(3⁵M'+3) Q^10
                 +120M' exp(−2π(1/4−s)E).               (C)

At N=100 this fails by a factor >10²⁰ using elementary rational
bounds. For clarity, the two exponentials at the ends of (B) and (C)
are each <10^(−4N): their negative log magnitudes exceed
(12/5)·4N for N≥100, and exp(12/5)>10 by the positive Taylor
partial sum through degree 7. All thermal bounds used above hold for
N≥100: D is bounded by a linear factor times a decreasing exponential
with exponent of magnitude at least 0.3N (use g−2a≥0.009,
1/s−s≥9N and 4/t−t/4≥799N); the positive thermal exponent is
bounded by a constant times N·10^(−N). The direct gradient estimates
and lower bounds on E improve with N.

With these substitutions the three terms in 3B/δ² are bounded by
their respective N=100 upper bounds times at most
(N/100)³·10^(−0.18(N−100)), since d/δ²=2·10^(−0.2N) and
η²/δ²=10^(−0.18N). Similarly Q(N)≤Q(100)·10^(−0.15(N−100)).
After division by a, both terms on the right of (C) are bounded by
their endpoint upper bounds times at most
(N/100)·10^(−0.5(N−100)). Both comparison factors decrease from
one by logarithmic differentiation. The contradictions thus hold for
every real N≥100.

## Exact remaining obstruction

A torus spectrum of gap ≥0.01 may have fewer than three scalar copies
around 2, or may have three which split on a scale larger than a^(6/25).
Even Huang's claimed boundary classification does not force this
cluster. For example, the allowed c=1 average of radii 1 and √2 has
only one long scalar at Δ=2 after subtracting the vacuum, and gap 1/4.
In the notation of Huang's (3.3)–(3.5) the multiplicity there is
m_R+m_t−1, equal to three only when **both** radii are 1 or 2.
These are formal boundary spectra, not assertions of actual CFTs.
For three converging copies, a displacement η=1/log(1/a) would still
satisfy fixed-window convergence but need not satisfy (B) at the
tolerance used here. This illustrates the information loss, not a
construction of such a modular sequence.

Huang [§7, Prop. 7.5 and Remark 7.6](https://hexagonmath.org/pdf/2611.00300v1)
offers an unbounded search for each **fixed** finite set of tests and
fixed tolerance. Its termination invokes the c=1 classification in §3,
notably the reduction of [Eberhardt–Levine](https://arxiv.org/abs/2609.16111).
It supplies no comparison between the returned threshold and a tolerance
or window chosen as a function of a. Even applying it to successively
shrinking tolerances γ gives an unknown sequence of cutoffs aγ;
one would need a nonempty range where a≤aγ and γ≤a^(6/25), i.e.
aγ≥γ^(25/6), not just aγ>0. The more elaborate propagation and
collision analysis in Huang §§5–6 is aimed at just this kind of
difficulty and is not replaced or certified in full here.

### Dependency cross-check

The compactness step needs only a fixed small thermal parameter for a
uniform state bound on each fixed-energy interval (P(s)≤6/s above,
or a smaller s for smaller g) and a diagonal subsequence; smaller inverse temperatures
(higher temperatures) control each derivative tail. Integer weights then preserve
counts in windows whose edges miss the limit. This argument does not
preserve a rate or a moving window. Passing to the boundary measure
does allow h or h̄ to reach zero, so one cannot simply impose
nondegenerate c=1 physical CFT data on that limit.

I checked the hypotheses of Huang Prop. 3.1 against
[Eberhardt–Levine §3, Theorem 3.1 and the text after (150)](https://arxiv.org/html/2609.16111v1).
The atomic coefficients in the signed momentum plane become integers
after multiplying by four. The long weights are positive apart from the
two negative vacuum monomials in the complete measure. Thermal S at
a=0 thus gives total variation in a radius-B ball O(B²) for B≥1 by
testing y=B⁻². The Fourier identity extends at a=0 to Schwartz tests
by Hermite expansion and this polynomial growth. The cited reduction
explicitly says that positivity through the Narain-comb step is used
only for the density bound, and uniqueness of vacuum is not yet needed.
I found no missing parity assumption in Huang's use of that reduction;
this is a dependency check, not a reproof of the crystalline theorem.

For distinct radii r≥1 in such a finite combination, a prime p larger
than every radius squared isolates the spin-p monomial with projections
(r,p/r) when r>1: the only other possible radii would be r/p, p/r,
or 1/r, all outside the list. For r=1, the chiral monomial with
projections (p,p) similarly excludes the alternatives p,1/p. Each
isolated coefficient equals twice the radius weight and is a nonnegative
integer. Their weights sum to one by the origin coefficient, hence the
equal-weight pair, allowing repetition. The scalar (1,1) long count
then follows by checking the four axial projections ±2. Neither this
arithmetic nor the compactness argument selects the desired two radii
or bounds scalar splitting.
