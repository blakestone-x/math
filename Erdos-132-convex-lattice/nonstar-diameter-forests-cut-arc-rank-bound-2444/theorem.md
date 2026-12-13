# A cut-arc rank bound for every nonstar diameter forest with a cut

Let a finite set of distinct planar sites determine $K$ different distances. Normalize the largest two to $D>1$ and one. The **actives** $A$ are the diameter endpoints. A **cut** is a unit pair with neither endpoint active; let $C$ be the set of all cut endpoints. Use the polygon on $\mathcal H=A\cup C$, not the convex hull list with all other sites included.

**Theorem.** Suppose there is a cut and some nontrivial component of the diameter graph is not a star. Then $K\ge4$. For **every** cut, each of the two open arcs between its endpoints in $\mathcal H$ has at most $K-2$ vertices. In particular
$$
                          |A|+|C|\le 2K-2.
$$
If equality holds, the cuts form a matching joining antipodal indices in this even cyclic list. Every side of the polygon has one of the two smallest lengths. More generally any chord spanning $j$ steps in one of the closed cut arcs, other than the cut itself, has increasing distance rank $j$ or $j+1$.

No minimum-gap, richness, order, or number-of-components hypothesis is used. Other sites may be present. This is a structural bound, not a proof of the two-rare-distances conjecture.

The proof has two steps. First we show that a saturated cut arc must complete a regular polygonal chain, including the case of shared cut endpoints. A nonstar then forces a radial displacement whose two terminal squared-length increments have the wrong order.

## 1. Ordered chords

An active is strictly exposed by the diameter disk at a partner; a cut endpoint is strictly exposed by the closed unit disk at a cut partner. These disks contain the entire set. Thus $\mathcal H$ is strictly convex. As in [1960 §1][m1960], a cut crosses every diameter and every disjoint unit pair in relative interiors. In fact put the cut at $(\pm1/2,0)$. Each other site lies in both unit disks, with first coordinate strictly between $-1/2$ and $1/2$. For two of them on one closed side, with $|X_2|\ge |Y_2|$,
$$
                   |X-Y|^2<(|X_1|+1/2)^2+X_2^2\le1.
$$
Also disjoint diameters cross, by the strict diagonal-sum inequality in a convex quadrilateral. In the two forward orders on the open arcs of a cut, diameter edges therefore form a coordinatewise ordered list. This gives a forest: each new distinct pair introduces at least one new vertex.

Write
$$
       \lambda_1=m<\lambda_2<\cdots<\lambda_{K-1}=1<\lambda_K=D
$$
for the actual lengths (when $K=2$ take $m=1$). Fix a cut $UV$. Write one open arc in order as $P_1,\dots,P_a$ from $U$ to $V$, and call the opposite open arc $Q$. Every active in $P$ has a diameter partner in $Q$; every nonactive in $P$ has a cut partner in $Q$ or at $U,V$. Call these partners mates. For a mate $Y$ of $P_j$, every site $X$ satisfies $XY\le P_jY$.

All chords within $P$ are low (strictly below one). Their lengths strictly increase under proper inclusion of their index intervals. Indeed, for $i<j<k$ use a mate $Y$ of $P_k$; in the convex order $P_i,P_j,P_k,Y$,
$$
     P_iP_k+P_jY>P_iP_j+P_kY,\qquad P_jY\le P_kY .
$$
Reverse for the other endpoint. This also compares $UP_j<UP_k$ whenever $j<k$ and $P_k$ has a mate other than $U$, and symmetrically at $V$. In particular all low contacts from $U$ to $P$ form a strictly increasing prefix, followed only by unit contacts. Read in reverse for $V$.

The nonstar contains a path of three diameter edges. Their ends alternate between the two open arcs of $UV$, so each arc contains at least two actives. In particular, $K\ge3$. Moreover there is a site $Q_*$ of $Q$ with **two consecutive** diameter partners in $P$. Indeed the internal path vertex on that side has at least two such partners. Between any two, a site in $P$ with a different mate would give a disjoint diameter or cut required to cross both incident diameters. This is impossible: if it is not also a partner of $Q_*$, its mate must come strictly before and strictly after $Q_*$ in the other order (putting $V$ and $U$ at the beginning and end of that order). Thus no cut endpoint intervenes and every intervening active is a partner too. This works also at either end of the active list.

Set $L=K-1$. The strict low chains give $a\le L$ and the same on the other arc. Suppose $a=L$. Every chord of $P$ spanning $j$ steps has rank exactly $j$: include it in a nested list of all spans $1,\ldots,L-1$, where there are exactly $L-1$ low ranks.

If $K=3$, both arcs must have exactly two actives and no other members of $\mathcal H$. At $U$ the two distances in each forward arc are strictly increasing, hence $m,1$; the analogous statement holds at $V$. So the two pairs across the line $UV$ are mirror images, by their distances to both $U,V$. Each arc pair has equal heights in absolute value and distinct horizontal coordinates: with $U=(0,0),V=(1,0)$ the coordinates along the line are $m^2/2,1-m^2/2$. All opposite-arc vertical pairs are shorter than the two equal disjoint diagonals between arcs, and all remaining contacts in this list have length at most one. Thus any diameter, if achievable in the list, can only be one of those two diagonals, not a nonstar. Henceforth $K\ge4$, $L\ge3$.

## 2. Completion at the cut endpoints

The chain $P_1,\ldots,P_L$ is on a circle of radius $R$, with consecutive equal angular steps $2\alpha$ in one direction. Indeed consecutive sides have length $m$, spans two have length $\lambda_2$, and strict convex order fixes the same nonzero turn at every internal vertex. This proves circularity by successive congruent turns, including the case of three sites. The chain goes around less than once, since the cyclic order agrees with the circle order. Consequently
$$
    \lambda_j=2R\sin(j\alpha)\quad(1\le j\le L-1),\qquad
                  0<\alpha<\frac{\pi}{2L-3}.
$$
The last bound uses $\sin((L-1)\alpha)>\sin((L-2)\alpha)$ and the single traversal. When $L=3$ it gives $\alpha<\pi/3$.

Each of $U,V$ has at least one unit contact in $P$, by the ordered prefix and the $L-1$ available low ranks. Neither has three. Otherwise its unit circle is the circle through the entire chain, impossible since the two actives in $P$ are strictly ordered in distance to that endpoint.

If $U$ has only one unit contact, its distances to $P$ are the complete ordered list $\lambda_1,\ldots,\lambda_L$. Thus $U$ continues the regular chain (the first side and span two are prescribed). Then $V$ cannot have two unit contacts with $P$: it would be equidistant at one from $U,P_1,P_2$ and hence from all of $P$. By reversal, if either endpoint has just one unit contact, both do.

### The exceptional double at both endpoints

Suppose now $UP_{L-1}=UP_L=VP_1=VP_2=1$. Then $P_1$ and $P_L$ are not active, since an active there would force a strict comparison with the preceding unit in the respective reading, by §1. As there are at least two actives, $L\ge4$. This already skips the exceptional case for $K=4$.

We first establish $R<1$. Take the perpendicular bisector of $P_{L-1}P_L$, with origin the circle center and positive direction toward the midpoint of the short circular arc between the two sites. On this line $U$ has coordinate
$$
             R\cos\alpha-\sqrt{1-m^2/4}.
$$
The other sign is exterior to the side of the polygon containing the other vertices. If this coordinate were nonnegative, any other $P_j$ would be at least as far from $U$ as $P_L$, since the projection of $P_j$ on this line is smaller. This contradicts the low prefix. Thus the coordinate is $-\rho<0$ and
$$
        \rho=\sqrt{1-m^2/4}-R\cos\alpha>0,\qquad R<1
$$
by $m=2R\sin\alpha$. The same applies at $V$ using $P_1P_2$. The directions of the two short-arc midpoints are separated by $2(L-2)\alpha<\pi$, so
$$
                         1=UV=2\rho\sin((L-2)\alpha).                 \tag{1}
$$

Write $x=UP_1$ and $F(v)=\sqrt{1-v^2/4}$. The $L-2$ low contacts from $U$ in increasing order can omit only one low rank. Thus $x=m$ or $\lambda_2$. The three points $U,P_1,P_2$ in this order on the unit circle about $V$ give
$$
                         UP_2=xF(m)+mF(x).                           \tag{2}
$$
Indeed the angles at $V$ from the ray to $U$ to the rays to $P_1,P_2$ are each less than $\pi/3$ since $UP_1,UP_2<1$. Were these rays on opposite angular sides of the ray to $U$, the angle between them would be their sum, below $2\pi/3<\pi$, making $P_1P_2$ greater than both $U$ distances, impossible since $P_1P_2=m$ is minimum. Thus they are on the same side, and $UP_1<UP_2$ puts the ray to $P_1$ between those to $U,P_2$. Equation (2) is minor-arc chord addition.

If $x=\lambda_2$, we need $UP_2=\lambda_3$. But $F(m)>\cos\alpha$ and $F(\lambda_2)>\cos(2\alpha)$ by $R<1$ and $\alpha<\pi/(2L-3)\le\pi/5$. Equation (2) is then greater than
$$
             \lambda_2\cos\alpha + m\cos(2\alpha)=\lambda_3,
$$
a contradiction. If $x=m$, (2) gives $UP_2=2mF(m)>2m\cos\alpha=\lambda_2$. Hence $UP_2=\lambda_3<2m$. As $\lambda_3/m=1+2\cos(2\alpha)$, this requires $\alpha>\pi/6$, and therefore $L=4$.

For this last size, (1) gives $\rho=1/(2\sin(2\alpha))<1/\sqrt3$. In the above circle coordinates, $U$ has angular offset $\pi$ from the midpoint of $P_3P_4$, whose offset from $P_1$ is $5\alpha$. Thus
$$
 \begin{aligned}
 m^2=UP_1^2
   &=R^2+\rho^2+2R\rho\cos(5\alpha)\\
   &=1-4R\rho\sin(3\alpha)\sin(2\alpha)=1-\lambda_3,
 \end{aligned}
$$
using $UP_4=1$ and (1). Now $1-m^2=2mF(m)$, giving $2m^4-6m^2+1=0$. Its root with $0<m<1$ has $m<.422$ (the polynomial is decreasing there and negative at $.422$). But $\alpha>\pi/6$ gives $R<m$, so $R+\rho<.422+1/\sqrt3<1$, impossible for the unit contact $UP_4$.


## 3. The forced radial displacement

We have shown that the chain extends to $P_0=U,P_{L+1}=V$ on the same circle with the same step. Both $P_0P_L$ and $P_0P_{L+1}$ are one. Since the chain still traverses less than a full circle, this gives
$$
    \sin(L\alpha)=\sin((L+1)\alpha),\qquad
            \alpha=\frac{\pi}{2L+1}.
$$
The extended chain consists of consecutive vertices of a regular $(2L+1)$-gon; the length at step $j$ is $\lambda_j=2R\sin(j\alpha)$ for $1\le j\le L$.

Take the two consecutive partners $P_i,P_{i+1}$ of $Q_*$ from §1, with $1\le i\le L-1$. On their perpendicular bisector use the coordinate convention of §2. The regular vertex at index $i+L+1$ (indices modulo $2L+1$) has coordinate $-R$: it is opposite the short-arc midpoint, at distance $\lambda_L=1$ from both partners. The actual $Q_*$ lies on the inward side of $P_iP_{i+1}$ by strict convex order. Its common distance is $D>1$, so its coordinate is $-s$ with $s>R$. This also fixes the sign when $i=1$ or $L-1$.

For any chain vertex at distance $\lambda_j$ from the regular vertex, the square of its distance to $Q_*$ is
$$
                         (s-R)^2+(s/R)\lambda_j^2.                   \tag{3}
$$
This follows by taking the scalar product with the common radial direction. These squares strictly increase with $j$ and are strictly above $\lambda_j^2$. At $j=L$ the distance is $D$, and at $j<L$ it is therefore at most one.

For clarity the vertices on the two sides of the chosen pair have the following regular indices of distance from the displaced vertex's original position:
$$
 \begin{array}{c|c}
       P_0,P_1,\ldots,P_{i-1} & L-i,\ L-i+1,\ldots,L-1\\
       P_{L+1},P_L,\ldots,P_{i+2} & i,\ i+1,\ldots,L-1 .
 \end{array}
$$
In either list the new rank at $j$ must be exactly $j+1$: it is strictly larger than $j$, the ranks increase along the list, and the end rank is at most $L$. The lists have lengths $i,L-i$ and $L\ge3$, so at least one contains $L-2,L-1$, including for $K=4$.

Equation (3) makes the squared-length increases strictly **increasing** in $j$, since $s/R>1$. But the required increases at $j=L-2,L-1$ are
$$
 \lambda_{j+1}^2-\lambda_j^2=4R^2\sin\alpha\sin((2j+1)\alpha),
$$
strictly **decreasing** between these two indices: $\sin(4\alpha)>\sin(2\alpha)$ by $0<\alpha\le\pi/7$. This contradiction excludes a saturated arc.

We have proved $a\le L-1=K-2$ on both sides of every cut, so $|\mathcal H|\le2K-2$. In equality both sides of every cut have exactly $K-2$ sites; its endpoints are antipodal indices. Since each index has a unique antipode, there is only one cut mate at each cut endpoint. Thus along $U,P_1,\ldots,P_{K-2}$, and likewise from $V$ in reverse, the same strict inclusion rule holds, since the extra endpoint's only cut mate is outside this list. Every chord of step $j$ in such a list belongs to a strict chain of $K-2$ ranks among the $K-1$ nondiameter ranks, hence has rank $j$ or $j+1$. The two lists cover all proper subintervals of this closed arc, as asserted. $\square$

## Reproduction

The proof is analytic. Run **python3 -B verify.py** and compare with [replay.txt](replay.txt) for supplementary checks of the rank lists, radial indices, order-four boundary and rational inequalities. The finite range in the checks is not a hypothesis of the theorem.

[m1960]: https://github.com/blakestone-x/math/blob/7e3acb8acb5507f7ff7041275156655b7dedb882/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
