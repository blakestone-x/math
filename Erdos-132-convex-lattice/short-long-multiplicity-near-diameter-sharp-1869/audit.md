# Independent review of 1869: two-scale bound at p≤cm

**PASS for the stated restricted sharp asymptotic**, not an unrestricted optimum and not a solution of Erdős–Pach #132. I reviewed the frozen theorem SHA-256 b2497459bcf178b71605af369fb10d0ab15c02a14352c1a2b940269afd880d4d against the construction in 1863 (source theorem SHA-256 91247c37a7e639986a13d1c87c41a4898a6d23ce8a50b1998d2c01219f5d930c). This is an internal review of a written proof, not external peer review or formal verification.

## Recomputed localization and orientation

For a chosen support with $Y=X-\ell v$ the disk inequality for any site follows by expanding $|T-Y|^2$. Since $\ell\ge1$, $v\cdot(T-X)\le p/2$ whether or not $T$ belongs to the same layer. A shortest direction has cosine at most $p/(2m)\le c/2$. The packing estimate is valid for any fixed site as the containing disk center: the open radius-$m/2$ disks are interior-disjoint and the larger radius is $D+m/2$. Hence $m\sqrt n<4$, $D-1<2/\sqrt n$.

For concreteness take $n\ge10^4$, $R=\sqrt n/100\ge1$ and $L=Rm<.04$. In a tile, two chosen normals have chord distance at most
$$
 |X-X'|+|Y-Y'|+(\ell-1)+(\ell'-1)
 <1+.04\sqrt2+6/\sqrt n<2\sin(\pi/5).
$$
This is independent of smoothness and simultaneous partner choices. Unwrapping relative to one normal puts all in $[-2\pi/5,2\pi/5]$; the extreme difference is below $\pi$, hence at most $2\pi/5$ by the same chord bound. The two-layer perimeter count is separate from this statement: the subsets in a tile inherit strict exposure in their respective layers. Their diameter bound $\sqrt2 L$ gives at most $2\pi\sqrt2 R$ long sites in total, since this bound per layer also covers zero, one and two points for $R\ge1$.

Fix $0<\beta<\pi/3-2\arcsin(c/2)$. A net with $K=\lceil8\pi/\beta\rceil+1$ equally spaced directions has mesh below $\beta/4$. Every bad arc of width $\theta\in(\beta,2\pi/5]$ contains a net direction in its middle third. With $v,w$ the extreme normals and $\nu=\lambda v+\mu w$ that direction, both coefficients are positive and their ratio and reciprocal are at most $1/\sin(\beta/3)$ by sine decomposition. Choosing $Z$ to maximize projection on $\nu$ over the full set before looking at tiles, $\nu\cdot(Z-X)\ge0$. The upper bounds on $v\cdot(Z-X)$ and $w\cdot(Z-X)$ are both at most $(1/2+\sqrt2)L$ since $p\le L$. Each lower bound follows by multiplying the opposite upper bound by the negative coefficient ratio. Solving the two-dimensional system with determinant at least $\sin\beta$ gives
$$
 |Z-X|\le CL,\qquad C=(1+2\sqrt2)/(\sin(\beta/3)\sin\beta).
$$
Each disk of radius $CL$ intersects at most $(2C+3)^2$ tiles by coordinate projection. Thus at most $K(2C+3)^2$ bad tiles for any grid translation, including ties in the projection maximization. The number $h_b$ of long sites in bad tiles is at most $2\pi\sqrt2 R K(2C+3)^2$.

A generic direction can be chosen **independently in each tile** after cutting edges. At any vertex at most three outgoing shortest directions fit in an open semicircle: four require at least three gaps of $\pi/3$. In a good tile set $\alpha=\arcsin(c/2)$ and place the orientation at the upper end of the chosen normal arc plus $\alpha+\varepsilon$. The relative angle $\gamma$ satisfies $\gamma>\alpha$ and $\gamma+\alpha<\pi/3$, avoiding finitely many ties by taking a sufficiently small generic $\varepsilon>0$. Outgoing angles lie in $(\gamma-\pi/2,\gamma+\pi/2)\subset(-\pi,\pi)$. Intersection with $\cos u\le\sin\alpha$ eliminates the entire negative wedge, since $\gamma-\pi/2>-\pi/2+\alpha$. The remaining wedge has width $\gamma+\alpha<\pi/3$. Consequently each long site in a good tile pays at most one edge, regardless of whether its neighboring site is long.

A uniformly translated half-open tiling cuts each shortest edge with probability at most $\sqrt2/R$, by the union bound over axes. There are at most $3n$ such edges by the degree-six bound. A suitable translation therefore gives explicitly
$$
 M\le 3n-2h+2h_b+3\sqrt2 n/R .
$$
This proves the claimed uniform order for every fixed $c<1$; there is no assertion of uniformity as $c$ tends to one. Small orders may indeed be absorbed.

## Source and transfer checks

* Every pair of length $D$ or one has both ends in $H$, so both top lengths are retained, with their original counts and with no intermediate distance. [Vesztergombi, On large distances in planar sets (1987)](https://www.sciencedirect.com/science/article/pii/0012365X87900276) is the cited original; [Clemen, Dumitrescu and Liu, §2.2, p. 5](https://arxiv.org/pdf/2505.04283v5#page=5) explicitly records the unrestricted planar bound, citing Vesztergombi [23]. Thus $N\le3h/2$ requires neither convexity nor an assumption on the number of points in each long layer. Multiplying by four and adding three times the preceding bound for $M$ cancels $h$. The minimum of $N,M$ is at most $(4N+3M)/7$.
* [Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3) asks for the unrestricted limsup. The new conclusion is expressly for the restricted supremum. In 1863 take $k$ even outer sites, $k>n/3$, $\theta=\pi/k$, $D=\sec\theta$, $r=\sqrt{1-\tan^2\theta/4}-1/2$. The lattice uses the mixed shortest chord $m$, not the inner side. Indeed $m^2=1-2r=p/[2(r+3/2)]$. The patch does not disturb the top levels and contains no shorter distance. Therefore $p/m=\sqrt{2(r+3/2)}\tan\theta<2\tan\theta\le4\theta<12\pi/n$ for the stated range $n\ge10^4$. In particular the construction is admissible for every $n\ge\max(10^4,\lceil12\pi/c\rceil)$. Its lower bound $9n/7-(3/7)\sqrt{12n/7}-18$ closes the same order and constant. This checks the construction's use here, not a separate numerical certificate.

The error constants above are deliberately loose. Neither their explicit values nor any changed theorem are needed for the proof.
