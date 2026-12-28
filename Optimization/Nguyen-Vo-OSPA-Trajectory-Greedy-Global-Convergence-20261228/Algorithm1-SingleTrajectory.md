# Exact sharp approximation factor and failure of global convergence for OSPA trajectory greedy search

Two independent mathematical/source audits passed, Dec28 2026 UTC. No external review and historical priority remains provisional. This addresses single-trajectory Algorithm 1, not multi-object Algorithm 2 or Gibbs sampling.

## Source and priority

Tran Thien Dat Nguyen, Ba Tuong Vo, Ba-Ngu Vo, Hoa Van Nguyen, Changbeom Shim, The Mean of Multi-Object Trajectories, IEEE Transactions on Signal Processing 74 (2026), 531–544, DOI 10.1109/TSP.2026.3657434, arXiv:2504.20391v2 (18 Sep 2025), https://arxiv.org/html/2504.20391v2. Def1 Eq1 positive weighted Fréchet objective; Def2 finite arbitrary fragmented time supports, Def3 Eq2 OSPA trajectory metric; Eq3–6 unit weights; Prop3 Eq15 exact state minimization conditional on support; III-B2 Algorithm1 lines223–251 initializes support as union of observed supports then flips one time bit only on strict objective decrease. §V line455 explicitly leaves global convergence of the preceding greedy algorithms open. Our negative answer applies to Algorithm1 with EXACT state minimization, not an approximate state heuristic. It concerns powered objective value (the source objective Eq3), not its rth root.

Important prior: Flavio Chierichetti, Ravi Kumar, Sandeep Pandey and Sergei Vassilvitskii, Finding the Jaccard Median, SODA2010, DOI10.1137/1.9781611973075.25, direct https://theory.stanford.edu/~sergei/papers/soda10-jaccard.pdf . Classical Jaccard median is NP-hard even all binary sets of size2 or no repetitions, admits PTAS even weighted coordinate setting, no FPTAS, and standard best-input 2-approximation. The equal-state specialization below is exactly that classical objective. Thus no first global optimization hardness or general Jaccard median algorithm claim. Generic metric medoid bound also classical. Distinct claim is exact worst-case performance for Nguyen et al specific initialized support-flip greedy method, with arbitrary metric states and sample weights, and disproof of its literal open global-convergence question.

Priority gate: current repository search exact source ID 2504.20391 returned zero. Direct live WRS Dec28 catalogue 13,749 works/13,943 versions: exact source ID, OSPA trajectory, mean multi-object trajectories, Jaccard median all zero; 'trajectory consensus' 2 unrelated (kinetic consensus-based optimization and lattice opinion consensus). Diderot330 all five aliases zero. Conventional exact source/title/author/greedy convergence and Jaccard union-local-search ratio searches returned original trajectory source and classical Jaccard paper only, no exact factor. Provisional priority, not absolute.

## Theorem

Let K be a finite time window, (X,d) a nonempty metric state space, c>0 a cutoff and 1≤r<∞. Let v_i, i=1,...,N be trajectories with domains S_i⊂K, not necessarily nonempty or contiguous. The single-trajectory OSPA powered distance is

D(u,v_i) = [ sum_{k∈C∩S_i} min(d(u(k),v_i(k)),c)^r + c^r |C △ S_i| ] / |C∪S_i|,

where C is u's support; define D(empty,empty)=0. This is [d_T^{(c,r)}]^r in source (2). Let sample weights w_i>0, W=Σ w_i and w*=min w_i. For target L(C)=inf_{u:supp u=C} Σ_i w_i D(u,v_i), let OPT=min_C L(C)=inf over all trajectories. Assume support-specific state minima attained when running Algorithm1 (otherwise statements about infimum L remain true). Use the weighted natural variant of Algorithm1: initial C=U=∪S_i, accept a support change only if L strictly decreases. Then for N≥2 every incumbent, stopped or limiting output, satisfies

L(C) ≤ ((W−w*)/w*) OPT.

For each fixed prescribed positive weight vector and each r,c,X, this factor is sharp as a supremum over finite time windows and samples, even all constant-state trajectories sharing one state. In particular for the literal source unit weights the exact worst-case approximation factor is N−1 for N≥2; N=1 is exact. For N≥3 the greedy algorithm can stop at its initial support, a strict one-bit local minimum that is not globally optimal. Its ratio can be arbitrarily close to N−1. For unequal two-sample weights the same phenomenon occurs with factor (max weight)/(min weight). This is not a limitation of all algorithms for the optimization problem, only this prescribed initialized monotone support search. The bound even holds for any monotone algorithm starting from the optimized union support, but lower example specifically traps all one-bit strict-descent methods.

## Proof of upper bound, all metrics

First every candidate support C may be restricted to U without increasing cost. For any sample i, each omitted coordinate k∈C\U was not in S_i and contributed numerator exactly c^r, and one to denominator. Removing such coordinates decreases the quotient (or leaves it unchanged), as every original summand is ≤c^r. If the denominator becomes zero, the new distance is zero by convention. States on retained times unchanged. Thus suffice arbitrary feasible u with C⊂U; if U empty optimum0 and algorithm trivial.

Construct a candidate extension u' with full support U. At every retained k∈C keep u(k). At every extra k∈U\C choose an observed state from any sample j with k∈S_j; one sample acquires zero state error, all other per-time errors (state or cardinality) at most c^r. Consequently its weighted total per-time numerator is at most (W−w_j)c^r≤(W−w*)c^r.

Every new denominator |U∪S_i|=|U|. For retained k∈C the corresponding weighted per-time errors did not change, and every old denominator |C∪S_i|≤|U|, so the aggregate weighted contribution on k does not increase. For extra k, original per-time weighted contribution is exactly Σ_{i:k∈S_i} w_i c^r/|C∪S_i|, hence at least w*c^r/|U|. New contribution ≤(W−w*)c^r/|U|, so grows by at most (W−w*)/w*. This factor ≥1 for N≥2. Sum over all coordinates (outside U contributes nothing). Conclude

Σ_i w_i D(u',v_i) ≤ ((W−w*)/w*) Σ_i w_i D(u,v_i).

Take infimum over u and minimize at union; gives initial objective bound. Every accepted step decreases objective, hence bound at every stage, even arbitrary stopping tolerances. For N=1 union equals sample support and exact optimum0. This proof needs no convexity, geometry, or triangle inequality for state metric, only nonnegativity, cap and equality of matched state. It handles any N≥2 and zero optimum as well. 

## Matching strict local trap and exact optimum

Fix arbitrary c,r and choose any single state x_0∈X; use this state at each observed time of every trajectory. Choose sample i_* attaining w*, call B={2,...,b+1} its support, all other samples share singleton support A={1}. Take integer b>(W−w*)/w*. Put v_i(k)=x_0 for all k∈S_i. Define a=W−w*, b-weight w=w*; no confusion between time length b and weight w. For any candidate support C, choosing x_0 on all present times is optimal, since all state-error terms then zero. Thus L(C)/c^r equals

a d_J(C,A) + w d_J(C,B),

where d_J(S,T)=|S△T|/|S∪T| and zero for both empty. The disjoint nonempty supports A,B have d_J(A,B)=1. By classical Jaccard metric triangle inequality and a≥w, every C has L(C)/c^r≥w[d_J(C,A)+d_J(C,B)]≥w. Equality achieved at A. Hence OPT=w c^r, with A unique when a>w. Alternatively direct elementary check of arbitrary C by its intersection sizes with A,B.

At initialized U=A∪B the cost is c^r(a b + w)/(b+1), because distances to A,B are b/(b+1),1/(b+1), respectively. The exact ratio is (a/w)b/(b+1)+1/(b+1) → a/w, proving sharpness for fixed weights.

If delete single A coordinate, candidate C=B yields cost a c^r. Difference from union is c^r(a−w)/(b+1)>0 when a>w. If delete any single coordinate of B, candidate C=A∪(B minus that coordinate) of size b has cost c^r[a(b−1)/b + 2w/(b+1)]. Difference is
c^r [w/(b+1) − a/(b(b+1))]=c^r(wb−a)/[b(b+1)]>0 by choice of b. Every flip is therefore strictly detrimental. There are no outside-U coordinates in this chosen time window. Greedy never moves, regardless sweep order, stopping tolerance, or iterations. For N=2 equal weights, ratio1 and one deletion may tie, no negative claim. For unit weights N≥3, a/w=N−1 and b>N−1, unbounded ratio as N grows. This is exact source counterexample even contiguous input trajectories, 1-dimensional state space with all values zero, all r finite including Euclidean squared-error r=2. 

For fixed N with repeated input supports/states this is permitted by source sample list v^(1:N), no distinctness requirement. If desired, distinct trajectories in R can be produced with different arbitrarily small observed states on A; see remark below. No data-dependent graph or metric needed.

## Distinct-input robustness and source approximation caveat

In Euclidean state space R, assign N−1 A-samples distinct points very near zero at their single observed time and B constant zero. Define e=c^{-r} min_x Σ_{i≠i_*} w_i min(|x−x_i|,c)^r, which tends zero as spread→0. Whenever candidate support contains A, the state minimizer at A is independent of B-part of support because denominator for every A-sample is |C|; extra local cost compared identical-state case is exactly c^r e/|C|. If A omitted there is no such extra state error. Thus for each fixed b the strict local gaps above persist for arbitrarily small positive distinct offsets (when a>w). OPT bounded above by (w+e)c^r and union cost tends previous, so sharp factor persists if insisting distinct input trajectories. This is optional, not required by source.

The literal Alg1 uses exact objective and state minimizers computed with denominator; source separately offers approximate state objective Eq16. Our universal upper proof assumes exact state minimization on union and true cost monotonicity, so no guarantee asserted for approximate variant when its accepted moves may differ. In constant-state example exact and approximate state choices coincide anyway, hence both fail there. No conclusion about Algorithm2/Gibbs or global approximation hardness beyond classic Jaccard specialization.

The source defines trajectory metric including endpoint r=∞ but Eq1 Fréchet power is finite r; our statement covers every finite r≥1, not r=∞. If base is arbitrary noncompact state space where a state minimum may not be attained, the cost inequality still holds with infima; algorithm existence treated separately as source. The example and Euclidean applications attain minima. External review and two independent nonauthor audits required before release.

[Algorithm 2 companion](Algorithm2-MultiObject.md) · [Geometry audit](Audit-Geometry.md) · [Probability independent audit](Audit-Algorithm1-Probability.md).
