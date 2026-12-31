# Exact quenched exponential exit law for a uniformly permuted random walk

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Ganguly and Peres (2014) proved that a random walk on a uniformly permuted integer interval has expected two-sided exit time of order n with high probability over its permutation. We identify the full limiting distribution and the exact constant: from any deterministic sequence of nonabsorbing starting states, the conditional law of the exit time divided by n converges in probability over the environment to a unit exponential distribution, and every fixed positive conditional moment converges to the corresponding exponential moment. The essential new input is an elementary short-return estimate through sequentially revealing the random permutation. Combined with the existing directed expander mixing theorem, it gives a Poisson entrance-count limit for the lazy version of the chain; an independent geometric waiting-time clock then recovers the original walk. We do not claim convergence of all environment-averaged moments.

## 1. Model and result

S. Ganguly and Y. Peres, *Permuted Random Walk Exits Typically in Linear Time*, ANALCO 2014, pp. 74–81, DOI 10.1137/1.9781611973204.7, full arXiv:1405.3290 https://arxiv.org/pdf/1405.3290 . Their Definition 1 is the same walk defined by Pymar–Sousi arXiv:1304.6704 §4. Let V_n={−n,…,n}, let N=2n+1 be the number of vertices, and let A_n={−n,n}. Choose σ uniformly among all permutations of V_n. Conditional on σ, let X be the original discrete-time Markov chain: from x outside A_n it jumps uniformly to σ(x−1),σ(x+1); from −n it jumps uniformly to σ(−n),σ(−n+1), and analogously at n. The endpoint transitions are needed for the stationary analysis but do not affect the first hitting time τ_A=min{t≥0:X_t∈A_n}. Write P_σ^x, E_σ^x for conditional probability and expectation from x.

**Theorem.** For every deterministic sequence x_n∈V_n\\A_n, for each t≥0,

    P_σ^{x_n}(τ_A/n>t) → e^(−t)

in probability over σ. For every fixed q>0,

    E_σ^{x_n}[(τ_A/n)^q] → Γ(q+1)

in probability over σ. Thus the exact asymptotic conditional mean is n(1+o_P(1)) and the conditional variance is n²(1+o_P(1)). The same weak law holds when starting uniformly on V_n (including the negligible probability of initially being in A_n). The convergence is quenched in probability, not a claim that the moments converge for almost every coupled sequence of independently sampled environments. In particular we do not infer the environment-averaged moment assertion from a high-probability environment statement. Nor do we assert uniformity over all σ-dependent starting states; immediate predecessors of the target can have a nonnegligible probability of an early hit.

The source's typical linear hitting-time order is prior. Its full version Theorem 7 proves that with probability 1−o(1) the bottleneck ratio of the directed permutation graph is bounded below by an absolute δ>0. Its Theorem 6 gives a geometric entrywise mixing bound for the lazy chain on directed regular expanders. Its Theorem 5 bounds the expected hitting time of any specified vertex from any state by a constant times the vertex count. We use these precise established results, not a new expander theorem. Our contribution is the exact quenched hitting-time scale and limiting law, rather than the generic principle of exponential approximation for rapidly mixing rare-event problems (see D. Aldous, *Markov chains with almost exponential hitting times*, Stochastic Processes and their Applications 13(3) (1982), 305–310).

## 2. The established expander estimates

For every σ, the original chain is irreducible and doubly stochastic: the unpermuted reflecting interval kernel has row and column sums one, and permuting its target columns preserves these sums. Irreducibility is Ganguly–Peres Lemma 3. Thus π is uniform on V_n. Let P be the transition matrix and Q=(I+P)/2 the lazy transition matrix. By Ganguly–Peres Theorem 7 there are a fixed δ>0 and a set of environments E_n having probability 1−o(1) on which the bottleneck ratio of P is at least δ. On these environments, Theorem 6 gives constants 0<κ<1 and C<∞ independent of n and σ such that

    max_{u,v∈V_n}|Q^j(u,v)−1/N| ≤ κ^j .                  (1)

Their Theorem 5 gives sup_u E_σ^u τ_y≤C N for any fixed target y (indeed simultaneously over both u,y), so sup_u E_σ^u τ_A≤C N. For the lazy chain the same bound holds with constant 2C: each original transition waits an independent geometric(1/2) number of lazy steps. This yields the uniform tail bound over E_n

    sup_u P_σ^u(τ_A^lazy> b k N) ≤ 2^(−k),   k≥0,        (2)

for a fixed sufficiently large b (integer length rounding is harmless by enlarging b). Indeed the mean bound and Markov inequality give a failure probability at most 1/2 over bN steps from any state, and then the Markov property iterates this bound. The same reasoning works directly for the original chain. These estimates imply uniform boundedness of every scaled moment on the good expander environments, and uniform integrability of powers of any fixed order by using a higher order.

Choose an integer L=L_n of order log N, large enough that κ^{L−1}≤N^(−4). Then (1) implies

    max_{u,v}|Q^j(u,v)−1/N|≤N^(−4)   for j≥L−1.        (3)

In particular every conditional law at time L is within total variation N^(−3) of π, uniformly in the initial state. We need a separate short-hit bound to get the exact exponential constant; fast mixing alone does not determine the rate when visits to the rare set cluster.

## 3. Short returns by revealing the random permutation along one path

Fix any deterministic initial vertex x∈V_n (it may depend on n). Consider the first L transitions of the original nonlazy chain, with σ still random. At a transition, choose its left or right input slot by independent fair coins (at the endpoints use the two specified slots), and reveal σ at that slot if not previously revealed. Until a query repeats, σ at a newly queried slot is uniform among as-yet unused output values, conditional on the entire previous reveal history and on the next chosen input slot. This is the elementary deferred-decisions property of a uniform permutation.

Call a reveal history good through the jth transition if every new output avoids A_n and is at integer distance greater than two from every previously visited position, including the initial position x. This definition treats an initial target as permissible at time zero; it forbids all later original-chain visits to either target. Conditional on goodness through j−1, all visited positions are distinct and pairwise separated by more than two. Consequently the next input slot (at distance at most one from the present position) cannot have been queried at any earlier transition: two equal queried slots would force their corresponding earlier and current positions to be within distance two. This includes the endpoint slots, since the available slots there are the endpoint itself and its interior neighbor. Thus the next output is uniform over at least N−j+1 remaining outputs. The number of forbidden outputs at step j is at most 2+5j, obtained by counting the two endpoints and the vertices within distance two of the j previous positions. Therefore the probability of the first bad transition at j, given the previous good event, is at most (2+5j)/(N−j+1).

Summing over j≤L yields, uniformly for deterministic initial x,

    E_σ[P_σ^x(X_j∈A_n for some 1≤j≤L)] = O(L²/N).      (4)

If x is itself a target, the left side is the probability of *any* later visit, not just of a return after departure. The bound is valid because it is at most the probability of a bad transition. This distinction will be useful in the lazy chain.

Construct a lazy chain Z by making independent fair stay/update decisions and taking one original transition only on an update. This construction includes the possibility that an original transition itself returns to the same state, but the stay decisions are independent of σ and the original path. The lazy path through time L is then a subsequence of initial original states up to L transitions, with repeats created by the stays. Therefore for x outside the target,

    E_σ[P_σ^x(τ_A^lazy≤L)] = O(L²/N).                  (5)

For x in A_n, define the entrance indicators of the lazy chain by

    I_j = 1{Z_{j−1}∉A_n, Z_j∈A_n}.

They do not count stays in A_n or the time-zero initial position. If an entrance occurs in the first L lazy steps starting from A_n, the underlying original chain has made at least one transition and visited A_n at positive original time. Thus by (4),

    E_σ[E_σ^x Σ_{j=1}^L I_j] ≤ L·O(L²/N)=O(L³/N),  x∈A_n.   (6)

There are only two target states, both deterministic, so Markov's inequality shows that the environment-dependent quantity

    R_n=max_{x∈A_n} E_σ^x Σ_{j=1}^L I_j

tends to zero in probability over σ. Similarly the probability in (5) tends to zero in probability for the specified deterministic x_n outside A_n. From each target, the two possible original successor slots have uniform output marginals, so a union bound over the four possible transitions gives

    P_σ(there is an original transition A_n→A_n) ≤ 8/N.  (7)

Here P_σ in (7) denotes probability over the uniform environment; the event is a deterministic property of its transition graph. We can write simply P_env to avoid any ambiguity with conditional walk probabilities. Thus with probability tending to one there are no original transitions from target to target (including original holding transitions there).

All these statements hold simultaneously on a set of environments G_n of probability tending to one on which E_n holds, (7) fails to occur, R_n≤ε_n and P_σ^{x_n}(τ_A^lazy≤L)≤ε_n, for some deterministic ε_n↓0. For example the sums of the annealed expectations in (5),(6) are O(L³/N); choose ε_n=(L³/N)^{1/2} times a fixed constant enlarged if necessary. We henceforth prove deterministic convergence of the required conditional laws along every choice of environments in G_n. This uniform formulation implies the stated convergence in probability.

## 4. A Poisson law for stationary entrances in the lazy chain

Work in an environment in G_n. Let Z start in π. With no original A_n→A_n transition, a lazy step from either target leaves A_n with probability exactly 1/2. The stationary entrance rate is therefore

    λ_n=P_π(I_j=1)=P_π(Z_{j−1}∈A_n,Z_j∉A_n)
        =π(A_n)/2=1/N.                                (8)

Equality of entrance and exit probabilities follows from stationarity, and does not assume reversibility. Define

    h(z)=1_{z∉A_n} Q(z,A_n).

Then h(z)≥0 and Σ_z h(z)=N λ_n=1. For a chain currently in a target state a, the probability of an entrance j steps later is

    P_σ^a(I_j=1)=Σ_z Q^{j−1}(a,z) h(z).

For j≥L, (3) therefore implies the uniform relative asymptotic

    P_σ^a(I_j=1)= (1/N)(1+O(N^(−3)))     for every a∈A_n.   (9)

This is the needed multiplicative approximation at long gaps. At short gaps the uniform bound on the sum of entrance probabilities, not just individual mixing, is exactly R_n from §3. For a fixed time horizon t>0 put T=floor(tN) and H_T=Σ_{j=1}^T I_j. For all sufficiently large n, uniformly over target states a,

    Σ_{j=1}^T P_σ^a(I_j=1) ≤ R_n + (T/N)(1+O(N^(−3))) ≤ C_t.  (10)

As harmless conventions one can use the short sum j<L rather than j≤L (the latter majorizes it). The estimate remains true if some gap upper bounds are smaller than T.

We prove the complete factorial-moment limit for any fixed integer k≥1. The kth falling factorial of the count is k! times the sum over strictly increasing entrance times 1≤j_1<…<j_k≤T of their joint indicators. Separate the tuples into those with all consecutive gaps at least L and the rest.

For a tuple of long gaps, stationarity gives the first entrance probability exactly 1/N, and after any entrance the chain is at a target state. By the Markov property at that deterministic time and (9), the joint probability is

    N^(−k)(1+O_k(N^(−3))).                             (11)

This follows by sequential conditioning: conditional on the previous entrance history the state after the last specified entrance is in A_n, and (9) holds uniformly over that state. The number of strictly increasing k-tuples with all gaps large is (1+o(1)) T^k/k! for fixed k and t>0. Indeed the full count is binom(T,k) and the number of tuples with a gap shorter than L is at most (k−1)L T^(k−1), by choosing the position of that gap, its short length, and the remaining k−1 times freely. Since L=o(T), (11) gives a contribution tending to t^k/k! to the ordered-tuple sum.

For clarity the total contribution of the short-gap tuples is small even though their individual probabilities need not satisfy the multiplicative approximation (11). Fix one designated gap position s∈{1,…,k−1} which must have length below L. Sum joint probabilities for all increasing k-tuples with this restriction, dropping all other restrictions except a gap length at most T. Sum over the first entrance time: its expected count is T/N by (8). For the next steps of the sum, use the Markov property and take the supremum over the target reached after the preceding entrance. For an unrestricted subsequent gap, summing the conditional probabilities over possible lengths up to T costs at most C_t by (10). For the designated gap the same sum over lengths below L costs at most R_n. A formal backward induction on the number of remaining specified times proves that, uniformly over the current target state, the conditional sum of their joint probabilities is at most the product of their respective C_t or R_n bounds, because each next entrance again ends in a target state. The total sum for this designated short gap is therefore at most (T/N) C_t^(k−2) R_n. A union bound over the k−1 possible designated positions bounds the entire short-gap contribution by O_{k,t}(R_n)→0. For k=1 there are no short gaps and the assertion already follows from (8).

Hence

    E_σ[(H_T)_k] → t^k for every k≥1,                  (12)

where (m)_k=m(m−1)…(m−k+1), uniformly in environments in G_n. In particular H_T tends in distribution to Poisson(t), by the ordinary factorial-moment criterion. One direct route sufficient for the first-hit assertion is the finite Bonferroni (Brun sieve) truncations of the inclusion-exclusion formula for P(H_T=0): the even and odd partial sums of Σ_k (−1)^k E[(H_T)_k]/k! bound it from opposite sides. By (12), the limiting bounds are the corresponding partial sums of e^(−t); then sending the truncation to infinity proves P_π(H_T=0)→e^(−t). The same factorial moments also give the full Poisson law, since ordinary moments are finite linear combinations of falling factorial moments, and the Poisson law is moment-determinate (it has an everywhere finite exponential moment). Tightness and convergence of each fixed moment along subsequences follow from the bounds for a larger order. We need only the zero-count consequence.

The stationary starting position is itself a target with probability 2/N. Outside that event, not hitting A_n through time T is equivalent to having no entrance through time T. Consequently

    P_σ^π(τ_A^lazy > floor(tN)) → e^(−t),              (13)

and the negligible difference between the two events is at most 2/N. The statement is also immediate for t=0.

## 5. Deterministic starts, removal of laziness, and moments

Let x_n be the specified deterministic non-target start. On G_n its probability of hitting before or at L lazy steps is at most ε_n by §3. The unconditional law of Z_L is within total variation N^(−3) of π by (3). For any t>0 and integer K≥0, the difference between P_σ^{x_n}(τ_A^lazy>L+K) and P_σ^π(τ_A^lazy>K) is bounded by ε_n+N^(−3): after allowing all paths to reach Z_L, use the Markov property and bound the contribution of those that have already hit by ε_n, then compare the initial law for the future segment to π. This comparison is valid even for paths whose earlier hit is followed by a departure; they are exactly among the bounded early-hit contribution. Take K=floor(tN) or K=floor(tN)−L and use L/N→0 together with (13) and the continuity of its limit. This shows

    τ_A^lazy/N ⇒ Exp(1)                                (14)

under the conditional law from x_n, uniformly along choices in G_n. For rigor concerning the slightly shifted time K=floor(tN)−L, sandwich it between floor((t−η)N) and floor((t+η)N) for each fixed 0<η<t, then send η to zero.

Now couple the two walks by an independent sequence G_i of geometric(1/2) waiting times on {1,2,…}; that is P(G_i=j)=2^(−j), E G_i=2 and Var G_i=2. The original path includes self-transitions if imposed by σ; each such transition is still counted as one original update, so the coupling works without any prohibition on those transitions outside A_n. The first hit from a non-target start occurs at an update, and therefore

    τ_A^lazy = Σ_{i=1}^{τ_A} G_i.                       (15)

The waiting sequence is independent of the entire original path conditional on σ. The original mean bound on G_n from §2 gives

    E_σ^{x_n}|τ_A^lazy−2τ_A|²
       = 2 E_σ^{x_n} τ_A ≤ C' N.

Consequently the difference divided by N tends to zero in conditional L², uniformly on G_n. As 2n/N→1, (14) and (15) imply

    τ_A/n ⇒ Exp(1).

The stationary-uniform starting case follows the same reasoning (if already inside A_n, both hitting times are zero and the sum is empty). This establishes the conditional distributional statements.

Finally, the geometric scaled tail bound from §2, on G_n, gives uniform conditional moments of higher order than any prescribed q. Thus weak convergence for τ_A/n implies convergence of its qth moment, by uniform integrability and continuity of x↦x^q on [0,∞). The limit is E Exp(1)^q=Γ(q+1), by the elementary gamma integral. This conditional convergence is uniform along every choice of σ in G_n, so it is convergence in probability over the random environment. In particular the first two moments give the claimed mean and variance constants. The original source's uniform O(n) conditional mean bound is credited rather than claimed as a new result.

## 6. Scope and priority

Ganguly–Peres Theorems 5–7 (direct full arXiv:1405.3290) are explicit dependencies: the high-probability directed expansion, entrywise geometric lazy mixing and worst-start linear hitting-time estimate. Their main result concerns typical order Θ(n), not the explicit limiting unit-exponential law above. The model also underlies Pymar–Sousi's separate worst-case question; the companion counterexample does not affect the present typical law. David Aldous's classical exponential rare-event hitting results motivate the fast-mixing method, and we make no generic novelty assertion for that principle or the Poisson factorial-moment criterion. The specific argument here retains exact entrance intensity 1/(2n+1), proves negligible rapid re-entrance by random-permutation reveal, handles the two target states and deterministic starts, and recovers the original nonlazy scaling and all fixed quenched moments.

The source's actual full version, conference DOI, and author publication-list record were checked. Own exact source ID 1405.3290 was absent prior to this work; raw WRS/AIRR exact-source/title/author checks returned no matching result. Targeted current and historical searches for a permuted random walk exponential exit law and the exact source title/ID returned the typical linear theorem and general classical exponential rare-hit literature, not this explicit quenched law. Indexed certxiv and aiXiv searches found no matching resolution. Independent cold proof and priority review are required prior to publication.

No stronger environment-averaged moment conclusion, no uniform deterministic-environment assertion, and no uniform convergence over adaptively chosen starting vertices is claimed.
