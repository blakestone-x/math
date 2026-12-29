# When does first-feasible calibration work?

This note gives an exact diagnostic for any fixed finite ordered family of prediction sets. It covers the first-feasible rule, a different search from [bisection](bisection.md). It also gives a repair for both searches. Assume the fitted predictor and threshold list are fixed before calibration, or condition on training provided the remaining observations are exchangeable.

For an observation $z=(x,y)$ write $A_j=\{z:y\in C_j(x)\}$ for the hit event at step $j=1,\ldots,m$. Take $A_m$ to be the whole space, adding a full-set fallback if necessary. Set $N=n+1$ and $k=\lceil N(1-\alpha)\rceil$, $0<\alpha<1$. Choose the first step covering at least $k$ of the $n$ calibration observations, defaulting to $m$ if $k=N$.

## Exact conditional error

For a fixed collection $z_1,\ldots,z_N$, keeping repeated observations as separate indices, put $H_j=\{i:z_i\in A_j\}$. If $k<N$, define $r$ as the first index with $|H_r|>k$. Under a uniformly random holdout from this collection the conditional error has the following exact expression. A step with fewer than $k$ total hits cannot be selected. A step with exactly $k$ hits can be selected only if the test is a miss, in which case that step or an earlier such step makes the procedure fail. At step $r$ every holdout qualifies. A holdout can also fail at this final step. The error probability is

$$
\boxed{\frac1N\left|([N]\setminus H_r)\ \cup
\bigcup_{j<r,\ |H_j|=k}([N]\setminus H_j)\right|.}
$$

Indeed a holdout outside the earlier union reaches $r$ and fails precisely if outside $H_r$. For $k=N$ the error is zero by construction. Exchangeability lets us average this formula over collections.

## Necessary and sufficient condition for universal validity

The following are equivalent for the given ordered family.

1. For **every** exchangeable law, sample size and target, coverage is at least $1-\alpha$.
2. Every step that introduces any previously unseen observation contains **all** previously seen observations. In symbols, if $A_j\setminus U_{j-1}\ne\varnothing$, then $U_{j-1}\subseteq A_j$, where $U_j=\bigcup_{i\le j} A_i$ and $U_0=\varnothing$.

**Necessity.** Suppose a step introduces $y$ but omits a previously seen $x$. Randomly order the two observations $x,y$, using one as calibration and the other as test. At target one half, the first hit of $x$ omits $y$, and the first hit of $y$ omits $x$. Coverage is zero.

**Sufficiency.** At a step introducing a new observation, $A_j=U_j$. Every other step is a subset of a previous cumulative union already realized at the last introduction. Such a step cannot be the first to reach a positive hit count. First-feasible selection is therefore identical to calibration on the nested $U_j$. At the first step with at least $k$ full-sample hits, at least those $k$ indices are covered for any later choice. The leave-one-out selection cannot precede that step. Random holdout gives coverage at least $k/N$. This proves the claim.

The characterization allows redundant backward steps. For example the successive hit sets $\{u,v\},\{v\},\{u,v,w\}$ are valid under first-feasible search on that three-element space. Ordinary bisection may skip steps, so use a genuinely nested chain for it.

## Constructive repairs

* For arbitrary prediction sets, use the running union. For intervals sharing an anchor it remains an interval. For pointwise minimum-width intervals the union has width at most twice the optimum by the [anchoring argument](README.md). The union may increase width.
* Under radial monotonicity one can **keep minimum width at every mass threshold**. Start at the unique mode. Repeatedly append the larger of the next two masses, breaking ties consistently, for example always left. The two outward sequences are nonincreasing. Merging them takes the largest available masses in order. Each prefix therefore has the largest possible mass among intervals of its length. The shortest prefix attaining the target is a minimum-width anchored solution, and all such chosen intervals are nested.
* Use the $k$-th smallest first-inclusion index in calibration or the full set if $k=N$. For exact continuous mass thresholds, use as score the mass of the prefix just **before** the true label joins. Return the first prefix whose mass strictly exceeds the selected score, with full-set fallback if none. This includes every label of score at most the selected value, including tied zero-weight labels. A uniformly random test rank among $N$ scores after independent tie-breaking proves coverage at least $k/N$. The strict comparison supplies an endpoint convention. For an exact minimum-width solution at a fixed non-strict mass threshold use the finite-grid version above.
* On a nested finite grid binary search is safe if it remembers a feasible upper endpoint, starts with the full set available, uses the correct rank, and returns a feasible value. Every feasible grid value lies at or above the first feasible one.

[check_repair.py](check_repair.py) verifies the conditional identity and characterization on small families and tests the nested minimum-width construction against every anchored competitor for a range of radial scores. These finite tests supplement the proofs.
