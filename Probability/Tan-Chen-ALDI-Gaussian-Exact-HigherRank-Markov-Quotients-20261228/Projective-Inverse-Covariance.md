# Gaussian ALDI at arbitrary intrinsic rank: exact inverse-covariance projection hierarchy and directional spectrum

Internally audited theorem; two independent cold mathematical reviews passed and direct priority gates clear; historical priority provisional. Source Tan–Chen arXiv:2609.03326v2 https://arxiv.org/pdf/2609.03326 Eq(3), Appendix E Proposition6 positive but unspecified L² gap. Mandatory same authors newer arXiv:2612.12191 https://arxiv.org/pdf/2612.12191 Appendix D.5 pp31–32 derive the exact full-rank Gaussian empirical covariance SDE (D.21) and inverse-covariance drift immediately after (D.22), including its linear mean-reversion. Those equations are direct prior; we do not claim them new. Existing internal all-rank ALDI invariant component theorem and rank-one Gaussian exact Morse spectrum are prior within project. The distinction here is the exact projective hierarchy of *autonomous* inverse-covariance matrix compressions across all ambient/intrinsic ranks, the full exact one-dimensional directional covariance spectral set and sharp marginal gap, giving a rigorous near-minimal-ensemble-size upper obstruction to full ALDI gap. No general full-rank spectral gap equality.

## 1. Setup

Take standard Gaussian ambient potential f(x)=|x|²/2 and N≥2 particles on a fixed intrinsic affine hull of rank 1≤r≤min(d,N−1), as in the existing prior rank-component theorem. Use orthonormal coordinates on this hull from its closest point to origin, split the mean coordinate and orthogonal centered particle-index coordinates Y∈R^{m×r}, m=N−1. Let S=YᵀY>0 be N times empirical intrinsic covariance. The cited prior ensures full intrinsic rank persists and reversible determinant-biased invariant law exists on the actual connected component. Write

κ=m+d−2r−1=N+d−2r−2,     M_eff=κ+2=N+d−2r≥1.

The exact Gaussian covariance SDE, after scaling and retaining **ambient** d+1 correction, as derived in our Grassmann companion and same authors' newer paper in the full-rank case, is

dS=(2/N)[−S²+(m+d+1)S]dt
      +sqrt(2/N) S^{1/2}(dB+dBᵀ)S^{1/2},                 (1)

with standard r×r matrix Brownian B. Its inverse Q=S^{-1} satisfies

dQ=(2/N)[I_r−κQ]dt
      −sqrt(2/N) Q^{1/2}(dB+dBᵀ)Q^{1/2}.                 (2)

Verify Ito explicitly: inverse formula dQ=−Q(dS)Q+Q(dS)Q(dS)Q, and E[(dB+dBᵀ)^2]=2(r+1)I dt, so quadratic correction is 4(r+1)Q dt/N, giving the stated κ. For r=d this is exactly the newer same-author empirical inverse drift after scaling Q by N (their covariance S is our S/N); do not claim (2) new.

## 2. Autonomous matrix-compression hierarchy

For every 1≤k≤r and fixed matrix V∈R^{r×k} with VᵀV=I_k, define A=Vᵀ Q V. It is SPD. Set M=Q^{1/2}V A^{-1/2}, so MᵀM=I_k. The stochastic matrix

dB_k=Mᵀ dB M

is a standard k×k Brownian by Lévy characterization: the component covariations are d⟨(B_k)_{ij},(B_k)_{ab}⟩=δ_{ia}δ_{jb}dt using MᵀM=I, even though M is adapted. Compression of (2) therefore yields the exact autonomous SDE

dA=(2/N)(I_k−κA)dt
      −sqrt(2/N) A^{1/2}(dB_k+dB_kᵀ)A^{1/2}.             (3)

The drift, diffusion and dimensions in (3) depend only on A, fixed κ,N,k. This is a genuinely autonomous Markov projection, not merely a conditional moment identity: smooth SPD coefficients give local strong uniqueness, the actual compressed process is global SPD by its definition, so the induced martingale problem is unique and nonexplosive for every possible A>0 (it can be realized by choosing an SPD Q with that compression). Thus its law and transition semigroup depend only on initial A. Nested orthonormal compressions preserve the same form and parameters, giving a projective hierarchy. We do not assert independence among different directional or matrix compressions; their driving Brownian motions are generally correlated.

Equivalently R=A^{-1} is the usual Schur complement of S with respect to the orthogonal complement of V (in the block basis starting with V). Inverting (3) gives

dR=(2/N)[−R²+(κ+2(k+1))R]dt
      +sqrt(2/N) R^{1/2}(dB_k+dB_kᵀ)R^{1/2}.             (4)

This follows by the same inverse quadratic correction with k in place of r. Thus the exact reciprocal-covariance marginal family has the same matrix Riccati structure with effective coefficient κ+2(k+1).

The known rank-biased invariant marginal of Y is density proportional to det(YᵀY)^{(d−r)/2} exp(−tr YᵀY/2), restricted to a sign component if m=r. Hence S has Wishart_r(df=m+d−r) law: start from standard m×r Gaussian matrix, with S Wishart_r(m), multiply determinant power (d−r)/2, shifting degrees to m+d−r. The sign component does not change the S distribution (left reflection switches sign and preserves S). Standard Gaussian Schur-complement identity then gives

R∼Wishart_k(df=m+d−r−(r−k))=Wishart_k(df=κ+k+1).

For a direct justification, take a Gaussian matrix with m+d−r independent rows and split its r columns into k and r−k. The Schur complement is the first-block Gram after projecting orthogonally off the span of the second block; conditional on that block the projection has rank m+d−r−(r−k), so isotropic independent first block gives exactly the stated Wishart distribution. This proof also covers rank k=r (no complementary block). Consequently compatible inverse-Wishart stationary compressions are classical in distribution, but (3)–(4) give their exact dynamic projective consistency.

## 3. Exact directional marginal

For k=1 choose any fixed intrinsic unit vector v and X=vᵀ S^-1 v. Equation (3) becomes

dX=(2/N)(1−κX)dt+sqrt(8/N) X dβ,                          (5)

absorbing the harmless noise sign into scalar Brownian β. Its reciprocal R=1/X obeys

dR=(2/N)[(κ+4)R−R²]dt+sqrt(8/N) R dβ' .

By the invariant law above, R∼χ²_{M_eff} (Gamma shape M_eff/2, scale 2). Let t=(1/2)log R. Ito yields the exact generator

N L_direction=∂_t²+(M_eff−e^{2t})∂_t.                   (6)

Its invariant density is proportional to e^{M_eff t−e^{2t}/2}. This is precisely the q=0,ℓ=0 radial Morse operator of the existing exact rank-one spectral theorem with radial parameter M_eff, now realized inside every Gaussian rank-r ALDI process as the measurable scalar covariance observable. Conjugating by square-root invariant density gives

H=−∂_t²+M_eff²/4+e^{4t}/4−(M_eff/2+1)e^{2t}.

For completeness, factor U_a=−∂²+e^{4t}/4−(a+1)e^{2t}+a² as D_a^*D_a with D_a=∂+e^{2t}/2−a, a=M_eff/2. Partner D_aD_a^*=U_{a−2}+a²−(a−2)². Ground zero exists iff a>0 (exp(a t−e^{2t}/4) square integrable); for a≤0, U_a≥a² by U_0−a e^{2t}≥0. Essential spectrum of U_a is [a²,∞) by left-tail Weyl sequences and right confining potential bracketing, and factorization recursively exhausts lower levels a²−(a−2j)² for 0≤2j<a. This is the classical Morse mechanism, not a first solvable potential.

Hence exact directional nonnegative generator spectral set is

{ 2j(M_eff−2j)/N : j=0,1,…, j<M_eff/4 }
    ∪ [ M_eff²/(4N), ∞ ).

Its sharp L² spectral gap is

g_dir = M_eff²/(4N)                if 1≤M_eff≤4,
g_dir = 2(M_eff−2)/N               if M_eff>4.            (7)

At M_eff=4 the first prospective bound state is exactly at threshold and excluded by strict normalizability; both expressions agree. For M_eff>4, centered X−1/κ is an exact eigenfunction of rate 2κ/N, from (5); indeed κ=M_eff−2>2 ensures finite second moment of inverse-χ². For M_eff≤4 this eigenfunction is not in L² (when κ≤0 even the mean diverges); the gap is attained only as the bottom of directional continuum, not a positive radial eigenvalue. Exact spectral type beyond the stated set and discrete levels below threshold is not needed.

## 4. Consequence for full ALDI: quantitative ensemble-size obstruction

The directional scalar map is a Markov quotient with correct invariant marginal, so lifting any L² function of it embeds its semigroup isometrically into that of the full intrinsic ALDI process. The associated Dirichlet form agrees on the pullbacks by generator or carré du champ identity. Thus the full actual intrinsic L² gap g_full satisfies

g_full ≤ g_dir.                                         (8)

For full ambient rank r=d and N=d+k, k≥2 in Tan–Chen's globally ergodic regime, M_eff=k. In particular

g_full ≤ k²/[4(d+k)]       for 2≤k≤4,
g_full ≤ 2(k−2)/(d+k)      for k>4.

For N=d+1 use the actual connected components (k=1), same marginal upper bound 1/[4(d+1)]; on the whole sign mixture gap is zero. Consequently with a fixed excess number k of particles above ambient dimension, the spectral gap *cannot* be dimension-uniform and is at most order 1/d even for exactly Gaussian affine-invariant target. Equivalently relaxation of some L² covariance observables requires order at least d in the unrescaled source time. This is an exact mathematical bottleneck, not a claim about a particular benchmark or practical total-variation mixing rate. For arbitrary intrinsic rank the formula depends on M_eff=N+d−2r and is fully explicit. It agrees with the previously derived rank-one full-spectrum bound, but generally is only an upper bound because other modes may relax more slowly. It can be combined with the independent oriented Grassmann eigenmode upper bounds whenever r<m.

## 5. Scope and priority

Mandatory direct prior newer same-author Tan–Chen arXiv:2612.12191 Appendix D.5 after Eq(D.22) proves the full-rank inverse covariance drift exactly; source arXiv2609.03326v2 Appendix E Prop6 gives positive qualitative gap; original ALDI and prior rank-component invariant theorem are explicitly credited. Classical Wishart Schur-complement distribution and Morse bound-state factorization are older prior, not claimed new. The present contribution is autonomy of every orthonormal compression as an exact projective Markov family in the ALDI Gaussian model, exact directional spectral rate across all ranks, and the resulting near-minimal ensemble-size obstruction (8). Conventional direct source-ID + ALDI exact Gaussian spectrum and inverse covariance spectral gap searches found the source qualitative and newer covariance prior, no matching directional exact spectral result. Independent live source gate previously clear for exact rank-one spectrum; specific inverse-covariance spectral marginal registry gate needed. No first general matrix diffusion projection theorem, no total higher-rank gap equality, no non-Gaussian autonomy, no empirical sampler-performance assertion.
