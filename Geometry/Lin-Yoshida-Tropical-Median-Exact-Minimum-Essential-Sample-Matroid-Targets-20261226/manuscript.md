# Exact minimum essential sample sizes for prescribed tropical medians on matroid ultrametric spaces

Candidate strengthening, 26 December 2026, of Lin–Yoshida Conjecture23 inverse ultrametric theorem exact16625B SHA9b01c05174a07bc0b68ef8a04a414abc9f97b32e4b045640d53530a8444dd379. Primary Lin–Yoshida arXiv1604.04674v3 Prop10 and preceding question u(n) ask smallest essential ambient sample attaining a unique median; this companion treats prescribed targets constrained to finite loopless matroid ultrametrics and obtains exact optimal cardinality, generalizing the parent's at most |E| construction. The recent inverse-location work Sabol–Yoshida, arXiv2606.27503 (25 June 2026), directly inspected §4 primal/dual inverse formulations, optimizes weight and data perturbations by LP to make prescribed optimal points or flows; no matroid occurrence in that source, not the present minimum-cardinality essential unique-median problem. Sabol–Barnhill–Yoshida–Miura symmetric median polytropes and Cox–Sabol–Talbut–Yoshida forward matroid median existence are prior as in main. We claim no novelty in general convex directional derivative machinery. Focused literature and live repository exact target/source queries no matching minimum-sample theorem before derivation; novelty provisional. Not another independent resolution of Conj23.

## 1. The theorem

Let M be finite loopless matroid of rank r≥3, with nonempty ground set E, U_M={vectors whose circuit maxima are never unique}, quotient modulo constants. For w∈U_M define m_M(w) as the minimum number of distinct classes in a finite essential sample in U_M/R1 having unique Fermat–Weber point w in the full ambient R^E/R1. Essential means no sample point is a median after its removal, as in Lin–Yoshida. Samples of size1 not relevant; all our samples contain at least3 distinct classes.

(a) For **every nonconstant target w** (not the constant class in quotient), m_M(w)=3. The three data may be chosen arbitrarily close to w, and the objective F satisfies global error bound F(x)−F(w)≥d_tr(x,w).
(b) For constant target w, m_M(w) is exactly the following finite combinatorial invariant: the least cardinality m of a **multiset** of nonempty proper flats P_1,…,P_m of M satisfying for every proper nonempty S⊊E,
     # {i:P_i∩S≠∅} > # {i:E\S⊆ P_i}.                     (1)
Such a multiset exists (rank-one parallel classes partition E with at least3 blocks, giving parent theorem). Any feasible multiset gives m distinct sample classes by distinct arbitrarily small positive amplitudes, and sharp global error bound with coefficient≥1.
(c) In uniform matroid U_{r,N}, r≥3, full explicit value at constant target:
     m_{U_{r,N}}(0)=max(3, ceil(N/(r−1))).                   (2)
Thus optimal sample size can grow arbitrarily for fixed rank, but every nonconstant target requires exactly three. No assertion about a closed formula for invariant (1) in every nonuniform matroid. The rank1/2 impossible and central cases remain as classified in parent.

## 2. Exact directional characterization of unique ambient tropical medians

For any finite data classes v_i and proposed w let P_i = argmax_e(w_e−v_{i,e}), Q_i=argmin_e(w_e−v_{i,e}), nonempty. A direction z∈R^E gives
 d_tr(w+z,v_i)−d_tr(w,v_i) ≥ max_{P_i} z−min_{Q_i} z,
and equality for sufficiently small positive multiple tz in place of z: every nonactive finite-coordinate gap is strictly positive unless all coordinates tied, and finitely many such gaps permit t small enough that no inactive coordinate reaches optimum. Thus right directional derivative of F at w is
 D(z)=Σ_i[max_{P_i} z−min_{Q_i} z].
For nonempty proper set S define
 D(1_S)=# {i:P_i∩S≠∅}−# {i:Q_i⊆S}.                       (3)
Let distinct coordinate values of z be a_1<…<a_k. Write z=a_1 1+Σ_{j=2}^k (a_j−a_{j−1})1_{S_j}, with nested upper sets S_j={e:z_e≥a_j}. For every nonempty P, max_P z exactly decomposes by the same indicators of P meeting S_j; min_Q z decomposes by indicators Q⊆S_j. Constant cancels; hence D(z)=Σ_{j≥2}(a_j−a_{j−1})D(1_{S_j}). In particular D(z)≥d_tr(z,0) for all z iff every nontrivial S has D(1_S)≥1. This condition is necessary for unique ambient minimum: if D(1_S)<0, small positive direction lowers objective; if =0, a distinct nearby point attains same value. It is sufficient since global lower F(w+z)−F(w)≥D(z) and integer counts in (3) imply D(z)≥range z if strict positivity every S. Therefore unique unweighted ambient minimizer iff all indicator cuts have strict (3). This also proves the quantitative bound used below for all x, not merely a local derivative condition.

Essentiality is equivalent to target exclusion for any uniquely minimizing unweighted tropical sample with distinct data. If w is not itself any datum then a datum minimizing deleted objective would also minimize full, contradiction. Conversely if v_0=w, its P_0=Q_0=E contributes exactly1 to every proper nonempty cut. Uniqueness gives integer D_full(1_S)≥1, so D_deleted(1_S)=D_full−1≥0 for every S. By nested decomposition and global lower bound above, the deleted objective is minimized at w. This contradicts essentiality. This special consequence uses integer-cut derivatives of the unweighted tropical norm, not a general assertion about arbitrary norms or weights.

## 3. Nonconstant targets attained by three distinct nearby sites

Minimum3 in any metric for distinct input, triangle inequality makes two endpoints both minimizers. Let w nonconstant have k≥2 levels. For k≥3, partition the full level sets into any three nonempty groups, lower each group's entire coordinate set by common ε>0 smaller than all positive level gaps. Old order preserved and no level split, all sublevel sets still flats; data belong U_M. The blocks partition E, so parent partition lemma gives sharp unique ambient median and essentiality, all data differ from w.

For exactly two levels let F be nonempty proper low flat and T=E\F high plateau. Both have positive rank increment (flat F proper means rank F<r), summing r≥3. Either rank F≥2 or rank(M/F)≥2. Call corresponding coordinate plateau X (F or T), the other Y. In the loopless matroid on X (M|F or M/F), select two different rank-one parallel classes B1,B2. They are disjoint nonempty proper subsets of X, each flat of plateau minor. Define three sites by lowering coordinate blocks X, Y∪B1, Y∪B2 from w with common ε smaller than positive level gap. Every site belongs U_M: lowering a whole level preserves the chain; if X=F, B_i is a flat in restriction to the flat F (hence in M), so only possible added prefix is B_i; if X=T, F∪B_i is flat by contraction correspondence, so only added prefix that set. Coordinate order across plateaus preserved. The sites distinct from each other and w (all proper nonempty lowered sets; B1≠B2 disjoint).
The three P/Q pairs are exactly
 P0=X, Q0=Y;
 P1=Y∪B1, Q1=X\B1;
 P2=Y∪B2, Q2=X\B2.
For any nonempty proper S inspect intersections:
- S meets Y but not X: P1,P2 meet S, neither Q1,Q2 contained S since both nonempty in X; Q0 may be contained. D≥1.
- S meets both X,Y: all three P meet S. If S contains X, then S does not contain Y because proper; at most Q1,Q2 contained. If S does not contain X, its nonempty X-complement can lie in at most one of disjoint B1,B2, so at most one Q1 or Q2 contained, plus at most Q0. D≥1.
- S⊂X nonempty: Q0 not contained. If S=X, every P meets S, Q1,Q2 both contained => D=1. If S proper subset X, at most one of Q1,Q2 contained by disjointness of B1,B2. If neither contained, P0 already contributes1. If Q1⊆S then B2⊂Q1⊆S, giving P2 and P0, so D≥1 (similarly Q2).
Thus all cut inequalities and global bound hold by §2. Essentiality by data differing from w. This proof works for every finite loopless matroid rank≥3, no simplicity or connectedness, and refines parent existence to minimal sample size for every nonconstant target.

## 4. Constant targets: exact combinatorial minimum

Normalize w=0. Every essential unique sample excludes w by §2, so each P_i=minimum-weight set of nonconstant v_i is a nonempty proper flat by circuit/sublevel criterion. Q_i⊆E\\P_i. Thus (3)>0 implies (1), since replacing Q_i by E\\P_i weakens negative contribution. Conversely a feasible multiset (1) gives sites v_i=−ε_i 1_{P_i}, all ultrametric because P_i flat. Choose distinct positive amplitudes arbitrarily small; even if repeated flats, distinct classes. P_i/Q_i exactly as (1), hence unique ambient constant median, essential. Therefore (1) is exact for the original essential sample minimum. In uniform U_{r,N}, each proper flat size≤r−1. For S singleton, strict (1) forces every coordinate covered by some P_i, yielding m≥ceil(N/(r−1)); also m≥3. Partition N into m=max(3,ceil(N/(r−1))) nonempty blocks size≤r−1 (possible as N≥r≥3 and m≤N), each proper flat, then parent partition lemma attains. Thus (2) exact. No hidden additional hypothesis.

## 5. Scope and significance
The parent theorem establishes all prescribed rank≥3 matroid points attainable. Here exact three suffices universally away from the constant class; at the constant class a finite combinatorial invariant captures minimum exactly, with complete closed uniform-matroid formula. The integer-cut argument also independently proves sample exclusion for essential unique tropical medians. This is a finite unweighted symmetric range-metric result, not asymmetric, weighted/Fermat attraction-repulsion, or a stochastic genericity claim. Distinguish prior Sabol–Yoshida inverse perturbation LP and classical convex median optimality; no priority/peer review claim.
