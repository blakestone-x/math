# Priority correction: real independent-span phase retrieval

December 31, 2026

Zixuan He, *Distributional and independence thresholds for stable random phase retrieval*, [WRS-P006138-v1](https://worldresearchstate.com/research/papers/WRS-P006138/v/1/paper.pdf), December 10, 2026, Theorem 1 (pp. 2–5), states that for independent centered real variables ξ_j normalized by E|ξ_j|=1, their closed Lp span, 1≤p<2, has stable phase retrieval if and only if (A) L1 and Lp norms are equivalent on the span for p>1, or the L1 unit ball is uniformly integrable (equivalently, reflexive) for p=1, and (B_H) E||ξ_j|−1| is uniformly bounded below outside at most one index. It uses independent head/tail decomposition and the two-axis law argument.

Our December 31 paper gives equivalent conditions, with coordinate Lp normalization and an Lp magnitude gap. The equivalence of the gap formulations is shown below. Thus the below-L2 characterization, including L1, is a rediscovery, not a new solution to Question 5.2. Our independent proof includes an explicit escaped-p-moment argument. The original Abdalla–de Dios Pont–Ramos–Taylor source established the L2 theorem and notes the above-L2 extension through interpolation/extrapolation. We do not claim priority for the real characterization at any finite p.

He’s §2.3 also gives a related sparse two-amplitude counterexample and the same IID finite-variance positive case and critical logarithmic-tail negative family. These are credited. Our separate modular companion retains the explicit finite-vector truncated-moment modular test and IID tail-ratio formulation, with classical independent-sum and Orlicz antecedents credited. No priority claim is made for the underlying span criterion or examples.

The original frozen mathematical proof remains unchanged; this note supersedes any priority statements in that record.

## Elementary equivalence of coordinate normalization conditions under A

For 1<p<2 assume independent centered real ξ_i with ∥ξ_i∥p=1 and A. Then c_i=E|ξ_i| lies in [c,1] for some c>0. Set d_i=E||ξ_i|/c_i−1|, e_i=∥|ξ_i|−1∥p. By triangle and |1−c_i|≤e_i, d_i≤2e_i/c. Conversely, for every sequence of distinct indices with d_i→0, we show e_i→0. If not, choose a subsequence with e_i≥ε>0 and c_i→c_*∈[c,1]. Then |ξ_i|→c_* in probability. If c_*=1, the nonnegative variables |ξ_i|^p converge in probability to1 and all have mean1. Since E||ξ_i|^p−1|=2(1−E min(|ξ_i|^p,1))→0 and ||ξ_i|−1|^p≤||ξ_i|^p−1|, this contradicts e_i≥ε. Thus c_*<1.

For every fixed T>2, sufficiently late indices satisfy E[|ξ_i|^p 1_{|ξ_i|>2T}]≥ε_0>0, with ε_0=(1−c_*^p)/2 independent of T, by bounded truncated moment convergence. Write Y_i=ξ_i−ξ'_i using independent copies. On |ξ_i|>2T and |ξ_i'|≤T, |Y_i|≥|ξ_i|/2>T; Markov gives P(|ξ_i'|≤T)≥1−T^-p, so E[|Y_i|^p1_{|Y_i|>T}]≥ε_1=2^{-p-1}ε_0. Also E|Y_i|^p≤2^p.

For each large N choose T so T^p≥2^{p+1}N. Select N distinct sufficiently late indices simultaneously satisfying tail lower bound and d_i≤1/N. Conditional on the symmetric independent Y_i, random sign Khintchine lower bound gives E|∑Y_i|^p≥K_p E(∑Y_i²)^{p/2}. On events exactly one |Y_i|>T, this latter expectation is ≥∑ E[|Y_i|^p1_{|Y_i|>T}]∏_{j≠i}P(|Y_j|≤T) ≥ε_1 N/2 by independence and union bound. Symmetrization ∥∑Y_i∥p≤2∥∑ξ_i∥p therefore gives ∥∑ξ_i∥p≥C N^{1/p}.

On the other hand write ξ_i=c_i s_i+ε_i', choosing s_i=sign ξ_i (sign0=1). Then E|ε_i'|=c_i d_i, and centering gives c_i|Es_i|≤c_i d_i. The centered signs are independent, so ∥∑c_i(s_i−Es_i)∥1≤∥∑c_i(s_i−Es_i)∥2≤√N. Hence ∥∑ξ_i∥1≤√N+2∑c_i d_i≤√N+2. The ratio of L1 to Lp tends0 as p<2, contradicting A. This establishes the converse sequential implication. A fixed index with d_i=0 has constant magnitude and hence c_i=1 (Lp normalized) and e_i=0. To compare the at-most-one conditions, any sequence of pairs of distinct indices with both d_i→0 can be subsequenced so each index slot is either fixed or consists of distinct indices; both corresponding e_i→0 by the above. The reverse follows from d_i≤2e_i/c. For p=1, c_i=1 and d_i=e_i identically. This demonstrates exact equivalence of Thm1 under A, not merely overlapping examples.
