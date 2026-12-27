# Explicit quantitative small-k perturbation bounds for the Apéry Jacobi matrix

Independently internally audited same-program companion, 28 Dec 2026. Parent `Polson-Sokolov-Langlands-OpenProblem30-1-Apery-Jacobi-Exact-Cubic-Weyl-Law-And-Exponential-SpectralWeights-FiniteRank-Bracketing-DiscreteWKB-Review-20261228.md`15988B SHAafa6a1b07255e1362f3bde50332ea05132a88bc542d43f0316b94d1e8a8b30ee proves both large-k leading limits. Here answer source's separate request for quantitative small-k errors with explicit rigorous brackets for every level in source table and indeed k0,…,9. Standard perturbation/min–max/Feshbach/determinant methods credited (no first general perturbation estimate claim). No additional named count. 

Source Polson–Sokolov *On Langlands Conjectures: Probabilistic Methods*, Open Problem30.1 p560, https://vsokolov.org/books/langlands/results.html and actual source https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch_zeta.tex lines1033–1106 Proposition perturbative formulas and table, explicitly says errors not bounded; line1165 asks to bound them for small k. Their second-order eigenvalue formula and first-order-product weights are
```
λ_k≈b_k+s_k,
s_k=a_k²/(b_k−b_{k−1})−a_{k+1}²/(b_{k+1}−b_k),
w_k≈w_k^pert=∏_{j=1}^k a_j²/(b_k−b_{j−1})²,
b_k=34k³+51k²+27k+5, a_k=k³, a_0=0,
```
omit missing left term at k0, empty weight product1. We prove explicit finite quantitative bounds, not necessarily optimal sharp error. Main source large-k result in separate parent. General unbounded Jacobi perturbation literature credited there; these elementary bounds directly specialize to this tractable diagonal-gap regime. No arbitrary claim of first error-bound technique.

## 1. Isolation and exact notation

Use J realization, positivity and compactness from parent. Write r_j=a_j+a_{j+1}. Deleting row and column k, let J_left (indices 0…k−1) and J_right (k+1…∞). By quadratic form diagonal dominance,
```
J_left ≤ (b_{k−1}+r_{k−1}) I (k>0),
J_right ≥ (b_{k+1}−r_{k+1}) I.
```
This uses both b_j+r_j and b_j−r_j strictly increasing for this polynomial (all polynomial coefficients positive; lower=32j³+48j²+24j+4), and omitted boundary couplings only improve row bound. Define d_L=b_k−b_{k−1}−r_{k−1} (absent k0), d_R=b_{k+1}−r_{k+1}−b_k, d=min(d_L,d_R) with absent=∞, q²=a_k²+a_{k+1}². Suppose d>2r_k, sufficient stronger than d>2q since q≤r_k. Actual holds k0,…,9 exactly by integer arithmetic checker below. 

Decouple central site b_k from both sides, J0=J_left ⊕ b_k ⊕ J_right, whose kth eigenvalue (zero-index) is b_k. Perturb by coupling vector g=a_k e_{k−1}+a_{k+1}e_{k+1}, offdiag rank≤2 operator norm q. Min–max yields |λ_k−b_k|≤q≤r_k. Moreover λ_k isolated in gap between left/right rest spectra since d>2q. If v normalized eigenvector, coordinate v_k nonzero (otherwise rest invertibility forces zero). Exact Schur/Feshbach:
```
λ−b_k = ⟨g,(λ−J_rest)^−1 g⟩,
v_rest = (λ−J_rest)^−1 g v_k.
```
Thus |λ−b_k|≤q²/(d−q)≤ Δ_0:=q²/(d−r_k)<r_k<d. This is initial explicit rational shift bracket, without estimating λ numerically.

## 2. Second-order eigenvalue residual

Let Δ<d be any valid |λ_k−b_k|≤Δ. Define positive adjacent gaps G_L=b_k−b_{k−1}, G_R=b_{k+1}−b_k. At left endpoint (if k>0), resolvent scalar R_L=⟨e_{k−1},(λ−J_left)^−1 e_{k−1}⟩. Its Schur denominator is λ−b_{k−1}−a_{k−1}² R_inner, with missing inner block omitted if k=1. R_inner is endpoint inverse of inner truncated left block, whose spectrum stays below b_k−d_L by same form bound. Consequently |R_inner|,|R_L|≤1/(d_L−Δ), |λ−b_{k−1}|≥G_L−Δ. Exact difference from simple reciprocal gives
```
|R_L−1/(λ−b_{k−1})|
 ≤ a_{k−1}²/[(G_L−Δ)(d_L−Δ)²].
```
Likewise right endpoint R_R=⟨e_{k+1},(λ−J_right)^−1 e_{k+1}⟩:
```
|R_R−1/(λ−b_{k+1})|
 ≤ a_{k+2}²/[(G_R−Δ)(d_R−Δ)²],
```
using inner right tail above b_k+d_R. Signs of inverses differ but absolute bounds valid. Reciprocal difference replacing λ by b_k bounded by Δ/[G_{L/R}(G_{L/R}−Δ)]. Insert into Feshbach (left and right decoupled):
```
|λ_k−b_k−s_k|≤ E_k(Δ)
 = a_k² [Δ/(G_L(G_L−Δ))+a_{k−1}²/((G_L−Δ)(d_L−Δ)²)]
 + a_{k+1}² [Δ/(G_R(G_R−Δ))+a_{k+2}²/((G_R−Δ)(d_R−Δ)²)].
```
Left bracket omitted k0 and outward a_0=0 k1. This is explicit error bound using only integer coefficients and rational Δ. Improve Δ recursively by Δ←min(Δ,|s_k|+E_k(Δ)); remains valid and denominators positive. For convenient certified computation, one may round the new candidate |s_k|+E_k(Δ) upward to 10^-6 before taking min; any upward rounding preserves validity. Table below uses 3 such iterations from Δ0. No assumption of convergent iteration to exact eigenvalue, valid finite number steps.

## 3. Multiplicative weight error with determinant cancellation

At normalized v, above Feshbach gives
```
(1+q²/(d−Δ)²)^−1 ≤ |v_k|² ≤1.
```
Let p_k(λ)=coordinate k of regular eigenvector divided by coordinate0, as parent. Exact continuant p_k(λ)=det(λ I−J_left)/(∏_{j=1}^k a_j), including k0 p0=1. All λ−J_left positive definite. Then
```
w_k=|v_0|²=|v_k|²/p_k(λ_k)².
```
Write h_j=b_k−b_j, j<k, and G=diag(λ−b_j) on left block, all positive (≥h_j−Δ). Define symmetric C=G^-1/2 T_left G^-1/2 with offdiag a_j/√[(λ−b_{j−1})(λ−b_j)], zero diagonal. Then 
```
det(λ−J_left)=∏_{j<k}(λ−b_j) det(I−C).
```
Using min diagonal h_{k−1}−Δ and row sum bound ||T_left||≤r_{k−1}, we have ||C||≤ρ:=r_{k−1}/(h_{k−1}−Δ)<1 in our regime (valid when k>0, k0 defineρ=0). Indeed d>2r_k≥2r_{k−1} and h_{k−1}=d_L+r_{k−1}≥d+r_{k−1}, subtract Δ<r_k<d/2. Direct trace bound 
```
tr C² ≤ B:=2Σ_{j=1}^{k−1} a_j²/[(h_j−Δ)(h_{j−1}−Δ)].
```
The matrix C is bipartite (anticommutes with alternating sign diagonal), so eigenvalues occur ± pairs and all odd trace powers vanish. Thus log determinant has exact convergent series
```
0≤−log det(I−C)=Σ_{m≥1} tr C^(2m)/(2m) ≤ B/[2(1−ρ²)],
```
using tr C^(2m)≤||C||^(2m−2) tr C². No unstable cancellation of linear terms. For all j<k,
```
|log[(λ−b_j)/h_j]| ≤ Δ/(h_j−Δ),
A:=Σ_{j<k} Δ/(h_j−Δ).
```
This follows mean value of log or integral, positive denominators. Combining exact determinant ratio with central-coordinate estimate:
```
−[2A+q²/(d−Δ)²] ≤ log(w_k/w_k^pert)
                  ≤ 2A+B/(1−ρ²).
```
Lower uses log(1+x)≤x and −log det≥0. Empty sums for k0=0. Thus quantitative multiplicative bracket even when w_k very tiny: errors in log of weight ratio, not absolute O(perturbation) bound that would swamp these spectral masses.

## 4. Exact rational table for source's low levels

Using d>2r_k and Δ0, apply three finite refinements with upward 10^-6 rounding as above. The following table records **certified upper bounds multiplied by 1000**, rounded upward by exact rational arithmetic:
```
k | 1000 E_k(Δ)/|s_k| | 1000 lower-log error | 1000 upper-log error
0 |   7 |  1 |  0
1 |   6 |  8 |  3
2 |   9 | 11 |  6
3 |  14 | 15 |  9
4 |  21 | 21 | 13
5 |  31 | 28 | 17
6 |  44 | 35 | 22
7 |  62 | 44 | 28
8 |  85 | 55 | 34
9 | 114 | 66 | 41
```
For example at k9, |λ−b−s_k|≤0.114|s_k| and e^-0.066≤w_k/w_k^pert≤e^0.041, while at k1 the shift error≤0.006|s_k| and weight log ratio in [−.008,.003]. These are rigorous (deliberately conservative, not rounded numerical eigenvalues). Source observed much tighter errors for eigenvalue shift, but now quantitative proved bounds; no assertion optimality. Exact replay checker `Polson-Sokolov-Apery-Jacobi-SmallK-Perturbation-Error-Exact-Rational-Checker-20261228.js`1795B SHA6c901b7014aef10a826b10cb235396c06567feae9416e9e74b96b739b3a36a4d uses BigInt rational operations and upward rounding, asserts isolation and ρ<1, prints listed rows. All arithmetic including normalization bounds exact. Computation is reproducibility of explicit finite formulas, not numerical proof of eigenvalues. The formulas apply to any additional k with stated isolation (not claimed at arbitrarily large k).

## 5. Scope

This separate companion answers quantitative small-k bound request in original source, with the leading asymptotics in parent giving the actual distinct large-k phase. Doesn't claim simple exact elementary eigenvalues; spectrum transcend equation/closed form is still a separate source request. No external claims until independent audit.
