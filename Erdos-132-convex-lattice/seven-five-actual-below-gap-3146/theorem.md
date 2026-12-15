# The common-minimum reduction at all orders on a retained seven-path (3146)

**Abstract.** A seven-path failure with at most eleven distances cannot have minimum below the diameter gap, at any order. In the potential five-selection exception, the original unit ledger either supplies two repeated turns in a previously covered chart or leaves just two exact five-selection charts. The latter measure each selector at its own displacement.

## 1. Main statement and local input

Let \(S\) be \(n\) distinct planar sites with greatest two distinct distances \(D>1\) and one. Let \(m\) be the minimum and \(\sigma=D-1\). A rare distance occurs on at most \(n\) unordered pairs; a failure has fewer than two distinct rare distances. Assume the diameter graph is one tree apart from isolates, and write \(P_0,\ldots,P_6\) for its retained path after suppressing only the true leaves strictly intermediate in the original fans. Active sites are all original diameter endpoints. An actual selection at a pivot is a diameter-isolate unit from two distinct diameter mates of the pivot. Its displacement is its distance to the pivot. A pin is an isolate with no unit partner anywhere. A cut is a unit pair of isolates.

**Theorem.** For a failure with at most eleven distinct distances, there is an actual selection, every selection has displacement \(m>\sigma\), and at most three internal pivots are selected. There is no bound on \(n\). Thus at this palette size, \(m\le\sigma\) or at least four selected pivots suffices for two rare distances. This theorem leaves the cases of one through three common minimum selections to separate arguments.

The four original switches are the active unit candidates across the internal diameter edges \(P_jP_{j+1}\), \(1\le j\le4\): take the free ends of the immediately adjacent original spokes on either side of that edge. A marked switch means its candidate pair is unit. The two closing legs are \(P_0P_6,P_1P_5\), whereas the two ordinary junctions are potential isolates unit from the respective support pairs \(P_0,P_5\) and \(P_6,P_1\).

**Local lemma.** Suppose all five internal pivots are actually selected, all four original switches are marked, and the ratios of consecutive distinct distances of the whole set are at most two. There are at least twelve distinct distances under either hypothesis:

* **Bare:** the entire active tree is the seven-path.
* **Central split:** exactly one true leaf is suppressed, at \(P_3\), and both closing legs are unit.

The lemma imposes no equality among selected displacements, no minimum assumption, and no ordinary-junction requirement. It does not use the existence of a failure.

## 2. Geometry and proof of the local lemma

Assume at most eleven lengths. Use [2265, §§1–3][2265] before its special minimum-gap deductions, [2956, §1][2956] for the angular bound, and the local switch geometry of [3137, §§2–3][3137]. All five selecting isolates \(Y_j\) have the respective extreme support pairs \(P_{j-1},P_{j+1}\) and are distinct: the intermediate mates lie strictly inside a covering unit disk, and an isolate has at most two active supports. Write \(z_j=P_{j-1}P_{j+1}\) for the original spans. The alternating diameter vectors turn strictly in one sense, taken counterclockwise; call the successive full angles \(\alpha_j\). Then
\[
       0<z_j=2D\sin(\alpha_j/2)<1,\qquad
       q_j=P_jY_j=\sqrt{D^2-z_j^2/4}-\sqrt{1-z_j^2/4}.
\]
These are the near unit intersections, since the far ones lie outside the pivot's unit disk. In particular **equal full angles give equal displacements**. Also \(q_j<2(D-1)/\sqrt3\) by integrating the derivative of \(\sqrt{v^2-z_j^2/4}\) over \(1\le v\le D\). The unit has rank at most ten, so \(q_j\ge1/512\) by the ratio bound. Thus \(1.0015<D<1.194\), the upper bound from [2956][2956].

Divide coordinates by \(D\). Write
\[
 U=D^{-2},\qquad K=1-U,\qquad v_j=\tan(\alpha_j/2),\qquad
             1/400<K<.3,\quad 0<v_j<1/\sqrt{4D^2-1}<.5769.
\]
A normalized lag-three square spanning adjacent turns of half-angle tangents \(x,y\) is \(1-H(x,y)\), with
\[
        H(x,y)=8xy(1-xy)/((1+x^2)(1+y^2)).
\]
This follows by expanding the alternating sum of three unit vectors. The function is symmetric and strictly increasing in either variable on \((0,1/\sqrt3)^2\). At positive angles \(A,B<\pi/3\), its angular formula \(8\sin(A/2)\sin(B/2)\cos((A+B)/2)\) has derivative in \(A\) of sign \(\cos(A+B/2)>0\).

* Bare: the four equations \(H(v_j,v_{j+1})=K\) give \((v_1,\ldots,v_5)=(T,W,T,W,T)\), with \(K=H(T,W)\).
* Central split: split \(\alpha_3\) at the spoke to the suppressed leaf \(X\). Let \(T,W\) be the half-angle tangents of these two subturns in order. The true switches to the left and right of the split use \(T,W\) respectively; there is no switch between the two subturns. The six raw tangents are consequently \(T,a,T,W,b,W\) with \(H(T,a)=H(W,b)=K\). The five full tangents are \(T,a,F,b,W\) where \(F=(T+W)/(1-TW)\). Thus \(K,T,W\) suffice. In particular the two retained lag-three chords affected by the split are measured at their **full** angles, not substituted for the actual marked switches.

Take \(P_0=0,V_0=1\) in complex coordinates in the normalized plane, \(V_j=e^{\mathrm{i}\alpha_j}V_{j-1}\) for \(1\le j\le5\), and \(P_{j+1}=P_j+(-1)^jV_j\) for \(0\le j\le5\). In the central split,
\[
                      X=P_3-e^{2\mathrm{i}\arctan T}V_2.
\]
In addition to the squared diameter and unit \(1,U\), the [checker](verify.py) measures all active pair squares. A two-step square is \(4v_j^2/(1+v_j^2)\). A four-step square combines its two successive two-step vectors with angular difference half the first turn plus the middle turn plus half the last. For three consecutive two-step vectors \(A,B,C\), use
\[
     |A+B+C|^2=|A+B|^2+|B+C|^2-|B|^2+2A\cdot C
\]
with dot-product angle half the end turns plus the intervening three turns. Both outer four-step squares are strictly below \(U\), since neither pair is a switch or a closing leg. The middle four-step square and the six-step square are at most \(U\), with equality required only in the central split chart. The lag-five pairs and all nondiameter pairs from \(X\) to the retained path are measured by coordinates. Its two subturn spans are included as well.

For **each** \(j\), set \(p_j=1+v_j^2,\ L_j=1+\sqrt{1-Kp_j}\). The near-intersection formula and the bisector sum of norm \(2/\sqrt{p_j}\) give
\[
      d_j=(q_j/D)^2=\frac{K^2p_j}{L_j^2},\qquad
      Y_j=P_j+(-1)^j\frac{Kp_j}{2L_j}(V_{j-1}+V_j).
\]
Include the five \(d_j\), all distances squared from the five selectors to all original active sites, and all ten mutual squares. Every measured nondiameter square must be at most \(U\). No lower bound by any one of the \(d_j\) is imposed.

## 3. Exact verification

The grid has unit \(1/s\), \(s=2^{32}\). For \(T,W\) use integer endpoints \(0,\lfloor .577s\rfloor\); for \(K\) use \(\lfloor s/400\rfloor,\lfloor .3s\rfloor+1\), intersecting this with the computed \(H(T,W)\) in the bare chart. All true full and partial tangents fit under this angular cap, including \(F\). The full-angle cosine and sine at tangent \(v\) are \((1-v^2)/(1+v^2),2v/(1+v^2)\), the half-angle values \(1/\sqrt{1+v^2},v/\sqrt{1+v^2}\); evaluate by endpoint monotonicity.

The complement in the split chart solves \(H(p/s,z/s)=k/s\) for \(z\) in grid units, hence
\[
 (8sp^2+C_0)z^2-8s^3pz+C_0s^2=0,\qquad C_0=k(s^2+p^2).
\]
The polynomial has the sign of \(k/s-H(p/s,z/s)\). A positive value at the angular cap means unreachable, otherwise use the smaller root. Low \(k\), high \(p\) gives a lower bound (unreachable rules out the box), the opposite endpoints an upper bound (unreachable uses the cap). All operations use outward integer rounding, four endpoint products, a possible zero for squared intervals and positive reciprocal bounds. A real square root uses zero for a negative lower endpoint and the integer floor plus one above. A strictly negative upper radicand rejects the affected branch.

Sort the distinct squared intervals by upper endpoint. Begin each rank lower bound at one. If a predecessor has upper bound \(e\) strictly below the current lower bound \(l\), its rank plus the least \(j\ge1\) with \(4^j e\ge l\) is a lower bound for the current rank by the ratio hypothesis. Taking maxima is valid by induction; identical intervals can be merged since every occurrence satisfies the same bounds. A nonpositive upper bound or rank at least twelve rejects. A live box splits on its longest side (first on ties) at the floor midpoint, retaining both closed children; work, precision or depth exhaustion raises an error.

| Chart | Nodes | Maximum depth | Unresolved |
|---|---:|---:|---:|
| Bare | 11,963 | 19 | 0 |
| Central split | 7,533 | 27 | 0 |

All 19,496 nodes close, proving the local lemma. \(\square\)

## 4. The original below-gap ledger

Suppose the set is a failure with at most eleven distinct distances. The diameter is rare since its graph is a forest. Every lower length occurs on at least \(n+1\) pairs, so the consecutive ratios are at most two by [1319][1319]. By the **order-free theorem** in [3128][3128], an actual selection exists. If \(m\ge\sigma\) then every selection has displacement \(m>\sigma\). If \(m<\sigma\), its nineteen-length alternative is unavailable. Thus all five pivots are selected, there are exactly four pins and the number \(u\) of suppressed true leaves is at most one. We exclude this last alternative.

**With a cut.** Use the original one-tree identity from [1960, (1)][1960] and [2946, §1][2946]. The single ordinary jump is occupied. Let \(g\ge1\) count cut components, \(k\ge0\) count missing switch and outer-arm slots, and \(j_E\) count isolates with two active unit supports but no incident cut. Then
\[
      1\le\mu(1)-n=j_E+1-g-4-u-k,\qquad j_E\le5 .
\]
Indeed, both unit edges at a noncut double must cross an actual cut. An ordinary support pair lies on opposite sides of the cut line, so that double cannot be ordinary; it must use an internal selection. Thus \(g+u+k\le1\), giving \(u=k=0\). The path is bare with all four switches, excluded by the local lemma.

**Without a cut.** Let \(e\) count active unit pairs and \(J\) count two-support isolates. By [3128, §1][3128],
\[
            12+u\le e+J,\qquad e\le6,\qquad J\le7.
\]
In fact \(\mu(1)=e+(n-7-u-4)+J\); the only active slots are the four switches and two closing legs. The two possible ordinary junctions are the only slots for doubles beyond the five selectors. Hence:

1. If \(u=0\) and all four switches are marked, the bare lemma applies. Otherwise \(e\ge5\) forces exactly three switches and both closing legs, with \(J=7\), so both ordinary junctions are actual isolates. Three marks among four include a consecutive pair. The two marked equations force equal full turns two positions apart. Both pivots are selected, so their displacements are equal. The **local rank theorem** of [3137][3137] applies, not its exactly-two corollary. It needs neither minimality of these two displacements nor absence of other selectors.
2. If \(u=1\) then \(e=6,\ J=7\). All four original switches are marked, both closing legs are unit and both ordinary junctions are occupied. A split at \(P_3\) is the central lemma. For a split at any other pivot, at least three consecutive **unsplit** turns lie on one side of it. Both switches between those three are marked, giving equal full turns at the first and third. Again [3137, local rank theorem][3137] applies.

All cases require at least twelve lengths. This excludes \(m<\sigma\). Finally four selected pivots would give four equal displacements on the induced retained seven-path, with original diameter-isolates and the whole-set ratio bound. By [3131][3131] this forces at least twelve lengths. Thus at most three pivots are selected, proving the theorem. \(\square\)

**Reproduction.** Run `python3 -IB verify.py | cmp - replay.txt` with the standard library. See the [replay](replay.txt) and the [pinned antecedents](antecedents.tsv). No result for the remaining selection counts is used.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3128]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-seven-selected-common-minimum-3128/theorem.md
[3131]: https://github.com/blakestone-x/math/blob/fe91fda3145a75955ace8d71a31ff82082090cef/Erdos-132-convex-lattice/seven-four-common-selection-rank-gap-3131/theorem.md
[3137]: https://github.com/blakestone-x/math/blob/727253ca8a19b6ce4d0bff5948b39ba898f409ef/Erdos-132-convex-lattice/connected-seven-complementary-two-selectors-3137/theorem.md
