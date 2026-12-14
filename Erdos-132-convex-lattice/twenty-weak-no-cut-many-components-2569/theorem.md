# Twenty planar sites: the weak minimum without cuts and at least three diameter components

Call a realized distance rare on twenty sites if at most twenty unordered pairs attain it. Normalize the two largest distances to \(D>1\) and one. A cut is a unit pair between two diameter isolates, and \(m\) is the minimum positive distance.

**Theorem.** Let twenty distinct sites in the Euclidean plane have at least three nontrivial diameter components. If there are no cuts and
\[
                 m\ge w_*=\sqrt{D^2-1/4}-\sqrt3/2,
\]
then there are two distinct rare distances.

Equality is included. This is the weak, no-cut branch at order twenty; it does not assert either the strict branch or a result with cuts. The proof transfers only the local obstructions of [2322, §§1–3][old] and repeats its finite cyclic count with the added site accounted for. One residual diameter shape remains in that count and is disposed of by an existing all-order theorem, not by a new geometric checker.

## 1. Geometry and the original-set ledger

Assume failure. By [2199][forest] the diameter graph is a forest, the diameter is rare, and all nondiameter distances have multiplicity at least \(21\). At least three diameter pairs occur. Nine nondiameter distances would require \(9\cdot21+3>190\) pairs. Thus at most seven realized distances are low (below one). By [1319][ratio], successive ratios through one are at most two; pad below the shortest by halving to supply seven permitted lows followed by one and \(D\), with minimum allowed length \(1/128\). The palette is permitted, not necessarily fully occupied.

If all components are stars, including single edges, [2183][stars3] and [2086][stars4] apply at every order. Hence there is a nonstar. Write \(h\) for the number of nontrivial components and \(t_s\) for the diameter of tree \(s\) in **edges**. Write \(a\) for the number of active sites (diameter endpoints), \(u\) for the number of intermediate fan mates, \(\beta=\#\{s:t_s\ge2\}\), and \(i\) for the number of isolates having no unit support. The word of [1867][word] and [1964, §§1–3][matching] has one block per component, and one simultaneous step (jump) between each pair of successive components, including the wrap exchanging coordinates. Pruning the intermediate fan leaves keeps all pivots and yields one longest path on \(t_s+1\) vertices per component. Therefore \(a=\sum_s(t_s+1)+u\), \(u\ge0\), \(a\ge2h+2\). No point is deleted from the unit counts.

For each jump \(s\), its two crossed legs can be unit marks, and its two ordinary sides join like coordinates. The latter are strictly low: a cross-component unit mark could only be a crossed leg of its unique jump, since \(h\ge3\), and it cannot be diametral. Let \(b_s\) be the number of missing legs and \(B=\sum_s b_s\). Inside any multiedge block each unlike single-step switch gives one possible mark. There are \(\sum_{t_s\ge2}(t_s-2)\) such positions. Let \(b\) be the missing internal marks. These marks join opposite corners of actual three-edge runs; each comes from a distinct central edge and tree paths are unique. The two candidate classes are disjoint, and the active unit count is \(a-\beta-u-b-B\), as in [2322, §1][old].

The caps of [2322, §1][old] are order independent. Choosing one induced diameter in each of \(h\) components gives distinct projective directions. Exchanging heads at a direction gap \(x\) bounds the sum-vector length \(2D\cos(x/2)\) by two. Thus each gap is at least \(2\psi\), with \(\psi=\arccos(1/D)\); when \(h\ge5\) we have \(p=D^2-1\le\tan^2(\pi/10)=1-2/\sqrt5<.106\). For all \(h\ge3\), take two disjoint diameters of the nonstar and one from each of two other components. For any gap in that four-direction order at most one cross edge can be diametral (two would form a four-cycle), so every gap is at least \(2\theta\), where \(\theta=\arccos((1+1/D)/2)\). At least two gaps are between components and hence at least \(2\psi\). This yields \(4(\theta+\psi)\le\pi\). At \(D=28/25\) the cosine of the sum is \((1325-\sqrt{327\cdot159})/1568<7/10<1/\sqrt2\), and the angles increase with \(D\). Thus \(D<28/25\) and \(p<.255\). The cap \(.106\) is used only for the specific \(h\ge5\) tests.

The active unit disks have common interior: their bounding box center is within \(D/\sqrt2<1\) of every center. By [2255, §2][arcs] their tight arcs have precisely the retained centers and no triple contact. Arc order is the center order, since reversing a smooth outward normal strictly exposes the corresponding center in the hull of the centers. Every double (an isolate with two supports) selects one gap between consecutive retained centers, at most one per gap. Pruning coalesces repeated single steps inside a fan and preserves original jump sides. Any other retained gap joins mates of a common pivot. A double there is impossible by [2541][seam]: the mates have span at most one by acyclicity, and the entire set has the nine-slot palette. This also avoids any strictness issue at \(m=w_*\). So all doubles select ordinary jump sides. Write \(j_s\) for the number at jump \(s\) and \(J=\sum j_s\).

Unit richness and the lack of cuts imply, counting on the **original** set,
\[
 21\le(a-\beta-u-b-B)+(20-a-i+J),\qquad
 J-B\ge\beta+1+u+b+i,\qquad J\le20-a.                   \tag{1}
\]
In particular \(J\ge2\) since \(\beta\ge1\). Thus \(a\le18\), \(h\le8\), without a strict-hull bound. The active-only count of [1964, §2][matching] used in (1) does not require two isolates. Once (1) holds there are at least two isolates, so any use of that population premise of [1867][word] is admissible.

## 2. Local rules and exactly how their populations transfer

A jump state \((j_s,b_s)\) has both entries from \(\{0,1,2\}\). Write \(F_j,A_j,B_j\) when the number of missing legs is respectively zero, one, or two.

* **Multiedge neighbor.** \(F_2\) is forbidden at a jump incident to a multiedge block by [2302, Theorem 1][full2]. Read the original cells \((Z,R),(W,R),(N,S)\) toward the jump from that block after exchanging coordinates if necessary. The strict order is \(W,N,R,S,Z\), up to reflection. The ordinary sides \(WN,RS\) are low by the mark rule; \(WZ\) is low since its graph distance is two (it is neither a cross-component leg nor the corner of a three-edge run). \(ZN,ZS\le1\) between components. The two actual doubles have exactly their prescribed supports and are low to one another. The seven measured sites and **any twelve** of the remaining thirteen retain the local roles, the diameter, the unit distance and the palette.
* **Terminal debit.** At an end of a block with \(t_s\ge3\), state \(F_1\) forces either a repeated step at that terminal pivot or a missing first switch mark inwards. Otherwise the literal cells are \((Z,V),(Z,R),(W,R),(N,S)\); the mark \(WV\) and both unit legs are present, giving [2309, §1][term], whose role decoder in §2 is the original word decoder, not a population count. The remaining active slots are low exactly as in that decoder: only the actual crossed legs at this jump can be unit between the two components, and the two same-pivot pairs \(WZ,VR\) are low because a disjoint diameter in another component crosses both their pivot spokes (the other diagonals would otherwise sum to more than two). The seven measured sites again leave any twelve. The terminal pivots at the two ends are different; their terminal switch marks can coincide only for \(t_s=3\). If \(f_s\) is the number of \(F_1\) ends of block \(s\), then
  \[
       C=\sum_{t_s=3}\min(1,f_s)+\sum_{t_s\ge4}f_s\le u+b.
  \]
  Consequently (1) implies \(J-B\ge\beta+1+\max(C,u)\).
* **Two consecutive jumps through a single edge.** The roles \((Z,T),(W,R),(N,S)\) are original terminal, single and terminal cells. Their cyclic order is \(W,N,T,R,S,Z\) up to reversal and they induce exactly the three prescribed diameters. Their four outer cross-pairs are low: for \(h>3\) the outer blocks are not adjacent, and for \(h=3\) at least one of them is the nonstar whose two terminal edges are vertex-disjoint. Thus the other jump cannot mark a pair between these measured terminal edges.
* **Triple rule.** When \(u\le2\), if the two jumps through a single edge have at least three selections in total, a jump with two selections must lack both legs. The appropriate three actual doubles, read in [2322, §2][old]'s four orientations, satisfy [2291, Theorem 1][triple]'s nine measured roles. Of the eleven other sites, exclude at most \(2+u\) diameter mates of any of the six measured active sites, one further retained mate per outer terminal and at most \(u\) suppressed leaves. At least seven sites remain, so choose six. Their distances to those six letters are at most one; to the three measured doubles they are low by the exact support counts and absence of cuts. The auxiliary sites need not be mutually low.
* **FH, HF, TWO, FF, LAST.** Use the measured coordinates, low slots and signs of [2322, §§2–3][old] on those same single-edge neighborhoods. These are the archived local exclusions with the stated scale caps, not conclusions of the fixed-order global theorem. For FF, the measured three consecutive chords are consecutive in the induced one-diameter-per-component direction order on the original twenty sites. At least three other gaps remain when \(h\ge5\), each at least \(2\psi\); this gives the additional angular guard of [2322, §3][old] before selecting any sites. The LAST sign and both choices of selected full side are precisely its two modes there.

The five numerical chart populations are as follows; neither the inter-auxiliary distances nor the distances to the measured sites are required to avoid the upper ranks. Both upper ranks and all seven permitted lows remain available. Each subset includes every measured site, so deleting one of the other sites does not change a prescribed status, rank slot, normalization or already established numerical cap.

| Local chart (2322) | \(p\) cap | Measured sites | Actual other sites needed | Unchanged state filter |
|---|---:|---:|---:|---|
| FH | .255 | 7 | 12 | \(F_2\) cannot neighbor a jump having a mark |
| HF | .255 | 8 | 11 | \(A_2\) cannot neighbor a full jump |
| TWO, two modes | .255 | 8 | 11 | two full jumps cannot each have a selection |
| FF | .106 | 7 | 12 | when \(h\ge5\), two full jumps cannot have even one selection between them |
| LAST, two modes | .106 | 7 | 12 | when \(h\ge5\), the selected-side and missing-leg incidences stated below are impossible |

For the LAST use, suppose a jump between two single edges has a selection and a missing leg, with neighboring jumps both \(F_1\). Choose a selected ordinary side. Of the endpoints of the missing crossed leg, one lies on the selected side; label it \(Z\), label the other end of the selected side \(W\), and let \(R\) be the mate of \(W\). Then \(RZ\) is strictly low. Read toward the neighboring \(F_1\) through \(WR\); row exchange and reversal give the stated LAST reading, which says \(RZ\) is not low. This rule uses no extra selected site beyond the two measured doubles of the local chart.

## 3. Finite word count and the last shape

Write \(T_s=\min(4,t_s)\). Rotate a maximum to the front; it is at least three. The state and terminal-debit filters distinguish \(t_s=1,2,3,\ge4\), so this compression does not remove a possible word. The auxiliary count in the Triple rule uses the actual \(u\), not an estimate from the clamped entries. By (1),
\[
    J\le C_0=20-\sum_s(T_s+1)-u,\qquad C_0\ge\beta+u+1
\]
is necessary; a longer true tree only reduces the number of available isolates. Try \(3\le h\le8\), all four-symbol cycles rotated as described, and all \(0\le u\le20\). For each word, try the nine jump states on each jump. Partial \(J\) and \(B\) are nondecreasing, so prune if \(J>C_0\) or \(C_0-B<\beta+u+1\). Skip \(F_2\) at either multiedge endpoint of that jump. When a previous jump is known, apply the Triple, FH, HF, TWO and FF filters at its shared block exactly when that block is single. The first block is not single, so there is no omitted two-jump single-edge rule at the wrap, while the last jump's endpoints and all terminal charges are still checked modulo \(h\). At completion impose \(J-B\ge\beta+1+\max(C,u)\) and the stated LAST rule.

The integer verifier is a population-adjusted replay of the [2322 Python sweep][oldcode], not a new proof of the geometric filters. It finds \(359\) starting word/excess pairs and exactly one surviving necessary mask:
\[
 (T_s)=(3,1,1,1,1,1),\quad u=0,\qquad
 ((j_s,b_s))=((1,1),(1,0),(1,1),(1,1),(1,0),(1,1)).
\]
Here no order is truncated at four, and no leaves are suppressed, so this is exactly a bare four-vertex path and five independent single-edge components, with arbitrary diameter isolates. The hypotheses of [2157][hingestars] are precisely fulfilled: \(h=6\ge4\), each component is a star or a bare four-vertex path, with no restriction on the gaps, cuts, cyclic ordering or isolates. In its stronger form it needs rich rank two and rank three to force rare minimum; both ranks are rich under failure by §1. Thus this last diameter shape is excluded, proving the theorem.

## Reproduction and scope

Run python3 -B verify.py and compare to replay.txt. The two substantive changes to the earlier word sweep are the population cap \(20\) and the acceptance/assertion of the single residual mask for the direct [2157][hingestars] closure. The longer harmless loop for \(u\) includes its whole possible range. The public [2322 chart source][charts] and [chart output][chartreplay] are unchanged. The nineteen-point global theorem is not used on any subset here. This result does not prove the all-order statement or the entire twentieth order and makes no external peer-review or novelty claim.

[old]: https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md
[oldcode]: https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/verify.py
[charts]: https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/turns.cpp
[chartreplay]: https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/n19-weak-no-cut-diameter-forests-three-or-more-components-2322/replay.txt
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[stars3]: https://github.com/blakestone-x/math/blob/98646d5c0b3d2833c8f6862c470c25c41f9ccef5/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[stars4]: https://github.com/blakestone-x/math/blob/59fc024d4eab84f299e2264b81a0293bcf9553db/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[word]: https://github.com/blakestone-x/math/blob/3b8e5f03d4b62b62ed6b30e83f6a4e6c19a5abc2/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/192c9978dc09d680ff20a3c86fa8ec128251d29b/Erdos-132-convex-lattice/nine-slot-diameter-seam-obstruction-2541/theorem.md
[full2]: https://github.com/blakestone-x/math/blob/f039c2b78563d01eeba5711043a8f6de28d99530/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
[term]: https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md
[triple]: https://github.com/blakestone-x/math/blob/4ba43d218ab959f451637c7467a541904fa6ef4a/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md
[hingestars]: https://github.com/blakestone-x/math/blob/aba48fd0e2ff545e300c8642578a03cc3da7b5e1/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md
