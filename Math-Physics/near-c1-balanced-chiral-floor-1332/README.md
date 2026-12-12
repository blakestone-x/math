# Balanced spin-one shifts: the exact linear twist criterion for small prescribed constants

We use [1326](../near-c1-scaled-scalar-converse-1326/README.md)
(SC) and [1328](../near-c1-scaled-scalar-strict-1328/README.md) (ST). The model is an exact positive spectral
measure with the ordinary vacuum, not a claim of a physical CFT.

## 1. Criterion

Let $a=(c-1)/24\downarrow0$. Write $\tau=x+iy$, $y>0$, and require

    V=|1−exp(2πiτ)|²,   F=V+∫ exp(−2πyΔ+2πixJ) dμₐ(Δ,J),
    H(τ)=exp(4πay)F(x,y),    H(τ+1)=H(τ),    H(τ)=|τ|⁻¹H(−1/τ).

Here $\mu_a$ is nonnegative, $\Delta>0$, $J\in\mathbb Z$, $\Delta\ge|J|$,
with absolute thermal convergence at every $y>0$ and some uniform
bound on $W_a=F(0,1)$, not a prescribed numerical bound. As in SC,
push the scalar part of $e^{-2\pi\Delta}\mu_a$ forward by $u=\Delta/a$
to $[0,\infty]$ and discard the possible atom at infinity **after**
taking a subsequential weak limit.

**Theorem.** Prescribe any $0<\kappa_a\le1/50$ tending to
$\kappa\in[0,1/50]$. Require throughout the nonvacuum spectrum

    Δ−|J| ≥ a κₐ.                                                  (1)

The possible finite parts of the limits are exactly the finite positive
Borel measures $\lambda$ on $[0,\infty)$ satisfying

    L=λ([0,∞)),   M=1+L,   ∫u dλ ≤ 2M,   λ([0,κ))=0.                 (2)

The examples realize a full limit, are parity symmetric, and have
$W_a\to M U_1(i)$ in the notation of SC. If $\lambda$ is a finite
counting measure, the atomic multiplicities are integral. The examples
also have a **continuous** component, so this is not an integral-spectrum
result.

In particular a lower bound by some positive constant times $a$ is
attainable exactly when
the moment budget holds and $\lambda$ vanishes in some neighborhood of
zero. Any prescribed positive $o(a)$ lower bound is compatible with
the budget alone, even for an atom at zero. We do not optimize $1/50$
or infer (1) for every family having this limit.

Necessity of the budget is SC. For any $0<q<\kappa$, the pushed
measures vanish on the relatively open set $[0,q)$ eventually.
The open-set bound and then $q\uparrow\kappa$ give the last condition
in (2); for $\kappa=0$ it is empty. A vanishing amount of spectral
mass below the desired cutoff might not register in this argument.
Sufficiency will control **all** components at each $a$.

## 2. Two compensating shifts

For $0<a<1/4$ use SC with $R=\sqrt{1-a}$ and scalar seed
$\sigma$ the pushforward of $\lambda$ by

    u ↦ (1−t) min(u,a^(−1/2)) + t,
    t = a + max(κₐ−κ,0)/(1−κ).

Here $0<t<1$, $t\to0$. This map tends pointwise to the identity
and sends $u\ge\kappa$ to a value at least
$\kappa+t(1-\kappa)\ge\kappa_a$. The support of $\sigma$ is compact
in $(0,\infty)$ and $\int u\,d\sigma\le(1-t)2M+tL\le 2M$.
Set $\omega=\delta_0+\sigma$. We will not need strict moment slack.

Write $e=\Delta-2a$ for a shifted seed energy and parametrize it
by $e=1-2ab$. In SC after vacuum subtraction each spin $s=\pm1$ has
one boundary unit at $\Delta=1$ ($b=1$). Also the circle terms
$(m,n)=(1,s),(-1,-s)$ have spin $s$ and combined mass $2M$ at

    e_c=(R²+R⁻²)/2=1+a²/[2(1−a)],   b_c=−a/[4(1−a)]∈(−1/12,0).

For each sign move the boundary unit **up** in energy by $2a\delta$
and one unit at $e_c$ **down** by that same amount, where
$\delta=1/100$. Thus the two $b$'s change from $1,b_c$ to
$1-\delta,b_c+\delta$. The new twists are $a/50$ and
$2a(1-\delta)+a^2/[2(1-a)]$, respectively. The circle mass left
at the latter's old location is at least $2M-1$. No scalar unit is
used for either shift.

As in ST §1 perform these moves by adding to $H$ the sum over primitive
bottom rows $(d,l)$ modulo sign of

    |dτ+l|⁻¹ Σ_{s=±1} exp(2πis x′)
      × [T(1−δ)+T(b_c+δ)−T(1)−T(b_c)],
    T(b)=exp(−2π(1−2ab)y′),    x′+iy′=γτ.

Here $\gamma$ is any determinant-one integral matrix with that bottom
row. All shifted seed energies are positive, so each difference costs
at most $4\pi a\delta y'$. The sum is normally convergent on compact
sets with the required modular law, and the identity row makes the
stated moves. Its nonidentity part at $i$ is $O(a\delta)$.

## 3. Density change

Use the normalization of ST: take $J\ge0$ by parity,
$E=\Delta-2a>J$, and omit the common factor $2/\sqrt{E^2-J^2}$.
Put

    A=2π√(2a(E+J)),   B=2π√(2a(E−J)),   N=A²+B²,    A≥B>0,
    C_b(v)=cosh(√b v) if b≥0, cos(√(−b) v) if b<0,
    P_b(v,w)=C_b(v) C_{b−1/a}(w),
    Q(v,w)=P_{1−δ}(v,w)+P_{b_c+δ}(v,w)−P_1(v,w)−P_{b_c}(v,w).

The change in the nonidentity density equals

    Σ_{d≥1} [K_d(J,−1)Q(A/d,B/d)+K_d(J,1)Q(B/d,A/d)]/d,          (3)
    K_d(J,s)=Σ_{l mod d, (l,d)=1} exp(2πi(Jl+s l⁻¹)/d).

Indeed the two squared cosine arguments of ST §1 are
$4\pi^2(e\pm s)(E\pm J)/d^2$, using cosh for negative squares.
Substitution gives the displayed factors. The same proof of absolute
Fourier inversion applies separately to each difference since its
joint constant cancels. We use $|K_d|\le d$, $K_1=1$.

Let $G(v,w)=\cosh(v)\cosh(w)-1-(v^2+w^2)/2$.
In our units the old density is at least

    (N/4) A_J ∫(2−u)dω(u) + (2−ζ(3)) G(A,B)
        ≥ (3/4)G(A,B),                                         (4)

where $A_J=(\sum_{h\mid J}h^{-2})/\zeta(3)<2$ (all positive $h$
for $J=0$). Indeed SC §4 bounds the contribution of each scalar
seed by its linear term, with a nonnegative remainder. For the unit
vacuum keep also the $h=1$ remainder in its Möbius decomposition:
at arguments $A+B,A-B$ the one-variable remainders are
$\cosh z-1-z^2/2$, their average is $G(A,B)$ and the coefficient
is at least $2-\zeta(3)$. Also
$1+2^{-3}+\int_2^\infty x^{-3}dx=5/4$ bounds $\zeta(3)$.

## 4. Bounded arguments: cancellation at second order

Suppose $A\le10$. For $0\le v,w\le10$ and $b_c\le b\le1$,

    |∂²P_b(v,w)/∂b²| ≤ 27 G(v,w).                               (5)

To check this, for $b\le1$ the absolute values of $C_b(v)$ and its
first two $b$ derivatives are bounded respectively by

    cosh v,    v sinh(v)/2,    (v² cosh v−v sinh v)/4.

For nonnegative $b$ use the nonnegative series at $b=1$. For
$b\le0$ the sharper bounds $1,v^2/2,v^4/12$ follow with
$z=v\sqrt{-b}$ from $|\sin z|\le z$ and
$|\sin z-z\cos z|\le\int_0^z t|\sin t|dt\le z^3/3$,
using continuity at zero. Apply the sharper bounds to the second
factor of $P_b$ since $b-1/a<0$. The product rule now bounds the
left side of (5) by

    (v² cosh v−v sinh v)/4 + v sinh(v) w²/2 + cosh(v) w⁴/12.

With $g(v)=\cosh v-1-v^2/2$ we have
$v^2\cosh v-v\sinh v\le v^2g(v)+v^4/3\le(v^2+8)g(v)$,
$v\sinh v\le(v+2)(\cosh v-1)$ by $e^v-1\ge v$,
and $w^4/12\le2g(w)$. Compare the three terms to

    G(v,w)=g(v)+(cosh v−1)w²/2+cosh(v)g(w).

The maximum coefficient needed is at most
$\max((10^2+8)/4,12,2)=27$, proving (5).

Write the balanced difference as the integral from $0$ to $\delta$
of $\partial_bP_{b_c+x}-\partial_bP_{1-x}$ (at the same arguments).
The two derivative parameters differ by at most $13/12$.
By (5), $|Q(v,w)|\le27(13/12)\delta G(v,w)$.
All terms in the series for $G$ have nonnegative coefficients and
total degree at least four. Hence $G(A/d,B/d)\le d^{-4}G(A,B)$.
The absolute value of (3) is at most

    2·27·(13/12)·δ·(9/8) G(A,B) < (3/4)G(A,B),

since $\zeta(4)\le1+1/16+\int_2^\infty x^{-4}dx<9/8$.
Thus the combined density is strictly positive even at zero slack.

## 5. Large arguments: a bound independent of the population

Suppose $A\ge10$. The contribution of $\sigma$ alone is at least
$-N$ by SC §4, since $\int(2-u)d\sigma\ge2L-2M=-2$ and $A_J<2$.

For the vacuum and the first shift at $d=1$ put
$r=\sqrt{1-\delta}$, $k=\sqrt{1/a-1}$, $k'=\sqrt{k^2+\delta}$.
The key regrouping of ST §3 gives

    cosh A cosh B + P_{1−δ}(A,B) − P_1(A,B)
        ≥ (1−δ) cosh(rA) cosh B.

Indeed the left side equals
$(\cosh A-\cosh(rA))(\cosh B-\cos(kB))+
\cosh(rA)(\cosh B+\cos(k'B)-\cos(kB))$,
and $|\cos(k'B)-\cos(kB)|\le\delta B^2/2$.
The other shift at $(A,B)$ costs at most $2\cosh(\sqrt\delta A)$
since $b_c\le0$. Both shifts at $(B,A)$ together cost at most
$4\cosh B$.

For $d\ge2$ the absolute vacuum tail is at most
$(N/2)\cosh(A/2)\cosh(B/2)$ as in ST §3. The spinning tail is at
most $2\delta N\cosh(A/2)$: the first derivative bounds of §4
give $|\partial_b P_b(v,w)|\le(v^2+w^2)\cosh(v)/2$ on the same
$b$ interval for all $v,w\ge0$, and there are two shifts in two
orientations with $\sum_{d\ge2}d^{-2}<1$.

Including the $-1$ in the vacuum seed's $d=1$ difference in SC (4),
and dividing by $\cosh B$, we therefore have a lower bound

    (1−δ)cosh(rA) − 5 − N − 2 cosh(A/10) − (1/2+2δ)N cosh(A/2).

Divide again by $\cosh(A/2)$. The positive term exceeds
$0.98 e^{0.49 A}$ since $r\ge0.99$ and $e^{-A}<10^{-4}$.
The sum of costs is less than $(9/8)A^2$, using $N\le2A^2$,
$\cosh(A/2)>50$ and $\cosh(A/10)\le\cosh(A/2)$.
At $A=10$ the positive bound wins since $e^{4.9}>120$,
and $e^{0.49 A}/A^2$ is increasing thereafter. The estimates hold
uniformly as $B\downarrow0$.

## 6. Completion

The combined nonidentity rows thus have positive densities on
$E>|J|$ and the absolutely inverted formulas leave no threshold atom.
SC's Fejér argument applies to this combined periodic function at each
temperature, yielding absolute thermal convergence over all spins.
Its thermal mass at $i$ after the central shift is $O(aM)$ by the
primitive-series bounds of SC and §2. In particular its scalar
part cannot change the limit. More importantly, even at finite $a$,
this entire component has $\Delta-|J|\ge2a$. So do the unshifted
circle terms. Section 2 handles the moved atoms and the assigned
scalars; the vacuum subtraction at $\Delta=2,J=0$ still leaves
$2M-1$ units from $(m,n)=(0,\pm2)$. This proves (1).

The assigned scalars converge in the scaled thermal sense by bounded
convergence as in SC §5, and the remaining scalar circle terms escape
to infinity with convergent thermal masses. Thus the full weak limit
exists with the claimed finite part. The shifts change $W_a$ by
$O(a\delta)$, so its limit is unchanged. Integrality of the atomic
part for counting $\lambda$ follows from $M\in\mathbb Z$ and the
explicit unit moves.

Run `python3 verify.py` for finite algebra checks of the constants and
normalizations. Positivity for all arguments is proved above.
