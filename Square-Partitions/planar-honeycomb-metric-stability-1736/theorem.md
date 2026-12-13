# Quantitative planar honeycomb estimates without a minimum cell area

## 1. Statement

Let $E_i\subset\mathbb R^2$, $1\le i\le n$, be disjoint up to null sets and have finite perimeter, with areas $0<A_i=|E_i|\le1$. The exterior is $E_0=\mathbb R^2\setminus\bigcup_{i\ge1}E_i$. Use the conventions
$$
\mathcal P=\tfrac12\sum_{i=0}^n P(E_i),\qquad
M=\sum_{i=1}^n A_i,\qquad
\rho=12^{1/4},\qquad D=\mathcal P-\rho M .
$$
The interfaces, including the exterior boundary, are counted once. There is no connectedness, graph, or lower component-area assumption.

For a set $F$ of finite perimeter write $V_F$ for its boundary measure with the unoriented normal line recorded:
$$
\int \phi\,dV_F=\int_{\partial^* F}\phi(x,\nu_F(x)\otimes\nu_F(x))\,d\mathcal H^1(x).
$$
Here $\partial^* F$ is the reduced boundary. Use the bounded-Lipschitz norm on signed measures, testing against real functions bounded by one and with Lipschitz constant at most one for distance $|x-y|+\|Q-R\|_{\rm F}$, where the matrix norm is Frobenius. Put
$$
d(F)=\inf_H \{\,|F\triangle H|+\|V_F-V_H\|_{\rm BL}\,\},\qquad
\Psi(t)=\min(t^2,t)\quad(t\ge0).
$$
In $d$ the comparison is to individual regular **unit-area** hexagons, allowing arbitrary translations and rotations. In particular there is no imposed orientation shared by different labels.

**Theorem.** There is a universal finite constant $C$ such that
$$
P(E_0)+\sum_{i=1}^n \sqrt{A_i}
\left(1-A_i+\Psi\big(d(A_i^{-1/2}E_i)\big)\right)\le C D . \tag{1}
$$
This also holds for countably many such sets with finite total area and total perimeter. Constants here are not effective.

For unit areas, the following consequences apply to the **original labels**, not just to a network after removing small faces:
$$
P(E_0)+\sum_i\inf_H|E_i\triangle H|^2+
\sum_i\Psi\left(\left\|\int_{\partial^* E_i}\nu_i\otimes\nu_i\,d\mathcal H^1-\rho I\right\|_{\rm F}\right)
\le C(\mathcal P-\rho n). \tag{2}
$$
The full distance in (1) measures more than the global normal tensor. Also, split any labels into finitely or countably many positive pieces of additive perimeter, i.e. $P(E_i)=\sum_j P(E_{ij})$ and $E_i=\bigsqcup_j E_{ij}$ up to null sets. Then
$$
\sum_i\sum_{j\ne j_i}P(E_{ij})\le C D, \tag{3}
$$
where $j_i$ selects any largest piece by area. This last statement works for $A_i\le1$ as well. In particular for regular clusters it controls the **total perimeter of secondary connected components**.

For (2), both normalized areas are one, so the symmetric difference is at most two; the unit hexagon has total normal tensor $\rho I$ by symmetry. Each entry of the projector is an admissible test. For (3), apply (1) to the split list. Every nonlargest piece has area $A\le1/2$. Testing with the constant function one shows for such a piece $E$ that
$$
P(E)\le\sqrt A\,(2\rho+d(A^{-1/2}E))
\le C\sqrt A\,\big(1-A+\Psi(d(A^{-1/2}E))\big).
$$
Thus (1) implies both assertions.

For example, if $D=O(\sqrt n)$ and all areas are one, at most $O(\sqrt n/t^2)$ labels have distance exceeding $0<t\le1$. The estimate on secondary components does **not** count them, and does not settle connectedness of minimizing clusters. The threshold-free metric conclusion is distinct from combinatorial conclusions for regular clusters with a lower area cutoff. See [sources and comparisons](sources.md).

## 2. Local input and graph bookkeeping

First work with a finite compact polygonal interface graph, trivalent except for bends, allowing separate simple closed polygons without junctions. All adjacent labels differ. The same proof through §5 works for a finite embedded trivalent network of piecewise smooth arcs with the same separation properties. A **face** is a connected open region cut out by the entire graph. Give each face its own persistent identity even if two nonadjacent faces share an original label.

For one connected graph component $K$ considered in isolation, its bounded faces and its outside face have simple closed boundaries. Indeed no edge can be a bridge since its two incident faces would then coincide. Equivalently, a boundary walk cannot revisit a vertex: at a trivalent junction the sectors are pairwise distinct faces because each pair shares an incident edge. Other disjoint compact components of the original graph do not change this sector test, since paths within a sufficiently small exterior collar of $K$ avoid them. These facts continue to hold when edges are removed as in §3, since we remove all edges between a pair of merged faces.

The bounded faces of these individual components, taken over all $K$, correspond bijectively to the bounded faces of the full complement. Namely a bounded face $f$ has one outer boundary; it bounds a Jordan domain $\widehat f$ when interior components are ignored. Conversely the inner collar of any such outer boundary determines one physical face. Its holes, if any, correspond to the outermost graph components strictly inside $\widehat f$. Distinct boundaries belonging to distinct graph components are disjoint. In particular the number of physical faces with holes is at most the number of graph components. Every inner boundary, and the boundary of the unbounded face, uses only edges on the outside of individual components.

Write $v_f=|f|$, $B_f=|\widehat f|$ for bounded faces, $k_f$ for the number of junctions on the outer boundary, and $L_f=P(\widehat f)$. Mark only trivalent junctions, not bends. For components that have junctions, $k_f\ge2$; a loop based at a single trivalent vertex would force the third incident edge to be a bridge. For a component consisting of an isolated simple loop put $k_f=0$.

Use the [marked-curve estimate](curve.md). For $k_f\ge2$ put
$$
g_f=L_f+\rho T_f+\lambda(k_f-6)-2\rho\min(1,B_f),\qquad
\lambda=.0505.
$$
The signed excess $T_f$ is the sum over the outer boundary, oriented positively, of the signed areas between each arc and its chord, truncated separately to $[-1/2,1/2]$. The appendix gives universal $0<\eta<1/2$, $c>0$ such that
$$
g_f\ge c|k_f-6|,\qquad
\gamma L_f\le g_f+2\rho+6\lambda,\qquad
\gamma=1-\rho/(2\sqrt\pi)>0,
\tag{4}
$$
whenever $B_f\ge(1-\eta)a_0/k_f^2$ for $2\le k_f<128$, $a_0=2\pi/\sqrt3$, with no restriction at higher degrees. When $k_f=6$ and $g_f$ is sufficiently small, the appendix controls $|B_f-1|$ linearly and the squared distance to an individual regular unit hexagon by $C g_f$, with a matching of all six arcs in position and tangent.

## 3. Deletion with a strict surplus

At any stage let $Z=\sum_f\min(1,v_f)$ over **all bounded physical faces**, including bounded parts of the exterior label. Initially $Z_0\ge M$, with equality if there are no bounded exterior faces. This uses the area cap on each prescribed label, not on the exterior.

If a bounded face fails the area test in (4), select a neighbor across a longest arc on its outer boundary. Merge the face into that neighbor, retaining the neighbor's identity, deleting all common edges and suppressing ordinary bends in the junction count. Also do this for any isolated-loop face with $B_f<1/2$, using the neighbor outside that loop. This is a geometric merge, with no automatic merging of equal original colors elsewhere. The faces on either side of each retained edge remain distinct, and every affected trivalent vertex not fully removed becomes a bend. The number of faces decreases by one. A merged face can have holes; we always retest its current outer boundary and its filled area.

For a deletion of a $k_f\ge2$ face the saved length is at least
$$
\frac{L_f}{k_f}\ge\frac{2\sqrt{\pi B_f}}{k_f}
\ge\frac{\rho}{\sqrt{1-\eta}}B_f\ge\frac{\rho}{\sqrt{1-\eta}}v_f .
$$
For a deleted loop the whole outer perimeter is saved and the same inequality holds. The loss of $Z$ is at most $v_f$, whether the recipient is bounded or not. Continue until no such deletion remains. Denote final quantities by $\mathcal P',Z'$, the saved length by $S=\mathcal P-\mathcal P'$, and let $R$ be the sum of the deleted physical areas, counting repetitions. Then
$$
\rho R\le\sqrt{1-\eta}\,S,\qquad
 Z'-M+R\ge Z_0-M\ge0.
\tag{5}
$$
We also have $\sum_{\rm deletions} L_f\le127 S$ for the successive deleted outer perimeters. No such bound is presumed for their holes.

## 4. The component inequalities

Let $p_K$ be the length of the outside boundary of a terminal graph component $K$ and, if it has junctions, let $k_\infty$ be their count on that boundary. In the following calculation take $K$ separately, ignoring components inside its bounded faces. Each edge contributes opposite excesses to its two incident walks, including the outside walk, oriented to keep its face on the left. The odd truncations cancel. Euler's formula on the sphere and trivalence give
$$
\sum_{f\ {\rm bounded\ in}\ K}(6-k_f)=6+k_\infty.
$$
Hence twice the length of $K$, less $2\rho\sum_f\min(1,B_f)$ over these bounded faces, equals
$$
\sum_f g_f+p_K+\rho T_\infty+\lambda(6+k_\infty)
 \ \ge\ \sum_f g_f+\gamma p_K+6\lambda.
\tag{6}
$$
For the last comparison use $|\tau(x_e)|\le l_e/(2\sqrt\pi)$ from the appendix. If $K$ is an isolated simple loop, the corresponding difference is at least $2\gamma p_K$ since $\min(1,B_f)\le\sqrt{B_f}\le p_K/(2\sqrt\pi)$. Its surviving filled area is at least $1/2$, so this also pays a positive constant per loop.

Adding over components, $\min(1,B_f)\ge\min(1,v_f)$, gives
$$
G=\mathcal P'-\rho Z'\ge0,\qquad
\sum_{f:k_f\ge2}g_f+\sum_K(1+p_K)\le C G.
$$
Now
$$
D=G+(S-\rho R)+\rho(Z'-M+R).
$$
By (5) all three terms are nonnegative, so
$$
S+R+(Z_0-M)+\sum_{f:k_f\ge2}g_f+\sum_K(1+p_K)\le C D .
\tag{7}
$$
In particular counting nested components costs at most $CD$, without requiring the original boundary to be connected.

Call a bounded terminal face geometrically good if it has no holes, $k_f=6$, and $g_f\le g_0$ with $g_0$ as in the appendix. All other bounded terminal faces have **both number and summed physical perimeter** bounded by $CD$. Indeed those with holes or isolated-loop boundaries are counted by the components; the others pay a fixed positive amount in (4) or in the threshold $g_0$. Outer perimeters are controlled by (4), (6)–(7), and all hole perimeters together by $\sum p_K$. The unbounded face also has perimeter at most $\sum p_K$.


## 5. Transfer back to the original labels

**Retained sides.** For each original face identity $f$ let $V_f^{\rm old}$ be its original physical boundary measure and $V_f^{\rm end}$ its final one, zero if erased. Include the unbounded face. Then
$$
\sum_f\|V_f^{\rm old}-V_f^{\rm end}\|_{\rm TV}\le C D, \tag{8}
$$
with total variation here, not just bounded-Lipschitz norm. To see this, subdivide the original edges as needed. Disappearing edges cost $2S$ for their two sides. Each retained side with changed identity costs at most twice its length in (8), regardless of the number of changes. A side that changes on the outer boundary of a deleted face can be charged to one of the deleted outer perimeters, of sum at most $127S$. If the change is along an inner boundary, the edge is then on the outside of its own graph component. It must remain on the outside of its own final component: an exterior path to infinity avoiding the former component still avoids its surviving subgraph, which can split but cannot acquire new edges. Such retained edges have total length at most $\sum_K p_K$. This accounts for all changes, proving (8). The use of normal **lines**, rather than a choice of orientation, makes the retained measure unchanged on each actual side.

A bounded terminal face $f$ contains a surviving original face, its **core**, of area $m_f$. It has gained area $t_f=v_f-m_f\ge0$ with $\sum t_f\le R$. The sum of the original areas of all erased identities is at most $R$ as well: every identity only gains up to the step at which it is erased.

From the geometrically good list keep only faces with a core of a prescribed, nonexterior label and with $m_f>1/2$. Discarding the others costs at most $CD$ in number and terminal perimeter. Indeed $v_f>.9$ for geometrically good faces, so a core of area at most $1/2$ needs $t_f>.4$. Exterior cores of area greater than $1/2$ are counted by $2(Z_0-M)$. Each discarded good face has perimeter at most four.

Each remaining face belongs by its core to one original label, with no repetitions since $A_i\le1$. Index these **selected** faces by that label and call them $F_i$. Combining (7), (8) and the bounds for all nonselected terminal faces shows:
$$
\begin{aligned}
 P(E_0)+\sum_{\rm unselected\ labels} P(E_i)&\le C D,\\
 \sum_{\rm selected\ labels}\|V_{E_i}-V_{F_i}\|_{\rm TV}&\le C D .
\end{aligned} \tag{9}
$$
Indeed all original faces other than the selected cores have total original perimeter at most $CD$ by (8) and the final perimeter bounds, including erased identities and the unbounded face. The boundary measure of each original label is the sum of those of its physical faces, since the two original labels on any edge were different.

All noncore pieces of prescribed labels have total area at most $CD$: each original face of a prescribed label has area at most one and thus area bounded by its perimeter, by isoperimetry. In addition, (A1) gives $\sum |1-v_{F_i}|\le C\sum g_{F_i}$ for the selected faces. It follows that
$$
\sum_{\rm selected\ labels}\big(|E_i\triangle F_i|+1-A_i\big)\le C D. \tag{10}
$$
In fact $|E_i\triangle F_i|\le (A_i-m_{F_i})+t_{F_i}$ and $1-A_i\le|1-v_{F_i}|+t_{F_i}$.

For a selected label, (A2) in the appendix and the triangle inequality give
$$
d(A_i^{-1/2}E_i)\le C\left(\sqrt{g_{F_i}}+|E_i\triangle F_i|
+\|V_{E_i}-V_{F_i}\|_{\rm TV}+1-A_i\right). \tag{11}
$$
To check the scaling, the factor $s=A_i^{-1/2}$ is between one and $\sqrt2$. It multiplies an area difference by $s^2$ and the boundary bounded-Lipschitz distance by at most $s^2$, by composing tests with the dilation and scaling the measure by $s$. The comparison hexagon of side lengths enlarged by $s$ may be returned to unit area about its own enlarged center at cost $O(s-1)$ in both metrics, directly by matching sides. No bound on the location of that center is needed.

The function $\Psi$ is $2$-Lipschitz on the nonnegative half-line and $\Psi(t)\le t^2$. Hence (7), (9)–(11) prove (1) on the selected labels. For any remaining label the crude estimate
$$
d(A_i^{-1/2}E_i)\le 2+2\rho+ P(E_i)/\sqrt{A_i}
$$
and $\Psi(t)\le t$ suffice, since $2\sqrt{\pi A_i}\le P(E_i)$. Their contribution is bounded by (9). This proves (1) in the finite network case.

## 6. Finite perimeter and countably many labels

First take a finite list of sets of finite perimeter. One can approximate by the polygonal networks just used so that each area converges, each boundary measure converges in bounded-Lipschitz distance, and all perimeters converge. The following details address support, junctions and the area cap.

* Truncate all prescribed labels on increasing squares, assigning the exterior to label zero. Choose generic square boundaries with the length inside the prescribed sets tending to zero by slicing their finite union area. The discarded boundary mass tends to zero by finite perimeter. Indeed for almost every cut the new boundary consists, up to length zero, of the old interfaces retained inside and the cut on the occupied traces; this is the usual slicing formula for sets of finite perimeter. Thus the truncation errors vanish in area and in total variation of the boundary measures.
* For a bounded cluster work in a larger square with a collar of pure exterior. Apply [Braides–Conti–Garroni, Theorem 2.1 and Corollary 2.4](https://arxiv.org/pdf/2105.14530#page=4) to the partition with finite distinct labels. The label map belongs to the finite-valued $SBV$ class by the finite-perimeter partition structure. Convergence in measure follows from local convergence and boundedness of the square and labels. The corollary gives convergence of the interior jump integrals for any continuous symmetric nonnegative surface integrand, in particular for the constant one. In a fixed inner collar one may cut the polyhedral partition back to pure exterior along a generic intermediate square: the added length tends to zero by slicing the vanishing occupied area of the collar. The resulting whole-plane cluster converges in area by label, and total length converges by the preceding upper bound and lower semicontinuity. Individual perimeters then converge by lower semicontinuity and their finite sum.
* For clarity, convergence of the positional boundary measures here follows from that strict perimeter convergence. For each label the distributional derivatives of its indicators converge weakly as vector measures, and convergence of their total masses forces the variation measures to converge weakly with their masses (use lower semicontinuity on open sets). Approximate the limiting normal in $L^1$ of its perimeter measure by a continuous vector field $w$ of norm at most one. The integrated error $\int|\nu_j-w|^2\,dP_j$ is at most $2(P_j(\mathbb R^2)-\int w\cdot\nu_j\,dP_j)$, whose limit can be made arbitrarily small. Here $P_j$ denotes the perimeter measure of this label. For tests of the normal projector, extend Lipschitz tests to matrices of norm at most one and substitute $w\otimes w$. This proves weak convergence of the measures $V$, hence bounded-Lipschitz convergence by compact support and equicontinuity of the test class.
* Resolve each higher junction in the finite graph inside a disjoint tiny polygon about it, filling the polygon with one incident label. At each distinct intersection with the polygon boundary one obtains a bend or a trivalent junction, since only one old edge arrives there. Take the added and removed lengths and the modified area arbitrarily small. Finally, if a prescribed area exceeds one, dilate the whole graph down by the reciprocal square root of its largest prescribed area; this factor tends to one as needed. For each fixed bounded target the changes in boundary measures vanish, and areas converge in measure by continuity of dilations in $L^1$. Taking the bounded approximations first, and only then removing the truncation, avoids any need for a uniform bound on the original support.

With positive limiting areas the normalized quantities in (1) are continuous under this convergence. For the set terms use continuity of dilation in $L^1$; for the boundary measures use the scaled pushforward formula and tightness. Taking an infimum over the same unit hexagons preserves continuity by the triangle inequality. This proves (1) for every finite list. For a countable list of finite totals keep the first $n$ labels and put the rest in the exterior. The new exterior perimeter differs from the old one by at most the tail sum of perimeters, by subadditivity and the perimeter identity for complements. Taking $n\to\infty$ proves the countable case and completes the proof.

[Marked-curve appendix](curve.md) · [prior results and limitations](sources.md) · [arithmetic checks](check.py) · [expected output](replay.txt).
