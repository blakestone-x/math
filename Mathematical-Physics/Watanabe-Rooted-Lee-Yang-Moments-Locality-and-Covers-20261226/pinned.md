# A second criterion for the pinned phase

The cycle restriction in [Theorem 3](manuscript.md) can be replaced
for the pinned conclusion alone by a comparison on a single deletion.
This permits arbitrarily many disjoint negative cycles.

**Theorem 5.** Let $H\to G$ be a connected double cover of a connected
graph with strictly positive couplings. Fix $i\in V(G)$,
write $S=\pi^{-1}(i)$, $Y=H-S$, and let $T=t_G$. Assume $T\le t_Y$,
where for a disconnected graph the first zero means the earliest
among its components. Then $\psi_{H,x}(T)\ge\pi$ for each $x\in S$.
Equality holds precisely when the cover over $G-i$ is trivial.

**Proof.** Put $r_j=\sum_{e:\,e=ij}J_e$ for $j\ne i$. Pinning both
vertices of $S$ to $+1$ gives the sum

$$
 B(t)=e^{2it}Z_Y(\pi^*\mathbf r+it\mathbf1).
$$

Its continuous argument $\Psi(t)$ starting at zero is strictly
increasing [W, Lemma 2.27]. By the involution exchanging the sheets and
global spin flip the sum with $(+1,-1)$ on $S$ is real, so
$\operatorname{Im}B(t)$ equals the imaginary part of the sum pinned
at $x$ alone [W, Proposition 12.3(i)]. Both sums are nonvanishing.
Thus the first positive time that $\Psi$ reaches $\pi$ is the first
such time for $\psi_{H,x}$, by strict increase of both phases.

For $U\subseteq V(G)-\{i\}$ write $B_U(t)$ for the analogous sum
after deleting both lifts of $U$. For $0\le t<T$,

$$
 0\le \arg B_U(t)\le\Psi(t).                                   \tag{10}
$$

To see this, allow the edges of $Y$ and the nonnegative real fields
$\pi^*\mathbf r$ to be weakened independently. The imaginary field
stays in the first region by $T\le t_Y$ and [W, Theorem 2.10].
Throughout, the partition function is nonzero by [W, Lemma 7.5].
Its continuous argument starting at $t=0$ is nondecreasing in each
coupling, since the derivative is
$\operatorname{Im}\langle\sigma_j\sigma_k\rangle\ge0$
by the same lemma. It is also nondecreasing in each real field.
Indeed, writing $X$ for the current graph, $Z$ for the partition
function, and $F_D=Z_D(it\mathbf1)$, [W, Lemma 7.4, (7.5)] with
empty insertion set gives

$$
 |Z|^2\operatorname{Im}m_{X,j}
   =\sum_{A:\,j\notin A} c_{\emptyset}(A)
       F_{X-A}^2 M_{X-A,j}(t\mathbf1)\ge0 .
$$

Here $M$ is the imaginary magnetization in zero real field,
$M=-i m$, nonnegative in the first region by [W, Lemma 7.1].
The left side follows by taking the half sum of the two spins in
the duplicated identity and dividing by $i$. Turn off all edges
and real fields touching the lifts of $U$. The resulting isolated
spins contribute positive factors $2\cos t$ because $t<T\le\pi/2$.
Removing them leaves the argument unchanged. Turning off all real
fields similarly bounds the argument of the remaining partition
function below by zero. Adding $2t$ proves (10).

Assume there is a negative cycle avoiding $i$ and
$\psi_{H,x}(T)\le\pi$. Then $\Psi(T)\le\pi$, and (10) gives
$\operatorname{Im}B_U(T)\ge0$ by continuity of the sums, even if
some vanish at $T$. Apply (5) of the manuscript with imaginary field
and differentiate in the base angle at $i$ at $T\mathbf1$.
The left side is zero because $F_G=0$. Terms deleting
$i$ give zero. For all others the derivative of the remaining
partition function is $-4\operatorname{Im} B_U(T)$, where $U$ is
the union of the selected sets. Thus each term on the right is
nonpositive.

Take as the selected family all vertex sets of connected components
of $G-i$ containing negative cycles. It is nonempty and each factor
$D$ is positive by [W, Lemma 4.3]. The remaining base $G-U$ is
connected and contains $i$. The cover is trivial over its complement
of $i$. Thus $B_U(T)$ is the square of the sum on $G-U$ pinned at $i$
by [W, Lemma 2.29]. This latter sum has argument strictly between zero
and $\pi/2$, since $T<t_{G-U}$ by strict deletion [W, Lemma 2.23].
Consequently $\operatorname{Im} B_U(T)>0$, contradicting the derivative
identity. The case of no negative cycle avoiding $i$ is equality by
[W, Proposition 12.3(ii)]. $\square$

For example, join an extra vertex $i$ to every vertex of a disjoint
union of triangles. Twist one edge in each triangle. With those
triangle couplings fixed, increasing all couplings at $i$ without
bound forces the base spins to agree. Its normalized characteristic
function converges uniformly to $\cos(|V(G)|t)$ by the finite spin sum.
Thus $T$ tends to $\pi/(2|V(G)|)$, whereas $t_Y\ge\pi/12$ since each
component of $Y$ has six spins. With at least two triangles the
criterion eventually holds.

**Corollary.** The same conclusion holds for every connected double
cover with $T\ge\pi/4$, at every vertex. This gives the pinned
strengthening throughout the regime of [W, Theorem B] for two sheets.

It suffices to treat $t_Y<T$. Write
$\alpha(t)=\Psi(t)-2t=\arg Z_Y(\pi^*\mathbf r+it\mathbf1)$.
This is strictly increasing because every unpinned vertex contributes
strictly positively to the phase derivative in the proof of
[W, Lemma 2.27(i)]. The graph $Y$ is nonempty. At $t=t_Y$, choose
a component $C$ realizing the first zero. The real field vector $r'$
induced on $C$ is nonnegative and positive somewhere by connectedness
of $H$. As $\epsilon\downarrow0$,

$$
 Z_C(\epsilon r'+it_Y\mathbf1)=i\epsilon b+O(\epsilon^2),\qquad
 b=-\sum_{j\in C}r'_j\partial_{y_j}F_C(t_Y\mathbf1)>0,
$$

with $F_C(\mathbf y)=Z_C(i\mathbf y)$ here, by [W, Lemma 2.13].
For every $\epsilon>0$ the sum is nonzero at every real $t$ by the
strict Lee–Yang theorem, since $C$ is connected and $r'$ is nonzero.
Its continuous phase at $t_Y$ is nonnegative and nondecreasing in
$\epsilon$ by the same first-region argument as (10), passing to
$t_Y$ from below. Its limit as $\epsilon\downarrow0$ is therefore
at least $\pi/2$ by the displayed expansion. All other components
have nonnegative phase at $t_Y$ by the same continuity argument.
Thus $\alpha(T)>\alpha(t_Y)\ge\pi/2$, so $\Psi(T)>\pi$.
In this case the cover over $G-i$ cannot be trivial, since that
would give $t_Y=t_{G-i}>T$.

Before the [branch refinements](components.md), the remaining range has $t_Y<T<\pi/4$ and
two disjoint negative cycles.

[W] Yusuke Watanabe, [A Covering Conjecture for the First Lee–Yang
Zero of the Ferromagnetic Ising Model](https://arxiv.org/abs/2612.02542v1)
(2026).
