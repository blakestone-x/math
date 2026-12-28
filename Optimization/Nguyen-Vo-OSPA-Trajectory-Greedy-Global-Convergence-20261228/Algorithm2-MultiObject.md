# The second greedy OSPA trajectory algorithm also fails globally: exact sharp singleton-input ratio

**Two independent mathematical/source audits passed, conditional on the well-defined algorithm semantics.** Source: Tran Thien Dat Nguyen, Ba Tuong Vo, Ba-Ngu Vo, Hoa Van Nguyen, Changbeom Shim, *The Mean of Multi-Object Trajectories*, arXiv:2504.20391v2, https://arxiv.org/html/2504.20391v2 ; IEEE Transactions on Signal Processing 74 (2026), 531–544, DOI 10.1109/TSP.2026.3657434. Section V explicitly leaves global convergence of the greedy procedures in preceding sections open. This companion supplies a negative answer for the actual multi-object Algorithm 2, independently of the earlier Algorithm 1 union-support counterexample. Neither changes the source's separate Gibbs procedure, and neither is a claim of generic NP-hardness.

## 1. Exact source model and indexing convention

Definition 4, Eq. (18), has order \(r\ge1\), cardinality penalty \(p\), and cutoff \(p\le c\le 2^{1/r}p\). We use \(p>0\). Let \(D(y,z)=[d_{\mathbb T}^{(c,r)}(y,z)]^r\), so \(0\le D\le c^r\). For two patterns of sizes \(m\le s\), its powered cost is the sum of the \(m\) optimally matched track costs plus \((s-m)p^r\), divided by \(s\). The Fréchet objective Eq. (17) sums these powered costs over \(N\) observations; a factor \(1/N\) would not change any ratio.

Proposition 4 fixes a sufficient padded list length \(L=\sum_i|Y_i|\). Definition 5 permits only existence assignments matching every member of the smaller pattern to a real member of the larger. Eqs. (20)–(25) give the fixed assignment cost \(Q\) and its minimum \(S=\min_\tau Q\); Eq. (27) gives the exact representative trajectory for each occupied cluster. Algorithm 2 starts with no active slot, optimizes assignments (Algorithm 3), then performs additions (Algorithm 4), deletions (Algorithm 5), and assignment optimization, retaining the best \(S\). The first iteration is performed when the iteration budget is at least one and the stopping tolerance is finite.

Algorithm 4 uses a union of per-observation pools of uncovered tracks: a real track assigned to an inactive slot, or a real track assigned to an active slot at distance exactly \(c\). It samples a seed and transfers the closest pool track from each observation to the proposed new slot by swapping assignment entries. It accepts only a strict decrease of \(S\). As printed in arXiv v2 lines 399–403, the pool element is indexed \(\chi_\ell^{(n)}\) while the existence and distance tests refer to \(\chi_{\omega(n,\ell)}^{(n)}\); the intended original-track pool plainly uses the latter, consistent with the originalIndex step in lines 435–438. We formulate the upper bound for the intended correct pool (and exact solution of Eq. (27)), not for a malformed misindexed implementation. The explicit negative example below also works under the literal printed indexing on an allowed identity-assignment branch, because the relevant indices coincide. The example has no empty per-observation pool when a cluster proposal is made, avoiding the pseudocode's separate empty-argmin ambiguity.

## 2. Exact theorem: every singleton observation, sharp universal factor

Suppose every sample pattern \(Y_i\), \(1\le i\le N\), consists of exactly one observed trajectory \(y_i\), with arbitrary allowed time support and state metric. Assume exact attainment of the trajectory representatives required by Eq. (27), as in the mathematical algorithm. For any such input with \(N\ge1\), the intended Algorithm 2 with at least one iteration achieves true powered Fréchet objective at most

\[
 \alpha\,\mathrm{OPT},\qquad \alpha=(c/p)^r\in[1,2].
\]

For each fixed allowed \(p,c,r\), this constant is optimal as a universal constant over all singleton-input families and sample counts \(N\ge2\). At \(c=p\), the algorithm is globally optimal on this class. At every \(p<c\le2^{1/r}p\), failure already occurs with two distinct single-time scalar observations. Sharpness is attained as a supremum along such two-observation examples, not a claim that the same constant is sharp separately at each prescribed \(N\).

**Proof of upper bound.** Define the one-trajectory optimum \(B=\min_t\sum_iD(y_i,t)\). At the empty initialization the objective is \(Np^r\). All real input trajectories are uncovered, and each individual pool has exactly one member. Regardless of which seed the algorithm draws, its first proposed occupied cluster therefore contains every observed track. Its exact Eq. (27) reduced cost is \(B\). If \(B<Np^r\) the proposal is accepted, and otherwise the empty incumbent already has cost no larger than \(B\). Every later accepted add/delete step can only decrease \(S\). In this singleton-input case, the first one-slot assignment is feasible; if more slots are added, each observed track is already assigned to an active slot or is transferred to another active slot, so additions preserve feasibility. Deletions may be implemented with a feasibility check and reoptimization, as required by the source's Eq. (26). Even if one literally tests arbitrary fixed assignments in an intermediate deletion, the final assignment optimization never increases their reduced cost in this parameter range: if a sample is assigned to an inactive slot while some active slot is assigned to a dummy, reassign the real track to that active slot. The old unmatched pair costs \(2p^r\), and the new joint cost is at most \(c^r\le 2p^r\). Each other term is unchanged; the denominator is identical for all slots in the sample. Thus an optimal feasible assignment at the current representative states has cost no higher than an intermediate infeasible assignment, and reoptimizing representatives further decreases the cost. This also shows no ambiguity affects the initial upper bound. Algorithm 3's exact assignment update followed by representative optimization cannot increase \(S\). Retaining the best iterate then gives an objective at most \(\min(B,Np^r)\) (its true minimum-assignment cost is at most the incumbent's feasible \(S\)).

Now take any nonempty admissible candidate pattern \(T=(t_1,\ldots,t_m)\), allowing repeats. Write \(a_i=\min_jD(y_i,t_j)\). Its objective is exactly

\[
 F(T)=\frac1m\sum_i a_i + \frac{N(m-1)}m p^r.
\]

Choosing a uniformly random one of its \(m\) members as a single center yields average single-center cost at most

\[
 \frac1m\sum_i [a_i+(m-1)c^r]
 \le \alpha F(T).
\]

Consequently \(B\le\alpha F(T)\) for every nonempty candidate, and the empty candidate has cost \(Np^r\). Infimizing (even if the unrestricted global optimum is only an infimum) proves the bound. For \(c=p\), this is factor one. For \(N=1\) it also gives exact zero optimal cost by using the sole sample.

## 3. Explicit strict trap for every \(r\ge1\) and every strict cutoff

Let \(N=2\) and one time in the discrete time window, real scalar state with absolute-value metric. Set \(y_1=(-d)\), \(y_2=(+d)\), each a singleton-support trajectory, each observation consisting of that one track. Choose
\[
 p^r< 2d^r<c^r\le 2p^r.
\]
Such \(d\) exists whenever \(c>p\). Empty candidate patterns cost \(2p^r\). A one-object candidate whose track exists at the single time has objective
\[
 H(x)=\min(|x+d|^r,c^r)+\min(|x-d|^r,c^r).
\]
Its minimum is \(B=2d^r\): at \(x=0\) this value is obtained; if either term saturates at \(c^r\), the cost is strictly greater than \(B\); in the unsaturated case convexity of \(|\cdot|^r\) gives the lower bound \(2d^r\) by Jensen. If the trajectory space includes an empty track, its cost against the pair is \(2c^r>B\), so it cannot alter this conclusion. Every minimizer, whether unique (\(r>1\)) or not (\(r=1\)), has both distances strictly below \(c\). In particular the pool of saturated active matches will be empty.

The padded length in the algorithm is exactly 2. The initial empty cost is \(2p^r\). The first proposed occupied slot receives both real sample tracks, so its exact reduced cost \(B<2p^r\) is strictly accepted. This is independent of the seed in the intended algorithm. Within the same call to Algorithm 4 the pools may remain stale, as in the printed fixed pools and shrinking seed union. If it tries another proposal, both original sample tracks are transferred together to the new slot because each respective pool has just one track. The old slot has no matches, and the resulting two-object fixed-assignment cost is
\[
 (B+2p^r)/2=B/2+p^r>B,
\]
strictly rejected. If instead pools are recomputed, there are no uncovered tracks and no second proposal. The deletion of the single existing slot restores empty cost \(2p^r>B\) and is rejected. Optimization of assignments with one slot is forced on real objects. Future add calls have empty pools because both distances are strictly below cutoff, and future delete calls reject. Thus every later incumbent remains at this one-object cost, regardless of iteration budget, stopping tolerance, and seed choices, provided the first iteration occurs.

For the literal printed pool-indexing issue, choose the permitted identity assignments after the initial arbitrary unmatched assignment choices in Algorithm 3, and the usual ascending iteration of slots with padded real input index 1. The one occupied slot is then slot 1 and matches both real sample trajectories at index 1. At initialization the relevant pool label is identical to the tested index; during a stale second proposal originalIndex is 1 in either interpretation, and after rejection identity persists. No future nontrivial pool exists. Thus the printed algorithm itself has an allowed branch (positive probability under uniform random completion, if implemented) that fails forever, not merely a counterexample to a different generic one-coordinate local search. This suffices to disprove an unconditional global-convergence claim; the intended corrected algorithm fails on all assignment and seed branches.

The two-object pattern whose members are exactly \(y_1,y_2\) has true cost \(p^r\). No pattern with \(m\ge2\) beats this because its cardinality cost alone equals \(2(m-1)p^r/m\ge p^r\). Empty and all one-object patterns cost strictly more. Consequently \(\mathrm{OPT}=p^r\), and the algorithm's ratio is \(2(d/p)^r\), tending to \((c/p)^r\) as \(2d^r\uparrow c^r\). This establishes sharpness and full negative answer to Algorithm 2's global-convergence question.

A fully rational finite fixture is \(r=2,p=1,c=7/5,d=9/10\). Empty cost \(2\); accepted first active cost \(81/50\); failed stale second proposal \(181/100\); subsequent deletion \(2\); global two-object optimum \(1\). The cap squared is \(49/25\), and both fitted residual distances are \(9/10<7/5\). The inequalities can be checked by integer multiplication. No numerical minimization is used.

## 4. Prior status and boundary

The sibling exact Algorithm 1 proof and source gate are in Nguyen-Vo-Vo-Nguyen-Shim-OSPATrajectory-FrechetMean-SectionV-Algorithm1-Exact-Sharp-Weighted-UnionGreedy-Approximation-Factor-NMinusOne-Strict-Local-Obstruction-Review-20261229.md. At the direct gate, WRS listed 13,749 works / 13,943 versions and returned zero exact source identifier 2504.20391 and zero OSPA/mean multi-object trajectories aliases; trajectory consensus results were unrelated. Diderot 330 entries likewise returned zero exact related results. Conventional exact title/author and Jaccard local-search searches located the source and classical Chierichetti–Kumar–Pandey–Vassilvitskii, *Finding the Jaccard Median*, SODA 2010, DOI 10.1137/1.9781611973075.25. The classical paper is direct prior for generic Jaccard median complexity and approximation, and the sibling does not claim that novelty. The present theorem concerns a different, outer cardinality-changing greedy multi-object update and is not a claim that arbitrary metric Fréchet means are new. Live internal repository exact source ID returned none before the two candidates were frozen. Exact global convergence of both source algorithms is disproved by the two respective instances; the sharp factor proved here is only for observations each containing one object. Arbitrary multi-object input worst-case ratios, nonexact inner state updates, and the separate stochastic optimization convergence are not addressed. External priority remains provisional.


**Mandatory implementation scope:** the bound for every singleton input applies to corrected original-label indexing and skipping empty per-sample pools, or another well-defined completion preserving the first exact proposal and monotone accepted costs. The literal pseudocode can be undefined otherwise. See [pool semantics](Pool-Semantics.md), [Geometry audit](Audit-Geometry.md) and [independent Probability audit](Audit-Algorithm2-Probability.md). The explicit two-track failure is valid even on a literal allowed identity-index branch and encounters no undefined pool. No extension of singleton factor to general multi-object inputs.
