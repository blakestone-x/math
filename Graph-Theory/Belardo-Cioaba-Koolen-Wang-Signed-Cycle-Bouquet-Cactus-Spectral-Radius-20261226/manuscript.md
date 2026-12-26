# Exact spectral-radius signing of all cycle bouquets, one-sided signing order on cacti, and a literal paired-cycle counterexample

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [prior-audit.md](prior-audit.md), [probability-audit.md](probability-audit.md). Frozen pre-status SHA-256 d6943a1479ea5323d21bf6e93b14b88519d6ecac78f4898feebce9bdc5539fa9. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private proof candidate, 26 December 2026. No claim of settled priority or external acceptance.

## Source and scope

F. Belardo, S. M. Cioabă, J. Koolen, J. Wang, Open problems in the spectral theory of signed graphs, arXiv:1907.04349v1, §3.5, https://arxiv.org/pdf/1907.04349 (also journal https://adam-journal.eu/index.php/ADAM/article/download/1286/1057). Their Problem 3.18 asks for minimum spectral-radius signatures of a given graph. Immediately following Proposition 3.27 they ask whether its paired, oppositely signed equal-length odd cycles minimize the radius. The proposition itself does not specify the incidence arrangement. Their preceding explanation that the characteristic polynomial coincides with the matching polynomial naturally applies to a common-root bouquet, but not to arbitrary cycle arrangements.

We prove an exact optimizer and characterize every minimizing signing for a bouquet of arbitrary cycle lengths, even and odd, with arbitrary finite rooted tree branches allowed at the common hub. In particular the common-root specialization of the question has an affirmative answer and all minimizers are characterized. If the literal paired-cycle question is read without a common-root restriction, an explicit four-triangle cactus is a counterexample. Furthermore, for every finite cactus, replacing a positive even cycle by a negative cycle never increases spectral radius if other cycle signs are held fixed; replacing any positive cycle by a negative one never increases the index. Consequently minimum index is attained with every cycle negative on every cactus; minimum spectral radius is attained this way on every bipartite cactus. No general odd-cactus spectral radius optimization claim.

Prior search, 26 December 2026: exact live GitHub searches 1907.04349, Belardo Cioaba Koolen Wang spectral radius signing, signed cactus bouquet returned zero, main 12eb3486f0b42d44bd4498a2e49823806c49794a. Direct current arXiv and scholarly search found the source survey, Akbari et al. Spectral characterizations of signed cycles (2018 DOI 10.1016/j.laa.2018.05.012), and Belardo et al., Unbalanced unicyclic and bicyclic graphs with extremal spectral radius (2021 DOI 10.21136/CMJ.2020.0403-19), Brunetti–Stanić, Unbalanced signed graphs with extremal spectral radius or index (2022 DOI 10.1007/s40314-022-01814-5) which optimize over graph classes of fixed order, not the arbitrary fixed cactus signing classification established here. Source [85] Zaslavsky, Negative (and positive) circles in signed graphs: A problem collection, arXiv:1701.07963v2 §8, discusses spectral sufficient conditions for signed circles, not this optimizer. Article https://www.sciencedirect.com/science/article/pii/S0012365X25005503 (Conde–Dratman–Grippo 2026) concerns maximal spectral radius in unbalanced signed bipartite graph classes, distinct. No exact overlap located in these ordinary searches. Prior gate is provisional; direct aiXiv previously returned HTTP403 in this session and no bypass attempted. Basic switching, Schur complements, path determinants and Sylvester criterion are classical, not new methods in isolation.

## 1. Definitions and exact theorem

All graphs here finite, undirected, loopless and simple. A signature assigns each edge a sign ±1; A is the resulting real symmetric adjacency matrix, index λ_max(A), radius ρ(A)=max(λ_max(A), λ_max(−A)). Switching by diagonal ±1 conjugation preserves the spectrum. On a cactus (every block an edge or a simple cycle), the product s_i of edge signs around each simple cycle specifies exactly the switching class. Indeed choose one removed edge per cycle to form a spanning tree, switch all its signs positive and the remaining edge in cycle i then has sign s_i. All choices of cycle signs are realizable.

Let G be a bouquet with k≥2 cycles of lengths ℓ_i≥3, all meeting exactly at a common hub v and otherwise vertex-disjoint. Allow arbitrary finite trees attached only at v, with each tree intersecting the rest of the graph at its root v. Let the distinct odd lengths be L_1<...<L_m, with multiplicities n_j. If all n_j even (including no odd cycles), all minimizing signatures are characterized by:
* every even cycle negative;
* for every odd length, equally many positive and negative cycles.

Otherwise let j_* be the first index with n_{j_*} odd. All minimizing signatures are exactly those with:
* every even cycle negative;
* all odd length classes j<j_* balanced;
* class j_* has imbalance d_{j_*}=±1 (one-sign majority by one);
* every longer odd cycle has the sign opposite that majority.

Here d_j denotes number positive minus number negative in length class j. In particular later classes of even multiplicity generally should NOT be balanced when a shorter odd class is unpaired: the shorter residual dominates all longer weights, so all longer weights optimally cancel it. The minimizer is unique up to permutations of equal-length cycles and global signature reversal, and switching. This statement means these operations act transitively on the minimizing signatures, not that no additional graph automorphisms exist.

The minimum radius is the unique solution of the scalar equation below, on the range ρ≥sqrt(deg(v))≥2 and strictly above the spectral radii of the attached branches. For k=1 the two cycle signs are isospectral up to global negation in the odd case, and the negative cycle uniquely minimizes up to switching in the even case, by the argument at the end.

## 2. Resolvent reduction and exact minimization

Write P_n(x)=det(xI−A(P_n)), where P_0=1, P_1=x and P_n=xP_{n−1}−P_{n−2}; the notation uses P_n both as polynomial and in A(P_n) for the n-vertex path. For x≥2, the path matrix xI−A(P_n) is positive definite (path eigenvalues 2 cos(jπ/(n+1)), j=1,...,n). Its inverse has endpoint diagonal entries P_{n−1}/P_n and opposite endpoint entry 1/P_n by the adjugate formula. Removing the hub gives the disjoint paths P_{ℓ_i−1} and attached tree components T_a, each tree joined to the hub by exactly one edge with other endpoint r_a. Let

B(x)=2Σ_i P_{ℓ_i−2}(x)/P_{ℓ_i−1}(x)+Σ_a [(xI−A(T_a))^{-1}]_{r_a,r_a},
w_i(x)=1/P_{ℓ_i−1}(x).

Switch so the interior path edges are positive and the two hub edges have signs 1,s_i. The tree signs switch to positive as well. For x≥2 above all attached tree radii, the block Schur complement at the hub gives

xI−A ⪰0 iff x≥B(x)+2Σ_i s_i w_i(x).

Apply exactly the same calculation to −A after switching: cycle signs become (−1)^{ℓ_i}s_i, while path and tree positive representatives and B,w unchanged. Therefore

ρ(A)≤x iff x≥F_s(x):=B(x)+2Σ_{ℓ_i even}s_i w_i(x)+2|Σ_{ℓ_i odd}s_i w_i(x)|. (1)

The domain of (1) contains every competing radius. Indeed ||A e_v||=sqrt(deg(v))≥2 and signed tree branches have their ordinary unsigned spectral radii by switching. The index of the full signed graph strictly exceeds each attached branch's radius: choose its positive Perron eigenvector supported on that component, after switching, and perturb with small signed hub coordinate so the Rayleigh quotient increases linearly while normalization changes only quadratically. The same applies even to a one-vertex branch. Every path component has radius <2.

For any fixed signing, the two expressions before taking the maximum in (1) are strictly decreasing continuous functions of x on this domain: each is b^T(xI−D)^{-1}b, with fixed real nonzero b and symmetric block D, derivative −||(xI−D)^{-1}b||²<0. Their maximum F_s is strictly decreasing. At x=ρ(A), at least one of xI−A and xI+A is singular and both are positive semidefinite. Since the removed-hub blocks are strictly positive, the singularity is exactly the hub Schur complement zero, giving x=F_s(x). Thus this equation has a unique solution in the relevant domain.

All w_i>0. Hence even signs must all be −1 to minimize F_s pointwise, independently of the odd signs. For odd lengths the weights form a superincreasing sequence in decreasing order of size even after accounting for all multiplicities. To see this, P_n>P_{n−1}>0 for x≥2 (induction from P_1=x, using the recurrence). For n≥2,

P_{n+2}=(x²−2)P_n−P_{n−2}>(x²−3)P_n.

If k≥3 then x²−3≥2k−3≥k. Thus for odd L'>L the weight w(L')<w(L)/k, by the ratio for a two-step increase and monotonicity thereafter. There are at most k−1 cycles of longer lengths, so

Σ_{j>i} n_j w(L_j) < w(L_i). (2)

For k=2, at most one cycle has longer length and P_n strict monotonicity gives the same inequality directly. Empty tails satisfy (2) trivially.

Now minimize |Σ_j d_j w(L_j)| over d_j∈{−n_j,−n_j+2,...,n_j}. If the first group has even multiplicity, d_1=0 is feasible and any nonzero d_1 has absolute value ≥2. By (2), any such nonzero d_1 yields residual magnitude >w(L_1), larger than the residual with d_1=0, which is <w(L_1). Repeat through all initial even groups; the argument applies recursively after fixing earlier groups to zero. If all multiplicities are even, exact zero is possible and unique in imbalance coordinates. Otherwise at j_* the absolute value of d_{j_*} is an odd positive integer. By (2) the sign of the total residual is the sign of d_{j_*}; conditional on that sign, all longer cycles optimally have the opposite sign and this is necessary for equality because all weights are strictly positive. Minimizing the remaining magnitude therefore also forces |d_{j_*}|=1. These are exactly the displayed sign rules. All comparisons strict for any violation and independent of x. The optimal sign patterns give exactly the same F_s(x) for every x in the domain.

For rigor at the actual radius, let s_* satisfy the rule and x_*=ρ(A_*). A non-rule s has F_s(x_*)>F_{s_*}(x_*)=x_*. By (1), ρ(A_s)>x_*. All rule signings give F_s(x_*)=x_*, hence the same radius by the equivalence and the Schur singularity. This proves every assertion including strict characterization, without an assumption that λ_max rather than its negative is the controlling extremum.

In the single-cycle case, odd cycle signs exchange under reversal and so have the same radius. In the even case, all signs positive up to switching give unsigned irreducible A_G; a negative cycle gives strictly lower radius, as follows from |(A z)_i|≤(A_G |z|)_i and the positive Perron vector. If equality in radius held, an eigenvector z at extremal absolute eigenvalue would have |z| proportional to the strictly positive Perron vector of A_G (multiply the componentwise inequality by positive Perron eigenvector and sum). Then each signed edge would obey σ_ij=sign(λ)sign(z_i)sign(z_j) by equality in triangle inequalities. Around an even cycle the product would necessarily +1, contradiction. Trees attached at v cause no change in the reasoning.

For odd cycles paired by equal lengths at a common root with no trees, all imbalances vanish. In the determinant identity obtained by Schur elimination, the term 2Σ s_i/P_{ℓ_i−1}=0, and the remaining determinant is exactly the matching polynomial: matchings either avoid all hub edges, or include exactly one hub edge, corresponding to the xΠP or −2ΣP_{ℓ_i−2}Π_{j≠i}P branches. Thus this gives the precise common-root setting behind the source's preceding matching-polynomial motivation, in addition to proving optimality.

## 3. General cactus monotonicity

We prove the following replacement principle. Fix any signed cactus and change the sign of any subset of its positive cycles to negative, holding all other cycle signs fixed. Then the largest eigenvalue cannot increase. For changes involving even cycles only, the spectral radius cannot increase either. This gives a minimum-index signing for every cactus, and minimum absolute radius for every bipartite cactus, but does not characterize all general cactus minimizers.

It suffices to work with a connected component. Root the block-cut tree at any vertex r; equivalently recursively orient each edge or cycle block away from the unique closest vertex v to r. For each child block B of v, its remaining nodes W are either the single opposite edge endpoint or the path of internal cycle vertices. Every descendant attachment to W meets it at a single vertex and has no cross edge to another attachment. Fix x strictly bigger than the original largest eigenvalue. Then xI−A is positive definite, as are all principal submatrices and their Schur complements.

Eliminate each child block and its descendants toward the root, using Schur elimination of the descendants first. A child block contributes a scalar nonnegative self-energy to its parent vertex, namely b^T D^{-1}b, where D is the positive definite reduced matrix on W and b consists of the signed edges from the parent to W (one edge for a bridge, two for a cycle). Eliminating the block subtracts this scalar from the parent's diagonal. We inductively show that after the proposed cycle-sign changes, every reduced D stays positive definite and every such self-energy weakly decreases. At an edge block the reduced D is a positive scalar, and reducing all descendant self-energies increases that scalar and decreases its reciprocal. For a cycle block, switch so every edge of its internal path is positive, and switch the first hub edge positive; the signs are then b=e_1+s e_m, where m=ℓ−1≥2 and s is the signed cycle product. Descendant self-energies are switching-invariant scalars. The new reduced D' has the same path off-diagonal −1 entries as old D, and diagonals weakly greater by the inductive hypothesis. Thus D'⪰D≻0, and consequently D'^{-1}⪯D^{-1} by the elementary positive definite inverse order. If the cycle sign unchanged, this proves the desired self-energy comparison directly. If it changes + to −, let b_+=e_1+e_m, b_−=e_1−e_m. Then

b_−^T D'^{-1} b_− ≤ b_−^T D^{-1} b_− < b_+^T D^{-1} b_+.

The strict middle inequality follows since [D^{-1}]_{1,m}=1/det D>0 by the endpoint adjugate formula for tridiagonal matrices with offdiagonal −1, even if the diagonal entries are arbitrary. All descendant matrix eliminations are legitimate by induction. At the root after eliminating every branch, the remaining diagonal x−Σ self-energies weakly increases and was positive. Thus every pivot block and final scalar are positive definite and xI−A_new is positive definite by reverse Schur implication. Taking x↓λ_max(A_old) proves index monotonicity. The argument is simultaneous for all changes, requires no equal lengths and permits arbitrary trees in arbitrary positions.

Under global edge sign reversal, even cycle signs stay the same, odd signs reverse. Thus if only even cycles are flipped from positive to negative, the very same operation for the reversed adjacency shows also λ_max(−A_new)≤λ_max(−A_old). Taking max proves radius monotonicity. In a bipartite cactus, every cycle is even, hence all-negative cycle signs minimize radius; in any cactus, taking all cycles negative minimizes index. Note that "all cycles negative" is NOT the same as "all edges negative"; the latter leaves even cycles positive. No assertion of strictness in general: a local self-energy decrease may fail to transfer through a later bridge/path block if the relevant inverse-vector coordinate is zero, and an extremal eigenmode need not reach the root.

This supplies an explicit optimal signing in time linear in the size of any cactus for the index objective and any bipartite cactus for the radius objective (DFS spanning tree and one negative non-tree edge per cycle). For mixed odd/even cactus, we may restrict search to all even cycles negative, but cannot claim an analogous universal optimal odd-cycle sign pattern. The next section shows why.

## 4. Exact connected four-triangle counterexample to topology-free reading of paired-cycle optimality

Take vertices 0,1,2,3,4 and a_0,a_1,a_2,a_3. For i=0,1,2,3 put one triangle on {i,i+1,a_i}, and no other edges. This is a connected cactus consisting entirely of four triangles; consecutive triangles share one vertex, and the shared vertices are distinct. For each triangle use edge signs +1 on (i,i+1) and (i,a_i), and sign s_i on (i+1,a_i). Compare s=(+,+,−,−) and t=(+,−,+,−). Each has two pairs of equal-length odd cycles of opposite signs.

Set x=13/5. For ε=±1, the matrix xI−ε A has apex diagonal block xI_4≻0. Eliminating the apices subtracts 1/x from each incident base diagonal and changes each adjacent base offdiagonal to −ε−s_i/x. Multiplying the 5×5 remaining symmetric tridiagonal matrix by 65 gives diagonal (144,119,119,119,144), with offdiagonal squares (65+25 ε s_i)². Its leading principal determinants D_j are computed exactly by D_0=1,D_1=144 and

D_{j+1}=a_{j+1}D_j−(65+25ε s_{j−1})²D_{j−1},   j=1,...,4,

where a_2=a_3=a_4=119,a_5=144.

For s=(+,+,−,−), ε=+1, the successive values D_1,...,D_5 are

144, 9036, −91116, −25300404, −3497472576.

A negative principal determinant proves that xI−A_s is not positive semidefinite. Consequently λ_max(A_s)>13/5 and ρ(A_s)>13/5.

For t=(+,−,+,−), the leading principal determinants are

ε=+1: 144, 9036, 844884, 27349596, 2586527424;
ε=−1: 144, 15536, 682384, 56346096, 2586527424.

All are strictly positive. Sylvester's criterion and the Schur equivalence imply both xI±A_t positive definite; hence ρ(A_t)<13/5. This proves that paired opposite signs of equal-length cycles alone do not characterize the minimum spectral-radius signing. In fact both signatures have the paired property, but their radii differ strictly. The verification is entirely rational and needs no approximate eigenvalues. The source's broad wording, if intended for arbitrary arrangements even of these simple cycles, therefore has a negative answer. The common-root setting instead has the complete positive classification of §1. This is a source-scope correction and a fixed-graph optimizer theorem, not resolution of general Problem 3.18.

## 5. Minimal standalone checker for §4

The exact integer determinant certificate can be replayed with the following JavaScript (BigInt throughout).

    function leading(signs, epsilon) {
      const out = [1n,144n];
      for (let j=1;j<=4;j++) {
        const a = j===4 ? 144n : 119n;
        const b = 65n+25n*BigInt(epsilon*signs[j-1]);
        out.push(a*out[j]-b*b*out[j-1]);
      }
      return out;
    }
    const bad=leading([1,1,-1,-1],1);
    const good=[1,-1].map(e=>leading([1,-1,1,-1],e));
    if (!(bad[3] === -91116n &&
          good.every(row=>row.every(d=>d>0n)) &&
          good.every(row=>row[5]===2586527424n)))
      throw Error("certificate failure");

No computation is needed for the general proof.

## 6. Remaining open directions

The general mixed odd cactus minimum spectral radius, the general Problem 3.18, and the source's unrelated general signing bounds are not solved here. The exact bouquet optimum arises from the interaction of signed cancellations with strictly lexicographically dominant path-resolvent weights, not from a universal rule that a balanced count of positive and negative cycles minimizes spectral radius. Independent source and proof audits required before publication.
