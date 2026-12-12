# Nine diameter endpoints, five diameters: a five-label cross-palette floor

**Proposition.** Let nine planar diameter endpoints have diameter graph consisting of a two-edge path and three isolated edges. In the ordered-diameter-word description, put the two-edge component first and label its repeated endpoint $B_0$. There are two natural fork-first seam orientations (opposite internal orders of the fork). At least one orientation has **at least five distinct nonunit cross lengths** between its two endpoint chains. Equivalently, both orientations using only the minimal four nonunit cross levels is impossible. Thus in N17 with $m=5,s=9$ we may choose a representative seam where at most two of the seven ambient common levels are absent from the cross matrix. This is a genuine exclusion of the joint low-palette subcase, not an exclusion of all $m=5,s=9$ forests.

## Word, ranks and symmetries

Normalize diameter to one. The [ordered diameter forest proof](../diameter-forest-staircase/README.md) gives the unique fork-first word LBBB, with endpoints in strict convex cyclic order
$$
A_0,A_1,A_2,A_3,A_4,\ B_0,B_1,B_2,B_3.
$$
Here the unit pairs are $A_0B_0$, $A_1B_0$, $A_2B_1$, $A_3B_2$ and $A_4B_3$. The opposite fork-first orientation has
$$
(A'_0,A'_1,A'_2,A'_3,A'_4)=(A_1,A_0,B_3,B_2,B_1),\qquad
(B'_0,B'_1,B'_2,B'_3)=(B_0,A_4,A_3,A_2).
$$
It is the reversed cyclic order; one may reflect the plane and move the seam past the three isolated edge blocks, swapping the two roles in each moved block. Both orders still have the same unit staircase.

Put $h_{ij}=1-d(A_i,B_j)$. The five unit entries are zero and the other fifteen are positive. For $i<k$, $j<l$ the ordered quadrilateral gives
$$
h_{ij}+h_{kl}<h_{il}+h_{kj}.
$$
Its crossing diagonals are $A_iB_j,A_kB_l$; strict triangle inequalities at their intersection yield the displayed inequality for deficits. Consequently $h_{i+1,j}-h_{ij}$ strictly decreases with $j$, and $h_{i,j+1}-h_{ij}$ strictly decreases with $i$. The fixed unit positions imply that each row and each column strictly increases away from its zero set. For example, an adjacent horizontal difference to the right of a row's zero is positive by comparison with the (possibly later) row that has zero in the first column of the difference; the vertical argument is analogous. In column 3, $h_{33}<h_{23}<h_{13}<h_{03}$, so there are at least four positive levels.

For exactly four cross nonunit lengths call the decreasing lengths $D_1>D_2>D_3>D_4$, and rank $h$ by 0 for unit and $1,2,3,4$ for these labels. Enumerate every rank assignment subject to the row/column strict orders and the necessary ordinal test on each Monge rectangle: the two left ranks, when sorted, cannot dominate the two right ranks componentwise. This is only a necessary ordinal test, not a metric realizability assumption. The exact checker finds 14 rank profiles. All have:
- first row $(0,2,3,4)$, second row $(0,1,2,3)$;
- rank $1,2$ in row $A_2$ at $B_2,B_3$, rank $1$ at $A_3B_3$;
- ranks $1$ or $2$ at $A_2B_0$, $2$ or $3$ at $A_3B_0$, and $2$ or $3$ at $A_4B_1$;
- the two largest nonunit levels $D_1,D_2$ both appear in the shared three-by-three block on $A_2,A_3,A_4$ and $B_1,B_2,B_3$.

Four profiles have all off-diagonal cross lengths symmetric among the first three disjoint matched pairs $(A_1,B_0),(A_2,B_1),(A_3,B_2)$. They are impossible, as proved next. The checker verifies that in all other profiles the rank at $A_4B_0$ is 4.

## First-triangle symmetry is impossible

Write $u_i=B_i-A_{i+1}$ and $M_i$ for the midpoint of the indicated unit chord, for $i=0,1,2$. Equality of the two interchanged cross distances for pair-indices $i,j$ says $(M_i-M_j)\cdot(u_i+u_j)=0$. The unit directions are different and not antipodal, so $M_i-M_j$ is parallel to $u_i-u_j$. Because three distinct unit vectors are noncollinear, the three scalar multipliers agree: $M_i=O+\kappa u_i$. Pairwise crossing then places $O$ strictly inside each chord, so $A_{i+1}=O-a u_i$, $B_i=O+b u_i$ with $a,b>0$, $a+b=1$. The point $O$ is interior to the convex hull of the nine endpoints.

Rotate and translate so $O=0$ and $u_0=1$. Equal upper ladder lengths $D_1$ for adjacent matched pairs force their direction steps equal, since $a^2+b^2+2ab\cos\theta$ decreases on $(0,\pi)$. Thus $u_j=e^{\sqrt{-1}\,j\theta}$, with $0<2\theta<\pi$. The distances of $B_3$ to $A_2,A_3$ are $D_2,D_1$. The point $b e^{3\sqrt{-1}\theta}$ has these same two radii. Its reflection across $A_2A_3$ has imaginary part $-2a\cos(\theta/2)\sin(3\theta/2)<0$. But by radial order about the interior point $O$, the actual $B_3$ lies strictly between the rays of $B_2$ and $A_1$ (arguments $2\theta$ and $\pi$), in the upper half-plane. Therefore $B_3=b e^{3\sqrt{-1}\theta}$.

Now the point $P_*=-a e^{-\sqrt{-1}\theta}$ has respectively distances $D_2,D_3$ to $B_1,B_2$, just as $A_0$ does, and distance $D_1<1$ to $B_0$. The endpoints $A_0,B_0$ are on the same interior side of the hull edge $B_1B_2$. The two circle intersections are either identical or related by reflection across that line. If $P_*\ne A_0$, the reflection putting $P_*$ onto the same side as $B_0$ can only decrease distance to $B_0$, by comparing the signed normal coordinates. In both cases $d(A_0,B_0)\le D_1<1$, contrary to the fork unit. All four symmetric profiles are excluded.

## If both orders are minimal, the core must reflect

Assume both orders have a four-level cross palette, priming the labels for the reversed order. The two largest nonunit levels agree ($D_1=D'_1$, $D_2=D'_2$) because they are the two largest nonunit lengths seen in the same shared three-by-three block. Relative to the centers $(A_0,A_1)$, the radii of $B_1$ are $(D_2,D_1)$ and those of $A_4$ are $(D_1,D_2)$. Both points are on the interior side of the hull edge $A_0A_1$. Hence reflection $R$ about the perpendicular bisector, which passes through $B_0$, sends $B_1$ to $A_4$. The distance from each to $B_0$ is rank four in its respective orientation after the first-triangle cut; thus $D_4=D'_4$.

Both $A_2$ and $R(B_3)$ are at distance one from $B_1$, and at distance $D_4$ from $A_1$. They are on the same side of $A_1B_1$ as $B_0$: for $A_2$ this follows by cyclic order directly, and for $R(B_3)$ by reflecting the fact that $B_3,B_0$ are on the same side of $A_0A_4$. Two circle intersections on one side are unique, so $A_2=R(B_3)$. Their remaining radii to the fork leaves then give $D_3=D'_3$. Finally $A_3$ and $R(B_2)$ have matching radii to $A_0,A_1$ and lie in the same interior half-plane of their hull edge, so $A_3=R(B_2)$. The whole core and both cross palettes reflect. The checker also records the 20 ordered profile pairs surviving the shared-block rank test and the six self-pairs compatible with the reflection.

## The one-parameter exclusion

Set $B_0=(0,0)$ and $A_0,A_1=(\sqrt{1-s^2},\mp s)$, $0<s<1/2$. Let $P=A_2$, $Q=A_3$, $Z=A_4$ on the upper side of the reflection axis. They form the upper convex hull chain toward $B_0$, so $0<x_Z<x_Q<x_P<\sqrt{1-s^2}$. All signs are strict: every endpoint is extreme, and the reflected hull has symmetric vertical sections. Write $(\alpha,\beta,\gamma,\delta)=(D_1^2,D_2^2,D_3^2,D_4^2)$. The mirror chords and fork radius differences give
$$
y_Q=\tfrac12,\quad y_P=\tfrac12\sqrt\beta,\quad
2y_Z=t\in\{\sqrt\beta,\sqrt\gamma\},\quad
\beta-\gamma=2s,\quad
\alpha=\beta+2st,\quad\delta=\gamma-2s\sqrt\beta.
$$
Indeed $Q$ is a unit from its mirror, $P$ has mirror length $D_2$, and $Z$ has mirror length $D_2$ or $D_3$. If $r_P,r_Q,r_Z$ are squared distances to $B_0$, their possible ranks give $r_P\in\{\alpha,\beta\}$, $r_Q\in\{\beta,\gamma\}$, and $r_Z=\delta$. The condition $d(A_1,R(Q))^2=\beta$ gives
$$
2\sqrt{1-s^2}\sqrt{r_Q-\tfrac14}=r_Q+1+s-\beta.
$$
Substituting the two options yields $\beta=1/[2(1-s)]$ when $r_Q=\beta$, or $\gamma=1/[2(1+s)]$ when $r_Q=\gamma$. Together with the displayed relations all positive coordinate roots now depend only on $s$ and three binary options. Four required equalities are
$$
d(A_1,P)^2=\delta,\qquad d(A_1,Z)^2=\beta,\qquad
d(P,R(Z))^2=1,\qquad d(P,R(Q))^2=\alpha.
$$

Six of the eight option triples reject in an exact rational interval cover of $0\le s\le1/2$. The checker encloses square roots on the $2^{-48}$ grid using integer square roots and outward rounding. It rejects only on positivity, strict palette/coordinate orders, or a metric equality with disjoint intervals. Both midpoint children are retained, including their common endpoint. There are 36 rejecting leaves and maximum depth five.

For the remaining two triples $r_P=\beta,r_Q=\gamma$, let $s=\sin\eta$. Since $x_P=\sqrt{3\beta}/2$ and $\beta=(1+2s)^2/[2(1+s)]$, the first metric equality gives
$$
\sqrt3\cos\eta-\sin\eta=\sqrt{2(1+\sin\eta)}.
$$
Equivalently $\cos(\eta+\pi/6)=\cos(\pi/4-\eta/2)$; both arguments lie in the strictly decreasing interval, so $\eta=\pi/18$. Then $8s^3-6s+1=0$. The identity
$$
(1-2s-4s^2)^2-8s^2(1+s)=(2s+1)(8s^3-6s+1)=0
$$
with $0<s<1/4$ yields $1-\beta=2s\sqrt\gamma$. Therefore $\alpha=\beta+2st\ge\beta+2s\sqrt\gamma=1$, contradicting that $D_1$ is nonunit. This covers all eight triples and proves the proposition.

## Replay and a further exact coordinate reduction

The companion standard-library Python program runs without arguments and reproduces the rank and interval counts above.

Independently of how many cross levels either orientation realizes, the same fork gives a useful polynomial atlas. Let $k=d(A_0,A_1)^2$. Every one of the other 14 points in N17 has three nonunit squared radii $(r,a,b)$ to $(B_0,A_0,A_1)$, all from the ambient common palette. Set $X=2(1+r)-a-b$ and $Y=a-b$. Its coordinates are $(X/(4\sqrt{1-k/4}),\,Y/(2\sqrt{k}))$ and hence
$$
kX^2+(4-k)Y^2=4k(4-k)r.
$$
For two such points the squared distance is
$$
\frac{k(X-X')^2+(4-k)(Y-Y')^2}{4k(4-k)}.
$$
Thus every point is determined by one of $7^3$ ordered triples once the seven ambient values are fixed, with no special branch for an endpoint-hidden level. Any mixed realization or exhaustive frequency check can work with these cubics plus the strict hull, ratio, frequency and diameter guards. This atlas by itself does not assert finiteness of the seven palette parameters.
