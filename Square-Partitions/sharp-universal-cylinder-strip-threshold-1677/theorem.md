# A sharp universal strip threshold for three or more regions on a finite cylinder

## 1. Statements

On $C_H=(0,1)\times(\mathbb R/H\mathbb Z)$ the two walls $x=0,1$ are free. Prescribe $n\ge3$ positive labeled areas $A_i$ summing to $H$, put $a=\min_i A_i$, and let $L=\tfrac12\sum_i P(E_i;C_H)$ for a measurable partition. The chambers need not be connected. Transverse strips occupy consecutive intervals around the $y$-circle across the full width, in any cyclic label order and at any common translation. They cost $n$.

Set
$$
c=\frac{\pi}{6}+\frac{\sqrt3}{4},\qquad
a_*=\frac5{9c}=0.5807535960\ldots,\qquad a_0=\frac{2903}{5000}=0.5806 .
$$

**Universal threshold.** The least number $b$ for which $a\ge b$ guarantees that transverse strips minimize $L$ for **every** $n\ge3$ is $a_*$. In this guaranteed range strips are the only minimizers modulo null sets, except when $n=3$ and all three areas equal $a_*$. At that tie the other minimizers are exactly the half-chains of [batch 1671](../sharp-three-region-cylinder-transition-1671/theorem.md).

**Four or more regions.** For every $n\ge4$ the weaker hypothesis $a\ge a_0$ already suffices for strips to be the only minimizers, since $a_0<a_*$. We do not determine the sharp coefficient for any fixed $n\ge4$. The [flux certificate](flux.md) also improves the sufficient rectangle coefficient to $a_0$.

**Quantitative estimate.** Assume $a\ge a_0$. For $n\ge4$ set $\eta=10^{-4}$. For $n=3$ require $\Phi=cH+4a/H>3$ and set $\eta=\min(10^{-4},\Phi-3)$. Write $\varepsilon=L-n$ and let $d$ be the minimum summed label symmetric difference from the prescribed transverse strips. Then $\varepsilon\ge0$ and for $\varepsilon<\eta$,
$$
d\le4\sqrt{2n\varepsilon+\varepsilon^2}
   +\frac{2(n+2)}{\pi}\varepsilon^2. \tag{1}
$$
In particular the full $10^{-4}$ range is available for $n=3$ when $a\ge0.582$, by $H\ge3a$ and monotonicity of $\Phi$ in $H$ there. A strips-only estimate forcing $d=0$ at zero excess would be false at the three-region tie.

For wall separation $w$ divide lengths by $w$, areas and $d$ by $w^2$. This is a finite cylinder, not a rectangle with two additional free ends.

## 2. Removing the winding alternative

Use finite polygonal partitions with trivalent interior vertices apart from bends, distinct simple tips on the walls and no interfaces between equal labels. All prescribed areas are exact. A face means a connected chamber of the network; a label may have several. A face spans if it meets both walls in intervals and winds if it contains a simple essential loop. We may assume $L<n+\eta$ when proving (1) and the lower bound in that regime.

Suppose $n\ge4$ and a face $F$ winds. Its relative perimeter satisfies
$$
P(F)\ge\min\{H,\sqrt{2\pi(n-1)a_0}\}. \tag{2}
$$
Indeed, as in [1671, §2](../sharp-three-region-cylinder-transition-1671/theorem.md), complementary groups formed by merging across edges meet at most one wall, by separation. If one also winds, every transverse row meets both and the interface projection gives $P(F)\ge H$. Otherwise each lifts to a planar copy with the same area and counted boundary. Reflection and planar isoperimetry give at least $\sqrt{2\pi v}$ for each area $v$; summing gives (2). A nonwinding face distinct from $F$ likewise meets at most one wall and lifts.

For $n=4$, each label with a winding face costs at least $4a_0$ by (2). Each remaining label costs at least $\sqrt{2\pi a_0}>1.9$ by the one-wall bounds, summing over all its faces. Hence $2L\ge4a_0+3(1.9)>8+1/5000$, impossible.

For $n\ge5$, charge each winding face and each no-wall face $3/4$ of its relative boundary. Every other face uses the local one-wall charge of [the flux note, §1](flux.md). Any two adjacent one-wall faces using that charge touch the **same** wall: an edge joining opposite contacts would give a crossing disjoint from the loop in $F$. Thus the local tests of the note apply, including on edges against winding faces. For each label with a winding face, (2) gives a charge at least
$$
\frac34\min\{5a_0,\sqrt{8\pi a_0}\}>K=2+1/5000.
$$
The remaining labels each earn at least $K$ by the local tests. The budget is $2L$, contradicting $L<n+\eta$.

For $n=3$ in the range of (1), a winding face which also spans would prohibit winding in every complementary group. The two other labels and the complementary-area bound for this face give $2L\ge(2+\sqrt2)\sqrt{2\pi a_0}>6+1/5000$. If the winding face does not span, no face can span. Now apply [1671, §§2–4](../sharp-three-region-cylinder-transition-1671/theorem.md): two winding faces are excluded at $L\le3.001$, and an original winding face is retained through the recoloring. The surviving winding branch, including the exclusion of a newly spanning winding face there, gives $L\ge\Phi$ by its equation (5). This contradicts the strict gap assumption $L<3+\eta$.

Thus for every $n$ under consideration there is no winding face. If there were no span either, item 2 of [the flux note](flux.md) would give $2L\ge Kn$, also impossible.

## 3. Splitting one spanning face into two end labels

Let a nonwinding spanning face of label $F$ contain a simple polygonal crossing from one wall to the other, with endpoints interior to the wall intervals. Work in the open covering strip between a lift of that crossing and its next translate by $H$. The two crosscuts bound a fundamental region: all translates are disjoint and ordered by separation, consecutive regions cover up to the cuts, and projection maps the interior one-to-one onto the cut cylinder.

Split $F$ into two labels $F_-,F_+$ as follows. Give components of $F$ touching the lower crossing its minus label, those touching the upper crossing its plus label, assigning any others either label. No single such component can touch both: a path through it between interior points of the two crosscuts, closed after projection by part of the crossing, would have winding number one. A polygonal closed walk of nonzero winding contains a simple essential loop after resolving crossings and splitting the walk. All other labels are unchanged. Extend $F_-$ below the lower crossing and $F_+$ above the upper crossing up to horizontal ends forming a finite rectangle with an entire collar of height at least one at each end.

There is no added seam: each crossing is interior to its original face apart from its tips. Splitting gives no internal edge between the new labels, because components of $F$ share no edge. Thus the new partition has exactly the original length $L$, now on a rectangle with $n+1$ labels of areas at least $a_0$. In particular [the flux note](flux.md) gives $L\ge n$. This proves the lower bound on finite partitions.

Here are the details of projecting the stability estimate; the two artificial end labels must not create a volume error. For $\varepsilon<\eta$, item 1 of the flux note forces one spanning core of each label, and the other faces have total perimeter at most $2\varepsilon$ when ends are counted. Indeed each core costs at least two with that convention by projection. The rectangle's two collars therefore belong to the first and last cores in crossing order. By [batch 1601, §5](../uniform-many-area-rectangle-strips-1601/theorem.md), giving groups of noncore faces to adjacent cores changes area at most $\delta\le2\varepsilon^2/\pi$ and gives ordered connected chambers without added length. Let $Y_j$ be the vertical variation of the boundary of the repaired prefix of the first $j$ chambers, $1\le j\le n$. Then
$$
Y=\sum_jY_j\le\sqrt{2n\varepsilon+\varepsilon^2}.
$$
In fact the repaired cuts have total horizontal variation at least $n$, and the norm of the two total variations does not exceed $n+\varepsilon$. There is a generic vertical slice with exactly $n$ cuts. At its $j$th height $h_j$ the bottom rectangle up to $h_j$ differs from the repaired prefix by area at most $Y_j$, since its membership elsewhere can differ only on the vertical projection of that boundary. Heights are measured from the lower rectangle end.

Write $G_j$ for the repaired prefix areas and $H_j$ for their original prescribed rectangle prefix areas in the same order. For $i<j$ the difference $(G_j-H_j)-(G_i-H_i)$ is the area change for a single subcollection of labels, of absolute value at most $\delta$. Choose $z$ halfway between the smallest and largest $G_j-H_j$; these errors lie in $[-\delta,\delta]$. Then
$$
|G_j-(H_j+z)|\le\delta/2,\qquad |z|\le\delta .
$$
Translate all target cut heights to $H_j+z$. They remain ordered and inside the rectangle thanks to the collars. Only the two end target areas change, by $z$ and $-z$. Since $|h_j-G_j|\le Y_j$, the summed prefix difference from these new targets is at most $2Y+n\delta/2$. Each chamber is the difference of two nested prefixes. Doubling and undoing the repair at cost at most $2\delta$ gives summed distance at most $4Y+(n+2)\delta$.

The middle target strips are consecutive, with unchanged prescribed widths totaling $H-A_F<H$. Hence projecting their indicators by summing over the $H$-translates gives disjoint cyclic strips and recovers every original middle label from its unaltered rectangle counterpart. The complement is one cyclic strip of area $A_F$, irrespective of $z$. Summing over translates contracts $L^1$ differences. For $F$ specifically the difference of the complementary indicators on the cylinder is the translate-sum of the differences of the combined end labels, since on the rectangle these are complements of the middle labels. Thus its norm is bounded by the sum of the two end-label errors, with no factor for repeated covering. This proves (1).

## 4. Exact areas, sharpness and scope

Any finite-perimeter partition here admits finite networks with the exact areas, converging in measure and in length. Use the periodic seam construction of [1671, §5](../sharp-three-region-cylinder-transition-1671/theorem.md): approximate on three periods by [Braides–Conti–Garroni, Theorem 2.1 and Corollary 2.4](https://arxiv.org/abs/2105.14530), cut between good slices a period apart, and identify, paying vanishing mismatch. Before resolving vertices use the [exact-area correction of batch 1453](../four-equal-areas-minimum-perimeter-1453/density.md), as in [1601, §6](../uniform-many-area-rectangle-strips-1601/theorem.md). In detail, at distinct interior density points of each donor choose disjoint shrinking coordinate squares, one per potential transfer. Along a sufficiently fast subsequence each approximating donor has enough mass there; continuously adjusting the square side transfers the exact desired volume by recoloring just donor material, adding at most the square's perimeter. Reserve clean interface segments along a spanning tree of the label adjacency graph. Resolve high vertices and separate wall tips locally, preserving cyclic sector order and omitting seams between equal labels. The resulting arbitrarily small area errors are corrected by signed triangular bumps on the reserved segments, with subtree volume transfers. All changes are local in flat charts; for each finite network choose the resolutions small enough that the bumps fit and added lengths vanish along the sequence. Lower semicontinuity gives length convergence. This argument requires no uniform density constants in $n$.

Consequently the lower bound and (1) pass to measurable partitions: areas and $\eta$ are fixed, and the strict near-equality hypothesis eventually persists. The strip distance is continuous in measure by the triangle inequality and its minimum is attained by compactness of the phase circle and the finite choice of label order. Infinite length cannot minimize. At zero excess (1) therefore forces strips.

For $n\ge4$ this proves the asserted stronger range. For $n=3$ the full guarantee and tie follow from [1671, §1](../sharp-three-region-cylinder-transition-1671/theorem.md). Its equal-area half-chains of area $a$ just below $a_*$ have length $4/3+3ca<3$, so no smaller universal coefficient works. The rational guards in [check.py](check.py) include $1/\sqrt3<a_0<a_*$.

A separate obstruction for every **even** $n\ge4$ is the periodic staircase, a cyclic version of [1601, §7](../uniform-many-area-rectangle-strips-1601/theorem.md). For $0<a<1/\sqrt3$ put $H=na$, $d_0=(1-a/\sqrt3)/2$. Join points at heights $ja$ alternating between $x=d_0$ and $x=1-d_0$, closing periodically, and add at each a segment to the nearer wall. Each step has area $a/2$ on either side by linearity; two successive half-steps on one side form one chamber. The $n$ cells have length cost
$$
n(d_0+2a/\sqrt3)=n(1/2+\sqrt3 a/2)<n.
$$
This gives a lower obstruction, not a classification at $1/\sqrt3$. See [sources and scope](sources.md).
