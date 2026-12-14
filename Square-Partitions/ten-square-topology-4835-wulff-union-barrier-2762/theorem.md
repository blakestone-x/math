# An exact barrier for additive Wulff-union certificates on a ten-square topology (2762)

This is an obstruction to a **specified relaxation**, not an example of an embedded partition. Work with ten labels of prescribed area \(1/10\), nine wall runs in counterclockwise order numbered \(0,\ldots,8\), and one wall-free label \(9\). The marked wall word is \(001010101\), with a 1 when a run owns the next corner. Start on the bottom side; 0 touches just the current side, while 1 touches that and the next side and advances by one. The adjacency edges are
\[
 \begin{gathered}
 01,07,08,09,12,13,19,23,34,39,45,49,56,57,59,67,78,79.
 \end{gathered}
\]
This specifies the one-interior triangulated nonagon: the central neighbors of 9 are \(0,1,3,4,5,7\) in that order, with outer triangles \(123,567,780\) in the three nontrivial sectors. The shorthand exploratory index “4835” in the replay fixes no additional assumption. This is a formal named topology, not an assertion it occurs as a minimizer.

## 1. Exact relaxation being tested

Choose any finite list of nonempty proper subsets \(S\) of labels, allowing repetitions, and a nonempty compact convex planar body \(K_S\) for each list entry. Allow all support functions \(h_S\) of these bodies, with no restriction on where the bodies are centered. Repetition and positive coefficients are equivalent to using repeated or rescaled bodies, so this includes those forms of weighted sums.

For each adjacency \(i|j\), with unit normal \(n\) pointing from \(i\) to \(j\), require
\[
 \sum_{S:\ i\in S,\ j\notin S}h_S(n)
   +\sum_{S:\ j\in S,\ i\notin S}h_S(-n)\ \le 1
                    \quad\text{for every unit }n.                       \tag{1}
\]
This is the disk compatibility of the indicated signed Minkowski sum. On side \(s\) of outward normal \(n_s\), use the upper wall charge
\[
             Z_s=\max_{i\text{ incident to }s}
                                  \sum_{S:\ i\in S}h_S(n_s).
\]
Thus a wall charge relies only on the incident label runs and total side length one, not additional constraints on their lengths or ordering of interface normals. For an actual partition of this marked incidence, summing Wulff inequalities for the unions extended by zero out of the square, as in [2721, §2][wulff], would give the lower bound
\[
                  L\ \ge\
                \sum_{S}2\sqrt{(|S|/10)|K_S|}-\sum_s Z_s .                \tag{2}
\]
The sum is over list entries. The result also covers degenerate compact bodies by the same parallel-body and flux facts used in [2721][wulff].

**Theorem.** For this topology, every expression on the right of (2) subject to (1) is strictly less than \(4.2248\). In particular the stated additive union-body relaxation alone cannot certify a bound reaching \(4.229706\), the scale of the exact ten-square upper bound [2543][upper]. The theorem makes no claim about relaxations strengthened by actual interface positions, pressure, curvature, wall-length restrictions, or independent inequalities not entailed by this directional template.

## 2. A feasible normal-measure pseudowitness

For each graph edge \(e=i|j\) with \(i<j\), use nonnegative rational numbers \(\ell_{e,k}\) at forty rational unit directions \(n_k\). Put that mass at \(n_k\) for label \(i\) and at \(-n_k\) for label \(j\). For each incident wall run use a rational positive length \(w_{i,s}\) at direction \(n_s\), with each side's lengths summing to exactly one. These numbers are only a test of the relaxation.

For a label subset \(S\), keep precisely the outward directions of the edges separating \(S\) from its complement, plus the wall masses of labels in \(S\). Cancel both copies of each edge internal to \(S\). Every resulting signed normal sum is zero because that is true for each singleton and the two directions on a canceled edge are opposite. The verifier independently checks closedness for the actual selected signs in every one of the 1,022 nonempty proper subsets.

Place the consecutive edge vectors \(J_{\mathrm{ccw}}n_k\) multiplied by this nonnegative mass in cyclic angular order. They form a closed convex polygon with outward normals \(n_k\). Here each direction has positive length on every proper subset, since the adjacency graph is connected and every edge has positive mass at all forty directions. For a direct convexity check, at the start of the segment of normal \(n_k\), project subsequent displacements onto \(n_k\): increments are nonpositive for the first half-turn and nonnegative for the second, with cumulative sum zero at the end. Hence all other vertices are on its interior side. Strictly ordered directions and positive lengths make each segment the appropriate oriented edge of the convex hull. The area is the signed shoelace area of this oriented closed polygon. In particular using the raw positive area test below does not assume embedding of any common partition.

The standard-library verifier starts with an explicit sparse table of integer direction lengths, divided by \(10^9\). All direction vectors are rational stereographic points and their three quarter-rotations. It normalizes wall masses to one on each side (then mixes a tiny positive uniform mass on that side), corrects the singleton normal balances by adding nonnegative lengths at coordinate normals along a spanning tree, and adds \(10^{-6}\) to every directional edge length. Each spanning-tree change cancels the child's two-component imbalance and gives the opposite imbalance to its parent; the total imbalance is zero by opposite edge masses and the four unit wall sums. The final symmetric addition preserves every normal sum. The verifier checks the signs, exact unit lengths, exact closure, and signed shoelace inequalities against the exact areas, not floating outputs. This yields
\[
       4.2247<C:=\sum_{e,k}\ell_{e,k}<4.2248,\qquad
       |P_S|>|S|/10+3/200000
                     \quad(0<|S|<10),
\]
where \(P_S\) is the abstract convex polygon just constructed. The table is frozen proof data; it is not a reconstructed ten-cell packing.

Apply the Wulff inequality with body \(K_S\) to each \(P_S\) separately. Its area term is at least the term used in (2). After summing their support integrals, along each edge and direction with mass \(\ell_{e,k}\) the accumulated coefficient is at most one by (1). The true total wall contribution of these polygons is at most \(\sum_s Z_s\), since their directions and masses were assigned from the actual wall word and sum to one per side for the original labels. This last comparison holds also for negative supports. Hence the expression in (2) is at most \(C\). The proof is universal over the allowable body lists, even over candidates with general convex hulls and arbitrary directional supports; there is no comparison only on a search grid.

## 3. A real stationary constraint the witness fails

Here stationarity refers to the ordinary equal-tension, free-wall stationary class, with circular or straight interfaces, \(120^\circ\) triple sectors and perpendicular wall tips, as in [2673][regular]. For a label \(i\), let \(d_i\) denote its degree in the dual graph. The chamber's positive corner turn at each triple is \(\pi/3\). A wall chamber has \(d_i-1\) true triple corners on its proper internal path and two right-angle tip turns, plus an additional right angle if its mark is 1. The wall-free chamber has \(d_i\) true triple corners. Therefore signed Gauss–Bonnet, with curvature \(p_i-p_j\) on a directed edge having \(i\) on the left, gives
\[
 \sum_{j:i|j} \ell_{ij}(p_i-p_j)=\pi b_i,\qquad
 b_i=
 \begin{cases}
  1-w_i/2-(d_i-1)/3,&i\le8,\\
  2-d_i/3,&i=9.
 \end{cases}                                                        \tag{3}
\]
The \(\ell_{ij}\) here are total interface lengths. Use the witness's positive totals \(\ell_{ij}=\sum_k\ell_{i|j,k}\) in this necessary system. Because the graph is connected, (3) fixes the normalized pressures \(p_i/\pi\) uniquely when \(p_9/\pi=0\). The code solves this rational system exactly, including every equation and the removed gauge equation. No asserted floating pressure fit is used.

On the edge \(1|2\), the abstract first-moment chord is
\[
       \left|\sum_k\ell_{1|2,k}J_{\mathrm{ccw}}n_k\right|<0.311.
\]
An actual circular arc with the same length and the pressure gap of (3) must have chord \(\ell_{12}\sin u/u\), where \(u=|\ell_{12}(p_1-p_2)|/2\) is the unsigned half-turn, with the limiting value at zero. The exact system and the rational upper \(\pi<3.141592653590\) give \(0<u<3/25\). Hence this forced chord is at least
\[
       \ell_{12}\left(1-\frac{(3/25)^2}{6}\right)>0.320,
\]
using the alternating sine inequality. These strict comparisons show that even the shared first moment of that edge is incompatible with circular stationarity at the witness's lengths. They do not rule out other length assignments or embedded stationary realizations of this topology.

## Reproduction and scope

```bash
sha256sum -c SHA256SUMS
python3 -IB verify.py | diff -u replay.txt -
```

There is no floating-point calculation in the checker. The proof is a limit on (1)–(2), not a lower or upper bound on the true optimum for this topology or for arbitrary ten-square partitions. It does not assert physical adjacency or nonintersection of the separately reconstructed polygons. No novelty priority or external peer review is claimed.

[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[wulff]: https://github.com/blakestone-x/math/blob/97b514b7a00f13036361aac9e57dae046b9000c5/Square-Partitions/ten-square-connected-all-wall-tree-2721/theorem.md
[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
