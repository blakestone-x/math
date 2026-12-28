# Gaussian ALDI: exact independent Grassmannian Brownian quotient in every nonmaximal rank

Internally audited theorem; two independent cold mathematical reviews passed and direct priority gates clear; historical priority provisional. Source Tan–Chen arXiv:2609.03326v2 https://arxiv.org/pdf/2609.03326 Eq(3), Appendix E qualitative spectral gap; original ALDI Garbuno-Iñigo–Nüsken–Reich arXiv1912.02859 Eq37, DOI10.1137/19M1304891. Existing internal all-rank component ergodicity, determinant-biased invariant law, and exact rank-one Morse spectrum are credited. This companion is a distinct higher-rank Gaussian structural theorem, not a full higher-rank gap or spectrum classification.

**Mandatory newer same-author prior:** Tan–Chen [arXiv:2612.12191](https://arxiv.org/abs/2612.12191), Appendix D PDF D.18–D.21 (HTML §D.5 Eqs64–67), already derives exact closed mean/covariance SDEs for finite full-rank Gaussian ensembles. These are not new; the distinct result is the independent oriented particle-index Grassmann Brownian quotient and its lifted modes. See [prior editorial](Prior-Editorial.md).

## 1. Statement and notation

Take standard Gaussian potential in ambient d and N≥2 particles whose initial affine hull has fixed rank r with 1≤r≤min(d,N−1). Work in that fixed affine hull, with intrinsic orthonormal coordinates based at its closest point to origin. Gaussian drift projects to the intrinsic identity-quadratic drift; the ambient correction d+1 in the source remains unchanged. Put m=N−1. Under an orthogonal transform in particle-index space, write z∈R^r for √N times the scalar/vector particle mean, and Y∈R^{m×r} for the centered ensemble with its zero-sum coordinate removed. Set S=YᵀY>0 (N times empirical covariance), and let U be the oriented r-plane spanned by the columns of Y in R^m. Orientation is the order-induced one of its r columns, independent of any right GL⁺(r) transformation. For r<m this takes values in the connected compact oriented Grassmann manifold Gr⁺(r,m); if r=m, U is the constant sign component and the Grassmann claim is trivial. We use the canonical Grassmann metric where a tangent horizontal variation Q_⊥ Z at an orthonormal representative Q has norm ||Z||_F.

Then the actual process (U,z,S) is a product Markov quotient of the Gaussian ALDI diffusion:

- U is autonomous Brownian motion with generator Δ_{Gr}/N in the stated metric, independently of the joint process (z,S) under any deterministic intrinsic initial ensemble;
- (z,S) is itself closed, with mean dynamics d z=−S z dt/N+sqrt(2S/N)dW_z and covariance diffusion specified below. The mean need not be independent of S.
- Any Grassmannian Laplace eigenfunction, lifted by the oriented plane map, is an exact ALDI eigenfunction with eigenvalue divided by N. In particular the oriented unit Plücker r-vector coordinates have rate r(m−r)/N, and entries of the centered orthogonal projection P−(r/m)I_m have rate 2m/N. These yield explicit upper bounds on the total intrinsic ALDI L² gap, as well as exact conditional relaxation of these observables. No equality of the full gap to the Grassmann gap is asserted in r>1.

The invariant product law of quotient variables likewise factors the uniform oriented Grassmann measure from the Gaussian/determinant-biased (z,S) law. For nontrivial rank r<m, full invariant ensemble law has that uniform plane marginal by left O(m) invariance; the dynamical independence statement is stronger than mere invariant symmetry.

## 2. Exact projected matrix dynamics

Orthogonality in particle index and the source Eq(3) give

dY=Y[-S+(d+1)I_r]dt/N + sqrt(2/N)dW S^{1/2},
dz=−S z dt/N + sqrt(2/N) S^{1/2}dW_z,

with independent standard matrix/vector Brownian W,W_z. Transpose convention for z is column; Y has m rows. The original SDE preserves full intrinsic rank (established in the cited parent rank-component result). Thus S is SPD throughout finite time and the polar representative Q=Y S^{-1/2} is orthonormal, with the same oriented plane as Y. The covariance S evolves by Ito:

dS=(2/N)[−S²+(m+d+1)S]dt
    +sqrt(2/N) S^{1/2}(dB+dBᵀ)S^{1/2},                    (1)

where dB=Qᵀ dW is a standard r×r matrix Brownian motion by orthonormality and continuous local martingale Lévy characterization. In detail Yᵀ dW S^{1/2}=S^{1/2}Qᵀ dW S^{1/2}, its transpose supplies the second noise, and (dY)ᵀ dY=(2m/N)S dt. Its martingale covariation with W_z vanishes. Thus the generator on (z,S) depends on these variables alone.

## 3. Exact Grassmann generator and vanishing cross terms

For smooth F on Gr⁺, lift f(Y)=F(U(Y)). It is invariant under right multiplication by any invertible positive-determinant r×r matrix. Fix Y=Q R with R=S^{1/2}>0. The deterministic drift Y[-S+(d+1)I]/N is tangent to GL⁺ orbit and contributes zero to f.

For second derivatives, the infinitesimal noise directions at fixed Y are precisely E R, where E ranges over standard elementary m×r matrices, each with generator coefficient 1/N. Because f((Q+tE)R)=f(Q+tE), the second derivative in direction E R at Y equals that in E at Q. Hence

N L f(Y)=Δ_Eucl f(Q).

Complete Q to orthonormal frame [Q,Q_⊥] of R^m (choose arbitrary complement). Invariance under orthogonal changes of row direction allows a Euclidean tangent basis of vertical directions Q E_{ij} and horizontal Q_⊥ E_{α j}. Every vertical curve Q+tQ E_{ij}=Q(I+tE_{ij}) preserves its oriented column plane for small t; all its second derivatives of f vanish. Along a horizontal basis direction the plane graph of Q+t n_α e_jᵀ is obtained by rotating the jth column q_j into q_j cosθ+n_α sinθ with θ=arctan t, leaving the other columns fixed. This is the Grassmann unit-speed geodesic in that horizontal basis direction under the canonical metric. Since θ'(0)=1 and θ''(0)=0, second derivatives coincide with intrinsic geodesic second derivatives. Summing over the orthonormal horizontal basis gives Δ_Gr F. Thus the quotient generator is exactly Δ_Gr/N, independent of S and z.

For a smooth function G(S,z), its derivative with respect to a Y-noise direction E R at Y is determined by dS=R(EᵀQ+QᵀE)R (z separate). This vanishes for all horizontal E=Q_⊥Z. Conversely the derivative of f(Y) vanishes on vertical E=QB. In the orthogonal horizontal/vertical decomposition the two sets of derivatives have disjoint support. Thus their mixed carré du champ is zero. The mean noise is independent and f does not depend on z. The joint generator for smooth quotient functions of (U,S,z) therefore equals the sum of the Grassmann generator and the closed (S,z) generator, with no mixed terms.

This generator identity proves independence, not merely marginal autonomy. The smooth elliptic matrix/vector coefficient martingale problem for (S,z) is well-posed locally on SPD×R^r (matrix square root smooth there). Its nonexplosion/strict positivity follows for the present initial data from the source/parent intrinsic ALDI process and the just-derived closed equation; local pathwise uniqueness then guarantees the same global law for any construction. Grassmann Brownian martingale problem is unique globally on compact manifold. Independent solutions have the sum generator, and uniqueness of the sum martingale problem follows by local smooth SDE construction on the product (covariance block diagonal, local charts) and nonexplosion of its two factors. The actual quotient must equal that product law for deterministic initial state. The same conditional independence holds given random initial state; unconditional independence requires product initial quotient distribution. No assertion that full Y is a product of these variables, since within-plane frame information is omitted.

## 4. Exact projection and Plücker eigenmodes

For an oriented plane represented by orthonormal q_1,…,q_r let P=Σ q_j q_jᵀ and p=q_1∧⋯∧q_r. These are invariant under oriented basis changes. Along each horizontal Grassmann basis geodesic replacing q_j by q_j cosθ+n_α sinθ, with all other columns fixed, the wedge p has second derivative −p at θ=0. There are r(m−r) such directions, hence Δ_Gr p=−r(m−r)p componentwise. For the projection along the same geodesic, second derivative is 2(n_α n_αᵀ−q_jq_jᵀ). Summing all directions gives

Δ_Gr P=2r(I−P)−2(m−r)P=−2m[P−(r/m)I].

These bounded nonconstant functions lift to exact ALDI eigenfunctions for r<m. They have zero mean under uniform oriented Grassmann law (projection expectation (r/m)I by symmetry; wedge expectation zero because exterior power r<m has no SO(m)-invariant vector). The process quotient Brownian yields their exact conditional expectations:

E[p_t|initial]=e^{−r(m−r)t/N}p_0,
E[P_t−(r/m)I|initial]=e^{−2mt/N}(P_0−(r/m)I).

The exact same is true for all Grassmann Laplace eigenfunctions with their known eigenvalues, by semigroup. Thus total intrinsic reversible ALDI gap is bounded above by min(r(m−r),2m)/N, and potentially stronger via any other known Grassmann eigenmode. We do not assert this is necessarily the quotient gap or full ALDI gap without the separate representation theory/complement sector proof. For r=1, Plücker is the oriented sphere coordinate and gives (m−1)/N, matching the exact prior rank-one spectrum. For r=m−1 the Plücker dual orientation likewise is a sphere coordinate, providing gap upper bound (m−1)/N even at high intrinsic rank. The case r=m has no nonconstant plane observables.

## 5. Prior and scope

Mandatory source and prior: original ALDI 2020 affine invariance/rank confinement and manifold formulation; Tan–Chen 2609.03326v2 exact matrix SDE, qualitative spectral gap; existing internal rank-deficient determinant-biased invariant laws and componentwise geometric ergodicity. Classical Grassmann geodesics, Laplace eigenmodes and Brownian geometry are standard; no first Grassmann Brownian result. Distinct candidate is the exact autonomy and independence of an oriented *particle-index* plane quotient from covariance and mean in the finite-ensemble Gaussian model, and exact lifted modes. Conventional direct searches “ALDI ensemble Langevin Grassmann Brownian”, “affine invariant ensemble Langevin orientation subspace projection centered particles”, and source-ID exact spectrum found original ALDI and related Gaussian mean-field work but no matching autonomous quotient. The Dec10 2026 preprint arXiv2612.12191 *Affine Invariant Exponential Convergence for Covariance Preconditioned Mean-Field Langevin* discusses centered particle covariance in an interacting particle system and was directly inspected and supplies the mean/covariance SDE prior as credited above; not the oriented plane Brownian quotient. Prior lane direct source-ID WRS and Diderot clear for rank-one exact spectrum; repeat specific oriented Grassmann gate. No claim of autonomy for non-Gaussian target, arbitrary discretization, full higher-rank total gap, actual sampler implementation or performance.
