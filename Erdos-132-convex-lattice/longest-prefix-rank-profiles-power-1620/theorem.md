# Almost every distance in a growing longest prefix is rare

For a set $A$ of $n$ distinct points in the Euclidean plane call a positive distance **rare** if at most $n$ unordered pairs in $A$ realize it. Write $F_J$ for the graph of pairs at the $J$ largest distinct distances. Logarithms are natural.

**Theorem.** Suppose $A$ has at most $n/128$ rare distances. Uniformly as $J\to\infty$, if
$$
n\ge J^{27}(\log J)^{54},
\tag{1}
$$
then
$$
e(F_J)=o(Jn).
$$
Consequently all but $o(J)$ of those $J$ distances are rare. Without a hypothesis on the number of rare distances, every planar $n$-point set has
$$
\Omega\left(\frac{n^{1/27}}{(\log n)^2}\right)
$$
rare distances.

**Scope.** This is an asymptotic argument with unspecified constants. It does not give an explicit threshold for two distances, prove the conjecture for every size, or give a formal verification or priority claim. The hypothesis on total rarity in the prefix assertion matters: a large regular polygon has many rare distances and can have order $Jn$ edges in the prefix.

The [Lean development of Dwij Mehta](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean) establishes divergence and supplies the original sparse-anchor and long-arc methods. See also [Cinna Davis's power estimate](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). Here we use [normalized frames and the circle estimate of batch 1596](../effective-normalized-frames-and-ring-energy-1596/theorem.md) and the [direction bins, protection and rigidity estimates of batch 1603](../effective-six-longest-two-layers-1603/theorem.md). We replace cross-arc order counting by shallow common neighborhoods and by packing nearby *distance-rank profiles*. A second anchor handles the flexible perpendicular-line case of bipartite rigidity. No shortest-distance hypothesis is needed.

## 1. Geometric setup

Suppose to the contrary that $e(F_J)\ge\eta Jn$ along a sequence satisfying (1), for some fixed $0<\eta<1$. Write $L=\log J$, $M=\log L$ and take $J$ sufficiently large throughout. The implicit constants below may depend on $\eta$, not on the point set. The list $\Lambda$ of the $J$ largest distances exists: $t$ positive distances allow at most $2t^2+2$ sites by intersecting circles about two sites. Its smallest length $d_*$ is at least half the diameter $D$. Otherwise the $2J$ circles with these radii about the diameter endpoints cover the set by the triangle inequality, contrary to [batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md) at $Q=2J$. In that lemma take $K=\lfloor n/128\rfloor$.

Use [batch 1603, layers §1](../effective-six-longest-two-layers-1603/layers.md). The endpoints of every edge of $F_J$ lie in the first $J$ layers obtained by peeling extreme vertices. Assign the vertices there to 36 bins by strictly inward supporting normals, and declare the first and last $J$ vertices of every layer-bin arc boundary. Let $G$ be all edges of $F_J$ between interior sites. They join opposite bins. In the frame of a source bin, with upward axis its inward bin center, the vector from a source to any neighbor in $G$ has positive vertical component and horizontal component of absolute value less than $1/10$ times the vertical one.

Let $H$ be $G$ less the edges marked by choosing one longest incident edge of $F_J$ at each nonisolated vertex. By the protected degree and boundary estimates of that same lemma,
$$
e(H)\ge e(F_J)-n-576J^4,\qquad
\Delta(H)\le2J^2,\qquad e(G)\le e(H)+n .
\tag{2}
$$
In particular $e(H)\ge\eta Jn/2$ eventually. We count degrees in $H$ for lower bounds and use neighborhoods in $G$ to find common long neighbors.

Treat each bin in its own frame, taking **all its layers together**. Split its interior sites into a bounded number of strips by horizontal coordinate, each of width at most $D/20$. For one such strip let $Y_0$ be all opposite interior sites having a $G$-edge to some member of the strip, and write $m_0=|Y_0|$. For $y\in Y_0$, over the entire strip define the curve
$$
f_y(u)=y_2-\sqrt{d_*^2-(u-y_1)^2}.
$$
Indeed $|u-y_1|\le D/20+D/10<d_*$. At a site $x$ of the strip,
$$
xy\in G\quad\Longleftrightarrow\quad x_2\le f_y(x_1).
\tag{3}
$$
The forward implication uses the positive vertical component; the reverse follows by distance. Thus if $d_G(x)\ge d$, any $d$ highest curves at $x_1$ give neighbors of $x$. Two curves cross at most once since the function $-\sqrt{d_*^2-u^2}$ has strictly increasing derivative; equal horizontal centers give parallel translates.

## 2. Many sites in large common-neighbor blocks

We use the [shallow-interval lemma](profiles.md#1-common-curves-intervals) with fixed $\rho=1/100$. For $d$ sufficiently large, $d\le m_0$, the strip splits into $O(m_0/d)$ consecutive intervals of horizontal coordinate. On each interval a fixed set of at least $(1-3\rho)d$ curves belongs to the highest $d$ throughout, with ties consistently resolved. In particular **all** sites of degree at least $d$ there have these common neighbors.

By [Mathialagan, *On Bipartite Distinct Distances in the Plane*, Theorems 1.3–1.4](https://arxiv.org/pdf/1912.01883#page=2) ([published version](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v28i4p33)), if $U,V$ each have at least two points and all their cross distances lie in $\Lambda$, then
$$
|U|\,|V|=O(J^2 L^2).
\tag{4}
$$
In fact each size is at most $2J^2$ by two fixed centers on the other side. For $2\le a=\min(|U|,|V|)\le b=\max(|U|,|V|)$ the cited theorems give at least a constant times $\sqrt{ab}/\log(2b)$ distances, with the logarithm unnecessary for $a\le b^{1/3}$. This proves (4).

Consequently an interval contains $O(1+J^2 L^2/d)$ sites of $G$-degree at least $d$, the additive one allowing a singleton. In all strips together the total $H$-degrees contributed by sites with $d\le d_G<2d$ are at most
$$
O\left(\frac nd\left(1+\frac{J^2L^2}{d}\right)\min(2d,2J^2)\right).
$$
We used $\sum m_0=O(n)$ since there are boundedly many strips. Summing over dyadic $d$ starting at $d=\lceil BJL^2\rceil$ gives
$$
O(nL+nJ/B).
\tag{5}
$$
The singleton term costs $O(n)$ per scale up to $J^2$, then decays geometrically by (2); the other term decays geometrically from the start. The implied constant here does not depend on $B\ge1$.

Choose $B$ sufficiently large and $\alpha>0$ sufficiently small in terms of $\eta$. By (2), (5) and the trivial bound $\alpha Jn+n$ for the low degrees, the sites with
$$
\lceil\alpha J\rceil\le d_G(x)<\lceil BJL^2\rceil
$$
contribute at least a fixed positive multiple of $Jn$ in $H$-degrees. Divide them into $O(M)$ dyadic degree classes $[d,2d)$, truncating the last at the upper cutoff. In each class and strip partition by the preceding shallow intervals at $d$. Call the class members in one interval a **block** $X$ and the corresponding common neighbors $Y$. Discard blocks of size less than $\beta J/M$. This costs at most
$$
O(M)\cdot O(n/d)\cdot(\beta J/M)\cdot 2d=O(\beta Jn)
$$
in total, so choose $\beta>0$ sufficiently small. By pigeonholing a strip and a degree class, we obtain a family of retained blocks in disjoint horizontal intervals with
$$
\sum_X |X|\gg \frac{n}{L^2 M},\qquad
\beta J/M\le |X|\ll JL^2,\qquad |Y|\gg J.
\tag{6}
$$
Indeed each site contributes at most $\lceil BJL^2\rceil$ degrees, and the upper block size follows from (4). The family lies in one bin, though it may use $J$ layers.

## 3. Producing sparse anchors

Apply the [rank-profile packing and anchor catalogue](profiles.md#2-packing-distance-rank-profiles) to each block separately. We obtain disjoint triples covering at least a fixed fraction of each $X$. In each triple name a vertically lowest site $p$ as owner, and the other sites $u,v$, with $|p-u|\ge|p-v|$. Set $s_p=|p-u|$. The catalogues for **all** blocks together have the following bounds:

* In the ordinary case $s_p$ belongs to a list of at most $O(J^3M^3)$ lengths.
* In the exceptional case $p,u,v$ are collinear, and for some line perpendicular to their line the pair
$$
\big(|u-y|^2-|p-y|^2,\ |v-y|^2-|p-y|^2\big)
$$
is constant on that perpendicular line and belongs to a list of at most $O(JM)$ pairs. Here $y$ is any point on that line.

Let $P$ be the owners, $m=|P|$, so $m\gg n/(L^2 M)$. We check the radial sparsity needed for [the layered frame argument](frames.md). Call an ordered pair $(p,z)$ of owners usable if
$$
|z_2-p_2|\le |z_1-p_1|/10.
$$
At most $4J^2m$ ordered pairs are unusable. In an unusable unordered pair the lower point is strictly farther from **every** common neighbor of the higher point's block than the higher point is. Indeed the vector down from the higher point has negative dot product with each upward neighbor vector by the bin slope bound. Thus the lower site is itself a long neighbor of every such target. Two fixed distinct targets allow at most $2J^2$ lower sites by circle intersection.

We claim that for every $s>0$ each disk of radius $s$ contains $O(JL^2)$ owners $z$ with $s_z\ge s$. For blocks of horizontal span at least $s/2$, only boundedly many meet the horizontal projection of the disk: the disjoint spans can extend beyond its ends at most twice and the contained spans have total length at most $2s$. Each block has size $O(JL^2)$ by (6). For narrower blocks, cover the disk by boundedly many sets of diameter at most $s/4$. If one such set contains an eligible narrow-block owner $z$, its partner $u$ is at least $\sqrt3s/2$ above $z$, because the owner was chosen lowest. Every site in the small set is then strictly below $u$ by more than one tenth its horizontal displacement from $u$. As before all these sites are long neighbors of every member of the partner's common set $Y$. Hence (4) and $|Y|\gg J$ give the desired bound, allowing a singleton.

Now fix an owner $p$ and a half-open interval of distances of length $s=s_p$. Consider usable partners $z$ in it with $s_z\ge s$, on one horizontal side of $p$. Choose a highest such $z_*$ if nonempty. For every other $z$ on that side,
$$
|z_1-z_{*1}|\le 2s+\tfrac1{10}|z_2-z_{*2}|.
\tag{7}
$$
Indeed subtract the squared distances to $p$ and divide by $|z_1-p_1|+|z_{*1}-p_1|$; each distance is at most twice its horizontal component and each vertical component at most one tenth its horizontal component. If $z_{*2}-z_2\ge s$, (7) puts $z$ strictly below $z_*$ by more than one tenth of the horizontal displacement. All these sites are therefore covered by (4) using the common targets of $z_*$. The remaining sites fit in a disk of radius $4s$, covered by a bounded number of disks of radius $s$. Counting both sides and $p$ itself, the interval contains only $O(JL^2)$ usable eligible partners.

## 4. Contradiction and consequence

The [layered frame argument](frames.md) applies with
$$
q=O(L^2 M),\quad b=O(JL^2),\quad
R_1=O(J^3M^3),\quad R_2=O(JM).
$$
Here $m\ge n/q$, $b$ bounds the last interval count, and $R_1,R_2$ bound the two catalogue sizes, taking all parameters at least one. Its support ratio and circle parameter satisfy
$$
T=O(R_1 b q^2+R_2 b^2 q^3)=O(J^4 L^6 M^5),\qquad
Q=32q\sqrt J\,T=O(J^{9/2}L^8 M^6).
$$
Indeed the second term for $T$ is $O(J^3L^{10}M^4)$, smaller than the displayed bound eventually. By (1) we have $m\ge2^{26}J^2 T^4$ and $n\ge2^{96}Q^6$ eventually: the latter right side is $O(J^{27}L^{48} M^{36})=o(J^{27}L^{54})$. The frame argument forces at least $n/Q$ owners on one circle, contrary to batch 1596. This proves the theorem.

Each nonrare length in $\Lambda$ contributes more than $n$ edges, yielding the prefix assertion. For the unconditional consequence take $J=\lfloor n^{1/27}/(\log n)^2\rfloor$. Then (1) holds. Either there are more than $n/128$ rare lengths already, or the prefix alone gives $(1-o(1))J$ of them.

**Reproduction.** Run `python3 verify.py` for finite diagnostics of the discrete and algebraic steps and exponent checks. These checks do not verify the geometric proof or the cited theorems.
