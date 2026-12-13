# Four regions on a finite cylinder: the sharp strip threshold

## 1. The result

Let $C_H=(0,1)\times(\mathbb R/H\mathbb Z)$ with free walls at $x=0,1$. For a measurable partition with four positive prescribed label areas $A_i$, $\sum A_i=H$, minimize the internal length
$$
L=\frac12\sum_{i=1}^4P(E_i;C_H).
$$
No connectivity is assumed. By **strips** we mean the four full-width chambers on consecutive intervals of the $y$-circle, in any cyclic order and at any phase. All equality statements are up to null sets.

**Theorem 1.** The sharp minimum-area guarantee for strips to minimize with four labels is
$$
a_*=\frac1{\sqrt3}.
$$
If all $A_i\ge a_*$, the minimum is $4$. The only minimizers are strips, with exactly one exception: when all four areas equal $a_*$ there are also the regular staircases. For these, take successive points at heights $j/\sqrt3$ on the circle, with $x$ alternating between $1/3$ and $2/3$. Join consecutive points by straight segments, and join each point horizontally to its nearer wall. Allow arbitrary phase, choice of first side and labeling.

For wall separation $w$ divide length by $w$ and areas by $w^2$. This improves the sufficient four-label coefficient $0.5806$ of [batch 1677](../sharp-universal-cylinder-strip-threshold-1677/theorem.md) to its even-label obstruction in the case $n=4$. That obstruction already proves sharpness: for equal areas $a<a_*$, replace the height increment by $a$ and the nearer-wall distance by $(1-a/\sqrt3)/2$. Each step cuts its height interval in half by area and each chamber uses two half-steps. The internal length is $2+2\sqrt3\,a<4$.

The proof also gives a separate [unequal-area phase theorem](phase.md) below the guarantee. It does **not** classify arbitrary small areas or determine the thresholds for $n\ge5$.

### Strategy and finite statement

For the proof use only
$$
a=57/100,\qquad A_i\ge a,\qquad H\ge4a .
$$
First take finite polygonal networks with trivalent interior vertices apart from bends, single distinct wall tips, and no seams between equal labels. A face is a connected open chamber of this network, counting contact with a wall only through a positive-length interval. It **winds** if it contains a simple essential loop; it **spans** if it touches both walls. Label and face are not interchangeable.

We prove the bound
$$
L\ \ge\ m(H):=\min\{4,\ 2+\sqrt3 H/2\}. \tag{1}
$$
We also describe limits at equality. We may work with $L\le4.001$ throughout since (1) is immediate above this. In §2 we repair disconnected labels without assuming the topology is preserved. Any one- to three-span mixed topology then has a strict gap by §3 and [the asymmetric profile certificate](charges.md). With no span, the only close competitor is an alternating four-cycle, calibrated by projection in §4. Section 5 handles limiting networks, degeneracies and measurable partitions, and §6 proves Theorem 1.

## 2. Winding, small components and repair

Use relative perimeter $P$. Here are the elementary cylinder facts used below (see also [1671, §2](../sharp-three-region-cylinder-transition-1671/theorem.md)).

* A nonwinding connected face or group lifts to a bounded planar copy with area and perimeter preserved. A group here joins faces across edges by suppressing their mutual seams. A closed polygonal walk of nonzero winding would contain a simple essential loop by splitting at repeated points, so path lifting from one base point defines an inverse to projection. Boundedness follows from the finite polygonal subdivision. For area $v$ and at most one incident wall, $P\ge\sqrt{2\pi v}$ by reflection and planar isoperimetry; with neither wall $P\ge2\sqrt{\pi v}$. For a nonwinding span, $P\ge2$: almost every $x$-fiber meets the face but cannot be entirely in it.
* For a winding face and complementary area $V$,
$$
P\ge\min\{H,\sqrt{2\pi V}\}. \tag{2}
$$
Indeed complementary groups formed by merging across edges meet at most one wall, since an essential loop separates the walls. If any such group winds, both the face and this group occur on every transverse row, so projecting the face boundary gives $P\ge H$. Otherwise sum the one-wall bounds on these groups. Distinct complementary groups share no edge.

**Winding exclusion.** We give one argument usable both now and after repair. At both stages $H\ge4a$, all label areas are at least $b=0.53$, and $2L_{\rm stage}\le8.002-8\delta$, where $\delta$ is the sum of positive area losses relative to the prescribed areas (zero initially; see (5) below for the repaired stage). Write $\delta_i$ for the individual losses.

Every winding face costs perimeter at least $4a$ by (2) since $V\ge3b$. Every label costs at least $\sqrt{2\pi b}$, by summing square-root bounds if it has no winding face or span. Hence two winding faces are impossible: counting their perimeters and at least two labels outside their label set gives $2L_{\rm stage}\ge2(4a)+2\sqrt{2\pi b}>8.002$. This works even if the faces share a label.

Suppose exactly one face winds. No nonwinding face can span, and two nonwinding faces at opposite walls cannot share an edge: either occurrence would give a wall-to-wall path disjoint from the essential loop. Charge the winding face and every no-wall face $4/5$ of their relative perimeter. For each remaining face use a coordinate $x$ inward from its incident wall, and the corresponding component $\nu_x$ of the outward unit normal. Let $B$ be its projected width from that wall. Charge
$$
p\nu_x+D(p)|\nu_y|,\qquad p=\frac{6x}{5B}, \tag{3}
$$
where $D$ interpolates linearly between
$$
(0,1),\quad(.6,.90),\quad(.9,.78),\quad(1.1,.47),\quad(1.2,0).
$$
At these nodes, hence on each segment by convexity,
$$
p^2+(D+1)^2\le4,\qquad p^2+D^2\le(6/5)^2.
$$
The second inequality fits against an isotropic $4/5$ charge, by Cauchy–Schwarz. Against another one-wall face at the same wall, label the two local coefficients so $p\ge p'$; then $(p-p')^2+(D+D')^2\le p^2+(D+1)^2\le4$ because $0\le D'\le1$. The first inequality also fits against a projection charge $|\nu_y|$ used later for spans. All these pairings spend at most two per unit length.

Divergence and at least two boundary hits on almost every occupied $x$-fiber of a nonwinding one-wall face give a charge at least
$$
\frac{6v}{5B}+\frac{5B}3\int_0^{6/5}D(p)\,dp
\ \ge\ \sqrt{8(.9705)v}\ \ge\ 2.78\sqrt v ,
$$
since the trapezoid integral is $.9705$. The horizontal flux vanishes at the incident wall; artificial periodic cuts cancel. The same final bound holds on no-wall nonwinding faces by planar isoperimetry. Thus each label other than the winding label receives at least $2.78\sqrt a-2\delta_i$ by summing square roots and using the derivative bound on $[b,a]$. We obtain
$$
2L_{\rm stage}\ge(4/5)(4a)+3(2.78)\sqrt a-2\delta>8.002-2\delta ,
$$
a contradiction. This proof does not require a winding complementary group to contain a winding individual face.

**The surplus area is small.** Every label initially has perimeter at least $\sqrt{2\pi a}$, including those with spans. No label has two spans since $4+3\sqrt{2\pi a}>8.002$. For each label preserve its span if present, otherwise a largest face. Let $d_i$ be that label's remaining area and $D_0=\sum_i d_i$. Then
$$
D_0<0.04 . \tag{4}
$$
Indeed if a label with no span has largest face below $0.04$, summing square roots gives perimeter at least $\sqrt{2\pi}\,a/0.2$, impossible together with the other labels. If a label has $d_i\ge0.04$, its perimeter is at least $\sqrt{2\pi}(\sqrt b+0.2)$: use concavity on the preserved and remaining masses, both at least $0.04$, or use $2>\sqrt{2\pi a}$ for a span. This contradicts
$$
\sqrt{2\pi}\big(3\sqrt a+\sqrt b+0.2\big)>8.002.
$$
Thus each $d_i<0.04$, and its label's perimeter is at least $\sqrt{2\pi}\,f(d_i)$ with $f(t)=\sqrt{a-t}+\sqrt t$. If the sum of the $d_i$ were at least $0.04$, decrease entries until it equals $0.04$. The function is increasing here and concave, so the minimum sum on this simplex is at an extreme point, giving the same contradiction.

**Repair.** While a face without a preserved representative remains, recolor it to the adjacent label of greatest total contact length and merge across the deleted edges. It saves at least a third of its relative perimeter. Each step reduces the number of faces, creates no edges, leaves the representatives unchanged, and the end partition has exactly four connected faces. Suppress ordinary bends in combinatorial counts. Every recolored face of area $v$ lies in the original surplus and so $v<0.04$. Even if it has become a span or winds, the preceding projection bound or (2) gives $P\ge\sqrt{2\pi v}$, using $H-v>2.24$ in the latter case.

Let $L'$ and $A'_i$ denote the repaired quantities. Put $S=L-L'$, $\delta_i=(A_i-A'_i)_+$, $\delta=\sum_i\delta_i\le D_0$. Writing $R$ for the sum of areas recolored, with repetitions,
$$
R\ge\delta,\qquad S\ge\sqrt{2\pi R}/3\ge4\delta,\qquad
\sum_i|E_i\triangle E'_i|\le 2R\le9S^2/\pi . \tag{5}
$$
Thus $A'_i\ge b$ and changes vanish when $S\to0$. This does not assume that a small disconnected face necessarily changes label if it is absorbed into another one.

There is no winding in the repaired network by the first argument. Every repaired face meets a wall: otherwise
$$
2L'\ge 2\sqrt{\pi b}+3\sqrt{2\pi b}>8.002.
$$

## 3. The span ledger

Let $s$ be the number of repaired spans. Remaining faces touch just one wall.

* **$s=4$:** $L'\ge4$ by projection.
* **$1\le s\le3$, no opposite-wall one-sided adjacency:** Charge spans $|\nu_y|$ on their boundaries, earning at least two each by projection, and other faces by (3). The same budget checks apply, and $2.78\sqrt{A'_i}\ge2.01-2\delta_i$ by its value and derivative bound on $[b,a]$ and monotonicity. Thus $2L'\ge8.01-2\delta$, impossible by (5).
* **$s=1$ with opposite adjacency:** Exactly two one-wall faces are on one side and one on the other. Call the pair's side left. Use the **21** table of [the charge certificate](charges.md), replacing the span's charge by $r(x)|\nu_y|$ on every edge. It integrates to at least $2\int_0^1r\ge2$, since the span crosses and does not wind. The table pays the two left faces $2.35$ each and the right face $1.33$, less at most $5\delta$ in total. So $2L'\ge8.03-5\delta$, impossible by (5).
* **$s=2$ with opposite adjacency:** The remaining left and right faces merge across their common edges into one connected group $G$ meeting both walls. Use table **11**, putting $r(x)|\nu_y|$ on the span side of every span-to-$G$ edge and charging both spans ordinary $|\nu_y|$ on their mutual interfaces.

For the last case $G$ meets almost every $x$-fiber, but cannot contain a whole circle as it is disjoint from a crossing span. Hence the weighted external charges from spans give at least $2\int r\ge2$. There is **also** at least one direct span-to-span crossing on almost every fiber. To see this take disjoint simple wall-to-wall paths inside the two spans, with ends in their wall intervals. Such paths divide the cylinder into two corridors by Jordan separation (or by lifting consecutive paths to the covering strip). The connected $G$ lies in one corridor. On a generic $x$-fiber, the intervals of the other corridor have an odd number of endpoints on the first path: that path crosses the fiber an odd number of times, each hit bordering this corridor on just one side. So at least one interval has ends on different paths. It joins the spans without $G$, forcing a direct interface. This contributes at least two more in the sum of charges. The two one-wall faces earn $2.005$ each, less at most $5\delta$ in total, giving $2L'\ge8.01-5\delta$, again impossible.

This exhausts every mixed case: fewer than two one-wall faces cannot give an opposite-wall adjacency. All comparisons use $L=L'+S$ and $2S\ge8\delta$; zero loss presents no exception.

## 4. No span: a cycle with four legs

Each wall has at least two incident faces, or an entire collar would be in a single winding face. Thus there are exactly two left faces and two right faces. On a given wall there are exactly two tips. Indeed if there were four or more, the contact intervals would alternate between its two faces. A simple path through the first joining two alternating contacts separates the other two: a simple proper arc with ends on one boundary of an annulus cuts off a disk, leaving the other wall on the annular side. This contradicts connectivity of the second face.

Merge the two left faces across their seams and likewise the two right ones. Both unions are connected by adjacency near the wall tips. Their common interface is a disjoint union of simple cycles: at any trivalent vertex there is just one same-side edge and two opposite-side edges, and no opposite-side edge ends on a wall. There is exactly one cycle $\Gamma$ and it is essential. Each cycle separates; more than one would leave more than two complementary components, and a contractible cycle would enclose a component missing the walls. Each side of $\Gamma$ is therefore an annulus.

Inside either annulus the remaining seams are pairwise disjoint proper simple arcs or circles, as there are just two labels there. Some arc joins the wall to $\Gamma$: without one, cutting along the seams leaves a winding component. In detail, a same-boundary arc splits off a disk from an annulus, a contractible circle leaves an essential loop outside it, and a disjoint essential circle has a winding collar on either side. Equivalently, in the absence of essential circles one can push a loop just inside the wall around the finitely many outermost wall caps, staying off the other cuts. Since there are precisely two wall tips, both must then lead to $\Gamma$. Two such disjoint legs divide that annulus into two disks; any further arc or circle would split a disk, creating a third face. This also proves that each cell uses exactly two wall legs and the intervening central boundary on its side.

Orient $\Gamma$ to have winding $+1$. Read the sides of the four legs along it. Up to cyclic shift there are two words. For all estimates lift one full turn to the plane, with successive signed vertical increments adding to $H$. Neither a leg nor a central arc is assumed straight or monotone.

**LLRR.** Two arcs between successive marked points have ends on the same side. Each of these arcs and its two adjacent legs form the relative boundary of a single one-wall face. Call their perimeters $P_1,P_2$. They use all four legs. On each of the other two arcs, use
$$
\text{length}\ge(\sigma\Delta x+\Delta y)/\sqrt2,
$$
where $\sigma=1$ going from a left-leg point to a right-leg point and $-1$ in reverse. Summed horizontal terms are $2$ minus the four inward distances from the respective walls, which cost at most the lengths of the legs. Summed vertical terms are $H$ minus the signed increments on the two same-side arcs, which cost at most the lengths of those arcs. Consequently
$$
L'\ge(2+H)/\sqrt2+(1-1/\sqrt2)(P_1+P_2)
\ge (2+4a)/\sqrt2+(1-1/\sqrt2)\,2\sqrt{2\pi b}>4.001 .
$$

**LRLR.** Number marked points $j=0,1,2,3$ cyclically, and let $x_j$ be their distances from their own walls. Charge each leg at least $x_j$. On the $j$th central arc from $j$ to $j+1$, use the dot product with $(\sigma/2,\sqrt3/2)$. The signed horizontal increment toward the opposite wall is $q_j=1-x_j-x_{j+1}$ even if negative. Thus
$$
L'\ge\sum_jx_j+\tfrac12\sum_jq_j+\tfrac{\sqrt3}2H
=2+\tfrac{\sqrt3}2H . \tag{6}
$$
Every loss here is individually nonnegative. Together with §3 this proves (1).

## 5. Limits at equality

Fix $H$ and the prescribed areas. Consider finite networks with $L\to m(H)$ that converge in measure by label. From (5), §§3–4 and $L'\ge m(H)$, we have $S\to0$ and the repaired partitions have the same limit. Pass to a subsequence with one branch and fixed combinatorial label roles.

**Four spans.** This branch requires $m(H)=4$. Choose one simple crossing in each span; these crossings have a cyclic order around the annulus and cut it into four corridors. Each face can enter only the two corridors incident to its own crossing: it is connected and misses all the other crossings. Thus interfaces occur only between cyclic neighbors. There are no triple junctions since the neighbor graph is a four-cycle. In the corridor between two successive crossings, almost every $x$-fiber contains an interval joining them by the odd-endpoint argument of §3. Indeed there are an odd number of such intervals; each has an odd number of interfaces and intervals with both ends on the same path have even count. Consequently the interface in each corridor contains a wall-to-wall arc: a closed polygonal curve or a same-wall arc has even intersection count on almost every fiber. These four arcs cost at least one each, so each length tends to one and all remaining length vanishes. The total vertical variation of such an arc is at most the square root of its squared length minus one, by the vector triangle inequality for total horizontal and vertical variations. Passing to a subsequence, the four arcs concentrate at four limiting heights on the circle. Away from these heights, the limiting indicators have zero variation by lower semicontinuity on compact substrips. Each intervening open strip therefore has just one label up to null sets. All four prescribed areas are positive, forcing four distinct heights and precisely one strip per label.

**Alternating cycle.** This branch requires $m(H)=2+\sqrt3 H/2$. Lift the marked points starting at height in $[0,H]$. All lifted paths stay bounded by the length bound. Passing to a subsequence, the $x_j$, initial height and the individual lengths converge. Each leg converges to the horizontal segment of its limiting length. Each central arc converges to a segment directed along $(\sigma/2,\sqrt3/2)$ or to a point. Indeed for a path of length $\ell$ and a unit comparison vector $u$, the squared deviation of its unit tangent from $u$ integrates to $2(\ell-u\cdot\Delta)$ in arclength; (6) makes this tend to zero. Integration gives uniform convergence after parametrization on a common interval. In particular
$$
q_j\ge0,\qquad \Delta y_j=\sqrt3 q_j
$$
in the limit, since the limiting length of arc $j$ is $2q_j$.

Index the area $A_j$ here by the **opposite** label of marked point $j$: its wall is opposite that point's leg, and its central boundary runs from $j-1$ through $j$ to $j+1$. Each label occurs once. Green's formula in coordinates inward from that label's wall gives
$$
\frac{A_j}{\sqrt3}=(1-x_j)^2-\frac{x_{j-1}^2+x_{j+1}^2}{2},\qquad j\bmod 4 . \tag{7}
$$
For clarity, each repaired disk lifts to the plane. On its central arc the direction chosen around the left union traverses the boundary with that union on the left; in inward coordinates from the right wall the reflection and the reversal of positive orientation for the right union cancel. Thus the area is the integral of inward distance against $dy$ along the central boundary and legs, the wall contributing zero. These integrals pass to the limit by uniform convergence with bounded lengths (integrate by parts on the limiting linear piece for the varying $dy$). The horizontal legs contribute zero there. A step from inward distance $x_{j-1}$ to $1-x_j$ has height $\sqrt3(1-x_j-x_{j-1})$ and area $\sqrt3((1-x_j)^2-x_{j-1}^2)/2$; the other step gives the analogous term. This proves (7) even before ruling out collapsed portions.

Here $H\le4/\sqrt3$ and $a\le A_j\le4/\sqrt3-3a<0.60$. Every solution of (7) with $0\le x_j\le1$ must have
$$
0\le x_j\le1-\sqrt{a/\sqrt3}<0.43.
$$
It is a fixed point of
$$
T_j(x)=1-\sqrt{A_j/\sqrt3+(x_{j-1}^2+x_{j+1}^2)/2}. \tag{8}
$$
On the cube $[0,0.43]^4$ this map has image in the interior since $0.60/\sqrt3+0.43^2<1$ and $1-\sqrt{a/\sqrt3}<0.43$. Its sup norm Lipschitz constant is at most $0.43/\sqrt{a/\sqrt3}<1$, by summing absolute partial derivatives. Hence the fixed point exists and is unique in the cube. In particular every leg length and every $q_j$ is strictly positive.

The limiting straight graph now has no collapsed cells: consecutive heights strictly increase over one period, the curve is a graph in $y$, and its horizontal legs meet only their assigned points. The limiting partition is exactly this staircase with the indicated labels. For example, close each lifted cell along its wall interval. In the lift the two seam feet are joined along the line of that wall; their limiting heights differ by the sum of two positive successive steps, less than a period. The closed curves converge uniformly to simple polygons, so off their boundaries membership converges by the winding number. Projection from these bounded lifts preserves convergence in measure. This also identifies the limits when the original network had extra disconnected pieces, by (5).

**Density.** For fixed prescribed areas use the exact-area finite approximation in [1677, §4](../sharp-universal-cylinder-strip-threshold-1677/theorem.md), with details of the periodic seam in [1671, §5](../sharp-three-region-cylinder-transition-1671/theorem.md). It applies to every finite-perimeter labeled partition here. Briefly, approximate in a multi-period chart by the polyhedral density theorem, cut between good slices one period apart and pay the vanishing mismatch. Recolor shrinking squares around interior donor density points to correct volume errors. Resolve high vertices and separate tips at still smaller scale, reserving interface segments along an adjacency tree for signed triangular area adjustments. These changes preserve length convergence and give exact areas. Hence (1) and the two limiting alternatives hold for measurable partitions, with infinite length irrelevant to equality. No regularity theorem for four-region minimizers is required.

## 6. Global conclusion

When $A_i\ge1/\sqrt3$, (1) is $L\ge4$ and strips attain it. If $H>4/\sqrt3$ the alternating limit is impossible. At $H=4/\sqrt3$ all four areas coincide, and $x_j=1/3$ solves (7) uniquely by (8). The resulting staircase has length four and the required areas. This proves all of Theorem 1. For the unequal-area continuation and its realization see [Theorem 2](phase.md).

[Source notes](sources.md) · [profile certificate](charges.md) · [exact checker](check.py) · [replay](replay.txt).
