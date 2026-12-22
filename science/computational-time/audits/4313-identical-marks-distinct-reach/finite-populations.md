# Finite relative chains and two-generation comparison

For the [4311 models](../4311-finite-height-boundary-barrier/theorem.md), the following rank bound makes the chain finite for each fixed population. The independent BigInt solver `check-chain.js` reproduces exact speeds through N=5. This is not an asymptotic result.

## Finite-state rank bound and refinement

Use the frame translated by the dark drift, with heights in units of 2 log 2. Each parent gives a representative at height at least its own height. Hence all ranks are nondecreasing in this frame. At any top rise, some former front parent gives a bright child, and every bright-bearing family in either 4311 law has another child. Set that bright child aside, using a different representative from that parent, plus one from each other parent; the front increases by exactly one and the selected i-th rank is at least the old (i−1)-st rank for i≥2. Induction gives x₁−xᵢ≤i−1. This implies the binomial bound on state count, finiteness at every fixed N, and no need for an arbitrary cutoff in the exact check. Consecutive all-double-bright steps for ceil(log₂ N) steps restore the colocated normalized configuration by doubling top multiplicity. Therefore every state reachable from the colocated start communicates with it; its self-loop makes the finite chain aperiodic.

If every advancing family has at least k bright children, a front rise instead gives k−1 extra bright children in addition to an advancing representative at the old top. The new top min(k,N) are tied, and when i>k the selected i-th rank is at least the old (i−k+1)-st rank. Induction gives x₁−xᵢ≤max(0,ceil((i−k)/(k−1))) for all i, including by rank monotonicity when the top does not rise. Law B qualifies with k=2, so its bound is max(0,i−2). This refinement concerns relative states only.

## Exact independent check

Families A are (bright,dark) = (2,0),(1,4),(0,1) at probabilities 3/28,1/28,24/28; B are (2,0),(0,8),(0,1) at probabilities 7/56,1/56,48/56. The checker enumerates all 3^N family assignments per state and exact aggregate transition numerators. The stationary vector solves the transposed balance equations, with one redundant row replaced by normalization. It is checked for positivity and exact invariance in every coordinate. Original displacement is +d on a top rise and −d otherwise (d=log 2).

| N | States A,B | v_N(A)/d | v_N(B)/d |
|---|---|---|---|
| 1 | 1,1 | −5/7 | −3/4 |
| 2 | 2,1 | −485/931 | −17/32 |
| 3 | 4,2 | −2857463251/6360409181 | −22887/48800 |
| 4 | 7,3 | −322185612172149305318933/826635623253230327391883 | −1751759/4353984 |
| 5 | 13,6 | −74760892073029760472088826105312153167658974049021/213663852399649421266941360165878018385093903911491 | −1211846574079669747703/3327965105979327737664 |

These exact speeds do not demonstrate distinct limiting effective width offsets. The width bound grows linearly in N (not logarithmically) and must not be used as though it proved a tight boundary law.


## Two-generation stochastic comparison for the selected front

For each deterministic initial N-vector and each threshold, law A has at least the probability under law B of a selected maximum at or above the threshold after two generations. The maximum at the final selection equals the maximum immediately before it.

Fix the second-generation family law and threshold. If one parent in generation one is known to be rich and every other parent's descendants are fixed, let k=0,1,2 be the changed parent's bright count, with 8−4k dark children. In generation two, success from each first-generation selected position is independent, and monotone in that position. Put w(x)=−log(single-position failure probability), which is nonnegative and increasing. The conditional success equals 1−exp(−s(k)), where s(k) is the sum of the N largest w values among generation-one offspring. Cap the w values initially at any finite number. For finite weights the top-N variational identity is s(k)=inf_t[Nt+∑(w−t)_+] for every feasible integer k, seen by choosing t between the N-th and (N+1)-st largest weights (or below the minimum when there are exactly N weights). The expression inside the infimum extends affinely to real k because the other offspring are fixed; hence s(k) is concave on the feasible integer grid. The transform 1−exp(−s(k)) is increasing and concave, so its discrete second difference is nonpositive. Given a rich parent the expectation under A minus B is one eighth times [2·success(1)−success(0)−success(2)] and is nonnegative. Non-rich families are identical in A,B. Replace first-generation laws one parent at a time. Capping can be removed by monotone convergence. Finally, independently replacing each second-generation parent from B to A can only improve the same threshold test by the nonnegative square operator difference from 4311. This establishes the two-gen comparison.

It does not automatically iterate: an arbitrary multi-generation tail success is not itself a product of independent parent failures once selection has coupled subsequent generations. Nor do the one-step count-vector kernels have ordinary stochastic rank order: at N=2 and a colocated start the probability of any bright winner is 13/49 under A versus 15/64 under B, whereas the probability both winners are bright is 10/49 under A and 15/64 under B.


An independent audit checked the rank and Markov argument, the exact enumerator and invariance, and the top-N variational argument. The [unselected reach theorem](theorem.md) is a different asymptotic statement.