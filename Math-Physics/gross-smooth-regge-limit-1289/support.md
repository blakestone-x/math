# How the spectator choice changes the growth rate

In the five-point model of
[batch 1287, §§1–3](../gross-smooth-regge-circle-1287/theorem.md),
let $g$ be nonzero, real, smooth and flat at both ends of $[0,1]$.
Take $0<\Re a<1,\;0<\Re b<1$ and $\Re h>0$. With $d(y)=y(1-y)$ put

    E(y) = exp(g(y)+g(1−y)),
    Q(y) = (E(y)−1)(1−a−hy) + E(y)d(y)g′(1−y),
    L(u) = (1−y)^(b−1) Q(y),        y=exp(−u), u>0.

The power uses a real logarithm of the base. As derived in 1287,
the ordered-fan level-one partial residue $F_g$ equals the Laplace
transform of $L$ plus the reference

    F₀(w) = (1−a) Beta(w,b) − h Beta(w+1,b).

Its reference mean of the modulus on the half-integer circles
tends to zero. Flatness gives a continuous extension $L(0)=0$
and integrability against every exponential at infinity.

If $Q$ vanished everywhere, subtracting the equations at $y$ and
$1-y$ would give

    d E′ = h d′ (E−1).

Thus $(E-1)d^{-h}$ would be constant and hence zero by flatness
at zero. Then $Q=0$ would imply $g'=0$, a contradiction.
So the [circle limit theorem](theorem.md) applies and gives the
exact limit $S(a,h)=\sup\{-\log y:0<y<1,\ Q(y)\ne0\}$,
independent of $b$.

## At most one exceptional pair

Define the intrinsic support endpoint

    S* = sup{−log y : 0<y<1, (E(y)−1,g′(1−y)) ≠ (0,0)}.

Always $S(a,h)\le S_*$. For any two distinct pairs $(a,h)$,
the larger of their rates equals $S_*$. Indeed on any interval
$0<y<\epsilon$ where both $Q$ vanish, subtraction shows that
$E-1$ times a nonzero affine polynomial vanishes. Continuity gives
$E=1$ there and then $g'(1-y)=0$. This proves the assertion by
taking tails in $-\log y$. Since conjugate pairs have identical
support for real $g$, a strictly smaller rate can occur only at
a real pair. Also $S_*<\infty$ exactly when $g$ vanishes on
neighborhoods of both endpoints: vanishing of $g'(1-y)$ near
zero gives $g(1-y)=0$ there, and $E=1$ then gives $g(y)=0$.

## The exception can be arbitrarily strong

Fix any real admissible $a,h$. Choose
$0<\delta<\min(1/2,(1-a)/h)$. On $(0,\delta)$ let $u$ be a
small positive multiple of $\exp(-1/[y(\delta-y)])$, extended
smoothly by zero. Write $A=1-a-hy$. Take the multiple small enough
that $|d u'|<A/2$ throughout this interval; $A$ has a positive
lower bound and the unscaled derivative is bounded. Define

    g(1−y) = u(y),       E₀(y) = A/(A−d u′),
    g(y) = log E₀(y) − u(y)                 for 0<y<δ,

and set $g=0$ elsewhere outside the two indicated intervals.
These pieces glue smoothly since $u$ and $E_0-1$ vanish to
all orders at the joins. The function is nonzero arbitrarily
near one, so $S_*=\infty$.

On $0<y<\delta$ we have $E=E_0$, $g'(1-y)=-u'(y)$, hence
$Q=(E_0-1)A-E_0 d u'=0$. It also vanishes on the middle interval.
However it cannot vanish on any interval immediately to the right
of $1-\delta$: reflection would give the displayed ODE just to the
left of $\delta$, where $E(\delta)=1$ forces $E=1$ by the constant
solution formula. This would give $u'=0$ there, contrary to
$u>0$ and $u(\delta)=0$. Consequently

    S(a,h) = −log(1−δ),      S(a′,h′) = ∞  for every different pair.

The first rate can be arbitrarily small and positive. This concerns
the specified partial residue, not any general physical spectrum.
