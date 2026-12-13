# Six equal areas in a square: every perimeter minimizer has the pentagonal-wheel topology

Partition the open unit square $Q$ up to null sets into six measurable sets of area $a=1/6$. Count internal interfaces once, $L=\tfrac12\sum_i P(E_i;Q)$, and denote the infimum by $L_6$.

**Theorem (computer-assisted).** The infimum is attained. Every minimizer has, up to null sets, relabeling and a square symmetry, the following form:

* All six chambers are connected. One is interior, bounded by a five-edge cycle. There are five further edges, one from each vertex of this cycle to a wall.
* One side of the square has two tips, the other three sides one each. Four exterior chambers each occupy one corner, and the fifth meets just one side.
* The ten edges are circular arcs or segments, meet the walls orthogonally and meet at interior triple junctions at $120^\circ$.

This is the contact topology of the numerical candidate of [Cox and Flikkema (2010), Fig. 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). No condition on connectedness, smoothness or the number of components is placed on the measurable competitors. The result does **not** yet identify the minimizing arc parameters, prove mirror symmetry or uniqueness, or give the exact value of $L_6$. The [companion bound](../six-equal-area-square-bounds-and-connected-topology-2377/unrestricted.md) is $2.91\le L_6<2.939984263$.

The proof uses the geometric lemmas and rational certificates of the three earlier notes: [graph-dependent isoperimetry](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md), [finite connected-face topology](../six-equal-area-square-bounds-and-connected-topology-2377/topology.md), and [the seven-core bound](../six-equal-area-square-bounds-and-connected-topology-2377/unrestricted.md). The numerical shape itself is not used for a lower bound. In particular it is essential to justify passage from a result about a finite connected network to one about **every** measurable minimizer.

## 1. The exact area penalty

Temporarily allow unequal areas. Write
$$
 e=\tfrac12\sum_{i=1}^6\big||E_i|-a\big|,\qquad
 \Phi=L+\lambda e,\qquad \lambda=5.70,\qquad t=.006.
$$
Minimize $\Phi$ among all six-label partitions with $e\le t$. Terminating decimals in the proof are exact rationals. The area error $e$ is both the total excess and the total deficit. Changing labels on area $u$ changes $e$ by at most $u$. The penalty coefficient is chosen between two different rates: a lower bound on savings from absorbing small extra components, and an upper bound on the pressure spread of a wheel.

**Finite-network lemma.** Work in the finite class of [the first note, §1](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md), including the piecewise smooth rectifiable version. For each label keep a largest face as core and call all its other faces satellites. Let $z$ be the sum of their areas over the six labels. If $e\le t$ and $\Phi<2.94$, then $z+e<t$. There is a reassignment of the satellites to cores giving a six-face pentagonal wheel and saving at least $\sqrt{\pi z}/4$ in length. If $z=0$ this says the original network is such a wheel. No stationarity assumption is used.

We first show why this lemma suffices. Its proof, with the enlarged mass ranges and new finite checks, is in §§4–7.

### Interior of the area constraint

By compactness of bounded sets in $BV(Q)$ in $L^1$ and lower semicontinuity of relative perimeters, $\Phi$ has a minimizer in the closed constraint $e\le t$. More explicitly a bounded-energy sequence of six indicators has a jointly convergent subsequence, whose almost-everywhere limit still partitions $Q$ and has the limiting masses. By the [exact rational competitor](../six-equal-area-square-bounds-and-connected-topology-2377/upper.py), the minimum is below 2.94. No partition with $e=t$ can have $\Phi<2.94$: the [exact-mass density bridge](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md#5-exact-certificates) applies to its six fixed positive areas, producing generic finite networks with the same $e$ and lengths tending to its length, contradicting the lemma. Thus every minimizer of the penalized problem has $e<t$.

## 2. Regularity and exclusion of extra components

Let $\mathcal E$ be a minimizer of the penalized problem. Reflect the labels evenly into the surrounding eight unit squares in $A=(-1,2)^2$. Regard five labels as chambers of a planar cluster and the sixth as its exterior. Matching traces give no extra perimeter on the reflection lines. Take $r_0>0$ so small that $\pi r_0^2<t-e$.

The reflected cluster is a perimeter $(\lambda,r_0)$-minimizer in $A$. Indeed, let any competing cluster differ compactly inside a ball $B\Subset A$ of radius less than $r_0$. In each tile separately, transport its restriction back to the original square. The area whose label changed is at most $|B|<t-e$, so the resulting competitor is still in the constraint. By minimality in the square, the old relative length in that tile is bounded by the new relative length plus $\lambda$ times the relabeled area there. Sum over tiles and cancel the identical parts outside the ball. The old cluster charges the mirror lines zero perimeter and the competitor's possible extra charges there are nonnegative. This gives
$$
 P(\mathcal E;B)\le P(\mathcal F;B)+\lambda\,\tfrac12
               \sum_{i=1}^6 |E_i\triangle F_i|
$$
for the reflected clusters, precisely the local comparison of [Cicalese, Leonardi and Maggi, (1.12), (1.15), Definition 5.1 and Theorem 5.2](https://arxiv.org/pdf/1409.6652). We may take the competitor unchanged outside $A$.

That theorem gives locally finite $C^{1,1}$ arcs with only triple points at $120^\circ$. At regular points the two sectors have distinct labels; at a triple point the three sectors are pairwise distinct, since every two share a regular arc. Reflection preserves the *individual* labels. A triple point cannot be on a mirror: reflecting its tangent triod exchanges two sectors. At a regular mirror point the tangent line is invariant, and cannot be along the mirror since that exchanges the two labels. Therefore it is perpendicular to the mirror. A square corner belongs to two perpendicular mirrors, so cannot be on the interface at all. Local finiteness on the compact closed square and transversality make the number of wall crossings finite: an accumulation point would be a nontransverse contact or a singular point on a mirror. Thus restriction to $Q$, taking the regular representatives, is exactly a finite network of the type used in the lemma.

Apply the finite-network lemma. If $z>0$, the repaired area error is at most $e+z<t$, but the change in the objective is at most
$$
 \lambda z-\frac{\sqrt{\pi z}}4<0,
$$
since $z<t$ and $\sqrt{\pi t}/4>\lambda t$. This is impossible. Thus $z=0$ and the penalized minimizer itself has the wheel topology.

## 3. The pressure gap forces equality of areas

For a compactly supported smooth vector field inside the square write $b$ for the first derivative of the six areas along its flow, and $l$ for the derivative of length. These are linear in the field. The possible $b$ span (indeed equal) the sum-zero space: on an open subarc of any interface a field can transfer a nonzero first-order area between its two incident labels alone, and the adjacency graph is connected. If $b=0$, the change in $e$ is $o(|s|)$ in flow time $s$; both signs of time are allowed since $e<t$. Minimality forces $l=0$. Hence $l=p\cdot b$ for some six real numbers $p_i$, defined up to an additive constant. This argument does not differentiate a nonsmooth penalty at a zero area error.

For the boundary of chamber $i$ traversed with that chamber on the left, signed curvature on an interface with $j$ is $p_i-p_j$: the first variation of length on a subarc is the integral of signed curvature times outward normal speed, and that of area is the integral of the speed. Testing on arbitrary subarcs gives the identity almost everywhere. Constant signed curvature on a $C^{1,1}$ arc makes it a circular arc or a segment.

If $e>0$ there are an excess chamber $i$ and a deficit chamber $j$. Choose $b=\mathbf e_i-\mathbf e_j$ with all other entries zero. Along this variation the derivative of $e$ exists and equals one, including when other chambers have exact target area. Hence $p_i-p_j=-\lambda$ and the pressure span is at least $5.70$.

To rule this out, denote the interior chamber by $F$ and the single-wall exterior chamber by $S$. Let $\ell_{ij}$ be the length of an interface, zero for nonneighbors. The total turning of each positively oriented Jordan boundary gives
$$
 \sum_j\ell_{ij}(p_i-p_j)=q_i,\qquad
 q_F=q_S=\pi/3,\quad q_{\text{each corner}}=-\pi/6. \tag{1}
$$
Indeed the five triple-point turns of $F$ are $\pi/3$ each. An exterior chamber has two such turns and two right-angle wall-tip turns; each corner chamber has one additional right-angle turn.

For $U_k$ the union of the $k$ highest-pressure chambers, sum (1) over these labels. The flux through the cut is at least its relative perimeter times the drop between pressures of ranks $k,k+1$. Write $r(u)=\sqrt{\pi u}$. Every $k$-label union has area at least $ka-t$. We use the following upper bounds for the successive drops:

1. $\displaystyle \frac{\pi/3}{\sqrt2\,r(a-t)}$. A highest-pressure chamber must be $F$ or $S$, by (1). Reflect in the one wall when needed.
2. $\displaystyle \frac{2\pi/3}{\sqrt2\,r(2a-t)}$. If the cut includes both positive sources, their union meets only one wall. Otherwise the numerator is at most $\pi/6$ and the relative perimeter at least 1 by the square profile, giving a smaller bound.
3. $\displaystyle \frac{\pi/2}{r(3a-t)}$. Positive flux requires both sources plus a corner chamber. A corner incident to the wall of $S$ gives a union with just two adjacent walls, so reflect in both. For a corner on the opposite side, the complement consists of an isolated corner chamber and an adjacent pair, with no shared edge between the singleton and the pair. Their perimeters add and give at least $r(a-t)+1>r(3a-t)$. A zero flux of course forces zero drop.
4. $\pi/3$, since the cut perimeter is at least 1.
5. $\displaystyle \frac{\pi/6}{r(a-t)}$, by the complementary singleton.

The relative profile bounds of 1 use $2a-t>1/\pi$. The sum of the five displayed bounds is below $5.56$ by [tube_guards.py](tube_guards.py), contradicting the required span. Thus every minimizer of $\Phi$ in the area constraint has exact sixths. Since all exact partitions are feasible with $\Phi=L$, the two minima agree, and **every** original minimizer is also a minimizer of this penalized problem. This proves the theorem once the finite-network lemma is established.



## 4. Finite proof: the number of retained faces

For the rest of the argument suppose a finite network satisfies $e\le t$ and $\Phi<2.94$. Set
$$
 d=.04,\qquad b=.107,\qquad h=.008,\qquad
 E=\sum_F\sqrt{|F|}-6\sqrt a,\qquad
 V=\sum_{F\ {\rm off\ the\ walls}}\sqrt{|F|}.
$$
The sums range over connected faces, not labels. We need two weights $u=1/2,1/4$. Write
$$
 c_u=2\sqrt{\pi/4+\arcsin u+u\sqrt{1-u^2}+u^2},\qquad
 w_u=2\sqrt{\pi/2+\arcsin u+u\sqrt{1-u^2}}.
$$
For $J=P+uW$, with $P,W$ the relative perimeter and wall length, the argument of [the first note, §2](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md) gives
$$
 2\Phi+4u\ \ge\ (4c_u+2w_u)\sqrt a+
 w_u(E+3.4e)+(2\sqrt\pi-w_u)V. \tag{2}
$$

Here are the details needed for variable masses. Denote $c_u,w_u$ by $c,w$ temporarily. For one wall and for two adjacent walls use the clipped unit disks centered at $(u,0)$ and $(u,u)$ as in that note. Integrating the quarter disk and the added strips gives the areas $w^2/4,c^2/4$ (the added $u$-square fits as $2u^2\le1$). The flux term is $uW$. A connected face reaching opposite walls has $P+W\ge2$ and $P\ge1$ by the slicing argument there with $a+t$ in place of $a$, since $\sqrt2(1-a-t)>1$. Thus $J\ge1+u>w\sqrt{a+t}$. Off the walls use $2\sqrt\pi$. For successive nested faces $G,H$ meeting just the same pair of adjacent walls, the filling argument there gives
$$
 J(H)\ \ge\ c\sqrt{|H|}+(1-\sqrt2u)\sqrt{\pi|G|}
              \ \ge\ c\sqrt{|H|}+(w-c)\sqrt{|G|}.
$$
Only the outermost of each of the four classes can miss its upgrade from $c$ to $w$. These at most four discounted faces have root sum at most $4\sqrt a+e/(2\sqrt a)$: use the tangent at $a$, ignoring negative deviations, and note that the total positive deviation of face areas from $a$ is at most $e$ since a label of mass at most $a+t<2a$ has at most one face larger than $a$. Sum and use $2\lambda-(w-c)/(2\sqrt a)>3.4w$ to obtain (2). [tube_guards.py](tube_guards.py) checks the strict comparisons, using $u\le\arcsin u\le u/\sqrt{1-u^2}$ at $1/4$ and $\arcsin(1/2)=\pi/6$.

Taking $u=1/2$ gives $D:=E+3.4e<.2121$. For a label of mass $m$ with satellite area $y$, the sum of roots of its faces is at least
$$
 \sqrt m+\frac{2(\sqrt2-1)}{\sqrt m}y\ \ge\ \sqrt m+1.99y.
$$
Indeed use the chord of $\sqrt{m-y}+\sqrt y$ through $0,m/2$, then $m/\sqrt{m-y}$ when $y\ge m/2$, as in [the seven-core note, §1](../six-equal-area-square-bounds-and-connected-topology-2377/unrestricted.md). The six mass roots sum to at least $6\sqrt a-1.25e$ since $1/(2\sqrt{a-t})<1.25$. Therefore $D\ge1.99z$ and $z<b$.

The sum of core deficits from $a$ is at most $z+e$. Concentrating these deficits, and ignoring surpluses, gives a core root sum at least $5\sqrt a+\sqrt{a-z-e}$. Since $1/(2\sqrt{a-b-t})<3.4$, this yields
$$
 D\ \ge\ \sqrt{a-z}-\sqrt a+\sum_{F\ {\rm satellite}}\sqrt{|F|}. \tag{3}
$$
If $z\ge d$, let $X$ be the largest satellite area. If $X\le z/2$ then the satellite sum is at least $\sqrt{2z}$. Substitution in (3) contradicts $D<.2121$ at both endpoints $d,b$, hence on the full interval by concavity. Thus $X>z/2$. If $\eta=z-X\ge h$, the satellite sum is at least $\sqrt{z-h}+\sqrt h$, since $\sqrt{z-\eta}+\sqrt\eta$ increases up to $z/2$. This too contradicts (3) at both endpoints. Consequently $\eta<h$ and $X>d-h=.032$.

In this range retain the six cores and this largest satellite. Any two retained faces each have area at least $d-h$ and have combined area at least $a-t-h$: the largest satellite and its old core have at least this combined mass, and each core of a different label has at least this mass on its own. Therefore two retained faces off the walls would imply
$$
 V\ge \sqrt{d-h}+\sqrt{a-t-d}
$$
by concentrating the pair's mass up to one lower bound. But (3) gives $D\ge\sqrt{a-z}-\sqrt a+\sqrt z>.1476$ throughout $[d,b]$. With $u=1/4$ these two bounds would make the right side of (2) exceed $6.88$, impossible. We have proved:

* For $d\le z<b$, retain seven faces with at most one off the walls, and discard only $\eta<h$.
* For $0\le z\le d$, use the six original cores.

All scalar endpoint tests just cited appear in [tube_guards.py](tube_guards.py).

### A common mass comparison

If repaired masses differ from nominal masses by errors of sum zero and total positive part at most $y$, the same holds after aggregation into any groups. The error polytope is exactly $\operatorname{conv}\{y(\mathbf e_i-\mathbf e_j):i,j\}$ by [the first note, (4)](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md); the nominal entries here all exceed $y$. We use only containment of actual errors in this polytope, not realizability of its extreme points.

The following variant handles unequal nominal groups and surplus mass. Suppose $m_1\le\cdots\le m_f$ is a nominal comparison list of total 1, with every proper initial sum no larger than the corresponding sum of the sorted nominal masses. Form
$$
 m'=(m_1-y,m_2,\ldots,m_{f-1},m_f+y).
$$
The actual masses sorted increasingly, say $v_i$, have each initial sum at least the corresponding initial sum of $m'$: the deficit of any subset is at most $y$. Hence for all $k$ and $s>0$,
$$
 \sum_{i=1}^k\min(v_i,s)
 =\min_{0\le j\le k}\left(\sum_{i=1}^j v_i+(k-j)s\right)
 \ \ge\ \sum_{i=1}^k\min(m'_i,s).
$$
Integrating against $s^{-3/2}\,ds/4$ gives the same initial-sum inequalities for square roots. Pairing decreasing nonnegative coefficients $T_i$ with increasing actual mass roots gives the smallest sum over all pairings, by interchange of inversions. Summation by parts then gives
$$
 \sum_i T_i\sqrt{v_i}\ \ge\ \sum_i T_i\sqrt{m'_i}. \tag{4}
$$
We apply this to the coefficients $2\sqrt{|K_i|}$ in [the convex-body bound (7)](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md). The wall supports are unchanged and still evaluated in their original graph placement. All masses in the comparison lists are affine in the stated parameters. Thus the exact lower bounds, before rounding, are concave on the stated polytopes, and it suffices to check their vertices.


## 5. Excluding the seven-core case

Let $A$ be the largest satellite and $B$ its old core. Take
$$
 x=\min(X,a/2),\qquad
 (x,\ a-x,\ a,\ a,\ a,\ a,\ a)
$$
as the nominal list in order $A,B$, then the other five cores. The retained $A$ has area at least $x$. The total deficits from this list are at most $y=\eta+e$. Indeed, for $X\le a/2$, $A$ is exact, and the deficit of $B$ is bounded by the deficit of its original label plus its other discarded area. For $X>a/2$ both $A,B$ meet their nominal lower bounds since $|B|\ge X$. The remaining labels lose at most their original deficits plus their discarded areas.

Assign all discarded faces to the retained faces, giving the latter distinct labels. First assign every discarded face adjacent to retained faces to one with the greatest shared edge length. Its own original core cannot be among them, so there are at most six choices. Then propagate assignments through shared edges until all faces are assigned. This works by connectedness of the face-adjacency graph. As in [the first repair lemma](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md), deleting interfaces between like labels preserves the finite-network class and gives connected chambers. At least one sixth of the perimeter of the discarded union disappears, so the repaired length satisfies
$$
 L'\le L-r(\eta)/6.
$$
No retained face lost area or wall intervals. The error budget $y$ still holds, and at most one chamber is off the walls.

Use [the component and singleton-bit argument of the seven-core note, §3](../six-equal-area-square-bounds-and-connected-topology-2377/unrestricted.md). To recall it: for a graph component taken alone, its $f$ groups are unions of repaired chambers, and $\sum(f-1)=6$. A component can have at most one off-wall group, and for $f\ge4$ the tree and one-interior lists cover all incidences. Mark bit 1 if $A$ is a singleton group, bit 2 if $B$ is a singleton group. Each occurs in at most one component since the entire relative boundary of such a singleton lies in that component. Every unflagged group has nominal mass at least $a$, since even $A,B$ together have nominal mass $a$.

For $f=2$, both bits cannot occur in one component. Charge length $r(x)$ if $A$ occurs, $r(a-x-y)$ if $B$ occurs, and $r(a-y)$ otherwise, by the square relative profile. For $f=3$, charge the corresponding amount to each group's perimeter and divide the sum by two. Indeed every group has nominal complement at least $a$ in the three-group case. We can use the full $x$ in the $A$ charge because $A$ only gained area, and $a-y\ge x$ throughout the range.

For $4\le f\le7$ use (4) and the graph-dependent convex-body bound. Form $m$ from the flagged masses in increasing order, then $a$'s, putting all remaining surplus on the last unflagged group. Every proper initial sum of this list is a lower bound for the sorted nominal initial sum, as required by (4). A single component has $f=7$, both bits, and no surplus. We use the whole parameter box
$$
 x\in[.032,a/2],\qquad \eta\in[0,.008],\qquad e\in[0,.006].
$$
In units $1/1500$ the endpoint pairs are $(48,125),(0,12),(0,9)$. At each vertex add $r(\eta)/6+\lambda e$ **once** to the sum over all components. All lower-bound terms including this last term are concave, with $y=\eta+e$. Each vertex can use the minimum certified value over the possible graph and bit choices. Indeed for any fixed combinatorics one interpolates its own endpoint bounds, each at least the corresponding minimum.

[tube7.py](tube7.py) verifies the same 1,968 orbits in the seven-core note and all 191 sums for multiple components at each of the eight vertices. It uses the earlier polygons, replacing nine lists with [seven_extra.json](seven_extra.json). For $D_0=10^6$, twice-unscaled body areas $R_i$ in decreasing order and comparison masses $M_i/1500$, the summands in $D_0$ length units are rounded down to $\lfloor\sqrt{2R_iM_i/1500}\rfloor$. Wall maxima are evaluated exactly, and $\pi>3.14159$ is used for perimeter roots. A mass error $e=j/1500$ contributes exactly $3800j$ units of penalty. The [replay](tube7_replay.txt) gives minima $2.943390$ with one component and $2.950903$ with more than one. This excludes $z\ge d$.

## 6. Six cores: charge the absorption by the repaired graph

Here $0\le z\le d$. Use a slightly different assignment to the six cores. Group the satellites into connected blocks by shared edges, regardless of labels. For each such block $U$, choose the core $j$ with the greatest common boundary length, relabel the entire block with $j$ and remove redundant edges. Every block has a core neighbor, and the result consists of six connected chambers. Its length is $L'$, and its errors relative to the six equal targets have total positive part at most $y=z+e\le.046$.

Let $G$ be any supergraph of the actual simple contact graph of the repaired chambers, and put
$$
 m=\max\left(3,\ 1+\max_{j\ {\rm meeting\ walls}}\deg_G(j)\right).
$$
Then
$$
 \Phi\ \ge\ L'+s_m,\qquad s_m=r(z)/m+\lambda e. \tag{5}
$$
To see this, if the receiving chamber $j$ is exterior, then every other core adjacent to $U$ remains adjacent to $j$ along its shared edges with $U$. Thus there were at most $1+\deg_G(j)$ choices, and the saving is at least $r(|U|)/m$ by the relative profile. If $j$ is interior, $U$ touches no wall interval, so its perimeter is at least $2r(|U|)$. There were at most six choices, which again gives the desired saving. All counted block-to-core edges are disjoint across blocks. Summing the roots gives (5), including $z=0$. This also shows why a factor of four can be used for the actual wheel and five for the star. A factor of six is always safe.

### Coarse exclusions

Put $p=r(a)$, $q=r(a-y)$ and $s=s_6$. Apply [the component count in §3 of the first note](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md) with its error variable now $y\le.046<1/20$. The base count is $5+$ the number of components, with an extra unit per interior group; singleton losses total at most $2(p-q)$. In particular:

* Four or more components, or a single one of cycle rank at least three, give $2\Phi\ge7p+2q+2s$.
* Three components, or two including a cyclic one, give
$$
 2\Phi\ge5p+2q+\min(1,r(2a-y))+2s.
$$
Indeed some component has at least three groups, including a nonsingleton containing another component. Both that group and its complement have at least two labels, so replace one of its $p$ charges by $\min(1,r(2a-y))$.
* With two trees use the first note's $1/20$ certificates: $\Phi\ge1.21+1.74$ or $\Phi\ge2.27+q+s$.
* With one component of cycle rank two, if a wall group has no corner in its interval its one-wall reflection adds at least $(\sqrt2-1)q$ beyond its usual charge. Thus $2\Phi\ge6p+(1+\sqrt2)q+2s$.

These concave expressions all contradict $\Phi<2.94$ at the four vertices $(z,e)\in\{0,d\}\times\{0,t\}$ and hence everywhere on that rectangle; see [tube_guards.py](tube_guards.py). What remains is a single component: a six-tip tree, a five-tip one-interior graph, or a four-tip two-interior graph with corner counts $(1,1,1,1)$.

### Convex-body tests

Use exactly the [incidence lists, supergraphs and exceptional cases of the topology note, §2](../six-equal-area-square-bounds-and-connected-topology-2377/topology.md). For each completed graph except the star use (4) with the nominal vector $(a,\ldots,a)$ and error $y=z+e$. Add the term $s_m$ of (5), with $m$ computed from that graph. The resulting lower bound is concave on our rectangle.

For the pentagonal-wheel completion we only need to rule out $z+e\ge t$. The intersection with this half-plane has vertices $(t,0),(d,0),(0,t),(d,t)$. For every other checked completion use the full rectangle, i.e. replace $(t,0)$ by $(0,0)$. [tube6.py](tube6.py) takes the original graphs and polygons with [30 supplemental lists](forced_extra.json). The [endpoint checks](tube6_replay.txt) give the following lower bounds for $\Phi$ on the indicated regions:

| Type | Orbits | Lower bound |
|:--|--:|--:|
| Nonstar tree |163|2.940391|
| One interior, except wheel completion |155|2.941974|
| Two interior |8|3.003290|
| Wheel completion with $z+e\ge t$ |1|2.940316|

In the wheel completion, absence of any exterior diagonal implies the actual network has no fork on any branch, by [the topology note, §2](../six-equal-area-square-bounds-and-connected-topology-2377/topology.md); hence it is itself the stated pentagonal wheel. For the tree exception the three distinct internal splits similarly force the actual star. After excluding this final case we obtain precisely the finite-network lemma: $z+e<t$, a repaired wheel and the saving in (5) with $m=4$.


## 7. Star: signed areas with two errors and a shrinking length cap

Use the star geometry, edge orientations, flux identity, secant estimate (8) and integer score (10) of [the topology note, §§3–5](../six-equal-area-square-bounds-and-connected-topology-2377/topology.md), as extended in [the seven-core note, §2.2](../six-equal-area-square-bounds-and-connected-topology-2377/unrestricted.md). In this case $m=5$ in (5). [tube_star.cpp](tube_star.cpp) subdivides the $z$ range into four closed bands
$$
 \frac{k^2}{400}\le z\le \frac{(k+1)^2}{400},\qquad k=0,1,2,3.
$$
At an endpoint $z=j^2/400$, one has $r(z)/5\ge.0177j$. In particular an improvement would have
$$
 L'\le T/R,\qquad T=\left\lceil(2.94-.0177k)R\right\rceil,\qquad R=2^{22}.
$$

For a tip-to-tip path enclosing $j$ chambers against a wall arc with $c=0,1$ corners, take the lower bound
$$
 \sqrt{(2-c)\pi\left(j/6-(k+1)^2/400-.006\right)}.
$$
All groups have total deficit at most $z+e$; this is the same reflection argument applied to the reduced area. The area in parentheses has numerator $2000j-30(k+1)^2-72$ over $12000$. For two corners retain the lower bound 1. Upper bounds on individual lengths now use the band-dependent $T$.

For clarity, the integer score checked for a box is based on the **nominal** area residuals, while the true edge area vector maps to those residuals plus the chamber errors. Extend the five multipliers $p_i/H$ by zero, with $H=256$, and put $\sigma=\max p_i-\min p_i$. The resulting scalar product of the multipliers with the errors is at least $-(z+e)\sigma/H$. In comparing to the target $2.94$ rather than $T/R$, the worst remaining loss is therefore at most
$$
 (z+e)\sigma/H-r(z)/5-\lambda e+.0177k.
$$
This is convex in $z$ and affine in $e$. At the endpoints the preceding bound on $r(z)/5$ gives the uniform upper bound $\mathcal D/(10000H)$, where
$$
 \mathcal D=\max\{25 k^2\sigma,\ 25(k+1)^2\sigma-177H\}
              +\max\{0,\ 60\sigma-342H\}.
$$
Thus from (10) with the new $T$ subtract
$$
 \left\lceil\frac{XR\,\mathcal D}{10000H}\right\rceil,\qquad X=24H^2R^2.
$$
The positive-score test now implies $L'+s_5>2.94$. The correction is constant throughout each box, preserving separate affinity in all eight coordinates, so vertex tests are still exhaustive. With $\sigma\le16H$, its numerator before division is below $2^{115}$. The other range checks and the two multiplier proposals obey the same bounds as the seven-core note; no quality guarantee on either proposal is needed.

The [integer replay](tube_star_replay.txt) visits 789,645, 715,781, 1,302,113 and 11,859,231 boxes in the four bands, respectively, for a total of 14,666,770. Maximum depth is 60. Every leaf is excluded by a length-interval test or by a strict dual score. This finishes the proof of the finite-network lemma, and with §§1–3 the theorem.

## Reproduction and dependencies

The required earlier files are pinned by [2377.sha256](2377.sha256), whose SHA-256 is
`c184efbb81da7b1787c9f4f775b6798c26010b02877aafe39af1ceb712f67cd0`.
Keep both folders side by side. First check that manifest and run the earlier checks described in [the three](../six-equal-area-square-bounds-and-connected-topology-2377/theorem.md) [companion](../six-equal-area-square-bounds-and-connected-topology-2377/topology.md) [notes](../six-equal-area-square-bounds-and-connected-topology-2377/unrestricted.md). From this folder, in Bash with Python 3 and a GCC-compatible C++17 compiler supporting signed 128-bit integers:

```bash
set -e -o pipefail
here="$PWD"
(cd ../six-equal-area-square-bounds-and-connected-topology-2377/ && sha256sum -c "$here/2377.sha256")
python3 -B tube_guards.py
python3 -B tube6.py | diff -u tube6_replay.txt -
python3 -B tube7.py | diff -u tube7_replay.txt -
tmp=$(mktemp -d)
trap 'rm -f "$tmp/tube_star"; rmdir "$tmp"' EXIT
g++ -O3 -std=c++17 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all tube_star.cpp -o "$tmp/tube_star"
"$tmp/tube_star" | diff -u tube_star_replay.txt -
```

The exact polygon files are inputs, not floating-point search logs. The two Python graph checks reuse the graph generators, polygon hull operations and vertex tests from the pinned folder. They recompute every relevant bound in the enlarged parameter range. No agreement with a numerical optimizer, and no numerical assumption about the true minimizing arc parameters, enters the proof.

