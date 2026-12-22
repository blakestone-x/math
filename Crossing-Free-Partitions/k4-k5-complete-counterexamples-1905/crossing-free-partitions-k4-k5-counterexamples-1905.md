# Four crossing-free parts can be immovable: complete disproof for k=4 and k=5
22 Dec 2026. Theorem; independent internal cold audits by Move and ST passed. Primary: Gómez et al., On k-Crossing-Free Partition Graphs, arXiv:2612.34065v1, Section 6 (https://arxiv.org/html/2612.34065v1). They conjecture G_k(S) always connected for k=4,5 in arbitrary dimension. Their Theorem 5.3 reduces universal connectivity to radial partitions in dimension N=binom(k,2), and Theorem 4.6 proves disconnected examples only k≥6 in R³. This is a complete counterexample for both k=4 and k=5, not merely the pair construction. Also general k≥4. It does not resolve k=4,5 in dimensions 3..N−1, or minimum point counts.

## Theorem
For every integer k≥4, put N=binom(k,2), D=binom(k−1,2). There is a finite set S⊂R^N of k(D+1) points in general position with a partition into k parts each of size D+1, pairwise disjoint convex hulls, and no legal single-point move. Hence G_k(S) is disconnected. In particular k=4 admits 16 points in R⁶, k=5 admits 35 points in R¹⁰. An explicit integer construction below is not itself in general position; all disjointness and crossing obstructions survive sufficiently small perturbations, giving the GP claim. No numerical search or certificate is needed for the theorem.

## Coordinate setup
Represent R^N by directed coordinates x_ab=−x_ba, one free coordinate per unordered pair {a,b}⊂[k]. For each i, order the other k−1 labels increasingly and choose a tournament T_i containing the cyclic directed Hamilton cycle on those labels, with arbitrary orientations on remaining edges. Thus both T_i and its reversal have no universal winner (each vertex has a loss). List the D directed edges of T_i in lexicographic order of their underlying unordered pairs. For class i all incident coordinates x_ij=1 (j≠i). The remaining D coordinates are expressed in the directed orientation of T_i; they are unrestricted as coordinates. Let 1 be the all-ones D-vector, e_h standard basis vector.

Define the D+1 points of P_i by their nonincident vector
v_0 = 100D·1,
v_h = −(100D+50)·1 + 50D e_h, h=1,...,D.
Thus v_0 is positive on all orientation edges of T_i, and v_h are negative on all orientation edges (magnitudes between 50D+50 and 100D+50). Every p∈P_i has its nonincident signs given by T_i or its reversal. Distinct P_i disjoint; C_i=conv(P_i) pairwise disjoint since the coordinate x_ij is identically 1 on C_i and −1 on C_j. All intra-class points distinct.

## A centered cube inside every C_i
The D+1 vectors form a full-dimensional simplex: v_h−v_{h'}=50D(e_h−e_{h'}) span the sum-zero subspace, and v_0 is outside the affine hyperplane through v_h (h≥1), whose coordinate mean is −100D. Let ||x||∞≤10 in oriented nonincident coordinates. Define
α = mean(x)/(100D), z=x−100D α·1,
λ_0=(1+α)/2,
λ_h=(1−α)/(2D)+z_h/(50D), h≥1.
Then ∑z_h=0, sum λ=1, and ∑ λ_h v_h = x by direct substitution. Because |α|≤1/(10D), |z_h|≤20,
λ_0>0 and λ_h≥ (1−1/(10D))/(2D)−20/(50D) = (1/10−1/(20D))/D >0.
Hence every such x is in the strict relative interior of C_i when incident coordinates are fixed. Sign conventions do not affect the symmetric cube.

## Every move creates a crossing with a third class
Fix arbitrary p∈P_i and j≠i. Since the signs on the other k−1 labels form a tournament without a winner, j loses to some m≠i,j. Hence p_jm=−s with s≥50D+50. Put
t=2/(s+1), L=100D+50.
Then 0<t≤2/(50D+51)≤2/201<1 and tL<4 (since 2L=200D+100<200D+204).
Choose vector q with incident j-coordinates q_jv=1 for v≠j. Define its other coordinates, in the antisymmetric convention, by
q_mv=(1−t p_mv)/(1−t) for each v≠m,j,
and set q_ab=0 on every unordered pair avoiding both j and m. These prescriptions are disjoint and exhaust all N coordinates.
Every nonincident j-coordinate satisfies
|q_ab|≤(1+tL)/(1−t)<5/(1−2/201)<6<10.
Thus q∈relint C_j by the centered-cube lemma.

Let r=t p+(1−t)q. For v≠m,j, r_mv=1 immediately. Also p_mj=s and q_mj=−1, so r_mj=t s−(1−t)=t(s+1)−1=1. Hence all m-incident coordinates of r equal 1, as required in C_m. For the other coordinates, if an edge is incident to j, |r_ab|≤tL+(1−t)<5; if avoiding j,m, |r_ab|≤tL<4. Thus r∈relint C_m by same lemma. This exhibits an exact rational point of intersection r∈conv(P_j∪{p})∩conv(P_m). Because m differs from i and j, its class is unchanged by moving p. Every such move therefore fails. No singleton issue since every class has ≥4 points. This proves isolation.

To see disconnectedness, choose a generic linear functional on S giving all points distinct values. Its smallest k−1 points as singleton classes and all remaining points as one class form a crossing-free hook partition: each singleton lies strictly below the linear functional values of the remaining class and singleton hulls are disjoint. This partition differs from our isolated partition, which has no singleton parts.

## Stable crossings and general position
The direction subspace U_j of aff C_j consists of all vectors supported on pairs avoiding j (the D free coordinates); analogous U_m. Their sum is the coordinate hyperplane of vectors zero on coordinate {j,m}, because each other pair avoids at least one of j,m. Since p_jm=−s whereas q_jm=1, p−q has nonzero {j,m} coordinate. Thus the direction spaces of aff conv(C_j∪{p}) and aff C_m together span R^N. Furthermore r lies in relint of the first hull: q is relint C_j, p lies outside aff C_j (different {j,m} coordinate), t∈(0,1), so barycentric coefficients of all D+2 vertices positive. It lies in relint C_m by centered cube. A weak separating hyperplane between these intersecting hulls must pass through r, and by relative interior it contains both affine hulls' direction spaces. Those span R^N, impossible for a proper hyperplane. The crossing is stable under small perturbations of all points: otherwise separating or weak separating hyperplanes for a convergent sequence of perturbed finite hulls have a subsequence with unit normals converging and intercepts bounded/convergent, yielding a weak separator of the original pair. Contradiction. Initial strict disjointness is open (indeed each separating coordinate has margin 2). Finitely many moves and pairs, so a common perturbation neighborhood preserves everything. Arbitrarily small generic rational perturbations make S general position (every ≤N+1 points aff independent) since the exceptional determinant-zero sets are a finite union of proper algebraic subsets with empty interior. This proves claimed GP existence, with no assertion that original integers GP or a bound on perturbation radius. For k>5 also yields examples but source already has smaller-dimensional examples.

## Exact witness algorithm
All data integer or rational. The accompanying exact JS verifier checks k=4,5,... and every move with BigInt; analytic proof works all k≥4. It checks barycentric identity and strict positivity in both C_j and C_m and directed coordinates. Stable perturb is analytic, not enumerated. Root exact independent verification and two independent cold audits passed. Targeted source/ID repository search as of 22 Dec returned no overlap; external novelty remains provisional.
