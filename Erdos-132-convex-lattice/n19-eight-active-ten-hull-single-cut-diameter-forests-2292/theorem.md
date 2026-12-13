# Eight active sites and one cut on a ten-vertex hull

**Theorem.** Take nineteen distinct planar sites with exactly ten strict convex-hull vertices. Suppose exactly eight sites occur in diametral pairs. Scale the second-largest distinct distance to one and suppose there is exactly one unit pair between diameter isolates. Unless the nontrivial diameter components are a six-vertex path and a disjoint edge, there are two distinct positive distances each occurring on at most nineteen unordered pairs.

There is no gap assumption. This statement is about the **original** diameter components. It does not cover the excepted graph, a different hull size, or sets without a cut. The two ends of the cut and all eight diameter endpoints are strict vertices, so with this hull and active count existence of a cut would already imply uniqueness.

## 1. Reduction and ledger

Suppose the conclusion fails outside the exception. Write $\mu$ for unordered multiplicity and put
$$
 D=\text{diameter},\quad d=\text{third-largest length},\quad m=\text{minimum length},
 \quad p=D^2-1,\quad \sigma=D-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
By [2199](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md) the diameter graph is a forest, $D>1>d$ exist and $1-d^2<p$. The diameter is rare, so every other distance occurs at least twenty times. There are at most seven lengths below one (**low** lengths), since $9\cdot20>171$. They fit an increasing list of seven positive entries followed by one with successive ratios at most two, by [1319](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) applied to the rich lows, prepending halvings if needed. A pair of length at least one is **high**.

The **active** sites $A$ are the eight diameter endpoints. A diameter neighbor is a **mate**. We name the unique unit pair of inactive sites the **cut**, its endpoint set $C$, and the other inactive sites having a unit partner $E$. Write $I$ for the rest, $B=C\cup E$, $i=|I|$ and $b=|B|=11-i$. A **support** of a member of $B$ is any unit partner. In $E$ it is necessarily active.

Here is the full reduction on the eight active sites, with arbitrary isolates retained throughout. Components are nontrivial and $P_k$ denotes a path on $k$ vertices.

* Four components form a matching, handled by [2072](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/pure-diameter-matchings-all-orders-2072/theorem.md). With three, the orders are $4+2+2$ or $3+3+2$. Three stars, including edges as stars, have at least one star with multiple leaves, so [2183](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md) applies by $1-d^2<p$. The remaining graph $P_4+P_2+P_2$ is [2180](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md).
* With two components, the orders are $6+2,5+3,4+4$. For two stars use [2215](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md). For $P_4$ and a star use [2244](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md). For a tree of graph diameter three on at least five vertices and a star, use [2223](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/two-components-double-star-star-one-jump-2223/theorem.md): the former is a double star with at least three pendants in total, the latter is allowed to be a single edge, the sole cut occupies just one jump, and the required deficit inequality holds. Excluding the stated exception leaves $P_5$ with a leaf inserted at an internal vertex plus $P_2$, or $P_5+P_3$, or $P_4+P_4$. Indeed, on six vertices a tree of graph diameter four consists of a longest path on five vertices and just such an extra leaf.
* With one tree [2244](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md) disposes of graph diameter at most four. We retain graph diameters five through seven.

### Two chains and the pruning convention

Use the actual-site cut geometry of [1960](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2. The cut crosses every diameter and every disjoint unit pair. The actives are strictly exposed by diameter disks, and cut ends by their partners' unit disks. Thus in forward hull order we have two active chains $X,Y$, with one cut end $x$ after $X$ and the other $y$ after $Y$. Label the actives $1,\ldots,8$ in this order. A pair name such as $26$ also denotes the corresponding length when unambiguous.

Each diameter joins the chains; the diameter cells in $X$ by $Y$ are coordinatewise ordered by crossing. Every row and column occurs, so the list starts first-first, ends last-last, and its successive steps are $X,Y,B$ for advancing the first, second, or both coordinates. The letter $B$ in a word is a step, not the site set. A simultaneous step separates components. A run of identical single steps is the fan of a pivot, the common end; its strictly intermediate mates are leaves. Remove just those leaves for the **retained** graph. Each single-step run then becomes one step, and within each component the steps alternate, giving a path. Its order is the number of runs plus two for a nonempty single-step word, and two for an edge. This path is longest: a deleted leaf can only replace a path segment to an end by one edge from an internal vertex. Let $u$ be the number removed. For a connected tree let $r=8-u\in\{6,7,8\}$ denote its retained order.

For the connected graph there are six single steps with at most two repeats of the preceding symbol. Use reversal and exchange of rows to take the lexicographically first representative. With two components put the longer word first by reversal if needed, and start with $X$ by exchanging rows. The word lengths on the two sides of $B$ are $4,0$ with exactly one repeat, $3,1$ with no repeat, or $2,2$ with no repeat. These operations only relabel the two chains (orientation may be reversed).

An active unit pair is a **mark**. Every mark joins the two rows. Against each disjoint noncrossing diameter both diagonals must be diameters: their sum exceeds $D+1$. This supplies the candidate list used below. There are four possible unit **arms** to the cut sites: $x$ to the first of $X$ or last of $Y$, and $y$ to the last of $X$ or first of $Y$, by 1960. Let $f$ be the number of absent arms.

Intersect the eight closed active unit disks to form $K$. It has interior from the midpoint of two inactive sites. By [2255](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2, removed leaves never have a tight disk, each retained center has a positive arc, and no three disks are tight together. These arcs occur in cyclic center order: at a tight point $Z$ of a disk centered at $U$, the reversed normal $U-Z$ strictly exposes $U$ among the centers. Thus every member of $E$ is either a single or a **double** at a transition of two consecutive retained arcs. Each pair of supporting centers occurs at most once since two intersections of unit circles with centers at distance at most $D<6/5$ would be more than one apart (the scale bound is proved next). Both supports must be in one row since both unit edges cross the cut. Thus slots are successive retained centers within a row; all their spans are low. A slot with a common mate is a **seam**, with that mate as pivot. The others are **ordinary** slots. Call a slot selected only when occupied by an actual $E$ double. Let $s,o$ count the selected seams and ordinary slots, and $e$ the marks. The exact unit count gives
$$
       20\le e+(4-f)+1+(9-i)+s+o,\qquad e+s+o\ge6+i+f.       \tag{1}
$$

## 2. Scale and actual readings

Orient the diameter vectors from $X$ to $Y$ in cell order, including the cut at the start and its reverse at the end, starting with the vector from $y$ to $x$. They turn through exactly $\pi$. Indeed for any earlier and later vector before the reversal the determinant has the same strict sign: their ends are in corresponding orders on the two chains, with proper crossing for disjoint cells and the convex angular order for a shared endpoint. The initial cut and its reverse bound this half-turn.

The retained pivot turns $\theta$ are in $(0,\pi/3)$ since the two opposite mates are on the same row and their chord is $2D\sin(\theta/2)<1$. For consecutive turns $a,b$ in a retained path the square across the three-edge path equals $D^2-H(a,b)$, where
$$
     H(a,b)=8D^2\sin(a/2)\sin(b/2)\cos((a+b)/2)\ge p .        \tag{2}
$$
Expand the alternating sum of the three directed vectors. The same identity holds for the two immediately adjacent subturns in split fans at a switch of moving ends; equality means the corresponding hinge is marked. The derivative in $a$ has the sign of $\cos(a+b/2)$, positive here, and similarly for $b$.

Put
$$
 \tau=\arccos((1+1/D)/2),\qquad
 \gamma=\arccos((3-D^2)/(2D)),\qquad \eta=\arccos(1/D).
$$
Here $D\le2$ by comparison through an inactive. We have $ab\ge\tau^2$: $H(a,b)\le H(\sqrt{ab},\sqrt{ab})$ by AM–GM and concavity of $\log\sin t$ in $\log t$ (its derivative $t\cot t$ decreases), and $H(\tau,\tau)=p$. Hence four or six consecutive retained turns have sum at least $4\tau$ or $6\tau$. For five turns the product of the sums at odd and even positions contains four terms at least $\tau^2$ each and two more of product at least $\tau^4$, giving sum at least $2\sqrt6\,\tau$. For three turns the bound is $2\sqrt2\,\tau$ by the same product argument.

At a cut-to-diameter step exchanging heads gives an unchanged sum vector of norm at most two, so the turn is at least $\gamma$. At the vacant step between distinct components the analogous bound is $2\eta$. Thus the following lower bounds on the half-turn give the indicated scales by monotonicity:

| Row | Lower bound | $D$ less than | $w$ less than |
|---|---|---:|---:|
| $r=6$ | $4\tau+2\gamma$ | 1.172 | .195 |
| $r=7$ | $2\sqrt6\,\tau+2\gamma$ | 1.136 | .155 |
| $r=8$ | $6\tau+2\gamma$ | 1.107 | .122 |
| Two components | $2\sqrt2\,\tau+2\gamma+2\eta$ | 1.114 | .130 |

The two-component row uses either the three retained turns of a $P_5$, or the stronger $4\tau$ for two $P_4$ components. The scalar checks in [verify.py](verify.py) use rational lower bounds on these angles by the cosine series and $w^2+\sqrt3w=p$. Also $w<2\sigma/\sqrt3$ by substitution.

### Exact incidence screen

We apply the **local claim** of [1838](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/n19-h9-five-centers-strict-gap-excluded-1838/theorem.md). Read six cyclic active letters $B',P,K',F,Q,R$ in either direction with $B'F,PQ,K'R$ diameters. Extra diameters are permitted. Three real double contacts on the low pairs $B'P,FQ,PK'$ forbid either $B'Q$ or $PF$ from being a mark, provided the three measured sites lie among ten other mutually low sites at distance at most one from each of the six letters. Here take every inactive except one cut endpoint. Use any selected slots and optionally the other cut endpoint when both its arms exist and its support span is low. This gives ten actual sites satisfying the hypotheses, including exactly the stated contacts among the six. No two cut endpoints are used in one reading.

For each word enumerate subsets of candidate marks and double slots, all sixteen arm masks, and every $0\le i\le9-s-o$ satisfying (1). For each cyclic six-subset and reversal test all starting points and exclude a forbidden mark only when the required spans are low and actually available as just described. There are 17 word representatives, 18,824 raw rows and 2,570 after these tests. The executable assertions in the ledger part of [verify.py](verify.py) give the following consequences, not realizability claims:

* Always $i\le2$. With no selected seam the only rows are $XYBXY,XYBYX$, all marks and arms present, $i=0$ and both ordinary slots selected.
* With two components and $i=1,o=0$ or $i=2$, the only rows are $XYYXB,XYXBX,XYXBY$; $i=2$ has $o=1$. In each of the last two words the $P_3$ seam and two $P_5$ seams are selected in these rows.
* With $r=6,i=1$ all four seams are selected; $r=6,i=2$ does not occur. With $r=7,i=2$ only $XYXYYX$ occurs, with all marks and arms and selection string $10111$. With $r=7,i=1$ and a pair of sibling leaves, only $XXYXYX$ occurs, all arms present and selection string among $11011,11101,10101,11001,11010$. The fourth string has all marks.
* With $r=8,i=2$ all arms occur. The selection strings with all marks are $101010,101001,100101,010101$. The other strings and their sole missing marks are $(101011,38),(101101,27),(110101,16)$.

Here a selection string records the occupied seams in retained pivot order, one digit per run and $1$ meaning selected. Siblings are leaves with a common mate.

## 3. Exhaustion

[Selected seams](selected.md) excludes all rows having a selected seam. [No selected seam](ordinary.md) excludes the two remaining incidence rows. This proves the theorem. $\square$

Run **python3 -IB verify.py** with assertions enabled and compare to [replay.txt](replay.txt). The checker is part of the proof. It is an integer and rational certificate of necessary conditions, not a search over possible coordinates. Prior local results are cited at their specific scopes. This is not formal verification, external peer review or a priority claim.
