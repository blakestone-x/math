# Integer weights above a moving cutoff in the near-one modular model

## 1. Result

Take $a=(c-1)/24\in(0,1/8000]$, $E=\Delta-2a$ and integer spin $J$.
Use the exact model of
[1339](../near-c1-discrete-real-weight-fixed-gap-1339/README.md):
$\tau=x+iy$, $y>0$,

    V=|1−exp(2πiτ)|²,     F=V+∫exp(−2πyΔ+2πixJ)dμₐ(Δ,J),
    H=exp(4πay)F,          H(τ+1)=H(τ),      H(τ)=|τ|⁻¹H(−1/τ).

**Theorem.** There is an absolute finite constant $K_0$ such that
for every such $a$ there is a parity-symmetric, positive, discrete
nonvacuum measure with absolute thermal convergence at every positive
temperature, satisfying the above equations and

    min supp_Δ μₐ = 1/2+2a,     Δ−|J| ≥ a²/[50 cosh(100)],
    F(i) → U₁(i) as a → 0,
    every weight at E ≥ R = ceil(K₀ a⁻¹ log²(1/a)) is an integer.

The number of distinct levels in every bounded dimension interval is
uniformly bounded in $a$. Thus for each $a$ only finitely many weights
can fail integrality. The cutoff is **not** uniform as $a\to0$.
The scalar mass in $1\le\Delta\le5/4$ is still $\Theta(a)$, not
integral for all sufficiently small $a$. This is not an integral
spectrum or a physical CFT.

We use the **continuous** starting point of
[1335](../near-c1-selfdual-fixed-gap-1335/README.md), not the
discrete output of 1339. We retain its low-energy mesh method from
1339, but at high energy transport whole unit masses to their
centroids and use a compact fixed point. The high-energy source
includes the unknown corrected coefficient of the entire fixed
circle. For related modular discretization with integer moment
matching at sufficiently large central charge see
[Chang, Liu and Ma](https://arxiv.org/abs/2609.39930v2). We neither
use that theorem nor claim priority.

## 2. Continuous reserve

Let $g_J(E)$ denote the continuous density of 1335, and $w$ the
comparison function in 1339 §2. Its rows are $E>|J|$ for $J\ne0$
and $E>1/2$ for $J=0$. Thus $w_J=E/\sqrt{E^2-J^2}$ on spinning rows;
$w_0<2$ and $w_0\ge3/4$ for $E\ge1$. With $C=8\pi^2 a$ we have

    g ≥ (C/3) w,          Σ_J ∫ e^(−2πE) g_J(E)dE ≤ K a          (1)

for some absolute $K$, by 1339 (1). All density comparisons are
almost everywhere. We will also use

    g ≥ exp(2√(aE)) max(1,w)      for E≥R                         (2)

when $K_0$ is sufficiently large, uniformly in the spin.

Here is the large-energy estimate. By parity take $J\ge0$,
$A=\sqrt{C(E+J)}$, $B=\sqrt{C(E-J)}$, $N=2CE\le2A^2$.
For $A\ge100$, before the scalar second difference and radius
subtraction, [1328, §3](../near-c1-scaled-scalar-strict-1328/README.md)
at $M=1$ gives the lower bound

    2 cosh(B) cosh(A/2) [0.49 exp(0.4A) − 3 − 2N] / √(E²−J²).

For all sufficiently large $A$ this exceeds
$0.2 e^{0.9A} w_J^\circ/E$ with $w_J^\circ=E/\sqrt{E^2-J^2}$,
also for $J=0$. By 1335 (1) the second difference costs at most
$4aCw_J^\circ/(1-a)$. The radius loss is $O(C)w_J^\circ$:
the spinning bound is 1335 §3; for scalars each of the two radius
sums costs at most $2\sup_{(0,1/2)} h_*\sum_{n\ge1} n^{-2}$,
using $n^2/(4E^2)\le1/n^2$ on the winding indices
$n^2<2E$ and the moving-circle bound $h_*=O(C)$.
Now $w^\circ\ge\frac12\max(1,w)$ on $E\ge1$.
For $X=\sqrt{aE}\ge\sqrt{K_0}\log(1/a)$ we have $A\ge8X$,
$E=X^2/a\le X^2 e^{X/\sqrt{K_0}}$. This proves (2), and by
enlarging $K_0$ we also have $R>10$ and
$e^{2X}\ge1+E$ there.

The atoms of 1335 consist of a coefficient $\alpha_0\ge1$ on the
nonorigin self-dual circle $U_1-1$, minus two units at $E=2,J=0$,
one extra unit at $E=2+2a,J=0$, and the two displaced spin-one
units. Here $\alpha_0=1+\int_0^{1/2}h_*(t)dt=1+O(a)$ and
$U_1$ has one term per $(m,n)\in\mathbb Z^2$ with
$E=(m^2+n^2)/2$, $J=mn$. Consequently the **only** atoms at
$E\ge R$ before transport are the circle atoms.

## 3. Inputs and the two transports

Our inputs range over

    f=v g,    1/2 ≤ v ≤ 3/2,    v parity symmetric,
    α₀−1/4 ≤ α ≤ α₀+1/4.

Use the weak-* topology for $v$ in $L^\infty(d\nu)$,
$d\nu=e^{-2\pi E}g_J(E)dE$ summed over spins, and the ordinary topology
for $\alpha$. This is a nonempty compact convex metrizable set:
the inequalities and symmetry are weak-* closed, the box is bounded,
and the predual $L^1(d\nu)$ is separable. We use Banach–Alaoglu and
the Schauder–Tychonoff fixed point theorem on this locally convex space.

**Low energy.** Transport only $f$ on $E<R$, not the atoms, by
the radial mesh of 1339 §3 with a small fixed $\epsilon\le1/100$.
If the cutoff cuts a cell, use its retained part and its own midpoint
in $p=\sqrt{E^2-J^2}$. The destination always has $E'<R$ and
$|p'-p|\le\epsilon e^{-2\pi E}$. The total radial displacement
cost $D_{\rm lo}$ is at most $(3/2)\epsilon K a$.

**High energy.** On each spin $s$ start at $b_s=\max(R,|s|)$.
On $[b_s,\infty)$ take the measure

    dΓ_s(e) = f_s(e) de + α d(U₁−1)_s(e),

where the last notation means the counting measure of that
circle row restricted to the indicated closed half-line.
Include any atom at $b_s$. Every compact interval has finite mass,
every nonempty open interval has positive mass and the total is
infinite by (2). Set

    Q_s(u)=inf{e≥b_s : Γ_s([b_s,e])≥u},     u>0.

This quantile pushes Lebesgue measure to $\Gamma_s$, as is seen
from the sublevel sets of $Q_s$. For $k=0,1,\ldots$ push the
unit interval $(k,k+1]$ to a probability packet $\gamma_{s,k}$
and replace that packet by one unit at its centroid
$m_{s,k}=\int e\,d\gamma_{s,k}$. An atom straddling unit boundaries
is split by this rule, with no discarded fractional endpoint.
An entire packet can be a point mass. Opposite spins use identical
partitions by parity.

Write $[l_i,r_i]$ for the closed support hull of packet $i=(s,k)$,
and $\ell_i=r_i-l_i$. The interiors for each spin are disjoint.
All source mass strictly inside such an interval belongs to the
packet by monotonicity. Hence (2) implies
$\ell_i\le2e^{-2\sqrt{a l_i}}\le1$, also valid for zero width.
Define the second-order cost

    D_hi = Σ_i (1+r_i) ℓ_i².

For any prescribed $\eta>0$ we can choose $K_0$ large enough that
uniformly over the inputs

    D_hi ≤ ∫_R^∞ 2(2E+1)(2+E) exp(−2√(a(E−1)))dE ≤ η a³.       (3)

Indeed on a positive-width packet interval $l_i\ge E-1$ and
$r_i\le E+1$; use its length once for integration and once for the
width bound. There are at most $2E+1$ spins. Substitution
$z=\sqrt{a(E-1)}$ bounds this integral by an absolute constant
times $a^{-3}\int_{z_0}^\infty(1+z)^5 e^{-2z}dz$,
where $z_0\ge\sqrt{K_0/2}\log(1/a)$. The integral is
$O(e^{-z_0})$, proving the choice. In particular $\eta$ can be
taken arbitrarily small, with the cutoff enlarged accordingly.

## 4. Error estimates on modular repair

For each transport use the primitive-row sum (3) of 1339, replacing
source energy $e$ by the assigned target at unchanged spin.
For each high packet group the differences **before** summing:
the identity row of that packet is the centroid atom minus the
packet, and the same grouping is used on every row. The resulting
sum is modular and absolutely locally uniformly convergent in
grouped form. Indeed the high bracket at transformed height $y'$
is at most $(2\pi y')^2\ell_i^2/2$ by Taylor's theorem and
$\int(e-m_i)d\gamma_i=0$. Including the automorphy factor gives
a bound by a constant times $D_{\rm hi} y^2\sum|d\tau+l|^{-5}$.
The low part uses the order-one bound of 1339. The identity rows
also converge separately as source and destination measures:
destinations differ in energy by at most one, and the inputs are
thermally convergent at every temperature.

Let $P_J(E)$ denote the density from all nonidentity rows, and
add the radius correction of 1339 §5,

    q(t) = (1/2) Σ_{n≥1} μ_ar(n) P₀(t/n²)/n²,
    ∫₀^{1/2} q(t) [U₁ − U_{1/√(2t)}] dt.

After canceling the origins this adds $\beta(U_1-1)$,
$\beta=\int_0^{1/2}q(t)dt$, plus an absolutely continuous signed
part. Write $L$ for the combined continuous part of the nonidentity
rows and this radius correction, **not** the identity transport.
Then for an absolute constant $B_0$,

    |β| ≤ B₀(D_lo+D_hi),
    |L| ≤ B₀ [D_lo + D_hi(1+E)] w.                             (4)

In particular the continuous error vanishes below the scalar
threshold $1/2$ and below every spinning threshold.

Here are details for (4). The low part is 1339 §§4–5.
For a fixed high packet the same inversion applies, integrating
the source over a compact energy interval. At target $E>|J|$ the
kernel before the common $2/\sqrt{E^2-J^2}$ and Kloosterman
factor $K_d(J,s)/d$ of modulus at most one is

    B_d(e)=∏_{±} C₀(4π²(e±s)(E±J)/d²),      C₀(z)=cos√z.

Its packet difference is $B_d(m_i)-\int B_d(e)d\gamma_i(e)$.
For $z\ge0$, $|C_0^{(n)}(z)|\le1$ for $0\le n\le3$ by
$C_0'(z)=-\frac12\int_0^1 C_0(t^2z)dt$ and induction.
In particular, with $J=0$ in the second estimate,

    |∂²_e B_d| ≤ (8π² E/d²)²,
    |∂_E ∂²_e B_d| ≤ const · (1+e) d⁻⁴     for 0≤E≤1.

For the latter, the two source derivatives give a common
$(4\pi^2E/d^2)^2$ times a sum of products of kernel derivatives.
Differentiating that factor or a kernel costs at most a constant
times $(1+e)d^{-4}$ in total since $|s|\le e$.
Both bounds hold up to the source threshold $e=|s|$.
Taylor's theorem in $e$ therefore gives

    |P_J^hi(E)| ≤ const · D_hi E²/√(E²−J²),
    |(t P₀^hi(t))′| ≤ const · D_hi            for 0<t≤1.

These are summable absolute bounds after grouping by packet and
denominator, since $\sum d^{-4}<\infty$. They justify the derivative
and, after thermal integration at every positive temperature,
Fourier reconstruction and all packet exchanges. Specifically
$E^2/\sqrt{E^2-J^2}$ is thermally summable over all rows by the
radial change of variable of 1339 §2. Thus the grouped densities
represent the modular sums, with no threshold atom.

We get $|q_{\rm hi}(t)|=O(D_{\rm hi}t)$ for all $t>0$ and
$|(tq_{\rm hi}(t))'|=O(D_{\rm hi})$ for $0<t\le1$, with absolute
Möbius inversion. The scalar pairing in 1339 §5 gives zero below
$1/2$ and a bound $O(D_{\rm hi})w_0(E)$ up to $E=1$ by the derivative
estimate. Above one, use the raw $P_0^{\rm hi}$ bound and the
bounded moving-circle loss as in §2 since $\sup_{t\le1/2}|q_{\rm hi}(t)|
=O(D_{\rm hi})$. Spinning losses are $O(D_{\rm hi})w_J(E)$ by the
same two-root bound there, with no atoms even at critical points.
These facts give (4).

## 5. A compact fixed point

Choose $\epsilon$ sufficiently small, then $K_0$ sufficiently large,
so that (4) implies $|L|\le g/2$ and $|\beta|\le1/4$ for every input.
To see the choices are consistent, the low bound uses (1) and
$D_{\rm lo}\le(3/2)\epsilon K a$. For the high bound at $E\ge R$
use (2) and $e^{2\sqrt{aE}}\ge1+E$. Below $R$, (1) requires
$D_{\rm hi}(1+R)/a$ sufficiently small. By the proof of (3),
$D_{\rm hi}\le B_1 a^{-3} a^{\sqrt{K_0/2}}$ for an absolute $B_1$,
so this ratio tends uniformly to zero as $K_0\to\infty$:
the power beats $1+R=O(K_0 a^{-1}\log^2(1/a))$ throughout
$0<a\le1/8000$. The same choices give $|\beta|=O(a)$.

On the input box define the self-map

    (v,α) ↦ (1+L/g, α₀+β).

The quotient is only on the rows of §2, where $g>0$ almost everywhere.
We verify continuity in the stated topology, with $a$ now fixed.

* For low cells only bounded source energies and finitely many spins
  are involved. At each fixed target off thresholds, integration
  against each bounded measurable source kernel on this region is
  continuous under weak-* convergence, since it defines an $L^1(d\nu)$
  test after multiplying by $e^{2\pi e}$. The denominator series is
  uniformly summable by the low transport estimates of 1339.
* For each high spin, $\Gamma_s([b_s,e])$ converges at **every**
  fixed $e$ by the same test and convergence of $\alpha$,
  including at circle atoms. Its generalized inverse converges
  pointwise for $u>0$: points strictly on opposite sides of the
  limiting quantile bracket $u$ strictly in cumulative mass, by
  positivity on open intervals. At $b_s$ the lower bound is automatic.
  For bounded $u$ the quantiles are uniformly bounded by the common
  lower density $g/2$. Thus each fixed packet and its centroid converge
  weakly and numerically, respectively, by dominated convergence in
  the quantile variable. This includes zero-width packets.
* Packet tails are uniformly negligible in the grouped bounds.
  Indeed the integral in (3) starting at any $Y\ge R$ controls the
  cost from packets with $l_i\ge Y$, tending to zero for fixed $a$
  as $Y\to\infty$. If $l_i<Y$, only finitely many spins are possible,
  and $k$ is bounded uniformly over the inputs by the total upper
  source mass through $Y+1$, finite by local finiteness of $g$ and
  the circle. Thus the high densities converge pointwise off thresholds
  by their kernel formula and (4)'s summable majorants.

It follows that $q(t)$ converges pointwise for $t>0$ by the absolute
bounds above, and $\beta$ by domination. The scalar pairing has
finitely many terms at each target, as does the spinning root
formula. Consequently $L$ converges almost everywhere (discard the
fixed countable threshold and endpoint sets). Since $|L/g|\le1/2$,
dominated convergence against every $L^1(d\nu)$ test gives weak-*
continuity. Metrizability makes these sequential checks sufficient.

The compact convex fixed point theorem gives a pair with
$f=g+L$, $\alpha=\alpha_0+\beta$.

## 6. Reading off the exact spectrum

Add the grouped transports and the radius correction of §4 at that
fixed point to the exact modular function of 1335. Before the identity
transports, the continuous part is precisely $f$, the coefficient of
the nonorigin circle is $\alpha$, and the other listed atomic adjustments
are unchanged. The identity transports therefore remove **all** the
continuum and **all** high-energy circle atoms, including any on the
cutoff and on spinning thresholds. Above and at $R$ there are only
the unit centroid atoms; coincidences add integer multiplicities.
Below $R$ we have the positive mesh atoms and the fixed atomic terms
of §2 with circle coefficient $\alpha\ge3/4$. Thus even at $E=2$
the subtraction leaves positive mass. There is no residual singular
part or negative atom. Modularity holds by construction, not by
approximate convergence of a finite truncation.

The lowest circle vectors still attain $E=1/2$, all transported terms
have $E\ge |J|$, and the displaced spin-one units give exactly the
stated positive lower twist bound. The change at $i$ is $O(a)$ by
the grouped primitive bounds and the radius estimate. For any fixed
energy bound, the low grid is uniformly locally finite by 1339, with
at most one cutoff-split cell per spin. The number of high centroid
atoms through that bound is at most the input mass through one unit
higher by the width bound. This is uniformly finite by (1), the
circle count and the bounded range of $\alpha$. Finally the scalar
window argument of 1339 §6 still applies: the grid is unchanged
there and $g/2\le f\le3g/2$. This proves the failure of integrality
at low energy without weakening the integer assertion on the tail.

Run `python3 verify.py` for finite kernel, cutoff and packet checks.
