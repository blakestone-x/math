# Pressure-free exact products from compatible scalar cuts

**Tree metrics, the weighted Hamming square, and the full cubic two-cut compatibility table**

## 1. Cut representation and product rigidity

Let \(B\) be a compact connected smooth Riemannian base (possibly with smooth free boundary), Euclidean space, or a Euclidean half-space, with the ordinary volume and relative perimeter. Let \(Y\) be a compact connected smooth Riemannian fiber of positive dimension, possibly with smooth free boundary, and use the product metric and ordinary volume. Write \(I_B(a)\) for the scalar isoperimetric profile of the base.

Let \(H\) be a finite set of labels with the constant metric
\[
 \sigma_{ij}=\sum_{e=1}^r c_e\,|\mathbf1_{G_e}(i)-\mathbf1_{G_e}(j)|,
 \qquad c_e>0,\quad \varnothing\ne G_e\subsetneq H .
 \tag{1}
\]
The corresponding cut code is injective because this is a metric. On a compact base fix positive label volumes \(x_i\) summing to \(|B|\). On a noncompact base fix all positive finite label volumes with one infinite exterior, and complement each \(G_e\) if necessary so it excludes that exterior. Let \(m\) denote the smallest prescribed volume, excluding the infinite exterior. Write \(a_e=\sum_{i\in G_e}x_i\). For a partition \(\mathcal E\) define \(W_e=\bigcup_{i\in G_e}E_i\). Its perimeter, with each interface counted once and weighted by \(\sigma_{ij}\), is exactly
\[
                   P^\sigma(\mathcal E)=\sum_e c_e P(W_e).           \tag{2}
\]
Indeed a reduced \(i,j\) interface contributes to the reduced boundary of exactly the cuts that separate \(i,j\); the remaining multiple-cover pieces are negligible for Caccioppoli partitions. The identity also holds in the product with its relative perimeter.

Call a system of cuts compatible if a point's vector of cut memberships is an allowed label code, except on a null set, and the measure of the set with each label code is exactly \(x_i\). Equivalently it comes from a partition with the stated label volumes; label sets are recovered by intersecting cuts and their complements. Every weighted base competitor satisfies
\[
                   P^\sigma(\mathcal E)\ge L_B(x):=\sum_e c_e I_B(a_e).
                   \tag{3}
\]
A partition attains this lower bound if and only if its cuts are simultaneously compatible scalar minimizers. On a compact base absence of such a system gives a **strict** gap above (3) for the weighted minimum: by the metric finite-perimeter direct method [W, §2.1] that minimum is attained, and all \(c_e>0\).

**Product transfer.** If there are compatible minimizing scalar cuts, and
\[
                       h(Y)m^{1/n}>C_B,                             \tag{4}
\]
then the exact weighted product value is \(|Y|L_B(x)\), and all its minimizing clusters are exactly the products of the compatible-cut base minimizers with \(Y\), modulo null sets. The constant is the two-label constant of [U] for the given base; in particular it is independent of the number of cuts and their prices. Neither a pressure condition nor a bound on chamber-volume ratios occurs.

Indeed every cut has mass at least \(m\), and on a compact base its complementary mass is also at least \(m\). Apply the \(q=2\) result of [U] to each term in (2), with product cut volume \(|Y|a_e\), and sum. A compatible base system extrudes to equality. Conversely equality of the weighted sum forces scalar equality for every cut with strictly positive price. Scalar rigidity in [U] then makes every cut a product, and recovering the allowed bit patterns proves the full weighted classification. If no compatible system exists on a compact base, the weighted product value under (4) is instead strictly above the same **scalar-sum** lower bound, by the same attainment argument applied to \(B\times Y\). This does not decide whether minimizers at that other, larger weighted value are products.

The remainder gives complete compatibility decisions or explicit all-mass regimes. It does not claim to determine weighted profiles when this scalar-sum method is incompatible.

## 2. Tree metrics

For a positive-length finite tree carrying the labels, root at a labeled vertex and take \(G_e\) to be the labels on the side of edge \(e\) away from the root. Prune cuts with no labels on one side. Path distance is (1). Compatibility is exactly the nesting of descendant edge sets inside their parent, and disjointness between siblings; each vertex's phase is its incoming set minus its outgoing sets (or the whole base minus outgoing sets at the root). If using an unlabeled internal vertex this difference must be null. These conditions are both necessary and sufficient: the differences form the partition and the volumes telescope. 

On \(\mathbb R^n\), and on the relative half-space when \(n\ge2\), if all branching is at the exterior root (all remaining branches are paths), then compatibility holds for **every** volume list. In each branch the successive edge-cut masses decrease down the path. Use concentric balls, or concentric half-balls centered at the wall, in each branch, and place the outermost balls of distinct branches disjointly. In the half-space separate them by translations parallel to the wall. Equality cases are precisely the compatible systems of scalar balls or half-balls; the convenient construction need not be unique. For arbitrary trees the same argument works whenever the required child balls can be packed inside their parent balls, with distinct root branches placed apart. The half-line's two different finite branches cannot generally take disjoint scalar minimizers that both start at the wall; we do not claim the scalar-sum formula there. The direct weighted endpoint-walk result of [W0, §6] gives exact products on the half-line without this compatibility requirement.

For a path metric on a **round sphere or relative round hemisphere**, choose an endpoint label as root and use a single nested chain of caps. On the hemisphere put the cap center on the equator. The reflection of a relative competitor doubles volume and perimeter with no free-wall seam, and the full-sphere isoperimetric inequality gives the half-cap bound. Equality in the doubled inequality implies a reflection-invariant geodesic cap, centered on the equator at a nontrivial volume. This includes the interval model in dimension one, with endpoint-centered intervals. Thus every volume list is compatible, and (2)–(4) give the exact profile and all product minimizers. On these round bases and on the Euclidean models, together with [W0] for strict triangles, this covers **every** constant positive three-label metric for the all-ratios product conclusion.

## 3. A branching case: the weighted Hamming square

Use four labels \(00,10,01,11\), with positive fixed coordinate prices \(c_1,c_2\). Complementing bits if needed, take \(00\) as the exterior in noncompact models. The two cuts are
\[
 U=E_{10}\cup E_{11},\qquad V=E_{01}\cup E_{11},\qquad
 u=x_{10}+x_{11},\quad v=x_{01}+x_{11},\quad t=x_{11}.
\]
The code is the full square, so compatible scalar minimizers are precisely a scalar minimizer of volume \(u\) and one of volume \(v\) with overlap exactly \(t\). On a compact base, this last problem also makes sense when some atoms of the \(2\times2\) table are required to be zero: omit those labels and require the zero bit patterns to be null. The scalar transfer still works as long as the cuts and their complements are nontrivial and the smallest **present** prescribed label is used in (4).

On \(\mathbb R^n\), and on the free half-space for \(n\ge2\), every feasible overlap of two prescribed-volume balls or half-balls is attained. Place them concentrically for maximum \(\min(u,v)\), disjointly for minimum zero, then continuously translate one center. For a half-space the translation keeps both centers in the wall. Intersection volume is continuous under translation by \(L^1\) continuity of translated indicators (equivalently, null boundaries and dominated convergence). Thus this branching metric has the exact weighted value \(c_1I_B(u)+c_2I_B(v)\) and all product minimizers under (4) for **all** prescribed volumes. The minimizing pairs are exactly the balls or half-balls with the stated overlap, interpreted by their four membership regions. This is not the three-label path case and requires no diamond pressure. In the free half-line use instead [W0, §6] for the product theorem with endpoint conventions.

On a round sphere the same conclusion holds: concentric caps attain \(\min(u,v)\), antipodal centers attain \(\max(0,u+v-|B|)\), and a continuous path of centers fills the interval. Indeed opposite caps are disjoint when their angular radii sum to at most \(\pi\), and otherwise their union is the sphere, modulo boundaries; cap volume is strictly increasing in radius and complementary radius is \(\pi\) minus the radius. On a relative hemisphere of dimension at least two use equatorial centers, move continuously within the equator, and halve the reflected intersection volumes. Both endpoint constructions and every intermediate feasible overlap persist. This proves the all-volumes weighted profile and exact product statement for a genuinely branching metric on those compact bases as well.

## 4. Unit cubic torus: all allowable overlaps of two minimizing cuts

Use the exact scalar classification of [O, Theorem 1.1]: on the unit flat cubic three-torus the scalar minimizing sets at small volume \(0<a\le1/2\) are precisely balls of radius \(r=(3a/(4\pi))^{1/3}\) below \(a_0=4\pi/81\), circular tubes of radius \(R=\sqrt{a/\pi}\) about shortest closed geodesics between \(a_0\) and \(a_1=1/\pi\), and coordinate slabs of width \(a\) above \(a_1\). At \(a_0,a_1\) exactly the two adjoining types occur. Above one half take complements. In the unit cubic torus a shortest closed geodesic is parallel to a coordinate axis. Even in the equality statement “up to isometry” there are no extra orientations: lift a flat isometry to an affine isometry of the Euclidean cover, whose orthogonal part preserves \(\mathbb Z^3\), hence is a signed permutation matrix. This ensures the table below takes account of all orientations, not merely a chosen family of scalar candidates.

Independently complement either cut of mass above \(1/2\) (flip its bit in the label volume table), so the two cut masses now lie in \((0,1/2]\). The overlap to test is the new \(11\) entry after these permutations. For a scalar phase tie test **each** allowed choice of type independently and take the union of the resulting closed intervals.

For two chosen small-volume types, the possible overlaps are exactly the following:
\[
\begin{array}{c|c}
\text{Types and parameters}&\text{Closed interval of overlap volumes}\\ \hline
\text{Same type, masses }u,v&
 [0,\min(u,v)]\\[1mm]
\text{Ball radius }r,\ \text{tube radius }R&
 \displaystyle\left[0,\frac{4\pi}{3}
       \left(r^3-(r^2-R^2)_+^{3/2}\right)\right]\\[1mm]
\text{Ball radius }r,\ \text{slab width }w&
 [u-B_r(1-w),\ B_r(w)],\quad u=\frac{4\pi r^3}{3}\\[1mm]
\text{Tube radius }R,\ \text{slab width }w&
 [u-T_R(1-w),\ T_R(w)],\quad u=\pi R^2
\end{array}                                                     \tag{5}
\]
Here
\[
 B_r(s)=\int_{-s/2}^{s/2}\pi(r^2-z^2)_+\,dz,\qquad
 T_R(s)=\int_{-s/2}^{s/2}2\sqrt{(R^2-z^2)_+}\,dz .
 \tag{6}
\]
For a fixed geometric type the radii always satisfy \(r\le1/3\) and \(R\le1/\pi<1/3\). The list (5) has this proof:

- For equal types, center the models with common orientation for maximum overlap. For balls use antipodal centers to obtain disjointness; for tubes take parallel axes and antipodal centers in the two-dimensional transverse torus. The available separations are respectively \(\sqrt3/2\) and \(\sqrt2/2\), each larger than the corresponding sum of radii. For slabs take the same normal and consecutive disjoint intervals, since the two widths sum to at most one.
- Slice a ball across a tube's axial coordinate. Its circular transverse slices have areas \(\pi(r^2-z^2)_+\), and the tube's transverse disk has area \(\pi R^2\). The slice overlap is at most the smaller area, attained on every slice by taking common transverse centers. This is true on the flat two-torus as well, with the concentric disks of the indicated radii. Integrating the smaller area gives the middle-line upper endpoint of (5). Disjointness is possible by separating their transverse centers by \(\sqrt2/2\), exceeding \(r+R\).
- For a ball and a slab use the slab normal as slicing coordinate. The slice area is the first symmetric decreasing integrand in (6), extended periodically; its superlevels are centered circular intervals. Layer cake shows that every arc of width \(w\) catches at most the centered integral \(B_r(w)\), and complementation gives the lower endpoint. Both choices are attained.
- The same calculation applies to a tube and a slab when the slab normal is perpendicular to the tube axis, with the slice length in the transverse disk multiplied by the unit axial length. The slice area is the second integrand of (6). If instead the slab normal is parallel to the tube axis, the overlap is always \(uw\); that number is the average of the perpendicular overlap over slab translations, so already lies in its interval. No other axis relation is possible by the scalar classification.

In each case one orientation choice realizes both extrema, and a continuous translation connects them. Thus all intermediate overlaps really occur. There is no assumption that a pair of independently minimizing cuts has a common center, common axis, or a favorable arrangement in an incompatible case.

**Consequences.** For positive-volume four-label Hamming-square data on the cubic torus, (5) is an exact if-and-only-if criterion for the weighted scalar-sum value, including all phase ties and bit complements. When compatible it gives the full base and high-Cheeger product classifications from §1, in terms of all scalar model pairs with the tested overlap. When incompatible it gives a strict scalar-sum gap on both compact base and high-Cheeger compact product, without any statement about shapes or product status at the larger weighted minimum.

The same overlap table decides every **three-label path-metric** compatibility case on the cubic torus: take its two nested cuts of masses \(0<a<b<1\) with prescribed overlap \(a\), then perform the same complements. This is the Hamming square with one membership pattern absent; no absent label is included in \(m\). For example, throughout
\[
             \frac{4}{3\pi^2}\le a<\frac{4\pi}{81}
                           <b<\frac1\pi
\]
the required ball cannot lie in the required tube, since \(r\ge1/\pi>R\). This is a strict gap for that scalar-sum value despite the existence of both scalar optimizers individually. For a longer path with several cut masses, §1 gives a simultaneous-nesting criterion; pairwise fits alone are not used to conclude a simultaneous construction.

## 5. Sources and scope

* [U] [Large clusters on products: an exact cylinder theorem without volume-ratio bounds](https://github.com/blakestone-x/math/blob/9d81baf6e6d1c97fdccbc61d0b76b60bd1813499/Square-Partitions/arbitrary-ratios-product-isoperimetry-3495/theorem.md), two-label cases in compact, Euclidean and free half-space bases.
* [W] [Thin factors for weighted clusters: variable tensions, warped metrics and a local no-wetting criterion](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md), §2.1 metric lower semicontinuity and compact existence. [W0] [Exact products at arbitrary volume ratios for strictly triangular double bubbles and further metric tensions](https://github.com/blakestone-x/math/blob/8a87947e44eb960f9f1b7a794c24bc62f4e949ea/Square-Partitions/weighted-arbitrary-ratios-products-3503/theorem.md), for the strict metric theorem and the separate one-dimensional endpoint proof.
* [O] OpenAI, [The Isoperimetric Conjecture for the Cubic Flat Three-Torus, Theorem 1.1](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/article.pdf); see the corresponding exact [scalar theorem statement and equality classes](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/CubicTorus.lean). In that statement the models use the unit orthonormal quotient, and exactly the adjacent closed intervals are used at both ties. The Lean comparator file is the benchmark statement, not a new formalization of this paper's compatibility claims.
* The classical scalar equality descriptions on Euclidean space and the round sphere are the ball and cap theorems (e.g. [Ros, *The isoperimetric problem*](https://www.claymath.org/wp-content/uploads/2022/03/cmip02.pdf#page=205)). The relative half-space and hemisphere descriptions used here follow by the reflection arguments given in §2: in the half-space, the doubled equality ball must have its center on the reflecting wall.

Only simultaneous scalar-cut attainment is addressed in the incompatible cases. No priority, external peer review, formal certification, global weighted classification on all cubic masses, or stronger Cheeger necessity is asserted.
