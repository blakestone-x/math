# Pinned phases on separate branches

This addendum to [the pinned-phase proof](pinned.md) allows several
different mechanisms at the same root. It also gives a way to remove
pendant paths before applying a phase test. The references and notation
are those of the [manuscript](manuscript.md).

Fix a time $T>0$. Let $C$ be connected with positive couplings,
$T<t_C$, and let $D\to C$ be a double cover, possibly trivial.
Put $r\ge0$ on $C$ with at least one positive entry. Define

$$
 \beta=\arg Z_C(r+iT\mathbf1),\qquad
 \gamma=\arg Z_D(\pi^* r+iT\mathbf1).
$$

All phases continue from time zero. They are strictly positive.
Indeed, one can adjoin a vertex adjacent with strengths $r_v$ to
each $v$ with $r_v>0$, pin it to $+1$ at zero angle, and use
[W, Lemma 2.27]. This also proves nonvanishing, including on each
component of a trivial cover. We call the desired comparison
$\gamma\ge2\beta$, with strict inequality for a nontrivial cover.

**Branch criterion.** Assume $\beta<\pi/2$. The desired comparison
holds if any of the following applies.

1. No two negative cycles of $C$ are vertex-disjoint.
2. $T\le t_D$.
3. $\beta\le\pi/4$.

For a trivial cover equality is immediate. Assume $D$ is connected.
For the first case, (6) in the manuscript expresses
$Z_C^2-Z_D$ as a positive sum of $Z_{C-U}^2$. All partition functions
here are at the displayed fields, restricted to the surviving sites.
By the first-region argument of (10) in [the pinned-phase proof](pinned.md),
each remaining base phase $\beta_U$ lies in $[0,\beta]$.
After multiplication by $e^{-2i\beta}$ every term on the right has
nonpositive imaginary part. The term $U=V(C)$ has strictly negative
imaginary part since the corresponding weight in (5) is positive.
Thus $\sin(\gamma-2\beta)>0$. As $\gamma-2\beta>-\pi$, this
implies $\gamma>2\beta$.

For the second case suppose $\gamma\le2\beta$. In (5), with $G=C$
and $H=D$, each remaining cover phase is between $0$ and $\gamma$
by the same argument applied to $D$ at time $t<T$, then by continuity.
If the remaining partition sum vanishes at $T$ it contributes zero.
Rotating by $e^{-2i\beta}$, the left side is real and all summands
on the right have nonpositive imaginary part. Again the single
set $V(C)$ gives strict negativity, a contradiction.

For the third case only $t_D<T$ remains. The argument of the
corollary in [the pinned-phase proof](pinned.md), starting with a
small positive multiple of $\pi^*r$ at $t_D$, gives
$\gamma>\pi/2\ge 2\beta$.

**Application.** At a vertex $i$ of the base $G$ take $T=t_G$.
For each component $C$ of $G-i$, use $D=\pi^{-1}(C)$ and
$r_j=\sum_{e: e=ij}J_e$. Each such $C$ meets the hypotheses
$T<t_C$ and $r\ne0$. By pinning $i$ in the base and its whole
fiber in the cover,

$$
 T+\sum_C\beta_C=\pi/2,\qquad \Psi(T)=2T+\sum_C\gamma_C.
$$

If each branch satisfies one of the three criteria, then
$\Psi(T)\ge\pi$ with equality precisely for a cover trivial off $i$.
As in the pinned-phase proof the same conclusion holds for the
single lifted vertex of a connected double cover. Only one component
can have $\beta_C>\pi/4$, so only that component can require either
of the first two tests.

## Propagation through one contact

Suppose $r$ is supported on a single vertex $j\in C$. Then it
also suffices to know the weak inequality

$$
 \Psi_{D,\pi^{-1}(j)}(T)\ \ge\ 2\psi_{C,j}(T).                \tag{11}
$$

In particular one can test (11) using the preceding branch comparisons
on the components of $C-j$ at the *same* time $T$. Indeed,
the two pinned phases in (11) are respectively $2T+\sum\gamma$
and $T+\sum\beta$ for those branches, with the new real fields
given by the couplings from $j$. The latter phase is strictly below
$\pi/2$ since $T<t_C$. This gives a finite recursive test down a
pendant path.

**Proof.** We only need $D$ connected, $t_D<T$. Let $z=\tanh r_j$.
Divide the base sum by $\cosh r_j$ and the cover sum by $\cosh^2 r_j$.
The resulting polynomials are

$$
 L(z)=a+ibz,\qquad Q(z)=c+idz+ez^2
$$

with real coefficients $a,b,c,d,e$. This follows by expanding
$1+z\sigma$ on the marked spins and using spin reversal. The
normalizations preserve the phases. At $z=1$ the polynomials equal
twice and four times the corresponding pinned sums. They are
nonzero for $0<z\le1$ at every time by Lee–Yang and pinning, so
the phases continued from time zero vary continuously in $z$
on this interval. Write $\delta(z)=\arg Q(z)-2\arg L(z)$.

As $z\downarrow0$ the base phase tends to zero by $T<t_C$.
The cover phase at time $t_D$ has limit at least $\pi/2$, as in
the corollary cited above. Since the phase is strictly increasing
in time, $\delta(z)>0$ for all sufficiently small $z>0$. By (11),
$\delta(1)\ge0$.

Now $\operatorname{Im}(Q(z)\overline{L(z)}^2)/z$ is affine
in $z^2$. If it vanishes identically, $\delta$ is a constant
multiple of $\pi$ on the positive interval and is strictly positive.
Otherwise it has at most one zero in $(0,1]$, necessarily simple.
A negative interior $\delta$ would require two distinct zeros
of $\delta$, including a possible zero at $1$. An interior
attainment of zero without a sign change would give a nonsimple
zero. Both are impossible. This proves the strict comparison at
every finite $r_j>0$. $\square$

For instance, start with several disjoint triangles joined to one
central vertex by one edge each. Put one twist inside each triangle.
Extend an arbitrary path from the center to a new root. At any time
below the first zero of the graph before adding that root, one can
peel the consecutive single contacts up to the center and then
apply the first criterion to each triangle. The root comparison at
the first zero of the full graph follows. This argument allows
arbitrarily many disjoint negative cycles and needs no test of the
first zero on the lifted graph with the root fiber removed.
