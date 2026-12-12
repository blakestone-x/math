# Exact positive modular measures with gap 1/2 + (c−1)/16

## 1. Scope and construction

Take $a=(c-1)/24$ with $0<a\le1/8000$ (so $1<c\le1.003$).
As in [1326](../near-c1-scaled-scalar-converse-1326/README.md)
and [1328](../near-c1-scaled-scalar-strict-1328/README.md),
$\tau=x+iy$, $y>0$, and the required equations are

    V(τ)=|1−exp(2πiτ)|²,
    F(τ)=V(τ)+∫ exp(−2πyΔ+2πixJ) dμ(Δ,J),     H(τ)=exp(4πay) F(τ),
    H(τ+1)=H(τ),               H(τ)=|τ|⁻¹ H(−1/τ).

**Theorem.** At every such $a$ there is a parity-symmetric
nonnegative measure, of integral spin $J$, absolutely thermally
convergent for every $y>0$, satisfying these equations and

    min supp_Δ μ = 1/2 + 3a/2,
    Δ−|J| ≥ a²/[50 cosh(100)]    on supp μ,
    F(i) → U₁(i)    as a → 0.

Here the gap is an attained scalar atom, not a bound on a weak limit.
In particular uniform thermal control, exact crossing and strictly
positive nonvacuum chiral weights do **not** imply gap closure in this
positive-measure model. This construction has continuous densities
and nonintegral weights. It is **not** a discrete integral spectrum,
a compact CFT, or a counterexample to an integrality-based gap result.

For the nonnegative-density relaxation and the distinct window
integrality tests see [Benjamin et al., (1)–(12) and Fig. 1](https://arxiv.org/html/2611.07011v1).
At $c=1.003$ the example has gap $0.5001875$, below the
nonintegral upper bound $c/6+1/3=0.5005$ reported there. No optimality
claim is made. The Poincaré basis and circle repairs have precedent in
[Keller and Maloney, §§4.1–4.3](https://arxiv.org/pdf/1407.6008#page=21);
we use the specific absolutely convergent formulas in 1326 and 1328.
The additional step here is subtraction of a continuum of circles,
with a single Möbius inverse controlling scalar and spinning losses.
We make no priority claim.

### Starting spectrum

Use exactly 1328 at $\lambda=0$ (hence $M=1$, **no** clipped
scalar seeds, $D=100$ and $\delta=a/(100\cosh100)$). Write $H_*$ for
that modular function, $R_*=\sqrt{1-a}$ and $E=\Delta-2a$.
The raw circle $U_R$ has one term per $(m,n)\in\mathbb Z^2$ with

    E=(m²/R²+n²R²)/2,    J=mn,    term=exp(−2πyE+2πixJ).

After removing the shift and $V$, the starting spectrum consists of

* the nonorigin terms of $U_{R_*}$ minus one scalar unit at
  $\Delta=2$, supplied by $(0,\pm2)$;
* one unit at $\Delta=1+2a\delta$ for each $J=\pm1$;
* densities $\rho_J(E)\,dE$ on $E>|J|$ given by 1326 (4)
  with $\omega=\delta_0$, plus 1328 (3), **including** their
  common prefactor $2/\sqrt{E^2-J^2}$.

For $t>0$ define, with arithmetic Möbius function $\mu_{\rm ar}$,

    h(t) = (1/2) Σ_{l≥1} μ_ar(l) ρ₀(t/l²)/l²,
    H = H_* + ∫₀^{1/2} h(t) [U_{R_*} − U_{1/√(2t)}] dt.       (1)

The circle origins cancel. We will show $h$ is positive, increasing
and $O(a)$ on $0<t\le1/2$. Thus the correction is absolutely
convergent, locally uniformly in $\tau$: at any fixed lower bound on
$y$ the two one-dimensional Gaussian sums for the moving circle have
product $O(1+t^{-1/2})$ by integral comparison. The same estimate
gives absolute thermal convergence of the two unsigned parts at all
temperatures and an $O(a)$ change at $i$. Both circles obey the modular
law by 1326 §2. This verifies the equations, parity and the population
limit, once positivity has been checked.

## 2. Scalar inverse estimates

Write $C=8\pi^2 a$, $\kappa^2=1/a-1$, $r^2=1-\delta$,
$\kappa'^2=\kappa^2+\delta$, with positive square roots. Set

    G(z)=sinh²(√z)/z,
    P(z)=[cosh(r√z)cos(κ′√z)−cosh(√z)cos(κ√z)]/z,

extended continuously to zero. At $J=0$ the Ramanujan coefficient
is $\varphi(d)$ and each spinning Kloosterman coefficient is
$\mu_{\rm ar}(d)$, since inversion permutes the units. The starting
formulas therefore give exactly

    ρ₀(t)=2C Σ_{d≥1} [φ(d) G(Ct/d²)+2μ_ar(d) P(Ct/d²)]/d³.    (2)

These series and the series for $h$ and their first derivatives
converge absolutely uniformly on every compact $t$ interval including
zero: the kernels and their derivatives are bounded there at fixed $a$,
$\varphi(d)\le d$, and differentiating gains inverse squares.
In particular Möbius inversion by absolutely summable double series gives

    ρ₀(E)=2 Σ_{m≥1} h(E/m²)/m².                                (3)

We prove

    h′(t)>0 for all t>0,     |h(t)/C−1/ζ(3)|<1/100  (0≤t≤1/2). (4)

For $z\ge0$ the coefficients of
$G(z)=\sum_{j\ge0}2^{2j+1}z^j/(2j+2)!$ are positive and

    G′(z) ≥ cosh(√z)/10.

Indeed the coefficient ratio to $\cosh\sqrt z$ at order $j$ is
$(j+1)2^{2j+3}(2j)!/(2j+4)!$. At $j=0,1$ it is $1/3,8/45$
and the ratio increases from $j=1$ onward by direct division.
Also

    |P(z)| ≤ δ cosh(√z),    |P′(z)| ≤ (δ/a) cosh(√z).

For the last bounds put $v=\sqrt{(1-s)z}$, $w=\sqrt{(\kappa^2+s)z}$.
Differentiating the numerator in the deformation parameter gives

    P(z)=−(1/2) ∫₀^δ [(sinh(v)/v) cos(w)+cosh(v) (sin(w)/w)] ds.

Interpret the quotients at zero by continuity; they are averages of
$\cosh(pv)$ and $\cos(pw)$ for $0\le p\le1$. Derivatives in $z$ of
the hyperbolic factors have modulus at most
$(1-s)\cosh(\sqrt z)/2$ and of the trigonometric factors at most
$(\kappa^2+s)/2$. This proves both estimates.

In $h'(t)/C^2$ the $G$ contribution is

    Σ_{d≥1} φ(d)/d⁵ Σ_{l≥1} μ_ar(l) G′(Ct/(dl)²)/l⁴.

Each inner sum is at least $(2-\zeta(4))G'(Ct/d^2)$ by monotonicity
of $G'$. Keeping $d=1$ gives at least $\cosh(\sqrt{Ct})/20$,
since $\zeta(4)<3/2$. The absolute $P$ contribution is bounded by
$2\zeta(4)\zeta(5)(\delta/a)\cosh(\sqrt{Ct})$, smaller since
$\cosh100>100$. This proves monotonicity.

For $t\le1/2$, $Ct<1/200$, and
$0\le G(z)-1\le z/[3(1-z)]<1/500$ for $0\le z\le Ct$
by the series. Replacing $G$ by 1 and $P$ by zero in $h/C$ gives

    [Σ μ_ar(l)/l²][Σ φ(d)/d³] = 1/ζ(3)

by absolutely convergent Euler products (or
$\varphi(d)=d\sum_{b\mid d}\mu_{\rm ar}(b)/b$). The error is below
$4/500+16\delta<1/100$, using $\zeta(2)<2$, $\zeta(3)<2$ and
$\cosh\sqrt{Ct}<2$. This completes (4), including positivity since
$1/\zeta(3)>1/2$.

## 3. Scalar subtraction and the gap

In the moving circles the nonorigin scalars have $E=m^2 t$
or $E=n^2/(4t)$, each with multiplicity two for positive indices.
Subtracting the first kind from (3) and then the second gives
the residual continuous density, almost everywhere,

    2 Σ_{m≥1: E/m²≥1/2} h(E/m²)/m²
      − 2 Σ_{n≥1: n²/(4E)<1/2} h(n²/(4E)) n²/(4E²).

The two index sets agree off the countably many endpoints.
Put $x=E/n^2>1/2$ for a matched pair. Then $1/(4x)<x$,
so $h(x)>h(1/(4x))$ and $1/n^2>n^2/(4E^2)$.
This proves positivity for $E>1/2$ and exact cancellation below
$1/2$. There are no endpoint atoms from these changes of variables.

The enlarged fixed circle has coefficient $1+\int_0^{1/2}h(t)\,dt$
and still supplies the unit subtraction at $\Delta=2$. Its
lowest nonorigin scalar comes from $(0,\pm1)$ at
$E=(1-a)/2<1/2$, and keeps positive mass. Thus the exact scalar
gap is $2a+(1-a)/2$. All spinning terms lie above it by unitarity.
It remains to justify their positivity.

## 4. Spinning loss, uniformly up to the threshold

Take $J\ge1$ by parity, $E>J$, and write
$S_J=\sum_{m\mid J}m^{-2}$, $A=\sqrt{C(E+J)}$,
$B=\sqrt{C(E-J)}$, $N=A^2+B^2=2CE$.
The starting density satisfies

    ρ_J(E) ≥ N [S_J/ζ(3)−1/100] / √(E²−J²).                   (5)

Indeed in 1328 §2 (without the common prefactor) the scalar-seed
contribution is at least $N S_J/(2\zeta(3))$ since the slack there
is 2. For $A\le100$ the spinning error is less than $aN/50$.
For $A\ge100$, 1328 §3 gives, still before restoring the prefactor,
a lower bound of

    cosh(B) cosh(A/2) [ (49/100) exp(2A/5) − 3 − 2N ].

The exponential term exceeds $A^3$ already at its eighth Taylor
term for $A\ge100$, and $A^3-3-2N>N$ since $N\le2A^2$.
These estimates imply (5), using $S_J<2$.

For each positive factorization $mn=J$ there are two sign choices.
The moving-circle energy is $E=m^2t+n^2/(4t)$, with
$|dE/dt|=\sqrt{E^2-J^2}/t$. Its two roots at fixed $E>J$
have sum $E/m^2$. Only roots in $(0,1/2)$ are subtracted.
For $m=1$ the larger root is at least $E/2>1/2$, so at least
$E/2$ is missing from the sum of all roots over all factorizations.
Thus the total density loss is at most

    2 sup_{0<t<1/2} h(t) E (S_J−1/2)/√(E²−J²)
       ≤ N [1/ζ(3)+1/100] (S_J−1/2)/√(E²−J²).

This is strictly less than (5) since
$1/(2\zeta(3))>1/4$ and $S_J<2$. The comparison includes the
full inverse-square-root singularity. The critical point of each
energy map has zero $dt$ mass, and the maps on either side are
strictly monotone with the displayed locally integrable Jacobian.
In particular there is no negative atom at $E=J$. There is no loss
below $J$ either.

This completes positivity. The only nonvacuum terms of twist below
$2a$ are the two shifted spin-one units from 1328, so the strict
bound in §1 also follows. The construction relies on keeping the
continuous part; its existence is not a statement about an integral
spectrum.

Run `python3 verify.py` for exact algebraic and inequality checks.
