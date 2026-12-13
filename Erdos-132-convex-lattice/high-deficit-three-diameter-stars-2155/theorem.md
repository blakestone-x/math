# Three diameter stars in the high-deficit regime

Let $S$ be $n\ge5$ distinct planar points. Scale the three largest distinct lengths to
$D>1$, $1$, $d$ in descending order, write $\mu$ for unordered multiplicity and assume
\[
                   \delta=1-d^2\ \ge\ p=D^2-1.
\]
The diameter graph has the points as vertices and the pairs at $D$ as edges.

**Theorem.** If the diameter graph is a forest with exactly three nontrivial components and ordinary matching number three, then at least two distinct realized lengths occur on at most $n$ pairs each.

Equivalently, the nontrivial components are three stars, allowing single edges. Indeed each tree contributes exactly one matching edge, so has no three-edge path. Isolated vertices and the number of unit pairs between them are unrestricted. The equality $\delta=p$ is included. This is a scoped result on Erdős–Pach #132, not a theorem for all diameter graphs.

Since $D$ is rare, assume $N=\mu(1)>n$. If the stars are all edges, use [2072](../pure-diameter-matchings-all-orders-2072/theorem.md). In all other cases we give a second witness: the minimum in a selected case, $d$ in the unselected case with a cut or $n>18$, and a possibly different rank via small-order classification otherwise. The proof uses the exhaustive **necessary** incidence masks of [filters.md](filters.md), not a Euclidean realization search.

## 1. The unit account

Here are the consequences of [2101, §§1–2](https://github.com/blakestone-x/math/blob/e9123b68d19f9dfb5bf0d502dd8354751122d693/Erdos-132-convex-lattice/high-deficit-forest-induced-budget-2101/theorem.md) and its [geometry](../high-deficit-forest-induced-budget-2101/geometry.md) used below. Call the diameter endpoints $\mathcal A$ active, the inactive sites having a unit partner $\mathcal B$, and the rest $I$. Use lower-case $a,b,i$ for their sizes. The unit pairs within $\mathcal B$ are **cuts**, $C$ denotes their participants, $E=\mathcal B\setminus C$, and $c=|C|$, $e=|E|$. The polygon $\mathcal H$ on $\mathcal A\cup C$ is strictly convex in its inherited cyclic order. All its vertices are strictly exposed even in $S$.

In the active order the six nonempty blocks $W_0,\ldots,W_5$ are cyclic. Each $W_j$ faces $W_{j+3}$: one block is the center, the other its ordered leaves, with the same convention for an edge. These are exactly the diameters, complete across each opposite block pair. This is the active staircase of 2101: all the single steps in a star change the same coordinate, with an ordinary (both-coordinate) jump to the next component.

Index the three ordinary jumps by $j=0,1,2$. At one jump let $X,Y$ be the last site of $W_j$ and the first of $W_{j+1}$, and $L,M$ the corresponding sites three blocks later (subscripts modulo six). Thus $XL=YM=D$. The only possible active units are the two **legs** $XM,YL$ per jump; stars have no turn diagonals.

* An occupied jump has nonempty cut lists in the gaps $X,Y$ and $L,M$. Write them as $Z_1,\ldots,Z_s$ and $T_1,\ldots,T_r$ respectively in cyclic order. Cut cells $(u,v)$ with $Z_uT_v=1$ run from $(1,1)$ to $(s,r)$ by increasing one index by one, or both by one. There are $s+r-1$ cuts minus the number of simultaneous steps. Neither leg is unit. The only possible active contacts of the lists are
\[
                         LZ_1,\ MZ_s,\ XT_1,\ YT_r.                 \tag{1}
\]
* A vacant jump has neither list. Every cut and every active-to-cut unit is accounted for in the occupied jumps. Write $q$ for the number of occupied jumps.
* A point of $E$ has either a single active unit support or two (a **junction**). The latter are consecutive active sites after suppressing leaves between the two extremes of a fan. At a vacancy at most one of the two gaps carries a junction; an occupied jump carries none. A junction within a fan (a **selected** center) requires exactly two leaves. A selected center has neither active nor cut unit contacts.

Subtracting one unit per site of $\mathcal B$, each ordinary jump contributes at most three: two legs and one junction in a vacancy, or four contacts less at least one cut component in an occupation. A selection loses one on each adjacent jump at the selected endpoint, with distinct debits even for two selections on the same jump, by 2101 §2. It returns one junction on its own seam. If $f\ge1$ stars are not edges, $k$ counts their leaves beyond two apiece, and $s_*$ centers are selected, then for an integer $\lambda\ge0$
\[
   N-b=9-s_*-\lambda,\qquad a=6+f+k,\qquad
                         f+k+s_*+i+\lambda\le2.                  \tag{2}
\]
The last inequality is $N>n$. With no selections, $\lambda$ counts exactly the missing legs and junctions in vacancies, missing contacts (1) and simultaneous steps in occupations.

## 2. A selected center

Here $f=s_*=1$, $k=i=\lambda=0$. For any three stars one has $D\le 2/\sqrt3$: choose one diameter in each. Some two have unoriented gap $g\le\pi/3$. Orient their vectors with that angle and exchange heads. The sum is unchanged and the exchanged pairs are not diameters, hence $2D\cos(g/2)\le2$.

Use [2106, Theorem 1, case 1](https://github.com/blakestone-x/math/blob/7ae0ead15af2076c8516f727b1f456f18850e06d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md). The diameter graph is a forest, $D<5/4$, $i=0$, and selection supplies a minimum distance at most
\[
                 w_*=\sqrt{D^2-1/4}-\sqrt3/2
                     =\frac{p}{\sqrt{D^2-1/4}+\sqrt3/2}.
\]
We verify the only sibling separation required. Let $X,Y$ be the two leaves, $U$ their center. At the jump bordering $X$ the sole loss is the leg or contact at $U$. Thus $X$ has a unit neighbor $W$ either across that vacant jump or in its opposite cut list. We have $UW\le1$ and $YW\le d$: $W$ is neither a mate nor an allowed contact of $Y$ by §1 (the two leaf ends border different jumps).

If $y=XY\le w_*$, put $X=(-y/2,0),Y=(y/2,0),U=(0,G)$, where $G=\sqrt{D^2-y^2/4}>1$ as $w_*<\sqrt p$. Subtract the two squared distances at $W$ to obtain
$W_x\ge p/(2y)>\sqrt3/2$. Then $WX=1$ gives $W_y<1/2$, whereas $UW\le1$ gives $W_y>1/2$. This contradiction proves $XY>w_*$. The cited theorem now gives rarity of the minimum.

## 3. Unselected profiles

From now on $s_*=0$. The complete table from (2), up to cyclic rotations, reflections and renaming, is below. Each string is one block; the lower-case site names in the table are labels, not cardinalities.

| mask | six blocks | $\lambda$ | $i$ |
|:--|:--|--:|:--|
| F | PQ, A, B, U, a, b | 0 | 0 or 1 |
| F- | PQ, A, B, U, a, b | 1 | 0 |
| G | PjQ, A, B, U, a, b | 0 | 0 |
| H | PQ, RS, B, U, V, b | 0 | 0 |
| K | PQ, V, B, U, RS, b | 0 | 0 |

Indeed $f=1$ permits one extra leaf, one unsupported site, one unit loss, or none of these. With two forks and one edge the two leaves-blocks are either one or two steps apart up to reversal. There is no third fork.

**Removal of the extra leaf G.** The intermediate leaf $j$ has no unit partner by §1, including strict slack in the inactive unit-disk intersection by 2101 geometry §1. For $Z\notin\{j,U\}$,
\[
              Zj<\max(ZP,ZQ)\le1.
\]
Indeed $P,j,Q$ are on the short radius-$D$ arc about $U$, and the disk of radius $\max(ZP,ZQ)$ at $Z$ cuts that circle in a shorter-than-semicircular arc containing $P,Q$. Thus $Zj=d$ requires $ZP=1$ or $ZQ=1$. At $P$ there is at most one such $Z$: it is on the inner side of $Pj$, and the cosine law fixes it from $ZP=1,Zj=d$. For polygon vertices this side condition is immediate; for $Z\in E$ it follows from the common witness $U$ (at $D$ from $P,j$, within one of $Z$): an outer or on-line $Z$ would have $ZP<Pj<1$ by the side comparison in [filters §1](filters.md). Reflect at $Q$. So deletion loses no unit and at most two $d$-pairs. The remaining configuration has profile F with $i=0$; the same cut and support data survive. If no $d$-pair survives, $\mu(d)\le2$. Otherwise the ranks and $\delta\ge p$ survive literally, so the stronger F estimate below suffices after restoring $j$.

## 4. Bounds and completion

For F, F-, H and K let $e'\le e$ count all junctions and at most two singles per active support, as in [filters §2](filters.md). First omit any $I$ site from the **pair count**, not the metric hypotheses. The following bounds are proved in [filters.md](filters.md), including the exhaustion by [verify.py](verify.py).

* If $q>0$, the number of $d$-pairs among $\mathcal H\cup E$ is at most $a+c+e'-r_*$, where $r_*=0$ except in F. In F it is $2$, raised to $3$ for the mask with only jump 1 occupied, and junctions on the $U,a$ and $B,U$ gaps of jumps 0 and 2.
* If $q=0$ the respective absolute bounds in F, F-, H and K are $13,18,16,14$.

### The unsupported point in F

Only F can contain such a point $O$. It sees no $E$ point at $d$. Indeed every junction uses either $U$ or a singleton block with a singleton opposite, and all singles are at $U$ by [filters §2](filters.md). At such a supporting vertex both polygon unit arms occur, strictly bracketing the $E$ point on the support circle. Every point of that list is within $d$ of $O$, so the interior of the list cannot attain $d$.

If $q>0$, any list of at least four $d$-neighbors of $O$ has two or more interior members by the middle test in [filters §3](filters.md). They must be active, with no inactive unit partner, and each of their diameter mates must see the **entire list** at distance at least one. Only $U$ has four or more high polygon neighbors (two mates and two unit arms). Thus there are at most four neighbors; four require both $P,Q$ as interior members with no inactive unit partner. Their jumps 2 and 0 must both be vacant and the junctions must avoid these two leaves. Hence jump 1 is occupied and the two junctions are precisely the exception with $r_*=3$. In all cases $O$ contributes at most $1+r_*$, as required.

If $q=0$, $O$ has at most five $d$-neighbors. Indeed $d>D/\sqrt3$ by filters §1. Neither $U,P,Q$ nor $U,A,b$ fits on its $d$-circle: the former has circumradius $D^2/(2\sqrt{D^2-PQ^2/4})\le D/\sqrt3$, and the latter is a unit equilateral triangle. Thus six neighbors would be all the active vertices except $U$. In their inherited cyclic order the chords $PB,Ba,aQ$ all have length one. Each has minor angle $\beta<2\pi/3$ as $d>1/\sqrt3$. In the polygon direction each corresponding circular arc is minor: its complement contains another one of those unit chords, strictly shorter in angular span than the complement. But the directed arcs $P$ to $B$, $B$ to $a$, $a$ to $Q$ concatenate to a full turn plus the positive arc $P$ to $Q$, contradicting $3\beta<2\pi$.

### Conclusion

With cuts, $\mu(d)\le n$ including $O$ if present. In G the F bound on $n-1$ sites saves at least two before restoring at most two pairs. Without cuts, $\mu(d)\le18$ in all profiles, including at most $13+5$ in F and $13+2$ in G. This suffices for every $n>18$, regardless of how many nonextreme singles were omitted from the masks.

For the remaining no-cut sizes we use the following finite inputs. Through $n=16$ the argument in [1937, finite, through “Orders 14 through 16”](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/finite.md) requires only at least two diameter pairs: if there were no other rare length, at most $1+\lfloor(n-3)/2\rfloor$ lengths could occur in total. The cited sections exhaust that range by the Erdős–Fishburn and Amit–Claude classifications (the latter a preprint, not reverified here). There are at least three diameter pairs here. We do **not** use that note's four-endpoint deletion argument for the next orders. Instead use the general [17-site result, 992](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/notes/Fathom-proof-batch-2026-12-11-992utc.md) and [18-site result, 1013](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/n18-complete-1013/theorem.md) directly. The arithmetic masks here are independent of those classifications and do not certify them. This completes the theorem. $\square$
