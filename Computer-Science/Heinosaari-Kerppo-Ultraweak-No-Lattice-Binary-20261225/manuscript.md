# Classical ultraweak communication order is not a lattice, even for two classical levels

**Internally reviewed research result, December 25, 2026 (v2 status-only).** Resolves the existence issue underlying the least-upper-bound question left open by Heinosaari–Kerppo in Quantum (2024) and gives an exact finite geometric criterion for both joins and meets for all two-level classical communication matrices, with one pair witnessing failure of both in every classical dimension at least two. The labeled Blackwell binary lattice and its zonogon calculus are established prior, explicitly credited. The new issue is allowing both stochastic input preprocessing and output postprocessing, with unlabeled binary input orientations. Two independent internal mathematical audits passed; no external acceptance or formal verification, and priority remains provisional.

## 1. Named problem and concepts

Teiko Heinosaari and Oskari Kerppo, *Maximal Elements of Quantum Communication*, Quantum 8, 1515 (2024), DOI 10.22331/q-2024-11-07-1515, arXiv:2311.16886v2, https://arxiv.org/pdf/2311.16886 . Definition 1 (physical PDF p.5) gives the **ultraweak** comparison A≼B iff A=LBR for row-stochastic L,R of appropriate sizes (both input preprocessing and output postprocessing, no shared randomness). Matrices may have any positive finite numbers of rows and columns. The paper uses equivalence classes under both comparisons, so this preorder becomes a partial order. Their Section 5 (physical PDF p.9, after Definition 5) notes classical communication matrices always have common upper bounds via the identity, and leaves computing the least upper bound of two matrices for future work. We show these bounds need not exist at all.

Write C_d for the matrices implementable with a d-level classical system. Equivalently C_d consists of all finite row-stochastic matrices of nonnegative rank at most d. The equivalence follows by normalization of any nonnegative factorization to stochastic factors, and is stated in the source. This is not the Blackwell order with a fixed input labeling.

**Theorem 1.** In C_d/≃, joins (least upper bounds) and meets (greatest lower bounds) both can fail for every d≥2, even if both input matrices require only two classical levels. The same explicit rational pair has both failures for every d≥2:

    A=(1/10) [[6,4],[9,1]],    B=(1/10) [[1,3,6],[0,5,5]].       (1)

For d=1 all matrices are equivalent and the order is a one-element lattice.

**Theorem 2.** For any two matrices in C₂, there is an exact algorithm to characterize the existence of a join or meet, and compute it if it exists, by the following two-candidate criterion. Replace each matrix by its two endpoint rows and let Z_A,Z_B be their binary channel zonogons, and S the axis-swap map (x,y)↦(y,x). Form

    J_+ = conv(Z_A ∪ Z_B),       J_- = conv(Z_A ∪ S Z_B);
    M_+ = Z_A ∩ Z_B,            M_- = Z_A ∩ S Z_B.                (2)

For two zonogons write P≼_u Q iff P⊆Q or P⊆S Q. The join exists in C₂/≃ exactly when J_+,J_- are comparable for ≼_u; it is the smaller candidate. The meet exists exactly when M_+,M_- are comparable; it is the greater candidate. In a tie either represents the same equivalence class. The candidates are all valid binary channel zonogons; the algorithm recovers their matrices from their increasing perimeter edge vectors. For rational endpoints the entire test and answer can be computed with exact rational arithmetic.

The meet criterion still holds in C_d for any d≥2 when the inputs belong to C₂, and if the join candidates are incomparable then no join exists in C_d either. We do not claim that whenever they are comparable a join must also exist in a larger C_d, since an upper bound could use more than two levels.

## 2. Established fixed-label Blackwell lattice

For a binary-input row-stochastic matrix X of size 2×m, define its zonogon

    Z_X = X[0,1]^m = {Σ_j t_j X_:j : 0≤t_j≤1 } ⊂ [0,1]².

It is compact convex, centrally symmetric about (1/2,1/2), and contains (0,0) and (1,1). The dimension is at most two, with the diagonal segment as the constant experiment case. In the **fixed-label** binary Blackwell order, U is below V iff U=VR for row-stochastic output postprocessor R. It is settled prior that this condition is equivalent to Z_U⊆Z_V. Furthermore convex hull of union and intersection of two binary zonogons are valid binary zonogons and realize their fixed-label Blackwell join and meet.

Precise primary reference: Nils Bertschinger and Johannes Rauh, *The Blackwell relation defines no lattice*, arXiv:1401.3146 (2014), https://arxiv.org/pdf/1401.3146 , §4 Proposition 15 (binary Blackwell = zonotope containment), Proposition 16 (binary fixed-label lattice), Lemma 17 (recover column vectors by successive perimeter edge differences between endpoints 0 and 1), physical PDF pages 7–8. Their Theorem 19 shows failure of the **fixed-label** Blackwell lattice for three or more inputs, distinct from our two-input ultraweak result where labels are not fixed. The authors credit earlier Blackwell and majorization work for the binary facts; we use those facts without novelty claim. The diagonal segment is trivially a binary constant channel, and is included in the same calculus.

## 3. Exact reduction of the two-level ultraweak order

Every finite table C in C₂ has row hull a point or a nontrivial segment. Indeed nonnegative factorization through two stochastic rows puts all rows on their line segment, and the extremal rows of the actual row hull then occur among its finite list. Choose those two endpoints (repeat one if constant) to form a two-row stochastic matrix X. It is obtainable from C by selecting rows, while each row of C is a convex combination of the two chosen rows. Thus C≃X in the ultraweak order, no output transformation needed. Every two-row stochastic matrix belongs to C₂. Ergo it suffices to compare binary endpoint experiments, even when the underlying tables originally have many rows.

For binary row matrices A,B of possibly different finite output sizes, suppose A=LBR with L 2×2 and R output stochastic. Write

    L = [[α,1−α],[β,1−β]],    α,β∈[0,1].

Then Z_A ⊆ L Z_B because R sends any vector in its output unit cube to the input unit cube. If α≥β, write

    L = (α−β) I + β D₁ + (1−α) D₂,

where D₁ maps (x,y) to (x,x) and D₂ maps (x,y) to (y,y). This is a convex combination since coefficients nonnegative sum 1. For every point in Z_B, its coordinates lie in [0,1], and both diagonal points lie in the diagonal segment [0,(1,1)] contained in Z_B. Hence L Z_B⊆ Z_B by convexity. If α<β, swap the two output coordinates of L, obtaining S L with its first parameter at least its second; consequently L Z_B⊆ S Z_B. It follows necessarily that

    A≼B ⇒ Z_A⊆Z_B or Z_A⊆S Z_B.

Conversely, if Z_A⊆Z_B, established binary Blackwell equivalence (§2) supplies A=BR, so A≼B; and if Z_A⊆S Z_B=Z_{S B}, it supplies A=(S B)R, which is also an allowed ultraweak construction. Thus

    A≼B ⇔ Z_A≼_u Z_B.                                         (3)

This is the key reduction. The freedom to permute input labels cannot be ignored: orientation-preserving input mixing is redundant for comparison, but reversal identifies a zone with its reflection. The quotient of the labeled lattice by axis swap need not remain a lattice.

## 4. Exact two-candidate criterion

Consider any upper bound C of A,B in the two-level order. Replace it by binary endpoint rows, using §3, and orient its zonogon by a swap if necessary so that Z_A⊆Z_C. The relation B≼C means either Z_B⊆Z_C or S Z_B⊆Z_C. In the first case J_+⊆Z_C, in the second J_-⊆Z_C. Conversely J_+,J_- are valid binary zonogons and each is an upper bound of A and B in the ultraweak quotient, even if B needs the opposite input orientation. Therefore every common upper bound lies above at least one of the two candidate classes.

If J_+≼_u J_- then J_+ is below any upper bound of A,B (either directly, or by comparison through J_-); hence it is their join. Similarly if the reverse comparison holds. If they are incomparable and there were a least upper bound C, then C is below both candidates, while by the preceding paragraph at least one candidate is below C. Transitivity would make one candidate below the other, contradiction. This proves exactly the join criterion.

Dually, any common lower bound C may be oriented so Z_C⊆Z_A, and then comparison with B makes either Z_C⊆Z_B or Z_C⊆S Z_B. Thus C is below at least one candidate intersection M_+,M_-, and each candidate intersection is a common lower bound. The larger candidate is the meet if comparable; if incomparable, any greatest lower bound would be above both and below one, impossible. This proves the meet criterion. Both calculations are ordinary planar convex polygon operations and containment up to coordinate swap, exact over rationals. The diagonal/constant case is covered since every zone contains the diagonal.

## 5. Explicit rational join and meet failures

For (1) use scaled coordinates (multiply each zonogon by 10) and list vertices counterclockwise, starting at the origin. Directly taking all subset sums of the columns gives:

    Z_A* : (0,0),(4,1),(10,10),(6,9).
    Z_B* : (0,0),(1,0),(7,5),(10,10),(9,10),(3,5).

Their reflected versions swap the two coordinates. Formula (2) gives the following scaled candidate joins by convex hull:

    J_+* : (0,0),(1,0),(4,1),(7,5),(10,10),(9,10),(6,9),(3,5).
    J_-* : (0,0),(4,1),(10,9),(10,10),(6,9),(0,1).

These are indeed convex hulls: the displayed consecutive edges have increasing slope on their lower chains, and the upper chain is the corresponding central reflection; listed vertices are among the union in question and contain all union vertices. They also directly give stochastic representatives by successive lower-chain edge increments divided by 10:

    C_+=(1/10)[[1,3,3,3],[0,1,4,5]],
    C_-=(1/10)[[4,6,0],[1,8,1]].

Both have row sums one.

For the candidate intersections we give integer coordinates by multiplying the actual zones by 1680 (i.e., multiply the preceding *-coordinates by 168). The two intersection polygons are

    M_+^ : (0,0),(240,60),(1050,735),(1680,1680),
           (1440,1620),(630,945).
    M_-^ : (0,0),(840,504),(1120,840),(1680,1680),
           (840,1176),(560,840).

One exact way to verify these lists is by comparing the lower boundary piecewise-linear functions in the original *-coordinates. For Z_A*, the two lower segments have equations y=x/4 for x∈[0,4], and y=3x/2−5 for x∈[4,10]. For Z_B*, the lower boundary is y=0 on [0,1], y=5(x−1)/6 on [1,7], y=5+5(x−7)/3 on [7,10]. The lower boundary of their intersection is the maximum of the two functions, with breakpoints (10/7,5/14), (25/4,35/8), and endpoints. For S Z_B*, its lower boundary is y=3x/5 on [0,5], y=6x/5−3 on [5,10], and the vertical segment at x=10 to the top endpoint. The lower boundary maximum with Z_A* has breakpoints (5,3),(20/3,5) and endpoints. In both cases the upper boundary is given by central reflection about (5,5) and is no lower than the lower boundary (both original zones contain the diagonal). Multiplication by 168 gives the displayed intersection lists. Their binary stochastic matrices may be read from lower edges under denominator 1680:

    D_+=(1/1680)[[240,810,630],[60,675,945]],
    D_-=(1/1680)[[840,280,560],[504,336,840]].

Thus intersections and joins do not rely on a numerical hull computation.

For a counterclockwise polygon P, a point x is outside if some oriented edge y→z of P has the signed cross product (z−y)×(x−y)<0. To prove incomparability in the quotient we must rule out both P⊆Q and P⊆S Q, and both reverse comparisons. The following integer certificates do this. In each row the first polygon is the one alleged to contain the second; x is a vertex of the second (reflect if specified), y,z is an edge of the first, and the signed cross product is negative. For joins the scale is 10:

    containment false      x          y         z         cross
    J_+ contains J_-       (10,9)     (7,5)     (10,10)    -3
    J_+ contains S J_-      (9,6)      (4,1)     (7,5)     -5
    J_- contains J_+        (1,0)      (0,0)     (4,1)     -1
    J_- contains S J_+      (9,6)      (4,1)     (10,9)   -10

For meets the scale is 1680:

    containment false      x             y             z             cross
    M_+ contains M_-       (840,504)     (240,60)       (1050,735)    -45360
    M_+ contains S M_-     (1176,840)    (1050,735)     (1680,1680)   -52920
    M_- contains M_+       (240,60)      (0,0)         (840,504)     -70560
    M_- contains S M_+     (1620,1440)   (1120,840)    (1680,1680)   -84000

For example the last is (560,840)×(500,600)=336000−420000=−84000. All vertices and edges are in the stated lists or obtained by swapping coordinates. Thus J_+,J_- are incomparable even allowing a swap, and so are M_+,M_-. Theorem 2 disproves both existence claims for this single pair in C₂. No numerical tolerances or rank heuristics enter.

## 6. Extension of the failure to arbitrary classical dimension

For d≥2, the matrices in (1), as well as all four candidate matrices, belong to C₂⊆C_d. In the full C_d order any greatest lower bound of A,B belongs to C₂: ordinary rank, and also nonnegative rank, cannot increase under nonnegative pre- and postprocessing, so C≼A implies rank_+(C)≤2. Thus the same meet nonexistence proof applies unchanged.

If a least upper bound C existed in C_d, it would have to be below both J_+ and J_-, because those are valid upper bounds in C_d. Hence rank_+(C)≤2, making C a valid common upper bound in C₂. But Theorem 2 then contradicts its being below both candidates. Thus the join fails in every larger finite classical dimension too. This argument does not assert all common upper bounds in larger dimensions have binary representatives; it uses only the defining requirement that a least upper bound lies below these particular two-level candidates.

For d=1, every such matrix has identical rows (one-point row hull) and is ultraweakly equivalent to I₁, so all joins and meets are trivial. This completes Theorem 1.

## 7. Priority and scope

The exact source open question is verified on arXiv:2311.16886v2 physical PDF page 9 §5, not inferred from its abstract. The authors’ already-published maximal-element theorem concerns quantum versus classical systems and is not claimed here. The labeled Blackwell binary lattice and the polygon operations are explicitly prior Bertschinger–Rauh §4, and their failure for ≥3 labeled inputs is also prior. Our result differs: under the source's **ultraweak** comparison, arbitrary stochastic mixing on inputs and their permutations are allowed, and already the unlabeled two-level quotient has neither general joins nor meets. We give the exact criteria when they exist for all two-level pairs, plus a single explicit obstruction for all larger classical dimensions as above. We do not claim a novel fixed-label channel-order theorem or general algorithm for arbitrary d-level pairs with d>2.

Direct WRS research catalogue (12,447 works): exact 2311.16886, “ultraweak communication least upper bound”, “classical communication lattice input permutation”, and “binary zonotope ultraweak matrix majorization” returned zero matches. Conventional exact source/phrase searches for classical ultraweak least upper bounds and input-permuted binary Blackwell lattice locate the original posed question and the established fixed-label binary zonogon literature, not a matching quotient counterexample. This is provisional screening, not proof of absolute priority; other channel orderings (e.g. Shannon inclusion with shared randomization) are outside the model and should not be conflated with it. No claim of external acceptance, formal verification or any physical device result.

## 8. Exact math review provenance

Mathematical source v1 15,944 UTF-8 bytes SHA256 eb4ce713ce3e71ae21a186174db1a1d8403769bcd7c6808b040345ed6445628d. This v2 changes the status/provenance only, not mathematical content. Independent internal PASS receipts: `Heinosaari-Kerppo-Ultraweak-Order-No-Lattice-Independent-Cold-Audit-Predual2-20261225.md` (5,528 bytes, SHA256 fa9e5b25f96bbaf6a23df179bcb9347ca5463bc183b1e24e9a8caf93b5985aa2) and `Heinosaari-Kerppo-Classical-Ultraweak-No-Lattice-Director-Independent-Cold-Audit-20261225.md` (1,535 bytes). Established fixed-label binary Blackwell lattice and larger-label nonlattice are prior credited; our conclusion concerns the source's ultraweak equivalence including reorientation. No external expert acceptance or formal proof claim; priority provisional.
