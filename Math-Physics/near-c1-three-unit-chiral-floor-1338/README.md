# Three spin-one units: the exact linear twist criterion through 4/3

This extends the balanced-shift argument using two compensators per
spin and an estimate uniform in a rapidly oscillating phase.
It is self-contained relative to [1326](../near-c1-scaled-scalar-converse-1326/README.md)
(SC) and [1328](../near-c1-scaled-scalar-strict-1328/README.md) (ST).

## 1. The attainable limits

Use the same exact positive-measure model:
$a=(c-1)/24\downarrow0$, $\tau=x+iy$, $y>0$,

    F(x,y)=|1−exp(2πiτ)|² + ∫ exp(−2πyΔ+2πixJ) dμₐ(Δ,J),
    H(τ)=exp(4πay)F(x,y),    H(τ+1)=H(τ),    H(τ)=|τ|⁻¹H(−1/τ).

Require $\mu_a\ge0$, $\Delta>0$, $J\in\mathbb Z$, $\Delta\ge|J|$,
absolute thermal convergence at every $y>0$, and some uniform upper
bound (not prescribed) on $W_a=F(0,1)$. As in SC push the scalar part
of $e^{-2\pi\Delta}\mu_a$ forward by $u=\Delta/a$ to $[0,\infty]$.
Take a subsequential weak limit and discard its possible atom at infinity.

**Theorem.** Prescribe $0<\kappa_a\le4/3$ with $\kappa_a\to\kappa$
for any $\kappa\in[0,4/3]$. Under the additional requirement

    Δ−|J| ≥ a κₐ                                          (1)

throughout the nonvacuum spectrum, the possible finite parts of the
limits are exactly the finite positive Borel measures $\lambda$
on $[0,\infty)$ with

    L=λ([0,∞)),   M=1+L,   ∫u dλ ≤ 2M,   λ([0,κ))=0.      (2)

In particular this includes the constant prescription $4/3$ and allows
an atom at the lower cutoff. For $\kappa=0$ the support condition is
empty, so any positive $o(a)$ lower bound is possible under the budget
alone. These are existence statements, not a guarantee for every
family with the specified limit. There is no claim of optimality
of the range of constants.

The constructed examples have a full weak limit, are parity symmetric
and satisfy $W_a\to M U_1(i)$ in the notation of SC. They work for all

    0<a≤(200000 cosh 200)⁻²,

independently of the rate of convergence of $\kappa_a$. This very
small threshold is only sufficient. For finite counting $\lambda$
all atoms have integer multiplicities, but a positive continuous
component is present. This is neither a discrete integral spectrum nor
a claim of a physical CFT.

The budget is necessary by SC. For any $0<q<\kappa$ the pushed
measures eventually vanish on the relatively open set $[0,q)$, hence
so does the limit by the open-set bound. Taking $q\uparrow\kappa$
gives (2). In the construction we must exclude even components of
arbitrarily small positive mass below the cutoff.

## 2. Seed and compensating displacements

Let $D=200$. Use SC with $R=\sqrt{1-a}$ and $\sigma$ the pushforward
of $\lambda$ by

    u ↦ (1−t)min(u,a^(−1/2)) + 3t/2,
    t = 20000 cosh(D) √a + max(κₐ−κ,0)/(3/2−κ).

The first summand is at most $1/10$, the second at most $8/9$
(since $(4/3-\kappa)/(3/2-\kappa)\le8/9$), and $t\to0$.
Thus $\sigma$ has compact support in $(0,\infty)$ and is supported
above or at $\kappa+t(3/2-\kappa)\ge\kappa_a$. With
$\omega=\delta_0+\sigma$, the slack is

    η = ∫(2−u)dω(u) ≥ 2M−[(1−t)2M+(3/2)tL] = (M+3)t/2 ≥ 2t.    (3)

Write $e=\Delta-2a=1-2ab$ for a shifted spin-one seed energy.
For each spin $s=\pm1$ the SC spectrum has one unit at $\Delta=1$
($b=1$) and $2M$ units from the circle vectors
$(1,s),(-1,-s)$ at

    e_c=(R²+R⁻²)/2=1+a²/[2(1−a)],    b_c=−a/[4(1−a)]∈(−1/12,0).

Set $p=1/3$. Move the boundary unit from $b=1$ to $p$ and two
of the circle units from $b_c$ to $p+b_c$. This leaves nonnegative
circle mass $2M-2$ there and gives new twists

    4a/3,        4a/3 + a²/[2(1−a)],

respectively. In particular the moves preserve the sum of the three
$b$ parameters. They do not spend any scalar units.

Make these changes by adding to $H$ the following sum over primitive
bottom rows $(d,l)$ modulo simultaneous sign, as in ST §1:

    Σ |dτ+l|⁻¹ Σ_{s=±1} exp(2πis x′)
        × [T(p)+2T(p+b_c)−T(1)−2T(b_c)],
    T(b)=exp(−2π(1−2ab)y′),     x′+iy′=γτ,

where $\gamma$ is a determinant-one integral matrix with that bottom
row. All shifted seed energies are positive. Each difference costs
at most $4\pi a y'$ in absolute value, hence the sum is normally
convergent on compact sets, has the correct modular law, and changes
the value at $i$ by $O(a)$. The identity row makes the moves above.

## 3. Exact change in the continuum

Use ST units: $J\ge0$ by parity, $E=\Delta-2a>J$, and omit the
common factor $2/\sqrt{E^2-J^2}$. Put

    A=2π√(2a(E+J)),   B=2π√(2a(E−J)),   A≥B>0,   N=A²+B²,
    C_b(v)=cosh(√b v) if b≥0, cos(√(−b) v) if b<0,
    P_b(v,w)=C_b(v) cos(√(1/a−b) w),
    Q(v,w)=P_p(v,w)+2P_{p+b_c}(v,w)−P_1(v,w)−2P_{b_c}(v,w).

Then the change in the nonidentity density is

    Σ_{d≥1} [K_d(J,−1)Q(A/d,B/d)+K_d(J,1)Q(B/d,A/d)]/d,         (4)
    K_d(J,s)=Σ_{l mod d, (l,d)=1} exp(2πi(Jl+s l⁻¹)/d).

This follows directly from the two signed squared arguments
$4\pi^2(e\pm s)(E\pm J)/d^2$ of ST §1; each difference permits the
same absolutely convergent Fourier inversion since its constant terms
cancel. We use $|K_d|\le d$ and $K_1=1$.

The old density is bounded below by

    (N/4) A_J η + Σ_{m≥2} G_m(A,B)/ζ(2m+1),                    (5)
    G_m(v,w)=Σ_{i=0}^m v^(2i) w^(2m−2i) / [(2i)! (2m−2i)!],
    A_J=(Σ_{h|J} h⁻²)/ζ(3) ∈(1/2,2),

where all positive integers divide zero. Indeed SC §4 bounds each
seed by its linear term. For the unit vacuum retain also every higher
term: $\cosh A\cosh B-1=\sum_{m\ge1}G_m(A,B)$ and the Ramanujan
multiplier at degree $2m$ is
$\sum_{d\ge1}c_d(J)/d^{2m+1}=(\sum_{h\mid J}h^{-2m})/\zeta(2m+1)$
by the same Möbius formula. Absolute summability follows by
$|c_d(J)|\le d$, $m\ge1$.

## 4. Common phase for bounded arguments

For $0\le v,w\le D$ we claim

    |Q(v,w)+R(v) cos(w/√a)| ≤ 1000 cosh(D) √a (v²+w²),         (6)
    R(v)=cosh v + 2 − 3 cosh(v/√3)
        = Σ_{m≥2} (1−3^(1−m)) v^(2m)/(2m)!.

This estimate must be uniform even at very small $v,w$; simply
bounding differences of phases by $\sqrt a\,w$ would not suffice.

Write $\mathcal L f=f(p)+2f(p+b_c)-f(1)-2f(b_c)$ and
$Z_b=\cos(\sqrt{1/a-b}\,w)$. The operator kills constants and
linear functions of $b$ and has absolute coefficient sum six.
For $b_c\le b\le1$,

    |Z_b−Z_0| ≤ √a w,       |∂²_b Z_b| ≤ w²/[2(1/a−b)] ≤ a w².

The first bound follows by rationalizing the square-root difference.
For the second put $z=w\sqrt{1/a-b}$; the derivative is
$w^4(\sin z-z\cos z)/(4z^3)$, bounded using $|\sin z|\le z$
and continuity at zero. We also have
$|\partial_b C_b(v)|\le v^2\cosh(D)/2$ by the sine and hyperbolic
sine formulas, hence $|C_b(v)-1|\le v^2\cosh(D)/2$.

Now decompose

    Q = Z_0 𝓛 C_b(v) + 𝓛[(C_b(v)−1)(Z_b−Z_0)] + 𝓛 Z_b.

In the first term replacing $b_c$ by zero gives $-Z_0R(v)$ and
costs at most $2a v^2\cosh(D)$ since $|b_c|\le a$. The middle term
costs at most $3D\sqrt a\,v^2\cosh(D)$. Taylor expansion at zero in
$b$ bounds the last term by $3aw^2$ using the two cancellations.
This proves (6).

Suppose $A\le D$. In (4) both orientations and the sum over $d$
cost at most $4000\cosh(D)\sqrt a\,N$ in errors from (6) because
$\zeta(2)<2$. By (3) the first term of (5) exceeds
$tN/4\ge5000\cosh(D)\sqrt a\,N$.

The absolute cost of the main oscillatory terms is at most

    Σ_{m≥2} ζ(2m)(1−3^(1−m)) (A^(2m)+B^(2m))/(2m)!.

This is absorbed by the remaining terms of (5). Indeed for $m\ge2$,
$\zeta(2m)-1\le(5/3)4^{-m}$ and
$\zeta(2m+1)-1\le(3/4)4^{-m}$ by keeping the term at 2 and
integrating the tail from 2. Thus

    ζ(2m)ζ(2m+1) ≤ 1+(5/2)4^(−m) < 1+3^(1−m),

so multiplying by $1-3^{1-m}$ gives less than one. This proves
positivity for the full bounded range.

## 5. Large arguments including the twist edge

Take $A\ge D$. The $\sigma$ contribution alone is at least $-N$
by SC §4 since $\int(2-u)d\sigma\ge 2L-2M=-2$ and $A_J<2$.

For $d=1$ combine the vacuum with $Q(A,B)$ before any absolute
estimate. Write $Z_b=\cos(\sqrt{1/a-b}\,B)$,
$X=\cosh A$, $Y=\cosh B$ and
$T=\cosh(\sqrt p A)+2\cosh(\sqrt{p+b_c} A)$.
Then $X\ge T$, since $T\le3e^{0.6A}$ and $X\ge e^A/2$.
For $b=p,p+b_c$ we have $|Z_b-Z_1|\le\sqrt a B$ by
rationalizing the difference ($0<b<1$, $1/a-1\ge1/(4a)$).
Using $|C_{b_c}(A)|\le1$ and $B\le Y$ gives

    XY + Q(A,B) ≥ (X−T)(Y−Z_1) + TY − √a B T − 2
                 ≥ (1−√a) cosh(A/√3) Y − 2.

The other orientation costs at most $6Y$. Thus there is no loss
of control when $B$ tends to zero.

For $d\ge2$ the vacuum tail costs at most
$(N/2)\cosh(A/2)\cosh(B/2)$ by ST §3.
Using the first derivative of each factor gives
$|\partial_bP_b(v,w)|\le(v^2+w^2)\cosh(v)/2$ for all $v,w\ge0$
on the stated $b$ range. The absolute displacements in $b$ sum to
$2/3+2(1/3)=4/3$ per orientation. Hence the spinning tail costs
at most $(4/3)N\cosh(A/2)$ since $\sum_{d\ge2}d^{-2}<1$.

Include the $-1$ in the vacuum seed's $d=1$ difference of SC (4).
After dividing by $Y\cosh(A/2)$, a lower bound on the combined density is

    (1/4)exp(0.07 A) − 9 − 3N,

since $\sqrt p>0.57$ and $1-\sqrt a\ge1/2$. This is positive:
$N\le2A^2$, $e^{14}>10^6$ by the Taylor sum through degree 24,
and $e^{0.07A}/A^2$ increases for $A\ge200$.

## 6. Completion

The resulting nonidentity density is positive for all $E>|J|$.
The absolute inversion for each spin gives no boundary atom. As in SC,
Fejér summation at zero for the combined continuous periodic function
of the angular variable gives absolute thermal convergence over spins.
After restoring the shift, this component has thermal mass $O(aM)$ at
$i$ by SC and §2, and has twist at least $2a$ throughout its support.
The remaining unshifted circle terms have the same twist bound.
The subtraction of one scalar unit at $\Delta=2$ is still covered by
$(0,\pm2)$, and the moved units and assigned scalars obey (1) by §2.

The clipping tends pointwise to the identity, so bounded convergence
gives the scalar limit $\lambda$ on the finite axis. Other scalar
circle terms escape to infinity with convergent thermal masses, and
the continuum contributes vanishing thermal mass. This proves the
full weak convergence and the stated population limit as in SC §5.
The explicit unit moves preserve atomic integrality for finite counting
$\lambda$.

Run `python3 verify.py` for consistency checks on the algebra and constants.
The argument above gives the all-parameter assertions.
