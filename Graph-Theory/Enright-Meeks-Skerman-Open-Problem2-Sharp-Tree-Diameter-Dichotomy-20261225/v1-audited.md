# Singleton temporal ordering on trees is NP-complete: an exact answer to the 2021 Enright–Meeks–Skerman question

**Status:** Candidate complete proof for independent mathematical review. Priority provisional; not Lean-verified or externally reviewed. Date: December 25, 2026.

## Abstract

Enright, Meeks and Skerman (J. Comput. System Sci. 115, 2021, pp. 169–186) ask whether Singleton Min-Max Reachability Temporal Ordering is NP-complete on trees. We give an affirmative answer even for trees rooted at a vertex whose distance to every other vertex is at most three (hence diameter at most six). The reduction is from strongly NP-complete 3-PARTITION. Its intermediate mechanism is a nonpreemptive sequencing problem with monotone processing times and completion-dependent increasing rates. A discrete Abel-summation inequality forces exact groups of equal weight. Each job is realized by a depth-two rooted tree of stars, using the equivalence of temporal reachability with information exchange in reverse edge order. The construction uses only ordinary tree edges, each assigned a distinct time; it does not use the grouped edge-times already treated in the source. The reduction is polynomial on the strongly NP-complete bounded-integer instances of 3-PARTITION.

## 1. Source and statement

Jessica Enright, Kitty Meeks and Fiona Skerman, “Assigning times to minimise reachability in temporal graphs,” Journal of Computer and System Sciences **115** (2021), 169–186, DOI https://doi.org/10.1016/j.jcss.2020.08.001, author preprint https://arxiv.org/abs/1802.05905 (v4), §2.3.2, Open Problem 2 (preprint p. 15), explicitly asks whether their singleton min-max temporal ordering problem is NP-complete restricted to trees. The journal PDF is also publicly hosted at https://uu.diva-portal.org/smash/get/diva2%3A1499108/FULLTEXT01.pdf. They prove exact algorithms parameterized by maximum permitted reachability or maximum degree in trees, plus tree approximation results; they distinguish the unrestricted singleton question from the already-hard general problem with grouped times.

**Definition.** Given a finite simple undirected tree T and integer k, assign its edges pairwise distinct integer times 1,...,|E(T)|. A vertex v reaches w if a path from v to w has strictly increasing edge times. The length-zero path counts v itself. The decision problem asks whether some ordering has maximum reachability-set size at most k.

**Theorem 1.** This decision problem is NP-complete even for trees admitting a root of eccentricity at most three.

Membership in NP: an edge permutation is a polynomial-size certificate; scan the edges in increasing order separately for each starting vertex, adding the other endpoint whenever one endpoint is already reachable. This computes the reachable vertices, since one may traverse a newly encountered edge if and only if one can reach its endpoint using earlier edges. It uses O(|V||E|) elementary operations for all starts. Equivalently one can directly check unique tree paths.

## 2. A strongly NP-hard integer sequencing problem

We reduce from the standard strongly NP-complete 3-PARTITION problem (Garey–Johnson 1979, Computers and Intractability, problem SP15). Its input consists of positive integers a_1,...,a_{3m} and B with m≥1, B/4<a_i<B/2, sum a_i=mB. The question is whether the items partition into m groups each summing to B; the strict inequalities force exactly three items in each group. Strong NP-completeness permits restricting B to a polynomial bound in m (equivalently unary-size integer inputs).

Let D_0=0 and D_j=Bj(j+1)/2 for 1≤j≤m. On a single machine, a job of weight a at integer start time t≥0 has processing time p_a(t)=j a, where j is the least index 1≤j≤m with

    t + j a ≤ D_j.                                           (1)

If no index works, it cannot be scheduled. Thus the feasible start domain is exactly 0≤t≤D_m−m a: indeed thresholds T_j=D_j−j a increase strictly with j because T_j−T_{j−1}=jB−a>0. On its domain p_a(t) is nondecreasing. The schedule processes all jobs once, without overlaps, starting at time 0, with each subsequent start equal to the previous completion (nonidle). It must finish by D_m.

**Lemma 2.** Such a schedule exists if and only if the 3-PARTITION instance is positive.

*Forward implication.* In any feasible schedule, a job using rate j (processing time j a) completes in (D_{j−1},D_j]. For j≥2, if it completed by D_{j−1}, then t+(j−1)a < t+j a ≤D_{j−1}, contradicting minimality in (1); for j=1 the positive completion is above D_0=0. Thus rate is exactly completion bucket. Let w_j be the total item weight of jobs completed in bucket j, and W_j=sum_{l≤j}w_l, W_0=0. All jobs completed by D_j form a prefix of the sequence, because each job has positive duration and there is only one machine. Their total processing time is at most D_j. The Abel identity gives

    j W_j − sum_{l=1}^{j−1} W_l
      = sum_{l=1}^j l w_l
      ≤ D_j = B j(j+1)/2.                                  (2)

Induction yields W_j≤jB: the case j=1 follows from (2); using W_l≤lB for l<j yields jW_j≤B j(j+1)/2+B j(j−1)/2=Bj². At j=m every job is complete and W_m=mB, so (2) forces

    sum_{l=1}^{m−1} W_l ≥ Bm(m−1)/2.

The individual upper bounds give the reverse inequality and hence W_l=lB for all l. Consequently w_j=B for every bucket. The corresponding disjoint groups solve the original instance.

*Reverse implication.* Given groups each of weight B, schedule them in sequence j=1,...,m, each group in arbitrary internal order. Inductively group j starts at D_{j−1}. Every job in that group, after prior jobs in that group, can use rate j since accumulated group processing is at most jB=D_j−D_{j−1}. It cannot use any smaller rate h<j because t≥D_{j−1}≥D_h and positive processing makes t+h a>D_h. It therefore uses rate exactly j. The group finishes at D_j. At the end the schedule finishes at D_m. This proves the lemma.

Everything in this intermediate problem is integral and explicitly bounded by a polynomial in m and B. No prior hardness result for time-dependent machine scheduling is necessary. Classical single-machine step-deterioration literature addresses related models; our exact processing rules and short 3-PARTITION reduction are included rather than assuming a black-box complexity assertion.

## 3. Information exchange and reverse temporal reachability

In a tree, give each vertex an initial distinct label (its own vertex). Consider an arbitrary permutation of the edges in an auxiliary forward order. At the moment an edge uv is processed, both endpoints replace their current label sets by the union of those sets; labels once learned are never forgotten. Define the load of a vertex as its current number of labels.

The final labels at a vertex v are exactly the vertices that can reach v along edges of strictly increasing forward times. To prove this, induct along the edge order: at a new edge, a label can be transported across that edge precisely if its source reached the prior endpoint earlier. The update is simultaneous and no other labels change. Any such transport is a temporal walk; in a tree, it cannot repeat an edge because each edge is used once, and a walk repeating a vertex would contain a cycle or repeat an edge. Thus transport is along a path. Reversing the order transforms incoming paths into outgoing paths with strictly increasing reversed times. Consequently the decision problem is equivalent to seeking a forward exchange permutation with every final load≤k.

There is also a crucial additivity property. When an edge is about to be processed, deleting that edge separates the tree into two components; before this unique exchange no label can cross that cut. The endpoint label sets are therefore disjoint, so each new endpoint load is exactly the sum of their preceding loads. This justifies all integer load calculations below. The same fact applies regardless of how other edges have been interleaved. Since loads are nondecreasing, the bound on final loads implies the bound at every intermediate exchange.

## 4. A depth-two rooted job gadget

Set the common target load to

    k=D_m+1.                                                (3)

For each item a, create a hub vertex v adjacent to a common central root o. Let

    b=m a−1.

Add b distinct neighbors c_1,...,c_b of v, called the star centers. Attach L_r private leaves to c_r, with

    L_r=k−1−d_r,

where the integer deadlines d_r are defined for 1≤r≤b by

    d_r=r                        if r<a,
    d_r=r+T_{j−1}+1              if (j−1)a≤r<j a, 2≤j≤m,    (4)

and T_j=D_j−j a as above. These ranges partition 1,...,ma−1, including the possibly empty initial range if a=1. If b=0 there are no star centers and the formula is vacuous. The deadlines are positive, nondecreasing (indeed strictly increasing), and d_r≥r. They are at most D_m=k−1: for the initial range d_r≤a−1<D_m, and in each subsequent range,

    d_r ≤ j a−1+D_{j−1}−(j−1)a+1
        = D_{j−1}+a
        < D_j ≤ D_m.

The strict inequality uses a<B/2≤jB. Hence L_r is a nonnegative integer. Each center may have its own leaves but no others. All item gadgets share only o.

Suppose that when the hub edge ov is processed (the only exchange connecting this gadget to the rest of the tree), the central root's preceding load is x≥1. In terms of the scheduling time, x=t+1. We analyze exactly the least possible preceding load of v, subject to every vertex of this gadget having final load≤k. Only the scalar x matters, not the labels themselves, by the tree cut property.

**Lemma 3 (job-gadget identity).** The gadget admits an exchange ordering compatible with this value x if and only if

    x≤k−1−b=D_m−m a+1.                                     (5)

When this holds, the smallest preceding load of v at its edge ov is exactly p_a(x−1), where p_a is (1). Its ordering can be realized without any interaction with other gadgets except the single edge ov.

*Necessity of (5).* The hub initially has its own label. It gains x labels across ov and at least one label from each of its b star neighbors at their respective exchanges (the star center's own label). All these contributions are pairwise disjoint, again because the corresponding edge is their only cut connection to v. Thus its final load is at least 1+x+b. The requirement that this be≤k yields (5).

*Star deadlines.* At the exchange vc_r, let y be v's preceding load. Every private leaf of c_r sends exactly its own singleton label when its unique incident edge is used, irrespective of the leaf's time. The center's own label, all those leaf labels, and the y labels obtained from v belong to disjoint sets. Its final load is therefore exactly 1+L_r+y. It is at most k if and only if y≤d_r.

*Lower bound on the hub's preceding load.* Fix any feasible ordering. Among the b star edges incident to v, let ℓ be the number processed before ov. Enumerate the star exchanges in their actual chronological positions p=1,...,b, ignoring ov. The preceding load of v at star position p is at least p if p≤ℓ, and at least x+p if p>ℓ: the vertex's own label, at least p−1 labels from earlier stars, and (in the latter case) the disjoint x labels from o. Set M(x)=max({r∈{1,...,b}:x+r>d_r}∪{0}). Necessarily ℓ≥M(x). Otherwise some r>ℓ has x+r>d_r. In the nondecreasing list of deadlines, the first r centers all have deadlines≤d_r. They occupy r distinct chronological star positions, so at least one occupies a position p≥r>ℓ. Its necessary input load is y≥x+p≥x+r>d_r≥its deadline, contradiction. In particular the preceding hub load at ov is at least 1+ℓ≥1+M(x).

*Construction attaining the lower bound.* Process the star edges in increasing order of r, putting the first M(x) before ov and all others after. Process all private leaf edges of each c_r only after its own edge vc_r. Then each c_r sends exactly one label (its initial label) to v at vc_r. The preceding input load y at position r is exactly r when r≤M(x), or x+r afterward. In the first range y≤d_r since d_r≥r. In the second range y≤d_r by the definition of the maximum M(x) (no larger index violates). Every star center's final load is≤k by its deadline. Each private leaf receives at most its star center's final load, since at the leaf exchange both endpoint loads become equal and the center only gains labels afterward. The hub final load is 1+x+b≤k by (5); its preceding load at ov is exactly 1+M(x). This establishes realizability and optimality of this scalar load.

*Evaluation of M(x).* In the first range r<a, x+r>d_r=r for every x≥1; thus all a−1 initial indices, if any, are in the maximum. In the range (j−1)a≤r<j a, (4) gives

    x+r>d_r   iff   x>T_{j−1}+1   iff   t=x−1>T_{j−1}.

The thresholds T_j increase strictly. If x satisfies (5), t≤T_m. Let j be the least index with t≤T_j. Then exactly the initial range and subsequent ranges through rate j violate; M(x)=j a−1, including j=a=1 with empty range and M=0. Therefore 1+M(x)=j a=p_a(t). This proves the gadget identity.

## 5. Assembly of the reduction

The constructed tree has one center root o, one hub v_i adjacent to o per item a_i, b_i=m a_i−1 star centers adjacent to v_i, and each center has the specified private leaves. Every vertex is at distance at most three from o; it is a finite simple tree.

If there is a positive scheduling instance, process the edges ov_i in the order of the jobs, realizing each gadget as in Lemma 3. Explicitly, before processing ov_i, process all its required early star edges; after ov_i, process the remaining star edges. All leaf edges can be postponed until all ov_i edges have been processed, since they only need to follow their own star edge and they do not affect o or v_i after that exchange. Start with o's load 1. At each hub exchange, the root's preceding load x grows by exactly p_{a_i}(x−1). Thus its load is always one plus the current scheduling time; the scheduling feasibility (1), (5) allows each step. When all jobs finish by D_m, the root final load is at most D_m+1=k. Every gadget's loads obey the same bound by Lemma 3. Reverse the full exchange permutation to obtain an acceptable temporal ordering.

Conversely suppose a temporal ordering has every reachability-set size≤k. Reverse it to a feasible exchange ordering. Extract the order of the hub edges ov_i, and let x_i be o's preceding load at each such edge. The central root starts with load 1 and learns nothing except at the hub exchanges. By Lemma 3, x_i−1 is in the feasible start domain for p_{a_i}, and the amount o gains is at least p_{a_i}(x_i−1). Now process these same jobs consecutively, with exact minimal processing times p at the scheduling time t_i starting at t_1=0. Inductively t_i≤x_i−1. Indeed, both the job feasible domain and p_a monotonicity follow from (1); hence t_i≤x_i−1 implies the job is feasible and p_a(t_i)≤p_a(x_i−1). The next scheduling start is no greater than x_i−1 plus the amount o actually gained, which equals the next root load minus one. The final scheduling completion is at most final root load minus one≤k−1=D_m. Lemma 2 produces a 3-PARTITION solution.

This proves exact instance equivalence.

## 6. Size, full decision reduction and boundaries

Number of star centers is

    sum_i b_i = m sum_i a_i−3m = m²B−3m ≤ m²B.

Each has at most k−1=D_m= Bm(m+1)/2 private leaves. There are 1+3m hubs and root. Hence total vertex number is at most

    1+3m+m² B(1+D_m)=O(m⁴ B²).

All labels, deadlines and leaves can be produced using polynomial arithmetic and explicit enumeration, and k has polynomial bit length. Restrict the base 3-PARTITION problem to the strongly NP-complete polynomially bounded B family; the construction is a genuine polynomial-time many-one reduction, not merely pseudopolynomial on unrestricted binary numbers. Membership in NP was verified in §1. Theorem 1 follows.

The proof applies to m=1 as well, although such instances are trivially positive; strong hardness uses unbounded m. Zero star counts and zero leaf counts are covered by the convention for an empty maximum. The tree may have smaller eccentricity in small instances, but always at most three. Vertex reachability includes the initial vertex, as in the source (the +1 in (3) is essential). There are no simultaneous labels, parallel edges, directed arcs, weighted vertices or edge-class restrictions. Every distinct edge may receive an arbitrary unique time. We make no claim about trees of diameter at most five, bounded maximum degree (already tractable for fixed degree), or particular approximation factors.

## 7. Prior art and scope

The source's result is different from the general grouped-edge version, which it proves hard on trees, and from their singleton FPT result when k or maximum degree is the parameter. The authors explicitly leave singleton arbitrary-degree trees as Open Problem 2. The source is available through the DOI and arXiv v4; the publisher landing page indexes the same text. Our earlier related candidate solutions address Conjecture 1 (FPT with combined treewidth and reachability) and the separate §4 arbitrary-list-times question on directed acyclic graphs; those statements do not imply this theorem. This proof gives the exact unrestricted-degree singleton tree complexity, and the radius-three restriction.

The standard information-exchange interpretation is an elementary equivalence; we give its full proof and do not assert priority for gossiping interpretations. The choice of discrete processing law (1), the exact cumulative-weight argument (2), and the tree-star realization are the operative parts of this proof. Time-dependent sequencing with step deterioration is an established subject, e.g. T. C. E. Cheng and Q. Ding, “Single machine scheduling with step-deteriorating processing times,” Eur. J. Oper. Res. (2001), publisher record https://www.sciencedirect.com/science/article/abs/pii/S0377221700002848. We do not claim novelty for such scheduling models generally; the specific rules and reduction here are proved directly.

Priority checks performed December 25, 2026: the primary article §2.3.2 and published DOI were inspected. Indexed searches for the exact phrase “Singleton Min-Max Reachability” together with trees/NP-complete/open and author names, and for “Min-Max Reachability Temporal Ordering” trees polynomial/exact showed the original paper and its repository copies but no subsequent exact singleton-tree hardness theorem. A companion direct World Research State source/title/fulltext query from another worker found no exact match for arXiv1802.05905 or the title “Assigning times to minimise reachability in temporal graphs” (separate specific Q2 query requested). Direct LeftToSolve exact arXiv ID query gives 39 fuzzy results, none the exact source according to the earlier fully screened same-query receipt; current author-triple query gives three unrelated results; broader title and keyword queries have substantial fuzzy noise, so they are not proof of absence. Scope and priority remain provisional until independent review and further literature scrutiny; no external contact was made.

## 8. References

1. J. Enright, K. Meeks, F. Skerman, Assigning times to minimise reachability in temporal graphs, J. Comput. System Sci. 115 (2021), 169–186. DOI 10.1016/j.jcss.2020.08.001. arXiv:1802.05905v4.
2. M. R. Garey, D. S. Johnson, Computers and Intractability: A Guide to the Theory of NP-Completeness, W. H. Freeman, 1979, SP15 (3-PARTITION).
3. T. C. E. Cheng, Q. Ding, Single machine scheduling with step-deteriorating processing times, European Journal of Operational Research (2001), as contextual scheduling prior.

