# A monochromatic affine triple is forced in the scoped F64 norm plane

**Scope.** A split unramified dyadic residue-\(\mathbb F_{64}\) configuration has 17 points, every pair is root, and the root product palette lies in a scalar copy of \(\mathbb F_8^\times\). Assume eight actual squared colors. By the [earlier subfield reduction](erdos132-f64-split-subfield-obstructions.md) the 17 distinct residue sites identify with \(S\subset E=\mathbb F_{64}\) in the norm model over \(k=\mathbb F_8\), every one of the seven norm hues occurs, and exactly one hue \(d\) carries two actual colors. The [earlier no-full-line result](erdos132-f64-norm-no-full-line-obstruction.md) and the trivial nonexistence of a planar equidistant \(K_4\) together exclude a full line of any hue.

**Result.** Some affine \(\mathbb F_4\)-line contains three occupied sites whose hue is monochromatic (not \(d\)). The corresponding three physical points are equilateral. This does not exclude the scoped F64 case by itself.

## Necessary tests under the opposite assumption

Normalize \(d\) to 1 by a common multiplication in the norm plane (the norm map onto \(k^\times\) is surjective). Assume there is no \(\mathbb F_4\)-collinear triple of nonunit hue. The finite checker rejects a support if any of the following holds:

1. A triple is \(\mathbb F_4\)-collinear and has hue other than 1. This is precisely the extra assumption. Every \(\mathbb F_4\)-line has a single norm hue because \(N(s)=1\) for \(s\in\mathbb F_4^\times\).
2. There is a full \(\mathbb F_4\)-line of any hue, already excluded. For a binary parallelogram with two independent \(k\)-directions, also reject when all three hues are nonunit. They would make all three pairs of opposite real lengths equal, hence a planar rectangle, contradicting the nonzero polarized norm by Pythagoras.
3. For any step \(w\) of norm 1, form the graph on occupied unordered \(w\)-edges \(\{x,x+w\}\). Link two tokens represented by \(x,y\) when \(x+y\notin wk\) and both \(N(x+y),N(x+y+w)\) differ from 1. If those tokens had the same actual color, their binary parallelogram would again have three pairs of equal opposite lengths and nonzero polarized norm. Thus linked tokens require different actual colors. Reject if this graph is not bipartite. Swapping the two possible endpoint representatives of a token does not affect the predicate.

All three are necessary. These tests leave the two actual squared colors of \(d\) unconstrained in ratio; **no ratio-3 assumption** enters the search. No frequency test is needed.

## Plane forcing and normalization

There are 21 linear 2-planes in the three-dimensional affine space over \(\mathbb F_4\); each direction partitions the sites among four affine cosets. Any pair belongs to exactly five affine planes, one for each 2-plane direction containing its difference line (the five one-dimensional subspaces in the two-dimensional quotient). Thus the sum of pair incidences over all plane cosets is \(5\binom{17}{2}=680\). If every plane met the site set in at most five points, the most pairs counted by one direction would be \(\binom52+\binom52+\binom52+\binom22=31\), obtained from occupancies \(5,5,5,2\). Then the pair-incidence total would be at most \(21\cdot31=651\), a contradiction. Some plane contains at least six sites.

The checker forms all 21 linear planes over \(\mathbb F_4\). In each it tests every seven-subset containing zero, enough because any occupied affine 7-set can translate one site to zero. There are \(21\binom{15}{6}=105{,}105\) such tests, with no survivors. Therefore a feasible 17-set would contain a plane of **exactly six** points; after translation it has a linear plane seed through zero and every additional point lies outside that plane.

The same census of six-subsets through zero gives 1,260 seeds, split as 162, 486, 612 according to whether the seed plane contains zero, one, or two unit-norm Hamming directions. For a seed \(A\), the checker canonically minimizes its 64-bit support label among the transforms
\[
     x\longmapsto u(x+a)^{2^j},
 \quad a\in A,\ N(u)=1,\quad 0\le j<6 .
\]
Here the translation by a seed point keeps zero in the image; the norm-one multipliers and Frobenius maps fix the doubled hue 1 and permute the other hues. They preserve \(\mathbb F_4\)-collinearity, \(k\)-linear independence, and exactly the three necessary tests. These are symmetries of the **finite relaxation**, not claims about real geometric realizability. They leave ten normalized six-point seeds.

## Exact bounded completion

For each normalized seed \(A\), start with the 48 points outside its plane. Two outside points can be selected together only if their union with \(A\) already meets all three tests; use that pair compatibility for pruning. Recursively select increasing points from the remaining candidate list and delete those excluded by pair compatibility. After any addition recheck every new triple and parallelogram. Only doubled-hue token graphs of steps occurring at a new edge can change, so recheck exactly those. A branch with fewer remaining points than needed to reach 17 terminates; no heuristic rejection is used.

The normalized seeds and exact node counts are:

| Seed in binary polynomial-coordinate labels | Nodes |
|:---|---:|
| \(0,2,9,11,20,22\) | 6,958 |
| \(0,7,11,12,19,20\) | 8,654 |
| \(0,12,22,28,34,36\) | 10,626 |
| \(0,4,11,15,16,20\) | 10,644 |
| \(0,6,11,13,18,20\) | 12,793 |
| \(0,5,11,14,17,20\) | 6,985 |
| \(0,6,11,13,17,18\) | 3,562 |
| \(0,6,11,14,17,18\) | 7,456 |
| \(0,3,5,11,20,25\) | 1,277 |
| \(0,14,19,30,33,34\) | 17,254 |

There are 86,209 recursive nodes in total and **zero** completed 17-site supports. The standalone \(\texttt{node verify_f64_norm_forced_mono_triangle_17.js}\) uses no inputs or packages, checks all cited counts, and has an explicit 250,000-node assertion (exceeding it aborts, rather than certifying absence).

## Gram and ramification consequences

The forced triple has one actual squared length \(s\), since its hue is monochromatic. In the real plane the two side vectors based at one vertex have Gram matrix
\[
 s\begin{pmatrix}1&1/2\\1/2&1\end{pmatrix}.
\]
After the ordinary squared-length normalization over the real ratio field \(F\), its determinant has squareclass \([3]\). Thus the planar metric class is \([3]\) and the metric extension is \(L=F(\sqrt{-3})\). Equivalently the quotient of two metric-field side vectors of the equilateral triangle is a primitive sixth root of unity.

For an Erdős–Pach #132 counterexample, the [existing finite-unramified theorem](../Erdos-132-grid/rare-distance-ramification-parity-17.md) for \(L/F\) then forces every prime of \(F\) above 3 to have even ramification index over \(\mathbb Q\): its valuation on \(-3\) is that index, and odd valuation cannot become a square in a split or unramified quadratic local extension. This excludes the present scoped branch when any place above 3 has odd base ramification index. It is not an unconditional F64 or sextic contradiction.
