# Local locking at the unrestricted 9/7 optimum

Use $n$ distinct planar sites, with second-largest distance one, diameter $D$, minimum separation $m$, multiplicities $N,M$ of one and $m$, and
$$
    p=D^2-1,\qquad \tau=p/m,\qquad
    \Delta=\sqrt n+(9n/7-\min(N,M))_+.
$$
Assume $n\to\infty$ and $\Delta=o(n)$. There is **no** relative-gap assumption here. Use $A$ for the diameter endpoints, $B$ for the remaining unit endpoints, $H=A\cup B$, $a=|A|$, $b=|B|$. A mate of an active site in $A$ is a diameter neighbor. A double is a site in $B$ having exactly two unit neighbors, both in $A$.

**Locking theorem.** Eventually the exact identity
$$
                        p=4m^2-m^4                                   \tag{1}
$$
holds, and
$$
              nm\le 7\pi/6+O(\Delta/n),\qquad
              n\tau\le14\pi/3+O(\Delta/n).                            \tag{2}
$$
Both constants are best possible. All but $O(\Delta)$ active edges in cyclic order have length $\sqrt p$ and come in opposite pairs spanning rectangles with diagonal $D$. The two opposed doubles at each such rectangle are exactly as described in §4 below. This is a local conclusion, not global concentricity.

## 1. Long sites and active transitions

By [1877](https://github.com/blakestone-x/math/blob/bc78eb21a05bb9eff8492a6ff9f4d4da98491a01/Erdos-132-convex-lattice/joint-multiplicity-extremal-stability-1877/theorem.md) and [1890](https://github.com/blakestone-x/math/blob/1b23028adee59e51b0cde370a61e657311f08d65/Erdos-132-convex-lattice/joint-nine-sevenths-optimizer-rate-1890/theorem.md),
$$
          N,M=9n/7+O(\Delta),\quad a,b=3n/7+O(\Delta),
          \quad\tau=O(1/n),\quad b-v=O(\Delta),                       \tag{3}
$$
where $v$ counts doubles. Every active site is strictly exposed by its mate's diameter disk. The perimeter of the active polygon is at most $\pi D$ by integrating projection widths, and at least $am$, so $m\le\pi D/a$ and $D^2-1=O(D/n^2)$. Hence $D\to1$, $m=O(1/n)$ and $p=O(m/n)$.

Apply the [packing lemma](packing.md). Every site in $H$ has eccentricity squared at least $D^2-p=D^2-o(m)$, and $M=3n-2|H|+O(\Delta)$. Thus
$$
    |T\setminus H|=O(\Delta),\qquad
    \text{all but }O(\Delta)\text{ doubles have a shortest neighbor in }H.
                                                                         \tag{4}
$$
We can require this neighbor to be active or another double: each nondouble of $B$ has at most six shortest neighbors, so the added loss is $O(\Delta)$.

Index the active vertices $A_i$ in clockwise cyclic order, modulo $a$. In
$$
                  K=\bigcap_{i=1}^a \overline B(A_i,1)
$$
every double is a boundary transition between two nontrivial circular arcs. Indeed $K$ contains $B$ and has interior by taking the midpoint of two distinct points of $B$. On a fixed circle any other disk cuts out an arc shorter than a semicircle, so the common part is connected or empty. At a double just two constraints are tight, and they meet transversely since their centers are distinct and at most $D<2$ apart, giving the two arcs. Each nontrivial arc occurs only once around the boundary, and the finitely many singleton contributions do not add arcs. Thus the number $k$ of nontrivial arcs satisfies $a\ge k\ge v$.

Their centers occur in the cyclic order of $A$. In fact at a point $X$ of an arc with center $A_i$, the direction $A_i-X$ strictly exposes $A_i$ among the centers, since
$$
               2(X-A_i)\cdot(A_j-A_i)\ge |A_j-A_i|^2
$$
for every $j$. These exposing normals are the negatives of the outer normals of the arcs and therefore have the same cyclic order; the exposing directions of a convex polygon run in vertex order. Consequently only $a-k=O(\Delta)$ or fewer successive arc pairs can skip any active center. Since $k\to\infty$, each successive arc pair occurs at just one transition. Thus all but $O(\Delta)$ active gaps $(i,i+1)$ carry a double at unit distance from both ends. Doubles in distinct such gaps are distinct.

An active gap carrying a double cannot have a common mate $P$. For centers at separation $s\le D$, a double and $P$ would lie on their perpendicular bisector at respective distances $\sqrt{1-s^2/4}$ and $\sqrt{D^2-s^2/4}$ from the midpoint. Opposite sides give separation greater than one for large $n$, impossible at a site of $B$. The same side gives separation $p$ divided by the sum of the two square roots, strictly less than $m$ since $p=o(m)$. Both are impossible.

## 2. Almost all gaps have an opposite gap

Recall the elementary diameter ordering from [1872's leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md). List the oriented diameter labels $(i,j)$ with $i<j<i+a$ and all translates by $(a,a)$, in lexicographic order. Both coordinates are nondecreasing, as nested diameters would contradict the strict diagonal-sum inequality for a convex quadrilateral. Both coordinates take every integer, so each step is $(1,0),(0,1)$ or $(1,1)$. Every column consists of consecutive rows. Each $(1,0)$ step gives two consecutive active vertices with a common mate; each active gap contributes at most one such step per period. By §1 there are only $O(\Delta)$ of them. Hence the sum of diameter degrees minus $a$ is $O(\Delta)$, by summing column lengths minus one. In particular the vertices of degree different from one have both count and total degree $O(\Delta)$.

There are at least $a-O(\Delta)$ unit pairs within $A$. Indeed a site of $B$ has at most two active unit neighbors by the [same leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md), and the unit pairs within $B$ are diameter pairs on at most $b-v$ endpoints, so number at most $b-v$ by the planar diameter bound. Now use (3). At every active site there are at most two active unit neighbors, by the [visible-site theorem 1899](../exposed-targets-pinned-distance-degree-1899/theorem.md), since every active site is visible at diameter scale. Thus only $O(\Delta)$ active sites lack two active unit neighbors. If $A_i$ has a unique mate $A_j$ and two active unit neighbors, the latter are precisely $A_{j-1},A_{j+1}$. In fact angular order from a strict polygon vertex is polygon order; on each side of the mate ray all rays to active vertices are acute relative to it and distances strictly decrease after the first subdiameter active target by 1899. The largest subdiameter distance is one.

Call a gap $(i,i+1)$ clean if its two endpoints have unique mates $A_j,A_{j+1}$, respectively, whose unique mates are the original endpoints, all four have two active unit neighbors, and both gaps $(i,i+1),(j,j+1)$ carry doubles as in §1. All but $O(\Delta)$ gaps are clean. To see this, remove the exceptional vertices just counted and their mates, still $O(\Delta)$ by the degree sum bound. Consecutive remaining labels have consecutive mates by the ordered diameter list: the second label cannot stay unchanged since both mates have degree one. Thus the opposite-gap map on such mutually matched endpoints is an involution wherever both gaps qualify, and requiring both doubles costs at most twice the number of missing double gaps. The four labels are distinct: if adjacent endpoints were mated to each other, their mate labels in the lift would advance by $a-1$, not one. The clean definition is symmetric under passage to the opposite gap.

## 3. A short neighbor of a double

For a clean gap take coordinates
$$
      A_i=(-s/2,h),\quad A_{i+1}=(s/2,h),\qquad
      A_j=(t/2,0),\quad A_{j+1}=(-t/2,0).
$$
Indeed the two diagonals have length $D$, the other two cross distances are one by §2. Subtraction of their squares forces the respective horizontal coordinates $p/(2s)$ and $-p/(2s)$ on the opposite side. The two vertical distances to the upper line are equal and have the same sign by convexity. Thus
$$
             st=p,\qquad h=\sqrt{1-(s-t)^2/4},\qquad
             m\le s,t\le p/m=O(1/n).                                 \tag{5}
$$
Write $g(t)=\sqrt{1-t^2/4}$. Let $X_i$ denote the double supported by $A_j,A_{j+1}$, so it lies near the original gap: $X_i=(0,g(t))$, not the other intersection, since it is within one of $A_i$. Its distance to either upper endpoint is
$$
      z(s,t)=\sqrt{s^2/4+(g(t)-h)^2}
                       =\frac{s}{2}(1+O(n^{-2})).                     \tag{6}
$$
Here $|g(t)-h|=|s^2-2st|/[4(g(t)+h)]=O(s/n)$, even for very small $s$. In particular $s,t\ge(2-O(n^{-2}))m$ by applying (6) to both gaps.

We prove that $z(s,t)=m$ for all but $O(\Delta)$ clean gaps. Require the preceding and following gaps also clean, and $X_i$ to have a shortest neighbor $Y$ either active or a double. These conditions cost only $O(\Delta)$ more gaps by (4) and injectivity of $i\mapsto X_i$ on clean gaps.

Any such $Y$ has an exposing normal with positive vertical component in its layer: choose an active diameter mate $P$ if $Y$ is active or one of its two active unit neighbors $P$ otherwise. Indeed $|Y-P|\ge1$, $|X_i-A_j|=1$ and
$$
       |(Y-P)-(X_i-A_j)|\le m+D.
$$
Thus the dot product of the two vectors is at least $1-(m+D)^2/2$ and $X_i-A_j=(0,1)+O(1/n)$. Hence $Y$ is on the upper graph of the active polygon in the first case, and of $K$ in the second.

If $Y$ is active, it cannot project strictly inside $(-s/2,s/2)$: the upper boundary there is the edge $A_i A_{i+1}$. Thus $s/2\le|Y_x|\le m$, forcing $s/2=m(1+O(n^{-2}))$. Its vertical distance from $X_i$ is then $O(m/n)$, as is $|g(t)-h|$ since $s\le2m$. It is within $O(m/n)$ of one upper endpoint, hence equals that endpoint by separation. This gives $z(s,t)=m$.

If $Y$ is a double, consider $X_{i-1},X_i,X_{i+1}$. These are successive double transitions on the upper boundary of $K$. To detail the geometry, the neighboring clean gaps have the same form (5), with their upper normals differing from the displayed vertical by $O(1/n)$: each shares a diameter with the central gap, and the normalized diagonal toward that side differs from the upper normal by $O((s+t)/D)$. Clockwise edge directions are the corresponding consistently rotated tangents. The other two doubles have positive vertical supporting normals, and their horizontal offsets on the left and right of $X_i$ have magnitudes
$$
           \frac{s+s'}2\,(1+O(1/n))
$$
with $s'$ the respective neighboring upper side length. This follows by taking the two base midpoints and using the $O(s/n),O(s'/n)$ errors of (6). In particular each magnitude exceeds $m$. The doubles at consecutive clean gaps share the arc centered at their common opposite endpoint. They are its two ends by the transition description, so there is no other double between them. Equivalently, in this left-to-right triple the upper boundary path from the left one to the middle one excludes the right one and hence must be their shared arc; likewise on the other side. A different double $Y$ with $|Y-X_i|=m$ on the upper graph is therefore impossible.

## 4. Equal bases and the exact identity

Use the preceding conclusion at both a clean gap and its opposite. This still costs only $O(\Delta)$ gaps by the involution. Then $z(s,t)=z(t,s)=m$. But
$$
               z(s,t)^2-z(t,s)^2
                  =\frac{s^2-t^2}{2}
                       \left(1-\frac{h}{g(s)+g(t)}\right).
$$
The parenthesis tends uniformly to $1/2$, so $s=t=\sqrt p$. Thus the four sites form a rectangle of height one. In particular (6) gives
$$
              m^2=2-2\sqrt{1-p/4},
$$
equivalent to (1) for these small parameters. This identity holds globally as soon as there is a single such rectangle; we have all but $O(\Delta)$ gaps of this type. Call them locked gaps, keeping both members of each opposite pair. Their common parameters are
$$
      \theta=\arctan\sqrt p,\quad R=D/2=1/(2\cos\theta),\quad
      r=\sqrt{1-p/4}-1/2=(1-m^2)/2 .
$$
In coordinates about the rectangle center, the top two active vertices have radius $R$ and angles at offsets $\pm\theta$ from the top ray, their mates are antipodal, and the two doubles lie on that ray and its antipode at radius $r$. Adjacent locked gaps share their center because it is the midpoint of the shared diameter. In particular on any run of locked gaps the active rays advance by a fixed signed $2\theta$, and the double rays bisect them; the sign follows clockwise order since each clockwise side has its center on the inner side.

Finally $(a-O(\Delta))\sqrt p\le\pi D$ by perimeter. Since $\sqrt p=2m(1+O(m^2))$ and $a=3n/7+O(\Delta)$ this gives (2). The [even rings with a triangular patch, 1863](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md) have $k\sim3n/7$ outer sites, $\theta=\pi/k$, $p=\tan^2\theta$ and $m\sim\theta/2$. They give equality in both limiting constants.
