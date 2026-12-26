# Critical iid graphicality need not converge under even one-sided asymptotically c/t tails: explicit subsequential intervals

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `164a2195309a245dc3bee3eafd1533259a86a5898d1f893bfbf1691036309ac1`; editorial status update only, mathematical proofs unchanged. External acceptance and novelty provisional.

Candidate rigorous companion to the general deterministic moving-drift characterization for Arratia–Liggett (2005), arXiv:math/0504096, Ann Appl Prob 15,652–670 DOI10.1214/105051604000000693. Source theorem part(c) assumes absolute summability of F(t)−c/t and a local pmf comparison. The audited first companion establishes limit on that class; the general moving-drift theorem removes summability for an exact sequence formula. Here we show that dropping it can destroy existence of a limiting probability even when the discrepancy is everywhere nonnegative eventually and its partial sums tend to +∞. This addresses sharpness of the source's regularity, not a separate conjecture count. No accepted erratum or external priority claim.

## Statement

For every c>0 and each p∈(0,e^-c/2) there is a positive integer law D of mixed parity with n P(D≥n)→c, eventual F(t)≥c/t, eventual strict decrease F(t+1)<F(t), and Σ_{t≤n}(F(t)−c/t)→+∞, for which the entire set of subsequential iid graphicality probabilities is [0,p]. The law can in addition satisfy the original local mass comparison (1.3): P(D=t)∼c/t² as t→∞. Thus the loss of summable discrepancy genuinely allows nonconvergence, not a failure of local adjacent-degree mass regularity.

## 1. A smooth tail with separated pulses

Let h_k=min(c/8,2^(-k)) and choose L_k→∞ recursively, L_{k+1}>6 L_k. Fix a nonnegative C¹ window ψ_k on [L_k,2L_k] with height h_k on [L_k+1,2L_k−1], zero outside, and derivative |ψ_k'|≤2h_k (a cubic smoothstep over each unit transition suffices). Let δ(x)=Σ_k ψ_k(x). Disjoint supports yield C¹ δ≥0, δ(x)→0 and δ'(x)→0. Define B(x)=∫_0^x δ(s)ds. Choose L_k so that the kth pulse area is greater than 10 B(L_k)+k; this is possible since B(L_k) is the sum of earlier pulse areas and independent of L_k, whereas the new area is ≥h_k(L_k−2). Hence B(x)→∞ and B(2L_k)−2B(L_k)→∞.

For all real t sufficiently large define f_tail(t)=(c+δ(log t))/t. Its derivative is [δ'(log t)−c−δ(log t)]/t²<0 because |δ'|≤c/4. Choose integer T>c+1 and all L_k>log T+2, so f_tail(T)=c/T<1. Define integer survival F(1)=1, F(t)=1 for t<T, F(t)=f_tail(t) for t≥T. This is nonincreasing positive and tends to zero, defines positive integer law, and strict decrease eventually implies mixed parity. As t→∞ both δ,δ'→0, so tF(t)→c and −f_tail'(t)∼c/t², hence by the mean value theorem consecutive masses P(D=t)=F(t)−F(t+1)∼c/t². It satisfies the original local condition (1.3), verified against the source (which compares nearby local masses to the tail bound), yet nonsummable.

Let b_m=Σ_{t≤m}(F(t)−c/t). Then
 b_m=B(log m)+C_0+o(1).
Indeed the large-t residual function f(t)=δ(log t)/t has derivative O(t^-2), so Σ_{t=T}^m f(t)−∫_T^m f(t)dt converges by summable per-interval errors, and endpoint residual vanishes. The finitely many initial modifications contribute a constant. In particular b_m is bounded below and tends to +∞. The same statements with another constant hold after any finite initial probability-mass modification preserving the eventual tail.

## 2. Consequences using the general moving-drift theorem

Use W_j=cΣ_{i≤j}(Γ_i^-1−i^-1)→W∞ almost surely, and the main nonsummable drift theorem (separate companion), which states
 P(graphical iid n)=1/2 P(M_n≤0)+o(1),
 M_n=max_{1≤j≤floor√n}(W_j+b_n−b_floor(n/j)−b_j).
The choice √n rather than actual Durfee √(cn) and n instead of cn in the b argument is harmless under tF(t)→c (multiplicative constant index shifts change b by o(1)). Here D is mixed parity. Let A={W_j≤b_j for all j≥1}, q=P(A). Its boundary max_j(W_j−b_j) is finite and atomless by conditioning on E1, uniform strict decrease as in main proof.

The same conditional E1 shift proves q>0: fix all later exponential spacings in their probability-one reciprocal-centering event. Starting at e0=1, sup(W_j−b_j) finite since b bounded below and W_j convergent. Increasing E1=e decreases each W_j; for every j≥J the decrease dominates sum_{i≤J} c[(e0+A_i)^−1−(e+A_i)^−1], arbitrarily large by selecting J and then e. For finitely many j<J, W_j−b_j=cΣΓ_i^-1−m_j tends to −m_j<0. Thus some finite e and all larger satisfy A. Conditional exponential density positive there. First constraint E1≥c and some strict subsequent constraint as in first companion give q<e^-c.

At n_k=floor exp(2L_k), choose j_k=floor√n_k. Then log n_k=2L_k+o(1), log j_k=L_k+o(1), log floor(n_k/j_k)=L_k+o(1). Since B Lipschitz and b_m=B(log m)+C_0+o(1), drift b_n−b_floor(n/j)−b_j=B(2L_k)−2B(L_k)−C_0+o(1)→+∞. As W_j converges, M_n≥that term→+∞ a.s. along this subsequence. Thus graphicality probability→0.

At n'_k=floor exp(4L_k), for every j≤√n'_k one has log floor(n'_k/j)≥2L_k−o(1), and log n'_k=4L_k+o(1)<L_{k+1}. B is constant on [2L_k,4L_k] and Lipschitz, thus b_n−b_floor(n/j)=o(1) uniformly over these j (the asymptotic b expansion is uniform for all indices tending to infinity). Consequently M_n differs by o(1) from max_{j≤√n}(W_j−b_j), which tends to sup all j. Atomlessness gives graphicality→q/2.

For any n and any fixed J, b_n−b_floor(n/j)→0 uniformly j≤J since tF(t)→c. Therefore limsup P(M_n≤0)≤P(W_j≤b_j for j≤J), then J→∞ yields at most q. This proves liminf0, limsup q/2.

All intervening limits occur. Write N=floor√n. For shared j≤min(floor√n,floor√(n+1)), |b_(n+1)−b_n|→0 and |b_floor((n+1)/j)−b_floor(n/j)|→0 uniformly because indices≥√n−1 and differ by at most one. If a new rank J=N+1 enters at n+1, compare its margin to that at J−1: b_j difference→0, floor((n+1)/j) and floor((n+1)/(j−1)) differ by bounded O(1), and |W_J−W_(J−1)|→0 a.s. Thus |M_(n+1)−M_n|→0 in probability on the common exponential space. Uniform anti-concentration: conditional E_{i≥2}, x=1/E1 has density x^-2 exp(−1/x) bounded by 4/e². Each margin and hence max increases at least c(x'−x), so P(|M_n|≤η)≤8η/(ce²) uniformly n. Therefore |P(M_(n+1)≤0)−P(M_n≤0)|→0. Actual graphicality probabilities differ by o(1) from these proxies, so adjacent differences→0. A bounded sequence with adjacent increments→0 and given liminf/limsup has every intermediate subsequential limit (cross a fixed interior level repeatedly).

## 3. Tune any desired limsup p

Take the same pulse law Y. For integer M, consider D_M^+=max(M,Y), D_M^− equal to Y if Y≥M and 1 otherwise. Both preserve the same eventual tail and so each has liminf0, limsup q(D_M^±)/2, full interval as above. For each fixed j, m_j^-→1, hence q(D_M^−)≤P(cΣ_{i≤j} Γ_i^-1≤m_j^-)→P(cΣΓ_i^-1≤1), which tends to zero as j→∞. For plus law, on E1≥c, first M constraints automatic because c/Γ_i≤1, while for j>M,
 m_j^+−cH_j=M−cH_M+Σ_{M<t≤j}(F_Y(t)−c/t).
The residual terms are nonnegative for all sufficiently large M, so this grows to +∞ uniformly j>M as M→∞. The W_j supremum finite, giving q(D_M^+)→P(E1≥c)=e^-c. Both limits by dominated convergence. For sufficiently large common M, mix plus and minus probability laws with parameter s∈[0,1]. Their tails agree for all t>M, hence mixture retains pulses, asymptotic local mass and eventual strict monotonicity. Its b_j varies uniformly Lipschitz in s with constant M; max_j(W_j−b_j(s)) atomless by conditioning on E1, hence q(s) continuous by dominated convergence. IVT attains prescribed q=2p. The subsequential interval is exactly [0,p] as asserted.

Scope: this is a sharp nonconvergence family for the exact critical exponent, not a claim for every nonsummable residual. The parent moving-drift characterization supplies general asymptotics; the original summability theorem remains valid.