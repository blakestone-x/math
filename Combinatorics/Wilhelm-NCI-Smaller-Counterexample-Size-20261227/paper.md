# Smaller finite counterexample to the already-refuted Non-Cancelling Intersections conjecture

Candidate quantitative companion, 27 December 2026; no public edit, external peer review or Lean verification claimed. Prior full disproof and trace-LP improvements explicitly credited.

## 1. Source and strict prior gate

Antoine Amarilli, Mikaël Monet, Dan Suciu, *The Non-Cancelling Intersections Conjecture*, arXiv:2401.16210v1 (29 Jan 2024), https://arxiv.org/pdf/2401.16210. Hermann Wilhelm, *The Non-Cancelling-Intersections Conjecture Fails for Left-Linear Trees*, arXiv:2608.19414v1 (19 Aug 2026), https://arxiv.org/html/2608.19414v1, §5 finite-plane lattice, §8 large-size bound, §9(1) asks explicit construction/smaller size.

**Crucial later exact prior:** Wilhelm, *Refutation of the Non-Cancelling Intersections Conjecture*, arXiv:2608.27416v2 (31 Aug 2026; v1 Aug27), https://arxiv.org/html/2608.27416v2, already disproves FULL NCI on arbitrary dot-algebra trees. §4 Lemma4.2 medium-node descent; §5 Lemma5.1 tree blocking gadget; §7 Lemma7.2 marks excluding all states of size 2p..4p; Theorem1.1/8.1 for p≥10^5. Explicitly uses exact incidence identities and elementary first moment instead of Erdős–Beck/Nullstellensatz. Its Note added credits Alexander Walz's independent equivalent general disproof communicated Aug26; Walz derives tree blocking via expanding indicators in the zeta basis and uses a different descent. These prior methods are essential. Source §9 asks how small a counterexample can be and explicit constructions.

**Additional quantitative AI proof prior:** Direct public Machina Mathematica entry nci-datree, *How small can a counterexample to the Non-Cancelling-Intersections conjecture be?*, https://lean.up.railway.app/ (search-indexed abstract retrieved Dec27), reports exact/Lean evaluation giving p=5273 for Wilhelm's original inequality chain and stronger exact hypergeometric/LP trace approach giving p=59, lattice 212,343 elements, and least p for their tested method. It also reports all lattices ≤8 winning. We explicitly credit this stronger quantitative source; not first exact trace arithmetic, nor claim its baseline was incorrectly verified. Our p=53 uses fewer marks than Wilhelm's sufficient rounded choice and shifted medium range, both permitted by underlying lattice construction, so is outside any fixed standard-parameter optimization assertion. Search exact p=53 or 145911/154497 NCI and contemporary papers found no matching smaller bound; repo code NCI/2401.16210 empty. No search completeness or priority guarantee.

**Scoped result.** A deterministic finite specification exists of a depth-four lattice on 145,911 elements admitting no full winning dot-algebra tree. This improves the directly located 212,343-element public quantitative bound by 66,432 elements (about 31%). An exact original pair-gadget variant has 154,497 elements. These are upper bounds on smallest counterexample, not exact minimum. Construction is a finite deterministic conditional-expectation algorithm with lexicographic choices; no claim to have materialized its huge marking list or practical runtime. Verification of first-moment arithmetic is exact integer computation and fully supplied. No original refutation claim.

## 2. Finite plane and trace-profile certificate

Use prime p=53, affine plane X=F_53², with N=p²=2809 points and L=p²+p=2862 lines. Each line has p points, each point lies on d=p+1=54 lines, each pair lies on exactly one line. On every line independently mark a uniformly random w=11-subset. This is fewer than the sufficient w=ceil(sqrt(2p))+1=12 used in Wilhelm; crucially original gadget requires only binom(w,2)≥p−1 and all w marked covered by chosen pairs, both true here (55≥52, and easily cover all 11). Compressed gadget below uses all pairs with three triple replacements.

For T⊆X, put n=|T| and k_l=|T∩l|. Its admissibility condition: every line with k_l≥2 contains at least one marked point of T; no constraint on k_l=0,1. Define exact hit probabilities
 q_0=q_1=1,
 q_s = 1−binom(p−s,w)/binom(p,w) for 2≤s≤p,
where binom(A,w)=0 if A<w.
Since line marks independent,
 P(T admissible)=∏_l q_{k_l}.
All q_s positive rational. No geometric incidence bound beyond the exact identities:
 Σ_l (k_l−1)= n d−L =: E_n,
 Σ_l k_l(k_l−1)= n(n−1) =: P_n.
First sum includes empty lines contributing −1.

For r=3 or4 define K_r=r(r−1). The following finite family of rational inequalities is the dual trace certificate: for every integer s=0,...,53,
 q_s^{K_r} ≤ q_r^{r(s−1)(r+1−s)} q_{r+1}^{(r−1)(s−1)(s−r)}.                 (1)
Signed integer exponents interpreted as rational powers of positive rationals (no irrational exponent). This is the supporting affine line through trace sizes r,r+1 for cost per excess point, verified directly below rather than assumed convex. Includes s=0,1 and larger s with negative exponents. Multiplication over lines using both moment identities yields for each T of size n
 P(T admissible)^{K_r}
 ≤ q_r^{r[(r+1)E_n−P_n]} q_{r+1}^{(r−1)[P_n−rE_n]} =: U_{n,r}.               (2)
Right side depends only on size n, not placement or trace profile. For every n=98,...,194 choose r=3 if n≤126, r=4 otherwise. Exact size certificate:
 [100 binom(2809,n)]^{K_r} U_{n,r} < 1.                                        (3)
Therefore binom(2809,n) P(T admissible)<1/100 uniformly for every T of that size. Sum over binom-many T and all 97 sizes: expected number of admissible T with 98≤|T|≤194 is <97/100<1. A marking exists with **no admissible set of any size in [98,194]**. This is exactly [b,2b−2] for b=98, suited to unrestricted binary trees.

### Exact arithmetic

Denominator B=binom(53,11)=76223753060, numerators of q_3,q_4,q_5 are 38870014260, 47087836796, 53628552692 respectively. Standalone BigInt checker companion supplies every rational comparison; replay passed all 108 trace and 97 size comparisons, total205, minimum size-test denominator-minus-numerator bit-length difference11 at n=98. No numeric optimizer used for proof; adjacent supporting trace sizes can be obtained by numerical LP scouting but stand on exact verification.

## 3. Deterministic finite choice of marks

Order lines by standard slopes/intercepts over 0,...,52 with vertical lines last; order points lexicographically and 11-subsets of each line lexicographically as increasing point-index tuples. Let Z be number of admissible point sets with sizes in [98,194], and expose lines in fixed order. At each line choose lexicographically first 11-subset attaining minimum conditional expectation of Z over all possible next 11-subsets, all remaining lines still independently uniformly marked. This minimum is computed by exact finite sum over eligible T of products of q_{k_l} for unassigned lines and 0/1 tests for assigned lines. All values rational; comparison can use common denominator B^{number unassigned}. Uniform average of child conditional expectations equals current conditional expectation, so chosen value never increases. Start strict <97/100; after all lines chosen value equals integer Z, hence Z=0.

This specifies a particular marking without oracle, infinite search or probability failure, and gives a deterministic algorithm guaranteed to terminate. Prohibitively large literal computation; not executed to print list of 2862 marked sets. Explicit finite algorithmic sense only, not small closed-form pattern/readable instance. Exact arithmetic establishes starting bound and every greedy minimization has stated guarantee.

## 4. Lattice construction and size

For fixed resulting marking, create poset with top convention as source:
- global top and bottom;
- 2809 point vertices a, level1, covered by top;
- one vertex b_l, level3, per 2862 lines;
- for line l order its 11 marked points increasingly. Form three disjoint triples from first nine, and all unordered pairs of marked points not contained in one of these triples. There are 3 triples plus 55−3·3=46 pairs, hence 49 parent blocks. For each such block C create level2 connector c_{l,C} with parent points exactly C, single child b_l;
- put b_l below every point on its line (marked through connectors, unmarked directly), and global bottom below every b_l. No additional order except transitivity.

Every mark belongs to a connector because all 55 marked pairs covered by exactly one parent block. Distinct parent blocks on same line intersect in at most one marked point (triples disjoint; no pair within a triple; pairs distinct). Two distinct point vertices lie on unique line; two distinct lines meet in at most one point. These properties ensure a lattice.

Proof: for incomparable pair, common upper bound cannot be connector because its descendants form a chain c>b_l>bottom. Every non-top common upper bound then is a point, unique if it exists because sets of point ancestors of incomparable point/connector/line vertices intersect in at most one point (on same line use parent-block intersection property). Join that point if exists, else top. Dually no point is common lower bound of incomparable vertices. A common connector lower bound requires both vertices be points forming a pair in its parent block; unique block containing that pair and unique line. That connector dominates remaining common lower bounds, hence meet. Otherwise only possible non-bottom common lower bound a line b_l, at most one because different lines' point ancestors intersect in at most one and no connector above both. Thus meet uniquely b_l if present, else bottom. This generalizes Wilhelm 2608.19414 Appendix A only by allowing parent blocks of size3 as well as2, preserving intersection property.

Möbius values relative top: μ(top)=1, μ(a)=−1 at every point. Connector with parent size k has ancestors itself, k parents and top, so μ(c)=k−1. Each line has 3 connectors μ2 and 46 μ1, sum52. Thus
 μ(b_l)=−(1−53+52)=0
for all lines. Bottom value irrelevant. All unmarked points of line direct parents of b_l, marked points have intervening connector.

Vertex count 2 + 2809 + 2862(49+1)=145,911.
If instead use 52 distinct pairs each line (six pairs covering 11 points, fill lex to 52), all μ(c)=1, original Wilhelm form with fewer marks; count 2+2809+2862(52+1)=154,497. Compressed variant removes 8,586 connector vertices without changing blocking.

## 5. Why every node in unrestricted da-tree admissible

Reconstruct prior Wilhelm v2 Lemma5.1 (also independently attained by Walz via zeta basis) and medium-node lemma, applicable to modified lattice; no new arbitrary-tree mechanism claimed. Permissible generators S_v=downset(v) for v≠top, μ(v)≠0; universe S_top=P minus top. Legal operations disjoint union or subset difference. In any expression subtree, let integer coefficient z_v be signed number of leaves using S_v, sign determined by parity of right branches under subtraction. For every x≠top,
 1_{x∈state}=Σ_{v≥x} z_v,
by induction (disjoint union indicator sums, subset difference indicator subtracts). z_top=0 and z_{b_l}=0 since not admissible generators.

Project state to point vertices, T. For point a, only allowable generator above it is itself, so z_a=1_{a∈T}. If no marked point of l belongs to T then each marked point coefficient zero. Every connector on l has only marked parents, hence its own indicator equals its coefficient z_c, in {0,1}. Indicator at b_l equals
 1_{b_l∈state}=Σ_{a∈l} 1_{a∈T}+Σ_{connectors on l} z_c ≥ |T∩l|,
because b_l coefficient zero. Thus if no mark in T∩l, then |T∩l|≤1. Equivalently T at EVERY node admissible. Argument does not assume parent block size exactly2; compressed μ2 connectors valid.

Leaf projects to at most one point, because any point generator includes only itself among points; other generators below points project empty. Target root S_top projects to all 2809 points. Choose subtree node of minimal depth-from-leaves with size≥98. Its children sizes≤97, so if union its size≤194, if difference size≤97 contradiction. Such a node exists because root large and leaves small. Hence admissible point-set size in [98,194], forbidden by marking. Excludes EVERY legal finite expression tree, not just left-linear, and any sign restrictions irrelevant.

Lattice legitimate NCI instance via source lattice formulation. Point generators (downsets of top coatoms) cover all except top; their intersections are downsets of meets: every connector is meet of any two of its parent points; every line vertex b_l is meet of two unmarked points on its line (no parent block contains either); bottom meet of three noncollinear points; distinct elements yield distinct downsets. Thus intersection lattice of point sets (plus formal top) exactly poset; Möbius cancellation matches source.

## 6. Scope

Improved bound 145,911 vs directly located public 212,343 (31.3% smaller), and standard variant 154,497 (27.2% smaller). Uses minimal marks, flexible medium threshold, two adjacent-support rational trace certificates, and optional connector compression. Full NCI disproof, elementary finite-plane mechanism and trace optimization all explicitly prior. No conceptual novelty assertion of those, no minimum claim, no marking list generated. Independent audit should check exact later Wilhelm and Machina sources, 11-mark admissibility and pair/triple connectors, all 205 integer comparisons, deterministic finite specification, meet/join and full expression blocking. Quantitative result on remaining smaller-counterexample question, not a new solution count for original refuted conjecture.
