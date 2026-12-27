# Doeblin bridge layers for every sparse iid-destination triangular array: exact standardized Gaussian law and second-order stationary mean

Two independent internal mathematical/source audits passed, 27 December 2026. This strengthens the diffuse triangular theorem in the frozen parent [paper.md](paper.md), 22520 bytes SHA256 6a55511313721354c5fdc2ef95941bec20aab0f57a728eb770b8b6abb742ec3f, whose underlying source is Baccelli–Haji-Mirsadeghi–Murphy arXiv:1811.10058, *Doeblin trees*, physical pp34–35 Proposition4.22 Eqs24–26 and following explicit closed-form kernel/stationary law question. That source's full finite-set kernel and finite stationary determinant answer remain unchanged; this is a distinct large-state asymptotic companion within the same program, not a separate named problem count. Independent cold review pending. The present proof is self-contained given the base exact occupancy update and elementary finite stationary existence (also reproduced below).

## 1. Result

For each row n let S_n be a finite set, o_n a tagged root, and p=(p_j) a strictly positive probability vector. The original Markov transition has identical rows P(x,j)=p_j. Random maps are fully independent over all time steps and starting states, as in primary source; in particular this is not one common iid choice per entire layer. The actual stationary bridge set B_t consists of images at t of all tagged-root paths initiated at past times, including the current root o_n. Let \(K=|B_0|\) and omit n in row notation. Write
\[
 R=\left(\sum_j p_j^2\right)^{-1/2},\qquad R\longrightarrow\infty.
\]
This is the **only** asymptotic sparsity hypothesis. No max-atom negligibility is assumed (always \(p_{\max}R\le1\)). The exact expected one-step size drift for k particles is
\[
 d(k)=1-k+\sum_{j\ne o}(1-(1-p_j)^k),\qquad k\ge0
 \tag{1}
\]
interpreted as a differentiable function of the real argument k, with k* its unique positive root. Define the finite-row constants
\[
 a_R=-R d'(k^*),\qquad
 v_R=k^*p_o+\sum_{j\ne o}\chi(k^*p_j),\qquad
 \chi(z)=z+e^{-z}(1-e^{-z})-2ze^{-z},
 \quad \sigma_R^2=\frac{v_R}{2a_R}.
 \tag{2}
\]
Then \(k^*/R,\ a_R,\ v_R,\sigma_R^2\) all stay bounded above and bounded away from zero by absolute constants for sufficiently large R. We prove
\[
\boxed{\frac{K-k^*}{\sigma_R\sqrt R}\Rightarrow \mathcal N(0,1),\quad
 \operatorname{Var}(K)=R\sigma_R^2(1+o(1)).}\tag{3}
\]
All fixed absolute and integer signed moments of the standardized variable converge as well. Moreover the mean is correct to additive o(1):
\[
\boxed{EK=k^*+\frac{R^2 d''(k^*)\,v_R}{4a_R^2}+o(1).}\tag{4}
\]
Thus even if the normalized row distributions oscillate between different destination-heavy-atom regimes, the explicit finite-row centering and scaling give a single unconditional CLT. Equation (4) is a new stronger mean expansion for the general row, not a statement of constant additive correction independent of the row weights. The normalizations are in original stationary layer cardinality, not a time-rescaled dynamics. No mixing-time or arbitrary (non-identical-row) transition claim.

For interpretation of asymptotics for individual profile limits, put \(q_0=Rp_o\), sort the nonroot \(q_j=Rp_j\) decreasingly and pad by zeros. Along any subsequence further extract a subsequence on which \(q_0\to b_0\in[0,1]\), \(q_j\to b_j\) for every fixed j≥1. Write \(\eta=1-b_0^2-\sum_{j\ge1}b_j^2\ge0\). Define
\[
 \Psi(\rho)=\rho b_0+\sum_{j\ge1}\varphi(\rho b_j)+\eta\rho^2/2,
 \qquad\varphi(z)=z-1+e^{-z},
\]
\[
 W(\rho)=\rho b_0+\sum_{j\ge1}\chi(\rho b_j)+\eta\rho^2/2 .
 \tag{5}
\]
These are finite for fixed ρ, and \(\Psi(\rho)=1\) has a unique positive root ρ*. Along this profile subsequence,
\[
 k^*/R\to\rho_*,\qquad a_R\to\Psi'(\rho_*),\qquad
 v_R\to W(\rho_*),\qquad R^2 d''(k^*)\to-\Psi''(\rho_*).
 \tag{6}
\]
In particular the normalized but unstandardized \((K-k^*)/\sqrt R\) tends to a normal of variance \(W(\rho_*)/(2\Psi'(\rho_*))\), and the additive mean shift (4) tends to \(-\Psi''(\rho_*)W(\rho_*)/(4\Psi'(\rho_*)^2)\). Without profile convergence there need not be one unstandardized limit. If \(R p_{\max}\to0\), then all b zero, η=1, recovering ρ*=√2, W=1, Ψ'=√2, Ψ''=1, and shift −1/8 relative to the exact drift root. Uniform m has \(k^*=\sqrt{2m}-1/6+o(1)\), recovering actual \(E K=\sqrt{2m}-7/24+o(1)\) from the base theorem. This explicitly separates deterministic root shifts from stochastic mean shifts.

## 2. Exact model and deterministic drift bounds

Conditional on \(K_t=k\), its k current states' images are independent iid p (identical rows), and one root is forced at next step. Thus \(K'=1+\#\{\text{distinct nonroot colors among k iid draws}\}\) as in base Eq7. It defines a finite count chain. The actual stationary bridge is obtained from bi-infinite independent maps. For finite positive p there is a positive chance a single time map sends every state to o, after which all old ancestral subsets have coalesced and all past bridge initializations agree forever. This gives unique stationary law and its equality with the source's actual bridge layer; no ergodic rate uniform in R is needed.

Let \(Z_j\) count color j among k draws. Define lost images \(L=Z_o+\sum_{j\ne o}(Z_j-1)_+\); \(\Delta=K'-k=1-L\). Their exact drift is d in (1). For sufficiently large rows \(0<p_j\le1/R\to0\) and there is at least one nonroot state. Hence d(0)=1, d(k)→−∞ for fixed finite row as k→∞, and \(d''(k)=-\sum_{j\ne o}(\log(1-p_j))^2(1-p_j)^k<0\). Thus k* exists uniquely, positive. Set \(q_j=Rp_j\) so \(\sum_jq_j^2=1\). For ρ=k/R in a bounded interval, including real k,
\[
 d(k)=1-\Psi_R(\rho)+O_A(R^{-1}),\qquad
 \Psi_R(\rho)=\rho q_o+\sum_{j\ne o}\varphi(\rho q_j), \quad 0\le k\le A R .
 \tag{7}
\]
Indeed exact expected loss is \(kp_o+\sum_{j\ne o}(kp_j-1+(1-p_j)^k)\). Replace (1−p)^k by e^-kp; error at most \(k[-\log(1-p)-p]\le C k p^2\) using Lipschitz of e^-x on x≥0; sum gives C k/R². This bound also holds at k=0.

The elementary bounds \(\varphi(z)\le z^2/2\) and \(\varphi(z)\ge c z^2/(1+z)\) for z≥0 follow from the integral of \(1-e^{-t}\), with \(1-e^{-t}\ge c\min(t,1)\). With q_j≤1, we get
\[
 \Psi_R(\rho)\le \rho+\rho^2/2,\qquad
 \Psi_R(\rho)\ge c'\frac{\rho^2}{1+\rho}.
\]
For the root term use \(\rho q_o\ge \rho^2 q_o^2/(1+\rho)\), and sum q²=1. Choose fixed small \(A_0>0\) with upper bound<1 and fixed large A_1 with lower bound>1. Equation (7) and unique zero give \(A_0 R\le k^*\le A_1 R\) for sufficiently large R. By concavity, \(-d'(k^*)\ge1/k^*\), so \(a_R\ge1/A_1>0\). For k=k*≥1,
\[
 -d'(k)=1-\sum_{j\ne o}[-\log(1-p_j)](1-p_j)^k
 \le p_o+\sum_{j\ne o}p_j[1-(1-p_j)^k]
 \le p_o+k S_2.
\]
The last inequality uses Bernoulli's inequality for real k≥1. Hence \(a_R\le q_o+k^*/R\le1+A_1\). Also, uniformly all k≥0,
\[
 |d''(k)|\le C/R^2,\qquad |d'''(k)|\le C/R^3
 \tag{8}
\]
because log(1−p_j) bounded by p_j times constant and \(S_3=\sum p^3\le p_{\max}S_2\le R^{-3}\). For restoration, if k≥k* use the tangent upper bound \(d(k)\le-(a_R/R)(k-k^*)\), and if k≤k* use concavity above chord \(d(k)\ge1-k/k^*\). Thus
\[
 (k-k^*)d(k)\le-c(k-k^*)^2/R
 \tag{9}
\]
all k≥0 with absolute c>0. In particular \(E(L\mid k)=1-d(k)\ge c'(k+1)/R-C\) for all integer k≥1: beyond k* use negative tangent drift; below use L≥0 and k*/R≤A_1. These bounds do not require qmax→0.

## 3. Global moments and Poisson coupling

For every integer h≥1, conditional moments of L and Δ satisfy
\[
 E(|\Delta|^h\mid k)\le C_h[1+(k/R)^{2h}].
 \tag{10}
\]
For completeness, use \(C=Z_o+\sum_j\binom{Z_j}{2}\ge L\). Expand C^h as ordered products of root-hit and coincidence-pair indicators. Duplicate indicators may be removed. Form components of equality graph on participating draw indices, marking those with required root hit. For an unmarked component of v≥2 indices the probability is \(S_v\le p_{\max}^{v-2} S_2\le R^{-v}\); root-marked components of v≥1 have probability \(p_o^v\le R^{-v}\). Disjoint components independent. At most 2h distinct indices, finitely many patterns and ≤k^v assignments for v vertices, yielding \(E C^h\le C_h\sum_{v=1}^{2h}(k/R)^v\), proving (10).

Stationarity plus \(K'=K+1-L\) gives the global raw and centered moment estimates:
\[
 E(K/R)^h=O_h(1),\quad E|\Delta|^h=O_h(1),\quad
 E|K-k^*|^{2h}=O_h(R^h) \quad(h\in\mathbb N).
 \tag{11}
\]
Proof of first: for k≥1, \((k+1)^h-(k+1-L)^h\ge(k+1)^{h-1} L\), and \((k+1)^h-k^h\le h(k+1)^{h-1}\). Therefore
\(0=E[(K')^h-K^h]\le E[(K+1)^{h-1}(h-E[L|K])]\).
Use the linear lower bound from §2 to get \(E(K+1)^h\le C_h R E(K+1)^{h-1}\) and induction. Then (10) gives the second. For the third, put D=K−k*, use stationary expansion \(0=E[(D+\Delta)^{2h}-D^{2h}]\). Its linear term ≤−2hc E|D|^{2h}/R by (9); higher terms bounded by
\[
 C_h\sum_{j=2}^{2h} E(|D|^{2h-j}|\Delta|^j)
 \le C'_h(1+E|D|^{2h})^{1-1/h}
\]
using Hölder, (10), and the second bound. Rearrange to prove the third. All moments finite in each finite row. In particular \(D/\sqrt R\) tight with bounded all moments, so all fixed powers uniformly integrable.

For exact variance asymptotics of each increment, compare to **independent Poisson color counts**, not to a simple Poisson total-collision law (which fails when scaled atoms persist). For each fixed integer k≤A R use one infinite iid p-draw sequence and an independent M∼Pois(k). Let \(L(k),L(M)\) be their lost-image counts for the first k and first M draws. L(m) is nondecreasing in m. For deterministic m, by a union bound the probability the next draw after j previous draws is lost is at most \(p_o+j S_2\): a nonroot repeat must coincide with one of j earlier independent draws; root hit independent. Hence
\[
 E|L(m)-L(k)|\le|m-k|\bigl[p_o+\max(m,k)S_2\bigr].
\]
Conditioning on M, \(E|M-k|\le\sqrt k\) and \(E|M-k|^2=k\) give
\[
 E|L(M)-L(k)|
 \le \sqrt k(p_o+kS_2)+kS_2=O_A(R^{-1/2}).
 \tag{12}
\]
Both variables have uniformly bounded all moments in this range by (10) (apply its C bound conditionally to M; normalized Poisson moments \(E(M/R)^h=O_A(1)\) for each fixed integer h by factorial moment polynomial). Thus (12) implies uniform L² distance tending to zero: split squared difference on bounded difference and tail using uniform fourth moments, or interpolate L1,L4. Their variances differ by o(1), uniformly k≤A R.

By ordinary Poisson splitting, conditional on row and Poissonized total M the unconditional vector counts is independent \(Z_j\sim{\rm Pois}(k p_j)\). For z≥0, if N∼Pois(z), \((N-1)_+=N-1+1_{\{N=0\}}\), hence its mean is \(\varphi(z)\) and its variance is exactly \(\chi(z)\) in (2), using Cov(N,1_{N=0})=−ze^-z. The root count contributes independent Poisson mean and variance k p_o. Therefore with
\[
 v(k)=k p_o+\sum_{j\ne o}\chi(k p_j)
\]
the exact conditional loss variance is
\[
 \operatorname{Var}(L\mid k)=v(k)+o(1),\qquad k\le A R
 \tag{13}
\]
uniformly in row. The o(1) uses actual explicit iid coupling and moment bounds, not an approximation of the Markov chain's stationary law. 

The function χ is strictly positive on z>0 since (N−1)_+ takes both zero and positive values with positive probability. Its expansion \(\chi(z)=z^2/2+O(z^3)\) at zero (direct exponential Taylor expansion) implies on any compact [0,A] that \(c_A z^2\le\chi(z)\le C_A z^2\). Also \(|\chi'(z)|\le C_A z\) there, by smoothness and χ'(0)=0. With k*/R in [A_0,A_1], these inequalities, \(q_o\ge q_o^2\), \(\sum q_j^2=1\), imply \(0<c\le v(k^*)=v_R\le C\) absolute. For k≤A R,
\[
 |v'(k)|\le p_o+C_A k S_2\le C_A'/R .
\tag{14}
\]
This gives the claimed uniform positive scale constants \(\sigma_R^2=v_R/(2a_R)\).

## 4. Full-array standardized Gaussian and mean

Under stationarity, (11) gives K=k*+O_P(√R). Choose fixed A>A_1. Then P(K>A R)→0. On K≤A R, (13) and (14) imply
\(\operatorname{Var}(\Delta\mid K)-v_R\to0\) in probability; the mean \(d(K)\to0\) in probability by Taylor around k* and (8). Hence
\[
 E(\Delta^2\mid K)-v_R\to0\quad\text{in }L^1,
 \tag{15}
\]
where the expectation is conditional on K inside; the L1 conclusion follows by convergence in probability and uniform integrability from (11) at h=4 and bounded v_R. Put \(X=D/(\sigma_R\sqrt R)\). Taylor d about root with (8) and (11) gives
\[
 (\sqrt R/\sigma_R)d(K)=-a_R X+o_{L^1}(1).
 \tag{16}
\]
The remainder has absolute expectation ≤\(C E D^2/R^{3/2}=O(R^{-1/2})\), using uniform bounds on σ_R.

Take any real t and \(f(x)=e^{itx}\). Stationarity implies after multiplication by R
\[
0=R E[f(X+\Delta/(\sigma_R\sqrt R))-f(X)]
 = E\left[f'(X)\frac{\sqrt R}{\sigma_R}d(K)
       +\frac{f''(X)}{2\sigma_R^2}E(\Delta^2\mid K)\right]+o(1).
\]
Taylor remainder controlled by \(C_t E|\Delta|^3/\sqrt R\) from (11), σ_R bounded below. Insert (15),(16) and \(v_R/(2\sigma_R^2)=a_R\); divide by \(a_R\ge c>0\). We obtain
\[
 E[-X f'(X)+f''(X)]=o(1).
\]
X tight with uniformly bounded all powers by (11). Every subsequential limit's characteristic function φ satisfies \(t\phi'(t)+t^2\phi(t)=0\) (differentiability follows finite first moment; convergence of linear expectation justified by uniform second moment). With φ(0)=1, unique continuous solution is \(e^{-t^2/2}\) on both half-lines. Therefore the full sequence converges to standard normal, and all fixed absolute and integer moments converge by (11). In particular \(ED=o(\sqrt R)\) and \(ED^2=R\sigma_R^2(1+o(1))\); bounded \(\sigma_R\) and its positive lower bound then give variance (3).

For the sharper mean, use exact stationary drift zero \(E d(K)=0\) and Taylor to second order globally, with (8):
\[
 0=d'(k^*)ED+\frac12 d''(k^*) ED^2+
    O(R^{-3}E|D|^3).
\]
Multiply by R, insert \(ED^2=R\sigma_R^2(1+o(1))\), \(E|D|^3=O(R^{3/2})\), and bounded \(R^2 d''\). Solve with \(a_R\) bounded away from zero:
\[
 ED=\frac{R^2d''(k^*)\sigma_R^2}{2a_R}+o(1)
 =\frac{R^2d''(k^*)v_R}{4a_R^2}+o(1).
\]
Thus the actual additive first moment expansion (4) is uniform along arbitrary sequences satisfying R→∞ and does not require the deterministic coefficients to converge.

## 5. All profile limits and interpretation

For any subsequence, compact diagonal extraction of q_0 and sorted nonroot q_j gives b as in theorem. Fatou gives \(b_0^2+\sum_{j\ge1}b_j^2\le1\). For all finite rows, since sorted q and total squared sum one, \(q_j\le1/\sqrt j\) for each nonroot index j≥1. Thus for any fixed bounded interval ρ∈[0,A], Taylor approximations at zero, uniform after sufficiently large index J, give
\[
 |\varphi(\rho q)-\rho^2 q^2/2|+
 |\chi(\rho q)-\rho^2 q^2/2|\le C_A q^3,\qquad q\in[0,1].
\]
Sum over j>J to bound error by \(C_A/\sqrt{J+1}\sum_{j>J}q_j^2\le C_A/\sqrt{J+1}\). First J terms converge and the exact tail squared mass \(1-q_0^2-\sum_{j\le J}q_j^2\) converges. Let J→∞. This proves uniform convergence on bounded ρ-intervals of \(\Psi_R\to\Psi\), \(W_R(\rho):=\rho q_o+\sum\chi(\rho q_j)\to W\) in (5). Similarly \(\Psi_R'(\rho)=q_o+\sum q_j(1-e^{-\rho q_j})\) and \(\Psi_R''(\rho)=\sum q_j^2e^{-\rho q_j}\) converge uniformly to the termwise differentiated expressions, residual contributions ηρ and η, respectively. The same summable squared-tail argument justifies continuous differentiation of the infinite series. Function Ψ increases strictly for ρ>0: either b0>0, some other positive b_j, or η>0 since these sum squares plus η to one. It is unbounded by a linear or quadratic term and begins zero. Thus unique positive root, with uniform boundedness of k*/R and (7) guaranteeing \(k^*/R\to\rho_*\).

To transfer derivatives of exact d, for k≤A R,
\[
 -R d'(k)=q_o+\sum_{j\ne o}q_j(1-e^{-k p_j})+O_A(R^{-1}),\qquad
 -R^2 d''(k)=\sum_{j\ne o}q_j^2 e^{-k p_j}+O_A(R^{-1}).
\]
For first equality replace \(-\log(1-p)\) by p at total error \(O(R S_2)=O(R^{-1})\), then \((1-p)^k\) by exp at error \(O(R k S_3)=O_A(R^{-1})\); for second use \([\log(1-p)]^2=p^2+O(p^3)\) giving \(R²S_3=O(R^{-1})\), and exponential replacement error \(O(R² k S_4)\le O_A(R^{-1})\), since \(S_4\le p_{\max}² S_2\le R^{-4}\). Sign is as displayed. This proves (6). In particular the drift-root stochastic mean shift is profile-dependent and nonpositive in the limit since Ψ''≥0; for profiles supported entirely at root (b0=1), ρ*=1, Ψ'=1, Ψ''=0 and W=1, yielding variance coefficient 1/2 and additive shift 0. Diffuse profile gives coefficient 1/(2√2) and shift −1/8. These are not the same unstandardized limit, so the exact finite-row scaling is genuinely necessary. The profile statements apply to any sequence admitting those limits; they do not assert every numerical profile is realized by some predetermined physical process.

## 6. Attribution and limitations

This is the same primary-source bridge model arXiv1811.10058 and same finite closed-form program. Classical Poisson splitting, finite occupancy moment counting, stationary Lyapunov/test function arguments are prior tools. The parent theorem covers diffuse arrays and includes the uniform m exact example and mean correction; none of those are counted anew. This extension gives an exact all-array row-standardized CLT, mean correction and profile limits in the regime R→∞, including heavy atoms of size order 1/R, without a limiting profile assumption. Ordinary targeted prior searches around the Doeblin source, identical-row bridge stationary cardinality, coalescing immigration occupancy, Wright–Fisher occupancy were negative for an exact matching theorem, while related coalescent and immigration models are well known. Live repo exact source and broad search at base freeze negative except unrelated computational-time bridge notes; recheck at release due concurrent work. No first-priority assertion, external peer review or experimental claim. No assertion of countable stationary determinant, arbitrary transition-matrix asymptotics, non-sparse R bounded regime, or physical dynamics outside source model.
