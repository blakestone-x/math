# Projective packing of a diameter matching: the diameter ratio is below 8/7

Let $D>d>0$ be the two largest distinct distances in a planar set. Suppose the diameter graph is a forest. Choose any matching of $k\ge3$ diameter edges. In the induced graph on the chosen endpoints, contract the matching edges, and let $c$ be the number of connected components of the resulting forest. Put $a=d/D$.

**Theorem.** With $\alpha=2\arccos a$ and $\beta=2\arccos((1+a)/2)$, one has
$$
(k-c)\beta+c\alpha\le\pi.
$$
In particular, if there is no three-vertex diameter cover, then $D/d<8/7$. Numerical evaluation of the stronger implicit bound with $k=4,c=1$ gives a ceiling of approximately 1.14268764; the rational bound $8/7$ below needs no numerical estimate.

## Pairwise separation

Normalize $D=1$. For two disjoint matching edges, orient their unit directions $u,v$ so the angle $\delta$ between them is in $[0,\pi/2]$. Denote their endpoints by $p^+,p^-$ and $q^+,q^-$. Then
$$
u+v=(p^+-q^-)+(q^+-p^-).
$$
The two terms on the right cannot both be diameter vectors: the two matching edges and the two cross pairs would form a diameter 4-cycle. Hence $2\cos(\delta/2)=|u+v|\le1+a$, which gives $\delta\ge\beta$. If the two chosen edges have **no** diameter connector between their endpoints, both terms on the right have length at most $a$, giving $\delta\ge\alpha$.

## Pack the directions, with one stronger gap per component

The unoriented directions live on a circle of length $\pi$. They are distinct because $\beta>0$. Arrange them cyclically. Each adjacent direction gap is at least $\beta$: the smaller projective separation is bounded below, and the gap is at least that smaller separation. An adjacent pair with no diameter connector has gap at least $\alpha$ by the same reasoning. A forest with $k$ vertices and $c$ components has $k-c$ edges. Because $k\ge3$, the $k$ adjacent unordered pairs in the cyclic order are distinct. Thus at least $c$ of those gaps have no connector. Since $\alpha\ge\beta$, summing the gaps gives the claim.

This accounts for the matching connector graph, not just the component count in the original point set. If the matching meets several nontrivial components of the original diameter forest, those already contribute separate components to the contracted forest. One may use a larger $c$ when it is certified by the induced matching endpoint set.

## Exact 8/7 specialization

By Kőnig’s theorem a diameter forest without a three-vertex cover has a four-edge matching. Then $3\beta+\alpha\le\pi$. At $a=7/8$ the double-angle identities give $\cos\beta=97/128$ and $\cos\alpha=17/32$. The triple-angle identity gives
$$
\cos(3\beta)+\cos\alpha
 =4(97/128)^3-3(97/128)+17/32=-735/524288<0.
$$
Both $3\beta$ and $\pi-\alpha$ are strictly between 0 and $\pi$ ($\cos\beta>1/2$), so the inequality implies $3\beta>\pi-\alpha$. As both angles decrease with $a$, all $a\le7/8$ are ruled out, giving $D/d<8/7$.

This strengthens the ratio bound in [batch 958](https://github.com/blakestone-x/math/blob/bcdf000b2bbcbed12b5f72c6f46440f98fcb209c/notes/Fathom-proof-batch-2026-12-10-958utc.md). Its no-4-cycle and narrow-neighborhood consequences follow here with the tighter angle bound $2\arcsin(4/7)$. The argument is an application of projective direction packing to the matching connector graph. The stated forest and cover hypotheses hold in the pinned [17-point Erdős–Pach #132 reduction](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md), but the theorem itself does not fix the point count. This is a necessary condition and not a resolution of the problem; no optimality or priority is asserted.
