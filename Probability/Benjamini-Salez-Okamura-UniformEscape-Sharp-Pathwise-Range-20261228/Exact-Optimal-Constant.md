# Exact numerical sharpness of the universal lower envelope for countable Markov chains

Internally audited companion to [the range theorem](README.md); no new claim about simple undirected graphs or source expected-range result. The parent proves that any countable time-homogeneous chain with uniform escape ε∈(0,1) satisfies liminf (loglog t)R_t/(t+1)≥λ=−log(1−ε) almost surely from each initial state. Here the constant λ is best possible for EVERY specified uniform escape ε, and the finite-time inverse-range exponential rate cannot be universally increased. Prior parent credits withdrawn Benjamini–Salez arXiv2602.11051v4 and prior v3 Thm1.1 expected range, and Okamura arXiv2606.00648v1 linear a.s. under U1; those do not state this directed-cycle exact optimality. Independent cold audit and separate reconstruction of the geometric-lap and Borel–Cantelli argument passed. No claim of novel geometric-holding or Borel–Cantelli facts.

## Construction and theorem
Fix 0<ε<1 and λ=−log(1−ε). Let m_k=k^k for integers k≥2, and m_1=1. State space is pairs (k,j), k≥1, 1≤j≤m_k. For j<m_k transition deterministically to (k,j+1). From (k,m_k) transition to (k,1) with probability1−ε or to (k+1,1) with probability ε. All transition choices independent across steps in the ordinary chain realization. This countable time-homogeneous chain is not claimed irreducible or reversible; parent's universal theorem did not require either.

For every starting vertex (k,j), its first traversal of the remainder of the block ends with the first chance to exit permanently; if exit fails, the cycle returns to the starting vertex once; if exit succeeds, the chain never revisits that block. Thus P_x(T_x^+=∞)=ε at every vertex (also m1=1, where loop is immediate), exactly, not just ≥ε.

Every block is exited almost surely in a geometric number of complete cycles, with all subsequent block lap counts L_k iid on {1,2,...} obeying P(L_k≥l)=(1−ε)^{l−1}. Starting anywhere in a finite block gives the same subsequent law; all finite blocks are entered/left in finite time almost surely. Checkpoints t_k immediately after the last vertex of the last complete lap in block k, just before transition into block k+1. Then t_k+1≥m_k L_k once k exceeds starting block, and R_{t_k}≤Σ_{j≤k}m_j. The bound also applies if checkpoint defined after any specified number of laps without exit.

As k→∞, Σ_{j<k}m_j=o(m_k): each ratio m_{i−1}/m_i = ((i−1)/i)^{i−1}/i ≤1/i, so for i≥k/2 each backward ratio≤2/k. Sum recent terms bounded by m_k times geometric sum O(1/k); early k/2 terms each ≤m_floor(k/2), and k m_floor(k/2)/m_k→0 by repeated ratios ≤2/k. Thus Σ_{j≤k}m_j~m_k.

For 0<δ<1 put l_k=ceil((1−δ)log k/λ). For k large, Pr(L_k≥l_k)≥k^{−(1−δ)} (ceil x−1≤x), so independence and second Borel–Cantelli give infinitely many such k almost surely. On these k, t_k+1≥m_k l_k, and the function loglog t/(t+1) decreases for large t. Hence
(loglog t_k) R_{t_k}/(t_k+1) ≤ (Σ_{j≤k}m_j) loglog(m_k l_k−1)/(m_k l_k)
→ λ/(1−δ),
since log m_k=k log k and log l_k=O(loglog k) imply loglog(m_k l_k−1)~log k. Therefore liminf≤λ/(1−δ) almost surely. Take countably many δ↓0 and apply parent's universal lower bound to obtain EXACTLY
liminf_{t→∞} (loglog t) R_t/(t+1)=−log(1−ε)
almost surely, from every initial state. This is optimal numerical constant in the class of all countable Markov chains with the prescribed positive escape. For ε=1 a deterministic never-returning chain has R=t+1 and the extended lower envelope constant +∞.

## Exact optimality of exponential order
From the first vertex in any block k, consider time t=m_k l−1 for integer l≥1. Event L_k≥l has probability e^{−λ(l−1)} and on the event the whole walk has stayed within block k at all times up to t, so R_t≤m_k and (t+1)/R_t≥l. Hence
sup_{chain in escape class ε} sup_{t,x0} P_{x0}((t+1)/R_t≥l) ≥ e^{−λ(l−1)}
and the same lower bound already holds for the SINGLE chain above when starting at a designated block's first vertex. The parent upper bound C_a l e^{−a l} for all a<λ yields exact logarithmic upper-tail exponent λ in this uniform sense by letting a↑λ. No claim of sharp polynomial factor or endpoint exponential moment E exp(λ y), and no lower-envelope numerical optimality among undirected simple graphs. For that class the parent separate binary level-clique example proves sharp t/loglog t ORDER, not optimal constant. This companion completes the sharp-constant statement in the broader Markov-chain class without overclaiming source scope.