# Nine lengths: two components without cuts, or all multiedge components

Call a positive distance *rare* on \(n\) distinct planar sites if at most \(n\) unordered pairs attain it. A *cut* is a pair of diameter isolates at the second-largest distinct distance.

**Theorem.** Let \(n\ge19\) distinct Euclidean plane points have at most nine positive distances. Each of the following hypotheses implies two distinct rare distances.

1. The diameter graph has exactly two nontrivial components and there is no cut.
2. The diameter graph has at least two nontrivial components, each with at least two edges. Cuts are unrestricted.

**Twenty-site corollary.** Either conclusion at \(n=20\) holds without a bound on the number of distances.

This is a small-palette synthesis using published local obstructions. It does not address the remaining cut cases with single-edge components, at least three components including single edges in the no-cut case, or unrestricted twenty-point sets.

## 1. Isolates and admissible gap labels

Suppose there were a failure. By [2199][forest] its diameter graph is a forest, the top three lengths exist, and after normalizing them to \(D>1>d\), one has \(1-d^2<D^2-1\). The diameter itself is rare. All nondiameter ranks, including the unit distance, occur at least \(n+1\) times. By [1319][gap] the ratios between consecutive actual ranks through the unit rank are at most two. Prepending halvings when needed gives seven low slots, followed by one and \(D\), as in [2541][seam] and [2302, §1][local]. This is a list of permitted lengths, and some slots may be unoccupied.

There are at least two diameter isolates. Altman's convex distance bound, as stated in [Fishburn, Theorem 1][hull] and [Amit–Claude, Theorem 9][ac], gives at most nineteen strict hull vertices, and every diameter endpoint is strictly exposed. This suffices at \(n\ge21\). At \(n=20\), nineteen strict hull vertices would attain odd equality and form a regular nineteen-gon. Any additional point off its center has at least ten distances to its vertices, because two circles with distinct centers meet at most twice. The center instead contributes its radius \(R\), which is not a chord \(2R\sin(\pi k/19)\) for \(1\le k\le9\), since equality would give \(6k=19\). Thus the hull has at most eighteen vertices. At \(n=19\), the nineteen-hull equality case is a regular polygon and is not a failure. If there are eighteen hull vertices, the convex distance bound forces exactly nine lengths and so at most \(171-8\cdot20=11\) diameter pairs. A two-component forest then has at most thirteen actives; in part 2 each component has at least two edges, so there are at most five components and at most sixteen actives. If the hull has at most seventeen vertices, use that bound directly. This proves the inactive population assertion in both parts.

Use the diameter word of [1867][word]. Its simultaneous steps, including the wrap with exchanged coordinates, are the *jumps*. By [1964, §3][matching] the active forest is read in consecutive component blocks, with one jump between successive blocks. When a cut exists, its two endpoint gaps are exactly the two shores of one of the jumps, as in [1960][ledger]. Such a jump is called *occupied*.

An isolate that has a unit contact but no cut partner has only active unit partners. The intersection of the active unit disks has interior by the midpoint of two isolates, since all isolates are in every such disk. By [2255, §2][arcs], no contact has three active supports, the visible centers have positive connected arcs, and the invisible centers are strictly intermediate mates in diameter fans. For a point \(T\) in the interior of the smooth arc centered at \(P\), put \(v=T-P\). Every other active center \(Q\) satisfies \(2v\cdot(P-Q)+|P-Q|^2\le0\), so \(-v\) strictly exposes \(P\) among the centers. The outward boundary normals \(v\) turn cyclically, hence the centers of their arcs follow the cyclic hull order. The repeated single steps in the word account for precisely the invisible leaves, by [1964, §1][matching]. Deleting them only coalesces steps in a constant-coordinate fan: both ends of the fan survive, and a jump endpoint is extreme in its own fan. Thus each consecutive visible gap is either an original ordinary jump side or between two mates of a common diameter pivot. There are at least four visible centers, since each of at least two components retains an edge. The deletion is only for reading the gaps, not for the original count. An isolate with two active unit partners and no cut partner is a *double*, selecting such a gap, at most one per gap.

The span between two mates of a common pivot is at most one, since a further diameter would make a triangle. [2541][seam] forbids a double at such a gap (a selected seam) given the stated palette and \(n\ge19\). An occupied jump shore also cannot be selected: its active endpoints are separated by the line of an actual cut through its shores, whereas both support edges of a double would have to properly cross that cut. Thus every double selects one side of a vacant jump.

## 2. A fully marked jump cannot select both sides

If there are just two star components, use [2215][stars], including K2 as a star. Otherwise, in part 1 a nonstar component neighbors both jumps. In part 2 each jump neighbors a multiedge component; if there are just two components choose the nonstar (both-star cases were just excluded). Consider an arbitrary vacant jump. Use the jump word in an orientation toward that component's end, exchanging chains as needed so the last single step advances the first coordinate. The last two original cells of this block and the first cell of the other block are
\[
                    (Z,R),\ (W,R),\ (N,S).
\]
This is a reading in the original list: \(Z\) need not survive fan pruning. The two disjoint forward coordinate chains give strict cyclic order \(W,N,R,S,Z\), up to reflection. We have \(WR=RZ=NS=D\). The optional distances \(ZN,ZS\) are at most one since they connect different diameter components.

We next verify that \(WN,RS,WZ\) are strictly low. With a cut, open the word at that occupied wrap and put the vacant jump in the interior of the reading. The three pairs then lie in the two common chains of the chosen cut, hence are low by [1960, §1][ledger]. Without a cut, use the possible mark slots of [1867][word]: an active unit pair is either a crossed leg at a jump or an opposite corner at an unlike single-step switch, the latter joining the endpoints of a three-edge run within one tree. \(WZ\) has graph distance two through \(R\), so is neither a diameter nor a switch mark nor a crossed leg. \(WN,RS\) are cross-component ordinary sides, not switch marks, and are not legs at this jump.

For at least three blocks, the two given components meet at only one jump in the cyclic list. For exactly two blocks, orient them as \(A\) then \(B\), with the nonstar block \(A\) ending at \((W,R)\), starting at \((A_1,A_2)\), and \(B\) starting at \((N,S)\) and ending at \((B_1,B_2)\). Open the reading at the other jump, without needing an actual cut. At the current jump the crossed slots are \(\{W,S\}\) and \(\{R,N\}\), not \(WN,RS\). The other jump, with the actual coordinate exchange, offers \(\{B_1,A_1\}\) and \(\{B_2,A_2\}\). Equality of one of these unordered pairs with \(WN\) or \(RS\) would require equality of their unique \(A\)-endpoints. But the nonstar block has both types of single advances, so its first and last cells are vertex-disjoint. No equality is possible, **even when \(B=K_2\)** and \(B_1=N,B_2=S\) really are reused. Hence \(WN,RS\) are strictly low without a cut as well.

If both legs are unit and both ordinary sides selected, take the actual doubles \(X,Y\) with \(XW=XN=YR=YS=1\). Their other contacts among the seven measured points are low: they are diameter isolates with exactly the stated unit contacts and no cut partner. Thus
\[
 WR=RZ=NS=D,\qquad WS=NR=XW=XN=YR=YS=1,\qquad ZN,ZS\le1
\]
and all other pairs among the seven are low. These are exactly the hypotheses of [2302, Theorem 1][local], not its weak-gap, fixed-component-count no-cut application. Retain the seven measured sites and **any twelve actual other sites**. The diameter, unit distances, and measured roles remain; all distances on that subset belong to the same nine-slot palette. The theorem imposes no condition on contacts among the twelve or from them to the seven beyond membership in the palette. It therefore gives a contradiction for every \(n\ge19\) and every minimum gap. In particular if a vacant jump has \(j_s\) selected sides and \(d_s\) missing legs, then always \(j_s-d_s\le1\).

## 3. Closing the two regimes

Let \(h\) count the nontrivial components, \(\beta\) the multiedge ones, \(q\) the occupied jumps, \(i\) the unsupported sites, \(u\) the repeated singles and \(b\) the missing internal active marks. In the presence of cuts take \(g\ge q\) to be the number of components of their graph on their endpoints, and \(k_C\) the number of missing cut arms. Set \(g=k_C=0\) in the no-cut case. Write \(J=\sum j_s\), \(L=\sum d_s\) over vacant jumps.

When there is a cut, the original-set unit identity of [1960][ledger], with no other selected gaps, is
\[
              N-n=J-L+q-\beta-[\,i+u+b+(g-q)+k_C\,] .
\]
When there is no cut, derive it independently of cut-open hypotheses. There are \(a-\beta-u\) active slots, where \(a\) is the original active count and \(\beta\) counts the first single step of each multiedge block. Deduct \(b+L\) missing marks. The active–inactive unit pairs number \((n-a-i)+J\), since no unit pair joins two inactive sites. Adding is the displayed identity with \(q=g=k_C=0\).

By §2, \(J-L\le h-q\). For part 2, \(\beta=h\), so \(N\le n\), giving two rare distances. This includes both sides of every numerical gap.

For part 1, \(h=2,q=0,\beta\ge1\). Richness forces \(\beta=1\), \(i=u=b=0\), \(N=n+1\), and each jump score exactly one. In particular the original nonstar component is an unpruned path \(P_t\), \(t\ge4\) vertices, and the other component is \(K_2\). All sites have a top-two partner. The case \(t=4\) is covered by [2244, part 3][hinge] and \(t=5\) by [2264][five].

If \(t\ge6\), its two terminal edges and the separate edge form an induced matching of three diameter chords. Each pair crosses properly; their three projective direction gaps sum to \(\pi\). At each gap \(\theta\), orient the two chords to make this angle and exchange heads. The exchanged lengths are both at most one by inducedness, so \(2D\cos(\theta/2)\le2\) and \(\theta\ge2\arccos(1/D)\). Thus \(D\le2/\sqrt3<5/4\). The sibling-separation condition of [2106, Theorem 1, case 1][minimum] is vacuous (the two leaves on either of these paths do not share a neighbor), and \(i=0\). This gives a rare minimum if \(m\le w_*=\sqrt{D^2-1/4}-\sqrt3/2\). For \(m>w_*\), the weak no-cut two-component theorem at nineteen is [2314][weak19], and at \(n\ge20\) with at most nine ranks it is [2336][weak]. Boundary equality is already included in the minimum branch.

Finally at order twenty and with at least two diameter edges, at least ten realized distances would force nine nondiameter ranks to have at least \(21\) pairs each in a failure. This would give at least \(9\cdot21+2>190\) pairs. Therefore the nine-rank premise is automatic for either part of the twenty-site corollary.

## Reproduction

Run `python3 -B verify.py | diff -u replay.txt -`. The exact diagnostics test the half-period exchange, including reuse of both endpoints in a single-edge second block, and the score signs. The proof of the all-order statements is analytic; the finite diagnostics are not a proof by extrapolation. The external local dependencies are the pinned theorems above. No priority claim or external peer review is asserted.

[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[hull]: https://doi.org/10.1016/0925-7721(94)00020-V
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[seam]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[word]: https://github.com/blakestone-x/math/blob/3b8e5f03d4b62b62ed6b30e83f6a4e6c19a5abc2/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[local]: https://github.com/blakestone-x/math/blob/f039c2b78563d01eeba5711043a8f6de28d99530/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
[hinge]: https://github.com/blakestone-x/math/blob/db6e8d6f3027dc252ebacf2e9470ff2fcb60a1dc/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[five]: https://github.com/blakestone-x/math/blob/e53589f6576acf34369a34e6892c13c39796fdc2/Erdos-132-convex-lattice/two-components-five-vertex-diameter-path-star-no-cuts-2264/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/7ae0ead15af2076c8516f727b1f456f18850e06d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[weak19]: https://github.com/blakestone-x/math/blob/0fc7848a4596c8534e60fffa4093d48a8516b30d/Erdos-132-convex-lattice/n19-two-diameter-components-weak-no-cuts-synthesis-2314/theorem.md
[weak]: https://github.com/blakestone-x/math/blob/47d4ad0536776ab19c72c7518476a212ed9f1a8b/Erdos-132-convex-lattice/small-palette-two-diameter-components-weak-no-cuts-2336/theorem.md
