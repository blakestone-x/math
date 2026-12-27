# Exact finite-contrast spectral crossover for a small high-density boundary cap or two antipodal caps

Internally audited companion to [the strong-contrast result](01-Strong-Contrast.md) (its cap Green operator asymptotic is a dependency). Scope source and priors as in parent: Kao–Mohammadi arXiv2509.22398v2 positive lower-bound weighted Steklov model, Sun arXiv2612.11040v2 planar zero-background equal-cap result, Denis S. Grebenkov DOI10.1137/24M1689697 and Grebenkov–Ward DOI10.1017/S0956792525100284 earlier local Green kernel small-target asymptotics for mixed Steklov–Neumann and related models. This additional theorem resolves finite-capacity-scale contrast competition with the ordinary ball eigenvalue for the positive baseline. No hardware claim, no independent claim of a named source conjecture. Earlier conventional and repository/source screening no matching positive-background phase; priority remains provisional.

## Statement
Use the unit ball B in R^{n+1}, n≥1, surface measure sigma of area omega. For a∈[0,A] let E be the union of antipodal caps of surface areas a,A−a. Let rho_E=1+b(A)1_E, fixed positive lower bound, mass gamma=omega+b A. Write h_1(A)=A log(1/A), c_1=1/pi, h_n(A)=A^{1/n} and c_n>0 the Riesz operator constant from parent for n≥2. For every contrast function b(A)≥0 with b(A)A→0 as A↓0, uniformly in a∈[0,A],
 lambda_1(rho_E)^{-1}=(1+o(1)) max{1,b(A)c_n h_n(A) max(a/A,1−a/A)^{1/n}}.                 (1)
In particular if b(A)h_n(A)→tau∈[0,∞), the uniform limiting profile is max{1,tau c_n max(theta,1−theta)^{1/n}}, theta=a/A. If tau=∞ the parent's strong contrast profile is recovered after normalization by b c_n h_n. When contrast scale bounded, bA→0 automatic. With the parent structural classification of all optimizing densities as unions of at most two antipodal caps, the exact unrestricted optimal reciprocal is asymptotic to max{1,b c_n h_n(A)}. For finite tau with tau c_n>1 every sequence of global optimizers has max(theta,1−theta)→1, and one cap strictly improves equal split for all sufficiently small A. At tau c_n≤1, only leading value1 and no statement on optimizing split beyond parent geometry; possible smaller-order differences open. No assertion for nonvanishing total excess mass bA.

## Operator proof
On the mean-zero subspace of L²(S^n), let J=Lambda^{-1} be inverse ordinary DtN; extend by zero on constants whenever applying to all L². J positive compact, norm1, first eigenvalue1, eigenspaces smooth spherical harmonics. Write free trace u=J^{1/2}v, so its Dirichlet energy is ||v||². Its weighted variance becomes
 <v,Jv> + b <v,L_E v> − (b²/gamma)|<v,J^{1/2}1_E>|²,
 L_E=J^{1/2}P_E J^{1/2},
where P_E denotes multiplication by 1_E. Thus exact reciprocal eigenvalue is the norm of the positive compact operator
 H_E=J+b L_E − (b²/gamma)(J^{1/2}1_E)⊗(J^{1/2}1_E)
on the mean-zero subspace. This is the same variational formula as parent. Positivity follows because expression is weighted variance. Its rank-one correction has norm
 (b²/gamma)||J^{1/2}1_E||² ≤ (b² A/gamma) C(E),
where C(E)=||L_E||=||P_E J P_E||; inequality by ||1_E||²=A. Hence correction norm ≤(bA/gamma) b C(E). Under bA→0 it is o(max(1,b C(E))) uniformly. Parent uniform cap split gives
 C(E)=c_n h_n(A)[max(theta,1−theta)^{1/n}+o(1)]
and in particular C(E) between fixed positive constant times h_n(A) and a fixed multiple of h_n(A), uniformly.

Let K_E=L_E/C(E), so 0≤K_E≤I and ||K_E||=1. We prove the uniform two-scale decoupling
 ||J+r K_E||=max(1,r)+o(max(1,r))                                  (2)
uniform in r≥0 and all cap splits as A→0. Fix an arbitrary ε>0. Choose a finite-rank spectral projection P of J on the first finitely many harmonic eigenspaces so that ||QJQ||≤ε, Q=I−P, and J has zero cross blocks. On the finite-dimensional range of P, J^{1/2} sends vectors to smooth functions with a uniform bound ||J^{1/2}v||∞≤C_P||v||. Therefore
 ||P K_E P|| = sup_(v∈range P,||v||=1) C(E)^{-1} int_E |J^{1/2}v|² ≤ C_P² A/C(E)→0
uniformly because A/h_n(A)→0 (including circle logarithmic scale). Since K_E positive contraction, K_E²≤K_E, hence ||K_E P||²≤||P K_E P||→0 and ||P K_E||→0 uniformly. Consequently
 ||K_E−QK_EQ||≤||P K_E||+||Q K_E P||=o_P(1).
The subscript indicates P fixed when A→0. The block diagonal operator J+r QK_EQ has norm at most max(1,ε+r) (J on P norm1, Q part ≤ε+r). The full operator norm thus ≤max(1,r)+ε+o_P(1)r. Lower bound ≥max(1,r) by positive summands and each norm. Divide by max(1,r)≥1 and send A→0 then ε→0, establishing (2) even unbounded r. Taking r=b C(E) and subtracting the negligible weighted-mean rank-one correction proves (1). Uniform cap split conversion from C(E) to c_n h_n(A) max(theta,1−theta)^{1/n} is multiplicative uniform because the latter bracket ≥2^{-1/n}>0.

All consequences now follow: with parent all-global-minimizers cap shape, single cap gives largest leading value, so unrestricted optimum value as stated. At finite tau c_n>1 any sequence of splits bounded away from endpoints loses an absolute constant in limiting reciprocal versus single cap because max(1,tau c_n (1−δ)^{1/n})<tau c_n. Equal split is an explicit example; same argument works when tau=∞ after normalization, prior parent. At critical equality leading value is flat; no selection assertion. The proof uses only finite-dimensional low harmonic localization and compactness, with all quantifiers uniform over cap splits and contrast r. Earlier local Green small-patch literature credited; no new general mixed-boundary theorem beyond the stated model.


Independent cold mathematical audits passed on the three regimes, including the uniform split and limiting constants; publication priority and external review remain provisional.
