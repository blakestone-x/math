# Selected-run length at most three in the order-21 two-component branch (2826)

Normalize the two greatest distinct distances to \(D>1\) and one. Count all original unordered site pairs; a length is *rare* if its multiplicity is at most the original number of sites. A selected seam is an isolate \(Y\) at unit distance from two original diameter mates \(L,R\) of a pivot \(U\); its displacement is \(q=UY\). The retained paths use the original fan convention of [1964][word]: suppress only the degree-one mates that are strictly intermediate in a fan, never the extreme mates.

**Theorem A (geometric).** In an original diameter forest with \(h\ge2\) components containing edges, suppose \(s\) selected pivots have a common displacement \(q\). Write \(x\) for their common mate span and \(\alpha=2\arcsin(x/(2D))\). Then
\[
                         s\alpha+2h\arccos(1/D)\le\pi.
\]
In particular, if \(q\ge1/13\), four such pivots cannot have heptagonal mate-span ratio \(x/D=2\sin(\pi/14)\), whether or not the pivots are consecutive and regardless of cuts.

**Theorem B (four-run exclusion).** In the same forest with \(h\ge2\), if there are at most ten actual distances, there cannot be four consecutive retained selected pivots with a common displacement \(q\ge1/13\). In particular every selected run in an original order-twenty-one two-component failure has length at most three.

**Corollary (one pin, high gap).** In the original order-twenty-one two-component branch, suppose there is exactly one diameter-isolate without a unit partner, and \(D-m>d\), where \(m\) is the minimum and \(d\) the third-largest length. If the original retained path orders \(t_1,t_2\) satisfy
\[
           \left\lfloor\frac{t_1-2}{4}\right\rfloor+
           \left\lfloor\frac{t_2-2}{4}\right\rfloor\ge2,
\]
then there are two rare distances. In particular this applies when both retained paths have at least six vertices. More generally it suffices that there are at least two unselected original pivots. It is an explicitly scoped one-pin conclusion, not a solution of the unrestricted order-twenty-one problem.

## 1. Original angular budget

Every original active site is strictly exposed by a diameter disk about one of its mates. Disjoint diameter chords cross properly, since if they were opposite sides, the diagonals of their strict quadrilateral would have greater total length than \(2D\). For any selected pivot choose a diameter chord from another component. That chord crosses both marked spokes, so its endpoints and the two mates of the pivot have the exterior chord and the mate span as opposite sides. The diagonals are cross-component and at most one. Therefore \(D+x<2\), in particular \(x<1\). In coordinates on the mate line the inward unit intersection has displacement
\[
          q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4};
\]
the other intersection is farther than one from \(U\) and cannot be the isolate. Rationalization makes this expression strictly increasing in \(x\), so equal shifts give equal spans. The unit disk about \(Y\) cuts the circle of radius \(D\) about \(U\) in the short arc with endpoints \(L,R\), so these are indeed its extreme original mates.

Use the original rolling angular word as in [2812, §1][nopin], which does not use its no-pin hypothesis for the original angular order. Explicitly, at a diameter direction the endpoints are the unique extrema of projection, because equality at a different site would exceed the diameter disk at the opposite endpoint. The two support extrema advance monotonically in their respective cyclic vertex indices as the direction rotates, so this is the lifted original word of [1964][word]. Start inside an open ordinary component gap. Every unoriented diameter occurs exactly once in the half-turn, with the endpoint swap at wrap, and the total directed angle is \(\pi\). A pivot's fan directions are contiguous and their angular interval from its two extreme spokes is exactly \(\alpha\) at a selected pivot. Distinct pivot fans share at most the single diameter between them, hence no open angular interval is counted twice. In a forest each nontrivial component is a consecutive block, so there are \(h\) ordinary jumps. At any such jump the sum of the two facing oriented diameter vectors is the sum of their exchanged head legs, which are between components and each have length at most one. Hence each jump contributes at least \(2\psi\), \(\psi=\arccos(1/D)\). These gaps are disjoint from the original fan intervals. This gives the claimed angular inequality without using actual cut placement.

If \(q\ge1/13\), then
\[
 D^2=1+2q\sqrt{1-x^2/4}+q^2
      > 1+\frac{173}{1300}+\frac1{169}>\left(\frac{16}{15}\right)^2
\]
using \(x<1\) and \(\sqrt3>173/100\). If \(s\ge4\) and \(\alpha=\pi/7\), the angular inequality with \(h\ge2\) gives \(\psi\le3\pi/28\). But \(\cos(3\pi/28)>1-\tfrac12(33/98)^2>15/16\), using \(\pi<22/7\), whereas \(1/D<15/16\). Since cosine is strictly decreasing on this range, \(\psi>3\pi/28\), contradiction. This proves A.

## 2. Four-run consequence and one-pin count

Apply [2822][heptagon] to any four consecutive actual retained selected pivots of common displacement \(q\ge1/13\) under the at-most-ten actual ranks hypothesis. Its conclusion is a six-vertex step-three regular heptagon segment; at an internal pivot the angle between the two diameter spokes is \(\pi/7\). A excludes it when there is any other nontrivial component. In an original order-twenty-one two-component failure, [2795][seams] and the original radial threshold in [2788, §1][band] give these hypotheses: the common selected shift is \(m>1/13\), there are ten actual lengths, \(D\) is rare, and the original graph is a forest. Any four consecutive selected members of a longer run would be the already excluded subrun, proving B.

For the one-pin claim, a mixed minimum \(XY=m\) with \(Y\) an isolate has \(TY\ge D-m>d\) for every diameter mate \(T\) of \(X\). As \(Y\) is an isolate, \(TY\le1\); thus \(TY=1\). In particular the sole pin cannot be an endpoint of a mixed minimum. If \(X\) is a nonleaf and pays a mixed minimum, its extreme mates are unit from \(Y\), so it is selected. Every unselected pivot therefore supplies an unused active minimum slot. By B each disjoint block of four internal vertices in a retained path has an unselected pivot. The original suppression preserves all nonleaves, precisely the internal retained vertices, so those blocks give at least the claimed number of unused slots.

Use [2819, §§1–4][allruns] for the missing-side argument **on the supported hull**, not its no-pin conclusion. This argument uses the original palette, leaf fan and supported matching; neither the quantitative margin nor the absence of an all-minimum successor chain requires that any pin be supported or absent. In a true-leaf run on \(f\) leaves with \(l\) supported matches, its \(f-1\) sibling edges and \(l\) mixed pairs are offset by at least \(l-1\) distinct missing supported sides if \(l\ge1\), giving cost at most \(f\). There are no mixed contacts to the pin here, so every other active contributes at most one and the unselected pivots contribute none. Let \(a\) count actives, \(B_0\) supported isolates, \(u_0\) unselected pivots, and \(C_0\) supported minimum neighbors of the pin. Hence
\[
                     \mu(m)\le a-u_0+B_0+C_0 
                            =20-u_0+C_0 .
\]
The local support-normal cap in [2249, §2][normal] gives \(C_0\le3\) with its geometric hypothesis \(D+3m<\sqrt3\). In fact the original scale \(D<7/6\) of [2812, §1][nopin] and \(m<w\) give \(D+3m<7/6+\sqrt{10}-3\sqrt3/2<\sqrt3\). The cap needs no global hypothesis of that older theorem: any two supporting normals here differ by at most \(D+2m<\sqrt3\) and fit in one arc of width less than \(120^\circ\); each such normal strictly prefers its own ray in scalar product at the pin. With rays separated by at least \(60^\circ\), four represented angular cells would require traversing two entire cells of width at least \(60^\circ\), impossible. Thus \(u_0\ge2\) forces \(\mu(m)\le21\), giving the second rare length. This proves the corollary. An additional sufficient high-gap check is \((t_1+t_2-5)\alpha+4\psi>\pi\), since there are \(t_1+t_2-4\) pivots and A then forbids all but one to be selected.

The proof reduces only the stated local run and pin sector. No chart searches or pending all-length run theorems are used. Run `python3 -IB verify.py | diff -u replay.txt -` for the exact scalar checks.

[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[nopin]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[heptagon]: https://github.com/blakestone-x/math/blob/3491fbf8d9a6505e05ea3e4365b859d70cfd056b/Erdos-132-convex-lattice/four-equal-seam-run-heptagon-2822/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[band]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[allruns]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md#2-minimum-pairs
