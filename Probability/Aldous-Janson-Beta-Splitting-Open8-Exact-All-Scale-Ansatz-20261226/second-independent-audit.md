# Cold independent audit: Aldous–Janson Open Problem 8, harmonic descent exact positive expansion

2026-12-26. Reviewer independent of author. Frozen manuscript 22286 bytes, recalculated SHA256 8e7bd100ca72d7c9d8176a9aebfa5525738a82cd1916164bda8ce60aa9a74f9e. Exact source as in title.

Mathematical verdict: PASS. Required publication wording clarification: explicitly credit the finite-pair bound already given by Brandenberger–Chin–Mossel, not simply their asymptotic bounds, and their proven special case of Ansatz (i). Novelty beyond those earlier results remains provisional.

## 1. Primary source verification and earlier bounds

Direct primary source arXiv:2303.02529v3, https://arxiv.org/pdf/2303.02529v3, §4.7 p39: Open Problem 8 and Ansatz 20 literally use a nonnegative polynomial-growth sequence with sums k=2..n; diagonal a(n,n)=1 remains included. Their request explicitly includes both finite/convergent and divergent sums. No misinterpretation.

Direct paper III arXiv:2412.09655, Appendix C and §6 equation (6.2), gives ∫ x^{s−1}dΥ(x)=1/(ψ(s)−ψ(1)), Re s>1. It explicitly states no explicit inverse Mellin formula known, and near-zero density expansion. Equation (6.10) exactly gives time-integral expected clade count binom(n,k) ∫x^{k−1}(1−x)^{n−k}dΥ(x); using §6.6 and expected-clade identity E N_n(k)=n a(n,k)/k yields the manuscript beta transform. Direct Svihla arXiv:2611.00347 Thm2.1 (2.1) has asymptotic equivalence as n→∞, k=o(n), of the full gamma series with negative roots, exactly matching this new equality termwise after λ_j=1+|s_j|. The manuscript credits prior sublinear asymptotic.

Direct Brandenberger–Chin–Mossel arXiv:2505.24821v3 (21 Sep 2026), Thm1.1(ii): x_n−x≤(2/log 2)·k x_k/(n−k), every n>k. Applying x_n=a(n,k), x_k=1 gives the explicit finite-pair bound 2k/[log 2·(n−k)]. Their normalized sequence a(n,k)/k instead gets 2/[log 2·(n−k)]. Do not accidentally state the latter for unnormalized a. Thm1.1(i),(iv)–(v) prove monotonicity and sublinear rates, and p3 additionally states Ansatz (i) holds for f(k)=O(k^{−ε}) for ε>0. These are genuine partial earlier explicit results; publication must say new positive exact representation, sharper relative/error bounds, all-scale asymptotics and disproof/corrected criterion, not first explicit nonasymptotic bound. Author bibliography PDF not accessible to my web tool; author reports direct check, but no additional novelty assertion here.

## 2. Exact reciprocal expansion and inversion

Independent derivation: φ_N(s)=H_N−Σ_{m=1}^N 1/(s+m), derivative sum positive; each component (-j−1,-j) increases from −∞ to +∞. Zero at 0 and N−1 negative zeros exhaust numerator degree N (constant limit H_N>0 gives degree N). Reciprocal has simple poles at roots and constant 1/H_N, positive residual weights reciprocal derivatives. At fixed negative interval φ_N→φ uniformly including derivatives on interior compact subsets by summands O(m^−2), so roots and weights converge, with λ_j∈(j,j+1). Positive truncation implies c_0/s+Σ c_j/(s+λ_j) ≤ 1/φ(s); each c_j>0.

Subtract finite partial fractions at s and 1. For j≥J absolute difference bounded by |1−s|/(s+J)·c_{j,N}/(1+λ_{j,N}); sum bounded by (1/φ_N(1))·|1−s|/(s+J), and φ_N(1)=Σ1/[m(m+1)]=N/(N+1)>0. Uniform tail tends zero, leaving possible residual constant independent of s. It is nonnegative at s=1 by positive truncation. φ(s)→∞ as s→∞ (each positive summand increases to 1/m); c0/s and each c_j/(s+λ_j)→0 dominated by summable weights at one. Therefore constant is zero; no missing mass at infinity.

For s_j=−j+δ_j, derivative terms corresponding to m=j−1,j are (1−δ_j)^−2+δ_j^−2≥8. Thus c_j≤1/8, λ_j>j ensure exponential series locally uniform for t>0. Tonelli gives exact Laplace reciprocal. Translate x=e^{−t} giving measure u(−log x)dx/x; multiplying by x gives finite positive measures whose moments all coincide by primary (6.2), hence uniqueness by Weierstrass on [0,1]; no atom at zero introduced by multiplication, both extended by zero endpoints. Divide by x on (0,1). PASS.

## 3. Exact beta transform, diagonal and relative bounds

H_p binom(n−1,p) * beta(p,n−k+1)=H_p/p exactly, p=k−1. Since p+ (n−k+1)=n, E[B^z]=Γ(p+z)Γ(n)/[Γ(p)Γ(n+z)]. Positive series terms give H_p c_j Γ(p+λ_j)Γ(n)/[Γ(k)Γ(n+λ_j)] including n=k; Mellin of finite positive exponent ensures convergence. c0 term yields exact known a(k). Ratio at n to n=k for each term is product m/(m+λ_j), m=k,...,n−1. Since λ_j≥λ1, summing yields (4). This ratio equals moment E[X_j^{n−k}] of Beta(k,λ_j). Positive weights at diagonal sum 1−a(k), which is >0 since ζ(2)>1 and H_p/p≤1. Complete monotonicity is strict on (0,1) by E[X^{n−k}(1−X)^ℓ]>0. No illegitimate exchange involving signed differences.

Reflection ψ(1−s_j)−ψ(s_j)=πcot(πδ_j); since positive argument j+1−δ_j strictly increases with j, RHS increasing, so δ_{j+1}<δ_j, λ_{j+1}−λ_j>1. Therefore tail ≤ b^{λ+1}/[8(1−b)] for 0<b<1. For Beta(p,n−k+1), exact ratio E[B^{λ+1}/(1−B)]/E[B^λ]=(p+λ)/(n−k), finite n>k. This matches (3) constants precisely. For n=k this ratio intentionally excluded, exact series and product bound still valid.

## 4. Origin and asymptotic regimes

As j large, ψ(j+1−δ_j)=log j+o(1), πcot(πδ_j)~log j => δ_j log j→1; derivative reflection ψ'(s_j)+ψ'(1−s_j)=π²csc²(πs_j), positive-side derivative O(1/j), gives c_j~δ_j²~1/log²j. λ_j−j∈(0,1). At t↓0, split j at t^{−1+ε}, t^{−1−ε}. Short part O(t^{−1+ε}), long part O(t^{-1}e^{-t^{-ε}/2}); both negligible vs t^{-1}/log²(1/t). Middle e^{-λ_jt}/e^{-jt} uniformly→1 and log j within (1±ε)log(1/t); comparison to geometric sum yields u(t)~1/[t log²(1/t)]. g(y)=y(u(-log(1−y))−c0) bounded, tends zero both endpoints and near 0 satisfies g~1/log²(1/y). At y→1 use positive spacing geometric tail including first residue ≤ (1−y)^λ/(8y).

Sublinear: exact beta moments M~fixed-order gamma-ratio products; uniform comparability to (k/n)^λ with k bounded or growing and k≤n/2; error bracket bounded there. For k/n→x∈(0,1), beta mean tends x, var→0. Bound u≤c0+C/(1−B), and E[(1−B)^−2]=(n−1)(n−2)/[(n−k)(n−k−1)] uniformly bounded for large n, yields uniform integrability and convergence of expectation. H_p/p ~ log n/(nx), subtraction c0 yields positive error.

Near diagonal s=n−k≥1, s=o(n): beta tilt from Y∼Beta(s+1,p) by 1/Y gives factor (n−1)/s and Y'∼Beta(s,p). Q=n/s→∞. E Y'=s/(n−1)≤2/Q; E(Y')^{-1/2}=Γ(s−1/2)Γ(n−1)/[Γ(s)Γ(n−3/2)]≤C√Q, valid s≥1. Markov inequalities P(Y'>Q^{−1+ε})≤2Q^{-ε}, P(Y'<Q^{−1−ε})≤CQ^{-ε/2}. On intermediate interval g asymptotic uniform since max argument tends zero, log factors (1±ε)^{-2}; tails bounded g times probability o(log^{-2}Q). Let ε↓0. Thus E g(Y')~log^{-2}Q along every such integer sequence including fixed s. H_p/p ~ log n/n yields d~log n/[s log²Q]. a(k)=~c0 log n/n negligible because Q/log²Q→∞. Compare exact s=1 case a(n,n−1)=1/H_{n−1}, consistency check: scales 1/log n as predicted. Uniform near-diagonal comparison against log n/[s log²(e n/s)] follows by sequence compactness s/n∈[0,1/2], positive continuous macroscopic constants or asymptotic ratio 1 near zero, finite small n positive. Diagonal d=1−a(n)∈[1−c0,1), proof exact.

## 5. Corrected summation and source counterexamples

Comparison weights partition all indices k≥2 across k≤n/2, n/2<k<n, and k=n. Summing nonnegative f gives T_n−S_n≍A_n+B_n with f-independent positive constants. If S∞ finite, A_n→0 dominated by summable a(k)f(k); hence B_n→0 iff original convergence. If S∞ infinite, normalized difference criterion iff T_n/S_n→1. Bounded sparse f supported k=2^(2^j) has Σ a(k)<∞, but n at supported diagonal has difference≥1−a(n)→1. Exact source (i) false because diagonal included; no growing weights necessary.

For f(k)=k^p, p>0, S_n~c0 n^p log n/p by summing k^{p−1}log k. Use source beta transform rewriting T_n as Υ integral of H_{K−1}K^p1_{K≥2}, K=1+Bin(n−1,x). Pointwise x∈(0,1), K/n→x, H_{K−1}/log n→1 in probability, factors bounded hence expected normalized integrand→x^p. For p≤1, K≤2(K−1) on K≥2, Jensen gives bound 2^p x^p; for p≥1, (K/n)^p≤K/n≤2(K−1)/n gives bound 2x. Harmonic ratio uniformly bounded. Υ-integrability of x^{min(p,1)} follows exact positive Mellin transform. Dominated convergence gives T_n~n^p log n/φ(p). Ratio pζ(2)/φ(p)>1 due strictly termwise φ(p)<pζ(2), all p>0. This checks the strong disproof of (ii), with no issue about nonnegative unbounded integrability.

## Final

Mathematical PASS on all statements A–C and endpoint/uniformity details. Source exact current named question checked. Publication should add explicit prior finite-pair BCM bound and special convergent Ansatz class; they do not negate the all-pair positive equality, refined relative inequalities, complete monotonicity, macroscopic and near-diagonal exact asymptotics, or corrected necessary/sufficient criterion and general polynomial-weight disproof. No external first-priority or peer-review claim.
