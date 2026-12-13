# How close must pressures be to force six sides in a planar foam?

**Abstract.** For finite stationary planar bubble clusters, the worst-case scale of a pressure perturbation that forces every interior face to have six distinct neighbors is $N^{-1/2}$ in the number of bounded faces, or $(1+L)^{-1}$ in the depth from the exterior. We prove both upper guarantees and matching-order counterexamples. One argument combines a continuous piecewise quadratic function with two virial identities; another propagates a gradient bound through the bounded-face dual. If every triple junction sees the exterior or an exposed face, a maximum principle removes size and depth entirely. These are equilibrium results, not claims about minimizing clusters.

## Setup and theorem

The network is a compact finite union of disjoint connected embedded graphs in the plane. Its edges are straight segments or circular arcs of positive length, with no intersections or extra contacts except at prescribed triple junctions of angles $120^\circ$. Isolated circles are also allowed. A face is a **connected complementary component**, not a union of pieces given one name. Each edge has two different faces. The unbounded face has pressure zero; the $N\ge1$ bounded faces all have positive pressures $p_i$. Unit tensions are used. Along each oriented edge of unit tangent $T$, the signed curvature is $p_i-p_j$ for left face $i$ and right face $j$, with $T'=-(p_i-p_j)\nu$ and right normal $\nu$.

A bounded face is exposed if it has an exterior edge; otherwise it is interior. In the bounded-face graph join faces sharing an edge, and let $L$ be the greatest graph distance to the set of exposed faces. Thus exposed faces have depth zero. These distances are finite, by taking a transverse path to the exterior and stopping at its first entry. Write
$$
 p_-=\min_i p_i,\qquad p_+=\max_i p_i,\qquad
 \Lambda=p_+/p_-,\qquad
 \delta=\max_{i\sim j}\left(\frac{\max(p_i,p_j)}{\min(p_i,p_j)}-1\right).
$$
The maximum for $\delta$ is over **bounded** adjacencies only, with value zero if there are none. In particular $\delta\le\Lambda-1$.

**Theorem.** Each of the following hypotheses separately suffices:

* **Size:** $\Lambda\le 3/2$ and $\delta\le1/(3000\sqrt N)$.
* **Depth:** $\delta\le1/(8000\sqrt\Lambda\,(L+1))$.
* **Exposed junctions:** each triple junction meets the exterior or at least one exposed bounded face, and $\delta\le1/2000$. There is no restriction on $\Lambda$ in this case. In particular this applies when no two interior faces are adjacent.

Under any one of these hypotheses:

1. There is no nesting of network components. Every bounded face has one simple boundary. Each internal edge is straight or a minor arc. No pair of bounded faces shares more than one edge.
2. Every bounded face with junctions has at most six sides and every interior face has **exactly six distinct neighbors**. Any two interior faces have at most two common neighbors.
3. There are intrinsic face parameters from the quadratic potentials of §1. For each interior face $a$ with all neighbors exposed, its invariant $D_a$ satisfies $0<D_a<3$.

In particular global pressure spread $\Lambda-1$ at most $1/(3000\sqrt N)$, or at most $1/(12000(L+1))$, suffices. The constants are conservative; only the orders are claimed sharp.

**Sharpness.** In [the constructions](examples.md), for every sufficiently large integer $m$ there is a connected example with
$$
 N=3m(m+1)+2,\qquad L=m,\qquad
             \delta=\Lambda-1=256/m
$$
having an interior triangle and three interior heptagons, no repeated contacts and all bounded faces simple. Consequently neither scale can be enlarged by an unbounded factor along these sizes even with the global-spread hypothesis. We do not assert stability of the counterexamples. The same constructions show sharp orders for normalized cell diameters and the potential height, even at exactly equal pressures.

## 1. Continuous potential and a local criterion

There are polynomials
$$
 h_i(X)=p_i|X|^2/2+b_i\cdot X+c_i,\qquad h_{\rm ext}=0 ,
$$
such that on every interface with left face $i$ and right face $j$,
$$
 h_i=h_j,\qquad g_i-g_j=\nu,\qquad g_i=\nabla h_i.                  \tag{1}
$$
Indeed the prescribed difference $b_i-b_j=\nu-(p_i-p_j)X$ is constant since $\nu'=(p_i-p_j)T$, and then $c_i-c_j=-(p_i-p_j)|X|^2/2-(b_i-b_j)\cdot X$ is constant. With outgoing orientations the three differences sum to zero at a junction by evaluating there. This suffices also with multiple components and holes: the sum of oriented jumps around a simple transverse polygonal loop avoiding junctions is the sum, up to a common sign, of balances at its enclosed junctions. Each edge contributes by its signed crossings, equal up to convention to the difference of the indicators of its endpoints being inside. Closed circles have net zero. Splitting general polygonal loops by their intersections, in general position, gives path independence from the exterior. This also fixes uniqueness.

Let $h$ equal $h_i$ on each closed face; it is continuous and zero outside a compact set. For a bounded face put
$$
 O_i=-b_i/p_i,\qquad D_i=-2p_i\min_{X\in\mathbb R^2}h_i(X),
 \qquad |g_i(X)|^2=D_i+2p_i h_i(X).
$$
The minimum here is of the whole polynomial. In particular $D_i=1$ on exposed faces. Write $G$ for the maximum of $|g_i|$ on all bounded closed faces, hence $G\ge1$.

We first show that
$$
                         \delta G\le 10^{-3}                         \tag{2}
$$
implies assertions 1 and 2. Each closed face lies in the disk of radius $G/p_i$ about $O_i$. An internal arc of absolute curvature $k>0$ on that face cannot turn through $\pi$ or more: it would contain a diameter $2/k>2G/p_i$ since $k\le\delta p_i$. Hence each internal edge has length at most $\pi G/p_i$ by the minor-arc chord bound, and absolute smooth turning at most $\pi\delta G$.

Here are the topology details. An edge cannot be a bridge because its sides have different faces. A loop at a triple junction would force the remaining edge to be a bridge. The three sectors at a junction are distinct faces since they are pairwise separated by incident edges. On each connected component, viewed alone on the sphere, there is a single boundary walk per complementary component, by starting with a spanning tree and adding the remaining edges. No walk repeats a vertex since that would place two sectors of the same component-face there; the incident sectors are still pairwise distinct when other components are ignored, as a bridge in this connected component would also have the same physical face on both sides. More explicitly, inserting disjoint connected graphs in the interior of a component-face does not separate points in a sufficiently small connected collar of its boundary walk taken on that side: follow each edge and round the indicated sectors, away from the other components. So a repeated sector identity before insertion would persist afterwards. Thus the boundary walks are simple, allowing digons and the separate case of an isolated circle.

If a component is nested in a bounded face of another, all edges on its outer boundary are internal. Traverse this boundary enclosing the component on the left. Each corner turns by $-\pi/3$, so the smooth turns must sum to $2\pi+d\pi/3$ for $d$ corners. This is impossible by the internal turning bound; an isolated nested circle was already excluded by the diameter bound. Thus bounded faces have one simple boundary.

On a positively oriented bounded face with $d$ corners each turns by $+\pi/3$ and exterior arc contributions are positive. Hence $d(\pi/3-\pi\delta G)\le2\pi$ so $d\le6$. For an interior face also $d(\pi/3+\pi\delta G)\ge2\pi$, forcing $d=6$. A bounded face with no junctions is an exposed disk. The start normals of any two different oriented sides at a face with junctions are separated by more than $0.9$ in Euclidean norm: each of the two directed portions contains a corner, so their turns are between $\pi/3-6\pi\delta G$ and $2\pi-\pi/3+6\pi\delta G$. On two edges to the same bounded neighbor, (1) instead bounds this separation by $2\delta G$. This rules out repeated bounded contacts.

For the common-neighbor assertion observe that on each bounded adjacency
$$
           |p_i(O_j-O_i)-\nu|=|p_i-p_j|\, |X-O_j|\le\delta G.        \tag{3}
$$
Suppose interior faces $a,b$ had three common neighbors $j$. Set $Z_j=p_a(O_j-O_a)$ and $B=p_a(O_b-O_a)$. Each $Z_j$ differs from its starting unit normal at $a$ by at most $.001$. Those three normals have pair distances greater than $.9$. Also $\big||Z_j-B|-1\big|<.004$ by (3) at $b$ and $p_a/p_b\in[(1+\delta)^{-2},(1+\delta)^2]$. Applying (3) at a common neighbor itself gives $|B|>(.9-.002)/(1+\delta)>.89$. But subtraction of squared lengths gives $|2Z_j\cdot B-|B|^2|<.011$, so $|(Z_j-Z_k)\cdot B|<.011$ for each pair. The determinant in absolute value of two differences from the same vertex exceeds $.35$: for the three unit normals it is the product of the three chords divided by two, at least $.9^3/2$, and the perturbation costs at most $2\cdot2\cdot.002+.002^2$. Inverting those two rows gives $|B|\le.011(4.004)/.35<.13$, a contradiction.

## 2. The size bound: area controls the gradient

The function $h-p_+|X|^2/2$ is concave on the entire plane. On a line crossing all edges transversely away from vertices, its second derivative off the crossings is nonpositive. At a crossing from $i$ to $j$ in unit direction $v$ with right normal pointing toward $j$, its derivative jumps by $-\nu\cdot v<0$, **also at exterior edges**. Approximate any segment by such generic segments and use continuity, which covers vertices, tangencies and lines containing straight edges. In particular for every $X$ in a closed face $i$,
$$
           h(Y)\le h(X)+g_i(X)\cdot(Y-X)+p_+|Y-X|^2/2             \tag{4}
$$
by taking limits from that face, including the zero exterior gradient.

Write $A$ for total area of bounded faces, $m_0=\min h\le0$ and $M=\max h\ge0$. At a minimum the upper tangent in (4) must have zero gradient. Every exterior point is therefore at distance at least $\sqrt{-2m_0/p_+}$ from a minimum. Conversely using (4) **from an exterior point** shows every exterior point is at distance at least $\sqrt{2M/p_+}$ from a maximum. The two disks need not be disjoint; each has area at most $A$. Consequently $M-m_0\le p_+ A/\pi$, and minimizing the right side of (4) over $Y$ gives
$$
                  G^2\le 2p_+(M-m_0)\le 2p_+^2 A/\pi .             \tag{5}
$$

For clarity we include the component accounting in the area estimate. Dilate by $p_-$ so the new least pressure is one; $G,D_i,\delta$ do not change. Denote the total length by $P$, each face perimeter by $P_i$ and the exterior perimeter by $P_0$. The [linear and quadratic virial identities](https://github.com/blakestone-x/math/blob/a12798dad177967eb35f87f0b4eb6b7427e53fc3/Square-Partitions/planar-equilibrium-quadratic-virial-1763/theorem.md) give
$$
 2\sum p_i A_i=P,\qquad
 \sum p_i^2 A_i+\frac{\sqrt3}{4}V
          =\tfrac12\sum p_i P_i\ \ge\ P-P_0/2 ,
$$
where $V$ is the number of triple junctions. Both apply to nested components and isolated circles. Euler's formula, inserting a degree-two mark on each isolated circle if needed, gives $V=2(N-C)$ for $C$ connected components. Summing the outer turning formula on the outermost components and using curvature at least one on their exterior arcs gives $P_0\le 2\pi C+\pi V/3$, including isolated outer circles. Therefore
$$
 (1-(\Lambda-1)^2)A
   \le\sum p_i(2-p_i)A_i
   \le \frac{\sqrt3}{4}V+P_0/2
   \le(\sqrt3/2+\pi/3)(N-C)+\pi C\le\pi N.
$$
For $\Lambda\le3/2$, (5) gives $G\le\sqrt{6N}<3\sqrt N$. This proves (2) in the size regime.

## 3. Propagation with depth and the maximum principle

For each bounded face define $F_i=D_i+2p_i M$. At any point on a bounded adjacency $i,j$ we have
$$
 F_i=|g_i|^2+2p_i(M-h)\ge0,\qquad
 \sqrt{F_j}\le 1+\max(1,\sqrt{p_j/p_i})\sqrt{F_i}.                  \tag{6}
$$
Indeed apply the triangle inequality to the three-vector $(g_j,\sqrt{2p_j(M-h)})$ using (1). Also $\max_{\bar i}|g_i|\le\sqrt{F_i}$, where $\bar i$ denotes the closed face.

At a local maximum of $h$ in the interior of the cluster (away from the unbounded face and its boundary), zero lies in the convex hull of the incident gradients. Otherwise a separating direction makes all the incident polynomials increase, contradicting the maximum. No incident gradient can be zero since the corresponding polynomial is strictly convex with its minimum there, and there are other points of that face arbitrarily close. In particular the maximum cannot lie in an open face. On a smooth seam the two gradients then have the form $g_i=t\nu,\ g_j=-(1-t)\nu$, $0<t<1$. But the restriction along the seam has second derivative
$$
                    p_i-(p_i-p_j)t=(1-t)p_i+t p_j>0,
$$
which is impossible at a maximum. At a triple, the three gradients have pairwise distance one by (1), so **every** gradient has norm strictly less than one. Indeed, in a convex combination giving zero, the distances to any one of the gradients are at most one; equality in the norm would require weight one on just one of the other gradients, excluded since none is zero.

If $M>0$, at a maximizing point every incident bounded face has $\sqrt{F_i}<1$. Follow a path to an exposed face in at most $L$ steps. When $\delta(L+1)\le1$, the factors in (6) have product at most $\exp(1/2)<2$. On arrival at that exposed face $j$,
$$
                 1+2p_- M\le F_j\le4(L+1)^2.
$$
This last bound on $1+2p_- M$ is also true for $M=0$. Every exposed face therefore has $\sqrt{F_i}\le3\sqrt\Lambda\,(L+1)$, and propagation in the other direction to any bounded face gives
$$
                         G\le8\sqrt\Lambda\,(L+1).
$$
This proves (2) in the depth regime, even for disconnected networks.

If every triple meets the exterior or an exposed face, a positive maximum is impossible: at a maximizing triple an exposed incident face would give $2p_i h=|g_i|^2-1<0$. The same argument excludes every zero away from the unbounded face and its boundary, so $M=0$ and $h<0$ throughout the bounded interior. We have $|g_i|\le1$ on every exposed face. Any hidden face $a$ adjacent to an exposed $j$ has, evaluating at their interface with $s=|g_j|\le1$,
$$
            D_a=|g_a|^2+(p_a/p_j)(1-s^2)
                \le(1+s)^2+2(1-s^2)\le4 .
$$
Every bounded face incident with an outermost graph component is either exposed or has such a neighbor: use a junction on that component, or note that a lone outer circle has an exposed inner face. These first faces have gradient bound two. Any immediately nested component would have its outer boundary inside one such closed face $i$ of diameter at most $4/p_i$. For clarity, the outer boundary belongs to the closure of the surrounding physical face: removing the disjoint regions inside the outer cycles of nested components leaves the connected outside collar in that face. The same short-arc and turning argument as in §1 with $G=2$ on the surrounding side excludes this component, including an isolated circle. Thus all faces have $G\le2$ and (2) follows.

## 4. A sharp invariant interval for a hidden star

Under any stated hypothesis let $a$ be an interior face all of whose neighbors are exposed. At one corner write $j,k$ for the two other faces and $r=|g_a|$, $Z=-2h$ there. We cannot simply assume the whole cluster has $h\le0$ in the size or depth regime. Here is a local sign argument.

On every edge of $a$ against a neighbor $j$, (1) gives
$$
                   r^2+p_j Z=2g_a\cdot\nu_{aj}.                    \tag{7}
$$
The outward normals $\nu_{aj},\nu_{ak}$ at the corner are separated by $\pi/3$, so $r^2+\bar p Z\le\sqrt3\,r$ with $\bar p=(p_j+p_k)/2$. We will use this when $Z>0$. If all interior faces are isolated, that sign already follows from §3.

To prove $D_a>0$ directly and control the sign in the general case, first write $D=D_a$, $u=\nu_{aj}$, $v=\nu_{ak}$ and $w=(u+v)/\sqrt3$. This $w$ is the unit tangent of the $j,k$ edge going **away** from the corner. Since $p_a Z=D-r^2$, (7) gives
$$
 |2g_a\cdot u-D|,\ |2g_a\cdot v-D|\le\delta(|D|+r^2).
$$
The matrix with rows $u,v$ has least singular value $1/\sqrt2$. Therefore
$$
 |g_a-(D/\sqrt3)w|\le\delta|D|+.001r,\qquad
 r\le .58|D|,\qquad |g_a-(D/\sqrt3)w|\le .002|D| .                    \tag{8}
$$
Here $\delta\le.001$ by (2). For $D=0$ all corners would coincide at $O_a$. For $D<0$ take the two endpoints $X,Y$ of one positively oriented side with initial and final tangents $T_X,T_Y$. The respective bisectors satisfy $w_X\cdot T_X=-1/2$, $w_Y\cdot T_Y=1/2$, and $|T_X-T_Y|\le.001\pi$. Thus (8) makes $(g_a(Y)-g_a(X))\cdot T_X$ negative. But this is $p_a(Y-X)\cdot T_X>0$ on the short edge. Hence $D>0$.

At a corner with $Z>0$ we now have $r<\sqrt3$ from the averaged inequality after (7), and
$$
                  D=r^2+p_a Z\le r^2+2(\sqrt3r-r^2)<3.
$$
Suppose instead $D\ge3$. Then at **all** corners $h\ge0$ and by (8)
$$
              g_j\cdot w=g_a\cdot w-\sqrt3/2>0.
$$
Follow the boundary of an exposed neighbor $j$ from an end of its side against $a$ toward an exterior contact. Of the two directions starting from the two ends, one reaches an exterior contact after at most two internal edges: $j$ has at most six sides, one used against $a$, at least one exterior, and its immediate contacts next to $a$ are internal. Use that shorter direction. The derivative of $h$ starts strictly positive. On any internal smooth part along $j$ it increases strictly, since
$$
              h''=p_j-(p_j-p_i)g_j\cdot\nu_{ji}\ge p_j(1-\delta G)
$$
for the other face $i$, in either traversal direction. If there is a second internal edge, at the intervening corner the incoming edge separates the two exposed faces $j,k$. With $n=\nu_{jk}$ and incoming tangent $T$, we have $h>0$, $g_j\cdot T>0$ and
$$
  2g_j\cdot n=1+2(p_j-p_k)h,\qquad
  4(g_j\cdot n)^2-|g_j|^2
    \le (4\delta-2+2\delta^2 G^2)p_j h<0 ,
$$
using $|g_j|^2=1+2p_j h\le G^2$ and the analogous identity for $k$. Thus $g_j\cdot T>\sqrt3|g_j\cdot n|$. The next tangent is $T/2-(\sqrt3/2)n$ by the $120^\circ$ corner, in either traversal direction. The derivative stays positive up to the exterior endpoint. This contradicts $h=0$ there in both the one-edge and two-edge cases, proving the claimed interval. Both endpoints are approached already by the equal-pressure single flower: place the six exposed centers at the unit vectors of a regular hexagon, take $O_a=0$ and $0<D<3$. Its central corners are $D/3$ times the outer junction vectors, as in the [single-flower calculation](https://github.com/blakestone-x/math/tree/5272466c6c101a50e9b380f69bfb5a692427ec16/Square-Partitions/all-shapes-near-equal-planar-flower-1810).

## Scope and comparison

The earlier [fixed-size structure theorem](https://github.com/blakestone-x/math/blob/f9a36480da354f3b27d90000618e9686009322ee/Square-Partitions/isolated-interior-stars-pressure-count-1817/structure.md) used a total outer-length bound with size-dependent smallness. Here (2) uses the largest gradient **on its own physical cell**. Repetition of an exterior contact is not excluded by (2); strict stability is not an assumption here. Disjoint outermost components are possible. No pressure-fiber count or assertion about global isoperimetric minimizers is needed.

Primary context checked 2026-12-13 UTC: [Sroysang and Wichiramala](https://thaijmath.com/index.php/thaijmath/article/download/102/100/110) address the equal-pressure planar soap bubble problem; [Moukarzel](https://arxiv.org/abs/cond-mat/9701006) gives a reciprocal description of foam geometry. The triangle insertion is a special case of the classical equivalence of [Mancini and Oguey](https://arxiv.org/abs/cond-mat/0303509); the issue here is creating clearance proportional to the depth at fixed exterior scale. No claim of historical priority, formal verification or external peer review.

**Reproduction.** The proof is analytic. Run **python3 -IB check.py** and compare [replay.txt](replay.txt) for the [examples](examples.md). The finite checks test the construction in exact arithmetic, not an extrapolation proof.
