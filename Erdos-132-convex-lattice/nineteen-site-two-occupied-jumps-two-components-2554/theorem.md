# Two occupied jumps exclude a nineteen-site diameter forest with two components

Call a positive distance *rare* on a nineteen-point set if at most nineteen unordered pairs realize it. A *cut* is a pair of diameter isolates attaining the second-largest distinct distance. In the diameter-cell order opened at a cut, a *jump* is a simultaneous advance of both coordinates, including the wrap with exchanged coordinates. A jump is *occupied* if some cut joins its two open shores, as in [1960][ledger] §1.

**Theorem.** Let nineteen distinct Euclidean plane points have exactly two nontrivial diameter components. If both jumps are occupied, then there are two different rare distances.

This combines the no-gap seam exclusion with an original-set unit count and existing path–edge theorems. It needs no hull-size condition, no restriction on the number of cuts at a jump, and no initial assumption about unit support, pruning, deficit, or the minimum distance. The case of only one occupied jump is not treated. Neither the unrestricted nineteen-site case nor Erdős–Pach #132 is asserted.

## 1. No gap can supply a supported double

Suppose that the two-rare conclusion fails. Use [1960][ledger] §1: opening at a cut makes the diameter graph a forest, with one block of cells per nontrivial component and a jump between the blocks. Normalize the two top lengths to \(D>1\) and one. The diameter has fewer than nineteen pairs by acyclicity, hence all nondiameter ranks have at least twenty pairs. In the 171 unordered pairs there are consequently at most eight nondiameter ranks, including one. By [1319][gap], successive nondiameter lengths up to one have ratios between one and two, allowing equality at the upper bound. If there are fewer than seven low lengths, prepend successive halvings at the bottom; if there are no lows, start the halvings at one. This fits the precise nine-slot palette of [2541][seam]. There is no constraint from this construction on the ratio of the diameter and the unit distance.

Write \(A\) for the diameter endpoints, \(C\) for the cut endpoints, \(E\) for the remaining diameter isolates with a unit partner, and \(I\) for isolates with no unit partner. An \(E\)-site has all its unit partners in \(A\) by definition. The intersection of the unit disks at \(A\) has interior: the midpoint of either cut is strictly inside each of these disks, since its distinct endpoints belong to all of them. By [2255][arcs] §2, there is no triple tight point, and each tight arc is connected and has positive length. Its center is visible unless it is a strictly intermediate mate in a diameter fan. The arcs occur in the cyclic order of the visible centers: the reversed outward normal at a contact strictly exposes that center among the centers, by subtracting the disk inequalities. Thus an \(E\)-site with two unit partners, a *double*, selects a gap between consecutive visible centers.

For clarity, the visible polygon uses exactly the cell word with the intermediate fan leaves suppressed, for recording gaps only. A run of like single steps traverses a fan at the fixed coordinate, retaining its two extreme mates. Every intermediate mate is a leaf: both neighboring steps advance its own coordinate, so its index occurs in only that cell. Suppressing these intermediate leaves cannot affect either shore of a jump. Each gap of the visible polygon is therefore either a jump shore or a seam with ends that share a diameter pivot. A seam cannot be selected: its two mates \(L,R\) satisfy \(LR\le1\) because a further diameter \(LR=D\) would give a triangle. A double \(Y\) at this seam would give \(UL=UR=D\), \(YL=YR=1\), and \(LR\le1\) on four distinct sites, contrary to [2541][seam] and the nineteen-site palette. This step does not use a minimum-gap condition.

At any occupied shore an actual cut has its endpoints in the two opposite gaps. Its line strictly separates the two active endpoints bounding each shore, by their strict convex order. The two unit edges of an \(E\)-double are disjoint from that cut and must both properly cross it by [1960][ledger]. They cannot go from the same site to the two separated endpoints. Since both jumps are occupied, there is no selectable gap and hence no double.

## 2. Saturation forces a bare path and a separate edge

Let \(N\) be the number of unit pairs, \(q=2\) the number of occupied jumps, and \(g\ge q\) the number of components in the cut graph on \(C\). Write \(\beta\) for the number of multiedge diameter components, \(u\) for the number of suppressed intermediate fan leaves (the repeated single steps), \(i=|I|\), and \(k=k_A+k_C\) for missing original active slots and cut arms. With no doubles, the original-set identity (1) of [1960][ledger] gives
\[
N-19=2q-g-i-\beta-u-k
     =2-\beta-[\,i+u+k+(g-2)\,].
\]
If both components are stars, including the case of a single edge as a star, use [2215][stars] directly. Otherwise \(\beta\ge1\). Unit richness gives \(N-19\ge1\). Every bracket term is nonnegative, so necessarily
\[
             \beta=1,\qquad i=u=k=0,\qquad g=2,\qquad N=20.
\]
After all intermediate mates are suppressed, successive single steps alternate, making a path in each multiedge block: each next edge attaches at the new endpoint of the preceding edge, and a switched coordinate prevents attachments to an earlier pivot. Here there were no suppressed sites, so the original nonstar component itself is a bare path \(P_\ell\) on \(\ell\ge4\) vertices. The other component is a single edge. Every site meets a top-two edge; in particular the inactive sites may be supported by other inactive sites through their cuts. No diameter pair was removed or reweighted in the count.

## 3. A four-direction bound

Put \(p=D^2-1\). Choose two vertex-disjoint diameter edges in the nonstar component, the separate diameter edge, and one cut. The four chords cross pairwise properly, so they have four distinct directions modulo \(\pi\). Also \(D\le2\), by the triangle inequality through a diameter isolate on a cut. Define
\[
\chi=\arccos((2-p)/(2D)),\qquad
\psi=\arccos(1/D),\qquad
\tau=\arccos((1+1/D)/2).
\]
For each consecutive gap \(\theta\) in the projective direction order, orient the two vectors to have angle \(\theta\), including at the wrap. Exchanging their heads gives two vectors with the same sum. For a gap incident to the unit cut, each exchanged length is at most one because each goes to a diameter isolate. Squaring the sum gives \(D^2+1+2D\cos\theta\le4\), or \(\theta\ge\chi\). Of the remaining two gaps at least one joins diameters from different components, since only two chosen diameters are in the path. The exchanged lengths are at most one there, so \(2D\cos(\theta/2)\le2\), or \(\theta\ge2\psi\). In the remaining gap the exchanged lengths sum to at most \(D+1\): if both were \(D\), together with the disjoint starting diameters they would make a four-cycle. This gives \(\theta\ge2\tau\). The four gaps sum to \(\pi\), whence
\[
                 \chi+\psi+\tau\le\pi/2.                 \tag{1}
\]

All three terms increase with \(D\) over the realizable range, since their cosine arguments decrease. At \(p_0=3/10\) put \(D_0=\sqrt{13/10}\). Squaring the positive rational endpoints proves
\[
  57/50<D_0<1141/1000,\qquad 547/1000<\sqrt{3/10}.
\]
The angle addition identity is
\[
 4D_0^2\cos(\chi+\tau)
   =(2-p_0)(1+D_0)
     -\sqrt{p_0(8-p_0)(3D_0+1)(D_0-1)} .
\]
The first term is less than \(36397/10000\); the radicand exceeds
\[
 (3/10)(77/10)(221/50)(7/50)>(239/200)^2 .
\]
Therefore the identity gives
\[
4D_0^2\cos(\chi+\tau)<
\frac{36397}{10000}-\frac{239}{200}<
4\,\frac{57}{50}\,\frac{547}{1000}< 4D_0^2\sin\psi .
\]
At this positive value of \(p_0\), both \(\chi\) and \(\tau\) belong to \((0,\pi/2)\), so comparison of cosines contradicts (1). Strict monotonicity yields \(p<3/10\), hence \(D<8/7<5/4\).

## 4. The two minimum regimes

There is a realized distance below one: otherwise the nineteen disjoint open disks of radius \(1/2\) about the sites lie in a disk of radius \(D+1/2<23/14\) about any one site, and this contradicts \(19/4>(23/14)^2\) by area. Thus the three largest ranks \(D>1>d\) in the following inputs exist. Let \(m\) be the minimum and put \(w_*=\sqrt{D^2-1/4}-\sqrt3/2\).

* If \(m\le w_*\), apply [2106][minimum] Theorem 1, case 1. Its forest and \(D<5/4\) hypotheses hold. The sibling-separation premise is vacuous: the two leaves of a bare path of at least four vertices have different neighbors, and the leaves of the single edge also do. Its parameter \(i\) is zero by the count in §2, using exactly its convention that an inactive unit partner suffices. There is no requirement on \(d\) beyond the existence of the top three lengths in case 1. The theorem gives at most nineteen minimum pairs, contrary to failure. In particular \(m=w_*\) is included here.
* If \(m>w_*\) and \(\ell=4\), apply [2244][hinge], assertion 3 (a bare four-vertex path and a separate star, including a single edge). That theorem has no cut or minimum-gap restriction. If \(\ell=5\), use [2276][five] at nineteen sites, which allows cuts at either or both jumps. If \(\ell\ge6\), the bare path has graph diameter at least five in edges, so [2278][long] applies to two occupied jumps at the weak minimum gap. For \(1-d^2\le p\) it provides a rare third rank under unit richness, including equality in the deficit. For \(1-d^2>p\) use its stated all-deficit consequence via the high-deficit forest theorem [2160][high]; no third-rank claim in this last case is needed.

This proves the theorem. No vacancy-score lemma enters this proof; the one-occupied-jump and no-cut cases are left open by this argument.

The optional diagnostic verifies the exact rational angular comparisons and the saturated count; the proof here uses no new computational geometry search. Run **python3 -IB verify.py** and compare [replay.txt](replay.txt).

[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/7ae0ead15af2076c8516f727b1f456f18850e06d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[hinge]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[five]: https://github.com/blakestone-x/math/blob/0aeebd69ef9e6788e06cce9f584c9e40c3c24f69/Erdos-132-convex-lattice/n19-five-vertex-diameter-path-and-edge-with-cuts-2276/theorem.md
[long]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
[high]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/all-high-deficit-diameter-forests-2160/theorem.md
