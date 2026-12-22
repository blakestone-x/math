# Strong endpoint Jensen controls and signed giant covariance inequalities
Dec22. Building on 1817 oriented sharp stability, define M_i=J_i^*/q (exact ordinary scalar Jensen slack normalized by q), M=Σ_{c_i≥2} M_i→0. H_i retained normalized Hellinger≤C M_i. This note derives moment/rate, scalar spread, and PURE high-root covariance controls needed for exact q→0. Actual low-branch approximation, high-star nonlinear one-sided error and finite-cut relative recombination still required. Independent audit requested.

## 1. Quantitative strong moment slack
For exponent c≥2, d_c=(E d^c)^(1/c), u_c=1−d_c≤δ, θ=q d_c/[p+q d_c]≈q, z=d/d_c, EY=E z^c=1. Jensen gap j(z)=1−θ+θ z^c−(1−θ+θ z)^c, M_c=E j/q. Ordinary Hellinger H_c≤C M_c as before.
For w=u−u_c≥0 with x=c w/d_c≥8 (increase fixed constant if needed), 
 j(z)/q ≥ (θ/q)[(1−e^{−θ x})/θ − (1−z^c)]≥c0 min(x,1/q),
using (1−θ(1−z))^c≤e^{−θx}, 1−e^{−t}≥(1/2)min(t,1), and subtract≤1. For 0≤x≤8, 1−z^{c/2}≥1−e^{-x/2}≥c1 x. For w<0, z^{c/2}−1≥(c/2)(z−1). Thus E[(cw)^2; w≤0 or 0≤x≤8]≤C H_c≤C M_c. Consequences
 E|u−u_c|≤C[√M_c/c + M_c/c + q M_c],
 Var(u)≤C[M_c/c² + M_c/c + q M_c].
Here large positive deviation with x≤1/q controlled by M_c/c for first and second moments (w≤1), extreme x>1/q probability≤C q M_c. Also for threshold τ≫u_c and cτ→∞,
 E[u;u>τ]≤C(q+1/c) M_c,  P(u>C0 ℓ/c)≤C M_c/ℓ
when c u_c≤C1 ℓ, C0 sufficiently large (1/q≫ℓ).

In remaining regime Δ>m^{2/3}, qΔ>1/100, largest retained exponent c*=max c_i≥Δ−1. Hence Var(u)≤C q M (since 1/c*≤Cq). For uniform median u0≤2δ, E|u−u0|≤3 E|u−u_{c*}|. More sharply
 k [E|u−u0|]^2=o(M).
Indeed the near+moderate contribution (√M/c*+M/c*) squared times k≤m is o(M) since c*≫√m and M→0; extreme tail contribution ≤min(Cq M,2δ) so its square times k≤Cq M kδ=O(qℓ M)=o(M).

## 2. Exact scalar margin for oriented proxy, including unit exponents
P_s^or=e_s^{−r_o}∏ E D_s^{c_i}, r_o=k−1−o, Σ c_i−r_o=m, from 1817. For c=1 moment Jensen gap zero; include those exponents in heterogeneity spread. Let x_i=log(d_i/e), x*=max. Tangent overhead ≤Cq Σ c_i(x_i−x*)². For retained c_i≥2, 1756 unbounded Jensen refinement with H*→0 gives
 Σ_{c_i≥2} c_i(x_i−x*)²≤C H*² m/c*²+C H* Σ H_i/c_i =o(M).
For unit c=1, x_i=0, x*≈δ−u_{c*}; split δ−u* into near/moderate and extreme as §1 (absolute bounded by expectation deviations); k x*²=o(M) by same argument. Thus total overhead o(qM), regardless lost unit H aggregate. Exact product Jensen ∑J_i^*=q M, P_q^or→1; subtract scalar maximum:
 P_q^or−P1^or ≤Λ_m−(1−o1)q M.
No need lost unit variance in scalar margin; q M could be very small.

## 3. Completed normalized Hellinger and pure child covariance
For c≥2 and R=1−θ+θ z, let A=1−θ+θ z^{c/2}, B=R^{c/2}, A≥B by convexity. Pointwise
 j=θ(1−θ)(z^{c/2}−1)^2+(A−B)(A+B) ≥θ(1−θ)(z^{c/2}−1)^2 +(1−θ)(A−B).
Then E(B−1)^2 =−E j+2(1−E B), and 1−EB=θ H_c/2+E(A−B), so E(B−1)^2≤C E j=C q M_c. Normalize B by its norm sqrt(E R^c)≈1 (each J^*=o(q)) to obtain **H_c(q)≤C q M_c**. Completed normalized powers bounded (Z_i(q)≥1−O(qℓ)), so variance ≤C q M_c.

Let f_c(q)=D_q^c/Z_c(q), F_c(q)=1−f_c(q) increasing in u, mean0. Then
 0≤Cov(u,F_c(q))≤C q M_c  for c≥2.
Proof subtract F_c(q) evaluated at u_c. For w≥0, (u−δ)≤w and positive difference ≤C min(q c w,1). If x=cw/d_c≥8 then product≤C q min(x,1/q), controlled by M_c; if x≤8 then ≤C q c w², controlled by q M_c/c. For w<0, both differences negative, |Fdiff|≤C q c |w|, and |u−δ|=|w|+(δ−u_c); use E w²_negative≤C M_c/c², E|w|negative≤C√M_c/c, δ−u_c≤E|w|≤C(√M_c/c+qM_c+M_c/c) from §1. Result ≤C q M_c. For c=1 exactly Cov(u,F_1(q))=q Var(u)/e_q.

## 4. Geometry of original pure high-hub tilt and covariance
Enlarge high-hub set in 1817 to include all core vertices with core degree J_h^orig≥k/ℓ^K (fixed K say 8), still ≤2ℓ^K+Oℓ^4 hubs. Separate by finite/polylog cuts, orient all remaining incident edges. If k≤ℓ^{K+5} already 1806; otherwise selected giant-degree vertices have b_h≫ℓ^5, and high-risk-only γ_h>ℓ^-3 implies b_h≥ℓ^-3/δ≫ℓ^5. Thus every selected hub b_h≫ℓ^4. Low branches are all low-risk γ≤ℓ^-3. Coarse 1817 unchanged for added low-risk hubs (f_h bounded or same lower star estimate; cut marginal mean for low-risk h≤2δ). Ordinary core max degree ≤k/ℓ^K ⇒ δ J_ord≤Cℓ^{1-K}→0.

For original s=1, define hub ν_h=d^{b_h−1}/E d^{b_h−1}, g_h=Uν_h, c_h=E d^{b_h−1}/Z_h=1+Oδ. H(ν_h)≤H_h≤C M_h by exponent monotonicity. Tail ν_h>4 has mass ∫ν_h 1_tail≤C H_h, and lies at u<u0 for large m since median ν_h→1. Bounded piece of ν_h−1 has L²≤C√H_h. Also Eν_h u≤δ. Mean shift
 |E g_h−u0|≤E_{ν_h}|u−u0|≤4 E|u−u0|+C u0 H_h.
Hence Σ_h this times √(J_h Σ_{j child}H_j) is o(M) for retained children by §1, ΣJ_h≤2k, u0√k≤C√(δℓ)→0.

For retained low children c_j≥2, f_j=d^{c_j}/Z_j bounded ≤1+Cγ_j; use sign-centered F_j=(1−f_j/f_j(u0))·f_j(u0), sign(u−u0), differs from 1−f_j only by constant. Since H small, median f_j(u0)→1, ∥F_j∥₂≤C√H_j. Negative part sup≤Cγ_j because c_j u0≤Cγ_j (half labels ≥u0 imply 1−d0^{c_j}≤2γ_j). F_h=Σ_retained children F_j; sign(u−u0), ∥F_h∥₂≤C√(J_h S_child), S_child=Σ retained H; sup F_h^-≤C Σchild γ_j≤Cℓ.
We claim
 Σ_h Cov(g_h,F_h) ≥−o(M).
Use Cov=E[(g_h−u0)F_h]−(Eg_h−u0)EF_h, mean term already o(M). Put A_h={u≤C0 ℓ/b_h} with C0 large enough u0 lower (b_h u0≤Cℓ by median normalized degree power and Z_h≥cq). Outside A_h, F_h≥0, g_h≥0, lower bound −u0 E_{A_h^c}|F_h|. §1 strong slack gives |A_h^c|≤C M_h/ℓ (b_h exponent), so summed harm≤C u0 √(k/ℓ) M=o(M).
On A_h, baseline (u−u0)F_h≥0 and g_h=u+U(ν_h−1). Positive tail ν_h>4 harms only on F_h<0; integrated harm ≤Cℓ∫u(ν_h−1)1_tail≤C ℓ u0 H_h=o(M), since δℓ→0. Bounded piece g_b=(ν_h−1)1_{ν≤4}: Cauchy restricted rows
 ||1_{A_h} U g_b||₂² ≤(Cℓ/b_h) ∫ u(y)g_b(y)^2dy
 ≤(Cℓ/b_h)[τ H_h+C(q+1/b_h)M_h],
split y u≤τ and >τ using §1 with τ=ℓ^-2 or smaller, b_hτ≫ℓ. Pair with ∥F_h∥₂ and J_h≤b_h, sum via Cauchy gives error ≤C sqrt(ℓ[τ+q+max1/b_h]) M=o(M). Thus original retained pure covariance lower.

## 5. Unit children: coarse positive covariance dominates their own completed term
Let n_h=#oriented children c_j=1, n1=sum, V=Var(u). For each hub,
 |Cov(g_h,u)−V|≤C[√(δ V H_h)+δ H_h].
Indeed g_h=u+U(ν_h−1); split bounded centered piece (L2√H, U HS√δ) and tail centered piece (L1≤C H, so sup |U g_t|≤C H, pair with |u−δ| L1≤2δ). Centering harmless. Multiply n_h and sum, using Σ n_h δ≤Cℓ:
 n1 V ≤ Σ_h n_h Cov(g_h,u)+ C√(n1 V ·ℓ M)+Cℓ M.
Thus if n1 V≫ℓ M, summed original unit covariance ≥c n1 V. More precisely choose fixed large constant K1, if n1 V≥K1 ℓ M, covariance≥(1/2)n1 V.

If n1 V≤K1 ℓ M, repeat generic sign proof §4 for F_h=n_h(u−u0) (constant shift), ∥F_h∥₂≤C n_h sqrt(V+(δ−u0)^2), and aggregate weighted S_child=n_h[V+(δ−u0)^2] sums≤Cℓ M+o(M) by §1. Mean term even simpler: |EF_h|=n_h|δ−u0|, total bound C k(E|u−u0|)^2+C kδ²Σ H_h=o(M). Outside A_h harm ≤C u0 sqrt(k/ℓ) sqrt(M·ℓ M)=o(M). Positive tail harm ≤Σ n_h u0² H_h≤C kδ² M=o(M). Bounded restricted term ≤C sqrt(ℓ[τ+q+max1/b_h]) sqrt(M·ℓM)=o(M) choosing τ=ℓ^-3 (and b_h≫ℓ^5). Therefore summed original unit covariance ≥−o(M) in small n1 V regime. Hub weights c_h/e=1+Oδ do not spoil bounds: crude each unit absolute covariance ≤V+C√δ VH+CδH, total ≤C(n1V+ℓM); in large regime multiplicative Oδ small relative n1V, in small regime δℓ M=oM.

## 6. Completed pure hub linear terms
At s=q hub ν_h(q) normalized D_q^{b_h−1} has H≤H_{b_h}(q)≤C q M_h, bounded, and g_h(q)=Uν_h(q). Retained children f_j(q) have variance≤C q M_j. Then
 Σ_h Cov(g_h(q),Σ_ret (1−f_j(q))) ≤C q M + C q√{δ k} M=o(M)
using §3 for u term and HS √δ√(q M_h) paired √(q M_j), sum Cauchy Σ J_h≤2k, δk≤ℓ. Unit f_j(q)=D_q/e_q gives covariance q/e_q times Cov(g_h(q),u). Weighted sum ≤C q n1 V + C q sqrt(n1 V ·qℓ M), bounded by C q n1 V+o(M) after Young (q²ℓ M). Thus completed linear L(q)/q ≤C q n1 V+o(M). In large unit regime original L(1)≥c n1V−o(M), so dominates q factor; small regime both completed≤o(M), original≥−o(M). This deals pure covariance signs without requiring lost unit variance→0.

Remaining: approximate actual low branch messages by pure degree in these covariance sums with relative o(M); show high-hub nonlinear one-sided original remainder and completed remainder relative o(M) or absorb by positive unit covariance; restore finite cuts with relative o(M). 1758/1747 and ordinary spectral J_ord small provide potential tools. No exact full endpoint claim yet.