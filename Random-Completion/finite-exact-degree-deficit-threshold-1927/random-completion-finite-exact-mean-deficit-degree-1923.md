# Finite exact normalized Minkowski under mean missing degree × source max degree small (all p, no m bound)
Dec22. **New candidate theorem:** There exists an absolute c>0, computable from elementary estimates, such that for every finite tree T with m≥2 edges, every graphon W, if δ Δ(T)≤c (δ=∫(1−W)), then
 t(T,p+(1−p)W)^{1/m}≤p+(1−p)t(T,W)^{1/m}
 for every p∈(0,1), strictly unless d_W regular. Hence exact ZWW gain bound and equality classification hold in this host regime for EVERY m, no near-optimality or large-source assumption. This extends the earlier qΔ-small expansion (1757) and high-fill relative telescope (1758) in a different parameter: δΔ small, p arbitrary. Key new idea is a scaled-derivative normalized rooted recurrence using the 1-Lipschitz exactly-one probability of independent Bernoulli variables; avoids global lower bound on t(T,W) when mδ is enormous. Requires cold audit. No claim for arbitrary hosts.

## 1. Scalar proxy normalized Minkowski globally in δΔ-small regime
Write D_s=1-su, e_s=E D_s, X_s=1-sU, U=1-W, s∈(0,1], and P_s=e_s^{-(k-1)}∏_{v nonleaf} E D_s^{b_v}, k core size. Let a_i=b_i−1≥1. Sum a_i=m−1. For raw translate y=d+t with s=1/(1+t), e=E y, ν probability density y/e (equivalently D_s/e_s), M_i=(Eν y^{a_i})^{1/a_i}, Y_i=y^{a_i}/M_i^{a_i}, z_i=1−e/M_i≥0, R_i=EνY_i^{1−1/a_i} (R_i=1 for a_i=1), Z=P(raw)^{1/m}=(1+t)P_s^{1/m}. The exact scalar derivative identity of 1745/1722 (one zero atom, weights a_i/m and 1/m) is
 1−Z'= Z/(me) [Σ z_i−m(AM−GM)+Σ(a_i+1)(1−R_i)(1−z_i)],
 AM=1−Σ a_i z_i/m, GM=e/Z.
Because M_i≤1+t, z_i≤sδ. For x_i=1−z_i and weighted arithmetic mean A, Taylor of log at A gives log A−E log x_i≤Var_w(x_i)/(2(1−sδ)^2); hence A−GM≤same (A≤1, 1−exp(−z)≤z). Thus
 m(AM−GM)≤[sδ/(2(1−sδ)^2)] Σ a_i z_i≤[δΔ/(2(1−δ)^2)] Σ z_i.
For δΔ sufficiently small this is at most (1/2)Σ z_i. No near-opt variance assumption. All normalized degree-power moments E D_s^a ≥e_s^a≥exp(−2δΔ)≥1/2 for a≤Δ, and Eν D_s^a likewise (positive association). Therefore uniform derivative margin
 1−Z' ≥ c0 P_s^{1/m} σ_s/m,  σ_s=Σ Var(D_s^{b_v−1}).
Proof of positive margin: z_i≥Var(D_s) since M_i/(1+t)≥Eν D_s=e_s+Var(D_s)/e_s and e_s, M_i/(1+t)≤1. For a≥2, Y_i bounded≤2, Eν Y_i=1; uniform strong concavity of x^{1−1/a} on [0,2] gives (a+1)(1−R_i)≥c Varν Y_i (second derivative magnitude lower ≥c/a even near zero). Transfer to uniform variance of D_s^a: on D_s≥1/2 the ν density ≥1/2, so E[(D_s^a−EνD_s^a)^2] there ≤2 Varν(D_s^a). Complement has probability≤C Var D_s by e_s≥3/4, integrand≤1. Thus Var D_s^a≤C(VarνY_i+Var D_s). For a=1 directly z_i≥Var D_s. Also Z/e=P_s^{1/m}/e_s bounded factor. This proves the scalar margin with absolute c0, uniform s→0.

## 2. Uniform normalized messages and scaled derivative recurrence
Core-edge hybrids assign X_s or Q_s=D_s⊗D_s/e_s to every retained core edge; pendant leaves integrate to D_s. Rank-one edges factorize a scalar and D_s at parent. For any directed side branch, normalize its root conditional density f_v=F_v/E F_v. For child i, normalized actual edge factor X_s f_i=1-s U f_i (using E f_i=1); a rank-one factor after dividing its scalar is D_s. Every factor ∈[0,1]. If all children f_i≤2, each actual mean deficit is s E[u f_i]≤2sδ, artificial/pendant factors have deficit sδ. Thus local product G_v has mean ≥1−2sδ b_v≥1−2δΔ≥1/2. Induction gives f_v≤2 for every hybrid and every root, including full branch. No bound on total tree density needed.

Let d=number of child edges including leaves (deg_T(v)−1 for side of ordinary/core edge), B_v=D_s^d, r_i=s U(f_i−1) for actual child (zero for rank-one/leaf). Then
 ||G_v−B_v||₂≤s√δ Σ_i ||f_i−1||₂
 by product telescoping and HS(U)≤√δ.
For the scaled derivative, write factors as 1−a_i where a_i=s U f_i actual and su otherwise. Since E f_i'=0,
 s ∂_s a_i=a_i+s U(s f_i') (actual), a_i for other.
Thus
 s G_v' = −F_1(a_1,...,a_d) − Σ_actual [s U(s f_i')] Π_{j≠i}(1−a_j),
 where F_1 is the exactly-one probability for independent Bernoulli probabilities a_i. Likewise s B_v'=−F_1(su,...,su). The function F_1 is 1-Lipschitz in each coordinate: partial derivative is P(no other success)−P(exactly one other success) of absolute value ≤1. Therefore
 ||s G_v'−s B_v'||₂ ≤ s√δ Σ_i (||f_i−1||₂+||s f_i'||₂).
All bounds absolute, no q0 lower bound and no factor d in derivative errors. Since both product means ≥1/2 and |s B_v'|≤1, quotient rule yields
 ||f_v−f_v^0||₂+||s(f_v'−(f_v^0)')||₂ ≤ C s√δ Σ_i h_i,
 f_v^0=B_v/E B_v, h_i=||f_i−1||₂+||s f_i'||₂.
Indeed for derivative, expand exact difference using s(G'−B'), G−B, and mean differences; use ||G||∞≤1, baseline derivative bounded, means≥1/2. No bound on actual sG' needed since its difference is explicit.
Pure derivative norm ≤C sqrt(Var D_s^d): median power D_s(u0)^d≥c since E D_s^d≥1−d sδ≥1−δΔ and median below causes mean deficit ≥half median deficit. Write r=(D_s/D_s(u0))^d, then −s r'=d/D_s(u0)(r^{1−1/d}−r), sign changes at r=1, absolute ≤C|r−1| for every d≥1 (r≤constant, near1 mean value or concavity, r≤1 gives d(r^{1−1/d}−r)≤1−r by Bernoulli inequality; check d=1 exact). Median-centered L2 ≤sqrt(3 Var D_s^d)/D_s(u0)^d. Normalize r by Er to bound scaled derivative. The d=0 case is trivial.
Consequently h_v≤C√V_v+C s√δ Σchild h_i, V_v=Var D_s^{b_v−1}, uniformly over all directed core sides and all hybrids.

## 3. Relative log density and scaled derivative telescope
For a single core edge, keep other hybrid kernels fixed; normalize the independent side root messages f_A,f_B. Then actual vs Q edge density ratio is a/b where a=E X_s f_A f_B, b=E Q_s f_A f_B, both ≥1/2 for δΔ small: a≥1−4sδ, b=e_s^{-1}(E D_s f_A)(E D_s f_B)≥(1−2sδ)^2. R_s=X_s−Q_s has zero row and column sums; its HS norm and that of sR_s' ≤C s√δ (direct expansion using δ and u≤1). Since E f_A=E f_B=1,
 |a−b|+|s(a'−b')|≤C s√δ h_A h_B.
For log derivative use quotient rule. Write h_A^0=||f_A−1||₂≤1 (f_A≤2), h_A^1=||s f_A'||₂, and similarly B. The undifferentiated difference satisfies |a−b|≤C s√δ h_A^0 h_B^0. Since b=e_s^{-1} E D_s f_A E D_s f_B and E f_A'=0, |s b'|≤C[sδ+s√δ(h_A^1+h_B^1)]. Multiplying by |a−b| and using h_A^0,h_B^0≤1 bounds the extra quotient term by C s√δ h_A h_B. Thus
 |log(a/b)|+|s ∂_s log(a/b)|≤C s√δ h_A h_B.
Unroll recurrence from §2 on each directed side by its unique simple paths. Sum over core edge replacements: each pair of source core vertices with distance L contributes at most L times by the separating edge lying on its path, regardless of changing hybrids. Core adjacency spectral norm ≤2√Δ. Hence for C s√(δΔ)<1/2:
 |log(t_s/P_s)|+|s ∂_s log(t_s/P_s)|
 ≤C Σ_{L≥1} L(C s√δ)^L ⟨√V,A_C^L√V⟩
 ≤C s√(δΔ) σ_s.
Fully Q-replaced density is exactly P_s by pendant integration, and this is relative log rather than absolute error, so it remains valid when t_s exponentially small.

## 4. Exact finite conclusion by raw Minkowski derivative
Let F(t)=t(T,W+tJ)^{1/m}=(1+t)t_s^{1/m}, s=(1+t)^−1, and scalar Z(t)=(1+t)P_s^{1/m}. Then
 F'(t)=t_s^{1/m}[1−(s/m)∂_s log t_s],
 Z'(t)=P_s^{1/m}[1−(s/m)∂_s log P_s].
From §3 and σ_s≤k≤m, |log(t_s/P_s)|/m≤C s√(δΔ), so |t_s^{1/m}/P_s^{1/m}−1|≤C s√(δΔ) σ_s/m. Also |s ∂_s log P_s|≤C m sδ: each moment derivative absolute ≤b_i sδ and denominator≥1/2, plus e_s factor, sum b_i≤2m. Therefore
 |F'−Z'|≤C P_s^{1/m} s√(δΔ) σ_s/m.
Combine with scalar margin: choose absolute computable c small enough that C√c≤c0/2 and all previous inequalities hold. Then F'(t)≤1−(c0/2)P_s^{1/m}σ_s/m for every t≥0, strictly below1 if Var(u)>0 (at least one core vertex a≥1). Integrating to t=p/q and multiplying q gives strict normalized Minkowski. Regular host equality by leaf integration. Scalar gain maximization gives strict ZWW except optimal regular graphons. This proves finite theorem if audited.

This is an unconditional exact theorem for the mean-missing-degree regime δΔ≤c, rather than small q or source asymptotics. It does not solve endpoint or p arbitrary for hosts with δΔ large. In particular degree regularity need not be nearly pointwise: arbitrary exceptional rows are allowed, and mδ may grow without bound. Next possible route: combine with conditional deletion dense-host inequality or prove a near-opt host at finite m must satisfy δΔ small except true giant hubs, then signed giant corrections.