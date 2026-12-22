# Exact agreement of Maillard's finite-time Lévy mean and actual long-run cubic speed
Dec22 17:55 UTC. Independent algebraic identity supporting the skeleton-sandwich speed theorem 1752. Does not by itself prove positive/negative increment UI. Uses primary Maillard arXiv1304.0562, §2.1.2 p11, Lemma3.3(3.7),(3.8), Theorem1.1, eq(3.89). 

## 1. Identify Maillard's stopping-line W with physical derivative D
Maillard's BBM variance1 and binary birth rate1/2, critical drift−1; change physical coordinates x'=√2 y,t'=2t from our actual original rate1 variance1 model gives exactly this. His breakout stopping line is at a−b+(1−μ)t relative to root a, drift−μ; subtract line's linear component and old root so coordinate is critical BM drift−1 started0. Thus W_b=b e^-b R_b, where R_b is count of first hits of -b in unrestricted critical BBM. Lemma3.3 gives its limit law W, tail xP(W>x)→1, c3.8=lim(E[W;W≤x]−ln x).

To see W=D in the exact normalization without unknown multiplier, kill all labels at upper H>0. The nonnegative derivative harmonic martingale in this killed tree is D_t^H=Σ(H−X)e^X among alive killed-tree labels. Its mean H and L² boundedness follow centered BM spine and halfline Green: Brownian quadratic potential and birth quadratic potential are bounded by constant times ∫_{z≥0}e^{H-z}(1+z²) min(H,z) dz<∞, z=H−X. In Maillard unit-time convention the motion variance is1 and branch rate1/2; these only affect finite constants. Consequently D_t^H is UI, converging to D^H. Let F_b^H be the entire killed tree exposed up to each lineage's first hit of -b, or until killed at H. These sigma fields increase with b and exhaust the killed tree, since at every fixed time there are finitely many labels and continuous paths. For fixed b, the BBM confined between -b and H has exponentially decaying expected count at long times by the tilted Dirichlet heat, hence dies almost surely. The full branching property and UI imply E[D^H|F_b^H]=(H+b)e^-b R_b^H, where R_b^H counts lower hits before upper kill. Therefore (H+b)e^-b R_b^H→D^H in L¹ and a.s. along integer b, sufficient for limit law. Full raw martingale Σe^X has mean1 and Ville yields probability of any ancestor ever hitting H≤e^-H. On no upper hit, R_b^H=R_b and D_t^H=Σ(-X)e^X+H Σe^X, so D^H=D since critical additive martingale converges to0. Let H→∞ after b→∞. This proves the unrestricted W_b converges in probability to the canonical D along integer b, so Maillard W has exactly same distribution as D. No arbitrary normalization constant.

## 2. Relate truncated derivative finitepart to the log reward
Write F(x)=P(D>x). Since xF(x)→1,
 ∫₀^r F(x)dx=E[D;D≤r]+rF(r)=ln r+c3.8+1+o(1).
By Tonelli E log(1+sD)/s=∫₀∞ F(x)/(1+sx)dx. Subtract ∫₀^{1/s}F. After u=sx, this difference is
 ∫₀∞ [F(u/s)/s] [1/(1+u)−1_{u≤1}] du.
Uniform domination follows F(x)≤C/(1+x) by tail bound, hence F(u/s)/s≤C/u, and bracket O(u) at0, O(1/u) at∞. Dominated convergence gives limit ∫₀∞[1/(1+u)−1_{u≤1}]/u du=−ln2+ln2=0. Thus γ=c3.8+1 exactly. No Euler constant term remains in this particular log-reward finitepart identity.

## 3. Lévy mean
Maillard Theorem1.1 gives characteristic exponent iλ c+π²∫(e^{iλx}−1−iλx 1_{x≤1}) Λ(dx), Λ pushforward of y^-2 dy (y>0) by x=ln(1+y), and c=π²(c3.8+c3.89−ln(2π²)). Eq(3.89) defines
 c3.89=∫₀∞ [ln(1+y)1_{ln(1+y)≤1}−y1_{y≤1}]y^-2 dy.
Mean exists since ∫_{x>1}x Λ(dx)<∞ (exponential jump tail). Adding mean of large uncompensated jumps,
 c3.89+∫_{x>1}x Λ(dx)
 =∫₀∞ [ln(1+y)−y1_{y≤1}] y^-2dy=1.
Last integral: primitive of ln(1+y)/y² is −ln(1+y)/y+ln y−ln(1+y); subtract ∫_ε^1dy/y and take endpoints ε→0,M→∞. Therefore E ℒ_M(t)=π²(c3.8+1−ln(2π²))t=π²(γ−ln(2π²))t. On actual physical time t_i the limit uses ℒ_M(2t_i), so mean matches exactly the 1752 stationary speed asymptotic. This is an internal consistency check, not use of unproved uniform integrability to derive speed. In particular convergence of both means and weak laws is insufficient for signed UI without one-sided tail control, and initial arbitrary Good shift differs from initial quantile. Do not infer moment convergence from this identity alone.
