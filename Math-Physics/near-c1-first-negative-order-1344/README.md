# When does the first tilted Newton inequality fail on the integer-tail family?

## 1. Result and exact scope

Use the positive discrete real-weight **examples** of
[1340](../near-c1-integer-tail-fixed-gap-1340/README.md) with the
fixed choices below. Put $a=(c-1)/24\downarrow0$. For their nonvacuum
measure $\mu_a$ consider the thermal Newton tests

    p_m(a,ξ)=∫ exp(−2πm(Δ+ξJ)) dμₐ,
    e₀(a,ξ)=1,    k e_k(a,ξ)=Σ_{m=1}^k (−1)^(m−1) p_m(a,ξ) e_{k−m}(a,ξ).

We use the fixed base temperature shown here. For integral spectra
all these coefficients are nonnegative: they are elementary symmetric
functions of the individual Boltzmann weights. The proof below uses
only this necessary direction, not a converse.

**Theorem.** Let $k_*(a)$ be the first order $k\ge1$ for which
$e_k(a,\xi)<0$ at some $|\xi|\le1/2$. Then

    k_*(a) ∼ √(2 log(1/a)).

Here and below logarithms are natural. The same asymptotic holds if
one tests only $\xi=0$, or any subset of these tilts containing zero.
The statement means that for each fixed $0<\epsilon<1$, eventually
all orders through $(1-\epsilon)\sqrt{2\log(1/a)}$ are **positive**
simultaneously for the whole interval of tilts, but a negative
coefficient occurs already at zero tilt by order
$(1+\epsilon)\sqrt{2\log(1/a)}$.

This is a limitation on finite-order tests, even when the high-energy
tail consists entirely of integer weights. It is not a bound on
all modular spectra, on sharp windows, or on a test allowed to vary
the base temperature with $a$. In particular the scalar window of
1340 itself has nonintegral mass for small $a$.

### Choices in 1340

Fix its low mesh independently of $a$, with a **fixed** subdivision
of the first scalar radial interval $[1/2,3/2]$. Take the mesh parameter
small enough and the high cutoff constant large enough that the
circle correction in 1340 §5 satisfies $|\beta|\le a$. This is
permitted: 1340 (4) bounds it by $B_0(D_{\rm lo}+D_{\rm hi})$ where
$D_{\rm lo}\le(3/2)\epsilon_{\rm mesh}Ka$ and $D_{\rm hi}$ can be made
at most any prescribed positive multiple of $a^3$. Keep these choices
fixed. No uniqueness of the compact fixed point is needed.

## 2. Uniform perturbation bounds

The reference measure $\mu_0$ is the nonorigin self-dual circle
(one copy at each vector $(m,n)\ne(0,0)$ with
$\Delta=(m^2+n^2)/2$, $J=mn$), minus one scalar unit at $\Delta=2$,
plus one unit at $\Delta=1$ for each $J=\pm1$. This is a positive
integer measure, with four lowest copies at $(1/2,0)$. Define

    D_{a,ξ}(z)=exp ∫ log(1+z exp(−2π(Δ+ξJ))) dμₐ.

For $|z|\le1$, $|\xi|\le1/2$, the argument added to 1 has modulus
at most $e^{-\pi\Delta}\le e^{-\pi/2}$. Thus the principal branch
is analytic there, and the coefficients are precisely $e_k(a,\xi)$
by the logarithmic derivative. The same holds at zero parameter.
We claim

    sup_{|z|≤1, |ξ|≤1/2} |D_{a,ξ}(z)−D_{0,ξ}(z)| = O(a).       (1)

We also need a stronger estimate **after removing the lowest atom**.
The minimum dimension is $d_a=1/2+2a$. Its only source is the
four lowest circle vectors with coefficient $\alpha=\alpha_0+\beta$.
By [1335](../near-c1-selfdual-fixed-gap-1335/README.md) §2 the
function $h_*$ there is $O(a)$ on $(0,1/2]$ and is at least
$0.4\cdot8\pi^2 a$ there (use the displayed bound for $(t h_*)'$
and integrate from zero). Thus $\alpha_0=1+\int_0^{1/2}h_*$ and
$|\beta|\le a$ give

    mass at d_a = 4 + ηₐ,               ηₐ=4(α−1)=Θ(a)>0.

All remaining dimensions are separated from $d_a$ by some fixed
$h>0$. Indeed the first scalar mesh midpoint is a fixed positive
distance above $1/2$ in shifted energy $E=\Delta-2a$, and the cutoff
$R>10$ does not cut the first cell. The next circle dimensions,
spinning levels and other separate atoms are at least 1 in dimension.
Reduce $h$ if necessary so it works also at $a=0$.

Write $d_0=1/2$, $\eta_0=0$ and normalize the lowest Boltzmann weight
to one:

    G_a(z) = D_{a,0}(exp(2πd_a)z) = (1+z)^(4+ηₐ) H_a(z).

Here the identity is initially near zero and $H_a$ is defined by
the same exponential of the log integral, omitting the bottom atom
and using $\Delta-d_a$ in place of $\Delta$. For any one fixed
$1<\rho<e^{2\pi h}$ we have

    sup_{|z|≤ρ} |H_a(z)−H_0(z)| = O(a),         H_0(−1)>0.      (2)

Here are details of both estimates. The densities $g$ before transport
in 1340 have $\sum_J\int e^{-\pi E} g_J(E)dE=O(a)$. This is the
same proof as 1340 §2 at height $1/2$ instead of 1: the nonidentity
primitive sums before radius subtraction cost $O(a)$ at any **fixed**
height by [1326 §2](../near-c1-scaled-scalar-converse-1326/README.md),
[1328 §1](../near-c1-scaled-scalar-strict-1328/README.md) and 1335 §1,
the combined densities are positive and the subtraction decreases
them. The transported density input $f\le3g/2$ thus has the same
bound. In every packet or cell the change of energy is at most one;
hence the transported contribution of this source to the same
thermal norm is still $O(a)$. Even when mixed with a circle atom,
a packet's centroid mass can be accounted for in the proportions
of its source components.

The high circle part itself has thermal mass
$O(e^{-\pi R/2})=o(a)$ at this temperature by Gaussian summability
at half the exponent; its transport preserves this estimate up to
a constant. The remaining circle weights differ by a factor
$\alpha=1+O(a)$ from the reference and have dimensions raised by
$2a$. The finite separate adjustments in 1340 §2 have locations
shifted by $O(a)$ from the corresponding limiting signed terms:
the two scalar adjustments tend to a net minus one at 2, and the
spin-one pair tends to dimension 1.

For (1) and (2) the logarithm integrands and their derivatives in
dimension are bounded by a fixed multiple of $e^{-\pi\Delta}$
on the indicated disks and relevant supports, by the strict margins
from the branch point. For (2) the common shift $d_a-d_0=2a$ also
costs at most this derivative bound times $2a$ along corresponding
terms, taking the normalized dimensions along the segment between
the two endpoints. The preceding estimates give $O(a)$ differences
of the log integrals, which are uniformly bounded, hence (1) and (2)
upon exponentiation. The residual product at $a=0,z=-1$ is positive
by the fixed separation and convergence of the log sum.

## 3. The reference coefficients

The reference counting function through dimension $T$, including
multiplicity, is $2\pi T+O(1+\sqrt T)$: compare the union of unit
squares centered at lattice points in a disk of radius $\sqrt{2T}$
with disks whose radii differ by $\sqrt2/2$; the atomic adjustments
cost $O(1)$. The $j$-th smallest dimension is thus
$j/(2\pi)+O(1+\sqrt j)$. Select the first $k$ copies. Every complete
shell has total spin zero, and in a partial last shell we can choose
the copies so the sum of $\xi J$ is nonpositive by spin symmetry.
Keeping just this product in the elementary symmetric coefficient,

    e_k(0,ξ) ≥ exp(−k²/2−O(k^(3/2)))                            (3)

uniformly for the indicated tilts.

For the opposite bound on $G_0$ let $x_j=2\pi(\Delta_j-d_0)$.
Then $N(t)=\#\{j:x_j\le t\}=t+O(1+\sqrt t)$ for $t\ge0$ and

    log G₀(exp k) = Σ_j log(1+exp(k−x_j))
                  = ∫₀^k N(t)dt + O(k+1)
                  = k²/2 + O(k^(3/2)).

Indeed the terms through $k$ differ from $(k-x_j)_+$ by at most
one each, and the remaining sum is bounded by
$\sum_{m\ge0}e^{-m}N(k+m+1)=O(k+1)$. Positivity gives

    [z^k] G₀(z) ≤ exp(−k²/2+O(k^(3/2))).                        (4)

By Cauchy's estimate in (1) each coefficient differs from its
untilted-parameter-limit counterpart at the **same tilt** by $O(a)$,
uniformly in $k$ and $\xi$. Put $L=\log(1/a)$. For
$1\le k\le(1-\epsilon)\sqrt{2L}$, (3) is bounded below by
$\exp(-(1-\epsilon)^2L-O(L^{3/4}))$, which dominates $a$.
This proves the required simultaneous positivity.

## 4. The first negative order

We show in the joint limit $a\downarrow0$, $k\to\infty$,
$\eta_a\log k\to0$ that

    [z^k](G_a−G₀)
          = (−1)^(k−5) 24 ηₐ k⁻⁵ (H₀(−1)+o(1)).                (5)

Write $B_n(\eta)=[z^n]((1+z)^{4+\eta}-(1+z)^4)$.
For $n\ge5$ and $0<\eta\le1/2$ the exact binomial product is

    B_n(η) = (−1)^(n−5) η ∏_{i=1}^4(i+η) · (n−5)!/n!
                      × ∏_{j=1}^{n−5}(1−η/j).

Hence $|B_n(\eta)|\le C\eta(n+1)^{-5}$ with an absolute constant,
including $n\le4$ by the polynomial formulas. For $n\to\infty$,
$\eta\to0$, $\eta\log n\to0$ the last product tends to 1 by
$0\le1-\prod_j(1-\eta/j)\le\eta\sum_j1/j$.

Now split $G_a-G_0$ as

    (1+z)^4(H_a−H₀) + H_a [(1+z)^(4+ηₐ)−(1+z)^4].

The first term has coefficient $O(a\rho^{-k})$ by (2), negligible
on the scale $\eta_a k^{-5}$. For the second term use convolution.
For each fixed $j$, $B_{k-j}(\eta_a)$ divided by
$(-1)^{k-5}24\eta_a k^{-5}$ tends to $(-1)^j$, and the coefficients
$[z^j]H_a$ converge to $[z^j]H_0$ with a uniform bound $O(\rho^{-j})$.
For $j\le k/2$ the ratios are bounded, and for $k/2<j\le k$ the
normalized sum is $O(k^5\rho^{-k/2})$. Dominated convergence now gives
(5).

Take an even integer $k=(1+\epsilon/2)\sqrt{2L}+O(1)$.
Then $\eta_a\log k\to0$ and (4) is $o(a k^{-5})$. The sign in (5)
is negative, with $H_0(-1)>0$, so $[z^k]G_a<0$.
Normalization rescales coefficients by positive factors only.
This is the desired negative test at zero tilt, proving the theorem.

Run `python3 verify.py` for the finite binomial and lattice checks.
The proof of the asymptotic does not use a numerical fit.
