# Independent cold mathematical audit: full triangle-free degree/matching formula
December 26, 2026. Audited exact source the exact pre-audit source, 20248 UTF-8 bytes, replay SHA256 bedcad62f9992eeb192bf1e789c3b4d84eb30099554ed9ee7a4fd3dc6f1334fa.

**Mathematical verdict PASS.** Independently read the full manuscript, primary structural source and exact original conjectures. No unresolved proof defect. No claim about first priority, external peer review or formal verification.

## Source and reduction

Ahanjideh–Ekim–Yıldız arXiv:2207.02271v1 (https://arxiv.org/pdf/2207.02271) §6 Conj6.1 and 6.4 have exactly the claimed formula. Conj6.5 concerns odd d≥21 and is credited as previous announced overlapping work. Lemmas 4.6–4.7, Thms3.4,4.8 and 4.9, Cor3.5/Lemma4.5 and Model1 establish the precise reductions and endpoint profits used here; source Thms4.10–4.11 cover d≤6. Explicit source Proposition6.2 also gives Z(7)≤9 conditional on Conj6.1, now established independently. 
Primary LPR source arXiv:2406.10745v1 (https://arxiv.org/pdf/2406.10745), Def1.1 p3 states the list lengths 3m for all m≤k and explicitly permits repeated vertices; Theorem1.2 p4 exactly gives Andrásfai/Vega blow-up equivalence for maximal triangle-free finite graphs satisfying D4. It confirms each Vega contains the Mycielski–Grötzsch graph. Nonempty blow-up classes explicit. 
Follow-up arXiv:2304.01729v1 (https://arxiv.org/pdf/2304.01729), Proposition4.1 and Fig7 are the exact lower construction. **Bibliographic correction:** its authors are Ali Erdem Banak, Tınaz Ekim and Z. Caner Taşkın, not 'Ahanjideh and Ekim et al.' Source reports Z(7)=9 consistently p4 and p8. Its p4 Z(9)=13 is inconsistent with p8 Z(9)=12; neither value is needed as a premise of the new proof.

## Deficiency and structure

For n=2i+1 in claimed range, D=nd−2e; target D≥3d−n−1 equivalent to e≤di+i−d+1. Congruence D≡d≡3d−n−1 (mod 2) gives failure D≤3d−n−3. The assumed degrees positive since d−D≥n−2d+3. For a list length 3m either repeated entry at least m+1 times has a neighbor or every multiplicity at most m, so summed degree ≥3md−mD>mn. This proves all Dm, therefore D4, preserved by adding edges. A maximal triangle-free same-order extension exists by finite greedy additions; nonbipartiteness preserved. Weighted independence upper bound follows by summing over neighborhoods and using G's deficiency only, never requiring maximum degree of maximal supergraph. 

Grötzsch 11-vertex weighted independence: 28 total, weights 3 outer/apex, 2 clones, max 10. For two nonadjacent outer vertices exactly one common adjacent clone (so three distinct exclusions), and apex excludes clones. Independently enumerated all 2048 subsets, 103 independent sets, exact maximum 10. Inequality 28d−3D≤10n gives bound exceeding 3d−n−1 by (19d−7n+3)/3≥(d−5)/2>0. 

M8 induced selection from Γ_k checked via cyclic gap sums; translation contains every possible omitted class for k>3. Independently checked every one of 27,944 pairs in selected configurations k=3,...,1000, exact Γ3 adjacency. M8 independence number 3 via alternating four-set on C8 blocked by opposite chords. Equality at T=5d−2n=−3 only requires d=4r+3, n=10r+9, D=2r−3. If r=1 impossible; otherwise D>0. Each M8 representative tuple includes all deficient vertices and preserves degrees; for k>3 translates avoid every vertex, contradiction. For k=3 each vertex included in a tuple forces G=H. Class deficiency δ_i constant, sum δ_i=D while sum A_i δ_i=D so deficient classes singleton. Direct convolution verified inverse adjacency numerator row (2,2,−1,−1,−1,−1,−1,2); row sum 1 after /3? Numerator sums 1, inverse row sum 1/3. Thus A_i≥(d−2D)/3=3, contradiction. 

## C5 and global formula

t_i=d−a_{i−1}−a_{i+1}, P=sum positive t_i, M=3d−n. Identity a_i=M−t_{i−1}−t_i−t_{i+1} obtained by substitution. D≥sum a_i(t_i)_+≥P max(1,M−P)≥M−1 for each integer P>0, via concavity or P≥M−1.

For P=0, T=−1 or −3 only, all excess class sizes at least M. Isolated excess class deletes at least a_i r_i edges exclusively incident to normal classes; counted exactly once at normal deficient endpoints. Remaining patterns require total excess 3, hence adjacent pair (2,1) or path of three (1,1,1). Internal deleted edges cancel between bipartition sides; external deletions count once toward normal deficiencies, so mismatch |R_L−R_R|≤D. Pair class sizes M+3 both yields mismatch M+3. Path has end sizes M+2, middle M+3, mismatch M+1. Covers all patterns, no hidden incidence double count. 

At d<i<Z, at most one nonstar factor-critical component by Z<2d. It is nonbipartite by parity after deletion from each side; j=d uses known bound, d<j uses new lemma. Prior construction from K_(d+t,d+t) with F classes d−1 and H t+1 removes t disjoint F matchings (possible t≤d−1), removes H-H edges, adds v with independent H neighbors, degree d for old vertices, 2t+2≤d for new vertex under range. Order 2i+1 gives matching≤i, exact e=di+t+1. No need factor-critical proof of construction. Z bound for odd d≥9 exactly follows from deficiency at least (d−5)/2≥2 conflicting with almost-regular deficiency1. d=7 uses prior nine. 

Knapsack: R=floor(d/2)≥Z−d+1, Z<2d. Two sub-Z items a,b with remainder s=a+b−Z: if s≥d, profit increment R+d−Z−1≥0; if s<d old profit ≤Z−d+1≤R. Number sub-Z decreases and Z increases. After at most one remaining sub-Z, replacing or adding Z until maximal count k never lowers profit. Last remainder profit max(0,r−d+1). Independent recurrence DP checked 114,000 cases d=7..120, m=1..1000 against exact formula, no discrepancy. All lower profits achievable via disjoint union and stars. Scope d≥2, m≥0; m=0 empty graph, m<d known bipartite bound/all stars. No claim of classifying all extremizers. 

Proof has no numerical dependency; checks supplemental. Prior gate provisional as original note states; no denied archive access. No edits made to audited manuscript.
