# The square uniquely minimizes the fundamental clamped-plate eigenvalue among rectangles: elementary quantitative form proof

Independently internally audited mathematical theorem. Pure mathematical spectral geometry, no practical plate/material, device or experimental performance inference. This is distinct from the Dirac rectangle problem which has recently been solved.

## 1. Source and priorities

D. Buoso, P. Freitas, *Extremal eigenvalues of the Dirichlet biharmonic operator on rectangles*, Proc. Amer. Math. Soc. (2020), DOI10.1090/PROC/14792, current arXiv:1908.06483v1 (18 August 2019), https://arxiv.org/abs/1908.06483 and https://arxiv.org/html/1908.06483v1. Introduction explicitly states the square-minimizes question unknown, Theorem A restricts the global minimizer's aspect ratio to at most 1.066459; §3 states the numerically supported global square conjecture. The operator is exactly (1), clamped u=∂νu=0, with quadratic form ∫(Δu)^2 on H_0², not Navier boundary. Source §3 explicitly notes simplicity of square lowest eigenvalue was then only numerically known, and nonpositivity of first eigenfunction. We make neither positivity assumption nor separation-of-variables claim for the two-dimensional eigenproblem. The source's use of one-dimensional clamped spectral estimates and scaling is credited; it credits Owen 1997 JDE136 166–190, and numerical bounds Wieners 1999 Computing59 29–41. We do not claim novelty in those basic estimates.

The problem was explicitly stated still open as of D. Krejčiřík, V. Lotoreichik, R. Sannipoli, *The square is the optimal Dirac rectangle*, arXiv:2612.22194v1 (14 December 2026), https://arxiv.org/html/2612.22194v1 §1, which cites Buoso–Freitas and identifies the clamped plate question as distinct from its own affirmatively resolved Dirac case. This provides very recent direct status confirmation. Its coordinate-symmetry sector comparison is related in spirit to the present form argument, but its spinorial boundary form and estimates are different; explicit credit. Uyar's earlier December computer-assisted Lean result concerns the Dirac conjecture only, not this clamped plate. Recent global Rayleigh ball conjecture work does not settle comparison within rectangles.

Exact source-ID and title current repo search in blakestone-x/math gives zero before derivation. Direct conventional exact author/title/problem searches, recent arXiv status, indexed source ID and topic searches in WRS/TrueTuring/Diderot/Hexagon/AIProofWatch/LeftToSolve/certXiv did not identify a same square minimizer theorem. This is provisional, not a complete priority guarantee; refresh direct registries before publication. No new proof is inferred from unrelated AI claims on global Rayleigh ball conjectures.

## 2. Result

For positive side lengths a,b write R_{a,b}=(0,a)×(0,b), and let
\[
 \Lambda(a,b)=\inf_{0\ne u\in H_0^2(R_{a,b})}\frac{\int_{R_{a,b}}|\Delta u|^2}{\int_{R_{a,b}}|u|^2}.
\]
Then
\[
 \boxed{\ \Lambda(a,b)\ge (ab)^{-2}\left[\Lambda(1,1)+700\left(\frac{(a/b)^2+(b/a)^2}{2}-1\right)\right].\ }\tag{2.1}
\]
In particular the square is the unique minimizer up to congruence among all rectangles of fixed area, and also among all rectangles of fixed perimeter. For side ratio approaching one this gives an explicit strict quadratic stability bound. Constant 700 is deliberately nonoptimal, requiring no computed eigenvalue certificate. We also give elementary analytic simplicity of the square's first eigenvalue via a separate direct spectral gap estimate.

## 3. Elementary scalar and two-dimensional form estimates

Let I=(0,1), Q=I². The one-dimensional clamped operator has first and second eigenvalues α and α₂ for the form ∫|f''|² on H_0²(I). Its compact embedding yields an orthonormal eigenbasis. The following crude exact estimates suffice:
\[
 480<\alpha\le504,\qquad \alpha_2>1500. \tag{3.1}
\]
For lower α: the clamped beam eigenvalue is k⁴, and solving f''''=k⁴ f with clamped endpoints gives the characteristic equation cos k cosh k=1 for k>0. For 0<k<π/2, the product strictly decreases from one because derivative of its logarithm tanh k−tan k<0; for π/2≤k≤3π/2 the cosine is nonpositive. Thus first positive root k>3π/2, so α>(3π/2)^4>480 using π>3.14. Zero eigenvalue is impossible by the affine nullspace and endpoint conditions. The second eigenvalue is bounded below by the second Navier value (2π)^4>1500 by minmax: H_0²(I)⊂H²(I)∩H_0^1(I), whose form spectrum is (jπ)^4 by the sine basis. For the upper α take f(x)=x²(1−x)²; direct polynomial integration gives ∥f∥²=1/630, ∥f''∥²=4/5 and ∥f'∥²=2/105, ratios 504 and 12.

For u∈H_0²(Q) define nonnegative quadratic forms
\[
 A[u]=\|u_{xx}\|²,\quad B[u]=\|u_{yy}\|²,\quad C[u]=\|u_{xy}\|²,\quad
 X[u]=A[u]+B[u]-2\alpha\|u\|².
\]
By one-dimensional clamped estimates on slices, A−αI and B−αI are positive (prove first for C_c^\infty(Q), then density), hence X≥0. By two one-dimensional Dirichlet Poincare inequalities, C≥π⁴I: for smooth compact u, ∥u_xy∥²≥π²∥u_y∥²≥π⁴∥u∥²; extend by density. Integration by parts twice yields ∫u_xx overline{u_yy} =∫|u_xy|², again density. Write q₀=A+B+2C, λ=Λ(1,1), γ=2α+2π⁴ and d=λ−γ. The lower estimates give d≥0; the product trial f(x)f(y) above gives λ≤2·504+2·12²=1296. Since π⁴>90,
\[
 0\le d\le1296-960-180=156. \tag{3.2}
\]
For every v orthogonal to φ₁(x)φ₁(y), where φ₁ is normalized first clamped beam eigenfunction,
\[
 X[v]\ge(\alpha_2-\alpha)\|v\|²\ge996\|v\|². \tag{3.3}
\]
To justify this without imposing any extra regularity, take tensor products of the one-dimensional eigenbasis and Parseval for the A+B form on H_0²(Q); equivalently, use both positive form gaps A−αI≥(α₂−α)(I−P_x), B−αI≥(α₂−α)(I−P_y), obtained on slices. P_x and P_y are commuting orthogonal projections onto φ₁ in the respective coordinate, so (I−P_x)+(I−P_y)≥I−P_xP_y; orthogonality gives (3.3). The first 1D eigenvalue is simple: standard clamped beam determinant above has matrix rank one at positive roots, since e.g. cosh k−cos k>0. Thus P_xP_y is rank one. This also proves directly by minmax
\[
 \Lambda_2(1,1)\ge\gamma+996>\lambda
\]
so square's first eigenspace is one-dimensional, with gap at least 840 by (3.2). No positivity of eigenfunction is needed.

## 4. Exact aspect-ratio comparison via symmetry and positive form defect

By unitary diagonal coordinate scaling, for a=e^{t/2}, b=e^{-t/2} (unit area), the clamped Rayleigh form on Q is
\[
 q_t=e^{-2t}A+e^{2t}B+2C
 =c(A+B)+2C+s(B-A),\qquad
 c=\cosh(2t),\ s=\sinh(2t).
\]
Positive a,b any unit area; scaling is an isomorphism of H_0² by smooth compact approximation. For this unit-area pair, t=log(a/b), a^{-4}=e^{-2t}, c=cosh(2t)=((a/b)^2+(b/a)^2)/2.

The swap J u(x,y)=u(y,x) is unitary and maps H_0²(Q) to itself. Write u=u_++u_- with Ju_±=±u_±. Forms q₀, A+B, C, X commute with J and have zero cross term; B−A changes sign under J and has only cross term. Hence
\[
 q_t[u]-\lambda\|u\|² =
 (q₀-\lambda I)[u_+]+(q₀-\lambda I)[u_-]
 +2\alpha(c-1)\|u\|² +(c-1)(X[u_+]+X[u_-])
 +2s\operatorname{Re}(B-A)[u_+,u_-].
\]
Here bilinear/sesquilinear brackets use the quadratic forms' polarizations. The fundamental estimate is
\[
 |(B-A)[u_+,u_-]|\le\sqrt{X[u_+]X[u_-]} . \tag{4.1}
\]
Indeed write B−A=(B−αI)−(A−αI), each term positive as a form. Cauchy–Schwarz on each positive form and on the resulting two-vector of square roots yields exactly (4.1), even without any commutation of differential operators.

The odd component u_- is orthogonal to symmetric φ₁⊗φ₁, so (3.3) applies. Consequently, with fixed θ=4/5,
\[
 (q₀-\lambda I)[u_-]\ge X[u_-]-d\|u_-\|²\ge\theta X[u_-],
\]
since 1−156/996>4/5. On the even component use both (q₀−λI)≥0 by definition and the baseline estimate to obtain
\[
 (q₀-\lambda I)[u_+]\ge\max(0,X[u_+]-d\|u_+\|²).
\]
Set x=c−1≥0, P=X[u_+], M=X[u_-], and N_±=∥u_±∥². Then
\[
 q_t[u]-\lambda\|u\|²\ge
 2\alpha x\|u\|²+\max(0,P-d N_+)+xP+(x+\theta)M-2|s|\sqrt{PM}.
\]
Complete square in √M with coefficient x+θ>0, using s²=(1+x)²−1=x(x+2):
\[
 xP+(x+\theta)M-2|s|\sqrt{PM}
 \ge\left(x-\frac{x(x+2)}{x+\theta}\right)P
 =-D(x)P,\qquad D(x)=\frac{x(2-\theta)}{x+\theta}.
\]
For 0≤x≤1, D(x)≤2/3<1 and D(x)≤(3/2)x. For P≥0 and N_+≥0, the elementary bound max(0,P−dN_+)−D(x)P≥−D(x)dN_+ follows by splitting P≤dN_+ and P≥dN_+, since D≤1. Thus for x≤1,
\[
 q_t[u]-\lambda\|u\|²
 \ge [2\alpha-\tfrac32d]x\|u\|²
 \ge (960-234)x\|u\|² \ge700x\|u\|².
\]
For x≥1 there is no need to complete square: direct clamped slice and mixed lower estimates give q_t≥(2αc+2π⁴)∥u∥², hence q_t−λ≥(2αx−d)I≥(960−156)x I≥700x I. We conclude for every real t,
\[
 \Lambda(e^{t/2},e^{-t/2})\ge\Lambda(1,1)+700(\cosh(2t)-1).
\]
Scaling by √(ab) multiplies plate eigenvalue by (ab)^{-2} and preserves the side ratio, proving (2.1).

For fixed perimeter P, ab≤(P/4)², with strict inequality unless square. Since λ>0, the area bound yields Λ(a,b)≥(ab)^{-2}λ≥(P/4)^{-4}λ, strict for nonsquare. Equality case unique up to rigid motion. The proof is valid for real or complex functions and no existence/deformation of minimizer is assumed (existence is already standard by compact embedding).

## 5. Scope

This establishes the stated rectangle conjecture and an explicit nonoptimal stability lower bound. It excludes Navier/simply-supported plate, three- or higher-dimensional boxes, variable stiffness or nonzero tension, nonrectangular plates, and higher-eigenvalue shape conjectures. The square first-eigenvalue gap estimate is secondary and follows directly from elementary tensor slicing. All numerical constants in the proof are exact rational inequalities using elementary π>3.14 and a polynomial trial. No finite element simulation, physical validation, or Lean compilation is asserted. Independent mathematical/source audits passed, including current recent primary and author publication checks. External priority and peer review remain provisional.