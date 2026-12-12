# No scalar mass on intermediate multiplicative bands near one

We use the large-prime refinement of
[1304](../near-c1-prime-block-padded-excess-1304/README.md) at **real
temperatures**. The proof of the low-energy conclusions is independent
of any local counting asymptotic. A separate final section extends the
sharp local law of [1302](../near-c1-crossover-local-law-1302/README.md)
to the intermediate scale.

## 1. Model, conclusions and scope

Take $a=(c-1)/24\downarrow0$, $\tau=x+iy$, $y>0$, and assume

    V(x,y)=|1−exp(2πiτ)|²,
    F(x,y)=V(x,y)+∫ exp(−2πyΔ+2πixJ) dμₐ(Δ,J),
    H(τ)=exp(4πay) F(x,y),
    H(τ+1)=H(τ),     H(τ)=|τ|⁻¹ H(−1/τ),     F(0,1)≤M uniformly.

The measure $\mu_a$ is nonnegative on $\Delta>0$ with integral spin
$J$, $\Delta\ge|J|$ and absolute thermal convergence at all $y>0$.
Write $\mu_a^0$ for its scalar part ($J=0$). No spin reversal is assumed.

**Theorem.**

1. For every scale $\varepsilon\to0$ with $a/\varepsilon\to0$, and
   any fixed $0<b<B<\infty$,
   $\mu_a^0([b\varepsilon,B\varepsilon])\to0$.
   This does not by itself control a union of arbitrarily many bands.
2. At scale $a$, let $\lambda$ be any subsequential weak limit of the
   scalar thermal measure $e^{-2\pi\Delta}\mu_a^0$ pushed forward by
   $u=\Delta/a$ to $[0,\infty]$. Excluding its possible atom at
   infinity, put $L=\lambda([0,\infty))$. Then
   $\int_{[0,\infty)}u\,d\lambda\le 2(1+L)$.
3. Suppose **in addition** the scalar spectrum is a counting measure
   with positive integer multiplicities. There exists a fixed
   $0<\gamma<1$ such that, for all sufficiently small $a$, every
   scalar below $\gamma$ has $\Delta\le(3+2M)a$. If $n_a$ counts
   these scalars including multiplicities, then
   $\sum_{\Delta<\gamma}\Delta/a\le2(1+n_a)+o(1)$, again counting
   multiplicities. In particular, for each such $a$ the nonvacuum
   gap is at least $\gamma$, or is at most $(4+o(1))a$.

The alternatives may vary with $a$. We do **not** prove that a
scalar approaching zero exists or that a fixed gap is impossible.
The hypotheses concern the ordinary vacuum plus the stated positive
remainder, not general signed null subtractions.

For conventions and numerical gap bounds see
[Benjamin et al., arXiv:2611.07011v1, (5)–(12)](https://arxiv.org/html/2611.07011v1).
[Huang, Hexagon 2611.00300v1](https://hexagonmath.org/2611.00300v1)
claims qualitative gap closure in a different class, including parity,
integrality and no nonvacuum states saturating the unitarity bound.
The host labels that preprint primarily AI-generated with partial
human understanding. We neither rely on nor independently verify that
claim. Our bounded-population assumption is explicit.

## 2. A scalar limit at a variable scale

Let $\varepsilon\to0$ with $a/\varepsilon\to\alpha\in[0,\infty)$.
Along any sequence, pass to a subsequence on which
$e^{-2\pi\Delta}\mu_a^0$ pushed forward by $u=\Delta/\varepsilon$
converges weakly on the compact interval $[0,\infty]$ (coordinate
$u/(1+u)$). Such a subsequence exists because the mass is at most
$M$. Let $\lambda$ denote this limit, $L$ its mass on finite $u$,
and $\omega$ its restriction to finite $u$ plus a unit atom at zero
for the vacuum. Define

    T(t)=∫ exp(−2πt(u−2α)) dω(u),       t≥0,     T(0)=1+L.

No atom at infinity is used, even at $t=0$.

For any fixed modulus $Q\ge2$, residue $r$ and $t>0$ we have

    D_{Q,r}(t) = Σ_{d|Q} (c_d(r)/d) T(t/d²) ≥ 0,                 (1)
    c_d(r) = Σ_{0≤l<d, gcd(l,d)=1} exp(−2πirl/d).

Indeed set $s=\varepsilon/t$ and sum $sH(j/Q+is)$ over
$0\le j<Q$ with factors $e^{-2\pi irj/Q}$. The measure part is
nonnegative by spin projection and the vacuum is $O_Q(s)$.
For $j/Q=l/d$ reduced, the modular equations give

    s H(l/d+is) = H(k/d+i/(d²s))/d,       −kl−hd=1

by the determinant-one matrix with rows $(k,h),(d,-l)$. The dual
vacuum tends to $e^{4\pi\alpha t/d^2}$ before division by $d$.
After extracting the thermal weight, a dual scalar has kernel

    exp(4π(a/ε)t/d²) exp(−2π(t/d²−ε)u).

This converges uniformly on the compactified interval to
$e^{-2\pi t(u-2\alpha)/d^2}$, zero at infinity: convergence is uniform
on bounded sets and the exponential tails are uniformly small as
eventually $t/d^2-\varepsilon\ge t/(2d^2)$. Nonzero spins have
$u\ge1/\varepsilon$ and are negligible by the same bound and thermal
mass, irrespective of phase. This proves (1) with **the same**
$\omega$ for all fixed moduli, residues and positive $t$.

## 3. Removing the constant and taking the first moment

At $Q=2$, the two coefficients in (1) are
$T(t)\pm T(t/4)/2$, so their average is exactly $T(t)$.
For odd squarefree $P$ refine to $Q=2P$ and average the two
classes $1$ and $1+P$. For $d\mid P$, their Ramanujan sums at
$d$ both equal $\mu_{\rm ar}(d)$, the arithmetic Möbius function.
At $2d$ they are opposite and cancel. Indeed for coprime moduli
$m,n$ the units modulo $mn$ are precisely $nj+mk$ for units
$j,k$ modulo $m,n$, giving multiplicativity, and $c_p(1)=-1$
for a prime $p$. Thus

    Σ_{d|P} μ_ar(d) T(t/d²)/d ≥ 0.                              (2)

Choose finite squarefree $P=P_B$ with primes all $>B>2$ and
$\prod_{p\mid P}(1-1/p)<1/B$. They exist because the reciprocal
Euler product through $Y$ dominates the harmonic sum through $Y$,
and deleting finitely many primes costs only a constant factor.
These blocks enter (2) **after** the spectral limit.

For fixed $v\ge-4\pi t\alpha$ put

    G_P(v)=Σ_{d|P} μ_ar(d) [exp(−v/d²)−1]/d.

Then $G_{P_B}(v)\to e^{-v}-1$ by the $O_v(\sum_{d>B}d^{-3})$
tail. Uniformly for negative $v$ in this range the absolute sum
is bounded by $(e^{4\pi t\alpha}-1)\sum_{d\ge1}d^{-3}$ by the
power series. For $v\ge0$, $1-e^{-v/d^2}$ decreases from at most
one toward zero, and

    |Σ_{d|P, d≤Y} μ_ar(d)/d| ≤ 2

for all $Y>0$. Indeed replacing $Y/d$ by its floor in the
corresponding sum multiplied by $Y$ costs at most $Y$ and gives
the count of positive integers through $Y$ coprime to $P$.
Partial summation therefore gives $|G_P(v)|\le2$ for $v\ge0$.

The constant contribution to (2) is
$T(0)\prod_{p\mid P}(1-1/p)\to0$. Apply dominated convergence
to the remaining integral of $G_P(2\pi t(u-2\alpha))$ against
$\omega$. We obtain $T(t)\ge T(0)$ for all $t>0$, or

    ∫ (1−exp(−2πtu))/(2πt) dω(u)
       ≤ (1+L)(1−exp(−4παt))/(2πt).

Fatou's lemma along $t\downarrow0$ applies to the **nonnegative**
integrands without any prior first-moment bound. Thus

    ∫ u dω(u) ≤ 2α(1+L).                                       (3)

Taking $\varepsilon=a$ gives part 2. If $\alpha=0$, all finite
mass is at zero. By the closed-set bound for weak convergence,
the weighted mass on $[b,B]$ tends to zero, and removing the
weight costs at most $e^{2\pi B\varepsilon}$. Since every sequence
has such a further subsequence, part 1 follows.

## 4. Individual levels require a mass floor

Let $C=3+2M$. If no $\gamma$ as in part 3 exists, there are
$a_j\to0$ and scalars $\Delta_j\to0$ with $\Delta_j>C a_j$.
Pass to a subsequence with $\Delta_j/a_j\to u\in[C,\infty]$.
If $u=\infty$, part 1 at $\varepsilon_j=\Delta_j$ contradicts
their mass at least one. For finite $u$, every compactified weak
sublimit at scale $a_j$ has mass at least one at $u$, by applying
the closed-set bound to shrinking fixed neighborhoods in succession.
That contradicts (3) since $u>2(1+M)$. This proves the uniform
separation.

Now $n_a\le e^{2\pi Ca}M$ eventually. From any sequence take a
further one on which $n_a=n$ is fixed and the ordered $n$ ratios
$\Delta/a$ converge in $[0,C]$, with repetitions. The other
scalars have $\Delta\ge\gamma$ and escape to infinity in the
compactification. Passing also to a weak sublimit yields exactly
the $n$ limiting unit atoms at finite $u$, so (3) bounds their
sum by $2(1+n)$. This gives the claimed $o(1)$ statement by
subsequences. If $n_a\ge1$ the least ratio is at most
$2(1+1/n_a)+o(1)\le4+o(1)$. Otherwise all scalars have
$\Delta\ge\gamma$ and all nonzero spins have $\Delta\ge1$.

## 5. Intermediate-scale sharp windows

There is also a local consequence on the **same** scalar subsequence
of §2. For fixed $Q,r$, $\varepsilon X\to\xi\in(0,\infty)$,
and fixed $b<c'$, the limit of

    μₐ([X+b√X,X+c′√X], J≡r mod Q) / √X

is $(2\pi/Q)(c'-b)$ times

    Σ_{d|Q} (c_d(r)/d) ∫ 𝒥(4π²ξ(u−2α)/d²) dω(u),               (4)
    𝒥(v) = Σ_{j≥0} (−v)^j/(j!)².

Here is the scale change in the proof of 1302, §§2–3. Retain
$s_0=1/(16Q^2)$, $K=2\lceil\pi s_0X\rceil$,
$s=K/(2\pi X)$ and arbitrary $\sigma\to s_0$. The exact shifted
moment uses $\Delta-2a$, **not** $\Delta-2\varepsilon$. Its dual
argument $x=2\pi(\Delta-2a)/(d^2\sigma)$ satisfies

    Kx = 4π²(εX)(u−2a/ε)s/(d²σ).

On compact $u$ ranges the finite Laguerre series hence gives the
kernel in (4) by the same factorial domination, with thermal
reweighting tending to one. For the tails use 1302 (2): for
$\Delta\ge R>1$ the weighted response is at most $2e^{-6\pi R}$
eventually. For $\Delta\le R$ and $u\ge U>4(1+\alpha)$, eventually
$u-2a/\varepsilon\ge u/2$, so $Kx\ge c u$ for fixed $c>0$.
The bound there is
$e^{2\pi R}(4/(K+1)+3/(2cU)^{1/4})$. Choose $R$, then $U$, then
$K$ large. Thus uniform convergence on the compactification holds,
including at infinity, and nonzero dual spins again disappear. This
gives (4) for the normalized gamma moments of 1302. Its §3 tilt
$s-\theta/(2\pi\sqrt X)\to s_0$ and tightness proof are unchanged:
they require convergence for every $\sigma\to s_0$, $X\to\infty$
and $2a/\sqrt X\to0$, all satisfied here. This proves the sharp
interval formula.

In particular for $a/\varepsilon\to0$, (3) makes (4) exactly
$(1+L)\sum_{d\mid Q}c_d(r)/d$. With integer scalar multiplicities
one may replace $L$ by the actual $n_a$ in this asymptotic formula
with error $o(1)$, since all scalars below $\gamma$ collapse to
$u=0$ and the rest escape to infinity on this scale.

Run `python3 verify.py` for finite algebraic checks. The spectral
limits and quantifiers are proved above.
