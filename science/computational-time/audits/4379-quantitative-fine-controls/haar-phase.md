# Quantitative Haar logarithmic phase from actual projected-log martingale

Dec22. Fine-order projected Jensen/trim/center order bounds of [4373 §8](../4373-fine-projection-order/theorem.md) (published after cold audit) yield polynomial Haar phase discrepancy. This provides a rate for compact adaptive-grid phase integration, beyond previous nominal antiperiodic cancellation. No conditional Palm kernel convergence rate or fine-speed comparison inferred.

## Statement

Let stationary Θ_N=log₂(Wrel/L²) mod 2, in the critical integer-lattice twins. For any Lipschitz 2-periodic f:R→R,
 |E f(Θ_N)−(1/2)∫_0^2 f(u)du| ≤ C Lip(f) L^-1/4 ln L.
Consequently the discrepancy over all circular intervals I is
 sup_I |P(Θ_N∈I)−|I|/2| ≤ C L^-1/8 sqrt(ln L).
This holds also after arbitrary deterministic phase shifts depending on N. In particular bounded-variation tests of the phase (fixed compact dyadic grids, including rounding seams) have polynomial expectation error controlled by their variation, by integration by parts. For fixed Lipschitz norms the first claim is uniform; no rate is asserted for arbitrary merely continuous functions.

## 1. Quantitative raw log ratio

Use symmetric broad pad P=A_0 l from move §8 and current normalized sine projection G_P, raw sine S=W G_P. At each stationary step the exact realized identity is
 log(S_{t+1}/S_t)=ln cosθ_P + [ln U_{P,t}−ln cosθ_P]+M_{P,t}−Q_{P,t}.
Prior broad-order bounds: ED_P=O(l/L³), E|Q_P|=O(l/L³), E|E(M_P|cloud)|=O(l/L³); conditional variance of ln U ≤CD_P on uniform compact positive projected ratio; conditional E M_P² ≤C θ_P² P2/G_P² ≤C P^-2(D_P+η_N) via broad mark variance, η_N exponentially small. Decompose first bracket into martingale difference minus D_P; decompose M into its martingale difference plus conditional mean. Orthogonality of increments within each martingale, stationarity, triangle and Cauchy-Schwarz give uniformly for every deterministic integer t≤C L²,
 E|log(S_t/S_0)−t ln cosθ_P| ≤ C[sqrt(t l/L³)+t l/L³].
No growing-block independence is required. Also ln cosθ_P=−κ/L²+O(l/L³).

The broad sine projection differs uniformly by O(l/L) from the original unpadded h-centered sine (angle Lipschitz on x∈[h−O(l),log₂ W], remaining far-left weighted mass negligible). The improved unconditional ordinary bounded-Lipschitz profile estimate from move §8 integrating inverse-tail smoothing is O(L^-3/5 (ln L)^{3/2}). Therefore
 E|G_P−π/4|=O(L^-3/5(ln L)^{3/2}).
Since deterministic floor G_P≥c l/L and G_P≤1, on G_P≥π/8 logarithm Lipschitz and otherwise absolute log deviation O(ln L) and probability ≤C E|G_P−π/4|. Hence
 E|ln G_P−ln(π/4)|≤C L^-3/5(ln L)^{5/2}.
As S_t/S_0=(W_t/W_0)(G_P(C_t)/G_P(C_0)), stationarity and previous martingale estimate yield uniformly t≤C L²
 E|ln R_t+κt/L²| ≤ C[sqrt(t l/L³)+t l/L³ + L^-3/5(ln L)^{5/2}],
where R_t=Wabs(t)/Wabs(0).

## 2. Fourier coefficient control by targeted even times

For integer k≥1, take T_k even nearest (ln2/(κk))L²; for k≤L^1/4 these times positive and ≤C L², rounding difference≤1. Since all gaps even in reachable stationary parity class, for even T_k exact phase increment Θ(T_k)−Θ(0)=log₂R_{T_k} mod2. Let a_k=E exp(iπkΘ_N). Stationarity gives
 a_k=E[e^{iπkΘ(0)} e^{iπk log₂R_{T_k}}].
The reference log ratio −ln2/k rotates this Fourier character by −1. Hence
 2|a_k| ≤ E|e^{iπk log₂R_{T_k}}+1| ≤ (πk/ln2) E|ln R_{T_k}+ln2/k|.
Apply preceding estimate and rounding correction:
 |a_k|≤C[ sqrt(k l/L)+ l/L + k L^-3/5(ln L)^{5/2}+ k/L² ].
For negative k complex conjugation. This bound is derived from actual finite-N stationary phases, not the limiting Haar law.

## 3. Fejér approximation and intervals

For 2-periodic Lipschitz f, Fourier coefficients |fhat(k)|≤C Lip(f)/|k| for k≠0 by integration by parts of absolutely continuous periodic function. Let f_K be its Fejér smoothing of order K with coefficients (1−|k|/K)_+ fhat(k). Standard positive Fejér kernel on circle of length 2 has integral 2 and kernel ≤C min(K,1/(K x²)) for |x|∈(0,1]; this follows directly from (1/K)(sin(Kπx/2)/sin(πx/2))². Its expected circular distance to zero therefore ≤C ln K/K by integration. Thus sup|f−f_K|≤C Lip(f)ln K/K. Haar integral unaffected. The finite Fourier sum yields
 |E f(Θ)−Haar f|≤C Lip(f)[ ln K/K + ∑_{k=1}^{K−1}|a_k|/k ].
Choose K=floor L^1/4; sum of first term in a_k/k ≤C sqrt(K l/L), second ≤C(l/L)ln K, third ≤C K L^-3/5 (ln L)^{5/2}, last ≤C K/L². All are smaller than L^-1/4 ln L for large L, proving Lipschitz discrepancy. Deterministic shifts multiply Fourier coefficients by unimodular constants (or translate f), unchanged bounds.

For any circular interval I, upper/lower continuous Lipschitz ramp approximations to its indicator over neighborhoods of size δ have Lipschitz at most 1/δ and Haar integral deviation at most Cδ even if interval length near 0 or 2 (use constant 0/1 as necessary). Thus interval discrepancy ≤C[δ+δ^-1 L^-1/4 ln L]. Take δ=L^-1/8 sqrt(ln L). A bounded-variation function on circle (allow finitely/many jump seams with any pointwise convention) has expectation discrepancy at most C variation times interval discrepancy by Stieltjes representation. For seam point atoms themselves, interval discrepancy bounds any atom by same order using shrinking intervals and Haar atomlessness. This completes quantitative phase control.

## Relevance

Together with independent direct static upper compact-complement rate, this removes two potential O(1/ln L) obstructions in adaptive-bin integrals at fine speed scale. The conditional high-terminal rare kernels and their background/profile/packet rate still require work. 


Independent cold audit verified the realized log telescope, targeted even-time Fourier control, Fejér approximation, interval and BV discrepancies. No conditional Palm kernel rate asserted.
