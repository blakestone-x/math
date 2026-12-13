# A strict square-root deficit at the simultaneous 9/7 optimum

For $n$ distinct points in the plane let $N,M$ count the unordered pairs at the second-largest distinct distance and the shortest distance, respectively. Let
$$
                    f(n)=\max\min(N,M)
$$
over all such configurations. The maximum exists for large $n$ since the possible pairs of counts form a nonempty finite set. Write $L_n=\sqrt{12n/7}$.

**Theorem.** For all sufficiently large $n$,
$$
      \frac97 n-\frac37 L_n-18
              \ \le\ f(n)\ \le\
      \frac97 n-\frac{L_n}{3500}+860.                                 \tag{1}
$$
In particular $9n/7-f(n)=\Theta(\sqrt n)$, with **positive** deficit. We do not determine its leading coefficient.

The lower bound is [1863](https://github.com/blakestone-x/math/blob/c74b291a60b9cd3e90e020938a0fe57f2635b8a3/Erdos-132-convex-lattice/simultaneous-shortest-second-longest-nine-sevenths-1863/theorem.md). The limiting ratio is from [1872](../joint-shortest-second-longest-multiplicities-1872/theorem.md); the question about this ratio is [Clemen, Dumitrescu and Liu, Problem 1.6](https://arxiv.org/pdf/2505.04283v5#page=3). Here the point is the direction and order of the finite-size correction. The proof uses [1954, local locking](../near-nine-sevenths-rare-rank-1954/locking.md). There is no restriction on the ratio of the top gap to the minimum separation.

## 1. The weighted estimate

We prove the following along **every** sequence with $\min(N,M)\ge 9n/7-o(n)$, for all sufficiently large terms. Normalize the second-largest distance to one, write $m$ for the shortest distance, $D$ for the diameter, and $p=D^2-1$. Use $A$ for the diameter endpoints, $B$ for the remaining unit endpoints, $H=A\cup B$, $U$ for all other sites. Write $a,b,h,u$ for their sizes, and $M_H,M_U,M_{HU}$ for the numbers of shortest edges internal to $H$, internal to $U$, and across, respectively. Define
$$
       F=3h-2N,\qquad Q=h+3u-M,\qquad J=3u-M_U.
$$
Then
$$
   Q\ge-2000,\qquad
   9n-4N-3M=2F+3Q\ \ge\ \frac{J}{500}-6004.                          \tag{2}
$$
A bound such as $Q\ge-O(\sqrt n)$ would be too weak. We will have to pay in particular for shortest edges between the highly constrained long-distance sites and arbitrary other sites, not assume these two parts are separated.

The hypotheses and [1954](../near-nine-sevenths-rare-rank-1954/theorem.md) give
$$
     a,b=3n/7+o(n),\qquad u=n/7+o(n),\qquad
     p=4m^2-m^4,\qquad nm\le4                                         \tag{3}
$$
eventually. From now on $m<10^{-4}$. We first bound the number of exceptional sites by a multiple of $F$ **without a square-root remainder**.

## 2. Regular chains with at most $241F$ exceptional sites

A double is a site of $B$ with exactly two unit neighbors, both in $A$. Write $v$ for their count. Use the cut-gap count $q$ and the active unit-pair count $e$ from [1872's leaf charge](../joint-shortest-second-longest-multiplicities-1872/leaf-charge.md): $q$ counts pairs of opposite active gaps supporting a unit pair wholly in $B$, and $e$ counts unit pairs wholly in $A$. That proof gives
$$
       a-v,\ b-v\ge2q,\qquad e\le a-2q,\qquad
                      N\le e+b+3q+v.
$$
For the last inequality, the $r_0$ cut endpoints account for at most $r_0+3q$ pairs meeting them; the other $b-r_0$ sites contribute $b-r_0+v$. Thus
$$
 F\ge(a-v)+(b-v)+2(a-e)-6q
    \ \ge\ (a-v)+(b-v)-2q .
$$
Consequently $F\ge2q$, $a-v,b-v\le F$, and $2(a-e)\le F+2q\le2F$.

We quantify the [clean-gap argument in 1954, §§1–2](../near-nine-sevenths-rare-rank-1954/locking.md). Order $A_i$ clockwise, modulo $a$. A gap $(i,i+1)$ carries a double if both sites are its unit neighbors. If $k$ nontrivial arcs appear on the intersection of the closed unit disks centered at the active sites, there are $v$ distinct double transitions among them and at most $a-k$ transitions skipping active centers. Here $v\le k\le a$ and $v\to\infty$. The cyclic order of arcs is that of the centers, as proved there. Hence at most
$$
                    a-v+(a-k)\ \le\ 2F
$$
active gaps lack a double. A gap carrying a double cannot have a common diameter mate, by the perpendicular-bisector comparison there ($p=o(m)$). In the lifted diameter order, the sum of the diameter degrees minus $a$ counts gaps with a common mate, as every column is consecutive and a given gap can use at most one common mate. This sum is therefore at most $2F$.

There are at most $2F$ active sites of diameter degree greater than one, of total degree at most $4F$. Thus at most $6F$ active sites are not in isolated matched pairs of mutual unique mates. Among active sites at most $2(a-e)\le2F$ have fewer than two active unit neighbors, since active unit degree is at most two by [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md). Delete these as well as their mates in the isolated matching, so in all at most $10F$ sites have been marked bad. No points are actually removed from the configuration.

At most $20F$ gaps meet a bad site. Every remaining gap is paired with its opposite gap by the unique-mate involution, with both pairs of endpoints having two active unit neighbors. Indeed consecutive mutual matches advance one index in the opposite list by the diameter ordering. Requiring both gaps to carry a double excludes at most $4F$ further gaps. We have at most $24F$ nonclean gaps.

**Every clean gap locks.** In the coordinates of [1954, §3](../near-nine-sevenths-rare-rank-1954/locking.md) write $s,t$ for the two opposite active edge lengths and
$$
        st=p,\quad m\le s,t\le p/m<4m,\quad
        h_0=\sqrt{1-(s-t)^2/4},\quad g(t)=\sqrt{1-t^2/4}.
$$
The double near the $s$-edge is at distance $z(s,t)$ from either of its ends, with
$$
                     z(s,t)^2=s^2/4+(g(t)-h_0)^2 .
$$
Thus $z(s,t),z(t,s)\ge m$. Holding $p$ fixed with $t=p/s$, we have $|dt/ds|\le4$ on $[m,p/m]$, $g(t)-h_0=O(m^2)$ and its derivative is $O(m)$ uniformly there. The derivative of $z(s,p/s)^2$ is $s/2+O(m^3)>0$. At $s=t=\sqrt p$ its value is $2-2\sqrt{1-p/4}=m^2$ by (3). Both bases must therefore be at least $\sqrt p$, so both equal $\sqrt p$.

Write $X_i$ for the double near the edge $A_iA_{i+1}$ at a clean gap $i$, i.e. the double supported by the opposite edge. These sites are distinct. On consecutive clean gaps the chain
$$
                \ldots,A_i,X_i,A_{i+1},X_{i+1},\ldots
$$
has all steps of length $m$. With a common center on each such run the radii alternate between $R=D/2$ and $r=(1-m^2)/2$, and rays advance by $\theta=\arctan\sqrt p$ per step, by [1954, §4](../near-nine-sevenths-rare-rank-1954/locking.md). No three consecutive sites are collinear: the midpoint of two neighboring outer sites has radius $R\cos\theta=1/2>r$; the midpoint of two neighboring inner sites has radius $r\cos\theta<R$.

Call $A_i,X_i$ regular when all gaps $i-2,\ldots,i+2$ are clean. At most $120F$ indices fail, so at most $240F+(b-a)\le241F$ sites in $H$ are not regular.

## 3. Bounded loss in a fixed physical grid

For each $W\in H$ choose a farthest site $P_W$, and put $\ell_W=|W-P_W|\in\{1,D\}$ and $\nu_W=(W-P_W)/\ell_W$. For any site $Y$,
$$
 \nu_W\cdot(Y-W)\le\frac{p-|Y-W|^2}{2\ell_W}.                         \tag{4}
$$
This follows by expanding $|Y-P_W|^2\le D^2$. In particular the cosine of any shortest ray from $W$ with $\nu_W$ is at most $1.5m$. Shortest rays are separated by angles of at least $\pi/3$. Thus shortest degree is at most six everywhere, and at most four on $H$ since there the rays fit in an arc of width $\pi+2\arcsin(1.5m)<4\pi/3$.

Tile by half-open squares of side $1/100$. A random translation cuts any shortest edge with probability at most $100\sqrt2\,m$. As $M\le3n$ and $nm\le4$, fix a translation cutting fewer than $1800$ such edges. Omit just those edges in the orientation argument.

In one tile any two of the chosen normals differ in norm by at most
$$
                 \sqrt2/100+D+2(D-1)<1.02<2\sin(0.55)
$$
by comparison of their sites and partners. They lie in an angular interval $[\alpha,\beta]$ of width at most $1.10$ radians: unwrap about one in $[-1.10,1.10]$, so the extreme difference is below $\pi$ and is itself at most $1.10$. Take the projection angle uniformly on
$$
                       [\beta-1.01,\ \alpha+1.01].
$$
This interval has length between $0.92$ and $2.02$. When there are no normals use any generic angle. Orient the retained edges toward increasing projection. Ties have probability zero and may be ignored. Each site has outdegree $d^+$ at most three because outgoing rays lie in an open semicircle.

At $W\in H$ write $\xi$ for the signed angular offset of the projection from $\nu_W$. We have $|\xi|\le1.01$. If $|\xi|\ge2m$ there is at most one outgoing edge: for $\xi>0$ the eligible directions relative to the normal lie in
$$
               [\pi/2-\arcsin(1.5m),\ \pi/2+\xi]
$$
of width $<\pi/3$, and the other sign is reflected. The probability of $|\xi|<2m$ is at most $4m/0.92<5m$, so $\mathbb E d^+\le1+10m$. Define the nonnegative slacks
$$
                 l_Y=3-\mathbb E d^+(Y)\quad(Y\in U),
                   \qquad L=\sum_{Y\in U}l_Y .
$$
Summing the expectations and restoring the cut edges gives
$$
              M\le h+3u-L+1840,\qquad M_H\le h+1840,                 \tag{5}
$$
since $10hm\le40$. In particular $L\le Q+2000$. This argument permits large angular variation within a tile; the near-tangent exceptional angles cost only $O(nm)$ in expectation.

## 4. A regular contact forces a local loss

Suppose a retained shortest edge joins a regular $W$ to $Y\in U$. We show that
$$
          l_Z\ge1/29\quad\text{for }Z=Y\text{ or some retained
                             shortest neighbor }Z\in U\text{ of }Y.    \tag{6}
$$
All angles below are in radians. Translate $W$ to the origin, scale lengths by $1/m$, and take the positive vertical axis to be $\nu_W$. Refer to the local chain from §2 as the wall, retaining the sites from $A_{i-2}$ through $A_{i+3}$ when $W=A_i$ or $X_i$. In these coordinates consecutive sites tend to consecutive integer points on the horizontal line, uniformly over the regular origins, with at least four on either side. Indeed $\theta\sim2m$, the two radii differ by $O(m^2)$ before rescaling and the normal is radial for an active site and differs from radial by $O(m)$ at a double. Only a fixed number of steps is used.

Every site off the wall within scaled distance three of $W$ has height at most $-0.86$. To see this, its height is at most $2m$ by (4), and there is a wall point at horizontal separation at most $1/2+o(1)$ and height $o(1)$. The unit minimum separation now gives the claim. Moreover all these off-wall sites belong to $U$. Otherwise at such a site $V\in H$ the normal $\nu_V$ differs from the vertical by at most $1.10$, by the same comparison as in §3, using $3m$ instead of the tile diagonal. Choose a wall point whose horizontal displacement from $V$ has the sign of the horizontal component of $\nu_V$ (either side if zero). This is possible since the wall extends beyond both abscissas $\pm3$. The scaled displacement has projection at least $(0.86-o(1))\cos(1.10)$ onto $\nu_V$, contradicting the upper bound $2m$ from (4).

An off-wall site within distance two of $W$ can meet at most two wall sites at unit scaled distance, and if two they are consecutive. Indeed all such targets are within distance three of $W$; their horizontal offsets from the off-wall site have absolute value at most $\sqrt{1-(0.86-o(1))^2}<0.52$. If there are two, the site is the lower equilateral apex on the intervening unit edge, of depth $\sqrt3/2+o(1)$.

Two distinct such lower apices cannot be at unit distance. For nonadjacent distinct base edges, their horizontal separation is at least $2-o(1)$, and the apex on a given base is unique on the lower side. For adjacent edges, unit distance of the apices would give angle $\pi/3$ at the shared wall vertex between the two apex rays. On the lower side the order is left base ray, left apex ray, right apex ray, right base ray, as follows already from the limiting horizontal chain. Since each outer angle in this list is also $\pi/3$ by equilateral contact, the three wall vertices would be collinear, excluded in §2.

It remains to force one of the losses in (6). Relative to $\nu_W$ the available projection interval in §3 starts at most at $0.09$ and ends at least at $-0.09$. Its length is at least $0.92$, so after horizontal reflection if needed it contains both
$$
                    [0.20,0.27],\qquad [0.36,0.43].
$$
The relative angle is still uniform on the available interval. Each indicated subinterval has probability at least $0.07/2.02>1/29$.

* At $Y$, of depth at most one, any step to an off-wall neighbor has upward component at most $0.14$. For tilts in the first interval at most one such step can be outgoing. Indeed $\arcsin(0.14)<0.20$ and $\arcsin(0.14)+0.27<\pi/3$, so the same outgoing-cone argument as in §3 applies.
* If there is no generic tilt there giving $Y$ three outgoing edges, $l_Y\ge1/29$. Otherwise $Y$ must have two wall contacts, and at such a tilt a retained outgoing edge to an off-wall neighbor $Z$. This $Z$ is within distance two of $W$, belongs to $U$, and is **not** a two-contact apex, by the preceding geometric argument. Its depth is at most $\sqrt3/2+o(1)+\sin(0.27)<1.15$, by positivity of the projection of the step from $Y$.
* At $Z$, any off-wall neighbor has height at most $-0.86$, so such a step has upward component at most $0.29$. For tilts in the second interval at most one of them is outgoing, as $\arcsin(0.29)<0.36$ and $\arcsin(0.29)+0.43<\pi/3$. With at most one wall contact we have $d^+(Z)\le2$ on this interval, so $l_Z\ge1/29$.

Here $Y,Z,W$ are in the same tile whenever $Z$ is used, since both edges were retained. The two tilts need not be realized in the same trial: the charge is to the **unconditional expectation** at a fixed site in that tile, chosen using the geometry before averaging.

## 5. Counting contacts and closing the gap

Charge each retained regular-to-$U$ edge to a single $Z$ from (6). There are at most seven possible $Y$ for a fixed $Z$, including itself, and at most six choices of $W$ per $Y$. There are at most $29L$ sites eligible to receive any charge. Adding the omitted edges and at most four edges per nonregular site of $H$ gives
$$
               M_{HU}\le 42\cdot29 L+1800+964F.
$$
Using (5),
$$
 \begin{aligned}
       J&=Q+(M_H-h)+M_{HU}\\
        &\le 964F +1219(Q+2000)+1640\\
        &\le 500\big(2F+3Q+6000\big)+1640 ,
 \end{aligned}
$$
since $F,Q+2000\ge0$. This proves (2).

By [Harborth's contact bound, stated as Theorem 1 here](https://arxiv.org/pdf/2209.09800v2#page=1), $J\ge\sqrt{12u-3}$. Indeed after division by $m$ the sites in $U$ are at pairwise distances at least one, and their unit edges form a plane drawing: a proper crossing would give sides of a convex quadrilateral with sum greater than or equal to four but diagonals totaling two, contrary to the strict triangle inequalities through the crossing. No vertex can lie inside a unit segment.

Take configurations realizing $f(n)$. They satisfy the near-optimal hypothesis by the lower bound in (1). Since $M\le n+2u+2000$ by (2), that lower bound gives
$$
          u\ge n/7-(3/14)L_n-1009,\qquad
                  \sqrt{12u-3}\ge L_n-2
$$
for large $n$, the latter by comparison of squares. Finally
$$
          7f(n)\le4N+3M\le9n-\frac{L_n-2}{500}+6004 ,
$$
giving (1). The proof concerns two specified multiplicities, not the full rare-distance conjecture [Erdős–Pach #132](https://www.erdosproblems.com/132).

Run **python3 -IB verify.py** and compare **replay.txt** for finite arithmetic and local geometric diagnostics. The asymptotic proof is analytic; the constants are intentionally not optimized. No priority is asserted.
