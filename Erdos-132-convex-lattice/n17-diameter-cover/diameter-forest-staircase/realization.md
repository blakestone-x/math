# Exact realizability of ordered diameter-forest words without spectrum restrictions

This is an analytic supplement to the [ordered diameter-forest packet](README.md). It concerns ordinary planar diameter geometry, *not* an eight-distance extension.

## Cross pairs in a single component

Put \(u(t)=e^{it}\). In the word construction choose strictly increasing edge angles \(t_1<\cdots<t_m\) inside an open semicircle. A step \(L\) moves \(A\) by \(u(t_i)-u(t_{i+1})\); a step \(R\) applies the negative of that movement to \(B\). Consider a cross-pair \(A_i,B_j\) of endpoints of the same component, where the subscripts are any edge occurrences. For \(i<j\) its vector from \(A\) to \(B\) is
\[
u(t_i)+\int_D i e^{it}\,dt,
\]
where \(D\) is the union of the \(R\)-gaps from \(t_i\) to \(t_j\). For \(j<i\) use \(u(t_j)\) and the \(L\)-gaps from \(t_j\) to \(t_i\). The case \(i=j\) is already an edge.

For real \(s<t\) with \(t-s<\pi\), and any union \(D\) of gap intervals within \([s,t]\), set \(z=u(s)+\int_D u'(x)\,dx\). For any projection direction \(e^{iy}\), put \(c(x)=\cos(x-y)\). Then
\[
\Re(e^{-iy}z)\le c(s)+\int_s^t\max(c'(x),0)\,dx .
\]
If \(c\) has an interior minimum, this bound is \(1+c(s)+c(t)<1\): the midpoint is within \(\pi/2\) of this minimum angle and \(\cos((t-s)/2)\) is positive. If \(c\) has no interior minimum, its positive derivative set is an initial interval, possibly empty or the whole interval (there cannot be both a minimum and a maximum in an interval shorter than \(\pi\)). The bound is at most 1 because it is then a value of \(c\). Equality requires \(D\) to coincide almost everywhere with that initial interval. In the projection direction of \(z\) this proves \(|z|\le1\); equality holds exactly for a prefix \(D=[s,h]\) up to endpoints, because a prefix directly gives \(z=u(h)\).

For a cross pair from a word, a prefix ends at a transition boundary, and reaching that boundary has advanced the selected endpoint but not the opposite endpoint. The corresponding pair is thus already a word edge; an empty or full prefix gives the same conclusion. Hence every cross pair within a component has length at most 1, with equality exactly for its recorded edges. This consequence does not require small successive gaps beyond the component's directional span being less than \(\pi\).

For a change \(LR\) or \(RL\) and successive gaps \(\alpha,\beta\), the fourth cross pair of the resulting four endpoints is a nonedge and has squared length
\[
3-2\cos\alpha-2\cos\beta+2\cos(\alpha+\beta)
 =1-8\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2).
\]
When the individual gap angles lie in \((0,\pi/3)\), this value is strictly decreasing in each of \(\alpha,\beta\) with the other fixed, since the derivative of \(\sin(\alpha/2)\cos((\alpha+\beta)/2)\) with respect to \(\alpha\) is \(\tfrac12\cos(\alpha+\beta/2)>0\); the other derivative is analogous. This gives exact equations and strict label comparisons for alternating two-step sections of a word.

## Every word occurs before imposing the distance palette

For any finite \(L,R,B\) word, choose distinct initial edge angles of its blocks in a common open semicircle. Put the initial edge of each block antipodally on the radius-\(1/2\) circle centered at the origin, and perform its steps with arbitrarily small positive angular gaps. The block spans can be made disjoint and ordered, and each span less than \(\pi/3\). Same-chain distances within a block are then strictly below 1 by the angular chord inequality in the main packet (also clear by taking all gaps small). Its cross-chain distances have precisely the unit incidences just proved. Distinct same-chain vertices are indeed distinct points: their difference is a nonempty sum of consistently oriented chord steps, and all their tangent directions lie in an open semicircle. Opposite-chain positions of a block, and all positions of distinct blocks, are separated for small gaps by their distinct limiting positions.

Between different blocks all limiting distances are strictly less than 1: distinct initial directions modulo \(\pi\) give disjoint antipodal pairs, and the only length-one chords of the limiting circle are those antipodal pairs. These strict inequalities persist for sufficiently small gaps. Finally, any desired number of isolated vertices can be inserted near the origin: the constructed endpoints are near radius \(1/2\), so a sufficiently small ball accommodates them while keeping all incident distances strictly below 1. The seam can be taken in the wrap gap since all outward intervals of the constructed endpoints project within the chosen component spans.

Thus the word ledger is an exact classification of the ordered shapes modulo its seam and reflection operations before imposing the eight-distance palette and frequency bounds. In particular a further rejection of one of those shapes cannot follow just from nonrealizability as a planar diameter graph.
