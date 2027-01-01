# Exact complexity of upper clique transversal by simultaneous interval number: XP and W[1]-hardness

January 1, 2027.

## Statement and attribution

A clique transversal of a graph is a vertex set hitting every inclusion-maximal clique; it is minimal if no proper subset is a clique transversal. Upper Clique Transversal (UCT) asks for a minimal clique transversal of largest cardinality. It was introduced by Milanič–Uno [MU]. Jaffke, de Lima and Nikabadi [JLN] solve it in polynomial time on interval and rooted directed path graphs. In their MFCS 2026 paper, Sec. 5, Open Question 2 explicitly asks whether UCT with representation supplied is in XP and W[1]-hard parameterized by simultaneous interval number.

A d-simultaneous interval representation, as defined in [BC+], consists of one interval I_v on the real line and one label set L_v⊆{1,...,d} per vertex. Distinct u,v are adjacent if their intervals overlap and L_u∩L_v≠∅. The graph need not be chordal. We assume this representation supplied by its ordered endpoints and labels (rational or other finitely comparable endpoints suffice).

**Theorem 1 (upper bound).** Given a d-simultaneous interval representation of a graph on n vertices, there is a uniform deterministic algorithm computing UCT in time f(d)n^{O(2^d)}, with a witness. The same algorithm computes a maximum-weight inclusion-minimal clique transversal for arbitrary binary rational vertex weights, and computes the exact cardinality-generating polynomial of minimal clique transversals, all within f(d)n^{O(2^d)} times a polynomial in the input bit length. Thus the XP part of [JLN, Open Question 2] is affirmative. Theorem 2 below also establishes the W[1]-hardness part, so both halves of the named question are answered.

The new ingredient is an exact compressed private-witness dynamic program retaining only the two latest expiry times and one witness bit per label type. We use standard maximal-clique point enumeration (also [BC+, §4], where maximal clique enumeration is an explicit result), not a claim of new clique enumeration.

## 1. Normalized intervals and assigned maximal cliques

Vertices with empty label sets are isolated. Any isolated vertex is a singleton maximal clique and must be picked in every clique transversal. Remove these vertices and record their fixed contribution (for weight add their weights; for size polynomial multiply by z to the number removed). Other vertices have a nonempty label type T=L_v. There are at most t=2^d−1 different types.

The source interval representation uses open intervals; a closed-interval input can be handled too. We may take all 2n endpoints distinct and all intervals of positive length, preserving every pairwise interval-overlap relation on remaining vertices. Specifically, sort endpoints by their original value. For open intervals, at ties sort right endpoints before left endpoints; for closed intervals at ties sort left endpoints before right endpoints. Break ties within each kind arbitrarily. Replace each endpoint by its distinct integer position in the resulting total order. Two originally positive-length open intervals intersect iff each one's left endpoint is strictly before the other's right endpoint; right-before-left at ties preserves that test. For closed intervals the analogous inclusive test is preserved by left-before-right at ties, including singleton closed intervals. A zero-length open interval, if supplied, is empty and hence an isolated vertex; handle it by the same deletion rule. All transformed intervals are now open intervals between distinct integers, and whether intervals are open or closed is irrelevant because their endpoints are distinct. Endpoint sorting is polynomial under the representation input convention.

Call an elementary segment the open interval between consecutive endpoint events; also allow the two exterior open rays. The active vertices at a segment are those whose intervals contain it, and the active set changes only at endpoint events. Every nonempty maximal clique has a common elementary segment: its member intervals pairwise intersect and finite interval Helly gives a common intersection, of positive length after the endpoint normalization. For such a segment let A_T be its active vertices with type T.

For every segment and every set F of nonempty types that are pairwise intersecting as label sets (distinct types in F must have nonempty intersection), consider the vertex union C=∪_{T∈F} A_T. It is a clique: all members contain the chosen segment, their labels intersect, and within one nonempty type all label sets intersect. Retain it if nonempty and maximal in the whole input graph, which is checked by testing whether any outside vertex is adjacent to all its members. Every maximal clique occurs among these candidates. Indeed choose a common segment for the clique and let F be its set of types; every other active vertex of one of these types is adjacent to all clique vertices and must already belong by maximality. Assign each distinct maximal clique to any one segment where it is produced, retaining a set of types for which it is exactly the union of active classes. Ignore duplicate occurrences thereafter. There are O(n 2^t) candidates, and polynomial-time checks and deduplication give f(d)poly(n) preprocessing. At its assigned segment each clique is exactly the union of *entire active vertex sets* of the indicated types. This property is essential.

## 2. Private cliques and the selection order

An inclusion-minimal transversal S is characterized by:

 (H) Every maximal clique contains at least one selected vertex.
 (P) For each selected vertex v, some maximal clique C has C∩S={v}.

The latter is a private clique for v. These conditions are equivalent to inclusion-minimality: deleting v then misses its private clique; conversely if v has none, deleting it preserves the transversal. Use the assigned occurrence of each maximal clique from Sec. 1 when checking H or P. A clique's intersection with S does not depend on which of its common segments was chosen.

We sweep the real line in increasing order. At a left endpoint, decide irrevocably whether the interval's vertex is selected. At each assigned segment process all its assigned maximal cliques, marking a private witness for the unique selected vertex whenever a clique contains exactly one. At a right endpoint the selected vertex leaves the active set. The following restriction on every feasible minimal transversal compresses the information.

**Lemma (same-type ordering).** Suppose a newly starting interval v of type T is selected and another selected interval u of the same type is active at that start. Then:
(i) the right endpoint r(v) is greater than r(u);
(ii) every such earlier selected active u already has an assigned private-clique witness before v starts.

*Proof.* If r(v)<r(u), then I_v lies within I_u, because u started earlier and is still active. Every maximal clique containing v has a common segment within I_v, hence u is active there with the same type; by maximality u belongs to that clique. No maximal clique could be private for v, contradicting P. Distinct endpoints exclude equality, proving (i).

Now r(u)<r(v). For every assigned occurrence of a maximal clique containing u at a segment after v starts, the segment lies in I_u; until u ends it also lies in I_v. By same type and maximality the clique contains v, and cannot be private for u. Therefore the assigned occurrence of at least one private clique for u must have been processed before v starts, proving (ii). □

In particular, active selected intervals of any one type have distinct right endpoints strictly increasing in their start order, and whenever a new interval of that type is selected, all still-active earlier selected ones have received private witnesses. At any sweep segment, among active selected vertices of one type, at most the one with largest right endpoint may still lack a witness.

## 3. Compressed state and update rules

For each nonempty type T store three entries:

- a_T: identity of selected active interval with largest right endpoint, or null;
- b_T: identity with second-largest right endpoint, or null;
- w_T: a bit recording whether a_T has received a private witness at a previously processed assigned clique.

If a_T is null then b_T is null and w_T=0 by convention. All selected active intervals other than a_T have already been witnessed. The information needed about the others is only whether at least one exists: b_T does exactly that, including its expiry time. In particular the exact capped number of selected active vertices of type T is 0,1,2 according as a_T is null, a_T≠null and b_T=null, or b_T≠null; the value 2 means at least two.

A state also stores the best attainable objective for selections producing it, initially zero at all-null state, or for counting a polynomial whose coefficients count such partial selection histories. Process endpoint events and assigned segments in order using the following transitions.

**Left endpoint of v, type T.** Either skip v (state unchanged) or select it. If no selected active interval of type T exists, set (a_T,b_T,w_T)=(v,null,0). Otherwise require both r(v)>r(a_T) and w_T=1; if either fails reject the selection branch. When both hold, replace (a_T,b_T,w_T) by (v,a_T,0). The previous second-largest and all earlier selected active intervals are now untracked; by the invariant and the witness bit they are already witnessed, and they all have right endpoints before the new second-largest. On a successful select branch add the vertex's weight (or 1 for unweighted UCT). For the counting polynomial multiply by z.

**Assigned maximal clique C at a segment.** Let F be its stored set of types. Sum the capped counts of these types, and distinguish zero, one, or at least two. Since C consists of the entire active sets of those types, the answer is exactly |S∩C| capped at two. If zero, reject. If one, there is exactly one type T with a_T nonnull and b_T null among F and all other active selected counts are zero. Its a_T is the unique selected member, so set w_T=1. If at least two, no witness is added and the state is unchanged. Process every clique assigned to that segment. Marking witness bits is deterministic, not a choice of which private clique to remember.

**Right endpoint of v, type T.** If v=a_T, require w_T=1 or reject. Then set (a_T,b_T,w_T)=(null,null,0). There cannot be another selected active interval of this type at that point, because a_T has greatest right endpoint among all selected active intervals and all other endpoints are distinct and earlier. If v=b_T, set b_T=null: all untracked selected intervals of that type have strictly smaller right endpoints, so none remain active. This interval is already witnessed by the invariant. In the remaining case leave the state unchanged: v was skipped or was an untracked already witnessed interval that expires before the tracked second. No future test can depend on the expired untracked vertex.

For two selection histories merging into the same state, retain the maximum total selected weight, and retain a predecessor for reconstruction. For counting instead add their coefficient vectors. Endpoint events require no history-dependent lookups, just state identities; the fixed graph and assigned cliques determine the next operation.

## 4. Correctness and running time

Inductively each accepted partial history has exactly the active state described above, and every forgotten selected vertex and every active non-top selected vertex has a previously processed private witness. At a selection event the lemma rules exclude no valid minimal transversal and maintain the invariant: old top is witnessed before it stops being top, all older active selected vertices expire before the new tracked second. At a clique event the capped count evaluates H and P exactly, and any marked witness remains valid for the final selection because every member vertex of that maximal clique is active at this segment and has already had its left endpoint processed. Thus future choices cannot enter that clique. At an expiry event the invariant and the fact that any clique containing v is assigned to a segment within I_v ensure rejection if and only if the still-unwitnessed departing top has no possible private witness. Earlier already witnessed untracked vertices do not affect future count tests except through whether a second active interval exists, precisely the maintained b_T. This proves both the exact interpretation and safe merging of histories.

After the last right endpoint, every surviving state is null, H holds for all maximal cliques, and every selected vertex has a private witness. Thus every accepting history yields a minimal clique transversal by (H),(P). Conversely any minimal clique transversal's sequence of select/skip choices obeys the lemma and passes every coverage and witness test, so its unique history is accepted. Optimizing over transitions gives an optimal witness. Counting histories counts every minimal clique transversal once, since a vertex's selection decisions uniquely specify it and witness updates involve no nondeterministic branch. The coefficient of z^k is its exact size-k count.

There are at most (2(n+1)^2)^t possible states: two vertex identities or null and one bit for each of t label types. The number of sweep operations is O(n2^t) after maximal clique preprocessing, each transition and state lookup taking polynomial overhead in n and t. Hence the total operation bound is f(d)n^{O(2^d)}. Rational vertex weights have polynomial bit size when added once per vertex. Integer count coefficients are at most 2^n, and the polynomial degree is at most n; coefficients can be stored explicitly. The factor for the input bit size is polynomial in both implementations. The algorithm is uniform in d because it constructs the state types and clique candidates directly from the input representation. Isolated vertices removed initially are restored to every output witness and to the recorded weight and size shift. This proves the theorem.

The exponent of this algorithm depends on d; Theorem 2 below establishes W[1]-hardness of unweighted UCT by this same parameter, even with representation supplied. The known interval-graph algorithms are not claimed as new; for d=1 their dedicated algorithms may be faster. Our result covers the full supplied-representation setting, including graphs not chordal, with weighted and counting extensions.

## 5. W[1]-hardness: functional relations and complement copies

The following parameterized reduction is independent of the upper-bound algorithm. It uses private group fallbacks and range penalties, ideas already present in the separate leafage hardness result [SL]. Its novel forcing step is needed because two endpoints of a single interval cannot directly encode all independent arm lengths of that construction. In particular two selected relation candidates could separately attain the desired minimum row and maximum column; complement copies and functional relations overcome this split-extreme issue.

**Theorem 2 (hardness).** Upper Clique Transversal is W[1]-hard parameterized by the simultaneous interval number even when a representation with d=O(p²) labels is supplied, where p is the number of colors of the source Multicolored Clique instance. Consequently the problem is in XP and W[1]-hard in the supplied-representation parameter. In particular it is unlikely to be FPT in that parameter unless FPT=W[1]. This concerns unweighted cardinality, not merely a weighted variant.

### 5.1. Abstract relation system

Let the source graph have p≥2 color classes. Index the vertices of color i by 0,...,N_i, padding with isolated vertices if needed to have N_i≥1. Every unordered color pair ij must have at least one edge, or the answer is no. Enumerate its edges by indices 0,...,D_{ij}. If there is exactly one edge, use two indices for it, so D_{ij}≥1; these are distinct formal indices representing that same actual edge. Let f_{ij,i}(a),f_{ij,j}(a) be the two endpoint indices of the edge indexed by a.

Create the following **anchor variables**, each taking an integer label in its indicated range:
- E_{ij} in [0,D_{ij}] for each unordered color pair;
- X_i and Y_i both in [0,N_i] for each color.

Order all E anchors first, followed by all X anchors and then all Y anchors. Thus every relation below connects an earlier anchor A with a later anchor B. Introduce one **relation group** for each of the following binary relations, consisting of the indicated list of ordered pairs:
- E_{ij} to X_i: (a,f_{ij,i}(a)) for all a.
- E_{ij} to Y_i: (a,N_i−f_{ij,i}(a)) for all a.
- E_{ij} to X_j and Y_j: the analogous two relations for the j-endpoint.
- X_i to Y_i: (a,N_i−a) for all a∈[0,N_i].

For a general anchor A write its domain [0,n_A], so n_A is at least one. Each relation between A and B is nonempty and lies in [0,n_A]×[0,n_B]. The abstract system has O(p²) anchors and relation groups. An assignment satisfying every relation is equivalent to a multicolored clique: all complement copies agree Y_i=N_i−X_i, and each E_{ij} chooses an actual edge whose two endpoint labels are the corresponding X values. Conversely any clique specifies such values. Our graph reduction will enforce the same conclusion even though a minimal clique transversal might select several candidates of one relation group.

### 5.2. Intervals, label types and endpoints

For each anchor A put two disjoint coordinate blocks L_A and R_A on the real line, in that order. All blocks of an earlier anchor precede all blocks of a later anchor. Each block has integer local marked positions 1,...,n_A, with a margin at each end and with all neighboring blocks separated by a nonempty gap. The local endpoint for value a∈[0,n_A] is a+1/2 in either block (after adding the block's offset). Thus a prefix ending there contains exactly the marked positions <=a; a suffix starting there contains exactly positions >a. The actual intervals will be open. A prefix and suffix with endpoints at different half-integers overlap exactly when the prefix endpoint is larger, and then their overlap contains at least one marked integer position. Endpoints 1/2 and n_A+1/2 are interior to the corresponding block.

Create one **candidate vertex** in the anchor group A for each a∈[0,n_A], represented by the interval starting at a+1/2 in L_A and ending at a+1/2 in R_A. For each relation group R joining earlier anchor A and later anchor B, create one candidate per listed pair (a,b), represented by the interval starting at a+1/2 in R_A and ending at b+1/2 in L_B. Each group is nonempty and all its candidate intervals have a common open subinterval in the gap between their two endpoint blocks. Candidate intervals are represented by these exact endpoints; labels determine which overlaps count as graph edges.

All labels described as distinct below are globally distinct, apart from the specified sharing. Each candidate carries its own group's label G_g. Thus the candidates of a group form a clique.

For a relation group R=(A,B):
- At R_A, the candidates of A are prefixes in this block, and those of R are suffixes. Give all candidates of both groups a common **comparison label** c_{R,A}.
- At L_B, the candidates of R are prefixes and those of B are suffixes. Give all candidates of those two groups a distinct comparison label c_{R,B}.

Only these two specified groups carry the relevant comparison label. At every comparison block also introduce two separate **reward labels**, one carried by all candidates of the prefix group only, and the other by all candidates of the suffix group only. These labels are unique to the comparison and side. For each anchor A give its candidates two further unique reward labels, one for its own L_A block and one for its own R_A block. These reward labels will make an anchor's selected range have a cardinality penalty.

Candidate labels are now fully specified: group label, comparison labels for their incident comparisons, reward labels for their own side of such comparisons, and in an anchor its two internal reward labels. No other labels are on candidates.

We next add three kinds of local marker gadgets. Their labels are chosen so intersections not explicitly specified never create adjacencies. Write C for the total number of candidate vertices over all anchor and relation groups, and set M=C+1. Fix a large integer P to be specified after counting reward markers.

### 5.3. Marker gadgets

All markers at a given integer position p may be placed in tiny open intervals within (p−1/4,p+1/4), avoiding all half-integer candidate endpoints. Every candidate is therefore active at p if and only if it contains the whole marker interval. For markers sharing the same labels at the same position, choose disjoint tiny intervals. Different labels need no spatial separation. The following constructions use only constantly many new labels per anchor, relation or comparison, not per position or candidate.

**(a) Reward markers.** For every reward label of the preceding section, and every marked integer point in its designated block, put M distinct pairwise-disjoint tiny intervals at that point. Each reward marker has exactly that single reward label. It is adjacent exactly to candidates of the designated group active at that position, and to no other marker. Its candidate neighbors form a clique as they all have the reward label and contain the marker interval. Hence the marker has exactly one maximal clique containing it, namely itself and its candidate neighbors. This remains true if no candidate is active there (singleton maximal clique). In every minimal clique transversal a reward marker is selected iff none of its candidate neighbors are selected: it is forced by coverage in that case, and otherwise has no private clique and cannot be selected.

This rule applies both to the comparison reward labels (prefix and suffix counted separately) and to an anchor's two internal reward labels.

**(b) Constraint markers and penalty leaves.** For each of the two comparisons of each relation, put one constraint marker at every marked position p of that comparison block. It carries the corresponding comparison label c and one new label F_c, unique to that comparison and not carried by candidates. The marker intervals for the same c at different positions are disjoint. Inside each such interval put P pairwise disjoint tiny open intervals, each carrying only F_c. They are its private penalty leaves. Thus each leaf is adjacent only to its own marker. Leaves belonging to different markers of the same comparison are disjoint, and all other comparisons use different labels.

The maximal cliques containing the constraint marker are its P individual marker-leaf edges and the clique consisting of the marker and all candidates from the two comparison groups active at p. The candidate set in this comparison clique is nonempty: one of the two groups is a full-domain anchor, and it has a candidate whose prefix covers all points (a=n_A) or whose suffix covers all points (a=0), as applicable. All those candidate neighbors are pairwise adjacent by the comparison label. Leaves have no candidate label. No further neighbors exist. Thus the comparison clique is indeed maximal, and each marker-leaf edge is maximal. A minimal transversal either selects this marker and none of its P leaves (selecting any leaf too would make that leaf redundant), or selects no marker and all P leaves (forced by the edges). In the latter case the corresponding comparison clique must be hit by a selected candidate of one of the two groups at p.

**(c) Group fallback and suffix singletons.** Within a common open subinterval of all candidates of group g, place a tiny open interval z_g with labels G_g and one new fallback label F_g, distinct for each group and from all F_c. Inside z_g put P pairwise disjoint tiny intervals with only F_g. Each such leaf is adjacent only to z_g, and z_g is adjacent to every candidate of group g and no other candidate. It is irrelevant if other candidate groups happen to overlap physically, as they have no matching group label. The maximal cliques containing z_g are its P individual leaf edges and z_g plus all candidates of g. The latter clique is maximal because no outside vertex is adjacent to z_g and to all of that nonempty candidate set. A minimal transversal selecting z_g chooses none of its P leaves; a transversal not selecting it is forced to choose all P leaves and at least one candidate from group g.

These three constructions use, together with the group and comparison labels, O(p²) labels. They give a valid d-simultaneous interval representation simply by listing each interval and its label set. Tiny intervals and their subdivided private leaf intervals can be chosen with rational endpoints of polynomial binary length by equal subdivision of the fixed rational margins. Every construction is explicit and deterministic.

**Exhaustion of maximal cliques.** The cliques just listed exhaust all maximal cliques. A clique containing some marker or leaf is contained in one of the displayed maximal cliques by its explicit neighborhood. A candidate-only clique using just one group is contained in that group's z_g clique. If it uses more than one group, it must use exactly one anchor group and one relation group incident to that anchor. In fact distinct anchors do not share any candidate labels, and distinct relation groups do not share any candidate labels, whereas an anchor and relation share exactly their comparison label at one of the anchor's two blocks. Thus three distinct groups cannot form a candidate clique. All intervals of a mixed clique have a common interval intersection by the Helly property. The anchor interval and relation interval overlap only in their specified comparison block, where they act as opposite prefix/suffix. The common intersection, if nonempty, lies between two distinct half-integer endpoints and contains at least one marked integer position p. Consequently the clique extends by the constraint marker placed there, with the common comparison label. No candidate-only clique can be maximal. This proves exhaustion, including cases of equal endpoints: intervals with a prefix endpoint equal to a suffix endpoint have no open overlap.

### 5.4. Objective accounting

There are g groups in total (anchor and relation groups). Let H be the total number of constraint markers, and let R_tot be the total number of reward marker vertices, all determined by the representation scheme without P. More explicitly R_tot=M times the sum of the sizes of all reward label blocks, counting each side and internal anchor block separately. Choose

  P=R_tot+C+2.

All these numbers are polynomial in the source graph size. Put the ideal penalty-leaf count B_0=P(H+g). In a minimal transversal, if any constraint marker or group fallback is selected, the total contribution from these gadgets (their centers and leaves) is at most B_0−(P−1). The remaining contributions are at most R_tot+C, so such a transversal has size at most

  B_0−(P−1)+R_tot+C = B_0−1.                         (A)

Thus any transversal of cardinality at least B_0 must have every group represented by some selected candidate, must include all penalty leaves, and must have every comparison position covered by selected candidates. No constraint marker or fallback is selected.

Consider such a minimal transversal. In a comparison block, let a be the maximum endpoint label among selected prefix-group candidates, and b the minimum endpoint label among selected suffix-group candidates. Both exist because all groups are represented. The selected prefix candidates cover exactly positions <=a, and the suffix candidates cover exactly positions >b. The constraint markers are unselected, so every position must be covered by some selected candidate. This is equivalent to a>=b (the marked positions exactly 1,...,n with integer labels in [0,n]). The two reward labels count the uncovered positions of the prefix and suffix groups separately. By the reward-marker rule, their total selected reward contribution is exactly

  M[(n−a)+b] = M[n−(a−b)] <= Mn.                     (B)

Equality holds exactly when a=b.

For any anchor A, let l_A and u_A be the minimum and maximum label of its selected candidates. Its internal reward markers on L_A are covered by suffixes beginning at the selected labels, so precisely l_A positions are uncovered; those on R_A are covered by prefixes ending at those labels, so n_A−u_A positions are uncovered. The internal reward contribution is exactly

  M[n_A−(u_A−l_A)] <= Mn_A.                          (C)

Equality holds iff all the selected candidates of that anchor have the same label. There is only one anchor candidate for each label, so it then selects exactly one.

Define S_* to be the sum of the block sizes n over all comparisons (one per comparison; its two reward labels together have maximal reward Mn, not 2Mn), plus Σ_A n_A over anchors (two internal labels together yield maximal reward Mn_A). Set the threshold

  K=B_0+M S_*+g.

If a minimal transversal has size at least K, (A) rules out any selected penalty center. Equations (B)–(C) bound its reward total by M S_*. If any inequality in them is strict, loss is at least M because all label values are integers. The candidate contribution is at most C, so the total would be ≤B_0+M S_*−M+C=B_0+M S_*−1<K. Therefore every inequality is an equality. All anchors select exactly one candidate, denoted a_A. Furthermore for each relation R=(A,B), the selected candidate rows and columns satisfy

  min selected row = a_A,     max selected column = a_B.       (D)

Indeed the comparison at R_A uses anchor-prefix max a_A and relation-suffix min row, and the comparison at L_B uses relation-prefix max column and anchor-suffix min a_B. We make no assumption that the relation group selects only one candidate, which would be an invalid inference from these equalities for arbitrary relation lists.

### 5.5. Functional and complement enforcement despite split extremes

For relation R from X_i to Y_i every candidate pair is (a,N_i−a). The maximum selected column is exactly N_i minus the minimum selected row, even if several candidates are selected. Equation (D) proves a_{Y_i}=N_i−a_{X_i}.

Next let A=E_{ij}. In its relation to X_i all candidate pairs are (a,f_{ij,i}(a)). By (D) there is a selected candidate with row a_A (the smallest selected row), and its column f_{ij,i}(a_A) is at most the largest selected column a_{X_i}. Applying the same argument to the distinct relation to Y_i gives N_i−f_{ij,i}(a_A) ≤ a_{Y_i}=N_i−a_{X_i}. Therefore f_{ij,i}(a_A)=a_{X_i}. The two relations to X_j and Y_j give f_{ij,j}(a_A)=a_{X_j}. Thus the selected edge index of every E_{ij} is an actual source edge between the selected color vertices. Its existence follows from the original enumerated edge list; duplicate index for a sole edge causes no issue. The extracted original vertices form a multicolored clique.

Conversely suppose the source has a multicolored clique. Choose each anchor candidate according to its vertex/edge-index values and complement values. For every relation group choose exactly one candidate corresponding to the satisfied relation pair, which exists by construction. Do not choose any constraint marker or fallback. Choose all B_0 penalty leaves, and choose every reward marker having no selected candidate neighbor. The group cliques are covered because each group has exactly one chosen candidate. Each comparison position is covered because at each comparison the prefix and suffix selected endpoints have equal labels. Reward cliques are hit by the selection rule and all penalty leaf edges are hit. By the exhaustive maximal-clique classification, this is a clique transversal. It is inclusion-minimal: each chosen candidate has its group clique (with unselected fallback and no other chosen candidate in that group) as private witness; each penalty leaf has its center-leaf edge; each chosen reward marker has its unique clique private by definition. Its cardinality is precisely B_0+M S_*+g=K because all rewards saturate and exactly one candidate per group is chosen.

This proves the reduction in both directions.

### 5.6. Size, parameter and source scope

The candidate count C is O(total number of anchors' domain entries plus relation lists), polynomial in the Multicolored Clique instance. There are O(p²) comparisons and groups, and each block size is bounded by the number of graph vertices or edges (after at most constant padding). M=C+1, R_tot is polynomial, and P=R_tot+C+2 is polynomial. The total number of vertices, interval endpoint bits, and explicit graph edges are polynomial in the source instance. Unweighted threshold K is an integer of polynomial bit length. The number of labels consists of:
- 2 per group (group and fallback);
- 4 per comparison (comparison, penalty, two side rewards);
- 2 per anchor for internal rewards.
Thus d=O(p²) with supplied representation. The parameterized reduction is valid even if the true minimum simultaneous interval number is lower. The source may be restricted to p≥2 and nonempty domains and nonempty edge sets across color pairs; the latter are readily handled, else map to a fixed no-instance.


## 6. References and source status

[JLN] Lars Jaffke, Paloma de Lima, Amir Nikabadi, *Upper Clique Transversal on Interval Graphs and Beyond*, MFCS 2026, LIPIcs 386:99, DOI 10.4230/LIPIcs.MFCS.2026.99, actual full https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.99/LIPIcs.MFCS.2026.99.html . Sec.5 Open Question 2 asks XP and W[1]-hardness given simultaneous interval representation. Both the XP and W[1]-hardness portions are established here.

[BC+] Jesse Beisegel, Nina Chiarelli, Ekkehard Köhler, Martin Milanič, Peter Muršič, Robert Scheffler, *The simultaneous interval number: A new width parameter that measures the similarity to interval graphs*, SWAT 2024, LIPIcs 294:7, DOI 10.4230/LIPIcs.SWAT.2024.7, arXiv:2404.10670. Actual PDF https://drops.dagstuhl.de/storage/00lipics/lipics-vol294-swat2024/LIPIcs.SWAT.2024.7/LIPIcs.SWAT.2024.7.pdf pp.5,11 directly establishes representation definition and maximal clique enumeration with pairwise-intersecting types. This is explicitly credited.

[MU] Martin Milanič, Yushi Uno, *The Upper Clique Transversal Problem: Hardness and Algorithms*, arXiv:2309.14103, https://arxiv.org/abs/2309.14103 .

Related reported W[1]-hardness of UCT parameterized by *solution size* appears in arXiv:2610.04917; it does not by itself prove hardness in simultaneous interval number, a different parameter. The positive strongly chordal/leaf-power UCT rank-polynomial companion uses beta-acyclic hypergraph counting; the present proof is independent of that method.

[SL] Blake Stone, *Upper Clique Transversal Parameterized by Leafage: Hardness and an Exact Algorithm*, December 30 2026, immutable https://github.com/blakestone-x/math/blob/811893f6377b2b922a89f043a409876ad4beb64e/Graph-Algorithms/JaffkeDeLimaNikabadi-UpperCliqueTransversal-LeafageW1HardXP-20261230/manuscript.tex . Earlier leafage hardness exploits simultaneous independent prefixes and suffixes on separate subdivided-star arms with private groups. The present interval representation cannot reproduce each candidate's arbitrary arm-length vector: only two actual endpoints are available. The functional/complement relation step is exactly what permits the stronger representation restriction. We explicitly credit the earlier fallback and range penalty technique. These two parameters are not identified, and the earlier result itself did not claim simultaneous interval number.

## 7. Exact finite diagnostic and internal verification

Companion file `FunctionalComplementExactDiagnostic.js` (6,304 bytes) was executed successfully in V8. It independently constructs the actual open interval and label representation with reduced marker multiplicities M=P=2 purely for finite maximal-clique checking (not testing the large-penalty threshold). Exact Bron–Kerbosch enumeration on all 15 nonempty 2×2 edge lists and four additional three-color instances gives 19 graphs, 4,293 vertices and 3,711 maximal cliques; every enumerated clique exactly equals a displayed marker or leaf clique. Separately it checks every one of the 3,375 triples of nonempty edge lists on three two-vertex color classes, 194,400 edge-anchor checks. The complementary-functional constraints agree exactly with true endpoint matching, and the resulting feasibility agrees with the source clique predicate (2,397 yes instances). Two standalone split-extreme false-positive cases are explicitly exercised and eliminated by the complementary condition. These finite checks complement, but do not replace, the general proof and objective algebra.

Independent cold HARD by prior and discovery reviewers on the original 16,082-byte XP proof and 20,539-byte W[1]-hardness proof. Direct [JLN] actual Open Question 2, [BC+] representation and maximal-clique enumeration and [SL] immutable own prior actual LaTeX directly checked. [SL] explicitly distinguishes leafage from simultaneous interval number and has no per-type sweep or functional-complement reduction; prior methods are credited. Current adjacent solution-size hardness and directed-path hardness are distinct. Root independently cold HARD both original proofs, confirming witness sweep and functional-complement reduction including maximal-clique exhaustion, all penalties, endpoint extrema, parameter and padding. Prior live full raw WRS 14,045/AIRR 5,295 simultaneous interval/UCT title and abstract aliases zero; current primary JLN and SWAT sources and adjacent solution-size hardness only. Own fresh tree 811893f6377b2b922a89f043a409876ad4beb64e checked: earlier leafage result [SL] explicitly distinguished and credited, no exact simultaneous-interval match. Final scoped GREEN. The exact code is a separate 6,304-byte self-contained diagnostic, not an exhaustive proof of the infinite theorem.
