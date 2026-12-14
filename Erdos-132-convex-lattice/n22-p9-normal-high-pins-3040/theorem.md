# High-pin normal-minimum rarity for original connected retained P9 at order 22 (3040)

Let \(S\) be 22 distinct sites in the plane and call a positive distance rare when its original multiplicity is at most 22. Normalize the largest two realized distances to \(D>1\) and one. Suppose the original diameter graph apart from isolates is one tree, with retained extreme-mate path \(P_0,\ldots,P_8\). In describing this path suppress only strictly intermediate original true leaf mates. A pin is an original isolate with no unit partner. A cut is an actual unit pair between isolates. Write \(m\) for the original minimum.

**Theorem.** If there are at least three original pins, there is no cut, and \(m\ge D-1\), then two distinct distances in \(S\) are rare.

The theorem counts every original site regardless of the path description, and includes \(m=D-1\). It does not address smaller pin count, cuts, a strict short minimum, another retained order or unrestricted order 22.

## 1. Original roster

Assume failure. The diameter is rare and at least eight pairs realize it, so eleven distinct lengths would require at least \(8+10\cdot23>231\) pairs. The original seam-presence conclusion [2949] and the exact-ten transfer [2946] apply. Put \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Since \(w^2+\sqrt3 w=D^2-1\), substitution gives \(w<2(D-1)/\sqrt3\). Hence \(m>w/\sqrt2\), and every actual selected displacement equals the same original minimum \(q=m>D-1\), with \(1/13<q<w\). This already excludes equality \(m=D-1\). The original strict third-rank guard \(d^2>2-D^2\) is [2199].

Let \(u\) count originally omitted mates, \(i\) original pins, and \(b\) actually selected internal pivots. The actual active and supported populations are \(A=9+u\) and \(B=13-u-i\). Apply the true original no-cut census [2265, §§1–2][2265] before its separate minimum condition. The number \(e\) of actual active marks is at most eight: six original switches and two genuine closing legs \(P_0P_8,P_1P_7\). A switch beside a split uses the actual boundary raw spokes, not the full retained span. Every actually double-supported isolate is either one of the actual selected pivots' inward junctions or one of two actual ordinary junctions. The latter are from support pairs \((P_0,P_7)\) and \((P_1,P_8)\). If \(J\) counts all double-supported isolates,
\[
 23\le\mu(1)=e+B+J,\qquad J\le B,\qquad b\le J\le b+2 .
\]
It follows that \(u+i\le5,\ b\ge u+i\), and every admitted chart obeys
\[
 i\le \min(e+J-10-u,\,13-u-J).
\]
Since \(i\ge3\), only \((u,i)=(0,3),(0,4),(0,5),(1,3),(1,4),(2,3)\) remain.

Exclude genuine four-runs of selected pivots by [2835]. Use the literal [3029, part 4][3029] limitations: if pivot 3 has an omitted mate, at most one of pivots 4 through 7 is selected; if pivot 5 does, at most one of pivots 1 through 4 is selected. These are geometric distinct-rank constraints, not multiplicities on an induced subset. We do not use the all-marked bare-P9 result or any previous fixed 21-site exclusion.

A chart is an ordered positive raw composition of \(7+u\) into seven groups, its exact internal and ordinary selection masks, and its exact active mark mask. Path reversal reverses group sizes, reverses internal and switch masks, exchanges the two ordinary masks, and fixes both actual closing-leg mark roles (odd retained order). The lexicographically smaller name is kept. Both the roster and interval engines use this precise action, not a cyclic shift.

## 2. Original angular geometry transported from the public kernel

The measured role arithmetic is the literal [2857 engine][2857-code], whose split-group geometry is also proved for actual original decorations in [2885 §§2–3][2885]. It is not used to infer a 21-site result in order 22. Let the seven original full turns be positive with alternating oriented diameters \(V_k=(-1)^k(P_{k+1}-P_k)/D\), \(V_0=1\), in a forward half-period. Adjacent full turns have product at least \(\tau^2\), \(\tau=\arccos((D+1)/(2D))\), by Ptolemy on their own actual retained three-edge path and log-sine concavity. The true closing legs charge at least \(2\psi\), \(\psi=\arccos(1/D)\), in the wrap ([2849 §1][2849]). Weight the six adjacent products by \(3/4,1/4,1/2,1/2,1/4,3/4\); odd-index exponent is \(3/4\) and even-index exponent one. The resulting lower sum is \(4\sqrt3\,\tau\) by AM–GM. The independent exact scalar guards show \(D<1.115,w<.131,D>1.0673,D+3m<\sqrt3\). All positive raw half-turns as well as full retained ones lie within the physical band \((.032,.49)\), because any original neighboring mate chord is at least \(q=m>1/13\) and every full extreme-mate span is below one. Thus the original mixed matching [2849] applies, including at pins.

Each selected group's **sum** of its raw half-turns is the common angle; raw variables in a split are not set to its sum. A marked switch relates the boundary raw variables by the decreasing complement defined by the actual three-edge chord formula, as in [2857 §2][2857]. The derivative's cosine \(\cos(2a+b)\) is positive in the physical band; the outward small root yields the same monotone contractor at the interval corners. An off-branch or unproved denominator leaves the relevant bound broad. Mark edges are parity one and selected singleton-to-common edges parity zero. A signed conflict fixes the component, and an exact unmarked switch forced by opposite signs in one component or by two fixed components is impossible. When eliminating a free representative against a selected split sum, the representative is not the common one, occurs once in that sum and occurs in no other remaining selected split sum. Reverse recovery preserves every true solution. The exact ordered roster names are independently reproduced in Python.

The true two-closing-leg case contracts the final full turn by \(V_7=R^2/|R|^2\), \(R=1-V_1+V_2-\cdots-V_5+V_6\), since the two unit equations give \(|R-1|=|R-V_7|=1/D\) with \(V_7\ne1\); the original forward half-period and \(R_x>0\) select the first quadrant as in [2857/2885]. Other mark masks do not use that equality. The original geometry reconstructs all measured actives, including omitted mates, and all actual doubles. Directed ordinary support chords take the inward unit-circle root in the actual disk-center order (or conservatively retain more than one candidate if not already discarded); selected pivots use their true extreme mates and inward bisectors. Distances are enclosed in two frames when available. Upper branch uncertainty, extra harmless completions, or an unused palette insertion do not create rejecting leaves.

## 3. Original minimum and rank capacities

Every active–active minimum is a true sibling minimum by [2787]. There are at most \(u\): a minimum sibling chord must be consecutive in its true short fan, and each fan retains at most one true leaf in this connected long tree. Mixed minima form a matching by [2849]. Every supported site \(Z\), by its actual unit disk at a unit partner \(U\), has exposing unit normal \(N_Z=Z-U\): for another original isolate \(W\), \(|W-U|\le1\) gives \(N_Z\cdot(Z-W)\ge |Z-W|^2/2>0\). The local arguments of [2249 §2][2249] at \(D+3m<\sqrt3\) give only boundary edges among supported minimum pairs and pin supported-degree at most three, with degree-three pins independent in the pin contact graph.

Let \(G_i\) bound isolate-to-isolate minima incident to pins, **not** mixed pin minima. Use \(G_i=(0,3,6,10,15,19)_i\). For \(i\le4\) the pin contacts \(K_i\) add to \(3i\) after loss of at least one supported contact per vertex in a minimum cover of the pin contact graph. Thus \(K_i-\tau_{\rm cover}\le0,0,0,1,3\) for \(i=0,\ldots,4\) (at most five contacts on four sites, with any four or five needing cover size at least two). For \(i=5\) use the abstract [2905] contact theorem, **not** its short-minimum application: for supported sites within \(3m\), the two normals satisfy \(|N_Z-N_W|\le D+3m<\sqrt3\) because the two original unit partners are within \(D\). Their smaller angle is strictly below \(120^\circ\). Hence the abstract cap is \(4i-1=19\). No mixed contact is included in this cap.

If \(f\) is the number of missing minimum boundary sides and \(M\) the mixed matching count, actual richness implies
\[
 23\le u+B-f+G_i+M,\quad M\le A,\quad
 M\ge10+i-G_i,\qquad f\le u+G_i-i-1 .
\]
An internal retained pivot not selected can have a mixed minimum only with full half-turn strictly below the common angle; at equality the two unit support disks force the selected seam itself. The retained-path mixed count pays at most \(2+u\) noninternal active vertices and allows all possible internal choices consistent with its bound. Consecutive measured supported sites in their true hull order require at least \(\lceil |Y-Y'|/m\rceil-1\) intermediate supported sites along an unbroken boundary chain. A boundary break spoils at most one such gap. The kernel safely tries every possible smaller pin count for this specific boundary feasibility test (the true \(i\) is included), spending the smallest necessary outward chain costs and only the corresponding remaining original supported sites. At most \(\max(1,u+G_i-i-1)\) supported minimum components are needed; possible adjacency may merge but not split true components in the optional test.

Precisely eight labels lie below one. The strictly ordered observed low intervals and original rank constraints come from [2199], [1319] and the transported [2857] tests. For each of the first up to three actual selected pivots separately use its own measured pivot \(U\) and selector \(Y\). In local coordinates \(Y=0,U=-qe\), its two true unit disks imply \(2H(W\cdot e)\ge |W|^2\) with \(H=(D^2-1-q^2)/(2q)>0\) ([2695]), for every optional isolate \(W\). Thus \(WU^2\ge q^2+(1+q/H)WY^2\). The exact signed two-circle atlas covers every eligible optional placement whose actual ranks occur, including tangencies and both signs. All actual optional sites are original isolates because every original active was measured. They have at most one unit support because all actual doubles were measured, and at most one mixed minimum. Only certified singleton eligibility is used to remove an assignment.

The precise optional population is \(N=22-|P|\), where \(P\) contains every measured original active and every actual double; every such site is distinct. Actual optional sites form a clique in the optimistic compatibility graph. Safe degree core, independent classes and bounded clique tests can only reject an impossibility of hosting that clique, and exhausting bounded clique fuel retains uncertainty. At least \(N-i\) actual optional sites must be supported; the class/matching bounds are upper capacities for original relationships, allowing every possible measured match and obeying one per class for a true clique. For each original nondiameter rank, count all potentially eligible measured pairs. Add half the largest \(N\) class scores, using twice each candidate's possible measured-to-optional degree plus its optional degree capped by the available optional count and compatible classes. This is an upper bound: each actual optional contributes its measured pairs and half its optional degree, and an actual clique takes at most one from each class. Thus rejecting a capacity below 23 applies to the **original** 22, not to a smaller set or rank surrogate. No other threshold by population is needed.

## 4. Literal transport and exact replay

The provided [source.diff](source.diff) is the complete diff of the exact pinned [2857 verifier][2857-code] to this standalone script. It changes original population 21 to 22 precisely in the boundary, roster and optional-site counts; original richness 22 to 23; the proven \(G_5\) to 19; adopts the original 3029 window restrictions; and fixes the permitted CLI rosters, reporting and run cap. The underlying geometry, measured incidence constructions, outward interval and rank arithmetic, and optional compatibility checks are unchanged. No all-marked bare P9 special rejection is used. Both closed children of a split are covered; a width, depth or visit cap reports unresolved, never exclusion. The arithmetic is the original outward \(2^{-23}\) grid, corrected outward division and integer square-root seeds, exact products or BigInt, and checked sine remainder on the actual angle domain.

| Original \((u,i)\) | Charts | Visited boxes | Maximum depth | Unresolved |
|---|---:|---:|---:|---:|
| \((0,3)\) | 230 | 32,490 | 14 | 0 |
| \((0,4)\) | 61 | 3,919 | 14 | 0 |
| \((0,5)\) | 11 | 219 | 4 | 0 |
| \((1,3)\) | 363 | 14,103 | 13 | 0 |
| \((1,4)\) | 49 | 661 | 8 | 0 |
| \((2,3)\) | 155 | 4,687 | 13 | 0 |

All 869 charts and 56,079 visited boxes exhaust the six possibilities; their ordered names and record hashes are in the replay.

    sha256sum -c 3040.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    set -o pipefail
    for pair in '0 3' '0 4' '0 5' '1 3' '1 4' '2 3'; do
      set -- $pair
      echo "$1:$2"
      env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=192 verify.js "$1" "$2" || exit
    done | diff -u replay.txt -

Exact public immutable source pins are in sources.tsv. This packet makes no claim of a synthesis with low-pin cases, external verification, priority, or an unrestricted conclusion.

[1319]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2857]: https://github.com/blakestone-x/math/blob/36b3bf74c6cf6a7d0ed7acefbc8697d9f886809b/Erdos-132-convex-lattice/twentyone-bare-p9-no-cut-2857/theorem.md
[2857-code]: https://github.com/blakestone-x/math/blob/36b3bf74c6cf6a7d0ed7acefbc8697d9f886809b/Erdos-132-convex-lattice/twentyone-bare-p9-no-cut-2857/verify-normal.js
[2885]: https://github.com/blakestone-x/math/blob/f33bc7de343708f837aebf713648153bbee5d343/Erdos-132-convex-lattice/n21-retained-p9-intermediate-pin-rosters-2885/theorem.md
[2905]: https://github.com/blakestone-x/math/blob/03582f2d44945e8d4b5e1c09b7a3f0a6b43d2cc4/Erdos-132-convex-lattice/strict-pin-contact-budget-2905/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
[3029]: https://github.com/blakestone-x/math/blob/1f9f6c861171671022c611f8028186d8a83f47e5/Erdos-132-convex-lattice/induced-single-tree-windows-3029/theorem.md
