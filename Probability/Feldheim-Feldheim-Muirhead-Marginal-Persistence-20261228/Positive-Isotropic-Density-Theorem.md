# Theorem: the marginal-singularity persistence law (Question 3), an all-dimensional spectral-density theorem

Date: 2026-12-28 research packet. Internally mathematically audited; not externally accepted. No public edits.

## 1. Exact source and priority

Naomi Feldheim, Ohad Feldheim and Stephen Muirhead, *Persistence and entropic repulsion of stationary Gaussian fields with spectral singularity at the origin*, https://arxiv.org/abs/2605.20587 (unversioned checked; v1 submitted 20 May 2026), HTML https://arxiv.org/html/2605.20587v1. Their Theorems 1–2 cover singularity exponent alpha<d, and Section 1.6.3 also explicitly gives moving scalar levels of order sqrt(log T) in that subcritical regime. Neither is claimed new here. Their Section 1.6.4 Question 3, Eq (1.22), asks whether the exact marginal asymptotic is c' m beta T^d (log T)^(-beta) log log T if mu(B(delta))/delta^d ~ (log 1/delta)^beta, beta>0, with predicted capacity c' T^d(log T)^(-beta). They explicitly say their existing proof does not extend to this regime. We prove this prediction under a pointwise isotropic density asymptotic and mild global density regularity, in every dimension, on general regular domains, and with all moving scalar levels. We also identify c' and prove the capacity asymptotic here. No claim for arbitrary spectral measures satisfying only the source's radial mass condition.

For historical context Newell–Rosenblatt 1962 and Dembo–Mukherjee, https://arxiv.org/abs/1508.06659, PTRF 2017 Theorem 1.2/Remark 1.3 give order estimates for nonnegative regularly varying correlations including borderline alpha=1. Their Remark 1.4 asks the exact constant; the source 2026 resolves it in the regular subcritical regime, not this marginal problem. Ordinary recent search for 2605.20587 Question 3, marginal spectral singularity persistence exact loglog and exact source ID across specialty indexed registries returned the original paper, no matching marginal proof. Internal repository exact 2605.20587 query returned no hits. These are provisional priority screens, not assurance of first discovery.

## 2. Exact theorem (continuous field)

Use the source's Fourier convention hat g(xi)=integral exp(-2 pi i xi·x)g(x) dx, so Plancherel is unitary. Let X be a continuous centered stationary real Gaussian field on R^d, d>=1, with symmetric absolutely continuous spectral measure rho(xi) dxi, total mass m>0. Assume:

* beta>0 and A>0, and rho(xi)/(log(1/|xi|))^beta -> A as xi->0 (essentially uniform over direction).
* rho is essentially bounded outside every origin neighborhood.
* for each eps>0 there exists an even nonnegative smooth compactly supported g<=rho a.e. with integral >=m-eps. This is automatic, for example, if rho is continuous away from zero (truncate away from zero/infinity, approximate the continuous density from below by smooth nonnegative functions via local uniform approximation; details can instead use its lower semicontinuity and partition of unity).

No sign assumption on covariance. X has a.s. continuous paths; this holds e.g. if the spectral measure has a positive finite moment, but is assumed rather than inferred from the density tail.

Let D be a bounded closed region with positive volume V and boundary of zero Lebesgue measure, with D equal to closure of its interior. Let u_T/sqrt(log log T)->b in R, and define p_T=P(X(x)>=u_T for every x in TD). Then

lim [-log p_T]/[T^d(log T)^(-beta) log log T]
   = V/(2A) * (b+sqrt(2m beta))_+^2.       (P)

In particular for fixed level, coefficient is m beta V/A. With capacity Cap_X(TD) = [inf over probability measures nu on TD of integral |hat nu|² rho]^{-1}, we have

Cap_X(TD) ~ (V/A) T^d/(log T)^beta.        (C)

For D=B(1), V=|B_d|. If the literal source normalization mu(B(delta))/delta^d ~ (log 1/delta)^beta holds under these assumptions, A=1/|B_d| by the elementary polar integral (or slow variation), hence c'=|B_d|². For general amplitude the same formula is V/A. Sign conventions remain source-compatible: persistence above a level and an equivalent below-level event by X→-X.

## 3. Proof of capacity

For a smooth compactly supported real Fourier transform hat psi, choose psi real Schwartz, psi>=1 on D and ||psi||_2²<=V+eta for arbitrary eta>0. Construction: choose a nonnegative C_c^infty bump phi>=1 on D supported in a small outer neighborhood of volume <=V+eta/4 and with values <=1 (smooth plateau); choose a smooth real even frequency cutoff converging to 1, multiply hat phi; inversion yields uniform and L² convergence, then divide by 1-minus the uniform error. Choose eta small and fix psi. Let psi_T(x)=psi(x/T). Frequential support lies in B(R/T), so rho is positive there a.e. Cameron–Martin squared norm at most

Q_T = integral |hat psi_T(xi)|²/rho(xi) dxi
    = T^d integral |hat psi(z)|²/rho(z/T) dz
    ~ [T^d/(A (log T)^beta)] ||psi||_2².

Indeed for a.e. z !=0 the ratio rho(z/T)/(log T)^beta->A; on the fixed support the reciprocal is bounded uniformly for T large, since log(T/|z|)>=log(T/R). At z=0 a.e. conventions irrelevant. The actual RKHS representation follows from psi_T(x)=integral exp(2pi i xi·x) hat psi_T(xi) dxi, weight hat psi_T/rho in L²(rho dxi); Hermitian symmetry ensures real field. For every probability nu on TD, Cauchy–Schwarz gives 1 <= integral psi_T dnu <= Q_T^(1/2) E(nu)^(1/2). Thus Cap<=Q_T and limsup <=(V+eta)/A. Conversely take uniform nu_T=1_TD/(VT^d), Fourier bounded by 1, ||nu_T||_2²=(VT^d)^-1. Split at |xi|=T^-1/(log T). On the inner ball, integral rho=O(T^-d (log T)^(beta-d))=o(T^-d (log T)^beta), uniformly by direct polar integral. On the complement rho<= A(1+o(1))(log T)^beta: for each small fixed origin radius use asymptotic rho<=A(1+eps) log^beta(1/|xi|) and outside it use boundedness, then eps→0. Plancherel bounds E(nu_T) <= (A/V+o(1)) T^-d(log T)^beta. Invert, eta→0 proves (C). This reasoning uses only density hypotheses first two.

## 4. Persistence lower probability bound

Write S_T=T^d(log T)^(-beta)loglog T, diverging. Set H_T=sqrt(loglog T) and c_beta=sqrt(2m beta). For eps>0 choose ell=(b+c_beta+2eps)_+ and use shift h_T=ell H_T psi_T, with psi as in section 3. Since ell>=0, h_T>=ell H_T on TD. For T large, event A_T={|X(x)|< (c_beta+eps/2)H_T on TD} implies X+h_T>=u_T there: if ell>0 then ell-(c_beta+eps/2)>=b+3eps/2; if ell=0 then b<=-c_beta-2eps. 

To bound P(A_T), cover TD by O(T^d) translated unit cubes. For one cube, continuity and Fernique give finite M=E sup |X|. Borell–TIS (sup of field and its negative; variance m) bounds failure by exp(-( (c_beta+eps/2)H_T-M)^2/(2m))=(log T)^(-beta-delta+o(1)) with delta>0. Gaussian correlation inequality for symmetric convex events gives probability of their intersection at least product; first discretize finitely many cube locations, use closed threshold with slightly smaller constant and dense countable limits, so strict desired bound follows. Hence -log P(A_T)=O(T^d(log T)^(-beta-delta/2))=o(S_T). GCI rather than FKG is essential here because arbitrary covariance sign is permitted.

By section 3 shift RKHS cost ||h_T||_H²<=ell² H_T² Q_T = (ell² (V+eta)/A+o(1)) S_T. A precise Cameron–Martin inequality for any measurable A and deterministic shift h: P(X∈h+A)=E[1_A exp(-||h||²/2-L_h)], with L_h centered Gaussian variance ||h||² (sign can be reversed without changing argument). If a_T=-log P(A)=o(S_T) and ||h||²=O(S_T), then choose r_T=sqrt(2||h||²(a_T+log2)) [or r_T=0 when h=0]. By Gaussian tail P(L_h>r_T)<=P(A)/2, so P(h+A)>= (P(A)/2)exp(-||h||²/2-r_T). Since r_T=o(S_T), apply to A_T. Then limsup -log p_T/S_T <= ell²(V+eta)/(2A). Send eps,eta→0. No event conditioning or independence across cubes is assumed.

## 5. Sparse sampling lemma for the upper probability bound

Choose d times a < beta, a>0, and grid cell sidelength L=(log T)^a. In TD take all grid cubes wholly contained in its interior. Their number n satisfies n L^d ~ V T^d because D has null boundary, by standard inner-grid Riemann approximation at mesh L/T→0. Inside each remove a collar of thickness L^{1/2} along every face. Pick one point X_i independently uniformly from each remaining inner cube. Any two such points are separated by >=2L^{1/2}. Denote random empirical probability nu_n=(1/n) sum delta_{X_i}, and deterministic expected measure bar nu_n (uniform on the union of equal-volume inner cubes). The latter has Fourier modulus <=1 and L² squared equal to inverse occupied volume = (1+o(1))/(V T^d). Exactly as in section 3 its spectral energy <=(A/V+o(1))T^-d(log T)^beta. Independence of sampling points gives for each xi
 E|hat nu_n(xi)|² = |hat bar nu_n(xi)|² + n^-2 sum_i Var(exp(-2pi i xi·X_i)) <= |hat bar nu_n(xi)|²+1/n.
 Integrate against rho and use total m. Since 1/n=O(T^-d(log T)^(ad))=o(T^-d(log T)^beta), some deterministic selection (chosen before field X is sampled) has energy <=(A/V+o(1)) T^-d(log T)^beta. If exact minimizer over points not used, choose near average with additive o scale. This handles arbitrary bounded density away from origin and does not assume covariance is monotone or positive. All equal weights.

For each eps in (0,m), select smooth compact even nonnegative spectral minorant g of mass >=m-eps/2. The covariance matrix of X at these selected points is Sigma=Sigma_g+Sigma_{rho-g}, latter PSD. The Fourier transform K_g is Schwartz. Diagonal of Sigma_g is integral g, and each off-diagonal absolute row sum is o(1), uniformly in n and choice of separated points: for pair separation s=2L^{1/2}, disjoint s/2 balls and volume packing bound number in annulus [js,(j+1)s) by C_d(j+1)^{d-1} (or d, taking a larger decay power). Thus row sum <=C_N sum_{j>=1}(j+1)^d(1+js)^(-N)=O(s^-N) for fixed N>d+1. Gershgorin gives Sigma >= (m-eps)I for sufficiently large T. Decompose the values X(X_i)=Y_i+sqrt(m-eps)Z_i in law, with Y centered jointly Gaussian covariance Sigma-(m-eps)I and independent iid standard Gaussian Z_i. This is an exact finite-dimensional covariance decomposition; no purported independence of original field points.

## 6. Persistence upper probability bound

Conditional on Y, probability that all selected values are >=u_T is product Phi((Y_i-u_T)/sqrt(m-eps)). The function log Phi is concave (differentiate and use standard Mills bound or log concavity of normal density and Prékopa), so the product is bounded above by Phi((bar Y-u_T)/sqrt(m-eps))^n, bar Y=n^-1 sum Y_i. By the choice in section 5,

Var(bar Y)<=Var(n^-1 sum X(X_i)) <= (A/V+o(1)) T^-d(log T)^beta.

Choose any 0<r<sqrt(2(m-eps)(beta-ad)) and consider bar Y<u_T+r H_T. On this event conditional persistence probability <= Phi(r H_T/sqrt(m-eps))^n <= exp(-n(1-Phi(r H_T/sqrt(m-eps)))). Mills asymptotic gives n tail = T^d (log T)^(-ad-r²/[2(m-eps)]+o(1)), which dominates S_T since ad+r²/[2(m-eps)]<beta. On the complementary event, if b+r>0, elementary normal tail gives probability <= exp[-((b+r)^2 V/(2A)+o(1))S_T]. If b+r<=0 use trivial bound. This covers all T and zero variance as well (positive threshold then probability zero). Since p_T is at most probability of persistence at selected points, this proves liminf >= V/(2A)(b+r)_+². Let eps→0, then a→0 and r→sqrt(2m beta) along admissible triples. The upper probability bound and section 4 prove (P) for every finite b, including the critical and lower-level zero-normalized branches. No assertion about finer scale when limit is zero.

## 7. Discrete field variant

For X continuous-index replaced by stationary lattice field on Z^d with symmetric density rho on the torus [-1/2,1/2]^d and same assumptions near zero, away bounded and smooth minorants supported periodically (or in chart patches), exact same (P) and (C) hold. Define TD∩Z^d. Lower probability bound uses symmetric one-site events and Gaussian correlation inequality; shift use psi(n/T). For fixed compact band support, Poisson summation yields discrete Fourier transform of psi(n/T) on torus exactly T^d hat psi(T xi) for all sufficiently large T away from harmless support boundary, since all other shifted copies vanish. Thus Q_T identical asymptotic. Capacity upper Cauchy unchanged. Uniform lattice measure has squared Fourier integral reciprocal site count ~1/(VT^d), and Fourier abs<=1. Inner grid cubes can take integer block size floor L and integer collar ceil sqrt L; each has equal number of remaining lattice sites, n~VT^d/L^d and total occupied sites~VT^d. Sampling proof uses torus Plancherel and rapid Fourier coefficient decay of g. GCI and MM shift constants identical. Thus all dimensions and both settings of the source, within the stated density hypotheses.

## 8. Scope and robustness

The proof resolves Question 3 positive under a uniform pointwise logarithmic singularity of an absolutely continuous density, global boundedness away from zero and arbitrarily near-full smooth minorants; it is not a proof under only radial mass asymptotic. The proof of (P) never assumes a radial density globally or nonnegative covariance. Fixed levels are covered; moving levels use sqrt(loglog T), not sqrt(log T). For source radius T ball, c'=|B_d|² with normalized spectral mass; when covariance scale m changes, ratio m/A invariant under scalar scaling at zero threshold, as required. All constants use log natural and source Fourier 2pi. The source's previous general spectral smoothing/capacity method and GFF entropic repulsion ideas are credited; this proof uses elementary randomized separated quadrature Jensen–Mills and a bandlimited RKHS barrier plus GCI, avoiding a problematic high-frequency approximation at marginal scale. No entropic-repulsion local profile or microscopic model claims. Independent cold audits and stronger direct specialty registry checks required before release.
