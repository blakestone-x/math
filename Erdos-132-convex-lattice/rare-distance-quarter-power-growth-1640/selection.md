# Selecting local low-crossing triples

We prove the selection bound used in the [prefix theorem](theorem.md). Write $F=F_J$ and $D=e(F)/n$. We work along the sequence there with $D\to\infty$, $J\ll n^{1/4}$ and $JL/D=o(n^{1/16})$. The hereditary bound below does not require a bound on the number of rare distances. Let $\Lambda$ be the list of the $J$ largest distances.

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

We have $|X|\gg nD/(JL)$, so $|X|/n^{11/12}\to\infty$. Discard every site on the heavy circles of [the incidence note, §2](incidences.md#2-the-total-mass-of-heavy-circles), losing $O(n^{11/12})=o(|X|)$ sites. Keep the original long neighbors as witnesses, whether discarded or not. No remaining subset of $X$ has more than $O(n^{3/4})$ sites on a circle.

## 3. Shallow supporting lines

For each $x$ let $a_x$ be a median of the numbers $-(y_1-x_1)/(y_2-x_2)$ of its chosen neighbors, so $|a_x|\le1/10$. Call $z\ne x$ a violation at $x$ if
$$
z_2-x_2\le a_x(z_1-x_1).
$$
There are $O((JL)^2/d)$ violations in $X$ at $x$. On the side $z_1\ge x_1$ take all chosen neighbors whose displayed slope is at least $a_x$, on the other side those with slope at most $a_x$. In either case there are at least $d/72$ such neighbors, and for each of them $(z-x)\cdot(y-x)\le0$. Hence $|z-y|>|x-y|$ and $z$ has long edges to every member of a fixed half of the witnesses on its side. Apply (S1) on each side, allowing a singleton.

Join two sites if either violates the other's line. This includes all **steep pairs**, defined by vertical difference greater in absolute value than one tenth of the absolute horizontal difference. By the violation count and the average degree bound, removing at most half the sites leaves a subset $X'$ with maximum undirected violation degree at most $B$ for some multiple of four $B\ll (JL)^2/d$. We can take $B$ tending to infinity since $d\ll JL$. In particular
$$
|X'|\gg nD/\sqrt{dJL},\qquad |X'|/B\to\infty
$$
by $JL/D=o(n^{1/16})$ and $JL\ll n^{1/4}$, the latter as in the prefix proof.

Put $X'$ in lexicographic order, horizontal coordinate first. If two sites $x<x'$ have an index gap at least $g=2B+2$, then their horizontal coordinates are strictly increasing and
$$
a_x<\operatorname{slope}(x,x')<a_{x'}.
\tag{S3}
$$
Indeed there is a site $z$ between them joined to neither in the violation graph. Each of $x,z$ and $z,x'$ has strictly increasing horizontal coordinates, since vertical pairs are steep. Their secant slopes obey $a_x<\operatorname{slope}(x,z)<a_z<\operatorname{slope}(z,x')<a_{x'}$. The full slope is a strict weighted mean. The property persists in any subsequence, since index gaps can only be larger in the original order.

Consequently any one displacement vector occurs for at most $O(B)$ ordered pairs of sites at index gap at least $g$ in any subsequence. Reverse the displacement if necessary so its horizontal component is positive; a vertical vector cannot occur. If there are more than $g$ occurrences, the earliest and latest starts $x,x'$ are at gap at least $g$, and so are their corresponding ends $y,y'$ by translation invariance of lexicographic order. All four directed segments $xy$, $x'y'$, $xx'$, $yy'$ satisfy (S3). At $y$ the slope of $xy$ is less than that of $yy'$; at $x'$ the slope of $xx'$ is less than that of $x'y'$. This contradicts equality of corresponding slopes, including when the two middle sites coincide.

Any line meets the subsequence in $O(B)$ sites: three collinear sites with successive gaps at least $g$ are impossible by (S3).

## 4. Controlling inversions of radial order

Order $X'$ lexicographically by horizontal, then vertical coordinate. Split it into consecutive groups of $B$ sites and ignore a final partial group. Fix a test site $z$ from a full group. Exclude from consideration sites steeply related to $z$, at most $B$ overall. For any disk centered at $z$ we claim that in only **boundedly many** groups do the nonexcluded sites include both an inside and an outside site.

The group containing $z$ costs one. Treat groups to its right in increasing horizontal order. Write $(s,t)$ for coordinates relative to $z$ in this order, so $s\ge0$ and $|t|\le s/10$ for the nonexcluded sites. If an outside site $(s,t)$ precedes an inside site $(s',t')$, then $s'\ge s$ yet its radius is strictly smaller. Such a pair must be steeply related: otherwise
$$
|t'^2-t^2|\le (s'-s)(s'+s)/100
$$
and the squared radius cannot decrease. Consider the first nonexcluded outside site and the last nonexcluded inside site, if they occur in that order. Between them at most $B$ nonexcluded inside sites are possible by the first site's steep-degree bound, and at most $B$ nonexcluded outside sites by the last site's bound. Including excluded sites, the span has at most $3B+2$ sites. Hence it meets only boundedly many groups. Any mixed group containing an outside site before an inside site meets this span. A mixed group having only the reverse order still meets the span or is one of at most two groups containing its endpoints: strictly before the first outside site there are no nonexcluded outside sites, and strictly after the last inside site there are no nonexcluded inside sites. If no such inversion occurs there is at most one mixed group. Reflect the horizontal coordinate for the groups to the left. This proves the claim, including coordinate ties (a nonexcluded site distinct from $z$ cannot have the same horizontal coordinate).

## 5. Low-crossing triples

On the finite sites of one group, consider the set system of all disk traces. Its dual shatter function is $O(k^2)$: membership vectors for $k$ disks are constant in regions of the arrangement of their boundary circles, with at most $k(k-1)+2$ regions for $k\ge1$. A boundary through a site can be moved slightly to represent the same trace with no boundary sites. Repeated circles cause no increase.

We use the low-crossing matching theorem of Welzl, Chazelle–Welzl and Haussler, in the form of [Csikós and Mustafa, Theorem A](https://drops.dagstuhl.de/storage/00lipics/lipics-vol189-socg2021/LIPIcs.SoCG.2021.28/LIPIcs.SoCG.2021.28.pdf#page=2): on an even number $h$ of sites with dual shatter function $O(k^2)$ there is a perfect matching for which any range separates the endpoints of only $O(\sqrt h)$ pairs. Apply it first to the $B$ sites, then to one representative of each matched pair (again an even number). This partitions the group into quadruples, one for each edge of the second matching. Choose any ordered triple in each quadruple. A disk splitting a triple must split a first-matching pair of its quadruple or the corresponding second-matching pair. It therefore splits at most $O(\sqrt B)$ selected triples of the group.

Let $P$ be the set of first entries of these triples, called owners. Then $m=|P|\gg nD/\sqrt{d JL}$, giving (3) with $q=n/m$. Call $(p,z)\in P^2$ usable if none of the sites of the triple of $p$ is steeply related to $z$. For fixed $z$ the disjointness of the triples excludes at most $B$ owners. In every disk centered at $z$, usable triples can be split only in the boundedly many groups from §4. This proves the required $O(\sqrt B)$ bound.
