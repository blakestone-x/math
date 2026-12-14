# The unique largest planar eight-distance set

**Theorem.** Let $X$ be a set of distinct points of the Euclidean plane determining at most eight distinct positive distances. Then $|X|\le19$. Equality holds precisely for the following set up to similarity, including reflection:
$$
 H=\{(i+j/2,\sqrt3\,j/2): i,j\in\mathbb Z,\quad \max(|i|,|j|,|i+j|)\le2\}.
$$
It determines **exactly** eight distances. Thus the maximum and its unique realization are the same under either convention for an eight-distance set.

This proves the eight-distance assertion of [Bao–Yu, Conjecture 2][BY], including uniqueness. The filled triangular-lattice hexagon $H$ is their known construction, not a new example. No lattice, convex-position or general-position hypothesis is made on $X$. This result concerns the number of distinct distances, not the unrestricted Erdős–Pach question about their multiplicities.

The new argument classifies **nineteen-site** examples. It is geometric; its two core-classification inputs are computer-assisted. It develops the leaf and cycle arguments of [2659][order]; the needed geometric arguments are included below. The isolate-pair argument in §2 arose in the parallel diameter-graph investigation in this project and is included here in full. The maximum also follows directly from the nineteen-site classification, without using the twenty-site exclusion of 2659. The small finite checks provided with this proof are optional.

## 1. Two core reductions and the scale

A $(u,v)$-core means $u$ sites determining at most $v$ positive distances, not necessarily consecutive ranks. We use two previous results with their full computational dependencies:

* [2649, Proposition C][fourteen]: a planar set with at most eight distances containing a $(14,7)$-core has at most nineteen sites, with equality only for $H$. This uses [Amit–Claude v3, Theorem 22][AC] and the extension analysis in 2649.
* The **classification table** of [2533][nine], with [2521][ten]: up to similarity there is only one set of order nineteen with exactly eight distances and a $(9,6)$-core. This is the full count, not a corollary imposing a separate multiplicity condition.

The rows of $H$ have sizes $3,4,5,4,3$. Its squared distances are
$$
                         1,3,4,7,9,12,13,16.
$$
Indeed the lattice differences have hexagonal radius at most four. Rotate them through multiples of $60^\circ$ to coordinates $u,v\ge0$ with $u+v\le4$; the form $u^2+uv+v^2$ gives exactly the displayed values for nonzero pairs. Every such pair occurs by dividing its unit increments into two groups of size at most two and taking the sum of one group and the negative sum of the other. The radius-one subhexagon together with sites $(i,j)=(2,0),(0,2)$ uses only squared lengths $1,3,4,7,9$, so $H$ is the example in the second input.

Suppose from now on that $|X|=19$ and $X$ is **not** similar to $H$. There is no $(14,7)$-core, so there are exactly eight distances; and there is no $(9,6)$-core. Scale the largest length to $1$, and write $\lambda$ for the second largest **length**, not its square. Let $G$ be the diameter graph, $A$ its nonisolated vertices (the active sites), $W=X\setminus A$, $w=|W|$. Write $\tau$ for the minimum size of a vertex cover of $G$. Call a subset **short** if all its pair lengths are strictly less than $\lambda$. Then
$$
             \tau\ge6,\qquad \text{every short subset has size at most eight}.
             \tag{1}
$$
Indeed deleting a cover omits the largest length, and a short set omits the largest two.

We use [AC, Lemma 8 and Theorem 9][AC]. The active sites are exposed vertices of the convex hull: a unit disk about a diameter mate contains $X$ and its tangent at the site strictly supports it. The graph has at most one cycle. Unless $G[A]$ is a single cycle, $\tau\le\lfloor |A|/2\rfloor$; in the single-cycle case $|A|$ is odd and $\tau=(|A|+1)/2$. In particular $|A|\ge11$, and $|A|\ge12$ unless it is a single cycle.

We also have $|A|\le15$. Here are the hull details at order nineteen, as in [2649, §1][fourteen]. The collinear case would give at least eighteen lengths. The strictly convex set of $h$ hull vertices determines at least $\lfloor h/2\rfloor$ lengths, so $h\le17$. For $h=16,17$ equality forces a regular $16$- or $17$-gon, or a regular $17$-gon minus a vertex. Take circumradius one temporarily. A nonvertex, even on an open hull edge, has norm $r<1$ and cannot be the center (no unit chord). It sees each length at most twice by circle intersection, impossible at $h=17$. For $h=16$ all eight chord lengths must appear twice. The sum of the eight distinct squared lengths is $18$ for the regular $16$-gon and $17$ for the regular $17$-gon, from the zero sum of the vertices and the single antipodal exception in even order. Deleting one vertex of the latter loses no chord rank. For the regular $16$-gon the squared distances from the nonvertex sum to $16(1+r^2)<32$, not $36$. In the deleted case their sum is at most $16(1+r^2)+2r<34$, not $34$.

Finally,
$$
                              1/\sqrt2<\lambda<1.                 \tag{2}
$$
Delete one cycle vertex if necessary, leaving an induced forest of cover number at least five. A forest has a matching as large as its minimum cover: for a leaf one may take its parent in a minimum cover and match the two, then use induction after removing both. Contract five matching edges in the forest induced by their ten endpoints. The resulting forest on five vertices has three independent vertices by two-coloring. Thus three diameter segments form an **induced** matching in $G$. Choose two with nonperpendicular directions. The sum of their four cross squared lengths is $2+4d^2$, where $d$ is the distance between midpoints. All four lengths are at most $\lambda$. If $\lambda\le1/\sqrt2$, equality forces coincident midpoints and all four cross lengths equal, implying perpendicular directions. This proves (2).

## 2. Two top lengths at a leaf

We record the geometric facts used below. Four strictly convex sites have diagonal sum strictly greater than the sum of either pair of opposite sides, by strict triangle inequalities at the diagonal intersection. Thus disjoint diameter segments cross; and if disjoint segments of lengths $1,\lambda$ on four such sites do not cross, **both** diagonals have length one.

If $z\in W$ and $|z-x|=\lambda$, then $x$ is strictly exposed by the $\lambda$-disk about $z$. If $uv$ is a diameter disjoint from $zx$ and $|x-u|,|x-v|\le\lambda$, then $z,x$ lie on strictly opposite sides of the line $uv$. In fact $u,v,x$ are exposed, and $z$ is exposed in this quartet by the $\lambda$-disk about $x$. Noncrossing would force a diameter at $z$.

**No pair in $W$ has length $\lambda$.** Suppose $u,v\in W$ form such a pair. Every disjoint segment of length $1$ or $\lambda$ must cross it: the four sites are strictly convex since $u,v$ are exposed, and each endpoint of the other pair is exposed within the quartet by the disk about its mate of the corresponding radius. Noncrossing would force a diagonal sum greater than $2\lambda$, impossible since both diagonals meet $W$. On deleting $u,v$, the line $uv$ therefore two-colors the graph of the top two lengths. Sites on the line have no such remaining edge and can be assigned arbitrarily. One class has size at least nine, contrary to (1).

Let $p$ be a leaf of $G[A]$, with diameter mate $q$. Let $T,U$ be the other active sites on the two sides of $pq$, and let $H_B$ be the sites of $W$ touching $B$ at length $\lambda$, for $B=T,U$. Each side is short: a diameter would have to cross $pq$, while a $\lambda$-pair would force a second diameter at $p$. Consequently both
$$
                          B\cup (W\setminus H_B)                 \tag{3}
$$
are short.

**Exactly one shared site.** If $z\in H_T\cap H_U$, take witnesses $t\in T,u\in U$ with $|z-t|=|z-u|=\lambda$. Set $q=(0,0)$ and $p=(1,0)$, with $t$ above and $u$ below the axis. Every other site has first coordinate strictly between zero and one by the two diameter disks. The outward normals $t-z,u-z$ have strictly opposite vertical signs: each strictly exposes its endpoint, so comparison with the vertical projection of that endpoint onto $pq$ gives the sign. Take a positive combination canceling the vertical components. For $b=t,u$ and any $y\ne z$ in $W\cup\{p\}$,
$$
             2(b-z)\cdot(y-z)=\lambda^2+|y-z|^2-|b-y|^2>0,
$$
since $p$ is a leaf and $|b-y|\le\lambda$. The horizontal combination therefore points toward $p$ by taking $y=p$, and $z$ is the unique minimizer of first coordinate on $W$. This proves $|H_T\cap H_U|\le1$. The sum of the sizes in (3) is
$$
                 17+w-|H_T|-|H_U|\ \ge\ 16.
$$
Each size is at most eight by (1). Equality throughout gives two eight-site sets, $H_T\cup H_U=W$, and exactly one shared $z$.

**Both witnesses are diameter mates of $q$.** Reflect across $pq$ and exchange sides if necessary so that $z$ is on or above the axis. The opposite-side observation applied to $pq$ and $zt$ forces $|t-q|=1$, since $|t-p|\le\lambda$. Write $t$ in polar coordinates $(1,\theta)$ and $z$ as $(r,\phi)$ about $q$. Then
$$
  0<\theta<\pi/3,\qquad \cos\theta\ge1-\lambda^2/2,\qquad
  0\le\phi\le\theta/2.
$$
The first two assertions use $|t-p|\le\lambda$, and the last uses $|z-t|=\lambda\ge|z-p|$, or $\cos(\theta-\phi)\le\cos\phi$. The number $0<r\le\lambda$ is a root of
$$
                   P(s)=s^2-2s\cos(\theta-\phi)+1-\lambda^2 .
$$
Since $\cos(\theta-\phi)\ge1-\lambda^2/2$,
$$
 P(\lambda^2)\le(1-\lambda^2)(1-2\lambda^2)<0,\qquad
 P(\lambda)\le(1-\lambda)(1-\lambda-\lambda^2)<0
$$
by (2). Convexity gives $r<\lambda^2$.

If $R=|u-q|\le\lambda$, then $\cos\angle zqu\ge\cos\angle tqu\ge R/2$, the first comparison by the ordering of the rays in the right half-plane and the second by $|t-u|\le1$. Thus
$$
 \lambda^2=|z-u|^2\le r^2+(1-r)R^2\le r^2+(1-r)\lambda^2<\lambda^2,
$$
a contradiction. This proves the assertion, including the case when $z$ is on the axis.

**The two flanks.** No site $y\in W$ can touch $p$ at length $\lambda$. Indeed, in the same coordinates a strict convex combination of $t,u$ is $\rho p$ with $0<\rho<1$. If $|y-p|=\lambda$, the bounds $|y-t|,|y-u|\le\lambda$ on these three unit directions imply $\rho\,y\cdot p\ge y\cdot p$, impossible since $y\cdot p>0$.

Adding $p$ to either eight-site set (3) must violate shortness. Its only diameter mate is $q$, absent from (3), and it has no $\lambda$-neighbor in $W$. Hence on each side $p$ must touch an active site at length $\lambda$. This site can only be the active neighbor immediately next to $q$ on that side, in the cyclic hull order of $A$. Otherwise take an intervening active vertex between the contact and $q$. Its diameter mate is either $q$ or on the other side, since its own side is short and $p$ is a leaf. This gives a disjoint noncrossing diameter against the contact segment from $p$, forcing another diameter at $p$.

Thus the active $\lambda$-neighbors of $p$ are precisely the two active flanks of $q$. Two leaves cannot share $q$: their distances to $q$ and its two flanks would be identical, and three noncollinear sites determine a point by its distances. The flanks are different from either leaf since each leaf has active sites on both sides.

In particular **every leaf has a parent of degree at least three, and no parent has two leaves**.

## 3. The crown and its chords

There is no tree component in $G[A]$. The parent of a leaf at the end of a longest tree path would have at least two leaf neighbors. (A single edge already violates the degree condition.) With at most one cycle, there must therefore be one component, with a cycle and possibly attached trees. A leaf of maximum distance at least two from the cycle would again have a parent with at least two leaf children. Thus all attachments are single leaves, at most one per cycle vertex.

Write $c$ for the number of cycle vertices and $b$ for the number of leaves. Then $c+b=|A|\ge11$ and $b\le c$. In cyclic hull order of the cycle sites, its diameter chords have the following familiar form. Deleting the two ends of a cycle edge leaves a path alternating across its line, so the two remaining boundary arcs have point counts differing by at most one. Even $c$ would force every cycle edge to go to the uniquely opposite site, impossible for degree two on the cycle. Thus $c=2m+1\ge7$, and the cycle sites $v_i$, $i\in\mathbb Z/c\mathbb Z$, have cycle mates $v_{i+m},v_{i+m+1}$.

Let $F$ consist of the $b$ indices $j$ having a leaf $p_j$ attached to $v_j$. By §2 the two cycle mates of $v_j$ lie on opposite sides of $v_jp_j$. Thus $p_j$ lies in the cyclic gap from $v_{j+m}$ to $v_{j+m+1}$ in the full active order. Different parents give different gaps. Each consecutive pair of active sites in that gap has common diameter mate $v_j$; the same common mate applies to the undivided gap when $j\notin F$. Call this structure the **crown**, allowing $b=0$.

We use strict growth on short arcs in either of two convex polygons: the cycle sites alone, and all active sites. In either polygon each side has a common diameter mate opposite it as just described. The perpendicular bisector of a side cuts the polygon from the side midpoint to that mate. The midpoint is on a supporting edge and the mate is extreme, so these are the endpoints of the section. The open section lies inside the polygon. Thus, in **any consecutive path of vertices containing no diameter pair**, extending a subpath by a single edge at either end strictly increases its endpoint distance. Indeed the mate of the added side cannot be in the path, so the other endpoint is strictly on the bisector side of the old end. In particular a path of $k$ edges of this kind uses at least $k$ different subdiameter lengths.

## 4. At most two consecutive cycle contacts

We prove that each $z\in W$ touches at length $\lambda$ only a subset of **two consecutive cycle sites**. The leaves have no such contacts by §2.

First, contacts $v_j,v_{j+k}$ at cyclic distance $3\le k\le m$ are impossible. The diameter $v_{j+2}v_{j+m+2}$ separates them strictly. Their cyclic steps to its two endpoints are respectively $2,m-1$ and $k-2,m+2-k$, all positive and less than $m$. The opposite-side observation of §2 would place $z$ strictly opposite each of the separated contacts across the same line.

It remains to exclude contacts at step two. Put
$$
 x=v_{j-1},\quad y=v_j,\quad x'=v_{j+1},\qquad
 q=v_{j+m},\quad q'=v_{j+m+1}.
$$
Suppose $|x-z|=|x'-z|=\lambda$. The distances from $q$ to $x,y$ and from $q'$ to $y,x'$ are one, while $|x-q'|,|x'-q|\le\lambda$. Set $s=|x-y|$, $t=|x'-y|$ and $d=|x-x'|$. All three are at most $\lambda$ since $m\ge3$.

The center $z$ of the $\lambda$-disk containing the cycle must be across the line $xx'$ from $y$. Otherwise all cycle vertices except $y$ would lie in a circular cap of diameter $d$ (the minor arc subtends at most $\pi/3$, and the cap is its convex hull). They contain a diameter edge, a contradiction. In coordinates $x=(-d/2,0)$, $x'=(d/2,0)$, $y=(a_0,b_0)$ with $b_0>0$, this gives $z=(0,-\sqrt{\lambda^2-d^2/4})$. The circumcenter $v$ of $x,y,x'$ is $(0,-k)$ where
$$
             k=\frac{d^2/4-a_0^2-b_0^2}{2b_0}
                       \ \ge\ \sqrt{\lambda^2-d^2/4}
$$
by $|y-z|\le\lambda$. Thus its circumradius $R$ is at least $\lambda$, and $y$ lies on the minor arc $xx'$ of this circumcircle.

Now take $y$ as origin. Write $B=\angle qyq'>0$. In the interior angle at $y$, the rays occur in order $yx',yq,yq',yx$ (up to reversal). The base angles at $y$ of the two unit isosceles triangles $xyq$ and $yx'q'$ are $\pi/2-\arcsin(s/2)$ and $\pi/2-\arcsin(t/2)$. They overlap by $B$. The exterior turn of $x,y,x'$ is therefore
$$
 E=\arcsin(s/2)+\arcsin(t/2)+B
   =\arcsin(s/(2R))+\arcsin(t/(2R)),
$$
the last equality from the two subarcs of the minor arc. It follows that $R<1$. Also the ray $yv$ is strictly between $yq$ and $yq'$: its angles with $yx$ and $yx'$ are the corresponding base angles $\pi/2-\arcsin(s/(2R))$ and $\pi/2-\arcsin(t/(2R))$, strictly smaller than the two unit-radius angles. Here $yv$ lies inside the angle at $y$ since the other two angles of the triangle are acute, or directly from the displayed coordinates. We may write
$$
                            v=\alpha q+\beta q',\quad \alpha,\beta>0.
$$
The scalar products satisfy $2x\cdot v=2x\cdot q=s^2$, whereas $2x\cdot q'\ge s^2+1-R^2$. Consequently
$$
 \beta(1-R^2)\le(1-\alpha-\beta)s^2,\qquad
 \alpha(1-R^2)\le(1-\alpha-\beta)t^2
$$
by interchanging the two sides. In particular $1-\alpha-\beta>0$. Since $s,t\le R$ and $|q|=|q'|=1$, addition gives
$$
                     R\le\alpha+\beta\le\frac{2R^2}{1+R^2}<R,
$$
a contradiction. This rules out step two. A cycle of size at least seven has no three pairwise consecutive vertices, proving the contact assertion.

For each leaf $p_j$ its shared site in §2 touches both $v_{j+m}$ and $v_{j+m+1}$: these are now the only two other diameter mates of its parent. Different leaves therefore have different shared sites by the contact assertion and the distinct gaps. In particular
$$
                                      w\ge b.                      \tag{4}
$$

## 5. A window count

Take each cyclic window of cycle sites
$$
                     J_i=\{v_i,\ldots,v_{i+m-2}\}.
$$
It is short. Each endpoint chord of a subpath in this window extends strictly to a chord of step $m-1$ in a diameter-free cycle path, by §3. Adjoin the leaves whose parent indices are in
$$
                      i+m,\ i+m+1,\ \ldots,\ i+2m-1.             \tag{5}
$$
All indices are modulo $2m+1$, and the indicated lists have $m-1$ and $m$ terms respectively. A chosen leaf has its parent outside the window. Its only $\lambda$-neighbors are the two active flanks of that parent. If a flank is a cycle site, its index differs by one from the parent index, hence still lies outside the window (the expanded range is $i+m-1,\ldots,i+2m$). If it is another leaf, that leaf's parent is a cycle diameter neighbor of the first parent: these are the only two indices whose opposite gaps abut it. Two indices in (5) cannot be such neighbors since their cyclic distance is at most $m-1$. Thus the extension is short even when gaps are subdivided.

Finally adjoin the sites of $W$ having no $\lambda$-contact in $J_i$. None touch a leaf or each other at the two top lengths. Each site of $W$ is omitted from at most $m$ of the $c$ windows, since a consecutive contact pair beginning at index $j$ can be hit only by starts $j-(m-2),\ldots,j+1$. Each leaf is included $m$ times. Summing (1) over the windows and using $w=18-2m-b$ gives
$$
           8(2m+1)\ \ge\ (m-1)(2m+1)+mb+(m+1)w
                        =15m+17-b.
$$
Thus $b\ge9-m$, while (4) gives $b\le9-m$. Hence
$$
                 w=b=9-m,\qquad |A|=m+10.
$$
Since $3\le m$ and $|A|\le15$, this leaves exactly three rows:

| cycle sites | leaves | isolates | active sites |
|---:|---:|---:|---:|
| 7 | 6 | 6 | 13 |
| 9 | 5 | 5 | 14 |
| 11 | 4 | 4 | 15 |

In the first row a pair of leaves can meet at one of the two top lengths only if their parents are neighbors in the diameter cycle, by the flank rule. Six of seven cycle vertices induce a path in that cycle. Three alternating vertices of this path therefore supply three mutually short leaves. Together with all six isolates they contradict (1).

## 6. Ranks and turns in the two larger crowns

For each side $e$ in the active polygon let $a_e=2\arcsin(|e|/2)$ be its apex angle at its common diameter mate. Thus $0<a_e<\pi/3$ and $|e|=\ell(a_e)$ with $\ell(t)=2\sin(t/2)$. At a site $v$ with incident sides $e,f$ the exterior turn is
$$
                    E_v=(a_e+a_f)/2+B_v.                         \tag{6}
$$
At a leaf the side mates coincide and $B_v=0$. At a cycle site $v_j$ the mates are $v_{j+m}$ on the preceding side and $v_{j+m+1}$ on the following side. The base angles of the two unit isosceles triangles overlap by the angle between these two mate rays, just as in §4. This angle $B_v$ is the sum of the apex angles of the sides in the opposite gap from $v_{j+m}$ to $v_{j+m+1}$: one term at an unmarked cycle vertex, two at a parent. Indeed in the latter case the ray to $p_j$ splits the angle, and all three sites are unit distance from $v_j$. This proves (6). The two-step chord at $v$ has squared length
$$
                 |e|^2+|f|^2+2|e||f|\cos E_v,                   \tag{7}
$$
strictly decreasing in $B_v$ at fixed incident lengths since $0<E_v<\pi$.

For any leaf $p_j$ consider the two boundary paths starting at it toward its parent, each **stopping at the last active vertex before the parent**. They contain no diameter pair: the other vertices on that path form one of the sides $T,U$ in §2, and the parent is omitted. Their edge counts sum to $|A|-2$. Each contains exactly $m$ other cycle sites, by the location of the leaf in its opposite gap.

If such a path has $k$ edges, strict growth in §3 gives $k\le7$. Moreover a subpath of $s$ edges has chord rank between $s$ and $7-k+s$ among the eight lengths in increasing order: grow to that chord one edge at a time and then extend on either end to the full path. If $k=7$, all path edges have the same length, and all consecutive two-step chords have the same length. But the seven sites after the initial leaf then comprise $m=4$ or $5$ cycle sites and $7-m\ge2$ more leaves. Even after discarding the far endpoint there is an interior vertex of each type. Formula (6) gives a strictly smaller turn at the leaf than at the cycle vertex, contradicting (7).

Thus both paths have at most six edges. This rules out the fifteen-active row, since their sum would be thirteen. In the fourteen-active row both have exactly six, so every leaf is opposite its parent **in the cyclic index order**, seven steps away. No central symmetry is asserted.

## 7. The balanced nine-cycle crown

We have nine cycle sites, five of them parents, and five leaves. No two leaves are consecutive in active order, since they lie in distinct cycle gaps. No two parents are consecutive either: shifting by seven active indices would give consecutive leaves. The five leaf–parent pairs are disjoint. Any three consecutive active vertices miss at least one entire pair, so the three lie within one open arc between that pair. They are therefore contained in a six-edge path from §6. Every side has rank one or two and every two-step chord has rank two or three, by the subpath bounds. In particular any two-step chord using a side of rank two must have rank three.

If all sides were equal, their common apex angle $a$ would give exterior turns $a,2a,3a$ at the leaves, unmarked cycle sites and parents respectively. All three types occur, so (7) gives three distinct two-step lengths, impossible. Thus there are exactly two apex angles $a<b'$ on the sides, with $\ell(a),\ell(b')$ the first two ranked lengths. Call a side of angle $b'$ large. A site is low, mixed, or high according as it has zero, one, or two incident large sides.

For incident angles $s,t$ the chord in (7) has length **exactly** $\ell(s+t)$ at a leaf, and strictly less at a nonleaf. This is the chord on the unit circle about the common mate in the leaf case, and follows by (6)–(7) otherwise. Here $\ell$ is strictly increasing on the ranges in use.

**Leaves must be low.** A high leaf would have two-step length $\ell(2b')$, strictly larger than the two-step length at either of its nonleaf neighbors. Yet all three use a large side and thus have rank three.

Suppose some leaf is mixed. Its chord of length $\ell(a+b')$ has rank three. No nonleaf can then be mixed, since its chord would be strictly shorter despite also having rank three. The number of mixed sites is even, being the number of odd-degree vertices in the graph of large sides. Since there are five leaves and no high leaf, some leaf is low. Its chord is $\ell(2a)<\ell(a+b')$, hence has rank **two** in this branch. A low nonleaf would have chord shorter still, impossible. Every nonleaf must therefore be high. But either neighbor of the low leaf is a nonleaf incident to a small side, a contradiction. This proves the assertion.

**All-low-leaf branch.** The ten sides incident to the five leaves are now small, leaving just four sides between cycle sites. Each of the latter has at most one parent endpoint. Thus among the five parents at least one is low. Its opposite gap contains its own leaf with two small sides, so its exterior turn is $3a$. Its two-step chord is shorter than that at a leaf, whose turn is $a$. In this branch, therefore, the leaf chord $\ell(2a)$ has rank **three** and the low parent chord has rank two:
$$
             \ell(b')=2\ell(a)\cos(3a/2)<\ell(2a).
$$
In particular $b'<2a$. By (6) every exterior turn is at least $a$ times the diameter degree of its vertex. The degree sum is $28$, so $a\le\pi/14$. Consequently
$$
             \ell(b')>\sqrt3\,\ell(a),\qquad E_v\le3b'<6a<\pi/2.
$$
Any two-step chord containing a large side now has length strictly greater than $2\ell(a)$ by (7), exceeding the rank-three length $\ell(2a)$. This is impossible. There is no remaining nineteen-site counterexample.

## 8. Maximum and scope

If twenty sites determined at most eight distances, every deletion of one site would give a copy of $H$. Its diameter is attained by exactly three disjoint pairs: the hexagon lies in the disk of radius two and only the six corner sites lie on that circle. First delete a site off one fixed diameter pair of the twenty, showing that there are already three disjoint pairs of the full diameter. Thus every deletion preserves that diameter. If its multiplicity among the twenty is $M$, counting these pairs over all deletions gives $18M=20\cdot3$, impossible. A larger set contains twenty sites. This proves the theorem.

The prior computational dependencies in §1 are essential. Literature checked 2026-12-14; no claim of publication priority, formal verification or external peer review is made.

## Optional finite cross-check

The following small ledger is not a premise of §7. Index the nine cycle sites in hull order from $0$ to $8$. Balance for a marked site $j$ says that exactly two other parents lie among $j+1,\ldots,j+4$: on the arc after $v_j$ up to its opposite gap, the four intervening gaps are indexed by parents $j-4,\ldots,j-1$, and the complementary four by $j+1,\ldots,j+4$. Both counts must be two. Testing the $\binom95=126$ marked sets leaves these representatives up to rotation and reflection:

| parent indices | labeled sets | active order from cycle site 0 |
|---|---:|---|
| 0,1,2,5,6 | 9 | PLPLPOOLPLPLOO |
| 0,1,3,5,6 | 9 | PLPLOPOLPLPOLO |
| 0,1,3,5,7 | 9 | PLPOLPOLPLOPLO |

Here P is a parent, L a leaf, and O an unmarked cycle site. The script also checks the antipodal gap rule, common side mates and the six-edge path coverage directly. Its separate binary-angle test tries both apex letters on all fourteen sides. For each fixed unordered incident pair, (6)–(7) allow at most two $B_v$ values for a small-small pair and one for either pair involving a large side. The possible $B_v$ are $0,a,b',2a,a+b',2b'$; their only possible distinct-expression collision is $b'=2a$. In that case a small-small pair must have $B_v=0$, since its chord is at most $\ell(2a)=\ell(b')$, the rank-two length. Thus the integer tags $(2,3)$ and $(1,2)$ suffice to check equality patterns for the two cases, not to approximate actual angles. The all-one-letter case uses only the weak two-value check. Neither collision case leaves any word.

With Python 3.10 or later, standard library only, assertions enabled:

    python3 -B diagnostics.py > check.txt
    cmp check.txt diagnostics.txt

[BY]: https://arxiv.org/pdf/2509.00880v1
[AC]: https://hexagonmath.org/pdf/2610.00534v3
[fourteen]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Planar-Distance-Sets/eight-distances-at-most-twenty-2649/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Erdos-132-convex-lattice/nine-site-six-distance-core-closure-2533/theorem.md
[ten]: https://github.com/blakestone-x/math/blob/94b13d53eca54c136a0f197e276143a1298b4cc6/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md
[order]: https://github.com/blakestone-x/math/blob/cefa91ca22bcc99d377a10c66da571a0b06879d1/Planar-Distance-Sets/eight-distances-exact-nineteen-2659/theorem.md
