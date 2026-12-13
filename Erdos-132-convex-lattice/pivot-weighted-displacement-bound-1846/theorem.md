# A local pivot bound for every nonzero displacement

Let $P=(p_1,\dots,p_m)$ be an ordered list of distinct planar points, $1\le m\le n$, with at most $n$ distinct distances including zero. Write $R(i,k)$ for the increasing rank of $|p_i-p_k|$. Fix an integer $1\le g\le m$. A pair is long if its index gap is at least $g$, short for a positive smaller gap. Suppose:

1. For $i<j<k$ with both successive gaps long, $R(i,k)\ge\max(R(i,j),R(j,k))$.
2. If long pairs $(i,k),(j,l)$ have $p_k-p_i=p_l-p_j$, at least one of $|i-j|,|k-l|$ is less than $g$.

**Theorem.** With an absolute implied constant, for every $v\ne0$,
$$
 |\{(i,j):p_j-p_i=v\}|\ll \frac{n g^{13/14}}{\sqrt m}.
 \tag{1}
$$
Thus for $m=n^{1+o(1)}$ and $g\le n^{a+o(1)}$ one has a uniform power saving over $m$ whenever $a<7/13$. Compare the previous sufficient range $a<10/19$ in [1779](../translation-packing-long-gap-energy-1779/theorem.md). The hypotheses are the same; the new bound is not asserted optimal.

The difference from the earlier energy argument is to retain a common short **label block**. Its sites act by translation on a set of auxiliary bases which need not be sites of $P$. An inverse-degree weight lets us pay for rank spreads using the number of active labels, rather than the number of pairs of such labels.

## 1. A small set of auxiliary bases

We may assume $m\ge8g$, since otherwise the trivial bound $m$ suffices. For nonzero $w$ let $r_s(w),r_\ell(w)$ be the short and long multiplicities. By assumption 2, $r_\ell(w)\le4g$: fixing one long pair, any other has its start or end within fewer than $g$ places of that pair's corresponding endpoint, and either index specifies the pair. This already satisfies (1).

Write $J_i=\{j:|j-i|<g\}$, including $i$, and
$$
 C_i=\sum_{k:\,|k-i|\ge2g}\big(\max_{j\in J_i} R(j,k)-\min_{j\in J_i}R(j,k)\big).
$$
We have $\sum_i C_i\le6gmn$. Indeed for fixed $k$ split the eligible $i$ by side of $k$ and residue modulo $3g$, reading outwards. In each class the successive neighborhoods are separated by long gaps and lie at long gaps from $k$. By assumption 1 the rank intervals do not overlap except possibly at an endpoint. Each class therefore contributes at most $n$.

Fix $v\ne0$ and write $r=r_s(v)>0$, with $X=\{i:p_i+v=p_j,\ j\in J_i\}$. Discard $i\in X$ with $C_i>24gmn/r$, losing at most $r/4$ indices. At every remaining $i$ compare it with its translate $j$ on all tests $k$ with $|k-i|\ge2g$. There are at least $m/2$ tests per base. Their total absolute rank difference is at most $6gmn$, so there are at least $rm/8$ retained incidences $(i,k)$ with
$$
 |R(i,k)-R(j,k)|\le24gn/r.
$$
For each put $y=p_i-p_k$. Two ranks determine $|y|^2,|y+v|^2$, so they allow at most two vectors $y$ by subtraction and intersection with a circle. The auxiliary base set $Y$ of such $y$ satisfies
$$
 |Y|\ll gn^2/r,
 \tag{2}
$$
since $gn/r\ge1$. All these occurrences of $y$ are long displacements, from $k$ to $i$.

## 2. Concentrating both ends of a displacement

Call two ordered occurrences $(i,k),(i',k')$ of the same $y$ incompatible when $|i-i'|\ge g$ or $|k-k'|\ge g$. The connector pairs have the same nonzero displacement $w=p_{i'}-p_i=p_{k'}-p_k$. Exactly one is long by assumption 2. This side swap is injective when the two connectors are kept in order. The number of ordered incompatible pairs is at most
$$
 2\sum_{w\ne0}r_s(w)r_\ell(w)\le16mg^2 ,
 \tag{3}
$$
since $\sum_w r_s(w)\le2mg$.

For each $y$ select one representative $(i_y,k_y)$ and retain only occurrences compatible with it. If there are $d_y$ occurrences and $b_y$ incompatible ordered pairs among them, an appropriate representative loses at most $b_y/d_y\le\sqrt{b_y}$ by averaging. By (3) the total loss is at most $4g\sqrt{m|Y|}$. If this bound is at least $rm/16$, (2) gives $r\ll g n^{2/3}m^{-1/3}$, which suffices for (1) since $g\le m\le n$. Otherwise at least $rm/16$ incidences remain. For each $y$, all their first indices lie in $J_{i_y}$ and all second indices in $J_{k_y}$, not merely one of these statements.

Split the second indices into consecutive blocks $A$ of size $g$, shortening the last. Let $Y_A$ be the auxiliary bases used by the remaining incidences with $k\in A$. Since each $J_{k_y}$ meets at most three blocks, $\sum_A |Y_A|\le3|Y|$. Each block carries at most $gr$ incidences. Thus some block has
$$
 I\gg gr\quad\text{incidences},\qquad
 |Y_A|\ll g|Y|/m\ll g^2n^2/(rm).
 \tag{4}
$$
Indeed discard blocks with $|Y_A|>192g|Y|/m$, costing at most $rm/64$ incidences, and average over at most $2m/g$ blocks.

Fix such a block $A$. Its labels are the sites $p_k$ for $k\in A$. A label $k$ is active at $y\in Y_A$ if $(i,k)$ is one of these incidences, necessarily with
$$
 p_k+y=p_i,\qquad i\in J_{i_y}.
$$
There is at most one such $i$ for each $y,k$. In particular the total number of activations is $I$.

## 3. Packing the labels

Set
$$
 H=\frac{mr^2}{gn^2}.
$$
If $H$ is bounded by a sufficiently large absolute constant then $r\ll n\sqrt{g/m}$, as required. By (4) we have $I/|Y_A|\gg H$. Also $I\le g|Y_A|$, hence $H\ll g$.

For each $y\in Y_A$ and test $t$ with $|t-i_y|\ge2g$, use one column per rank cut between the minimum and maximum of $R(j,t)$ on $J_{i_y}$. The number of columns satisfies
$$
 C=\sum_{y\in Y_A} C_{i_y}\le |Y_A|\,24gmn/r\ll g^3n^3/r^2 .
 \tag{5}
$$
At **every** label $k$, active or not, the column tests whether $p_k+y$ is in the disk about $p_t$ with radius strictly between the distances of the two cut ranks. Select each radius away from the finitely many boundary ties. This is a disk test on $p_k$ about $p_t-y$. For two labels active at $y$, since their images are sites in $J_{i_y}$, the disagreements at $(y,t)$ count exactly the absolute difference of their distance ranks at $t$.

By the disk-word packing fact in [1809 §3](https://github.com/blakestone-x/math/blob/b67f8e775f611e5686ab1f57890fa9df47b75574/Erdos-132-convex-lattice/rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.tex), also proved in [1779 §2](../translation-packing-long-gap-energy-1779/theorem.md), for $0<\xi\le1$ the labels split into $O(\xi^{-2})$ classes of Hamming diameter at most $2\xi C$. For $C=0$ start with one class. Take $\xi=C_1/\sqrt H$ with $C_1$ a sufficiently large fixed constant, allowed by the earlier small-$H$ case. Subdivide classes into pieces of at most $\lceil C_2g/H\rceil$ labels. The resulting number of classes is at most
$$
 O(H/C_1^2)+H/C_2\ \le\ I/(2|Y_A|)
$$
for sufficiently large fixed $C_1,C_2$ by (4). Each has size $O(g/H)$ since $H\ll g$. No diameter increases.

## 4. Charging the class pairs

At each $y$ in each class let $d$ be its number of active labels. For $d\ge2$ take every ordered pair of different active labels, with weight $1/d$. The resulting weight is $d-1$ whenever $d\ge1$, hence at least $I/2$ in total by the bound on the number of classes. Pair each weighted choice with every eligible test $t$ at its $y$. This gives total weight $\gg grm$.

For each class choose one fixed representative label, not necessarily active at $y$. For fixed $y,t$, let $a_k$ count disagreements of an active label $k$ with this representative on those columns. By the triangle inequality the weighted sum of absolute rank differences over ordered pairs of active labels is at most
$$
 \frac1d\sum_{k\ne l}(a_k+a_l)\le2\sum_k a_k
$$
for $d\ge2$. Summing over bases and tests, each label pays at most twice its full Hamming distance to the representative. Thus the total weighted width is $O(g\xi C)$. By (5), at least a constant times $grm$ weight has width at most
$$
 W=C_3\,\frac{\xi g^3 n^3}{m r^3}
 \ll\frac{g^{7/2}n^4}{m^{3/2}r^4}
 \tag{6}
$$
with $C_3$ a sufficiently large absolute constant.

There are $O(g^2/H)$ candidate ordered label pairs, because classes have size $O(g/H)$ and at most $g$ labels occur in all. For one fixed pair $k,l$ at one retained $(y,t)$ write $x=p_k+y-p_t$. The ordered ranks give $|x|^2$ and $|x+(p_l-p_k)|^2$. Since the labels differ, they allow at most two vectors $x$. Each such vector comes from a long ordered pair $(t,i)$, since $|t-i_y|\ge2g$ and $i\in J_{i_y}$. This permits at most $4g$ choices of $(t,i)$, each determining $y=p_i-p_k$. There are at most $n(2W+1)$ ordered rank pairs, including ties. Since each weight is at most one,
$$
 grm\ll (g^2/H)\,gn(1+W),\qquad
 r^3 m^2\ll g^3n^3(1+W).
$$
If $W\le1$, this gives $r\ll gn m^{-2/3}$, which suffices since $g^{1/14}\le m^{1/6}$. Otherwise (6) gives
$$
 r^7\ll g^{13/2}n^7 m^{-7/2}.
$$
This is (1) for the short multiplicity, and adding the long multiplicity proves the theorem.

**Scope and reproduction.** The estimate is for displacements under the two order hypotheses; it does not by itself establish a new rate for rare distances. No novelty, external review or formal proof claim is made. Run `python3 -B verify.py` with assertions enabled and compare to [replay.txt](replay.txt). Finite checks include mixed connectors, truncated intervals, label words at nonincident bases, inverse-degree weights, tied ranks, long lifts and the final exponent balance.
