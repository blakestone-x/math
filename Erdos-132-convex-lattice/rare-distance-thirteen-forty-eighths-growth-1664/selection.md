# Active disk columns and balanced oriented frames

We use [the prefix notation](theorem.md), including $s=\lceil n^{1/48}\rceil$, and fix $O$ as in [the radius-order lemma](radii.md) **before** selecting owners. All bounds in this note hold along the contradiction sequence in (3).

## 1. The pool and its order

Apply the hereditary estimate and degree selection from [batch 1640, selection §§1–2](../rare-distance-quarter-power-growth-1640/selection.md). To specify the range carefully, its old contradiction sequence had smaller powers of $n$; here we check the size requirements afresh.

The geometric inputs independent of the sequence are that a top-$J$ biclique with both parts of size at least two has part-size product $O(H^2)$, and $e(F_J[S])\ll H|S|$ for all subsets. These are (S1) and (S2) there. With $D\to\infty$, deleting high-high edges at degree cutoff $C_1H$ for sufficiently large constant $C_1$ costs at most $Dn/4$ edges by heredity. Vertices below $D/8$ cost at most $Dn/8$ edges. Dyadic degree scales $d$ weighted by $\sqrt{d/H}$ have bounded total weight through $C_1H$. Thus some $D/8\le d\ll H$ gives $\gg nD/\sqrt{dH}$ sites with degree in $[d,2d)$. By retaining a common one of 36 directional sectors we may suppose each has $\gg d$ long neighbors above it with absolute horizontal difference at most one tenth the vertical one.

Delete from this pool all sites lying on circles containing more than $C_1' n^{3/4}$ original sites for a sufficiently large absolute $C_1'$. The total loss is $O(n^{11/12})$ by [batch 1640, incidences §2](../rare-distance-quarter-power-growth-1640/incidences.md). This is negligible since $H/D=o(n^{13/192})$ and $13/192<1/12$. Omit $O$ itself if present, at cost one site. Continue to use **all** the original long neighbors as witnesses.

As in [batch 1640, selection §3](../rare-distance-quarter-power-growth-1640/selection.md), the median supporting slope from these neighbors has $O(H^2/d)$ other pool sites on or below its line: on each horizontal side they have a common half of the witnesses as long neighbors, so use the biclique estimate. In the undirected graph joining two sites when either is on or below the other's supporting line, trim the highest degrees at constant times the average upper bound. This keeps at least half the sites and gives a pool $Y$ of size $\gg nD/\sqrt{dH}$, with maximum violation degree at most an integer $B\asymp H^2/d$. The graph includes all steep pairs, those with absolute vertical difference greater than one tenth the absolute horizontal difference.

We have
$$
B\gg H\gg n^{1/20},\qquad B/s\to\infty,\qquad
B\ll H^2=o(n^{13/24}),\qquad |Y|/B\to\infty.
$$
Here the last ratio follows from $|Y|\gg nD/H$ and $H/D=o(n^{13/192})$. In any subsequence of the horizontal lexicographic order, every fixed displacement occurs $O(B)$ times on pairs of index gap at least $g=2B+2$, and there are $O(B)$ sites per line, by [1640 (S3) and its consequences](../rare-distance-quarter-power-growth-1640/selection.md). These statements need no smaller upper bound on $B$: a gap of at least $g$ supplies an intervening site joined to neither end, hence strict ordering of the two supporting slopes around the secant slope. In particular our line occupancy is $o(n^{2/3})$.

## 2. Packing only the columns that can split usable triples

Divide $Y$ into consecutive groups of $B$ sites, ignoring the last partial group. Make a binary disk column for each test $z\in Y$ and each cut between successive distance values including zero, with radius strictly in the gap. For one group call the column active if among sites **not steeply related to $z$** there are both inside and outside sites. In any active column keep the actual membership bits of **all** sites of the group, including any steeply related ones.

By [batch 1640, selection §4](../rare-distance-quarter-power-growth-1640/selection.md), each disk column is active in only boundedly many groups. Indeed after excluding the at most $B$ steep partners of $z$, any radial inversion on one horizontal side forces a steep pair. Thus the span between the first nonexcluded outside and last nonexcluded inside, if in this order, has at most $3B+2$ sites; otherwise at most one group on that side is mixed. Consequently if $c_b$ counts active columns for group $b$,
$$
\sum_b c_b\ll n|Y|.
\tag{S1}
$$

For each group partition its sites into at most $B/(100s)$ parts in which any two membership words disagree at most $O(\sqrt{s/B}\,c_b)$ times. If $c_b=0$ one part suffices; $B/s\to\infty$. For positive $c_b$ here is the packing proof.

On $t\ge1$ columns there are at most $t(t-1)+2$ traces, by the number of regions of the $t$ boundary circles, which avoid all sites. Thus no four coordinates are shattered. A family of binary words shattering no $d_0+1$ coordinates has at most $d_0$ times its cardinality in unordered pairs differing at exactly one coordinate. Indeed split on the last bit, using the union $U$ and intersection $I$ of the projected slices: the internal pairs are bounded by those in $U,I$ together, the cross-slice pairs by $|I|$, and the two dimensions are at most $d_0,d_0-1$, respectively. Induction gives the claim, with the dimension-zero case immediate. Summing over integer weight thresholds gives the same estimate with total vertex weight, each pair weighted by the smaller endpoint weight.

Following Haussler's packing method as simplified by Chazelle (see [Mustafa](https://lipn.univ-paris13.fr/~mustafa/Research/Papers/shallowpackinglemma.pdf)), take $h$ mutually $\delta$-separated words in normalized Hamming distance, $0<\delta<1$. Sample $t=\lceil12/\delta\rceil$ columns independently with replacement and weight each sampled trace by its number of preimages. The preceding pair sum is at most $3h$. For any sampled position condition on the other positions. A trace class of size $b'$ split into $a',b'-a'$ by the free position contributes there at least $a'(b'-a')/b'$, of expectation at least $\delta(b'-1)/2$ by counting separated pairs. There are at most $t^2+2$ classes. Each distance-one pair contributes at its sole differing position, hence
$$
3h\ge(t\delta/2)(h-t^2-2),\qquad h\le 342/\delta^2.
$$
Take $\delta=256\sqrt{s/B}<1$ eventually and assign to a maximal separated family. Its size is below $B/(100s)$ and each part has diameter at most $2\delta$, as required. Repeated membership words cause no difficulty.

## 3. Adaptive quotas on the normalized center

Ignore parts of size less than $s$. They contain at most $B/100$ sites per full group. For each retained part of size $a\ge s$ reserve **in advance** any $\lfloor a/8\rfloor$ sites as owners. Each will receive two ordered partners from the remaining sites of that same part. For all sufficiently large $n$, $\lfloor a/8\rfloor\ge a/16$. Thus the owner set $P$ has size
$$
m\gg |Y|\gg nD/\sqrt{dH},\qquad q=n/m\ll\sqrt{dH}/D,
$$
giving (4) since $Bq^4\ll d H^4/D^4\ll H^5/D^4$. None of the following choices changes these owners.

For a candidate triple $(i,u,v)$ let $h$ be the unique direct isometry sending $i$ to zero and $u$ to the positive horizontal axis. Its **label** is
$$
\big(|u-i|,\ h(v),\ h(O)\big).
$$
For a fixed owner $i$ a label determines both partners uniquely: since $i\ne O$, the vector $O-i$ and its nonzero image $h(O)$ determine the rotation part of $h$, whence both partners are recovered. Across different owners a label can occur only on the circle $\rho(i)=|h(O)|$. Let $R_1=C_1'n^{3/4}$, the upper bound on the number of pool sites on any circle from §1.

Process the reserved owners in arbitrary order, never using a reserved owner as a partner. Give each label the global integer capacity
$$
L_*=\lceil16R_1/s^2\rceil.
$$
In a part of size $a$ at most $3\lfloor a/8\rfloor$ sites have been reserved or used as partners, leaving at least $5a/8$ choices for the first partner. The number of ordered pairs of distinct available partners is at least $a^2/4\ge s^2/4$ for large $s$. They give distinct labels at the current owner. Of all labels on its circle at most $R_1/L_*\le s^2/16$ are saturated, since every previous assignment there consumed a different owner on that circle. Thus some unsaturated choice always exists. This proves disjointness and the quota even after adaptive depletion across groups.

Within any selection of triples with the same **oriented** shape (common $|u-i|$ and common $h(v)$), and for fixed $w$, at most $L_*$ owners have $h_i(O)=w$. More generally any inverse-frame class
$$
\{i:h_i^{-1}w=z_0\}
$$
within that shape has size
$$
O\big(n^{2/3}+R_1/s^2+1\big)=O(n^{17/24}).
\tag{S2}
$$
Indeed the owners lie on the circle centered at $z_0$ of radius $|w|$, or there is at most one owner for $w=0$. For $z_0\ne O$ use [the concentricity bound](radii.md); for $z_0=O$ use the label quota. These are statements about the assigned triples before any tests or shapes are discarded.

## 4. Rank budget and order of choices

Each assigned triple is split by $O(\sqrt{s/B}\,c_b)$ active columns, since both partners and the owner are in the same part. Call $(i,z)\in P^2$ usable if no site of the triple at $i$ is steeply related to $z$. For fixed $z$ at most $B$ triples fail by disjointness. For usable pairs every unit of rank width gives an active disk column splitting that triple. With at most $B$ triples per group, (S1) yields
$$
\sum_{\rm usable} w(i,z)
\ll \sum_b B\sqrt{s/B}\,c_b\ll mn\sqrt{Bs}.
$$
Here the columns were chosen on $Y$ before $P$ was fixed, and $|Y|\ll m$. Since $m/B\to\infty$, at most $o(m^2)$ pairs fail usability. Markov's inequality now gives at least $m^2/2$ usable pairs of width $O(q\sqrt{Bs})$.

Only **after** these assignments and the width cut is the more numerous weak order of radii selected. It costs at most half the retained pairs and cannot increase a label count. Later choices of an ordered shape and a common normalized position of the second partner only discard indices. Thus (S2) is available for the final frames without any further loss of owners or rank estimates.
