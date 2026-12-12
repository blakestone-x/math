# Tilted thermal moments detect integrality and the first defective energy

## 1. An exact criterion

Let $\mu$ be any nonnegative Borel measure of nonvacuum states on
$\Delta>0$, $J\in\mathbb Z$, $|J|\le\Delta$, with
$\int e^{-2\pi y\Delta}d\mu<\infty$ for each $y>0$. By an integral
spectrum we mean a locally finite counting measure on pairs
$(\Delta,J)$, allowing positive integer multiplicities. In particular
this excludes a continuous or singular continuous part.

For $|\xi|\le1/2$ set $u=\Delta+\xi J$ and define

    p_m(ξ) = ∫ exp(−2πm u) dμ,             m=1,2,…
    e₀(ξ)=1,    k e_k(ξ) = Σ_{m=1}^k (−1)^(m−1) p_m(ξ) e_{k−m}(ξ).

These are thermal tests. In the conventions of
[1340](../near-c1-integer-tail-fixed-gap-1340/README.md) one may
compute $p_m$ from the continuation of the **nonvacuum** part
$F(x,m)-V(x,m)$ in $x$ to $i m\xi$. The Fourier integral is
holomorphic for $|\operatorname{Im}x|<m$ by thermal domination.
This is not substitution of a complex variable into an absolute
value. The proof does not need modularity, parity, discreteness or
a gap assumption.

**Theorem.** The spectrum is integral if and only if

    e_k(ξ) ≥ 0   for all k≥1 and ξ in {0,1/2,1/3,1/4,…}.          (1)

It suffices that, for each listed tilt, the inequalities hold from
some order onward, even with a different starting order at each tilt.

More precisely, let $\lambda_\xi$ be the pushforward by $u$ and define

    b_ξ = sup{ b≥0 : λ_ξ restricted to 0<u<b is a counting measure }.

Restrictions here are locally finite even up to any bounded energy
by $u\ge\Delta/2$ and thermal convergence. Then

    limsup_{k→∞} (max(0,−e_k(ξ)))^(1/k) = exp(−2π b_ξ),          (2)

with right side zero for $b_\xi=\infty$. Thus every failure of
integrality produces infinitely many negative coefficients on at
least one of the listed rays. The defect energy in (2) belongs to
the **projection**: a sum over colliding states can be integral
even when the underlying masses are fractional.

## 2. Proof on one projection

Fix a tilt and push $\lambda_\xi$ forward further by $r=e^{2\pi u}$,
calling the result $\nu$. It is supported on $r>1$ in the measure
sense, with $\int r^{-1}d\nu=p_1<\infty$. Consider

    D(z) = exp ∫ log(1+z/r) dν(r).

The principal branch defines a nonvanishing holomorphic function
on $\mathbb C\setminus(-\infty,-1]$. Indeed bounded $r$ intervals
carry finite mass and the tail is locally uniformly $O(1/r)$ inside
the integral. Expansion for $|z|<1$ and logarithmic differentiation
give exactly $D(z)=\sum_{k\ge0}e_k z^k$ and

    D′(z)/D(z) = ∫ dν(r)/(z+r).                                  (3)

We claim the Taylor radius is $R=e^{2\pi b_\xi}$. For any
$1<s<e^{2\pi b_\xi}$ the part with $r<s$ gives a finite product
of factors $(1+z/r)$ with integer repetitions, and the rest is
holomorphic in $|z|<s$. This proves the lower bound, including
the entire case; for $b_\xi=0$ use the original unit disk.

Conversely suppose $D$ extends holomorphically to $|z|<s$ for
some $s>1$. The continuation is real on the real diameter by its
Taylor coefficients. On any closed interval $[A,B]\subset(0,s)$
with $D(-x)\ne0$ throughout, the negative imaginary part of
$D'(-x+i\epsilon)/D(-x+i\epsilon)$ tends uniformly to zero as
$\epsilon\downarrow0$. By (3) its integral over that interval is

    ∫ dν(r) ∫_A^B ε/((r−x)²+ε²) dx.

The inner integral tends to $\pi$ on $A<r<B$. Positivity, Tonelli
and Fatou give $\nu((A,B))=0$. Countably many such intervals
cover the complement of the reflected zeros in $(0,s)$. The zeros
are isolated since $D(0)=1$. Thus there is no hidden diffuse part,
even singular continuous, and no accumulation of mass points near
$r=1$ inside this disk. At a reflected zero $r_0$, split off
$\nu(\{r_0\})/(z+r_0)$ in (3). The other terms are holomorphic
near $-r_0$ by isolation and the $1/r$ tail. The residue on the
left is the positive integer order of the zero. This proves the
upper bound on the radius by applying the argument on every
smaller disk. It does not require a global finite mass.

Split the series into the difference of the series of positive and
negative parts. If $R<\infty$, both parts have radius at least $R$
and at least one has radius exactly $R$. If only one did, it would
continue holomorphically through **positive** $R$ because $D$ does
and the other part is regular there. This contradicts the
Vivanti–Pringsheim principle: a nonnegative-coefficient series of
finite positive radius $R$ is singular at $R$. For completeness,
if regular there, expand about $x=R-h>0$ for small $h>0$. The
expansion converges at $x+2h$ because a disk of radius $3h$ about
$R$ can be taken in the continuation domain. Substituting the
termwise derivatives at $x$ and regrouping nonnegative summands
by the binomial theorem gives convergence of the original series
beyond $R$, impossible. Thus both radii equal $R$ and (2) follows
from Cauchy–Hadamard. When $R=\infty$ both parts are entire and
(2) also holds.

An integral projected spectrum gives $D$ as a convergent product
of linear factors with positive slopes, hence all coefficients
are nonnegative. Conversely even eventual nonnegativity forces
$b_\xi=\infty$ by (2). This establishes the test for one projection.

## 3. Spin collisions and overlapping windows

Apply the untilted test first. It forces a counting measure on
dimensions, so there are finitely many distinct dimensions below
each finite bound. Since only finitely many spins can occur at a
given dimension, $\mu$ itself is atomic, but its spin splits might
still be fractional. Fix one occupied pair $(D_0,J_0)$. At any
listed tilt a pair projecting to the same value must have
$\Delta\le3D_0$, since $u\ge\Delta/2$ and
$D_0+\xi J_0\le3D_0/2$. There are only finitely many such pairs,
and each distinct pair forbids at most one tilt by collision.
Choose one of the infinitely many listed positive tilts outside
this finite set. Its projected mass equals the original individual
mass, hence is integral. This proves (1) in both directions.

The tests have a simultaneous-window interpretation. For bounded
nonnegative functions $f_1,\ldots,f_k$ of finite $\mu$ integral,
integer multiplicities imply

    Σ_{π} ∏_{B∈π} [ (−1)^(|B|−1) (|B|−1)! ∫ ∏_{i∈B} f_i dμ ] ≥ 0,

where $\pi$ runs through set partitions of $\{1,\ldots,k\}$.
Indeed the left side is the coefficient of $z_1\cdots z_k$ in
$\exp\int\log(1+\sum_i z_i f_i)d\mu$, by the formal expansion
through degree $k$. For counting measures the product over
individual copies counts distinct assignments with nonnegative
weights. Truncation and convergence of every displayed integral
justify the formula also for infinitely many copies. For window
indicators this uses the masses of **intersections**, not just
bounds on separate counts. For all functions equal to
$e^{-2\pi(\Delta+\xi J)}$ it gives $k!e_k(\xi)$.

## 4. Provenance and scope

The window-integrality motivation comes from
[Benjamin, Langhoff, Li and Thaler, (1)–(3), (17)–(20)](https://arxiv.org/html/2611.07011v1).
The recursion and the positive counting direction are classical
Newton identities for elementary symmetric functions, as in the
[fermionic partition-function formulation, (24)](https://arxiv.org/pdf/1802.02555#page=4).
For the classical analytic ingredients see
[Pringsheim's discussion of the real singularity criterion, pp. 95, 100–101](https://publikationen.badw.de/de/020117527/020117527.pdf#page=2)
and [Stieltjes, *Recherches sur les fractions continues*, §39](https://www.numdam.org/item/AFST_1894_1_8_4_J1_0.pdf#page=73).
The forms needed here, including the locally finite extension of
the inversion argument, are proved above. No priority claim is made.

The criterion does not exclude all integral fixed-gap spectra.
It gives necessary and sufficient inequalities on a specified
positive measure. It is not legitimate to infer a universal
noninteger window from the particular examples in 1340.

Run `python3 verify.py` for exact finite checks.
