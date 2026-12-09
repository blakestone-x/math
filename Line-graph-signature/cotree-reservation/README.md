# Portable zero-excess packing and optional cotree ports

Let K be a simple connected bridgeless cubic graph of girth at least six, with O ordinary vertices and R distinct links subdivided once. The represented rank r=1+O/2+R is even. A zero-excess maximum matching M exposes only its t ordinary vertices S, which are independent in K. The ordinary residual J=K−S has n=O−t vertices and m=3O/2−3t links; the target r/2−1 allows loss of (O/2+1−t)/2 pairs. An ordinary feedback set projects to a deletion of at most one pair per ordinary, or one for both ends of an ordinary–ordinary dimer. The retained endpoints lie in a subdivision of the ordinary forest, with possible pendant or isolated units. This note gives sufficient bands and structural lemmas, not full coverage of zero-excess rows.

## Optimal local caps

For connected G, let ξ(G) be the minimum number of odd cotree components. By [Nebeský's formula](https://dml.cz/handle/10338.dmlcz/101776) componentwise, put F=max_X(k+p−|X|) on J, where k counts components of J−X and p its odd-rank components. Total cotree deficiency is F−c(J) and total cycle rank is m−n+c(J). [Kotzig's cotree pairing](https://arxiv.org/pdf/2309.11606#page=11) gives ordinary feedback cost at most (m−n+F)/2. In particular F≡m−n≡t+1 modulo two, and F≤t+1 suffices.

**Every component P of any maximizing J−X is upper-embeddable:** ξ(P)=rank(P) mod 2. Further deleting an optimal local cut in P would change the global score by ξ(P)−(rank(P) mod 2), which cannot be positive. Thus an untouched part always has cost at most ceil(rank(P)/2), even if its independent numerical order/rank cap was higher. This does not prove an optimal cap for the residual after removing a deep dimer.

## Rank-independent packing inequalities

In this section take an inclusion-minimal maximizing X. Each part is induced (restoring an internal cut never lowers F), with no erased edge touching an even part and no two parallel erased links between odd parts. Indeed merging adjacent parts along all l mutual links changes F by l−1 plus the change in odd count, nonnegative if one is even or if both are odd and l≥2. Even parts are therefore unsplit J-components. There is no singleton component: its three exposed neighbors would include at most one marked link because all units are matched; moving its mate to that exposed neighbor permits the newly exposed vertex to augment along another exposed link.

For part i write o_i,b_i for ordinary order and K-boundary, and r_i=1+(o_i−b_i)/2. Then B=Σ_i(2+2[r_i odd]−b_i)=2F−3t. Each part satisfies
`o_i ≥ 5(1+[r_i odd]) + 2(2+2[r_i odd]−b_i).`
For odd parts the right side is 18−2b_i. At cuts 2,3,4,5 use cyclic minima 14,13,12,11; the cut-three odd case even has minimum 15 by parity. Cut ≥6 uses o_i≥6. Even cyclic parts trivially satisfy it, and for a tree the right side is 5−2o_i, fitting o_i≥2. For a short proof of the cyclic minima, girth six makes edge-rooted neighborhoods out to distance two distinct; their average order is at least 14−10b/e. A defect a=3−d vertex contributes loss 3a at its d incident roots and at most a at 2d other roots, for total at most 5ad≤10a. Substitute e=(3o−b)/2.

Summing gives n≥5(k+p)+2B=9F+5|X|−6t. The compressed forest has k−c(J) edges, so F≤p+c(J) and |X|≥F−2c(J). An obstruction F≥t+3 therefore forces
`O ≥ 4t+27+5 max(0,t+3−2c(J)).`
In particular **O≤4t+26 suffices**, and **O≤9t+31 suffices when J is connected**. Also B≤2⌊(O−t)/14⌋ gives a small-deficiency sufficient test whenever this is below 6−t.

For a complementary sparse band assume the matching contraction is simple and triangle-free (decorated girth at least seven suffices). It has h=(O+R−t)/2 vertices, m_Q=3O/2+R−3t−h links, and c=c(J) components. An induced quotient forest lifts. The [Shi–Xu bound](https://onlinelibrary.wiley.com/doi/10.1002/jgt.22104) summed componentwise gives at least ceil(5(O+3R/2+t/2−c)/19) pairs, so
`O−8R+10t−20c+114>0`
suffices by integer rounding. For t≥1 one may use c≤3t/2; use c=1 at t=0. This requires the triangle-free quotient premise, not just ordinary girth six.

## A different optimal partition gives cheap ports

Now maximize F, then p, then k. Do not assume this cut is inclusion-minimal: an odd part may keep an internal erased edge. Represent every erased link in the compression, with such internal links treated as loops; local graphs are the components of J−X omitting them.

Every local graph P is bridgeless or a singleton. Cutting a bridge splits its rank as a sum. If it splits an even part into two odd parts it raises F, impossible. Otherwise it preserves F and p while raising k. Thus an endpoint v of any erased edge (crossing or loop) at an odd local part P has internal degree exactly two. A nontrivial bridgeless subcubic graph has no cut vertex, so P−v is connected.

**Cheap-port lemma.** One such port v in each odd P can be prescribed without spending above ceil(rank(P)/2). Indeed ξ′=ξ(P−v) is even. Refining P into a maximizing partition of P−v and singleton v, cutting the two incidences at v, changes F by ξ′−2. Thus ξ′≤2. If equal to two, this refinement preserves F while increasing p: the local optimum on connected P−v has score three, hence at least two odd components (its k−|X|≤1). This contradicts the first tie-break. Therefore ξ′=0, and v plus (rank(P)−1)/2 further vertices suffice. This does not assert arbitrary cheap port choice in an odd upper-embeddable part of an arbitrary partition.

## Compression decomposition and reserved slots

Let H be the multigraph compression including erased loops. For a vertex set A with connected induced H[A], merge its k_A parts, restoring its x_A erased edges, including loops. If p(A) counts odd parts in A and ε is the new rank parity, this changes F by 1+ε−k_A−p(A)+x_A. Maximality implies
`μ(H[A])=x_A−k_A+1 ≤ p(A)`.
Thus H can be split into a forest and extra links each injectively assigned to one of its incident odd parts. Indeed for every edge subset Y, sum this inequality over its connected components to obtain |Y|≤r_graphic(Y)+|N_odd(Y)|, where N_odd(Y) denotes the odd endpoint slots. For any edge set Z, the Hall matching rank of its incident-slot transversal matroid is min_{Y⊆Z}(|Z\Y|+|N_odd(Y)|). Monotonicity of graphic rank then gives |Z|≤r_graphic(Z)+r_trans(Z); [matroid union](https://arxiv.org/abs/1007.0316), Theorem 8, yields the decomposition. Loops must be assigned, not kept. At each assigned odd part prescribe the corresponding port, and use untouched caps elsewhere. Then the remaining local forests glue along the compressed forest, without paying beyond Σ ceil(rank(P)/2)=(m−n+F)/2.

More generally a set T of odd parts is simultaneously reservable (unassigned) **if and only if** every connected induced H[A] satisfies
`μ(H[A]) ≤ p(A)−|T∩A|`.
Necessity counts forest edges and allowed assignments inside A; sufficiency applies the same proof removing the T slots. A single odd slot P is thus free exactly when it belongs to no *tight* connected induced set A with μ(H[A])=p(A). The merged tight set has even rank and deficiency zero (its inherited local partition already has score one; replacing it by a better local partition would improve global F). A loopless odd part of compression degree at most one is free: removing it from a connected tight set would keep cycle rank and reduce p. For a loopless odd part P of compression degree two, a tight set contains P exactly if a connected tight set avoiding P contains both its neighbors (one neighbor if links are parallel). The two links must both occur; deleting P cannot separate the tight set, for that would keep total cycle rank while lowering total p. In the nonseparating case deletion reduces μ and p by one, and adding P reverses it. Thus a compression bridge incident to such a P guarantees a free slot. If the compression is simple, all parts odd, and maximum degree three, no tight set exists: μ≤k_A/2+1<k_A for k_A≥3, and the smaller cases are immediate.

**Remaining gap.** Free gluing recovers but does not improve the ordinary cotree budget. For F>t+1, one needs (F−t−1)/2 proved pair savings. This can come from deep-dimer parts that satisfy simultaneous slack and whose dimer-deleted residuals have sufficiently small feedback cost. Alternatively one needs a joint dimer-plus-port local repair. Not every arbitrary-order deep dimer is proved to save one, and not every odd slot can necessarily be reserved. Do not mix the simple compression assumptions of the inclusion-minimal partition with the cheap-port guarantees of the max-p/max-k one.

## Rank of the reservable deep-slot sets

The simultaneous slack test also gives an exact rank formula and a greedy choice of reservations. For connected A put δ(A)=p(A)−μ(H[A])≥0. If connected A,B intersect and the connected components of H[A∩B] are I_j, induced-edge supermodularity gives
`δ(A)+δ(B) ≥ δ(A∪B)+Σ_j δ(I_j)+(number of I_j−1)`.
This follows by using f(A)=|A|+p(A)−e(H[A]); f is submodular and δ=f−1 on connected sets. For a feasible reservation T, call a connected set saturated if |T∩A|=δ(A). If two saturated sets intersect, add their equalities and partition the intersection into the I_j. Feasibility together with the displayed inequality forces a connected intersection and a saturated union (also saturated intersection). Thus maximal saturated connected sets are pairwise disjoint.

Let D be the candidate odd slots with already proved deep savings. Grow T⊆D by greedily adding slots while feasible. At maximality every unselected member of D lies in a saturated connected set, hence in one of its inclusion-maximal saturated sets A_j. Therefore
`|T|=|D\(∪ A_j)|+Σ_j δ(A_j)`.
The right side is an upper bound for any feasible reservation and any pairwise disjoint connected collection A_j, simply by counting inside and outside the collection. So every greedily maximal T is maximum, and the expression minimized over disjoint connected collections is the rank on D. Equivalently the simultaneous reservations form a matroid on the odd slots. This makes the remaining slack question precise; it does not certify that a deep dimer in any given slot is locally cheap.

A concrete reason the cheap-port tie-break is needed: take two disjoint hexagons, join one pair of their vertices by a direct link, and join a second pair via a new degree-two vertex v, with the two attachment vertices separated by distance two on each hexagon. The resulting bridgeless girth-six subcubic graph has rank three on thirteen vertices, hence ξ=1 (an inclusion-minimal maximizing partition cannot fit three odd parts). Prescribing v is not free in this arbitrary odd upper-embeddable graph: after deleting it, two vertex-disjoint hexagons remain, requiring two further deletions, for cost three rather than two.

## Global positive-complete class theorem (arbitrary order)

Use the max-F/max-p/max-k partition from the cheap-port lemma. We need only consider an obstruction \(F>t+1\); in that event every part is a proper ordinary shore, even at \(t=0\). For each part P_i let ℓ_i be the number of erased links internal to its vertex set (compression loops), b_i its ordinary K-cut, and p_i=1 for odd local rank and 0 otherwise. Use the **adjusted score**
`B_i=2+2p_i−b_i−2ℓ_i`.
Then Σ_i(b_i+2ℓ_i)=3t+2|X| (crossing cut links are counted twice, as are the explicitly added loops), so B=Σ_i B_i=2F−3t. For any connected induced compression subset A, the identity
`B(A)=2δ(A)+2−δ_K(∪_{i∈A}V(P_i))`
is exact: Σ_{i∈A}(b_i+2ℓ_i) is twice the number of its internal compressed edges, including all its loops, plus the actual K-cut of the ordinary union (links to S included). A positive B_i is necessarily an odd part of ordinary cut two or three and has no loop, since every proper ordinary cut has size at least two. Thus such a part is induced and (B_i≤2).

**Theorem.** Suppose every positive-score part of this partition has a proved one-pair deep-dimer saving without any prescribed compression port. If t≤5, the target r/2−1 follows at arbitrary O. More generally it follows whenever an obstruction has
`F ≥ 2t−1−(t mod 2)`;
the case t=0 works without that comparison.

**Proof.** Let D be any set of candidate parts including every positive one. For every disjoint connected collection A_j in the reservation rank formula, B outside their union is at most 2|D outside the union|. If t>0, every ordinary union A_j is a proper nonempty shore so its K-cut is at least two, and B(A_j)≤2δ(A_j) by the identity. Thus rank(D)≥ceil(B/2)=F−floor(3t/2). Need only (F−t−1)/2 reservations to close, so the stated comparison suffices. If F≤t+1 there was no obstruction; otherwise F≥t+3 by parity, which gives the comparison for all t≤5. At t=0 all proper unions have the same bound, and a collection containing the whole host is just that single set with B=2δ+2. Hence rank(D)≥F−1≥(F−1)/2. Select the indicated number of reserved eligible parts, use their deep savings, and glue using the cheap-port theorem in all assigned parts.

Concrete supported types after excluding marked-adjacency transfer are fully retained size-14/18/22 odd two-shores and size-15 odd three-shores by the [rank-58 whole-shore repairs](https://github.com/blakestone-x/math/blob/81cdfaefd49802844e20598196cab062d378aae4/Line-graph-signature/rank58-o56-o58/README.md), and size-19 three-shores and size-26 two-shores by the [rank-64 direct repairs](https://github.com/blakestone-x/math/blob/5d3dfc302bb5defb602cabcb722f50587eb22538/Line-graph-signature/rank64-o64-o66/README.md#two-more-direct-deep-dimer-savings). The [size-23 three-shore replacement argument](https://github.com/blakestone-x/math/blob/10bcf0c70ad2a2369dd76e13ea49c6895088e772/Line-graph-signature/rank66-o68-o70-split/deep-23-three-shore.md) works with at least five internal OO dimers (one initial dimer and at most three touching the adverse fixed ring, leaving an alternate). In the constructive induction, the marked-adjacency transfer either already attains the target or allows use of the isolated-mark availability hypotheses for these shore types. The theorem is not a claim that all positive shores have those sizes, or that arbitrary odd parts admit savings.

**Pseudoforest variant.** If the compression has at most one cycle per component (allow loops and digons), then for any set D of proved saving slots the exact reservation rank is |D|−u, where u counts unicyclic compression components whose cycle has no odd slot outside D. A tree requires no assignment. A unicycle needs exactly one assigned edge of its cycle, and the merge bound on the cycle vertex set ensures an odd endpoint exists there. Prefer an odd slot outside D if there is one; otherwise exactly one candidate on this cycle must be used. The components are disjoint, so these choices are simultaneous. Hence |D|−u≥(F−t−1)/2 closes this arbitrary-order class without trading any extra pair for compressed gluing.


## A finite sanity check, not a premise of the proof

`python verify.py | diff -u replay.txt -` compares the reservation test against an independent direct enumeration of forest-plus-injective-port decompositions, and compares the resulting feasible-set rank with the disjoint-set formula. It tests all multigraphs on one, two, or three labeled vertices with at most two copies of each possible edge, including loops, and every odd-slot mask satisfying the merge inequalities. The statements above are proved for arbitrary order, not inferred from this check.
