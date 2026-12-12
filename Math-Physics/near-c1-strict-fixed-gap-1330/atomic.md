# A fixed-gap variant with integral atomic part

Use the [fixed-gap construction](README.md), including $0<a\le1/8000$,
$R_*=\sqrt{1-a}$, the inverse $h$, and the *unmodified* starting function
$H_*$ with one fixed circle. One can retain every conclusion of that
theorem and additionally arrange that **every atom of the nonvacuum
measure has positive integer mass**. There is still a nonzero
absolutely continuous component. This is not an integer spectrum,
or a claim that all spectral windows have integral mass.

In (1) replace only the *positive compensator inside the integral*.
Explicitly let $b=(1-a)/2$ and take

    U_avg = (2/a) ∫_b^{1/2} U_{1/√(2v)} dv,
    H_new = H_* + ∫₀^{1/2} h(t) [U_avg − U_{1/√(2t)}] dt.

Both terms in the bracket have origin coefficient one. All unsigned
integrals converge absolutely at every temperature and locally uniformly
on the upper half-plane: the moving sum is bounded in absolute thermal
norm by a constant times $1+t^{-1/2}$ for $0<t\le1/2$ by Gaussian
integral comparison; $h=O(a)$ there and $b>1/4$. In particular the
normalized average has uniformly bounded thermal norm at $i$. Modularity,
parity and the limiting population follow as before.

For any fixed pair $(m,n)\ne(0,0)$ the energy
$E(v)=m^2v+n^2/(4v)$ is nonconstant: at any fixed value $E$,
$4m^2v^2-4Ev+n^2=0$ is a nonzero polynomial of degree at most
two. Its derivative as an energy map vanishes at most once on
$v>0$; partitioning into the regular intervals and discarding that
single parameter shows that the pushforward of either weighted
radius integral for this pair is absolutely continuous, not merely
atomless. Countable sums preserve this property. The only constant
shell was the canceled origin.

The starting densities minus the moving negative part were already
proved nonnegative in the fixed-gap proof, §§3–4, without using the
positive compensator. The new positive part, apart from its canceled
origin, has $E\ge b$ since $v\ge b$ and $1/(4v)\ge1/2$.
It also has $E\ge|mn|$, hence twist at least $2a$ after restoring
the shift. It has positive continuous mass, for example from
$(m,n)=(1,0)$ for $b<v<1/2$ since $\int h>0$.

The atoms are therefore exactly the nonorigin terms of the single
$U_{R_*}$ in $H_*$ with one scalar unit removed at $\Delta=2$,
plus one unit each at $\Delta=1+2a\delta$, $J=\pm1$.
At $\Delta=2$ there were at least two scalar units from $(0,\pm2)$.
All remaining masses, including any coincident contributions,
are positive integers. The lowest scalar from $(0,\pm1)$ remains
at $\Delta=1/2+3a/2$ with mass two. The continuum begins at the
same lower endpoint in the sense of support.
