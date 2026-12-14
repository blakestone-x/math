# Twenty-one planar sites: the strict minimum, no selected seams, and at least three diameter trees (2686)

A positive realized distance is *rare* if at most 21 unordered pairs attain it. Let \(S\) consist of 21 distinct planar sites. Normalize the largest two distances to \(D>1\) and one; put
\[
 p=D^2-1,\qquad m=\min_{X\ne Y}|X-Y|,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
A diameter endpoint is called active. A selected seam is an isolate that is unit to two diameter mates of one pivot. Count only diameter components with edges in \(h\).

**Theorem.** Suppose \(h\ge3\), \(m<w\), and there is no selected seam. Then there are two distinct rare distances. The hypothesis is on actual selected seams, not on the number of geometrically possible seam junctions. Cuts, pins, hidden intermediate fan leaves and ten realized ranks are allowed. The result does not treat a selected seam, the weak minimum \(m\ge w\), fewer components, or unrestricted order 21.

## 1. Counterexample ranks and a stronger diameter bound

Suppose there is a failure. The diameter graph is a forest and there are at least three lengths by [2199][forest]. The diameter is rare; every other realized rank has at least 22 occurrences. Since there are 210 pairs, there are at most ten realized lengths, hence at most eight below one. The actual successive ratios from \(m\) through one are at most two by [1319][ratio]. Equivalently, a successive gap \(s>2r\) would make distance at most \(r\) an equivalence relation by triangle inequality, with all \(r\)-pairs diameters inside its classes, and thus at most 21 by the planar diameter bound. Nothing here applies a theorem to a 20-point subset. All-star components are already excluded by [2183][stars3] for \(h=3\) and [2086][stars4] for \(h\ge4\). Hence there is a nonstar tree.

Choose two vertex-disjoint diameters in that tree and one diameter in each of two other components. They have four distinct projective directions because disjoint diameters cross properly. Orient the two vectors at each projective gap \(\theta\) to form that angle (reversing a vector at the wrap). Exchanging heads preserves their sum and gives cross lengths at most one between components, hence \(2D\cos(\theta/2)\le2\). For the one possibly same-component gap the cross lengths have sum at most \(D+1\): two more diameter edges among the four endpoints would make a cycle in the forest. Set
\[
            \psi=\arccos(1/D),\qquad \tau=\arccos((1+1/D)/2).
\]
At least three of the four gaps cost \(2\psi\), and the last at least \(2\tau\), with \(\tau\le\psi\). Thus \(3\psi+\tau\le\pi/2\). At \(D=11/10\) the cosine of this angle sum is
\[
               \frac{7770-279\sqrt{903}}{22\cdot 1331}<0 .
\]
Both angles increase with \(D\), so \(D<11/10\). This is a four-chord bound that does not assume the two chosen edges in the nonstar are an induced matching. In particular
\[
       m<w<3/25:
       \qquad w< \sqrt{24/25}-\sqrt3/2<49/50-43/50 .
\]

Let \(a\) be the active population, \(c\) the number of cut endpoints, \(b\) the number of inactive sites with a unit partner (including \(c\)), and \(i\) the remaining inactive sites. Thus \(b=21-a-i\). A cut is a unit pair of diameter isolates. A nonstar needs at least four active vertices, so \(a\ge2h+2\ge8\). At \(a=8\) the only possibility is a bare four-vertex path and two single edges, already covered by [2180][hinge]. Hence \(a\ge9\), \(b\le12\).

## 2. Original unit budget with no selected seam

Let \(\beta\) count components with at least two edges and \(f=h-\beta\) the single edges. Let \(s\) be the number of multiedge stars; \(\beta-s\ge1\). The original diameter word and cut incidence are those of [1964][word] and [1960 §§1–2][cuts], as also accounted for in [2675 §2][previous]. Suppress \(u\) strictly intermediate fan leaves **only** for the order of the visible tight unit circles, not for multiplicities. In particular no occupied jump endpoint is lost. A nonstar retains at least four active vertices in its path, since every original pivot retains both extreme mates.

Let \(r\) be occupied jumps and \(g\) cut components, with \(r=g=c=0\) if there is no cut. The cut count is \(c-g\), \(g\ge r\), \(c\ge2r\), by monotone cut cells and the block decomposition. Let \(M,L,K\) count missing vacant unit legs, missing original switch marks, and missing occupied arms respectively. The active unit count is at most \(a-\beta-u-2r-M-L\): \(a-2h\) single steps, \(\beta\) first single steps, and \(u\) repetitions give \(a-2h-\beta-u\) switches, besides \(2(h-r)\) possible legs. The actual active-to-cut unit count is at most \(4r-K\).

Let \(j\) count noncut isolates with two unit supports. By [2255 §2][visibility] the tight circle arcs have one positive arc per visible center, consecutive junctions each have precisely two supports, and there are no triple contacts. The unit disk intersection has interior by \(D/\sqrt2<1\). Noncut supported isolates therefore contribute \(b-c+j\) units. A non-jump selected gap would be a selected seam, ruled out by the actual premise. Nor is either side of an occupied jump selected: the two unit contacts to its ends could not both cross a cut line separating those ends. Thus \(j\le\min(b-c,2(h-r))\). Adding the contributions and using unit richness gives
\[
             j-M+r-K\ \ge\ 1+\beta+u+i+L+(g-r).              \tag{1}
\]
This is the original budget at 21; no global claim about a smaller subset or nine-slot seam obstruction enters.

There is one additional bound on the left side of (1). By [2604 Theorem A][full], with the actual at-most-eight-low palette and factor-two chain from §1, no vacant jump incident to a multiedge tree has both of its unit legs and both selected sides. Hence such a vacancy contributes at most one to the sum of selections minus missing legs. A bare–bare vacancy contributes at most two, and an occupied jump contributes at most one (its one minus missing arms). Since \(\beta\ge1\), the cyclic run of bare components has at most \(f-1\) bare–bare jumps if \(f\ge1\), and none if \(f=0\). In particular when \(h=3\) the left side of (1) is at most four. Thus \(i\le2\) in that case, including all choices of occupied jumps. Also \(b\ge2\): either there is a cut or (1) forces \(j\ge1+\beta\).

## 3. The strict minimum budget, including twelve supported sites

Use [2106 §1][active] for the active minimum comparison before imposing its separate sibling-separation condition. At \(D<5/4\), \(m<w\) leaves only pairs of leaves with the same pivot as possible active minimum pairs. In a fan, such a pair must be consecutive among those leaves on their short diameter-circle arc; a skipped leaf would be closer. A nonstar retaining a path has \(2+u_s\) original leaves at at least two different pivots, where \(u_s\) are its suppressed leaves. A multiedge star has \(2+u_s\) leaves at one pivot, and a single edge gives no such pair. Thus inside the active vertices at most \(u+s\) minimum pairs occur.

By [2221 case (a), part 1][minimum], all active-to-supported minimum pairs form a matching and every unit support of a matched isolate is a diameter mate of its active match. A cut endpoint cannot be matched (it has an inactive support). A double cannot be matched either, since its two supports would make a selected seam, contrary to hypothesis. This gives at most \(b-c-j\) mixed pairs.

The same source gives degree two and consecutive hull edges for the minimum graph on supported isolates. We check the cycle exclusion even when \(b=12\), beyond its stated eleven-site cutoff. If a cycle exists it uses all \(b\) sites in cyclic order, so their perimeter is \(bm\). For each supported site choose its length-one exposing normal pointing away from an actual support point, as in [2221 §3][minimum]. Their directions occur in cyclic order. Adjacent cycle normals have smaller angle below \(90^\circ\) because their vector difference is at most \(D+m<\sqrt2\); their actual positive cyclic gap is below \(240^\circ\) because both lie in the interiors of adjacent outward cones of widths at most \(120^\circ\). Thus every cyclic gap is below \(90^\circ\). The unit-normal polygon has perimeter at least \(4\sqrt2\) by the concave chord bound on \([0,\pi/2]\). Its projection width in any direction is at most the corresponding width of the supported polygon plus \(D\), since the support points lie in the original diameter. Integrating widths gives a perimeter at most \(bm+\pi D\). But \(bm+\pi D<12(3/25)+(22/7)(11/10)=857/175<5<4\sqrt2\). Contradiction. Hence there are at most \(b-1\) minimum pairs within the supported sites.

Let \(G\) be the minimum graph on the \(i\) remaining inactive sites and \(\ell=|E(G)|-\tau(G)\), with \(\tau\) its vertex-cover number. By [2221 part 2][minimum], the number of minimum pairs touching these sites is at most \(3i+\ell\), with the inside pairs counted once. From \(j\ge1+\beta+u+i-r\) and \(j\le b-c\) follows
\[
                 2i\le20-a-u-\beta-c+r\le10 .
\]
For \(i\le2,3,4,5\) the respective upper bounds on \(\ell\) are \(0,1,3,4\). For \(i=4\) four equidistant planar sites are impossible, giving at most five edges and a cover of size at least two if there are at least four edges. For \(i=5\) no two distinct centers have three common minimum neighbors (two equal-circle intersections at most), so \(K_{2,3}\) is forbidden. A graph on five vertices with at least eight edges contains \(K_{2,3}\): with zero or one missing edge this is immediate (use the missing edge's ends if there is one); with two disjoint missing edges take the ends of one missing edge, and with two incident missing edges take the other two vertices as the side of size two. Thus there are at most seven edges; with seven edges a cover of size two would force all six edges between the cover and the three outside sites, again \(K_{2,3}\). Covers of size zero or one give no positive \(\ell\) beyond three. This proves the stated five-site bound.

## 4. Exhaustion

The minimum is rich. Add the four disjoint minimum costs, substitute \(b=21-a-i\) and (1), and obtain
\[
 22\le u+s+(b-c-j)+(b-1)+3i+\ell,
 \qquad
                  2a+(\beta-s)+(c-r)\le18+\ell .           \tag{2}
\]
For \(h=3\), (1) with the vacancy-score bound gives \(i\le2\), hence \(\ell=0\). The left side of (2) is at least \(19\) by \(a\ge9,\beta-s\ge1,c\ge r\), impossible. For \(h\ge4\), \(a\ge10\) and the pin bound gives \(i\le4\), so \(\ell\le3\). Equation (2) now forces \(a=10,c=r=0,\beta-s=1\). Since \(a\ge2h+2\) and a nonstar has at least four vertices, the whole nontrivial graph is a four-vertex path plus three bare edges. This is excluded at all orders by [2157][hinges], which allows arbitrary isolates and cuts. This finishes the claimed sector.

No prior result excluding all positive-rank selected seams is assumed. In particular a future seam exclusion for nine nondiameter ranks at this order is not a proof dependency; selected seams remain outside the theorem. The supplementary exact checker only enumerates graph cover bounds, tests the scalar guards and the abstract accounting; it does not search geometric realizations, replace the geometric comparisons, or use any unsettled n21 case.

Run **sha256sum -c 2686.sha256** and **python3 -IB verify.py | diff -u replay.txt -**. The cited proofs are pinned in `sources.sha256` at the indicated public repository commit.

[ratio]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[stars4]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[active]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[hinges]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md
[hinge]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md
[stars3]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[visibility]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[full]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-full-vacancy-unit-count-2604/theorem.md
[previous]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/two-rare-distances-twenty-sites-2675/theorem.md
