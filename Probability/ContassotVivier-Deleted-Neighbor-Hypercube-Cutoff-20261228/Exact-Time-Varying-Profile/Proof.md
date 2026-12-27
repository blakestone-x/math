# Exact ordinary-cube total-variation profile survives arbitrary time-varying nonreciprocal neighbor deletions
Internally audited same-program companion; no separate named conjecture count. Independently derived after cold audit of parent cutoff theorem; probability author confirmed no overlap. 

## 1. Source and theorem
Contassot-Vivier, Couchot, Guyeux, Héam arXiv1702.02533, directed balanced Hamilton-cycle deletion mixing question; earlier order upper O(N logN) already proved by Contassot-Vivier–Couchot–Héam, *Gray Codes Generation Algorithm and Theoretical Evaluation of Random Walks in N-Cubes*, Mathematics 6(6),98 (2018), https://www.mdpi.com/2227-7390/6/6/98 Proposition1–3 and Eq4. Credit fully. [Parent static cutoff theorem](../Proof.md) proves cutoff location and uniform O(N) window for arbitrary static nonreciprocal neighbor permutations; the same potential is strengthened here to an exponential repair bound, then new radial-gradient Duhamel estimate. Ordinary cube cutoff classical (Levin–Peres–Wilmer, *Markov Chains and Mixing Times*, hypercube example; Diaconis–Graham–Morrison 1990, *Asymptotic analysis of a random walk on a hypercube with many dimensions*, DOI10.1002/rsa.3240010105, their own holding normalization differs). We independently give the elementary ordinary discrete lazy profile derivation below.

Let Ω={0,1}^N, N≥2. For each time j≥0 let h_j be an arbitrary deterministic bijection of Ω sending every vertex to a neighbor, with h_j(h_j(x))≠x (no reciprocal pair). Define P_j(x,x)=1/2+1/(2N), P_j(x,h_j(x))=0, and each other cube neighbor transition 1/(2N). Ordinary refresh Q(x,x)=1/2 and each cube-neighbor transition 1/(2N). Every P_j and Q preserve uniform π. Write P_[0,t)=P_0⋯P_{t−1}, empty product I. For static h all P_j=P_h. For absolute C and all t≥0,
   sup_x ||P_[0,t)(x,·)−Q^t(x,·)||_TV ≤ min(1,C exp(−t/(5N))).     (1)
The bound is uniform in the entire deterministic schedule, without restrictions on balancing, cycle count, or time variation beyond each h_j as stated. In particular, for every fixed c∈R and t=floor((N/2)log N+cN), for all sufficiently large N,
   sup_{h schedules,x} | ||P_[0,t)(x,·)−π||_TV − [2Φ(e^−c/2)−1] |→0, (2)
with convergence uniform for c in compact subsets. Here Φ is standard normal CDF and log natural. For any ε∈(0,1), MIXING TIME defined by first t with max_x TV≤ε (nonincreasing because all P_j preserve π) satisfies uniformly
   t_mix(ε)=(N/2)log N−N log[2Φ^−1((1+ε)/2)]+o_ε(N).              (3)
Thus the full cutoff profile, not merely a cutoff location, is universal and the window really has order N (difference between any two fixed unequal levels asymptotic positive constant times N). Random external schedules independent of the chain may also be averaged for (1), and comparison implies same (2) for the averaged law; no adaptive state/history dependent arbitrary schedule theorem.

## 2. Exponential repair of adjacent discrepancy
We give full proof of the one-step potential. At a fixed step with blocked coordinate b_j(x) determined by h_j, choose independently uniform J∈[N], fair bit B, and refresh coordinate J to B except when blocked. Two copies X,Y use same draw. Let d=Hamming(X,Y). Ordinary synchronous refresh expected distance next =d−d/N. If the two blocked coords differ, each contributes correction 1/(2N), because one side unrefreshed while other fair, disagreement probability1/2 irrespective initial bits, instead of zero. If common blocked coord, correction ≤1/N because both retain their bits. Therefore
   E(d_next−d | X,Y) ≤ −(d−1)/N.
When d=1, the sole differing coordinate cannot be blocked by BOTH states by nonreciprocity (otherwise h_j(X)=Y and h_j(Y)=X). Selecting it repairs with conditional probability≥1/2, so meeting chance next at least 1/(2N). Agreement thereafter persists.

Set V(0)=0, V(d)=d+2 for d>0. For d≥2, indicator of nonzero cannot increase and
 E(V_next−V|X,Y)≤−(d−1)/N≤−V(d)/(4N)
since (d−1)/(d+2)≥1/4. For d=1, distance drift ≤0 and indicator drift ≤−1/(2N), giving total ≤−1/N≤−V(1)/(4N). At d=0 equality. Thus V contracts by factor 1−1/(4N) in expectation each step, uniformly for any common deterministic schedule, even if schedule varies. Starting from any adjacent states, V_initial=3 and V≥3 on disagreement. Consequently, for every product R of r consecutive subsequent P_j's,
   sup_{x~y} ||R(x,·)−R(y,·)||_TV ≤ (1−1/(4N))^r≤exp(−r/(4N)).     (4)
Here x~y means distance1. Coupling inequality follows by explicit construction. This is stronger than parent expected meeting bound. No geometry of cycles beyond no reverse pair is used.

## 3. Exact radial gradient of the ordinary refresh distribution
Fix ordinary start x0. Under Q^s, let M count coordinates not chosen for refresh in s steps. Each coordinate untouched probability (1−1/N)^s, so E M=N(1−1/N)^s. Conditional on M=m, untouched set uniform among m-subsets by symmetry; other coordinates independent fair bits even given the chosen coordinate history, since last refresh bits independent. Thus conditional probability PER VERTEX z at Hamming distance k from x0 is
   ν_m(z)=2^(−N+m) binom(N−k,m)/binom(N,m),
with out-of-range binomial zero. In particular k distribution under ν_m is Bin(N−m,1/2), and radial masses nonincreasing with k. For any bijective neighbor map h (nonreciprocity not needed here), define pushforward h_*ν_m(z)=ν_m(h^−1(z)). Since both are probabilities,
   ||ν_m−h_*ν_m||_TV = Σ_{z:ν_m(z)>ν_m(h^−1z)} [ν_m(z)−ν_m(h^−1z)].
Every positive term has k(h^−1z)=k(z)+1, by neighbor property and radial monotonicity. For m=0 all zero. For m≥1 on support k≤N−m,
   ν_m(k)−ν_m(k+1)=ν_m(k) m/(N−k),
including k=N−m (next mass zero). Thus summing over all z instead of subset of positive terms,
   TV≤ E[m/(N−K)] for K~Bin(N−m,1/2).
Let W=N−m−K~Bin(N−m,1/2). If m≤N/2 (m≥1), E[m/(m+W)]≤m E[1/(1+W)]≤2m/(N−m+1)≤4m/N. The penultimate elementary identity follows by integrating E x^W=((1+x)/2)^(N−m) over x∈[0,1]. If m>N/2, m/(m+W)≤1≤2m/N. These also cover m=N; no denominator zero. Hence for ordinary ν=Q^s(x0,·), convexity of TV and the mixture over M give
   ||ν−h_*ν||_TV ≤4 E M/N=4(1−1/N)^s ≤4e^−s/N.                   (5)
This argument is valid for arbitrary neighbor permutation h, not just static Hamilton cycles. No independence of h and random coordinates required beyond h being fixed in this application; bound uniform.

## 4. Duhamel comparison, arbitrary time schedules
Algebraic telescoping gives exactly
 P_0 ...P_{t−1}−Q^t = Σ_{s=0}^{t−1} Q^s (P_s−Q) P_{s+1}...P_{t−1}.
For a probability ν, ν(P_s−Q)=(ν−(h_s)_*ν)/(2N)= (1/(2N)) Σ_x ν(x)(δ_x−δ_{h_s(x)}).
Use either (a) (4) termwise for the remaining r=t−s−1 transitions from adjacent states, or (b) (5) for ν=Q^s(x0,·) and contraction of zero-mass signed TV by subsequent Markov matrices. Each term therefore has TV at most
 (1/(2N)) min(e^{−(t−s−1)/(4N)},4e^−s/N).
For t≥1 split the sum at s0=min(t−1,floor(t/5)). Early s≤s0, sum increasing geometric factors bounded by
  [1/(2N)] e^{−(t−s0−1)/(4N)} /(1−e^−1/(4N))
  ≤4 exp[−t/(5N)+1/(4N)]
using s0≤t/5 and 1−e^-z≥z/2 for z≤1. Late s>s0 (if any), sum ≤[2/N] e^{−(s0+1)/N}/(1−e^-1/N)≤4e^−t/(5N). Hence C=10 sufficient for N≥2 including t=0 by direct equality. This proves (1) for all deterministic sequences. The gain uses both early local repair and late small distribution gradient; replacing either with full worst-case bound would not give o(1) at cutoff.

## 5. Exact ordinary discrete refresh profile (classical)
At t=floor((N/2)logN+cN), define λ=e^−c and p_N=e^−t/N, so √N p_N→λ. Under π, Walsh chars χ_A(y)=(-1)^{Σ_{i∈A}(y_i−x0_i)} are orthonormal. Ordinary Q density at t has coeff (1−|A|/N)^t. Compare to independent-bit product law μ_t with biases P(y_i=x0_i)=(1+p_N)/2. Its Walsh coeff p_N^{|A|}=exp(−t|A|/N). Thus squared L²(π) density difference exactly
 Σ_{j=1}^N binom(N,j)[(1−j/N)^t−e^−tj/N]^2 →0.
Proof: fixed j, ratio (1−j/N)^t/e^−tj/N→1 since t=O(NlogN) and log(1−j/N)+j/N=O_j(N^-2). Each term bounded by binom(N,j)e^−2tj/N ≤(N e^−2t/N)^j/j! ≤K_c^j/j!, summable over all j. Here t>0 eventually and j=N edge term harmless. Dominated convergence over counting measure yields claim. Therefore ordinary law and product μ_t have vanishing TV by Cauchy–Schwarz. Uniform in start by cube symmetries.

Under π product likelihood L_N=dμ_t/dπ=∏_{i=1}^N(1+p_N ξ_i), independent symmetric Rademacher ξ_i. Then log L_N = p_N Σ ξ_i−Np_N²/2+O(N p_N³)→in law λ Z−λ²/2 standard Z, since N p_N³→0. Eπ L_N²=(1+p_N²)^N→e^{λ²} finite, so |L_N−1| uniformly integrable. Consequently
 TV(μ_t,π)=1/2 E|L_N−1|→1/2 E|exp(λZ−λ²/2)−1|
          =2 Φ(λ/2)−1.
Last evaluation integrates positive part for Z>λ/2 and uses standard normal exponential tilt; E exp(λZ−λ²/2)=1. This is the exact ordinary lazy profile for our normalization. Together with (1), since exp(−t/(5N))=O_c(N^-1/10), proves (2). On compact c ranges uniform follows by ordinary monotonic TV and continuous limiting function with finite mesh, plus uniform comparison (1); no unproved uniform limit exchange. Since each P_j preserves π, time-inhomogeneous TV from any x and max over x are nonincreasing, and limiting function continuous strictly decreasing from1 to0. Invert at fixed ε by bracketing c_ε±δ uniformly in schedules and let δ→0, proving (3) and sharp N-order window.

## 6. Scope and priority
Parent source asymptotic order upper fully credited to 2018 paper; this is not a first answer of older order conjecture. Direct search for exact cutoff profile after Hamilton directed deletions/Contassot-Vivier names found ordinary profile and classical cube walk references, the 2018 upper-order theorem, and other models (stratified/nonlocal walks, undirected general deleted-edge MathOverflow discussion), not a matching exact theorem for all these neighbor deletions or arbitrary time schedules. Priority remains provisional after independent prior searches. Exact result depends on bijection for π and gradient estimate, and nonreciprocity for synchronous meeting; constant-coordinate flip deletion disconnects cube if reciprocal allowed. No arbitrary reciprocal or nonbijective deletion claim, no arbitrary adaptive schedule, no separation-distance, L² or pointwise profile for modified chain. Total variation from every start full uniform. No security/PRNG validation. No external peer review. Independent worker and coordinating mathematical review passed.
