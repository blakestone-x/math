# Rank 34, ordinary order 34: complete high-girth closure

Let K be simple connected bridgeless cubic on34 ordinary vertices of girth at least six. Subdivide sixteen distinct seed links, giving U of order50,size67 and decorated girth at least seven. The rank-drop-two hexagon transfer handles a shorter unmarked ring. We prove sixteen acyclic matching edges. Maximum deficiency d∈{0,2,4} by parity and the usual Tutte–Berge count; h=(50−d)/2. Use the quotient Q, t-maximizing maximum matching, reached-unit rematching, clean reductions, edge thresholds, and cut lower bounds from [the common high-order argument](README.md). In particular Q has (h,67−h−2d−t), its componentwise Shi–Xu numerator is 5(h+t+33−c), and we need >285. When we need two clean reductions in the reached excess-two case, use the proven four-branch kernel construction in [the rank 28 proof](../rank28-o22-proof/README.md). Its sole connectivity-splitting case is the three-loop star kernel, impossible here since three ordinary loop routes have length≥6 each and the three connecting routes cost≥3 more E links, exceeding R16. Thus two clean suppressions preserve connectivity and components, with mutual distance≥3 as required.

## Shore arithmetic and three local improvements

If there are no erased unit links between retained ordinary vertices, an ordinary component of order o and boundary δ with s retained units yields n=(o+s)/2, m_Q=(2o+s−δ)/2, where s≤o and s≡o mod2. Each retained internal subdivision or pendant matched unit at a deleted ordinary endpoint adds one edge before contraction. Write a=4n−m_Q−1=o+(3s+δ)/2−1 for the factor in Shi–Xu 5a/19. A clean suppression lowers a by three before restoration.

For a local (7,12) quotient, the closed star of a degree-four vertex is a forest on five (triangle-free; improves ceiling four). For (9,16), choose the four independent neighbors I of a degree-four vertex. If the complement has an edge pq, I∪{p,q} is a forest because no I vertex can meet both p,q (triangle-free). Otherwise the complement is independent of size five and one more vertex yields a forest. This gives six, improving ceiling five, also after a clean suppression that preserved triangle-freeness and max degree≤4. For (8,12) with a subcubic literal expansion of decorated girth at least seven, use the previous literal matched-endpoint lemma in the [rank 30 two-shore argument](../rank30-o28-two-shore/README.md), giving six instead of five. Its only finite ingredient is the already frozen local Wagner check, and replacing the matching within a component of the selected endpoint expansion creates no cross connections.

## Perfect matching

Here Q=(25,42), nine degree-four OO and sixteen degree-three OU pairs.

### An OU vertex has two OO neighbors

Let y be such an OU and f,z two OO neighbors; f,z are nonadjacent. Delete f,z and then leaf y, giving H=(22,33). The five deleted ordinary vertices in K consist of two disjoint adjacent OO pairs plus the ordinary vertex of y, whose ordinary seed links to both pairs are present (a marked one uses y's unit). Thus they induce four edges; no additional seed link between f,z could be marked because its unit would have no matching partner, and unmarked would make f,z neighbors. The retained ordinary cut is seven over 29 vertices. Only y's unit has been deleted, on a link incident to its deleted ordinary partner, so the shore arithmetic is exact.

For c1 the bound is 270/19>14. For c2 with a tree it is at least (265+4)/19>14. For c3, boundaries are (2,2,3), and the order≥14 two-shore bound gives two 14-order shores and a singleton. Its quotient is one OU pair (a=3), since the single ordinary vertex still has a partner. The other a-values sum49, have form 14+3s/2 with even s, and cannot meet any positive critical value {11,15,19,30,34,38} for ceiling sum thirteen. Thus they give at least fourteen and the singleton one more. No c≥4 is possible by boundary seven.

For c2 both cyclic, ordinary boundary pairs (2,5),(3,4) and order29 with s total15 give a total53. Ceiling sum fourteen can fail to give fifteen only at factors (15,38) or (19,34), up to order. Complete failure rows, listing (o,δ,s;a):
  ((16,2,2;19),(13,5,13;34));
  ((16,2,12;34),(13,5,3;19));
  ((13,3,1;15),(16,4,14;38));
  ((15,3,15;38),(14,4,0;15));
  ((17,3,11;34),(12,4,4;19)).
These follow by testing even 2-shore orders 14,16,18 or odd 3-shore orders 13,15,17 with complementary shore order and unit parity. Each low side is (7,12), (9,16), or literal (8,12) with four or five OO; the local improvement gives at least fifteen. Restore y for sixteen. The restored pair has only one edge to the retained literal expansion, so this restoration works even after the local replacement matching.

### Every OU vertex has at most one OO neighbor

Connectedness yields an edge p−y with p OO and y OU. Delete p. The vertex y now has two OU neighbors, hence is clean. If Q−p is connected, suppress y, obtaining (23,37); Shi–Xu 270/19>14 and restoration suffice. Otherwise the deletion of the two adjacent ordinaires of p leaves cut four, so the two ordinary shores are cyclic of cut2 each and sizes (14,18) or (16,16). The original shore a-values are o_i+3s_i/2, with s1+s2=16 even by shores. Suppressing y changes one to a_i−3. Their sum becomes53; the only ceiling failures (sum fourteen) are the (19,34) pair in 16+16, with unit splits (2,14), suppress in the high side, or (4,12), suppress in the low side, and swaps. In either situation the resulting a19 component is (9,16), so the strict small witness above gives fifteen before restoring y. This completes d0.

## Deficiency two

Here h=24. At t0 use the two-clean reached rematching, connected Q, and boost base280 to288. At t1 use one clean on connected base285. At t2 no erased units occur, and the two exposed ordinaires are independent in K (an unmarked mutual link violates exposure independence, and a marked mutual link would have its own unit exposed adjacent to both). Thus exact boundary six after their deletion; at most two components, since three two-shores need 42 ordinary vertices, but only32 remain. For c1 target passes directly; c2 with a tree improves base285. Otherwise cyclic shore pairs have boundaries (2,4) or (3,3), order32 and s total16. Then a sum57, total potential exactly15, so ceiling failure requires both potentials integer, factors (19,38). The failure rows (up to symmetry) are:
  ((16,2,2;19),(16,4,14;38));
  ((20,2,12;38),(12,4,4;19));
  ((15,3,15;38),(17,3,1;19)).
The a19 side is (9,16) or literal (8,12) with four OO, again improved by one for sixteen.

## Deficiency four: t≥2

Here h=23. At t2 two clean suppressions as above suffice for c≤2 (two-deletion cut budget six; three two-shores need42>32), since base at least280 gains eight. At t3 c≤3 (four components would need three two-shores); c3 has a tree by the ordinary three-cyclic cut budget nine requiring ≥39 ordinary vertices if all three cyclic. At c1 base passes; c2 one clean improves 285; c3 one clean and a tree improve 280 by at least eight. At t4 there are no erased units. c≤4 (five comps need three two-shores by cut budget12); three cyclic components under cut budget12 would need ≥32 ordinary vertices by the companion estimate, while only30 are retained. Thus c3 has a tree improving 285 and c4 has two trees improving 280, while c≤2 passes directly.

## Deficiency four: dense reached shores at t≤1

E reached on A has excess 4−t, with v=|A|≤12/13. Each positive-excess component needs ≥8 ordinaires, so E is connected; girth-six density forces v≥11. Let k count extra K-links inside A and δ=3v−2(|E|+k). Use v−1 inside tree matches, rooting at an endpoint of the extra link when k1; for k2 use two roots covering the links and a rooted spanning forest giving v−2. For exterior ordinary edge count m_out=(3(34−v)−δ)/2, deleting b distinct owners P leaves an induced exterior N with exactly m_out−3b+δ+|E(K[P])| edges. The full-host ≥13 lemma supplies four, and a proper induced exterior with ≥21 supplies five by one edge selection/pruning step losing at most8 (then ≥13). Similarly ≥29 supplies six by two such steps. The pruning selects an edge at a positive-degree vertex of degree≤2, deletes its endpoints and prunes up to two outside neighbors to retain at most one attachment; since K connected no proper induced component is cubic. Each ordinary exterior matching transfers through actual subdivisions by replacing a matched subdivided link with one endpoint matched to its unit, dropping the other; this adds only a leaf.

When k0 and a unique exterior owner p is available, root inside a at its opposite endpoint and add the cut edge a−p, or a−unit if marked, omitting p in the latter case. Omit the other owners, pruning one of p's at most two N-neighbors at cost≤2 if needed; then the only selected exterior owner has at most one outside attachment, and no cycle is introduced.

* t0: v11 impossible by cut≤3 on too small shore. v12,e16,δ4,k0, m_out31, deleting ports leaves ≥23 for five and eleven inside.
* t1,v11: δ5,k0,m_out32. If b≤2 delete owners leaving ≥31 (six exterior, ten inside). If b3 or4 choose a unique cross owner, purge at most two N edges and still have ≥23 for five exterior, one cross, ten inside. If b5 all are unique, and a P-edge allows cross at its endpoint without pruning so ≥23 remain. For b5 with P independent, N18,m22; if a vertex of N-degree≤1 exists it has a P-neighbor (ordinary cubicity), choose that as cross owner and prune the low vertex, retaining ≥21 for five. Otherwise N min-degree≥2, choose any cross owner and prune one of its N-neighbors, which has degree exactly two in N (a seed adjacency to P removes at least one cubic incidence). This leaves 17 active vertices and exactly twenty edges. If there is a leaf, or an adjacent degree-two pair, select that edge and prune to lose≤5, retaining ≥15 for four more. If there is no leaf, n3=6 and n2=11 force an adjacent degree-two pair by 2n2>3n3. Thus again five exterior, one cross, ten inside.
* t1,v12: δ4,k1 gives m_out31, deletion leaves≥23, enough for five exterior and eleven inside. For δ6,k0, m_out30, b≤5 leaves≥21 for five exterior, and b6 unique cross leaves≥16 after pruning, enough for four exterior and one cross, plus eleven inside.
* t1,v13: δ7/5/3 at k0/1/2, m_out28/29/30. Owner removal leaves ≥14/19/24. Use respectively four/four/five exterior with twelve/twelve/eleven inside; in k2 cover both extra links with the two omitted roots.

This proves the full high-girth O34 row without any new graph enumeration. [This arithmetic script](verify-shore-tables.js) reproduces the three two-shore tables (with both orientations for symmetric rows).

