# Exact Gaussian ALDI spectrum and gap on every rank-one invariant component

Internally audited theorem; two independent mathematical cold reviews passed and direct priority gates found no matching result. Historical priority provisional. Source Tan–Chen, *Geometric Ergodicity of Affine Invariant Ensemble Langevin and its Discrete Time Variants*, arXiv:2609.03326v2 Oct3 2026 https://arxiv.org/pdf/2609.03326, actual SDE Eq(3), Appendix E Proposition6 qualitative positive L² spectral gap for N≥d+2. Existing internal published all-rank geometric ergodicity manuscript Probability/Tan-Chen-ALDI-All-Rank-Component-Ergodicity-20261228 is prior within project, including determinant-biased invariant law and N=d+1 component treatment. We do not duplicate its all-rank ergodicity claim. Distinct result here is the exact L² spectral decomposition and sharp gap for all rank-one Gaussian ensembles, including ordinary d=1 and rank-one invariant affine lines in any ambient d. Classical Morse spectral algebra is mandatory prior, not claimed new.

## 1. Model, invariant measure, statement

Take ambient standard Gaussian potential f(x)=|x|²/2, ambient d≥1, N≥2 particles initially lying on an affine line with nonzero empirical variance. The source ALDI dynamics Eq(3) are

dx_i=[−C(X)x_i+(d+1)(x_i−x̄)/N]dt+sqrt(2C(X))dW_i,
C(X)=N^{-1}Σ(x_i−x̄)(x_i−x̄)ᵀ.

The affine line is invariant: all drift/noise vectors lie along its fixed direction, and the component of x_i perpendicular to that direction is fixed. Choosing the foot of the line from the origin, the scalar projected coordinates s_i obey

ds_i=[−(r²/N)s_i+(d+1)(s_i−s̄)/N]dt+sqrt(2r²/N)dB_i,

where r²=Σ(s_i−s̄)². Put z=√N s̄ and orthogonal centered coordinates y∈R^m, m=N−1, r=|y|. On r>0 write y=r ω. If m≥2 angular variable ω∈S^{m−1}; if m=1, sign components y>0 and y<0 are invariant, fix either sign. Let M=m+d−1=N+d−2. The reversible intrinsic invariant law factors as standard Gaussian z, uniform sphere ω, and radial probability with density proportional to r^{M−1} exp(−r²/2) on (0,∞). This is exactly the prior all-rank determinant-biased law in rank one (density in y weighted r^{d−1}); one can also check directly in the generator below.

The exact generator spectrum on L² of this invariant law is described by independent channels indexed by q=0,1,… (Hermite degree in z) and ℓ=0,1,… (spherical harmonic degree, eigennumber λℓ=ℓ(ℓ+m−2)), with ordinary sphere multiplicities. For m=1 fixed sign take only angular ℓ=0 and λℓ=0. In a channel, the nonnegative operator −L has spectrum consisting of:

- bound eigenvalues
 [λℓ+(q+2j)(M−q−2j)]/N,    j=0,1,… such that q+2j<M/2;
- continuous spectral set [ (λℓ+M²/4)/N, ∞ ).

In particular the full spectral set is the union of these channel sets; the full essential spectrum begins at M²/(4N). Some channel bound levels can be embedded in the full continuum, so “bound” means below that channel's own threshold. All below-global-threshold eigenmultiplicities are supplied by the above channel decomposition. The exact sharp spectral gap on the invariant component is

gap=(N−2)/N                     if N≥3 (all ambient d≥1);
gap=1/8                         if N=2,d=1, fixed sign;
gap=(d−1)/2                     if N=2,d≥2, fixed sign.

For N=2 on the union of the two sign components the gap relative to the mixture invariant law is zero because component indicators are invariant; the positive assertion is explicitly componentwise. No result for full-rank multidimensional ensembles beyond rank one is asserted. By standard affine invariance, the same intrinsic generator applies for an arbitrary nondegenerate ambient Gaussian target after affine whitening, to any rank-one affine component.

## 2. Exact polar/Hermite reduction and domain

The orthogonal N-coordinate transform to z and y preserves isotropic independent Brownian noise in those coordinates. Since s−s̄1 becomes the centered y block, direct Ito gives

N L=r²(∂_z²−z∂_z+Δ_y−y·∇_y)+(d+1)y·∇_y.

In polar coordinates N L is

r²∂_r²+(m+d)r∂_r−r³∂_r + Δ_{S^{m−1}} + r²(∂_z²−z∂_z),

with no angular term for m=1 fixed sign. Let t=log r. Then

N L=∂_t²+(M−e^{2t})∂_t + Δ_{S^{m−1}} + e^{2t}(∂_z²−z∂_z).       (1)

The radial t law has density proportional to e^{M t−e^{2t}/2}. Equation (1) is visibly symmetric divergence form in that independent product law. This also identifies the prior invariant law exactly.

Expand functions in the standard orthogonal Hermite basis of L² of N(0,1) for z and spherical harmonics for ω. Their respective nonnegative eigennumbers of negative standard OU and sphere Laplacians are q and λℓ. Each channel therefore acts on radial t by

N(−L)_{q,ℓ}=−∂_t²−(M−e^{2t})∂_t + q e^{2t}+λℓ.

Conjugate this weighted L² space to ordinary L²(R,dt) by multiplication by the square root of its density e^{(M t−e^{2t}/2)/2} (normalizing constant irrelevant). Integration or direct differentiation gives the equivalent Schrödinger operator

H_{M,q,ℓ}=−∂_t²+M²/4 + e^{4t}/4−(M/2+1−q)e^{2t}+λℓ.             (2)

There is no singular finite endpoint in t. All these operators have smooth real potentials bounded below and are limit-point at both ends, so C_c∞(R) is an essential self-adjoint core; this is standard 1D Schrödinger theory, or follows by the usual real bounded-below full-line essential self-adjoint theorem. Finite linear combinations of separated Hermite, sphere harmonic and compactly supported smooth radial factors form a core for the orthogonal direct sum. They are graph-norm limits of smooth compactly supported functions of z,t,ω: use standard z cutoffs on Hermite polynomials, whose Gaussian-weighted function/derivative tails vanish, and the t factor gives a uniform bound on e^{2t}. Hence the symmetric actual generator on C_c∞ of the component is essentially self-adjoint with this direct-sum closure. It agrees with the reversible diffusion generator from the source/parent intrinsic process, so these are its actual spectral values, not formal separated solutions. The logarithmic transform only uses r>0, precisely the invariant nondegenerate component; no boundary condition at r=0 is arbitrarily imposed.

## 3. Classical Morse factorization with exact thresholds

For a∈R define

U_a=−∂²+e^{4t}/4−(a+1)e^{2t}+a²,
D_a=∂+e^{2t}/2−a.

On C_c∞ one has exact factorization

U_a=D_a^*D_a,
D_a D_a^*=U_{a−2}+a²−(a−2)².

These identities extend with their natural closed first-order operators and self-adjoint second-order forms (integration by parts, essential self-adjointness). The null vector of D_a is proportional to exp(a t−e^{2t}/4), in L² iff a>0. It is then the unique ground vector. At a≤0, U_a≥a² as a form: U_a−a²=U_0−a e^{2t}≥0.

The essential spectrum of U_a is [a²,∞). For the lower exclusion, split the line into two ends and a finite interval via Dirichlet/Neumann bracketing; on the far left potential→a² and on far right potential→∞, while bounded intervals have compact resolvent. Let the left cutoff tend to −∞. For inclusion, use translated long-window cutoffs of plane waves on the left where potential converges uniformly to a² (Weyl sequences). Thus every spectral point below threshold is an isolated eigenvalue of finite multiplicity, no accumulation below threshold.

The exact bound eigenvalues are a²−(a−2j)² for integers j≥0 with a−2j>0. Proof by the partner factorization: ground j=0 exists iff a>0. For any positive eigenvalue E<a² of U_a, applying D_a yields a nonzero eigenfunction of the partner with eigenvalue E−a²+(a−2)²<(a−2)². Conversely applying D_a^* to a partner eigenfunction with suitable eigenvalue generates an eigenfunction of U_a with the reverse shift; its norm is nonzero because its squared norm equals the resulting positive eigenvalue. At each nontrivial step that eigenvalue is positive: for a−2>0, the shift a²−(a−2)²=4(a−1)>0. Iteration stops once the parameter is ≤0, where there are no eigenvalues below threshold by the preceding form lower bound. The ground/partner construction exhausts all lower eigenvalues and constructs each listed level. Domain of first-order intertwining follows from closed-operator polar decomposition for D_a^*D_a and D_aD_a^*, or from the stated smooth L² eigenfunctions and integration by parts. This is the classical Morse spectrum derivation; no novel solvable quantum potential claim.

Set a=M/2−q. Then H_{M,q,ℓ}=U_a+M²/4−a²+λℓ, so its essential half-line is [M²/4+λℓ,∞), and its below-channel-threshold eigenvalues are

M²/4−(M/2−q−2j)²+λℓ
=(q+2j)(M−q−2j)+λℓ,

provided q+2j<M/2. Division by N gives the theorem. We assert the exact spectral **set**, below-channel-threshold eigenvalues and exact gap; no unproved assertion of absence of singular continuous spectrum or of channel embedded eigenvalues is required. In fact standard integrable-left-tail scattering shows that no L² eigenfunction exists at/above a single channel's threshold, but that extra spectral type assertion is not used here. Orthogonal direct sum spectrum is the closure of the union of component spectra; this union already equals [M²/(4N),∞) plus finitely many points below that global threshold, since λℓ→∞ for m≥2 and q< M/2 for bound levels, or m=1 has only ℓ=0. The ℓ=0,q=0 continuum fills the entire half-line. Consequently exact full essential threshold follows, as below threshold there are only finitely many channels and finitely many simple radial eigenvalues each.

## 4. Sharp gap and extremizers

For m≥2, angular ℓ=1,q=j=0 realizes eigenvalue m−1 of N(−L): take any coordinate of ω=y/r, independent of z,r. Compare every positive level below global threshold. If ℓ≥1, its angular contribution is ≥m−1 and radial term nonnegative. If ℓ=0 and q+2j=l≥1 with l<M/2, then l(M−l)≥M−1≥m−1 by monotonicity on [1,M/2]. The continuum threshold M²/4≥m²/4≥m−1. Thus exact gap (m−1)/N=(N−2)/N. This proves a sharp parameter-free angular bottleneck independent of ambient dimension, also as N grows. When d=1 and M=m>2, another gap eigenfunction is z/r (q=1, radial ground r^{-1}); when m=2 that candidate is not square integrable and angular eigenfunctions still attain the gap.

For m=1 (N=2) no angular modes on a fixed sign component, M=d. If M=1 or2, no positive integer l<M/2 occurs, so gap equals essential threshold M²/(4N)=M²/8: d=1 gives1/8 and d=2 gives1/2. If M≥3, l=1 is admissible, realized by q=1,j=0 with eigenfunction z/r; positivity monotonicity of l(M−l) gives M−1 and the continuum M²/4 is larger. Therefore gap=(d−1)/2 for d≥2, including the d=2 threshold equality noted above. This explicitly distinguishes continuum-controlled and genuine-eigenmode-controlled cases. A global mixture of disconnected sign states at N=2 has zero gap, as it must.

The exact Poincaré constants are reciprocals of these positive component gaps, for the natural ALDI Dirichlet energy. No total-variation uniform-in-starting-point rate or discrete numerical-scheme rate is inferred simply from the L² spectral theorem.

## 5. Priority and scope

Mandatory primary prior: Garbuno-Iñigo–Nüsken–Reich *Affine invariant interacting Langevin dynamics for Bayesian inference*, SIAM J Appl Dyn Syst19 (2020), DOI10.1137/19M1304891, arXiv1912.02859 Eq37: ALDI, rank confinement and qualitative convergence. Tan–Chen arXiv2609.03326v2 Eq3, Appendix E Prop6: qualitative positive gap for full rank N≥d+2. Existing internal result *All Rank Component Ergodicity* in Probability/Tan-Chen-ALDI-All-Rank-Component-Ergodicity-20261228 (repo code search exact2609.03326 found this, no exact Morse spectrum) already gives exact rank-biased invariant law and componentwise geometric ergodicity; we use and credit it. Classical Morse potential shape invariance, e.g. standard factorization identities, and Hermite/spherical spectra are older prior. Conventional direct searches ALDI Gaussian spectral gap exact, ensemble Langevin Morse spectrum, and source ID + exact gap returned Tan–Chen qualitative proof, original ALDI and unrelated Morse literature; no exact matching spectrum located. Independent current WRS/Diderot gates found no matching result, no comprehensive priority certification. Distinct contribution is exact quantitative rank-one Gaussian spectral set and gap, not general ALDI ergodicity, not first Morse factorization. No numerical benchmarking or actual sampler-performance claim without validation.
