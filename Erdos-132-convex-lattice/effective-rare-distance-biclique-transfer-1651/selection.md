# Effective shallow selection by a sweep and active-column packing

We prove the selection assertions of [the transfer theorem](theorem.md), working under its contradiction assumptions. All degrees refer to actual sites; a later deletion from the owner pool does not delete distance values or long-edge witnesses.

## 1. Long edges in facing strips

We use only the elementary part of [batch 1603, layers §1](../effective-six-longest-two-layers-1603/layers.md), not the large numerical hypothesis of its separate layer theorem. The endpoints of all top-$J$ edges lie among the first $J$ convex layers, peeling extreme vertices. Bin each such vertex by its chosen strictly inward normal in 36 bins. Delete the first and last $J$ vertices in each layer-bin arc as boundary. Let $G$ consist of all top-$J$ edges between the remaining interior sites. Every edge joins opposite bins and in either source bin's coordinates, with its inward bin center upward, it satisfies
$$
y_2-x_2>0,\qquad |y_1-x_1|\le (y_2-x_2)/10.
\tag{S1}
$$
Mark one longest incident edge of $F_J$ at each nonisolated vertex and delete the union of those marks from $G$ to obtain $H$. The protected degree and boundary arguments there give
$$
\Delta(H)\le 2J^2,\qquad
e(H)\ge e(F_J)-n-576J^4\ge13Dn/16.
\tag{S2}
$$
The last inequality uses $D\ge16$ and $n\ge2^{1240}J^4$.

We claim the hereditary estimate
$$
e(H[S])\le2^{34}M|S|
\tag{S3}
$$
for every subset of interior sites. In each bin's own coordinates split the sites of $S$ into at most 32 strips of horizontal width at most $\mathscr D/20$, possible since the whole horizontal range is at most the diameter $\mathscr D$. For each source strip consider the $m_0$ opposite sites in $S$ having a $G[S]$-edge to at least one site of the strip. Across all strips $\sum m_0\le32|S|$, since each site can serve only the opposite bin. For each such target $y$ use the curve
$$
f_y(u)=y_2-\sqrt{d_*^2-(u-y_1)^2}.
$$
On the whole strip $|u-y_1|\le\mathscr D/20+\mathscr D/10<d_*$ by (S1) and the transfer proof. For any source $x$ of the strip,
$$
xy\in G[S]\quad\Longleftrightarrow\quad x_2\le f_y(x_1).
$$
The forward implication uses (S1), the reverse just the distance. Every pair of these graphs either has no meeting or one transverse crossing, by strict monotonicity of the derivative of the common lower semicircle graph. Distinct curves with equal horizontal center are vertical translates.

### A sweep estimate

For $4\le d\le m_0$ integral, group query positions into at most $2^9m_0/d$ intervals, each having a fixed set of at least $d/2$ curves among the highest $d$ at every query position there. Here are details of the sampling argument.

Expand each multiple crossing in the sweep order into adjacent swaps reversing its tied block with each pair swapped once. Resolve queries at a tie using the order after the full reversal. A strip endpoint can be handled by extending the graphs slightly. No pair swaps twice. Of the swaps at most $4m_0d$ have fewer than $d$ entries above their pair. Indeed independently sample the curves with probability $1/d$. Each such swap changes the highest sampled curve with probability at least $d^{-2}(1-1/d)^d\ge1/(4d^2)$. A displaced highest sampled curve never returns, so the expected number of changes is at most $m_0/d$.

At each start mark the highest $d-a$ curves where $a=\lfloor d/4\rfloor\ge d/8$. Restart at the state where the $a$-th distinct mark has first left the top $d$. Before this restart at least $d-2a$ marks were common throughout. Each first exit costs at least $a$ downward swaps counted above, disjointly charged to the exiting curve, including the swap causing exit. Thus there are at most $4m_0d/a^2$ restarts. After ignoring synthetic states there are at most $1+256m_0/d\le2^9m_0/d$ groups as claimed. This is an elementary shallow-level sampling argument in the spirit of [Clarkson–Shor](https://page.math.tu-berlin.de/~felsner/Lehre/SemProbMeth/10e-clarkson-shor.pdf).

### Summing the scales

Consider sites with $G[S]$-degree in $[d,2d)$ for $d=\lceil M\rceil$ and successive doublings. Strips with $m_0<d$ can be skipped. In each interval all these sites have at least $d/2$ common top-$J$ neighbors. Thus by (2) of the transfer theorem there are at most $1+2^{16}M^2/d$ of them per interval, including possible singletons. Their degrees in $H[S]$ cost at most $\min(2d,2J^2)$ each. Summed over the strips and scales this gives
$$
2^{15}|S|\sum_d (1+2^{16}M^2/d)\min(1,J^2/d)
\le 2^{15}|S|(2J^2/M+2^{17}M).
$$
Here $\sum_d 1/d\le2/M$. The lower scales cost at most $2M|S|$ in total degrees, proving (S3).

## 2. Selecting a degree class and supporting slopes

From now on choose degrees in $H$ itself. For $U=\{x:\deg_H x\ge2^{38}M\}$, we have $|U|\le2e(H)/(2^{38}M)$ and (S3) gives $e(H[U])\le e(H)/4$. Sites of degree below $D/4$ are incident to at most $nD/4$ edges. Thus the intermediate sites contribute at least $nD/4$ in total degree by (S2).

Use dyadic classes $[d,2d)$ starting at $d=\lceil D/4\rceil$ and truncated below the upper cutoff. As $\sum_d\sqrt{d/M}\le4\cdot2^{19}=2^{21}$ over these scales, some class contributes at least $2^{-23}nD\sqrt{d/M}$. Dividing by $2d$ and retaining a largest source bin gives a set $X$ with
$$
|X|\ge2^{-30} nD/\sqrt{dM},\qquad
4\le d\le\min(2J^2,2^{38}M).
$$
Remove all sites of $X$ on heavy circles (occupancy above $R=2^{16}n^{3/4}$ in the original set). By [the shell bound](occupancy.md#3-removing-heavy-circles-simultaneously) the loss is at most $2^{10}n^{11/12}\le|X|/2$, since $|X|\ge2^{-49}nD/M$ and $n^{1/12}\ge2^{60}M/D$ by (3).

For each remaining $x$, choose a median $a_x$ among $-(y_1-x_1)/(y_2-x_2)$ for its $H$-neighbors; $|a_x|\le1/10$. Say $z\ne x$ violates $x$ if $z_2-x_2\le a_x(z_1-x_1)$. For $z_1\ge x_1$ take the half of the witnesses whose displayed slope is at least $a_x$, and on the other side those at most $a_x$. On either side there are at least $d/2$ fixed witnesses satisfying $(z-x)\cdot(y-x)\le0$, hence $|z-y|>|x-y|$ for each violation on that side. These are top-$J$ edges of the original set. By (2), each side allows at most $2^{16}M^2/d$ violations, even for a singleton since $d\le2J^2$.

Join sites in the remaining pool when either violates the other. The average degree is at most $2^{18}M^2/d$. Removing the sites of degree above
$$
B=4\lceil2^{18}M^2/d\rceil\le2^{21}M^2/d
$$
retains at least half and gives a set $X'$ of maximum violation degree at most $B$, with
$$
|X'|\ge2^{-32}nD/\sqrt{dM}\ge 2^{-51} nD/M\ge 2B.
$$
The last inequality follows from $n\ge2^{1240}M^4$. Steep pairs, with vertical difference greater in absolute value than one tenth of the absolute horizontal difference, are joined.

In lexicographic order (horizontal first), at every index gap at least $g=2B+2$ the earlier site $x$ has smaller horizontal coordinate than the later $y$ and
$$
a_x<\operatorname{slope}(x,y)<a_y .
\tag{S4}
$$
Indeed among the intervening sites some $z$ is joined to neither endpoint. Both consecutive steps through $z$ have positive horizontal increments and their secant slopes lie strictly between the corresponding supporting slopes. Take the weighted mean. The conclusion persists on every subsequence. A line has at most $2g$ sites since three collinear sites with successive gaps at least $g$ are impossible. Consequently for every subsequence, at most $R$ sites are zeros of any one nonzero polynomial of degree at most two: one or two lines have at most $4g\le16B<R$ sites, and the remaining cases follow from the conic bound or heavy-circle deletion (isolated points are harmless).

Each displacement occurs for at most $g\le4B$ ordered pairs at gaps at least $g$. Reverse to positive horizontal displacement if needed. With more occurrences the first and last starts $x,x'$ and the corresponding ends $y,y'$ are each separated by a gap at least $g$ by translation invariance of the order. Then (S4) implies
$$
\operatorname{slope}(xy)<\operatorname{slope}(yy')
=\operatorname{slope}(xx')<\operatorname{slope}(x'y'),
$$
contradicting equality of the first and last slopes. This also handles coincident middle sites.

## 3. Active disk columns

Divide $X'$ into consecutive full groups of size $B$ and ignore a final remainder. For every test site $z\in X'$ and every cut between consecutive realized distances including zero, make a column given by the disk centered at $z$ with radius strictly between the two values. No site lies on its boundary. In a group the column is **active** if sites not steeply related to $z$ include both an inside and an outside site.

Each column is active in at most 16 groups. To see this, charge one for the group containing $z$ if present. Consider the groups on the right, measured from $z$ in increasing horizontal order. A nonexcluded site has coordinates $(s,t)$ with $s\ge0$ and $|t|\le s/10$. An outside site preceding an inside site must be steeply related to it: otherwise for the two sites with $s'\ge s$,
$$
|t'^2-t^2|\le (s'-s)(s'+s)/100
$$
and the radius cannot decrease. If there is such an inversion, take the first nonexcluded outside and last nonexcluded inside. In their span at most $B$ nonexcluded inside sites occur after the first and at most $B$ nonexcluded outside sites before the last; at most $B$ sites are excluded. The span therefore has at most $3B+2$ sites, meets at most six groups and intersects every mixed group on this side. Without an inversion at most one group is mixed. Reflect for the other side. Thus the sum of the numbers $c_b$ of active columns over full groups $b$ is at most $16n|X'|$.

The test columns are fixed **before** choosing owners; we will pay the ratio $|X'|/m$ in the rank count.

## 4. Packing active columns

On a group of $B$ sites use their binary membership words on just its $c_b$ active columns. We recall a short form of the weighted packing argument of Haussler, simplified by Chazelle (see [Mustafa's account](https://lipn.univ-paris13.fr/~mustafa/Research/Papers/shallowpackinglemma.pdf)). For $t\ge1$ sampled columns there are at most $t(t-1)+2$ different traces, since boundary circles partition the plane into at most that many regions, repetitions allowed, with no sites on boundaries. Hence no four positions are shattered (at most 14 of the 16 possible words occur).

On any binary family shattering no $d_0+1$ positions, the number of unordered pairs differing at a single position is at most $d_0$ times its size. Split on the last bit, and let $U_0,I_0$ be the union and intersection of the two projected slices. The internal pairs are bounded by the pair counts of $U_0,I_0$, as any pair counted in both slices lies in the intersection. The cross-slice pairs contribute $|I_0|$. Shattering dimensions in $U_0,I_0$ are at most $d_0,d_0-1$, respectively, proving the claim by induction (dimension zero allows at most one word). Integer weights on words give the same bound with total weight and minimum endpoint weight on each pair, by summing over weight thresholds.

For $0<\delta<1$, take $h$ mutually $\delta$-separated words in normalized Hamming distance on the active columns. Sample $t=\lceil12/\delta\rceil$ columns independently with replacement. Give each sampled trace weight equal to its number of preimages. The preceding bound is $3h$. Conditioning on all but one of the sample positions, a trace class of size $b$ split into $a,b-a$ at the free position contributes at least $a(b-a)/b$ there, of expected value at least $\delta(b-1)/2$ by counting separated pairs. At most $t^2+2$ classes occur. Each sampled pair differing at one position contributes there only. Thus
$$
3h\ge(t\delta/2)(h-t^2-2),\qquad
h\le2(t^2+2)\le342/\delta^2 .
$$

Use $\delta=64/\sqrt B$. For $\delta<1$ and positive $c_b$, form parts by assignment to a maximal separated family. There are at most $B/10$ parts; any two sites in one part differ in at most $2\delta c_b$ positions. For $\delta\ge1$ or $c_b=0$ use one part. Split each part into disjoint triples (fewer than three sites per part remain unused). There are at least $B/6$ triples in each full group, and at most $B/3$. Each triple is split by at most $4\delta c_b$ active columns by comparison with its first entry. The triples across all groups have owners $P$ given by those first entries, with
$$
m\ge |X'|/12,\quad q=n/m\le 2^{36}\sqrt{dM}/D .
$$

Call $(p,z)\in P^2$ usable if none of the sites of the triple at $p$ is steeply related to $z$. For fixed $z$ at most $B$ disjoint triples fail. For usable pairs each unit of rank width from $z$ to the triple contributes one **active** column splitting that triple. Therefore
$$
\sum_{\text{usable }(p,z)} w(p,z)
\le\sum_b (B/3)(4\delta)c_b
\le 2^{14}mn\sqrt B .
\tag{S5}
$$
The last step uses $|X'|\le12m$, so $(256/3)\cdot16\cdot12=2^{14}$.
By (5) of the transfer proof we have $Bq\le n/4$, so at most $m^2/4$ pairs fail usability. At most another $m^2/4$ have usable width exceeding $2^{16}q\sqrt B$ by (S5). This proves the selection assertion.
