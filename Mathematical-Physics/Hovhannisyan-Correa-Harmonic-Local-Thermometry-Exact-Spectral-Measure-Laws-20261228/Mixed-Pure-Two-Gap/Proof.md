# Exact local thermometric activation energy for every finite harmonic subsystem, including singular zero-temperature marginals

Independently internally audited companion; both mathematical/source cold audits passed on the exact frozen proof. Parent Hovhannisyan-Correa-Harmonic-Local-Thermometry-ArbitrarySpectralMeasures-Exact-LocalGap-MixedPure-RegularVariation-Marginal-StretchedExponential-Jacobi-Review-20261228.md exact18046 B proves one-coordinate and strictly mixed finite-subsystem laws. Here completely remove the strict mixedness assumption for the logarithmic activation exponent, and prove a uniform two-term comparison resolving the singular Gaussian metric. Same program, no separate named source count. Primary Hovhannisyan–Correa arXiv1712.03088v3 and DOI10.1103/PhysRevB.98.045101 scope as parent. Mandatory additional prior A. De Pasquale, D. Rossini, R. Fazio, V. Giovannetti, Local quantum thermal susceptibility, Nature Communications 7,12782 (2016), DOI10.1038/ncomms12782, https://arxiv.org/pdf/1504.07787 direct p3 Eq7 and surrounding discussion: for low-lying discrete global eigenspaces, first-order exp(−βE_i) contributions involve weight of excited local reductions outside ground-state local support; if no such contributions, within-support changes are second-order exp(−2βE1). That conceptual distinction is prior and closely related, not claimed new. Our theorem makes exact all finite bosonic subsystem activation formula using two local spectral supports, including continuous singular spectral measures, infinite-dimensional reduced state and simultaneous pure/mixed canonical modes, and provides rigorous two-sided covariance estimates at all low temperatures, not a first-order finite-dimensional expansion. Monras Gaussian QFI arXiv1303.3682 direct Eq13 and Williamson decomposition standard prior. Current direct searches for harmonic Gaussian local pure/mixed ground activation gaps returned these existing source works and no exact all-frequency two-gap formula. Priority provisional; no empirical or device claims, no publication.

## 1. Setup and theorem

Use parent regular covariance setting: positive nonnegative bounded real self-adjoint stiffness K, frequency Ω_phys=K^{1/2}, finite nonempty local coordinate subspace E with dimension m; M(dω)=P_E 1_{dω}(Ω_phys) P_E is PSD matrix measure, M(total)=I, supported [0,W] finite W>0. Assume ∫ω^-2 tr M(dω)<∞, no atom zero. Centered local Gaussian covariance V(T)=diag(A(T),B(T)) with A=(1/2)∫ω^-1 coth(ω/(2T)) M, B=(1/2)∫ω coth(ω/(2T)) M, canonical commutator [R_i,R_j]=i(J)_{ij}, J standard symplectic matrix. This holds for finite oscillator systems by diagonalization, and regular local covariance limits as parent. Write V0=V(0). No strict mixedness condition: every symplectic eigenvalue ν_i≥1/2 by uncertainty. V0 strictly positive (finite local coordinate mass, positivity of integrands on ω>0).

Choose once and for all a real symplectic Williamson transformation S with S^-1 V0 S^-T = D=diag(ν_1,ν_1,…,ν_m,ν_m) in paired ordering; J corresponding block rotations. Let P orthogonal projector onto phase coordinates for ν_i=1/2 (entire canonical pair for each vacuum mode). Define PSD matrix measure on transformed phase space
  L(dω)=S^-1 diag(ω^-1 M(dω), ω M(dω)) S^-T,
where the blocks understood in original q-all/p-all ordering before transformation. Define thermal covariance increment R(T)=S^-1(V(T)−V0)S^-T=∫ n_T(ω) L(dω), n_T=(e^{ω/T}−1)^−1, and U(T)=R'(T). Both PSD. L finite and ∫ω^-1 tr L finite by integrability of M, bounded W. Define scalar local spectral gaps
  a=inf supp(tr L)=inf supp(tr M);
  b=inf supp(tr P L P), if P≠0; b=+∞ if P=0.
Then b≥a; for P≠0 the measure tr P L P is nonzero because L(total) is positive definite. This is basis-independent (see below). 

Theorem: For all fixed regular finite harmonic subsystems,
  lim_(T↓0) T log F(T)=−min(2a,b),                              (1)
where F is optimal temperature quantum Fisher information of reduced state. Thus strictly mixed ground case gives exponent 2a, any pure vacuum directions can improve it only to their own visible gap b, and the exact transition occurs at b=2a. In a one-mode pure ground case b=a=its sole local frequency, as parent. If a=0, logarithmic rate zero, though sensitivity may be a power, logarithmic, stretched or other subexponential law, and there is no generic claim about its exact prefactor.

More quantitatively, for fixed subsystem there exist c,C>0 such that for all sufficiently small T>0:
  c ( ||U||_F² + [tr(P U P)]² / tr(P R P) ) ≤ F(T)
       ≤ C ( ||U||_F² + T^−4 tr(P R P) ).                     (2)
Terms involving P are omitted if P=0. If a>0, the two P terms are equivalent up to fixed positive constants, giving exact constant-factor comparison
  F(T) ≍ ||U(T)||_F² + T^−4 tr(P R(T)P).                     (3)
Hence all gapped regular-variation edge laws in parent immediately give mixed/pure dominant orders, with tie terms added, though not an exact leading coefficient in general singular multimode case.

## 2. Matrix positivity and singular metric

All finite T local V(T) strictly mixed: R(T) is positive definite, since for any nonzero transformed vector the scalar measure of L is positive (M(total)=I, and strictly positive weights ω,ω^-1 except zero atom absent), and n_T>0. Thus D+R(T)+iJ/2 strictly positive. For fixed T, F formula applies with covariance D+R and derivative U in these coordinates: temperature-independent symplectic congruence preserves Gaussian QFI (or follows directly from covariance metric congruence). By Monras Eq13 in Γ=2V convention,
   F(T)=1/2 ⟨U, D_T^-1 U⟩_F,
   D_T(X)=(D+R)X(D+R)−J X J^T/4,
on real symmetric matrices, Frobenius inner product Tr XY. D_T self-adjoint.

Let D_0(X)=D X D−J X J^T/4. In canonical paired blocks (i,j), it acts ν_iν_j X_ij−J_2 X_ij J_2^T/4, where conjugation by J_2 is an orthogonal involution. This is PSD since ν_iν_j≥1/4; nullspace K consists exactly of matrices supported on P block with J X J^T=X there. In particular P∈K and each matrix in K satisfies X=PXP. On K^perp there is fixed strictly positive spectral gap (unless complementary space trivial; bound vacuous there). Let X=X_K+X_R be Frobenius orthogonal decomposition into K and its complement. Expanding D_T yields
  ⟨X,D_T X⟩ = ⟨X,D_0 X⟩+Tr(X D X R)+Tr(X R X D)+Tr(X R X R).
Each last term nonnegative: e.g. Tr(X R X D)=||D^{1/2} X R^{1/2}||_F², and first cross trace equal by cyclic invariance. Since D≥(1/2)I, the two cross traces together ≥Tr(X²R)=||X R^{1/2}||_F². Consequently
  Q_T(X):=⟨X,D_T X⟩ ≥ c_0 ||X_R||_F² + ||X R^{1/2}||_F².      (4)
If K=0 first term alone suffices; if K^perp=0 omit first. R(T) positive definite, so Q_T strictly PD on symmetric matrices, and D_T norm bounded uniformly near T=0 because R(T)→0 (dominated by T∫ω^-1 tr L). By Hilbert duality
  2F(T)=sup_{X≠0,symmetric} ⟨X,U⟩²/Q_T(X).
This formula does not assume inverse metric remains bounded near singular ground.

## 3. Upper and lower comparison (2)

Bose kernel derivative obeys
  n'_T(ω)/n_T(ω)= ω/[T²(1−e^(-ω/T))].
For ω>0, x/(1−e^-x) is between 1 and 1+x (using e^x≥1+x), hence
   T^-1 R ≼ U ≼ (W+T) T^-2 R.                               (5)
If a>0, stronger U≽ a T^-2 R. These are PSD order by integrating same positive L, no approximation or commutation of R and U required. Differentiation under integral valid as in parent (kernel bounded relative to ω^-1 near0 at fixed T, finite ∫ω^-1 tr L). For T bounded by 1, U≼C_W T^-2 R.

Lower regular term: bounded norm of D_T gives ⟨U,D_T^-1 U⟩≥c||U||_F². Lower vacuum term: test X=P in dual formula. It lies in K, commutes J and D; direct Q_T(P) uses only P block:
 Q_T(P)=Tr[(P(D+R)P)^2]−rank(P)/4
       =tr(P R P)+Tr[(P R P)^2] ≤ C tr(P R P).
Pairing U with P equals tr(P U P)>0. Thus lower bound for vacuum term; combine both via max≥half sum. Upper:
  |⟨X_R,U⟩|≤||X_R||_F||U||_F.
For X_K=P X_K P, since U_P=PUP PSD and U_P≼C T^-2 R_P, with R_P=PRP, 
  |Tr X_K U_P| ≤Tr |X_K| U_P ≤ C T^-2 Tr |X_K| R_P
       ≤ C T^-2 sqrt(tr R_P) sqrt(Tr X_K² R_P).
Last Schwarz in matrix Frobenius weighted by R_P^1/2, valid regardless commutativity. And
  sqrt(Tr X_K² R_P)=||X_K R^{1/2}||_F
    ≤||X R^{1/2}||_F+sqrt(||R||)||X_R||_F.
Here R_P may singular in zero complement but R positive definite, all coefficients finite. Since ||R|| bounded near0, (4) controls both terms, so 
   |⟨X,U⟩| ≤ C sqrt(Q_T(X)) (||U||_F + T^-2 sqrt(tr R_P)).
Take squared quotient supremum; gives upper in (2). In pure-absent case trace term zero and same argument. If a>0, (5) gives tr U_P between a T^-2 tr R_P and C T^-2 tr R_P, proving (3). 

All estimates are deterministic in finite subsystem dimension; no uniformity over subsystem size or global model claimed. No cancellation of pure-mixed offdiagonal derivative can violate bounds; inequality (4) is crucial.

## 4. Exact activation exponents and invariance

For any finite nonzero scalar positive measure σ supported [0,W], with ∫ω^-1 dσ finite, let gap d_σ=inf supp σ and B_σ(T)=∫ n_T dσ. Then lim T log B_σ(T)=−d_σ. Lower on [d_σ,d_σ+ε] via n_T≥exp(−ω/T), positive mass there. For d_σ>0 upper n_T≤C exp(−ω/T) uniformly; for d_σ=0 upper n_T≤T/ω, so limsup≤0, lower let ε→0. Its derivative has same rate by (5). Thus with σ=tr L, R and U trace and Frobenius norms comparable because PSD and fixed finite dimension, and T log ||U||²→−2a. For P≠0 σ_P=tr P L P similarly gives T log tr R_P→−b and T log tr U_P→−b, so T log [(tr U_P)²/tr R_P]=−b, and same for T^-4 tr R_P. Lower and upper (2) have same exponential rate since sum of nonnegative terms takes larger log exponent; (1) follows including gapless a=0. If P=0 omit corresponding term and b=∞ convention. 
Equality a=inf supp(tr M) follows because S^-T S^-1 positive definite and each ω,ω^-1 weight strictly positive for ω>0, preserving local intervals of positive mass; no atom0. Similarly b is independent of Williamson basis: any two symplectic choices with same paired D differ by R0 satisfying R0 D R0^T=D and R0^T J R0=J. Hence R0 D J = D J R0, and it preserves eigenspaces of (D J)^2=−diag(ν_i² repeated), including pure subspace and complement. On pure subspace D=I/2, it is orthogonal. Thus pure trace after transformed congruence identical up to permutation, b intrinsically defined. The word pure here means a canonical vacuum symplectic mode of reduced Gaussian ground state, not pure coordinate state in physical basis.

For finite or countable physical harmonic systems satisfying the parent's covariance hypotheses, no discreteness of global quantum energy spectrum needed, including continuous low-frequency spectral support. Finite-mode Gibbs states may be infinite-dimensional in Fock space; this proof uses the rigorously known finite-temperature Gaussian covariance QFI formula with strict finite-temperature mixedness instead of finite-dimensional density matrix expansion at zero. It explains the known De Pasquale support effect and generalizes it to exact competing spectral activation energies. No claim of universal exponents for arbitrary interacting Hamiltonians; no claim of exact leading singular prefactors beyond (2)–(3). No operational cooling/thermometry hardware claim.
