# Order-sharp thermal separation and a logarithmic localization window

Use the ordinary-vacuum positive-measure model and coupling cost of
[1498](../cft-thermal-cusp-matching-separation-1498/README.md). We prove:

* **Localization.** For every admissible spectrum and every partial
  coupling, more than half its cost is charged at dimensions at most
  $T=(2/\pi)(L+\log L+10)$, where $L=\log(1/a)$. A full coupling has
  weighted RMS greater than $\sqrt a/19$ and positive mass of shifts
  greater than $\sqrt a/26$ within this window.
* **Order sharpness in the relaxed model.** The infimum cost has order
  $a$ as $a\downarrow0$, even for full fractional couplings and even
  restricting the target to the discrete positive-real-weight modular
  examples of [1340](../near-c1-integer-tail-fixed-gap-1340/README.md)
  with the choices of [1344](../near-c1-first-negative-order-1344/README.md).
  The full weighted RMS exponent $1/2$ is therefore sharp there.

The window uses the **smaller** dimension in a pair, not necessarily
both dimensions, and grows as $a\downarrow0$. We do not assert a scalar,
a specific spin, or a spectral-gap bound. The examples have integer
weights above a moving cutoff but **not throughout**. The upper bound
is not for integral spectra or physical CFTs.

## 1. Notation and lower bound

All logarithms are natural. Take $0<a=(c-1)/24\le 10^{-4}$ and $y>0$.
In real thermal notation let

    V(y) = (1−exp(−2πy))²,
    P(y) = ∫ exp(−2πyD) dμ(D),       H(y) = exp(4πay)[V(y)+P(y)],
    U(y) = Σ_{m,n∈ℤ} exp(−πy(m²+n²)),  P₀(y) = U(y)−V(y).

Here μ is nonnegative on positive dimensions, P is finite for every
positive y, and we assume exact $H(y)=y^{-1}H(1/y)$. The corresponding
identity for U follows by Poisson summation. These are eta-stripped
quantities. The reference measure μ₀ with thermal sum $P_0$ has one
copy at $d=(m^2+n^2)/2$ per nonorigin lattice vector, two extra at 1
and one removed at 2. In particular $d\ge1/2$.

Let λ be a nonnegative measure on pairs $(d,D)$ with marginals
$\lambda_0\le\mu_0,\ \lambda_1\le\mu$. The coupling is full when both
inequalities are equalities. Write $w(x)=e^{-\pi x/2}$, $m_*=\min(d,D)$
and $r=\min(1,|D-d|)$. Define

    Q = ∫ r² w(m_*) dλ + ∫ w(d) d(μ₀−λ₀) + ∫ w(D) d(μ−λ₁),
    W = ∫ w(m_*) dλ.

Use $m_*$ for the dimension of each paired charge in Q and the atom's
or mass element's own dimension for unmatched charges. The weighted
RMS in the full case means $\sqrt{Q/W}$ for the capped displacement r.
By 1498 (3),

    Q ≥ a/64 − 36a² > a/84.                                    (1)

## 2. Localization for all costs, without a small-cost hypothesis

The one-dimensional Gaussian sum at $y=1$ is at most 2 by integral
comparison, so $U(1)\le4$. Thus $U(4)\le1+3e^{-3\pi}<1.001$
and $P_0(4)\le4e^{-3\pi}<0.001$ by the minimum nonzero reference
dimension. For $t\ge8$,

    P(t) ≤ P₀(t/2) + 16Q ≤ 0.001 + 16Q.                         (2)

Indeed on matches with $|D-d|<1/4$, $D\ge d/2$. Every other pair
has $r^2\ge1/16$ and $\exp(-2\pi tD)\le w(m_*)$; unmatched target
mass satisfies the same bound with $w(D)$.

Put $B=L+\log L+10$, $T=2B/\pi$ and $y=1/(4B)$. Since $L\ge9$,
$\log L\le L/3$ and $B<(5/2)L$. Also $aL<10^{-3}$ by monotonicity
up to $a=10^{-4}$ and $\log(10^4)<10$. Hence
$16\pi aB<1/6$ and $\exp(16\pi aB)<6/5$. By exact thermal S and (2),

    P(y) + P₀(y) ≤ H(y) + U(y)
      = 4B [exp(16πaB)(V(4B)+P(4B)) + U(4B)]
      ≤ 4B (3 + 20Q).                                           (3)

Above T the weight $w(x)$ is at most
$\exp(-(\pi/2-2\pi y)T)\exp(-2\pi yx)=e^{1-B}\exp(-2\pi yx)$.
For a pair, the last exponential at $m_*$ is bounded by the sum of
the two endpoint exponentials. Thus the marginal inequalities and
the two unmatched terms count at most the full moments in (3).
By (1),

    Q_{>T} / Q ≤ 4B exp(1−B) (3/Q + 20)
               < 30 exp(−10) (3·84 + 20a) < 1/2.

Here $\exp(-B)=a\exp(-10)/L$. The elementary constants use
$8/3<e<11/4$, $e^3>16$ and $3<\pi<22/7$.

For a full coupling, split W at $|D-d|=1/16$. The small shifts
cost at most $e^{\pi/32}P_0(1/4)$ in W, while the rest contribute
at most $256Q$. Now $P_0(1/4)=4U(4)-V(1/4)<4.004-9/16$ and
$e^{\pi/32}<1.11$. Consequently

    W < 4 + 256Q,    Q/W > a/(336+256a) > a/19²,
    Q_{≤T}/W > a/[2(336+256a)] > a/26².

The last inequality would fail if $r\le\sqrt a/26$ almost everywhere
on $m_*\le T$. This proves the positive-mass assertion. For partial
couplings the localized cost could instead be unmatched mass.

## 3. An upper bound with the exact modular examples

Use [1340](../near-c1-integer-tail-fixed-gap-1340/README.md), §§2–6,
with [1344](../near-c1-first-negative-order-1344/README.md), §1.
We rely on that construction for existence, positivity and modularity.
For each sufficiently small a, let μ be its nonvacuum measure after
forgetting spin (count both members of each nonzero-spin pair). Its
shifted energy is $E=D-2a$; the high cutoff is
$R=\lceil K_0 a^{-1}\log^2(1/a)\rceil>10$. This R is an energy
cutoff, not a radius.

The circle coefficient is $\alpha=\alpha_0+\beta$ with
$\alpha_0=1+\int_0^{1/2}h_*(t)\,dt$ and $|\beta|\le a$ by the fixed
choices. In [1335 §2](../near-c1-selfdual-fixed-gap-1335/README.md)
the estimates $h/C>49/100,\ |q|/C<1/100$ and the upper bound there
give $0.48C<h_*=h+q=O(a)$ on this interval, $C=8\pi^2a$.
In particular $\alpha\ge1$ and $\alpha-1=O(a)$.

### Low terms and the positive remainder

Pair every reference copy below $d=R$ as follows, using the fixed
atomic contributions **before** adding any coincident mesh atoms.

* A nonorigin circle vector $(m,n)$, except at $d=2$, supplies a
  target mass α at $D=d+2a$, spin $J=mn$. Use one unit.
* At $d=2$ the four vectors $(\pm2,0),(0,\pm2)$ are scalar. The
  reference has three units after subtraction. On the target side
  the subtraction leaves $4\alpha-2$ at $2+2a$ and there is one
  extra unit at $2+4a$. Pair two units to the first and one to the
  second. The leftover mass here is $4(\alpha-1)$, not a signed term.
* At $d=1$ the four circle vectors give two units at each of
  $J=\pm1$, already handled by the first rule. The **two additional**
  units, one at each sign, match to $D=1+2a\delta$,
  $\delta=a/(100\cosh100)$, by the unchanged spinning correction of
  [1328 §1](../near-c1-scaled-scalar-strict-1328/README.md) at $M=1$.

No high-energy or transported density mass is paired yet. All matched
shifts lie in $[0,4a]$, giving paired cost at most $16a^2P_0(1/4)$.
The unmatched reference tail has thermal moment at any fixed $y>0$

    ∫_{d≥R} exp(−2πyd) dμ₀ ≤ exp(−πyR) P₀(y/2) = o(a).

Let $M(y)$ be the sum on the matched **target** side and
$S(y)=P(y)-M(y)$ the unpaired target moment. The pairing uses only
positive available mass, so $S\ge0$ is nonincreasing in y. For each
fixed $y>0$ the shift and tail bounds imply

    M(y) = P₀(y) + O_y(a).                                      (4)

### The required weight is at height 1/4

We first bound $S(1)$. The remaining low circle coefficients give
$O(a)$ by $\alpha-1=O(a)$ and Gaussian summability. By 1340 (1) and
§§3, 5, the entire density input $0\le f\le3g/2$ has
$\sum_J\int e^{-2\pi E} f_J(E)\,dE=O(a)$. The source circle tail
with coefficient α has $e^{-2\pi E}$ moment $o(a)$ by the same
tail bound. In the low mesh and the high packets, every source point
moves in E by at most one: below R the radial displacement bound
implies this since $p\mapsto\sqrt{p^2+J^2}$ is 1-Lipschitz, and
above R the packet width bound implies it. The entire transported
mass therefore has $e^{-2\pi D}$ moment at most $e^{2\pi}$ times
that source moment, even for mixed packets. This proves $S(1)=O(a)$.

In particular $S(4)=O(a)$ by positivity. By (4), $P(4)=P_0(4)+O(a)$,
whence $H(4)=U(4)+O(a)$, keeping the vacuum and central shift.
Exact S gives $H(1/4)=4H(4)=U(1/4)+O(a)$. Removing the explicit
central factor and V yields $P(1/4)=P_0(1/4)+O(a)$, so (4) finally
gives $S(1/4)=O(a)$. This step does **not** extrapolate the
$y=1/2$ estimate of 1344 to a hotter temperature by monotonicity.
The unmatched target cost is exactly $S(1/4)$, proving $Q=O(a)$.

### A full fractional coupling

Each residual measure is finite on bounded intervals but has infinite
total mass. The reference retains its whole high circle tail and the
target retains all unit packets at $E\ge R$, infinitely many already
in the scalar row by 1340 §§2–3. For each residual measure ν define

    q_ν(u) = inf{x≥0 : ν((0,x]) ≥ u},       u>0.

These quantiles are finite and measurable, and the set with
$q_\nu(u)\le x$ has Lebesgue measure $\nu((0,x])$ by right continuity.
Push the same Lebesgue measure on $(0,\infty)$ through the pair of
quantiles and add this measure to the low coupling. This saturates
both marginals, with atoms split if necessary. Its extra paired cost
is at most the two previously unmatched costs, since
$r^2 w(m_*)\le w(d)+w(D)$. It need not preserve spin and is **not**
a bijection of integer copies.

Thus a full coupling achieves $Q=O(a)$, and $W\ge P_0(1/4)>0$
gives weighted RMS $O(\sqrt a)$. Together with §§1–2 this establishes
the stated orders. No part of the upper construction supplies the
absent low-energy integrality.

Run `python3 verify.py` for exact constant checks, shell accounting
and a finite split-atom illustration. The proof uses no numerical fit.
