# Exact first and second nonsolvable Chermak–Delgado defects: 57 and 74

> **[Consolidated paper](../../Group-Theory/Chermak-Delgado-Small-Deficits-20261231/README.md)** · This earlier version is retained for reference. The [updated audit](../../Group-Theory/Chermak-Delgado-Small-Deficits-20261231/audit.md) credits Zarrin for the solvability implication and explains the extended classification.

Independently internally audited theorem, using the cited published classification. Direct prior-derived answer to a named question, with stronger gap/equality classification. No external priority or first-discovery claim.

## 1. Source and precise scope

David Burrell, William Cocke, Ryan McCulloch, *On Groups with Few Subgroups not in the Chermak–Delgado Lattice*, Arnold Mathematical Journal 2023, DOI https://doi.org/10.1007/s40598-023-00237-2. Direct published PDF https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf, §6 p.14 (PDF page index 13), Question 4 asks for the maximum m such that δ_CD(G)<m forces solvability. Here δ_CD(G)=|L(G)\CD(G)|, counting actual subgroups, not conjugacy classes. The paper proves smaller nonnilpotent thresholds and explicitly recalls subnormality of every CD member in §2. No claim on unrelated Question 1,3,5 or literal Question 2.

Essential direct prior: Angsuman Das and Arnab Mandal, *Solvability of a group based on its number of subgroups*, arXiv:2403.01262v1 https://arxiv.org/html/2403.01262v1 §2 Theorems 2.1–2.4, published Communications in Algebra 54(4), 2026 DOI https://doi.org/10.1080/00927872.2025.2557374. These establish that a nonsolvable finite group with fewer than 77 subgroups must have either 59 and be A5 or 76 and be SL(2,5). We use them as black-box published prior (preprint exact theorem text directly checked), including their classification inputs; not a new total-subgroup-count theorem. In particular nonabelian simple groups other than A5 have at least 77 subgroups. Also credit Brewster–Wilcox arXiv:1202.2385 on CD member subnormality, Cocke *Subnormality and the Chermak–Delgado lattice* J Algebra Appl 19(8), 2050141 (2020), and classical Sylow and Schur–Zassenhaus.

Current exact GitHub repository searches 00237-2, Chermak-Delgado, Burrell-Cocke-McCulloch returned no matching files; conventional exact source/Question4/57/74 and specialist-index queries (Diderot, WRS, Hexagon, AI Proof Watch, trureturing) found source, Das–Mandal and subsequent group-count literature, but no matching exact CD-defect gap theorem. Later Liu–Song 2025 doi10.3934/era.2025256 classify defect≤6; Liu–Qu–An 2026 p-group range and Lu et al. 2026 conjugacy-class-count invariant distinct. Direct complete specialty registry visibility not established; finite screening only.

## 2. Main theorem

For every finite nonsolvable group G:
(1) δ_CD(G)≥57, with equality if and only if G≅A5.
(2) If G is not A5, then δ_CD(G)≥74, with equality if and only if G≅SL(2,5).
Thus the answer to Burrell–Cocke–McCulloch Question4 is exactly m=57, and no nonsolvable group has defect in the complete interval 58 through 73. The second sharp threshold and its unique extremizer are stronger than the source's request. Proof is a prior-derived transfer of the Das–Mandal size classification plus extra subgroup constructions; no first priority assertion.

## 3. Composition section witness principle

Every CD(G) member is subnormal in G, as recalled by the source and proved in the cited prior. Intersection of a subnormal subgroup with any subgroup H is subnormal in H (intersect every term of a normal chain); images of subnormal subgroups under surjections are subnormal. Therefore if K is normal in H≤G, and U≤H has image under H→H/K which is not subnormal in H/K, then U cannot lie in CD(G).

A nonsolvable finite G has a nonabelian simple factor S=H/K in a composition series. In a simple group every subnormal subgroup is either 1 or S: in the defining chain, the largest proper predecessor of S would otherwise be a proper nontrivial normal subgroup. Thus for every proper nontrivial subgroup B<S, its full preimage in H is outside CD(G), and distinct B give distinct preimages. Hence δ_CD(G)≥|L(S)|−2. If S≠A5, the Das–Mandal prior gives |L(S)|≥77 (SL2(5) has nontrivial center), and δ_CD(G)≥75. It remains to treat S=A5. Its 59 subgroups include 5 Sylow 2-subgroups V4, 10 Sylow 3-subgroups C3, 6 Sylow 5-subgroups C5, and 15 C2; these elementary counts follow from 15 double transpositions, 20 three-cycles, 24 five-cycles, and the five V4 fixing one point. In particular the 57 preimages are always outside CD(G). All extra subgroups below are separately identified as not containing K or outside H, so no duplicate with the baseline.

## 4. Nontrivial kernel: large extra counts except a 2-group

For each Sylow p-subgroup B of S, a Sylow p-subgroup P of its preimage is a Sylow p-subgroup of H and maps onto B (by the p-part order formula). If K is not a p-group, P cannot contain K. Thus if K has at least two distinct prime divisors, all p=2,3,5 give such subgroups, at least 5+10+6=21 distinct extras. Each image is proper nontrivial in S, so witness principle yields δ≥78.

If K is a nontrivial p-group with p≠2, consider proper nontrivial subgroups B of S of order prime to p. Their preimages are extensions of a normal Hall subgroup K by B; Schur–Zassenhaus gives complements which project isomorphically onto B. These do not contain K and lie outside CD(G) by witness principle. For p=3 use the 15 C2, 5 V4 and 6 C5, giving 26. For p=5 use 15 C2 and 10 C3, giving 25. If p∉{2,3,5}, the latter same 25 are available. Thus δ≥82.

If K is a nontrivial 2-group, the 10 C3 and 6 C5 produce 16 complements by Schur–Zassenhaus, all distinct by images. Baseline plus extras is at least 73. Two subcases need sharper treatment.

## 5. The proper-section top H<G

Suppose H is proper in G. As H is a term of a composition series, there is a next term J with H normal and proper in J. For any Sylow subgroup P of H, the Frattini argument gives J=H N_J(P): a conjugate of P by an element of J is a Sylow subgroup of H and can be conjugated back by an element of H. Consequently N_J(P) is not contained in H. Its intersection with H is N_H(P), whose image in S is a subgroup of N_S(B), where B is the Sylow image of P; it contains B and is proper since B is neither trivial nor normal in S. The witness principle shows N_H(P) is not subnormal in H; hence N_J(P) is not subnormal in G and cannot be in CD(G). These are extra witnesses outside H.

When K is a nontrivial 2-group, take p=2,3,5. The resulting intersections have distinct images: each contains the corresponding Sylow subgroup B and is contained in its normalizer, of order 12,6,10 respectively. An image containing V4 cannot fit in order 6 or 10, and the order-6 normalizer contains no C5. Thus at least 3 distinct extra witnesses outside H, whence δ≥76. (The prior kernel cases already exceed 74.)

When K=1 and H≅A5, take all 21 Sylow subgroups of H. Their normalizers in H are distinct: the five V4 have distinct normalizers A4 of order 12, the ten C3 have distinct normalizers of order 6 (unique Sylow 3 each), and six C5 have distinct normalizers of order 10 (unique Sylow 5 each). Distinct intersections with H imply distinct N_J(P), giving δ≥78. This accounts for all proper H possibilities.

## 6. The full-top extension G=H with nontrivial 2-kernel

The remaining potentially small defect case is K a nontrivial 2-group normal in G, G/K≅A5. We already have 57 baseline preimages and 16 complementary witnesses. There is at least one more witness within K: if 1∉CD(G), take 1. If 1∈CD(G), then the maximal CD measure is |G|. Choose an involution z∈Z(K) by Cauchy's theorem, since K is a nontrivial finite 2-group. If ⟨z⟩∈CD(G), its measure being |G| would force |C_G(z)|=|G|/2. This index-2 subgroup contains K since z centralizes K. It would project to an index-2 subgroup of A5, contradicting simplicity. So ⟨z⟩ is outside CD(G). In either alternative this extra witness has trivial image in S, so differs from baseline and complements. Thus δ≥74.

Suppose equality δ=74. Every C3 or C5 image has exactly one complement in its full preimage: a second different complement would contribute another outside-CD subgroup, distinct by construction from the mandatory 74 witnesses. For any such complement T, conjugation by K permutes complements (K normal in G). Since unique, K normalizes T. Also T normalizes K, and K∩T=1, so [K,T]⊆K∩T=1. Thus T centralizes K. If |K|>2, choose a proper nontrivial subgroup L<K (e.g. an order-2 subgroup). Then LT is a subgroup, projects onto the same proper nontrivial C3 or C5, and does not contain K because LT∩K=L. It differs from T and from the full preimage, producing a 75th witness, contradiction. Therefore |K|=2.

A normal order-2 subgroup is central, so all CD members contain K: more generally if Z(G) is not contained in U, adjoining it strictly increases |U| without changing C_G(U), contradicting maximality. Hence every subgroup not containing K is outside CD(G). There are at least 17 such subgroups (16 complements and 1). Together with the 57 baseline witnesses and δ=74, this is exactly 17; no other subgroup omitting K exists. The interval of subgroups containing K is in bijection with all 59 subgroups of A5. Therefore |L(G)|=59+17=76; the exact prior Das–Mandal Theorem2.4 yields G≅SL(2,5). This avoids a multiplier or central extension classification.

## 7. Attainment and exact group checks

For A5, all 57 proper nontrivial subgroups are outside CD by simple subnormality. The two remaining candidates 1 and A5 have the same measure |A5| because its center is trivial. CD is nonempty, so both lie in it. Therefore δ=57.

SL(2,5) has central kernel K={±I} of order2 and quotient PSL(2,5)≅A5. Standard identification is sufficient, or from its classical permutation action. Its only involution is −I: a matrix of order2 over F5 is diagonalizable because X²−1 splits with distinct roots, and determinant1 forces both eigenvalues equal −1 for any nonidentity involution. Hence any subgroup omitting K has odd order by Cauchy and maps injectively into A5; the only odd-order subgroups of A5 are 1,C3,C5 (order15 impossible because index4 would give faithful A5→S4). The preimage of each C3 or C5 is cyclic of order6 or10 (central extension of a cyclic group by a coprime cyclic group, equivalently lift one generator and K commute) and contains a unique complement. So exactly 1+10+6=17 subgroups omit K and 59 contain it, total76, independently matching Das–Mandal. All 17 omit central K and are outside CD; all 57 preimages of proper nontrivial subgroups of A5 outside CD by witness principle. The remaining K and G both have common measure 2|G|, and CD is nonempty. Thus exactly these two are CD and δ=74.

If H=G and K=1 with S=A5, this is the first extremizer already checked. All remaining cases give the displayed lower bounds, completing both minima and the gap. For m=57, δ<m forces solvability, while A5 with δ=57 contradicts the implication for any m>57. No claim that every value≥74 occurs, nor about solvable groups with the same defect.

Independent cold review requested on direct prior, all section-top and kernel branches, non-double-counting and equality classification. No external communication or public edit.
