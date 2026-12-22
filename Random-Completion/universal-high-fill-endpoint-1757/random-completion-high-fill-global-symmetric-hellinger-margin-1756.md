# Global high-fill scalar Hellinger margin for symmetric degree-product proxy
Dec22. For arbitrary m-edge trees, arbitrary W in hypothetical high-fill near-counterexample sequence Ψ≥Λ_m−o(q), q→0 with q>1/(2m), write b_i original nonleaf degrees (≥2), e_s=E D_s, Z_i(s)=E D_s^{b_i}, P_s=e_s^{-(k−1)}∏ Z_i(s), H_i=E(√(d^{b_i}/Z_i(1))−1)^2. Then uniformly along such sequences,
 P_q−P_1 ≤ Λ_m(p) − c q Σ_i H_i
for absolute c>0 eventually. No source shape/core count restriction; actual t vs P residual still unresolved. This extends 1719 scalar margin beyond bounded k and needs no a priori normalized concentration. Independent audit requested.

## 1. Shape-free host and proxy moment bounds
Let ℓ=log1/q≤log(2m). From 1755, δ=Eu≤Cℓ(q+1/√m), δℓ→0, δk≤Cℓ. Also directed host split proof 1712 §1 gives for every Δ (no small cap assumption in that deduction)
 δ≤C(ℓ/m + q² Δ² ℓ²/m²).
Indeed its second-moment subcount inequality and choice η=√(2δ) are source-general; only final simplification there used degree cap. Thus if Δ≤m^{2/3}, Δδ≤C(ℓ/m^{1/3}+q²ℓ²)→0.

Pendant counts l_i, b_i=l_i+d_C(i). Dropping core factors t_q≤∏ E D_q^{l_i}. Positive correlation of powers implies ∏ Z_i(q)≥e_q^{2(k−1)}∏ E D_q^{l_i}≥1−O(qℓ), and P_q≥e_q^{k−1}t_q→1. Let d_i=Z_i(1)^{1/b_i}≥e=1−δ, G(x)=p+qx. Ordinary Minkowski gives Z_i(q)≤G(d_i)^{b_i}≤exp[−q b_i(1−d_i)]. Hence Σ b_i(1−d_i)≤−q^{-1}Σ log Z_i(q)=O(ℓ). As e→1, Σ −log Z_i(1)=O(ℓ). Also ΣH_i≤Σ −log Z_i(1)=O(ℓ) because E D^{b_i/2}≥Z_i(1), so H_i≤2(1−√Z_i(1))≤−log Z_i(1).

## 2. Exact moment Jensen slack and heterogeneity overhead
By 1719 §2, for θ_i=q d_i/G(d_i)≈q uniformly and b_i≥2,
 Z_i(q)≤G(d_i)^{b_i}(1−θ_i(1−θ_i) H_i).
Thus P_q≤B_q exp(−c q ΣH_i), B_q=G(e)^{-(k−1)}∏ G(d_i)^{b_i}.
Let D=P_1^{1/m}∈[e,1], x_i=log(d_i/e), x_*=max x_i, x̄=log(D/e)=Σ b_i x_i/m. For ψ(x)=log(p+qe exp x), ψ''≤Cq on x∈[0,O(δ)]. Subtract common tangent at x_* in exact identity
 log B_q−m log G(D)=Σ b_i ψ(x_i)−(k−1)ψ(0)−m ψ(x̄).
Constants and linear terms cancel (Σ b_i=m+k−1), drop two nonpositive convex remainders: overhead ≤C q Σ b_i(x_i−x_*)². Need show S_spread:=Σ b_i(x_i−x_*)²=o(ΣH_i).

## 3. Refined unbounded normalized-power Jensen gap
Let b*=max b_i, d*=max d_i by Lyapunov, Y=d^{b*}/Z_*(1) mean1, H*=E(√Y−1)^2. For θ=b_i/b* define μ=E Y^θ, Jθ=1−μ≥0. Then b_i(x*−x_i)=−log μ, and H_i=E(√(Y^θ/μ)−1)^2. Concavity of Jθ with endpoints zero gives Jθ≤2 J_{1/2}=H* (take Y^0=1 even at zeros; valid endpoint concavity). If H*→0, μ≥1/2 eventually. New inequality
 Jθ² ≤ C θ² H*² + C H* H_i.
Indeed pointwise Jensen gap jθ(y)=1−θ+θy−y^θ. For y≥1, jθ≤C θ(√y−1)^2: on [1,4] Taylor second derivative ≤θ; beyond4 use ≤θ(y−1). For 0≤y≤1, old 1722 inequality jθ(y)≤(1−y)(1−y^θ)≤4(1−√y)(1−y^{θ/2}). Integrate and Cauchy:
 Jθ≤C θ H* + C√H*·sqrt(E(Y^{θ/2}−1)^2).
The last square expectation equals (1−√μ)^2 +√μ H_i≤C(Jθ²+H_i). As H*→0, absorb coefficient of Jθ and square to obtain claim.

## 4. Spread control in all regimes
Pass subsequences. If H* bounded below ε>0, then
 S_spread ≤ C δ Σ b_i log(d*/d_i) ≤ C δ Σ−log Z_i(1) = O(δℓ)=o(1)=o(Σ H_i),
since d_i≥e and d*≤1. Thus assume H*→0.
If b*≥m^{2/3}, apply §3 and −log μ≤2Jθ:
 S_spread ≤ C Σ Jθ²/b_i
 ≤ C H*² (Σ b_i)/b*² + C H* Σ H_i/b_i
 =o(ΣH_i),
since Σb_i≤2m, m/b*²≤m^-1/3, H*≤ΣH_i and H*→0.
If b*≤m^{2/3}, §1 gives Δδ→0, so every normalized Y_i≤(1−δ)^−Δ≤2, Var Y*→0. For bounded mean-one Y, 1722 Jensen spread gives Jθ²≤C Var(Y) Var(Y^θ), with proof jθ(y)≤C |y−1| |y^θ−1| and Cauchy absorption. Here bounded Y_i imply Var(Y_i)≤C H_i (|y−1|≤C|√y−1|), Var(Y)→0. Thus Σ Jθ²/b_i≤o(ΣH_i). This covers every sequence, no monotonicity in source shape needed.

## 5. Strict additive proxy margin
Combine spread=o(ΣH_i) and Jensen with θ_i≈q to get P_q≤G(D)^m exp(−c' q ΣH_i), where q ΣH_i=O(qℓ)→0. Since P_q→1 from §1, G(D)^m→1. Subtract P_1=D^m and use exact scalar max: P_q−P_1≤Λ_m−c'' q ΣH_i. Strict for irregular degrees. This is global symmetric scalar proxy, no oriented unit exponents yet. Residual comparison now needs relative o(q ΣH) loss-scale at s=1,q; P1 only q^{O(1)} currently, not yet ∼q. Establishing that and aggregate H concentration is next target.