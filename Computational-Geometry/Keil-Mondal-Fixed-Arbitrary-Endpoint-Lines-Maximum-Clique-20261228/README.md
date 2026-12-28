# Maximum-weight clique in segment graphs with endpoints on a fixed number of arbitrary lines

December 28, 2026. Two independent internal mathematical/source reviews and director reconstruction passed. External review and novelty provisional. Polynomial-time algorithm for all segments with endpoints on at most k given lines, k fixed, even without the global stabbing hypothesis. In particular affirmative polynomial-time answer to Keil–Mondal's explicit open case. The bound is XP in k, not FPT or an improved exponent claim for variable k.

## 1. Exact source and priority

J. Mark Keil and Debajyoti Mondal, Finding Cliques in Geometric Intersection Graphs with Grounded or Stabbed Constraints, arXiv:2512.18223v1, 20 December 2025, https://arxiv.org/abs/2512.18223 (current single-version source), https://arxiv.org/pdf/2512.18223. Their source explicitly distinguishes fixed horizontal endpoint lines from arbitrary-slope endpoint lines in the contribution paragraph p.3. The older Middendorf–Pfeiffer result [39] handles grounded segments with free endpoints on a fixed number of horizontal lines; the new Theorem 3.4 handles grounded segments whose free endpoints lie on a fixed number of arbitrary lines. The missing stabbed case is stated in §3.1 p.8 (lines 424–429 of indexed PDF), table p.3, and Conclusion §5 p.17 (lines 925–928). Here stabbed means all segments intersect a common horizontal line, as in p.2. We address the arbitrary-line version, not merely the parallel-line special case, and the supplied geometric representation (not recognition of whether an abstract graph has one).

Their Theorem 2.2 proves NP-hardness for upward rays, arbitrary grounded segments and stabbed unit-length segments. Our endpoint-line parameter is fixed, so no contradiction; arbitrary input segments may require unboundedly many endpoint lines. We credit their grounded fixed-line compact dynamic program and the older grounded-horizontal theorem. The new argument uses a global slope sweep, endpoint extrema and supporting half-plane intersection intervals rather than the grounded transformation to strict independent sets or grounded subproblem decomposition. It yields an unrestricted finite-line representation algorithm, including weighted and degenerate cases.

Internal live GitHub source ID 2512.18223 search returned zero. Direct indexed exact-source, author/title and conventional arbitrary finite endpoint-lines/stabbed-segments maximum-clique searches returned their paper, earlier grounded results, and related segment classes (e.g. permutation and interval-permutation segment graphs), but no matching arbitrary-line result. Exact source-ID search against WRS, Diderot, AI Proof Watch and Left to Solve, and title aliases against indexed registries, yielded no matching entry. Independent direct WRS (13,537 works) returned no relevant exact ID/author/stabbed/grounded segment matches; segment clique results were unrelated. Diderot (326 works) exact source/author/keywords zero. Registry coverage is not exhaustive. No claim of first generic weighted maximum clique on segment graphs.

## 2. Theorem

Let S be n closed line segments in the real plane, with nonnegative weights (the cardinality case uses weights one). Suppose every endpoint lies on the union of k affine lines L_1,…,L_k, arbitrary orientations and intersections. From the geometric representation one can find an exact maximum-weight clique of the segment intersection graph in arithmetic/comparison time

O(k n^2 (n+3)^(8k) log(n+3))

up to harmless absolute factors and a polynomial preprocessing term; for k fixed this is polynomial. A simpler dense-table implementation can replace this with O(k n^2 (n+3)^(8k)) arithmetic operations after ranking the finite state values and using direct indexing, with address bit-length O(k log(n+3)). Storage can be O(n(n+3)^(8k)) entries for traceback per run, or two layers for objective value alone. The theorem holds in the rational bit model with polynomial-in-input-bitlength overhead per arithmetic/comparison operation, and no geometric general position or strict-intersection assumption is needed.

A point segment is handled separately by scanning all segments through that point. These form a clique and, for nonnegative weights, taking all is optimal among cliques containing that point. O(n²) containment checks handle all point segments. We may now discard point segments; every remaining segment has two distinct endpoints. Negative weights, if desired and empty clique allowed, can simply be discarded in advance. For a required nonempty clique, also compare the best singleton.

The endpoint lines need not be supplied if a fixed bound k is known: a simple finite-point line-cover recursion finds them under the promise in f(k) poly(n) arithmetic operations (see §6).

## 3. Two geometric reductions

Use an invertible affine change of coordinates so that no nondegenerate input segment is horizontal. For rational input one can take X=x, Y=y+t x with integer t in {0,…,n}, avoiding the at most n forbidden values with Δx≠0; a vertical segment already has Δy≠0. This preserves incidence, endpoints-on-lines, rational bit size and all clique weights. After this change write the endpoints of segment s as P_s^−=(x_s^−,y_s^−), P_s^+=(x_s^+,y_s^+), with y_s^−<y_s^+. Its supporting line has equation x=m_s y+b_s; put
f_s(x,y)=x−m_s y−b_s.
Vertical lines pose no problem here (m_s=0).

Every clique has a common horizontal stabbing level: if its segments pairwise intersect, their closed projection intervals [y_s^−,y_s^+] pairwise intersect, so the finite intervals' total intersection is nonempty. In fact g=max_s y_s^− is one of the lower endpoint levels and is in all of them. Enumerate g over the at most n lower endpoint levels and consider only S_g={s:y_s^−≤g≤y_s^+}. Every nonempty clique occurs in at least one such subinstance. Thus the missing global stabbing hypothesis costs at most n runs; the affine transformation need not preserve any originally specified stabbing direction.

Fix g and sort S_g by nondecreasing m_s, with arbitrary deterministic tie-breaking. For earlier i and later j, m_i≤m_j. Their closed segments intersect if and only if the following four sign tests hold:
f_j(P_i^−)≥0, f_j(P_i^+)≤0,
f_i(P_j^−)≤0, f_i(P_j^+)≥0.                 (1)

Proof. If m_i<m_j, their supporting lines cross at a unique height y*. Along line i, f_j=(m_i−m_j)(y−y*), decreasing, so the first two inequalities exactly say y*∈[y_i^−,y_i^+]. Along line j, f_i=(m_j−m_i)(y−y*), increasing; the other two exactly say y*∈[y_j^−,y_j^+]. If m_i=m_j, all four inequalities hold only when the intercepts agree. Parallel distinct lines do not intersect; equal lines share the point at height g because both intervals contain g. This covers collinear overlaps and all endpoint-contact ties, without perturbing or requiring strict crossings.

The key is that (1) separates the requirements on old endpoints tested against the new supporting line, from the requirements on new endpoints tested against every old supporting line. The first can be summarized by extreme old endpoints on each fixed line. The second can be summarized by a single interval of allowable new endpoint positions on each fixed line, for each sign.

## 4. State compression and exact DP

Parametrize each fixed support line L_h by real affine parameter t through X_h(t)=o_h+t d_h, d_h≠0. This can be chosen rational for rational lines. If an endpoint belongs to several fixed lines, assign it to one deterministically once and for all (e.g. smallest index); this assignment never changes. Let h^−(s),h^+(s) denote its two endpoint assignments. Each endpoint's line parameter is uniquely determined.

For a chosen clique Q among the earlier sweep segments, record for each h exactly these four intervals, each with at most two endpoints (eight entries):

* A_h(Q) is the smallest closed interval containing the line parameters of all lower endpoints P_i^− assigned to h for i∈Q. Empty if none.
* B_h(Q) is the analogous smallest closed interval of upper endpoints assigned to h.
* C_h(Q)={t:f_i(X_h(t))≤0 for every i∈Q}.
* D_h(Q)={t:f_i(X_h(t))≥0 for every i∈Q}.

The last two are closed intervals, possibly empty, unbounded or all of the real line: they are intersections of one-dimensional affine half-spaces. They contain feasible positions for the lower and upper endpoint, respectively, of a later included segment. A_h and B_h may be singleton or empty. Two sentinels for an empty interval and infinities suffice in the implementation.

Exactly test whether j can extend Q:
(a) for each h, f_j(X_h(t))≥0 on A_h, and f_j(X_h(t))≤0 on B_h (an empty interval imposes no condition). Each is an affine function of t, so testing its two finite extrema suffices. The extremes correspond to actual old endpoints; passing these is equivalent to the first two sign conditions in (1) for every i∈Q.
(b) write P_j^−=X_h(a), h=h^−(j); require a∈C_h. Write P_j^+=X_h(b), h=h^+(j); require b∈D_h. By definition these are exactly the last two sign conditions in (1) for every i∈Q.

All inequalities are closed and exact. By (1), (a) and (b) are necessary and sufficient to extend a chosen clique. The state stores enough data to test future compatibility, even if the old clique had points on overlapping lines or many collinear old segments.

If it passes, update the state as follows:
* replace A_h by its interval hull with a at h=h^−(j), and B_h by its interval hull with b at h=h^+(j); all other endpoint intervals unchanged;
* for every h replace C_h by C_h∩{t:f_j(X_h(t))≤0}, and D_h by D_h∩{t:f_j(X_h(t))≥0}.

These updates are precisely the four definitions for Q∪{j}. Constant affine restrictions produce either all of R or the empty set and cause no numerical issue.

DP starts with all A_h,B_h empty and C_h,D_h=R, value zero. At each j, take skip (same state and weight) and, if admissible, include (updated state and weight plus w_j). If different histories give the same state after the same step, keep only the greatest weight and associated traceback. Induction: for every feasible state at step j, the value is precisely the maximum weight of all cliques among the first j segments inducing that state. Base trivial; every such clique either excludes j or includes j, and its predecessor state and include feasibility are exactly characterized. No future decision or state update depends on details of a predecessor history beyond its state. The maximum over final states is the exact optimum for S_g. Compare all g and the point-segment cases to obtain the unrestricted optimum.

## 5. Complexity and implementation

For each L_h, lower and upper endpoint extrema are selected from at most 2n original endpoint parameters on that line plus sentinels. More precisely, lower extrema have at most n actual endpoint values, upper at most n, each with empty sentinel. The finite bounds of C_h,D_h are among the roots of the at most n nonconstant affine functions t→f_i(X_h(t)); a constant restriction adds no finite root. Each interval endpoint has at most n+3 possibilities (finite roots or corresponding endpoint values and sentinels), therefore each layer has at most (n+3)^(8k) states. Distinguish the empty interval by a canonical sentinel pair; the same real numeric value is ranked identically to ensure exact state equality. Invalid or unreachable Cartesian combinations remain unused.

Precompute each relevant endpoint parameter, slope, intercept and all O(nk) restrictions of supporting lines to endpoint lines; rank the allowed finite values separately for each field on each fixed line, with sentinel order or canonical empty pair. Sorting slopes and finite arrays takes polynomial time. Each transition requires O(k) arithmetic/comparisons and copies O(k) fields. There are n steps per g and at most n levels g, with at most two transitions per state per step. A deterministic balanced map of reached states uses O(k log(n+3) * k) elementary key operations per lookup in the worst case if tuple comparisons are charged individually; equivalently one may directly index dense arrays by mixed-radix state tuples to obtain O(k) per transition in the arithmetic/comparison RAM. In a bit-cost implementation the key/address length O(k log(n+3)) and pointer sizes add polynomial factors. Thus the stated bound is valid via direct indexing; a sparse dictionary variant may have a further polynomial k factor. Storage for storing predecessors of all layers for the winning g is O(n(n+3)^(8k)) state entries, with O(k) fields per entry if they are not encoded as one address. Re-run winning g if necessary to save other runs' traceback storage. This is a correctness and polynomial-time result, not an assertion of practical efficiency for large k.

Rational input of bit length B: the coordinate change uses an integer t≤n; slope/intercept rational bit length is polynomial in B+log n; line restrictions and roots are bounded rational expressions of constant algebraic depth in those data. Interval updates only choose already stored values, never generate iterated rational divisions. Exact comparisons by cross multiplication, and weight sums of at most n input rational weights, have polynomial bit length (even for distinct denominators, product bit length is at most the sum of input denominator bit lengths). All operations therefore admit exact deterministic polynomial bit complexity for fixed k. The geometric representation is input; no abstract intersection graph recognition promised.

## 6. Unprovided endpoint-cover lines

Given the distinct endpoint set E and fixed k, we can find a cover by ≤k lines when one exists. If |E|≤k, use one arbitrary line through each point. Otherwise choose any k+1 points from E. In any cover by ≤k lines, some covering line contains at least two selected points (assign each point to one covering line; pigeonhole). Branch over the pairs in this selected set; for each, construct its unique supporting line, delete every endpoint on that line, and recursively solve the residual with k−1 remaining lines. The true cover supplies a successful branch, so exhaustive branching is exact. Base k=0 accepts precisely empty E. The search has at most (k+1)^(2k) leaves times polynomial incidence checks. The lines may be chosen rational for rational points; if one chosen line covers just one point, an arbitrary rational line through it works. Thus even if only a fixed bound on line cover is supplied, preprocessing does not alter the polynomial-time conclusion.

## 7. Consequences and limits

The answer to Keil–Mondal's missing stabbed fixed-line case is affirmative in exactly the representation-supplied regime of their constructive algorithms. Indeed no common stabbing line is needed globally. Arbitrary fixed support-line orientations, equal slopes, shared endpoints, touching intersections, coincident segments as separate vertices, point segments and weighted objective are all covered. The proof is independent of the existing grounded strict-independent-set transformation, and places the finite-line restriction in XP with a uniform explicit exponent. NP-hardness for arbitrary grounded or stabbed unit-length segments remains untouched, as does the complexity of arbitrary disk graphs or APX-hardness/PTAS for upward rays, and whether the endpoint-line parameter admits an FPT algorithm.

### Reproducible finite smoke test

Run `node exact-rational-smoke.js` (no dependencies). The independently implemented checker uses canonical rational interval endpoints and exact small safe-integer arithmetic, seed 812983, 2,000 instances of eight weighted segments on mixed support lines with degeneracies, each compared with all 256 subset candidates. Expected output `{"runs":2000,"states":469657,"status":"PASS"}`; independently rerun by the director. SHA-256 of the exact checker: `26ae0b3d77ad6bfa75f87833dd07ceb4bacb6f3c27331f9b058919fdf15e9ebe`. This is a bounded regression test, not the proof of the theorem.

No external submission or peer-review claim.


## Full actual finite algorithm correctness in Lean

[89 independently replayed declarations](Actual-Slope-Clique-Lean/README.md) verify the exact geometric pair test, four-state sufficiency and updates, skip/include and pruning correctness, sorted sweep, global weighted clique optimum incl arbitrary raw segments and point cases, actual integer shear, and exact finite state/record bound (n+3)^(8k). Rational bit-level runtime implementation and line-cover discovery remain prose.
