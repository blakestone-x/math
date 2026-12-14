# Labeled pressure bounds from signed component cuts in the ten-square Cox class (2625)

## Scope and theorem

Use the closed signed unit-square geometry of [2587](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/README.md), with the ten labeled Cox face walks and their prescribed signed Green areas \(1/10\). Signed turns obey the per-face defect equations of that packet, and each directed interface obeys \(\tau_e=\ell_e(p_{\rm left}-p_{\rm right})\), also at zero length. There is one total counterclockwise wall traversal. These are hypotheses on the signed data, not consequences claimed for arbitrary crossing interfaces. No embeddedness, reflection, or total perimeter bound is assumed. Put \(w_i=6p_i/\pi\), so \(6\tau_e/\pi=\ell_e(w_{\rm left}-w_{\rm right})\).

**Theorem.** The normalized pressure oscillation satisfies
\[
                 w_{\max}-w_{\min}
              \le \frac{185131109676}{10^{10}}<19 .
\tag{1}
\]
For the following ordered pairs \(i,j\), the two columns bound \(w_i-w_j\) and \(w_j-w_i\), respectively. Every printed decimal is a terminating exact rational bound, not a floating estimate. Reflecting the two labels by either coordinate axis preserves the bounds, even though the pressures and geometry need not themselves be symmetric.

| Representative \(i,j\) | \(w_i-w_j\) upper bound | \(w_j-w_i\) upper bound |
|---|---:|---:|
| \(I_{\rm top},I_{\rm bottom}\) | \(12.1531089144\) | \(12.1531089144\) |
| \(I_{\rm top},J_{\rm right}\) | \(12.9442880682\) | \(11.3844209648\) |
| \(I_{\rm top},K_{\rm upper\,right}\) | \(15.2509700397\) | \(11.5946820083\) |
| \(J_{\rm right},K_{\rm upper\,right}\) | \(13.8421339047\) | \(10.8358412676\) |
| \(H_{\rm top},K_{\rm upper\,right}\) | \(18.5131109676\) | \(3.1739906132\) |
| \(I_{\rm top},H_{\rm top}\) | \(5.1882691251\) | \(15.4152498423\) |

These cover all nineteen nominal interface pairs modulo the geometric name reflections. They also apply when the particular interface length vanishes. For example, orient an \(H\)–\(K\) interface with \(K\) on the left and \(H\) on the right. If its signed normalized turn is positive, its length is at least that turn divided by \(3.1739906132\); if length is zero its turn is exactly zero. No optimality or sharpness of the pressure constants is asserted.

## 1. Cut lengths and oriented prefix deficits

Use the four reference CCW face cycles from [2618](https://github.com/blakestone-x/math/blob/4e5b3d06b3a59c1a618f1ec679f68ad82733eb84/Square-Partitions/ten-square-five-zero-component-cuts-2618/README.md), and their axis reflections with traversal reversed for a single reflection:
\[
\begin{aligned}
 I_+&=(A_{-0},A_{+0},B_{++},D_{++},D_{-+},B_{-+}),\\
 J_+&=(A_{+0},B_{+-},S_{+-},S_{++},B_{++}),\\
 H_+&=(D_{++},T_{++},T_{-+},D_{-+}),\\
 K_{++}&=(B_{++},S_{++},W_{++},T_{++},D_{++}).
\end{aligned}
\]
For a nonempty proper subset \(U\) of the ten labels, let \(C(U)\) be the abstract interface cut between \(U\) and its complement. Positive cut length is forced by the signed wall-chain theorem of [2599 v3](https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md), which gives the lower floor \(\min(1,\sqrt{\pi\min(|U|,10-|U|)/10})>0\). Thus no nontrivial proper cut consists entirely of zero arcs.

We strengthen that base floor by exactly the budget-independent signed component inequalities of 2618, §§1–2, **not** by 2618's theorem about five collapsed edges. If the selected labels' wall subedges are supported on no wall, one wall, or two adjacent walls, one can use the respective whole-cut length floor \(\sqrt{f\pi |U|/10}\) for \(f=4,2,1\). Try both complementary choices. Connected cut paths with opposite-wall endpoints also have length at least one. Every abstract component of \(C(U)\) is itself a whole cut of some proper label subset, checked by the same 511-cut enumeration. Sum its own floor over those edge-disjoint components and use the stronger of that sum and the whole-cut floor. The proofs use formal selected face chains and signed reflection/Wirtinger, so zero edges and coincident physical pieces do not invalidate these length floors. All supports here are computed before deleting zeros. Single labels and their complements are included just like all other nontrivial subsets.

Write \(D(U)=2\,\#\{H\in U\}-\#\{K\in U\}\) for the signed turn defect in units of \(\pi/6\), and let \(c(U)>0\) be the certified floor on the total length of \(C(U)\). Sort the actual pressures in nonincreasing order as \(w_{i_1},\ldots,w_{i_{10}}\), resolving ties however desired, and set \(U_k=\{i_1,\ldots,i_k\}\). The defect equations summed over \(U_k\), canceling all internal contributions, give
\[
 D(U_k)=\sum_{e\in C(U_k)}\ell_e(w_{\rm in}-w_{\rm out})
       \ \ge\ c(U_k)(w_{i_k}-w_{i_{k+1}})\ \ge0 .
\tag{2}
\]
Here \(w_{\rm in}\ge w_{i_k}\ge w_{i_{k+1}}\ge w_{\rm out}\) for each cut edge, so no sign cancellation or lower bound on any individual edge length is needed. In particular a negative-defect prefix cannot occur, even in a tie. If a prefix defect is zero, (2) forces its gap zero, not a strict pressure step. This inequality does not forbid additional orders that cannot actually occur; keeping them only weakens an upper bound.

## 2. Exact finite optimization over label orders

Let \(S=10^{10}\). The checker uses
\(\pi>3141592653589/10^{12}\), checked by Machin's identity and alternating arctangent bounds, rounds each square-root floor down on grid \(S\) by integer square roots, and combines maxima and component sums. Let \(c_S(U)\) be this positive integer floor, so \(c_S(U)/S\le c(U)\). On a second grid \(G=10^{10}\) put
\[
 r(U)=\left\lceil \frac{D(U)S G}{c_S(U)}\right\rceil
 \quad\text{when }D(U)\ge0 .
\]
Set \(r(\varnothing)=r(\text{all labels})=0\), and disallow the negative-defect proper subsets. For any sorted pressure chain the consecutive gap across \(U\) is at most \(r(U)/G\).

The upper bound for oscillation follows by maximizing the sum of these rates along all saturated chains of subsets in the Boolean lattice. The recurrence sets \(B(\varnothing)=0\), and at any allowed \(U\) sets
\[
 B(U)=r(U)+\max_{i\in U}B(U\setminus\{i\}),
\]
taking the maximum only over reachable predecessors. This includes every permitted pressure ordering by a one-label induction. A chain ending at all labels must use every label once. With our stronger floors its terminal value is exactly the rational numerator in (1); using solely the generic floor from 2599 v3 but still exact prefix defects, the terminal numerator is \(321322216870\), i.e. \(32.1322216870\). This comparison distinguishes the improved geometry from merely retaining exact prefix defects.

For an ordered pressure difference \(w_i-w_j\), use the same recurrence but pay \(r(U)\) only if \(i\in U\) and \(j\notin U\). If \(i\) precedes \(j\), their difference is the sum of precisely those adjacent gaps; if \(j\) precedes \(i\), the difference is nonpositive, while the counted sum is zero. At ties both conventions are valid. Run this for each orientation of each representative pair in the table. The abstract cut weights, defects, and the label-order enumeration are invariant under axis reflections of the names, so the results propagate to all reflected pairs without a symmetry hypothesis on the actual pressures. The verifier checks that these reflections cover the entire nominal adjacency graph.

Only the **labels in an order** are discrete. The pressures, turns, areas, and interface lengths remain real, and the integer grids round bounds outward rather than restricting any possible geometry. The result is gauge invariant. It supplies stronger necessary inequalities for the same fixed Cox incidence, not a bound for all possible ten-cell topologies or a certified solution of every zero mask.

## Reproduction

Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\) from this packet and compare stdout with \(\texttt{replay.txt}\). The verifier rebuilds all 511 complementary cuts and 103 connected cuts, checks each component represents its own full cut, rejects the 400 negative-defect proper subsets, and checks every exact terminal DP integer above. Its standard-library arithmetic is independent of any pressure, curve or linear-program optimization software. The public mathematical inputs are the 2587 signed setting, 2599 v3 signed square cut floor and 2618's signed component floor lemma, all pinned above.
