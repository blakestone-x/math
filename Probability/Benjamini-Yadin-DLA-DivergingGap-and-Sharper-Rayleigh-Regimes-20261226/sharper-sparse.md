# Cartesian-cylinder DLA: sharper Rayleigh regime from deterministic top-neighborhood expansion

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [sharper-prior-audit.md](sharper-prior-audit.md), [sharper-independent-audit.md](sharper-independent-audit.md). Frozen pre-status SHA-256 d37eea00dca00e132d31918ad70134835fc47cfeb52a9c600686f3efa8b98013. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private candidate, 26 Dec 2026. This is an extension of two independently audited manuscripts: dense exact 21849 bytes SHA b2e698e82e7e6d664465cc42e26b43da31ab6cca93605076673857c91a41b244 and sparse-dense Rayleigh 18180 bytes SHA cb04577cb01760e94e3ddec56b474f074ac578c511bef91261ee15f3606a36b5. Their independent audit verifies the exact Cartesian model, trace, conditional coupling, and fixed-n density identity. Same source Benjamini–Yadin, *Diffusion Limited Aggregation on a Cylinder*, CMP 279 (2008), 187–223, arXiv:math/0701201v2, §2.1 and Theorem 4.2. No separate named problem or first-priority claim, no solution of fixed-degree Conjecture 2.2, no assertion of optimal sparse threshold.

## 1. The sharpened sufficient condition

Let connected simple d_n-regular base graphs of order n satisfy
\[
\gamma_n=d_n/n\longrightarrow0,\qquad
\epsilon_n=\max_{\lambda\in\operatorname{spec}(L_{G_n}|_{\mathbf1^\perp})}|\lambda/d_n-1|\longrightarrow0 .
\]
Define
\[
R_n=\epsilon_n+\frac1{d_n}+
 \min\left\{\frac{n^{3/2}}{d_n^{5/2}},\
 \frac{\sqrt n}{d_n^{3/2}}+
 \frac{\epsilon_n^2 n}{d_n}\log\frac{e n}{d_n}\right\}.
\tag{1}
\]
Assume R_n→0. Let T_h be particle-index time of first occupation of height h≥1 in actual Cartesian-cylinder DLA from a full layer zero, and let X_h=T_{h+1}−T_h, with complete growth history \(\mathcal H_h\) through T_h. Let \(Y_\gamma\) have tail
\[
\Pr(Y_\gamma\ge a)=\prod_{j=1}^{a-1}(1+\gamma j)^{-1},\quad a=1,2,\ldots.
\tag{2}
\]
Then every conclusion of the audited sparse companion holds with its old error parameter replaced by R_n:
\[
d_{\rm TV}(\mathcal L(X_h\mid\mathcal H_h),\mathcal L(Y_{\gamma_n}))\le C R_n,
\qquad
|E[(\sqrt{\gamma_n}X_h)^r\mid\mathcal H_h]-E[(\sqrt{\gamma_n}Y_{\gamma_n})^r]|
\le C_r R_n
\tag{3}
\]
for each fixed integer r≥1, uniformly over every h and attainable history. In particular: scaled Rayleigh law with mean √(π/2), variance 2−π/2; iid joint Rayleigh limit of any fixed number of adjacent layer increments, and TV convergence before scaling to the discrete comparison vector. The exact density limit remains
\[
D(G_n)\sim\sqrt{\frac{\pi}{2nd_n}},
\tag{4}
\]
taking cylinder-height limit first at each finite n. Adaptive-mean-centered normalized CLT for arbitrary m_n→∞ as in Eq(6) of the sparse companion.

If the nontrivial adjacency eigenvalues satisfy |μ|≤C√d_n, the new sufficient condition is
\[
d_n/n\to0,\qquad d_n/\sqrt{n\log n}\to\infty.
\tag{5}
\]
The previous d_n≫n^{3/5} window is broadened for such spectrally well-distributed regular graphs, including Ramanujan-scale families. Neither (5) nor the logarithmic factor is claimed necessary.

## 2. Deterministic expansion improves the conditional leakage bound

Write d=d_n, γ=d/n, ε=ε_n. For any occupied top coordinate set A, let a=|A|≥1 and C=A∪N(A) be the occupied coordinates and their horizontal neighbors. Let Q denote the symmetric adjacency matrix. The hypothesis on L=dI−Q gives \(\|Q|_{\mathbf1^\perp}\|\le\epsilon d\), where norm is Euclidean operator norm. Decompose \(1_A=(a/n)\mathbf1+f\), \(f\perp\mathbf1\). Then
\[
\|Q1_A\|_2^2=d^2a^2/n+\|Qf\|_2^2
\le d^2(a^2/n+\epsilon^2 a),
\]
because \(\|f\|_2^2=a-a^2/n\le a\). All entries of Q1_A are nonnegative, supported in C, and their sum is da. By Cauchy–Schwarz
\[
(da)^2\le |C|\|Q1_A\|_2^2,\qquad
|C|\ge\frac{na}{a+\epsilon^2 n}.
\tag{6}
\]
Also |C|≥d+1 since any occupied vertex has d neighbors. If a=n, then C=V and subsequent hitting time zero; these inequalities remain valid.

From the audited sparse companion's construction, the first-stage unrestricted walk begins uniformly one layer above the top. Its first downward landing on top is horizontally uniform since vertical hitting time is independent of stationary horizontal chain. The subprobability of landings on paths surviving to that descent is pointwise dominated by uniform. If landing outside C, the chance of another vertical jump before hitting C horizontally is at most \(2E_x\tau_C\) (Exp(2) vertical time independent); landing in C stops immediately, or cannot enter an occupied site. Thus the discrepancy probability given the full pre-particle cluster between true category and the first-stage rule (“advance, otherwise add on top”) is at most \(2E_{\rm unif}\tau_C\). This does not assert uniform control conditional on a given survivor landing coordinate.

Let λ₂ be the positive combinatorial Laplacian gap. The principal Dirichlet matrix lower bound λ₂|C|/n yields
\[
E_{\rm unif}\tau_C\le\frac{n}{\lambda_2|C|},
\]
using the exact inverse Dirichlet system and normalized quadratic form, as checked in the parent. For large n, λ₂≥d/2. Combining both deterministic size bounds in (6), obtain the following history-uniform discrepancy upper bound:
\[
\delta_a=C_0\min\left\{\frac n{d^2},\
 \frac1d+\frac{\epsilon^2 n}{d a}\right\},
\tag{7}
\]
where C₀ is absolute and independent of history. This sharpens the previous bound as A grows. The escape may ultimately yield advance, top-add or deeper-fill; no claim it necessarily stalls.

## 3. Uniform actual duration tails still hold

The trace sandwich from the parent gives advancement probability at top count a at least \(v_a=(\gamma a/2)/(1+\gamma a/2)\), for any history. Each actual stall (deeper-fill) probability is bounded by δ_a. Set
\[
\delta_* = C_0\min\{n/d^2,\ 1/d+\epsilon^2 n/d\}.
\]
This upper bounds every δ_a. Assumption R_n→0 implies δ_*→0: since γ<1 eventually, each term of the minimum in (1) is at least the corresponding term of δ_*/C₀ (using log(e/γ)≥1). Consequently the actual duration proof of Eq(13)–(14) in the sparse companion applies once δ_*≤1/16. Growth at the first nonstall from count a has conditional probability ≤1−v_a by summing over preceding stalls, and the union bound for at least j/2 stalls among the first j trials gives probability ≤2^j δ_*^{j/2}. Hence duration J from any current top count and history satisfies
\[
\Pr(J>j\mid\text{history})\le C e^{-c\min(\gamma j^2,j)},
\qquad
\Pr(\sqrt\gamma J>x\mid\text{history})\le C'e^{-c'x}\quad(x\ge1).
\tag{8}
\]
Constants absolute for large n. The same residual-duration bound holds for the ideal process starting from any loaded count.

## 4. History-uniform coupling with the improved hazard sum

Principal trace comparison and numerator loss give per-trial TV error against the two-category ideal transition at count a bounded by
\[
C((\epsilon+1/d)\gamma a+a/n+\delta_a).
\tag{9}
\]
This is Eq(11) of the original sparse companion: nonzero trace eigenvalues differ from L eigenvalues by at most one; denominator parameter shift bounded by C(ε+1/d)γa, numerator shift a/n, and descent leakage error (7). Ideal process has no stalls; growth probability 1/(1+γa), advancement complementary. Starting from first arrival to layer h, both initial top counts are one. Couple categories maximally at each matched trial, sampling full true configuration conditional on its category. If matched up to ongoing trial j, then shared top count a=j exactly. Probability of reaching that trial without discrepancy or advance is at most \(\Pr(Y_\gamma\ge j)\le C\exp[-c\min(\gamma j^2,j)]\) by ideal tail. This includes j>n by impossibility of matched growth at full true layer.

As in the original proof, total discrepancy probability is at most the sum of this reach bound times (9). For r-th moment errors use the same bound with extra factor \(1+(\sqrt\gamma j)^r\), since after first discrepancy correct fresh future seeds and (8) bound both residual-duration moments uniformly, regardless of category or current top count. Write \(w_j=(1+(\sqrt\gamma j)^r)e^{-c\min(\gamma j^2,j)}\), or omit polynomial factor for TV. Uniformly over 0<γ≤1,
\[
\sum_{j\ge1}w_j\le C_r\gamma^{-1/2},\quad
\sum_{j\ge1}j w_j\le C_r\gamma^{-1},\quad
\sum_{j\ge1}\frac{w_j}{j}\le C_r\log(e/\gamma).
\tag{10}
\]
For j≤1/√γ the weight is bounded and sums elementary (harmonic for the last), whereas for j>1/√γ, \(\min(\gamma j^2,j)\ge\sqrt\gamma j\), and exponential integral/sum bounds the first two; for the last use \(1/j<\sqrt\gamma\) and the first tail sum bound.

Consequently the leakage part of the hazard sum using either branch of (7) gives independently
\[
\sum_{j\ge1}w_j\delta_j\le C_r\min\left\{\frac{n}{d^2\sqrt\gamma},\
 \frac1{d\sqrt\gamma}+\frac{\epsilon^2 n}{d}\log(e/\gamma)\right\}.
\tag{11}
\]
The spectral and numerator contributions in (9) are ≤C_r(ε+1/d) and C_r/(nγ)=C_r/d respectively. Together (10)–(11) give precisely R_n in (1), since γ=d/n. This proves both (3) bounds, with ideal and true durations equal on the no-discrepancy event. No unproved stationary distribution or typical-cluster expansion required.

All subsequent Rayleigh, joint-window, density and adaptive martingale conclusions of the audited parent require only (3),(8). The log ideal tail at j=⌊x/√γ⌋ tends to −x²/2, yielding Rayleigh and all moments by the uniform exponential tail; multiply the TV coupling guarantees for fixed windows at layer arrival stopping times; sum conditional means over h and use source Theorem 4.2 with fixed n first; conditional variances converge uniformly to 2−π/2 and uniform third moments yield the triangular martingale CLT. No deterministic centering for arbitrarily large m_n, nor final individual layer load when G is not complete.

In the Ramanujan-scale case ε²≤C²/d, second branch of (1) is bounded by √n/d^{3/2}+C²n d^{-2}log(en/d), tending to zero under (5); also ε,d^{-1}→0. This broadens the earlier exponent window. Priority: standard adjacency Cauchy–Schwarz neighborhood expansion is classical. This is an application of that inequality to the existing separately audited trace/leakage proof, not a new expansion theorem. The live exact-source gate must precede publication. No hardware or experimental claim.
