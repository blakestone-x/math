# Independent review: another rare distance at equality (1868)

2026-12-13 UTC. **PASS**, theorem.md SHA256 55506beae95b488c04180db47d71dd06fecda2da44e078ec5bddd0498ed85675, conditional on the checked 1867 theorem 6007cd3958e9fa62030b68d9d3714ef2b439e4beb92514fdce82240fa5483e36. The implication is for **exact** equality $N=3n/2$ and covers every order. It proves neither a near-equality version nor the full Erdős–Pach statement.

## 1. Applicability

With no inactive site the row count is already at most $a=n$. For one inactive point the open-semicircle contradiction of [1030](https://github.com/blakestone-x/math/blob/7732c1e57eaed46549de8dc11977e5bbff632529/Erdos-132-convex-lattice/second-distance-local-degree2-1030/README.md) needs a second inactive site only to put contacts in a semicircle. Thus any four unit contacts in angular order would have every consecutive two-gap sum at least $\pi$; the average equals $\pi$, forcing two antipodal pairs. This requires $D=2$ since 2 exceeds the second distance. Among the other two chord lengths the larger is at least $\sqrt2$ but strictly below 2, impossible. Hence $N\le a+3<3(a+1)/2$ for $a>3$; for $n\le4$ even the total pair count less one rules out equality.

For $a=2$ and $n>4$, without an inactive unit pair at most two points can touch both active endpoints, giving $N\le n$. Otherwise a chosen inactive chord is between strict hull vertices and crosses the unique diameter. Every other inactive unit chord must cross the diameter too, and any mark from one active endpoint is represented by the two-chain matrix since both active endpoints belong to both chains. The two identifications do not create inversions with a shared end: either would require a strictly earlier row to be last, a strictly later row to be first, a larger column to be first or a smaller column to be last. Distinct-site cells only reduce the bound. The interior-cell estimate gives $h+1$, not $h+3$, since there are $h$ steps total. Every nonvertex is distinct from the inactive chord's two ends; the half-lens test rules out contact with active endpoints on both sides. Thus $N\le n+1<3n/2$.

The remaining cases satisfy 1867, giving $n=2a$, all transitions, all active candidate marks, and precisely the two stated diameter patterns. At a double contact $X$ of successive centers $B,P$, the determinant of the two outward normals $X-B,X-P$ equals $\det(P-B,X-B)$. It is positive because the normal cone turns counterclockwise by less than $\pi$. This selects the **left** intersection and the transition order. Each inactive point is exposed by a supporting unit disk and the same normals support the inactive polygon.

## 2. Odd alternative and the exceptional square

Write $a=2d+1$. With $a\ge5$, the two neighbors in the diameter walk are consecutive in active order and not a diameter pair, so each ray angle is strictly between zero and $\pi/3$. Every triple of consecutive walk vertices has the same cyclic orientation. The two successive turns are signed $\pi-\beta_i,\pi-\beta_{i+1}$ of the same sign, giving the three-vector identity in the proof because $3d\equiv d-1\pmod a$. Its derivative with respect to the first angle is $2(\sin x-\sin(x+y))<0$ since $2x+y<\pi$. Exchanging variables and comparing consecutive identities forces period two, hence constancy. The common direct isometry advancing the edges is a rotation with orbit of exact size $a$, so the active vertices are a regular polygon.

For $\theta=\pi/a$ the unit chord determines $R=1/(2\cos(3\theta/2))<1$. The left intersection has the stated radius $r>0$; $r<R$ follows by squaring from $4R^2\cos^2(\theta/2)=D^2>1$. Opposite mid-rays coincide with the vertex rays for odd $a$. Inner sides and same-ray cross pairs are the only possible minima, at most $2a$ in total even in a tie.

For four active vertices all sides are unit and both diagonals equal, so the outer quadrilateral is a square. The four radii of its inner square are $(\sqrt3-1)/2$ on the bisector rays. The full counts in descending order are $2,12,2,12$ at $\sqrt2,1,\sqrt3-1,\sqrt{2-\sqrt3}$, summing to 28 as required. This is exactly the rare third-distance exception.

## 3. Even alternative without regularity

For $a\ge6$, every base is strictly shorter than one: all unit marks in active order are already at step $a/2-1$. Two of at least three diameter lines are within angle $\pi/3$; after choosing the closer vector directions their vector sum is at least $\sqrt3D$ and is a sum of two cross vectors of lengths at most one. Thus $D\le2/\sqrt3$. Interchanged distances and strict convexity give the reflected pair $F,Q$ in the stated coordinates, with $xy=D^2-1$. Directly $L-l=y(2x-y)/(4(L+l))$ gives
$$
 FX^2=y^2\left(\frac14+\frac{(2x-y)^2}{16(L+l)^2}\right)<y^2/3
$$
since $|2x-y|<2$ and $L,l>\sqrt3/2$. Hence $m<1/\sqrt3$ and each active side is beaten by a mixed distance.

For a minimum in one polygon, the supporting normals have separation at most $1+m/D$ on the active side and $D+m$ on the inactive side, both strictly below $\sqrt3$. The shorter sector of normals therefore has width strictly below $120^\circ$. On the corresponding boundary chain the tangent vectors and both successive partial sums through any intermediate vertex lie in the rotated sector. The angle there exceeds $60^\circ$, impossible opposite a shortest side because both incident lengths are at least $m$. Thus a same-polygon minimum is adjacent. This also rules out all active minima.

The signed determinant at the chord $PF$ is $((y-x)l+xL)/2>0$, since $L>l$ when $y<x$. On the other side of that chord, for $v\le0$ the horizontal distance alone exceeds $5/6>FX$; for $v>0$, the comparison to $VF$ is strictly positive as computed. Reflecting the local argument uses no symmetry of the full polygon. Hence exactly the two equal opposite-base contacts are candidates at a junction.

Finally if adjacent full junctions were at distance $m$, their common unit and common minimum centers are on opposite bisector rays because $D>1$. The formula for $D$ gives
$$
 x\ge(D^2-1)/(2m)=m/4+(\sqrt3/2)\sqrt{1-m^2/4}>\sqrt{11}/4.
$$
Each of the two adjacent base projections normal to the common diameter exceeds $3x/4$ in magnitude; their signs are opposite since the diameter endpoints are opposite in the strict convex polygon. The two-step separation is greater than $3\sqrt{11}/8>1$ despite not being a diameter, a contradiction. Charging mixed pairs to full junctions and each inner minimum edge to one empty endpoint gives at most two charges per junction. There are $a=n/2$ junctions. This proves the claimed minimum bound without presuming that even matching cases are regular.

[Clemen–Dumitrescu–Liu](https://arxiv.org/abs/2505.04283v5) discuss the wider simultaneous minimum and second-distance question. Nothing here settles its general extremal ratio. This is internal analytic review, not a formal proof or external priority assessment.
