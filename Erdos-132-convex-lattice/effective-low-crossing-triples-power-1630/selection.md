# Selecting local low-crossing triples

We prove the selection bound used in the [prefix theorem](theorem.md). Write $F=F_J$ and $D=e(F)/n$. We work along the sequence there with $D\to\infty$ and $J\le n^{1/6}$. This note does not require a bound on the number of rare distances. Let $\Lambda$ be the list of the $J$ largest distances.

## 1. A hereditary bound

By [Mathialagan, *On Bipartite Distinct Distances in the Plane*, Theorems 1.3–1.4](https://arxiv.org/pdf/1912.01883#page=2) ([published version](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v28i4p33)), if $U,V$ each have at least two points and all their cross distances lie in $\Lambda$, then
$$
|U|\,|V|=O(J^2 L^2).
\tag{S1}
$$
In fact each size is at most $2J^2$ by two fixed centers on the other side. For $2\le a=\min(|U|,|V|)\le b=\max(|U|,|V|)$ the cited theorems give at least a constant times $\sqrt{ab}/\log(2b)$ distances, with the logarithm unnecessary for $a\le b^{1/3}$. This proves (S1).

For every subset $S$ of the planar set,
$$
e(F[S])\ll |S| J L.
\tag{S2}
$$
Indeed lift $x\in S$ to $(x,|x|^2)$. For each $y\in S$ take the halfspace
$$
\{(x,t): t-2y\cdot x+|y|^2\ge \min(\Lambda)^2\}.
$$
Incidences with the lifts count exactly the ordered edges of $F[S]$. No diagonal pair is included, so any complete bipartite incidence subgraph has disjoint point labels on the two sides. By (S1) the incidence graph contains no $K_{k,k}$ for $k=\lceil C J L\rceil$ and a sufficiently large absolute $C$. [Chan and Har-Peled, Lemma 3.12](https://arxiv.org/pdf/2112.14829#page=9) bounds incidences of points and halfspaces in dimension at most three with no such biclique by $O(k)$ times the sum of the two family sizes. This gives (S2). If needed each boundary plane can be shifted slightly to keep incidences strict without changing the finite graph.

## 2. One direction and one degree class

Take $U=\{x:\deg_F(x)\ge C_1JL\}$ with $C_1$ a sufficiently large absolute constant. Since $|U|\le2e(F)/(C_1JL)$, (S2) gives $e(F[U])\le e(F)/4$. Sites of degree less than $D/8$ account for at most $Dn/8$ edges. Thus sites of degree in $[D/8,C_1JL)$ contribute at least $Dn/2$ in total degree.

Use dyadic degree classes $[d,2d)$ starting at $d=\lceil D/8\rceil$, truncating the last at the upper cutoff. Since $\sum_d\sqrt{d/(JL)}=O(1)$, some class contributes at least a constant times $nD\sqrt{d/(JL)}$ in degrees. Its size is $\gg nD/\sqrt{dJL}$. Eventually $d$ is large. Divide the directions around each site into the same 36 equal sectors, breaking boundary ties once. At each site choose a sector containing at least $d/36$ neighbors. Retain a largest class of sites with the same chosen sector, and name this set $X$. In coordinates with that sector centered vertically upwards, each $x\in X$ has $\ge d/36$ neighbors $y$ with
$$
y_2-x_2>0,\qquad |y_1-x_1|\le (y_2-x_2)/10 ,
$$
since $\tan(\pi/36)<1/10$.

All of $X$ lies in the first $J$ layers obtained by peeling only extreme vertices. Indeed a point of layer $i>1$ is a nonvertex in the hull just before layer $i-1$ was removed. With the other endpoint fixed, strict convexity of squared distance gives a vertex of layer $i-1$ strictly farther from that endpoint. Iteration gives $i-1$ larger distinct values, so any endpoint of $F$ has $i\le J$. This is the [layer observation in Mehta's proof](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Layers.lean#L142-L144).

## 3. Controlling inversions of radial order

Call two distinct sites in $X$ steeply related if the absolute value of their vertical difference exceeds one tenth of the absolute value of their horizontal difference. For each $x$ there are $O((JL)^2/d)$ steeply related sites below it. Every such site is strictly farther from **each** of the chosen neighbors of $x$ than $x$ itself: the downward displacement has negative dot product with every chosen upward vector. Thus all its distances to these neighbors belong to $\Lambda$. Apply (S1) with the chosen neighbors as one part; a part of size one is harmless.

Count the undirected steep relations by their higher endpoints. Discarding at most half the sites of $X$ leaves a set $X'$ with maximum steep degree at most $B$, where $B$ is a multiple of four and $B\ll (JL)^2/d$. We can and do take $B$ tending to infinity, since $d\ll JL$. In particular
$$
|X'|\gg nD/\sqrt{dJL}\gg B ,
$$
with $|X'|/B\to\infty$ by $n\ge J^6$.

Order $X'$ by horizontal coordinate, breaking ties once. Split it into consecutive groups of $B$ sites and ignore a final partial group. Fix a test site $z$ from a full group. Exclude from consideration sites steeply related to $z$, at most $B$ overall. For any disk centered at $z$ we claim that in only **boundedly many** groups do the nonexcluded sites include both an inside and an outside site.

The group containing $z$ costs one. Treat groups to its right in increasing horizontal order. Write $(s,t)$ for coordinates relative to $z$ in this order, so $s\ge0$ and $|t|\le s/10$ for the nonexcluded sites. If an outside site $(s,t)$ precedes an inside site $(s',t')$, then $s'\ge s$ yet its radius is strictly smaller. Such a pair must be steeply related: otherwise
$$
|t'^2-t^2|\le (s'-s)(s'+s)/100
$$
and the squared radius cannot decrease. Consider the first nonexcluded outside site and the last nonexcluded inside site, if they occur in that order. Between them at most $B$ nonexcluded inside sites are possible by the first site's steep-degree bound, and at most $B$ nonexcluded outside sites by the last site's bound. Including excluded sites, the span has at most $3B+2$ sites. Hence it meets only boundedly many groups. Any mixed group containing an outside site before an inside site meets this span. A mixed group having only the reverse order still meets the span or is one of at most two groups containing its endpoints: strictly before the first outside site there are no nonexcluded outside sites, and strictly after the last inside site there are no nonexcluded inside sites. If no such inversion occurs there is at most one mixed group. Reflect the horizontal coordinate for the groups to the left. This proves the claim, including coordinate ties (a nonexcluded site distinct from $z$ cannot have the same horizontal coordinate).

## 4. Low-crossing triples

On the finite sites of one group, consider the set system of all disk traces. Its dual shatter function is $O(k^2)$: membership vectors for $k$ disks are constant in regions of the arrangement of their boundary circles, with at most $k(k-1)+2$ regions for $k\ge1$. A boundary through a site can be moved slightly to represent the same trace with no boundary sites. Repeated circles cause no increase.

We use the low-crossing matching theorem of Welzl, Chazelle–Welzl and Haussler, in the form of [Csikós and Mustafa, Theorem A](https://drops.dagstuhl.de/storage/00lipics/lipics-vol189-socg2021/LIPIcs.SoCG.2021.28/LIPIcs.SoCG.2021.28.pdf#page=2): on an even number $h$ of sites with dual shatter function $O(k^2)$ there is a perfect matching for which any range separates the endpoints of only $O(\sqrt h)$ pairs. Apply it first to the $B$ sites, then to one representative of each matched pair (again an even number). This partitions the group into quadruples, one for each edge of the second matching. Choose any ordered triple in each quadruple. A disk splitting a triple must split a first-matching pair of its quadruple or the corresponding second-matching pair. It therefore splits at most $O(\sqrt B)$ selected triples of the group.

Let $P$ be the set of first entries of these triples, called owners. Then $m=|P|\gg nD/\sqrt{d JL}$, giving (3) with $q=n/m$. Call $(p,z)\in P^2$ usable if none of the sites of the triple of $p$ is steeply related to $z$. For fixed $z$ the disjointness of the triples excludes at most $B$ owners. In every disk centered at $z$, usable triples can be split only in the boundedly many groups from §3. This proves the required $O(\sqrt B)$ bound.
