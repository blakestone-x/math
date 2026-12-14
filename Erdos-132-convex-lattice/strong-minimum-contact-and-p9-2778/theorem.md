# A short-minimum contact bound for planar diameter forests

Let $S$ have $n$ distinct planar sites and at least two positive distances, normalized so that the largest two are $D>1$ and $1$. Write $m$ for the minimum and call a distance rare if it occurs on at most $n$ unordered pairs. Assume the original diameter graph is a forest. Let $I$ be its number of isolates and $f_v$ the number of original degree-one vertices adjacent to $v$.

**Theorem A.** If $m<D-1$, then
$$
 \mu(m)\le c(I)+\sum_v (f_v-1)_+,\qquad
 c(0)=0,\quad c(j)=\left\lfloor3j-\sqrt{12j-3}\right\rfloor\ (j\ge1).
$$
When the right side is at most $n$, both $m$ and $D$ are rare. This holds at all orders, with or without unit pairs between isolates. If $u_*$ is the total number of strictly intermediate fan mates and $s_*$ the number of original star components on at least three vertices, the sibling sum is also at most $u_*+s_*$.

**Theorem B.** Suppose $n=21$, there is one nontrivial diameter component and its retained extreme-mate path (after suppressing just strictly intermediate mates) has $r$ vertices. If $m<D-1$, the original set has two rare distances when $r\ge10$ (with or without unit pairs between isolates), or when $r=9$ and no unit pair joins two isolates. There is no palette hypothesis, and neither theorem treats $m=D-1$ or the larger minimum region.

## 1. Original minimum contacts

If $AB=m$ and $A$ has a diameter mate $C$, then $BC\ge D-m>1$, hence $BC=D$. Symmetry shows that $A,B$ have the same nonempty mate sets. Two shared mates give a cycle, so they are true leaves of a unique common pivot. Diameter mates of a pivot occupy a closed arc of angle at most $60^\circ$: pairwise minor separations are at most $60^\circ$, and lifting around one ray puts the extremes at separation at most $120^\circ<180^\circ$, necessarily at most $60^\circ$. Chords increase strictly along this short arc, so minimum pairs of its $f_v$ true leaves join consecutive leaves, at most $(f_v-1)_+$. All other minimum pairs involve two isolates. The radius-$m/2$ disks at the isolates have disjoint interiors and touch precisely at these pairs; [Harborth][harborth] gives $c(I)$. The forest also makes $D$ rare.

For the optional restatement, disjoint diameters cross properly: endpoints of a diameter are strictly exposed in its direction, and if two disjoint diameter chords were opposite sides rather than the diagonals of their convex quadrilateral, its strict diagonal sum would exceed $2D$. A strictly intermediate mate in a fan is a true leaf, since any other diameter from it would have to exit the angular sector of the two extreme spokes across both boundary rays, impossible for a segment starting strictly inside. At a pivot with at most one true retained extreme leaf, the debit $(f_v-1)_+$ is therefore paid by its strictly intermediate mates. If both extremes are true leaves, all its mates are leaves and its component is an original star, with exactly one extra debit (the one-edge component gives no extra debit). Summing proves the restatement and A.

In B let $u$ be the number of suppressed original leaves. The retained induced path is the original caterpillar spine extended by its extreme leaves [2265 §1][rows]. If $r\ge4$, its endpoints are its only possible retained true leaves and have different pivots, so $(f_v-1)_+$ is at most the suppressed leaf count there. Thus $\mu(m)\le u+c(21-r-u)$. For $r\ge10$ this is at most $\max_{0\le j\le11}(11-j+c(j))=21$, proving the first case.

## 2. Retained nine-vertex path, no cuts

Assume both the unit and the minimum have at least 22 pairs; otherwise one of them together with the diameter suffices. Put $w=\sqrt{D^2-1/4}-\sqrt3/2$. Use [2265 §§1–2][rows] before its minimum assumption: the retained active unit disks contribute positive arcs in retained order, every selected twice-supported isolate is an actual junction between two consecutive retained centers, and it has only those two supports. Keep all seven seams and both ordinary gaps. At a selected seam the isolate is at distance $\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w$ from its pivot because the retained span $z<1$; the other unit intersection fails the pivot disk.

Let $i$ be the number of unsupported isolates, $J$ the actual selected-junction count and $e$ the actual active unit count. The original rolling word has six possible internal switch marks, possibly involving suppressed mates, and two actual closing legs. Thus $e\le8$. The exact original no-cut count is $\mu(1)=e+12-u-i+J$. In particular
$$
 e+J\ge10+u+i,\quad J\ge2+u+i,\quad J+i\le12-u,\quad u+i\le5.
$$

**Scale.** There are seven positive turns $\theta_1,\dots,\theta_7<\pi/3$ of the successive retained diameter vectors. An actual three-edge chord of consecutive retained vertices is at most one (a diameter would make a cycle). For each adjacent pair $x,y$, [2265 §3][rows]'s alternating-vector identity gives $8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge D^2-1$. This expression is at most its value at $x=y=\sqrt{xy}$ by AM–GM on the cosine argument and concavity of $\log\sin t$ in $\log t$ (the derivative $t\cot t$ decreases). Its diagonal expression $4D^2\cos x(1-\cos x)$ is increasing for $0<x<\pi/3$. Hence $xy\ge\tau^2$, where $\tau=\arccos((D+1)/(2D))$. The weights $(3,1,2,2,1,3)/12$ on the six adjacent products give marginal weights $1/4$ at each odd turn and $1/3$ at each even turn. Weighted multiplication and AM–GM give $\sum\theta_j\ge2\sqrt{12}\tau$.

The angular gap between the last diameter vector and the reversed first costs at least $2\psi$ with $\psi=\arccos(1/D)$: their vector sum exchanges heads into the two actual closing legs, each at most one. Both end spokes are original extremes. Thus $2\sqrt{12}\tau+2\psi\le\pi$. At $D=223/200$, the alternating cosine bounds give $\tau>161/500$, $\psi>229/500$ and $2(433/125)(161/500)+2(229/500)>22/7$ with $\sqrt{12}>433/125$. Both angles increase with $D$. It follows that $D<1.115$ and, by $w^2+\sqrt3w=D^2-1$, that $w<.131$.

**Pin debit.** By A, $u\ge2$ is impossible: $u+c(12-u)\le21$ for $2\le u\le5$. Let $B$ be the $b=12-u-i$ supported isolates. Each is strictly exposed among the inactive sites by its supporting unit disk. In the minimum graph on inactive sites its rays are in a strict open semicircle and at least $60^\circ$ apart, so its degree is at most three. The local support-normal argument of [2249 §2][normal] applies to the original support centers and pins: all isolates are within one of those centers, their centers are at mutual distance at most $D$, and $D+3m<\sqrt3$ here. In particular each pin has at most three minimum contacts to $B$, and the pins attaining three are independent in the pin minimum graph. No cut enters these local facts.

If $K$ is the number of pin minimum edges, $T$ their minimum vertex-cover size, and $C$ the number of pin-to-$B$ minimum contacts, then $C\le3i-T$. The supported degree bound gives at most $\lfloor(3b+C)/2\rfloor+K$ inactive minimum pairs. If $i\le3$, adding the at most $u$ active minima gives at most $\lfloor3(12-u)/2\rfloor+3+u\le21$ for $u=0,1$. At $i=4$, $K\le5$, and $K\ge4$ requires $T\ge2$. For $u=1$ use $b=7$: $K\le3$ yields at most 19 inactive minimum pairs, and $K\ge4$ gives at most 20. For $u=0$ use $b=8$: $K\le4$ gives at most 21. The only remaining four-pin possibility forces $K=5$ and $C=10$, so two pins attain three contacts each and are the opposite, nonadjacent rhombus apices. The strict normal-arc contradiction of [2749 §2][rhombus], starting after its cut-dependent count and using only those two exact apex roles, eliminates it: the three supported rays at each apex and its two shared pin neighbors force a common short normal arc to contain the outward perpendicular to its shared base. The two required directions are opposite, but all six support normals lie in one arc shorter than $120^\circ$ since $D+(2+\sqrt3)m<\sqrt3$. No cut is used in that local contradiction.

**Outer walk.** Thus $u=0,i=5$. The minimum graph on all 12 inactive sites has $E\ge22$ edges and is connected: the sum of contact upper bounds over any proper integer partition of 12 is at most 21. Its straight segments are planar: crossing two disjoint minimum edges would give a pair of shorter endpoints on their shorter halves, and collinear overlap or an interior vertex is likewise impossible. Euler and bounded face length at least three give an outer boundary walk with at most $3\cdot12-3-E\le11$ edges, counting bridges twice.

Now $e+J\ge15$ gives at least seven selected junctions, hence five selected seams among seven consecutive pivots. Two selected pivots are adjacent along that diameter path. Their two isolates are within $w$ of their respective pivots, hence separated by at least $D-2w$. Both are strictly exposed in the original inactive hull, so the outer walk visits both and its length is at least $2(D-2w)$. This contradicts $11m<1.265<1.476<2(D-2w)$. The nine-vertex case is proved.

## Sources and reproducibility

The proof is analytic. Run [verify.py](verify.py) and compare [replay.txt](replay.txt) for the contact/partition and numerical bounds only. [Pinned GitHub antecedents](antecedents.tsv) are the exact referenced parts. No priority claim is made.

[harborth]: https://gdz.sub.uni-goettingen.de/download/pdf/PPN378850199_0029/PPN378850199_0029.pdf#page=20
[rows]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md#2-minimum-pairs
[rhombus]: https://github.com/blakestone-x/math/blob/5bffe2306e33902b1a9415ce4dd96ac32eb930ec/Erdos-132-convex-lattice/retained-p8-actual-cut-2749/theorem.md#2-original-minimum-and-the-four-pin-rhombus-exclusion
