# Counts for trees and for graphs with bridges

27 December 2026 · Proposed corollaries

Let $P$ be a set of $n$ points and $L=\log(2n)$. For a fixed connected simple graph $G$ with $v$ vertices and $k$ bridges count labeled vectors of edge lengths of injective drawings, allowing crossings. In the following table, take a starting set satisfying the indicated assumptions. An ambient set with a fixed positive fraction of this type inherits its lower bound, with constants depending also on the fraction. The gain $g$ is evaluated on the starting set.

| Assumptions | Gain $g$ |
|---|---|
| [One factor of bounded doubling](horizontal-doubling.md), arbitrary real levels | $1$ |
| [Local congruence restrictions](crt-pins.md) | $\displaystyle\prod_{p\ {\rm far}}(1-1/p)^{-1}$ |
| [Regular blocks of primes](regular-crt.md) | $1$ |
| [Intermediate primes](sparse-middle.md), first theorem with the slack below | $\sqrt{\min(T,\mathcal R)}$ |

We obtain
$$
           |\mathcal D_G(P)|\gg_G n^{v-1}
                              \left(\frac{g}{\sqrt L}\right)^k.       \tag{1}
$$
Constants may depend on the fixed class parameters. **Trees** use only the respective pinned arguments. For general $G$ this corollary also assumes the rooted bridgeless theorem of the repository in the form used in [Extensions §4](../pinned-604-additive-sets/extensions.md). In particular (1) does not rely on the conditional short-list reductions or on a general ordinary-distance theorem. The triangle argument with a growing logarithmic loss in [Repeated triangles](triangle-inverse.md) has different dependencies.

## Why the gain persists

Each listed pinned lower bound applies to every subset $S\subset P$ of fixed positive relative size with
$$
                \sum_{x\in S}D_x(S)\gg |S|^2 g/\sqrt L.             \tag{2}
$$
In the first three rows only the fixed density decreases. In the second row the proof gives $\Omega$, the product for all tested primes. By Mertens' estimate in the split class this is comparable to $g/\sqrt L$. One may change the two cutoffs by fixed factors at the lower end and fixed powers at the upper end, since the products over those differences are bounded above and below by positive constants. This accounts for the dependence of the cutoffs on relative size. The example at the end of that note therefore gives a gain of order $(\log\log m)^{k/2}$ in (1) over the universal target.

For the fourth row impose $T\le (c/2)\sqrt{\log N}$ and $\mathcal R\ge 2 C T^{1-c_1}$ with the constants of the first theorem there, as $T\to\infty$. Work in the nontrivial quadratic case of that theorem. If $|S|\ge \rho n$ for fixed $\rho>0$, then $T_S=T+O_\rho(1)$ and $\mathcal R_S\ge\mathcal R-O_\rho(1)$. Indeed $E(S)\le E(P)$ and the remaining quantities other than the density are attached to the same rectangle. This proves (2) for all large $T$. In particular any fixed power saving $E(P)\le n^3/K^\lambda$ with fixed $\lambda>0$ gives $g\asymp_\lambda\sqrt T$ in this range. This argument does not assume heredity of a joint covering list with a fixed allowed error.

## Assembly

In any fixed positive fraction $S$ of the points, all but any prescribed fixed fraction see $\gg n g/\sqrt L$ distinct lengths into $S$. Apply (2) on an alleged exceptional set, decreasing the implicit constant in the threshold. The rooted bridgeless input says that in such a set, at all but a prescribed fixed fraction of roots, a fixed bridgeless component of order $w$ admits $\gg n^{w-1}$ records even with any bounded number of other positions excluded. For $w=1$ there is exactly one empty record, with no exceptional roots.

Delete the bridges and root the tree of components. Induct from the leaves, producing successful incoming root positions for each subtree on all but any prescribed fixed fraction of $P$. Require this even with any prescribed bounded number of other positions excluded, letting the bound increase by $v$ at a child. For a parent, ask for small enough exceptional fractions that the intersection of all its children's good sets omits less than one quarter of the permitted error. Retain points in this intersection seeing the required number of radii back into it, losing less than another quarter. On this remaining set draw the parent component, rooted at its prescribed incoming vertex, allowing the remaining error for the rooted input. Choose one placement per component record. Each bridge can now be assigned any of $\gg ng/\sqrt L$ radii into the child pool, avoiding the previously used positions. Fix one endpoint per radius and draw that subtree using the induction hypothesis. At the top choose one good root. The first step at which two choices differ distinguishes the final records on labeled edges. Multiplication proves (1) since the sum of $w-1$ over the components is $v-1-k$.

This is a lower bound for the classes above. A general set of points need not satisfy any of their assumptions.

