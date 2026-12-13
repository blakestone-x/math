# Eight retained faces: excluding large discarded area

Use [the penalty and finite-network conventions](theorem.md). This file proves the following gate independently of the small-satellite calculation:
$$
 e\le .002,\quad L+9e<3.2808\quad\Longrightarrow\quad z<.045
 \tag{1}
$$
for finite networks. Here $a=1/7$ and $z$ is total area outside one largest face per label. We include equality $z=.045$ on the side to be excluded. The argument uses (1)–(3) and the geometric wall estimates of [2406](../seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md). Lengths and areas are for the unit square.

## 1. One exceptional satellite

Put $u=29/50$, $E=.002$, $d=.045$, $b=.097$, $h_0=.006$ and
$$
 \begin{aligned}
 c&=2\sqrt{\pi/4+\arcsin u+u\sqrt{1-u^2}+u^2},\\
 w&=2\sqrt{\pi/2+\arcsin u+u\sqrt{1-u^2}},\\
 D_*&=\sum_F\sqrt{|F|}-7\sqrt a+5e,\qquad
 V=\sum_{F\ {\rm off\ walls}}\sqrt{|F|}.
 \end{aligned}
$$
Sums are over individual connected faces. We claim
$$
 2(L+9e)+4u\ge (4c+3w)\sqrt a+wD_*+(2\sqrt\pi-w)V .
 \tag{2}
$$
For $J=P+uW$ use the clipped unit disks from 2406, §4, with centers $(u,0)$ and $(u,u)$ instead of $(1/2,0)$ and $(1/2,1/2)$. The disk areas are respectively $w^2/4,c^2/4$ by integrating the circular strips; the added $u$-square fits because $2u^2<1$. The same constant-vector flux computation gives $J\ge w\sqrt{|F|}$ for one wall, $c\sqrt{|F|}$ for just two adjacent walls. For opposite walls the slicing proof gives $J\ge1+u>w\sqrt{a+E}$ since $\sqrt2(1-a-E)>1$. For two nested faces meeting the same adjacent pair, the outer face pays at least
$$
 c\sqrt{|F_{\rm out}|}+(1-\sqrt2u)\sqrt{\pi |F_{\rm in}|}
 \ge c\sqrt{|F_{\rm out}|}+(w-c)\sqrt{|F_{\rm in}|}.
$$
Indeed filling the bounded region on the corner side adds wall length at most $\sqrt2$ times the interior perimeter removed, as in that proof. Thus at most four wall faces miss their upgrades. The sum of their square roots is at most $4\sqrt a+e/(2\sqrt a)$ by the tangent at $a$ and ignoring negative deviations: each label, of mass below $2a$, can have at most one face larger than $a$ and the total such excess is at most $e$. Off the walls keep the full planar coefficient $2\sqrt\pi$. Summing and using $18-(w-c)/(2\sqrt a)>5w$ proves (2).

The strict scalar comparisons here and below are verified in [guards.py](guards.py); it encloses $\arcsin u$ by the first 30 nonnegative Taylor terms with error bounded by $u^{61}/(1-u^2)$ since $\binom{2n}n/4^n\le1$. By (2) and the objective threshold,
$$
 D_*+\frac{2\sqrt\pi-w}{w}\,V<.2095.
 \tag{3}
$$
For each label of mass $m$ with satellite area $y$, its root sum is at least
$$
 \sqrt m+\frac{2(\sqrt2-1)}{\sqrt m}\,y\ \ge\ \sqrt m+2.17y .
$$
For $y\le m/2$ use the chord of $\sqrt{m-y}+\sqrt y$ between 0 and $m/2$. For $y\ge m/2$ each piece has size at most $m-y$ so the root sum is at least $m/\sqrt{m-y}$. The latter convex function agrees with the chord at $m/2$ and has larger derivative there. The seven label roots sum to at least $7\sqrt a-e/(2\sqrt{a-E})$. Hence $D_*\ge2.17z$, so $z<b$.

The core deficits from $a$ sum to at most $z+e$. Ignoring positive deviations and concentrating these deficits gives a root sum at least $6\sqrt a+\sqrt{a-z-e}$, by convexity of $\sqrt a-\sqrt{a-y}$. Since $1/(2\sqrt{a-b-E})<5$, we obtain
$$
 D_*\ge \sqrt{a-z}-\sqrt a+\sum_{F\ {\rm satellite}}\sqrt{|F|}.
 \tag{4}
$$

Suppose now $d\le z<b$, and write $X$ for the largest satellite area. If $X\le z/2$, the last sum is at least $z/\sqrt X\ge\sqrt{2z}$. The resulting lower bound in (4) exceeds $.2095$ at $d,b$ and hence throughout by concavity. Therefore $X>z/2$. Write $\eta=z-X$. If $\eta\ge h_0$, the satellite sum is at least $\sqrt{z-\eta}+\sqrt\eta\ge\sqrt{z-h_0}+\sqrt{h_0}$ by monotonicity up to $z/2$. Again the resulting lower bound exceeds $.2095$ at both endpoints, impossible. We conclude
$$
 \eta<h_0,\qquad X>d-h_0=.039 .
 \tag{5}
$$

Retain the seven cores and this largest satellite $A$. Denote its old core by $B$, so $|B|\ge X$. Each of the other six cores has area at least $a-E-h_0$. Three retained faces off the walls would imply
$$
 V\ge 2\sqrt{d-h_0}+\sqrt{a-E-h_0}.
$$
But (4) already gives $D_*\ge\sqrt{a-z}-\sqrt a+\sqrt z>.1469$ at the endpoints and hence throughout. Combined with (3) the displayed bound on $V$ is impossible. Thus at most two retained faces are off the walls.

## 2. Repair, flags and comparison masses

Treat the eight retained faces as distinct labels. Assign each discarded face adjacent to a retained face to the retained neighbor with greatest shared edge length. Its original core cannot be one of those neighbors, so there are at most seven choices. Propagate assignments through shared edges to the remaining discarded faces. Face adjacency is connected; deleting like-label interfaces preserves trivalence up to bends and gives eight connected faces, each containing its old retained part and all its wall intervals. At least one seventh of the perimeter of the discarded union has disappeared. Consequently, writing $L'$ for the new length and $r(s)=\sqrt{\pi s}$,
$$
 L+9e\ge L'+r(\eta)/7+9e .
 \tag{6}
$$
The square profile of 2406 applies since $\eta<.006$.

Put $x=\min(X,a/2)$, $y=\eta+e$. Use the nominal list in order $A,B$ and then the six other labels:
$$
 (x,\ a-x,\ a,\ a,\ a,\ a,\ a,\ a).
$$
The actual $A$ has at least $x$; total deficits from this list are at most $y$. Indeed if $X\le a/2$ then $A$ is initially exact and $B$ loses at most its original label deficit and its other discarded pieces. If $X>a/2$ both $A,B$ meet their nominal lower bounds. The six other labels lose at most their deficits and discarded areas. Absorbing discarded faces never decreases a retained area. Deficits still sum to at most $y$ after any grouping. We can work on the closed box
$$
 .039\le x\le a/2,\qquad 0\le\eta\le .006,\qquad 0\le e\le .002.
 \tag{7}
$$

Take the components of the new interface graph separately as in 2406, §2, each with $m$ groups. Now $\sum(m-1)=7$. For each component use a two-bit flag $b$ with bit 1 if $A$ occurs as a singleton group and bit 2 if $B$ does. Each bit can occur in at most one component, by the singleton observation in 2406, §2.1. Every group not so flagged has nominal mass at least $a$: $A$ and $B$ together already have that nominal mass. Every off-wall group contains only repaired off-wall faces, so a component has at most two such groups.

**Two groups.** Both bits cannot occur together. The square relative bound gives the following costs for an entire two-group component:
$$
 C_2(0)=r(a-y),\qquad C_2(1)=r(x),\qquad C_2(2)=r(a-x-y).
$$
Indeed $A$ loses nothing and the complementary sides of a flagged cut have ample area. All arguments are below $1/\pi$.

**Three groups.** Set $U=x$ if bit 1 occurs and $a-y$ otherwise, and set $V'=a-x-y$ if bit 2 occurs and $a-y$ otherwise. A valid cost is
$$
 C_3(b)=\tfrac12\big[r(U)+r(V')+r(U+V')\big].
$$
The two smaller areas dominate $U,V'$ in increasing order: each flagged singleton has the indicated lower bound, other groups have at least $a-y$, and both indicated bounds are at most $a-y$. The two smaller areas are at most $1/2$ individually. The largest is at least $1/3$ and its complement at least $U+V'\le2a<1/\pi$. Apply the square profile to the three groups and divide by two. Using $y$ twice here for two different lower bounds only weakens them; no extra saving is counted.

**At least four groups.** Form a nominal comparison list by including $x$ for bit 1 and $a-x$ for bit 2 when present, followed by $a$'s up to $m-1$ entries and a last entry bringing the sum to one. The last entry is at least $a$, since such a flag pattern leaves the remaining groups of nominal masses at least $a$. At $m=8$ there is one component with both flags. At $m=7$ the total excess above the $a$ baseline in the unflagged groups is nonnegative even with both flags absent. To account for errors, subtract $y$ from the first entry **other than flagged $A$**, add $y$ to the last and sort increasingly. Call the result $b_1,\ldots,b_m$.

Every initial sum of this corrected list is no larger than that of the increasingly sorted actual masses $v_i$. For the nominal list this follows by the singleton lower bounds and placing all surplus last; for any proper prefix of size at least two the $-y$ debit has been included. Sorting cannot increase this prefix sum. For a prefix of size one when $A$ is flagged, use that $A$ has at least $x$ and all other groups meet their nominal lower bound less $y$. Otherwise the first entry itself bears the debit. This proves the comparison including reordering when the two smallest values cross.

For nonnegative coefficients $T_i$ the comparison implies
$$
 \sum_i T_i\sqrt{\text{actual area of group }i}
 \ \ge\ \sum_i T_i^\downarrow\sqrt{b_i},
 \tag{8}
$$
where the coefficients on the right are sorted decreasingly. To verify this, first pair in opposite order by swapping inversions. The initial-sum comparison survives square roots: for every $s>0$,
$$
 \sum_{i\le k}\min(v_i,s)=\min_{0\le j\le k}
 \left(\sum_{i\le j}v_i+(k-j)s\right)
 \ge \sum_{i\le k}\min(b_i,s),
$$
and integrating against $s^{-3/2}\,ds/4$ gives the required root sums. Apply summation by parts with decreasing coefficients. Use (8) for $T_i=2\sqrt{|K_i|}$ in the component bound (3) of 2406. The wall charges and the incidence graph remain in their original placements; only the mass comparison uses rearrangement.

## 3. The exact tables for the eight-face exclusion

For fixed bodies, the right side of (8) is the minimum over permutations of sums of nonnegative multiples of square roots of positive affine masses on (7), hence concave. This is why only the eight vertices of that box need checking, even where mass order changes. All terms $C_2,C_3$ and $r(\eta)/7+9e$ are also concave. Terminating decimals here are exact.

**Components with four through six groups.** The checker obtains the following length floors independently of the rest of the configuration:

| $m$ | no flags | $A$ only | $B$ only | both |
|--:|--:|--:|--:|--:|
|4|1.60|1.40|1.50|1.35|
|5|2.06|1.88|1.95|1.83|
|6|2.50|2.32|2.40|2.27|

The bodies satisfy all pair constraints even on the **complete** contact graph. For any case whose group counts are at most six, enumerate every nondecreasing count list with $m\ge2$, $\sum(m-1)=7$. Assign each singleton bit to at most one component, including the possibility of no assignment, forbidding both flags on a two-group component. Add $C_2,C_3$ or the displayed floor for each, and add $r(\eta)/7+9e$ **once**. The 2,504 tests over these lists, choices and box vertices all give at least $3.287906>T$.

**Seven groups.** The only count list containing a seven is $(2,7)$. Given flag $b$ for the seven-group component, use the minimum of $C_2(b')$ over the following allowed supersets of two-group flags:
$$
 \begin{array}{c|cccc}
 b&0&1&2&3\\\hline
 b'&\{0,1,2\}&\{0,2\}&\{0,1\}&\{0\}.
 \end{array}
$$
This is exactly the prohibition on reusing a singleton bit. In particular, a seven-group division of eight faces has one double group. If neither $A$ nor $B$ is a singleton in that division, the two must be grouped together. The two-group component lies in the double group and cuts one of its two faces off from all the others, so **either $A$ or $B$ can be its singleton**. Flag zero is then an additional harmless relaxation, not the only charge. The [pre-freeze correction record](correction.md) explains this point and pins the four replaced lists. This minimum of concave lower bounds is concave. The test adds it and the saving and penalty once to the seven-group bound, using bodies with all pair constraints. It gives $T$ or more.

**Eight groups.** There is one component, with both $A,B$ singleton flags. For $k=8,7,6$ wall groups respectively there are $0,1,2$ interior groups. Use the disk triangulations of 2406, §3. The checker keeps every rooted graph for every representative of the corner word up to dihedral symmetry. It tests $29\cdot132+20\cdot330+16\cdot1008=26556$ combinations. Some lists of bodies cover several graphs: for each list the code computes all its allowed pairs by testing all squared vertex distances, then requires that every generated graph be a subset of the allowed pairs of at least one list. Every list used satisfies the lower bound with the saving and penalty from (6) added once.

In all cases with $m\ge4$, the wall words allow every weak composition of four corners up to rotation and reversal, with $m,m-1$ or $m-2$ wall groups. Even when $m=4$ and there are only two wall groups the word argument applies: the component then meets the wall and has two tips. No triangulation assumption is needed in the complete-graph tests.

**Arithmetic.** [eight.py](eight.py) uses the scale $D=10^6$ and mass denominator 7000. Endpoints of $(x,\eta,e)$ are $(273,500),(0,42),(0,14)$ in those units. For twice-unscaled polygon areas $R_i$ in decreasing order and comparison mass numerators $M_i$ in increasing order, each contribution before wall charges is rounded down to $\lfloor\sqrt{2R_iM_i/7000}\rfloor$ in length units. Perimeter roots use $\pi>3.14159265$ and integer square roots. The files `big4.jsonl` through `big8.jsonl` contain 900 lists of integer polygons indexed by group count, number off the walls, singleton bits and corner word. The [replay](eight.txt) checks every required case.

Thus the cost in (6) contradicts the strict objective threshold in all cases, giving (1).

