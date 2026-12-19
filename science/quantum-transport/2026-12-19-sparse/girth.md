# Paths, stars and hexagons

Take the [sparse selector model](selector.md) with two one-mode leads and one mode at every probe. Suppose the internal graph has girth at least six, including the possibility of a forest. Thus there are no internal triangles, squares or pentagons. Call an internal component active if it touches a lead.

**Claim.** There are at most six probes in all active components together. If two components are active, each is a path on at most three vertices. If just one is active, it is a path on at most four vertices, a three-leaf star, or a six-cycle. All the stated size bounds are attained at the level of structural support. In particular forests allow four vertices for a single active component or six for two. The [contact obstruction](../2026-12-19-ring/ring.md) then gives a positive gap below the unrestricted reciprocal power ceiling, independently of total probe count.

## Proof

Take a generic real energy with every structurally nonzero entry present, as in the selector. Write $u_j\in\mathbb C^2$ for the projection of probe column $j$ onto the two lead rows. At internal distance greater than two the columns have disjoint internal supports, so the projections are orthogonal. At distance **exactly** two, there is exactly one common internal row, the intermediate vertex. Both entries there are nonzero, so the projections have **nonzero** inner product.

For any vertex $w$, its neighbors are pairwise at distance two, with $w$ the only shared internal row. Their columns restricted to the two lead rows and row $w$ form a nonzero orthogonal family in dimension three. Hence every degree is at most three. At degree three any two of the three neighbors' lead projections are independent. Otherwise the two restricted columns span a plane containing the coordinate vector of $w$, contradicting the nonzero $w$ entry in the third column.

Consequently a degree-three vertex lies in an isolated three-leaf star. Indeed any continuation beyond one neighbor gives a vertex at distance two from $w$ and distance at least three from each of the other two neighbors, since cycles of lengths three through five are forbidden. Its lead projection would be nonzero and orthogonal to two independent vectors.

All remaining components are paths or cycles. On five consecutive vertices in a path or a cycle of length at least seven, all projections are nonzero by the distance-two rule. Also $u_1\perp u_4,u_5$ and $u_2\perp u_5$. Thus $u_1,u_2$ are parallel, contrary to the nonzero inner product of $u_2,u_4$. This leaves precisely the listed possibilities as upper bounds.

Active components occupy mutually orthogonal nonzero subspaces of the two lead rows. Hence at most two are active. If there are two, the lead projections in each lie on one line. This excludes a three-leaf star by the independence test, and a path on four vertices or a six-cycle by the orthogonal nonzero projections at distance three. The bounds follow. Components without lead contacts have size at most two by the distance-two rule.

## Examples

These examples use constant symmetric unitary matrices. They verify tight support sizes independently of any claim about useful power.

For a three-leaf star order the first block as the two leads and the star center, and take the leaves as the other block. For a real diagonal $D$ with distinct entries in $(0,1)$, let $B=\sqrt{I-D^2}$ and take a generic unitary $U$ of size three. The matrix
$$
 \begin{pmatrix}
 -UDU^\top&UB\\ BU^\top&D
 \end{pmatrix}
$$
is a unitary congruence of an orthogonal matrix and has the required support. Two independent copies in size two, each with one lead, a center and two leaves, give six probes on two paths. A further generic unitary congruence on the two lead coordinates lets all six probes meet both leads, preserving every internal entry.

For a path of length three or a cycle of length six put odd probes first and even probes second. Use the internal block
$$
 C=\begin{pmatrix}0&A\\ A^\top&0\end{pmatrix},\qquad
 A=\frac{1}{\|\left(\begin{smallmatrix}1&0\\1&1\end{smallmatrix}\right)\|_2}
 \begin{pmatrix}1&0\\1&1\end{pmatrix}
 \quad\text{or}\quad
 A=\frac1{\sqrt3}\begin{pmatrix}0&1&-1\\-1&0&1\\1&-1&0\end{pmatrix},
$$
respectively, with operator norm in the first formula. In each case all singular values of $A$ but one are one. The remaining value $r<1$ has unit left and right singular vectors with all coordinates nonzero. In the second case $r=0$ and both vectors may be constant. In their two-dimensional subspace, one vector in each probe group, $C$ is $D_0=\left(\begin{smallmatrix}0&r\\r&0\end{smallmatrix}\right)$. On the orthogonal complement it is orthogonal. Extend $D_0$ by two leads using lead block $-D_0$ and coupling $\sqrt{1-r^2}I_2$. This completes the symmetric unitary and contacts every probe.

The graph proof requires a common energy realizing the entire structural support. Ideal switches on disjoint bands need not have this property. The support examples concern the unitary constraint only, without fixing equilibrium currents.
