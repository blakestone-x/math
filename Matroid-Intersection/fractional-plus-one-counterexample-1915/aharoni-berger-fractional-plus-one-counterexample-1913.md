# Counterexample to Aharoni–Berger fractional-plus-one conjecture (full Conjecture1.16)
Candidate complete disproof, independent cold audit requested. Primary Aharoni et al "The chromatic number of the intersection of matroids", arXiv:2612.35205v1 https://arxiv.org/html/2612.35205v1 lines98–120. Theorem1.13: rho*(M∩N)=max(rho*(M),rho*(N)); Conjecture1.16 asserts rho(M∩N)≤rho*(M∩N)+1. It is explicitly stronger than ordinary Conj1.10, which is NOT refuted by this witness. Source Observation1.18 gives rho≤3 when rho*≤2. 
We exhibit two simple binary rank-6 matroids on 11 labelled elements with rho*=11/6<2 but common chromatic number exactly3, additive gap 7/6>1. Therefore 3>11/6+1=17/6, disproving full Conj1.16.

## Explicit witness
Columns represented as integers encoding six binary coordinates (least-significant bit first):
M: [9,23,10,52,57,37,43,61,13,50,29]
N: [39,41,59,34,14,9,11,45,4,25,43].
Ground labels 1,...,11 correspond to list order. All nonzero and pairwise distinct in each => simple. Both full rank6.

## Fractional density certificate
Exact GF2 rank enumeration over every 2047 nonempty subset gives maximum cardinality among subsets of each rank as follows (rank0..6):
M [0,1,3,5,6,8,11]
N [0,1,3,5,7,9,11].
Thus max_{S≠∅}|S|/r_M(S)=max_{S≠∅}|S|/r_N(S)=11/6 (full ground), because all smaller-rank ratios ≤9/5 <11/6. By Edmonds matroid partition fractional theorem, each fractional coloring number equals this max ratio (standard; alternatively uniform x=6/11 in each matroid independence polytope by rank inequalities, then Theorem1.15 implies x∈P(M∩N), gives fractional cover of mass11/6; lower bound from rank6 and 11 elements). This avoids any rounding ambiguity.

## No 2-coloring, exact finite certificate
Any partition into two common independent sets must have class sizes6 and5, since every independent class size≤6 and total11. Enumerate every size6 subset A (462 choices). A valid partition needs r_M(A)=r_N(A)=6 and r_M(E−A)=r_N(E−A)=5. Exact exhaustive Gaussian elimination over GF2 gives 156 choices satisfying the two M inequalities, 112 satisfying the two N inequalities, intersections ZERO. There are 44 common bases (size6) before complementary checks, and 204 common independent sets of size5. Hence no 2-color cover. Covers can be converted to disjoint partition by deleting overlaps (hereditary), so no omitted case. Three-color explicit common independent partition: {1}, {7,8,9,10,11}, {2,3,4,5,6}; checker confirms ranks 1,5,5 in both. Thus chromatic exactly3.

The standalone exact checker is aharoni-berger-fractional-plus-one-counterexample-checker-1913.js. It enumerates all 2^11 masks, verifies density and full rank and exact histogram, no size6 decomposition, explicit three-color partition. Arithmetic only bitwise GF2 (all ints<64, masks<2048). Induced rank computation standard independent pivot elimination: process each selected column, xor existing leading pivots until zero or new leading bit, count new pivots. This is a complete finite proof, not heuristic search. Discovery annealing only found witness; independent direct enumeration establishes all claims. 
Novelty provisional pending exact latest-version/TrureTuring search; paper recent and explicitly open. Do not conflate Conj1.10 (max individual integer chromatic+1=3 here, satisfied) or Conj1.11. Here both individual chromatic exactly2, so source 2,2 theorem sharp even at strictly sub-2 fractional density. Request cold audit from independent worker.