# The self-dual circle and a larger positive-measure gap

Under the exact hypotheses of [1330](../near-c1-strict-fixed-gap-1330/README.md),
for every $a=(c-1)/24\in(0,1/8000]$ the same construction can be
modified to yield an attained nonvacuum gap

    1/2 + 2a = 1/2 + (c−1)/12.

It still has $\Delta-|J|\ge a^2/(50\cosh100)$ and $F(i)\to U_1(i)$,
using parity-symmetric nonnegative measures with the ordinary vacuum,
integral spins and full reduced modular invariance. The atom weights
need not be integers and a continuous component is present. This does
not give a compact CFT, an integral-spectrum example or optimality.
At $c=1.003$ the gap is $0.50025$, below the $0.5005$ nonintegral
upper bound reported in [Benjamin et al., Fig. 1](https://arxiv.org/html/2611.07011v1).

Use the notation and starting function $H_*$ of 1330. Keep its
spinning correction unchanged. We make two modifications before
subtracting the radius mixture. First, replace $U_{R_*}$ by $U_1$.
This raises its lowest nonorigin energy to $E=1/2$, where as usual
$E=\Delta-2a$. But now there is no circle unit at $\Delta=2$ for
the vacuum subtraction. To repair this without a first-order cost,
add the scalar Poincaré series

    Σ_{(d,l)} |dτ+l|⁻¹ [T(1−a) + T(1+a) − 2 T(1)],
    T(β)=exp(−4πβy′),    y′=y/|dτ+l|²,

with the primitive rows modulo sign of
[1326, §2](../near-c1-scaled-scalar-converse-1326/README.md).
The bracket has modulus at most $(4\pi ay')^2$ by the second
derivative in $\beta$. This gives absolute locally uniform convergence,
the same modular law by reindexing, and an $O(a^2)$ change at $i$
from this series. The identity row takes two of the four circle
units at $E=2$ and places one each at $E=2-2a$ and $2+2a$.
The first covers exactly the missing $\Delta=2$ subtraction.

Write $\rho_J$ for the original **continuous** starting densities of
1330 (before subtracting radii), $p_J$ for their change, and $h$ for
the original Möbius inverse. The new inverse is $h_* = h+q$ with

    q(t) = (1/2) Σ_{l≥1} μ_ar(l) p₀(t/l²)/l².

Use the modified starting function above in 1330 (1), with the
correction $\int_0^{1/2} h_*(t) [U_1-U_{1/\sqrt{2t}}]dt$.
We prove positivity by controlling the changes in every mode.
A useful point is that **only $t h_*(t)$ needs to be increasing**,
not necessarily $h_*$ itself.

## 1. The perturbation

Let $C=8\pi^2 a$, $E>|J|$, $N=2CE$ and
$\mathcal D f=f(1-a)+f(1+a)-2f(1)$. By the scalar inversion of
1326 §3,

    p_J(E) = 2/√(E²−J²) Σ_{d≥1} c_d(J)/d × 𝒟 f_d,
    f_d(β) = cos(√(8π²β(E+J))/d) cos(√(8π²β(E−J))/d).

Here $c_d$ is the Ramanujan sum. Indeed each shifted energy $2\beta$
has the kernel of 1326 (4) with $a(2-u)=-2\beta$; the constants
cancel in $\mathcal D$. The same absolutely convergent power-kernel
inversion applies to each exponential minus one, so no threshold
atom arises. For any real $w$,

    |∂²_β cos(w√β)| ≤ w²/(2β)

by differentiation and $|\sin z|\le|z|$.
Average at the sum and difference arguments by the product identity.
The average of their squared frequencies is $N/(ad^2)$.
Since $|\mathcal D f|\le a^2\sup_{[1-a,1+a]}|f''|$,
$|c_d(J)|\le d$ and $\zeta(2)<2$,

    |p_J(E)| ≤ [2a/(1−a)] N/√(E²−J²).                          (1)

## 2. The inverse on the scalar axis

Write $w=4\pi\sqrt2$, $Z(x)=\frac12\mathcal D\cos(w\sqrt{\beta x})$,
where $\mathcal D$ acts on $\beta$. For $J=0$ the product in §1
is a squared cosine, giving exactly

    t q(t) = Σ_{l,d≥1} μ_ar(l) φ(d)/d × Z(t/(ld)²).             (2)

In particular $|Z(x)|\le a^2 w^2 x/[4(1-a)]=aCx/(1-a)$.
We also have

    |Z′(x)| ≤ a² [w²/(8(1−a)) + w³√x/(16√(1−a))].

Indeed differentiate in $x$ first to obtain
$-w\,\mathcal D[\sqrt\beta \sin(w\sqrt{x\beta})]/(4\sqrt x)$.
For $v=w\sqrt x$ the second derivative in $\beta$ of
$\sqrt\beta \sin(v\sqrt\beta)$ is

    −sin(v√β)/(4β^(3/2)) + v cos(v√β)/(4β) − v² sin(v√β)/(4√β),

which gives the bound, extended to zero by continuity.
Thus (2) and its first derivative converge absolutely uniformly on
bounded intervals by $\sum_{l,d}(ld)^{-2}<4$. In particular $q$ is
bounded, the Möbius series in its definition is absolutely convergent,
and the inversion in 1330 (3) applies to $\rho_0+p_0$ and $h_*$.
Using $w^2=4C/a$, $z=Ct$, we have

    |q(t)|/C ≤ 4a/(1−a) < 1/100,
    |(t q(t))′|/C ≤ 2a/(1−a)+2√(az/(1−a)) ≤ 1/100 + √z/40.

From 1330 §2 we have $h(t)/C\ge1/\zeta(3)-1/100>49/100$
globally by monotonicity, and

    h′(t)/C² ≥ (1/20−8/(100 cosh 100)) cosh(√z) ≥ 1/25.

It follows that $h_*>0$ and

    (t h_*(t))′/C ≥ 48/100 + z/25 − √z/40 > 0.

On $0<t\le1/2$ we also have $h_*(t)\le C(1/\zeta(3)+2/100)$.

## 3. All sectors after subtraction

The same absolute thermal and modular bounds as in 1330 hold for
the radius integral because $h_*=O(a)$ on the interval of use.
For scalars the continuous density vanishes on $0<E<1/2$ as before.
Above $1/2$ the paired terms in the two sums of 1330 §3, at
$x=E/n^2>1/2$, give

    (2/E) [x h_*(x) − (1/(4x)) h_*(1/(4x))] > 0.

For $J>0$, strip off $N/\sqrt{E^2-J^2}$ and put
$S_J=\sum_{m\mid J}m^{-2}$. By (1) and 1330 (5) the modified starting
density in these units is at least $S_J/\zeta(3)-2/100$.
The loss is at most $(1/\zeta(3)+2/100)(S_J-1/2)$ by the identical
two-root calculation of 1330 §4. This is strictly smaller since
$S_J<2$ and $1/(2\zeta(3))>1/4$. This comparison is uniform up to
the integrable threshold singularity; the radius maps have no
nonorigin atoms. Parity supplies $J<0$. The continuous part has absolute
thermal convergence by the same Fejér argument as 1326 §4 for the
positive combined starting densities, and the separate absolute
bound on the moving mixture.

Finally the compensator only increases the coefficient of $U_1$;
the moving circle origins cancel against it. The unchanged spin-one
units obey the strict twist lower bound, and the remaining circular
and continuous terms have twist at least $2a$, as does the extra
scalar at $E=2+2a$. The fixed circle keeps all four lowest scalar
vectors at $E=1/2$, with strictly positive mass, proving the exact gap.
The population limit follows from Gaussian continuity $U_{R_*}(i)\to
U_1(i)$ and the bounds above.

Run `python3 verify.py` for exact arithmetic and kernel checks.
