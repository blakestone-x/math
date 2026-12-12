# Common-neighbor blocks of long edges

This note proves the geometric and sparsity inputs for the [prefix theorem](theorem.md), using its notation. The letter $D=e(H)/n$ is reserved for edge density; write $\mathscr D$ for the diameter.

## 1. Facing strips

Let $\Lambda$ be the list of the $J$ largest distances. Its smallest length $d_*$ is at least half the diameter $\mathscr D$. Otherwise the $2J$ circles with these radii about the diameter endpoints cover the set by the triangle inequality, contrary to [batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md) at $Q=2J$. In that lemma take $K=\lfloor n/128\rfloor$.

Use [batch 1603, layers §1](../effective-six-longest-two-layers-1603/layers.md). The endpoints of every edge of $F_J$ lie in the first $J$ layers obtained by peeling extreme vertices. Assign the vertices there to 36 bins by strictly inward supporting normals, and declare the first and last $J$ vertices of every layer-bin arc boundary. Let $G$ be all edges of $F_J$ between interior sites. They join opposite bins. In the frame of a source bin, with upward axis its inward bin center, the vector from a source to any neighbor in $G$ has positive vertical component and horizontal component of absolute value less than $1/10$ times the vertical one.

Let $H$ be $G$ less the edges marked by choosing one longest incident edge of $F_J$ at each nonisolated vertex. By the protected degree and boundary estimates of that same lemma,
$$
e(H)\ge e(F_J)-n-576J^4,\qquad
\Delta(H)\le2J^2,\qquad e(G)\le e(H)+n .
\tag{B1}
$$
We count degrees in $H$ for lower bounds and use neighborhoods in $G$ to find common long neighbors.

Treat each bin in its own frame, taking **all its layers together**. Split its interior sites into a bounded number of strips by horizontal coordinate, each of width at most $\mathscr D/20$. For one such strip let $Y_0$ be all opposite interior sites having a $G$-edge to some member of the strip, and write $m_0=|Y_0|$. For $y\in Y_0$, over the entire strip define the curve
$$
f_y(u)=y_2-\sqrt{d_*^2-(u-y_1)^2}.
$$
Indeed $|u-y_1|\le \mathscr D/20+\mathscr D/10<d_*$. At a site $x$ of the strip,
$$
xy\in G\quad\Longleftrightarrow\quad x_2\le f_y(x_1).
\tag{B2}
$$
The forward implication uses the positive vertical component; the reverse follows by distance. Thus if $d_G(x)\ge d$, any $d$ highest curves at $x_1$ give neighbors of $x$. Two curves cross at most once since the function $-\sqrt{d_*^2-u^2}$ has strictly increasing derivative; equal horizontal centers give parallel translates.

## 2. Common curves on an interval

Suppose $m_0$ curves on one interval are graphs of functions, each two having at most one crossing, with any ties at an isolated meeting resolved consistently with the order just after it. In our use they are translated lower semicircles restricted away from their vertical tangencies, and distinct curves either never meet or cross transversally once. Fix $0<\rho<1/10$ and let $d\le m_0$ be large in terms of $\rho$. There is a partition into $O_\rho(m_0/d)$ consecutive intervals, each having at least $(1-3\rho)d$ fixed curves among the highest $d$ at every position.

Here is the proof, including the shallow-level estimate by [Clarkson–Shor sampling](https://page.math.tu-berlin.de/~felsner/Lehre/SemProbMeth/10e-clarkson-shor.pdf). Sweep through the orders, expanding each multiple crossing to a shortest sequence of adjacent swaps reversing the tied block. No pair swaps twice. Use the order after the entire block for a query at the tied coordinate. If several disjoint blocks cross at once process them in any fixed order. This is a finite sequence of permutations, and it suffices to group consecutive states of that sequence; only actual query states will be used.

There are $O(m_0d)$ swaps with fewer than $d$ entries strictly higher than the swapped pair. Choose each curve independently with probability $1/d$. Each such swap changes the highest chosen curve with probability at least $d^{-2}(1-1/d)^d\ge1/(4d^2)$: it suffices to choose both swapped curves and none above. A highest chosen curve once displaced can never return, because the displacing curve remains above it. The expected number of changes is at most $m_0/d$, proving the estimate.

Put $a=\lfloor\rho d\rfloor$. At the start of a group mark the highest $d-a$. End the group just before the $a$-th distinct marked curve has ever left the top $d$, and start anew at that state. Until then at least $d-2a$ of the marks are common throughout. For each of the $a$ first exits, at least $a$ downward swaps involving that curve occurred before or at its first exit, all with fewer than $d$ entries above the pair. A downward swap is charged to only one curve. Each restart therefore spends at least $a^2$ of the counted swaps on disjoint portions of the sweep, giving the claimed interval count. Removing states not used for queries can only reduce the number of groups. Sites with the same horizontal coordinate receive the same assignment.

## 3. A hereditary estimate and choice of scale

By [Mathialagan, *On Bipartite Distinct Distances in the Plane*, Theorems 1.3–1.4](https://arxiv.org/pdf/1912.01883#page=2) ([published version](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v28i4p33)), if $U,V$ each have at least two points and all their cross distances lie in $\Lambda$, then
$$
|U|\,|V|=O(J^2 L^2).
\tag{B3}
$$
In fact each size is at most $2J^2$ by two fixed centers on the other side. For $2\le a=\min(|U|,|V|)\le b=\max(|U|,|V|)$ the cited theorems give at least a constant times $\sqrt{ab}/\log(2b)$ distances, with the logarithm unnecessary for $a\le b^{1/3}$. This proves (B3).

Fix $\rho=1/100$ in §2. For any subset $S$ of the interior sites,
$$
e(H[S])\ll |S| J L.
\tag{B4}
$$
To see this, restrict both sides of the strip construction to $S$, using degrees of $G[S]$ to select the curves. At scale $d\ge\lceil JL\rceil$ consider sites with $d\le d_{G[S]}<2d$. A strip with $m_0<d$ has none. Otherwise §2 gives $O(m_0/d)$ intervals, each with a common set of at least $(1-3\rho)d$ neighbors of every such site in it. Thus by (B3) each interval contains $O(1+J^2 L^2/d)$ such sites, the additive one allowing a singleton. By the protected degree bound the total $H[S]$-degrees from this scale are
$$
O\left(\frac{|S|}{d}\left(1+\frac{J^2L^2}{d}\right)\min(2d,2J^2)\right),
$$
where $\sum m_0=O(|S|)$ over the bounded number of strips. Sum over dyadic $d$ starting at $\lceil JL\rceil$. The singleton term costs $O(|S|)$ per scale up to $J^2$, then decays geometrically. The other term decays geometrically from $O(|S|JL)$. Smaller degrees trivially cost $O(|S|JL)$. This proves (B4) for large $J$; bounded $J$ follows from (B1).

Now work in the contradiction sequence of the prefix proof. Take $U=\{x:d_G(x)\ge BJL\}$ for a large absolute constant $B$. Since $D/L\to\infty$, we have $e(G)\le2e(H)$ eventually by (B1), and $|U|\le4e(H)/(BJL)$. By (B4), choosing $B$ sufficiently large gives $e(H[U])\le e(H)/4$. Sites with $d_G<D/8$ account for at most $Dn/8$ edges of $H$. Consequently the sites with $D/8\le d_G<BJL$ contribute at least $Dn/2$ in $H$-degrees.

Split the latter sites into degree classes $[d,2d)$ starting at $d=\lceil D/8\rceil$ and doubling, truncating the last class at $BJL$. For each class and strip apply §2 using all its candidate targets $Y_0$. The class members in one interval form a block $X$ with at least $(1-3\rho)d$ common neighbors $Y$. Discard blocks of size less than three. In each scale this costs $O(n/d)\cdot 2\cdot 2d=O(n)$ in $H$-degrees, hence in total $O(n L)=o(nD)$. Since the sum of $\sqrt{d/(JL)}$ over the selected dyadic scales is bounded in terms of $B$, some scale $d$ and one strip have retained blocks with total $H$-degrees at least a constant times $nD\sqrt{d/(JL)}$. In this strip and scale the disjoint horizontal intervals give
$$
\sum_X |X|\gg \frac{nD}{\sqrt{dJL}},\qquad
3\le |X|\ll (JL)^2/d,\qquad |Y|\gg d.
\tag{B5}
$$
Indeed each site contributes at most $2d$ and the upper block size follows from (B3).

## 4. Radial sparsity

Split each retained block arbitrarily into disjoint triples, leaving at most two sites over. In each triple choose a vertically lowest site $p$ as owner, and the two others as partners $u,v$ ordered so that $s_p=|p-u|\ge|p-v|$. Let $P$ be the owners. Since $\lfloor h/3\rfloor\ge h/5$ for $h\ge3$, (B5) gives the asserted lower bound for $m=|P|$ in (3) of the prefix proof.

Call an ordered pair $(p,z)$ of owners usable if
$$
|z_2-p_2|\le |z_1-p_1|/10.
$$
At most $4J^2m$ ordered pairs are unusable. In an unusable unordered pair the lower point is strictly farther from **every** common neighbor of the higher point's block than the higher point is. Indeed the vector down from the higher point has negative dot product with each upward neighbor vector by the bin slope bound. Thus the lower site is itself a long neighbor of every such target. Two fixed distinct targets allow at most $2J^2$ lower sites by circle intersection.

We claim that for every $s>0$ each disk of radius $s$ contains $O((JL)^2/d)$ owners $z$ with $s_z\ge s$. For blocks of horizontal span at least $s/2$, only boundedly many meet the horizontal projection of the disk: the disjoint spans can extend beyond its ends at most twice and the contained spans have total length at most $2s$. Each block has size $O((JL)^2/d)$ by (B5). For narrower blocks, cover the disk by boundedly many sets of diameter at most $s/4$. If one such set contains an eligible narrow-block owner $z$, its partner $u$ is at least $\sqrt3s/2$ above $z$, because the owner was chosen lowest. Every site in the small set is then strictly below $u$ by more than one tenth its horizontal displacement from $u$. As before all these sites are long neighbors of every member of the partner's common set $Y$. Hence (B3) and $|Y|\gg d$ give the desired bound, allowing a singleton.

Now fix an owner $p$ and a half-open interval of distances of length $s=s_p$. Consider usable partners $z$ in it with $s_z\ge s$, on one horizontal side of $p$. Choose a highest such $z_*$ if nonempty. For every other $z$ on that side,
$$
|z_1-z_{*1}|\le 2s+\tfrac1{10}|z_2-z_{*2}|.
\tag{B6}
$$
Indeed subtract the squared distances to $p$ and divide by $|z_1-p_1|+|z_{*1}-p_1|$; each distance is at most twice its horizontal component and each vertical component at most one tenth its horizontal component. If $z_{*2}-z_2\ge s$, (B6) puts $z$ strictly below $z_*$ by more than one tenth of the horizontal displacement. All these sites are therefore covered by (B3) using the common targets of $z_*$. The remaining sites fit in a disk of radius $4s$, covered by a bounded number of disks of radius $s$. Counting both sides and $p$ itself, the interval contains only $O((JL)^2/d)$ usable eligible partners.

This proves (3) and the required sparsity properties.
