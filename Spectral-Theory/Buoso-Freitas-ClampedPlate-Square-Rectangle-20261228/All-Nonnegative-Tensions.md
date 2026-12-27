# Uniform nonnegative tension extension: the square uniquely minimizes the clamped-plate/membrane interpolating eigenvalue over rectangles

Independently internally audited companion, extending the parent zero-tension proof rather than a new named conjecture. Pure spectral geometry; no hardware, material or practical performance claim.

## Source and priority

Parent: /agent_notes/Buoso-Freitas-ClampedPlate-Rectangle-Square-Conjecture-Exact-Unique-Global-Minimum-AllAreasPerimeters-Quantitative-Symmetry-Defect-Review-20261228.md (10122B), directly addresses D. Buoso–P. Freitas arXiv:1908.06483v1, Proc. AMS148 (2020) 1109–1120, explicitly still open in Krejčiřík–Lotoreichik–Sannipoli arXiv:2612.22194v1 (14 December 2026) §1. This companion adds the second-order gradient form for every nonnegative coefficient, uniformly across the entire tension range.

The exact mixed-order model is P. Freitas, R. Leylekian, *Extremal problems for clamped plates under tension*, arXiv:2507.07040v1 (9 July 2025), https://arxiv.org/abs/2507.07040, J. Math. Pures Appl.208 (April 2026) 103867, DOI10.1016/j.matpur.2026.103867. Their Szegő-type theorem minimizes over fixed-volume domains having a first eigenfunction of fixed sign, with a ball optimal; their Saint-Venant theorem concerns torsional rigidity. Neither is the rectangle comparison here; we do not assume a sign of the eigenfunction or claim a global all-domain ball theorem. Direct published abstract and article summary confirm exact variational model. The same authors' current publication pages https://www.math.tecnico.ulisboa.pt/~pfreitas/publications.html and https://romeo.leylekian.eu/publications, exact title and mixed-order rectangular square queries show no same rectangle all-tension theorem. Parent's source and exact-priority search applies to τ=0; additional scoped tension priority remains provisional. The related Antunes–Buoso–Freitas 2019 SIAM paper studies large compression (negative tension), explicitly excluded here. Source model and previous methods credited, no claim of first tension model.

## Theorem

For τ≥0 and positive sides a,b, put m=ab, r=a/b, and
\[
 \Lambda_\tau(a,b)=\inf_{0\ne u\in H_0^2((0,a)\times(0,b))}
 \frac{\|\Delta u\|_2^2+\tau\|\nabla u\|_2^2}{\|u\|_2^2}.
\]
Then
\[
 \boxed{\ \Lambda_\tau(a,b)\ge
 \Lambda_\tau(\sqrt m,\sqrt m)
 +\frac{790}{m^2}\left(\frac{r^2+r^{-2}}2-1\right)
 +\frac{\tau}{10m}\left(\frac{r+r^{-1}}2-1\right).\ }\tag{1}
\]
Thus for every nonnegative tension the square is the unique minimizer up to congruence at fixed area, and also at fixed perimeter. The displayed constants are explicit nonoptimal lower stability guarantees; they do not require numerical eigenvalue estimates. The first square eigenvalue is simple for all τ, with gap >900+26τ at unit area.

## Proof: one-area scale

First assume m=1, a=e^{t/2}, b=e^{-t/2}. Let Q=(0,1)². In addition to A=||u_xx||², B=||u_yy||², C=||u_xy||² of the parent, let D_x=||u_x||²,D_y=||u_y||². Pullback to Q preserves H_0² and gives
\[
 q_{t,\tau}=\cosh(2t)(A+B)+2C+\sinh(2t)(B-A)
 +\tau\cosh t(D_x+D_y)+\tau\sinh t(D_y-D_x).
\]
All forms are written with their L² norm convention, and via density their polarizations are well-defined. Set
\[
 X=A+B-2\alpha I,\quad Y=\tau(D_x+D_y-2\pi^2 I),\quad
 \gamma_\tau=2\alpha+2\pi^4+2\pi^2\tau,\quad
 \lambda_\tau=\Lambda_\tau(1,1),\quad d_\tau=\lambda_\tau-\gamma_\tau.
\]
Here α is first 1D clamped eigenvalue and α₂ second. Parent proves α>(3π/2)^4, α≤504, α₂≥(2π)^4. Elementary π>3.1415 gives strengthened rational α>492, π²>9.869, π⁴>97.3, α₂−α>1052. The forms A−αI, B−αI, D_x−π²I,D_y−π²I, C−π⁴I positive by slice inequalities. Thus X,Y≥0 and dτ≥0.

Use one explicit product trial f(x)f(y), where f(x)=x²(1−x)²(5−4x+4x²) (four times the centered version x²(1−x)²[1+(x−1/2)²]). Exact polynomial integration:
\[
 \int f^2=\frac{479}{18018},\quad
 \int(f')^2=\frac{118}{385},\quad
 \int(f'')^2=\frac{492}{35},
\]
so ratios β=27612/2395<11.53 and αtrial=1266408/2395<529. Consequently
\[
 \lambda_\tau\le2\alpha_{\rm trial}+2\beta^2+2\tau\beta,\qquad
 0\le d_\tau \le146+3.322\tau.\tag{2}
\]
The latter follows from 2·529+2·11.53²−984−194.6<146 and 2·11.53−2·9.869=3.322.

For u_± symmetric/antisymmetric under coordinate swap, both X,Y split orthogonally. Odd u_- orthogonal to both products φ₁⊗φ₁ (clamped beam ground state) and sinπx sinπy (Dirichlet membrane ground state). Tensor slicing as in parent (commuting projections and 1D gaps) yields
\[
 X[u_-]\ge1052\|u_-\|²,\quad
 Y[u_-]\ge3\pi^2\tau\|u_-\|².
\]
The latter also follows immediately from the square Dirichlet Laplace spectrum 2π² first and 5π² second. This gives
\[
 (q_{0,\tau}-\lambda_\tau I)[u_-]\ge \theta (X+Y)[u_-],\quad\theta=43/50.
\]
Indeed q0−λ≥X+Y−dτI, and (1−θ)(1052+3·9.869τ)>146+3.322τ. For u_+ merely use
\[
 (q_{0,\tau}-\lambda_\tau I)[u_+]\ge\max(0,(X+Y)[u_+]-d_\tau \|u_+\|²).
\]
The shape theorem uses only swap-odd coercivity, not simplicity. Separately a direct mixed-order tensor minmax proves simplicity of the square for all τ. Let a₁(τ),a₂(τ) be the first two 1D clamped eigenvalues of A+τD. Slice comparison gives a₁≥α+π²τ and a₂≥(2π)^4+4π²τ by sine-basis Navier minmax; a₁≤529+11.53τ by the displayed polynomial trial, so a₂>a₁. The sum of two copies of this 1D form on the square has second eigenvalue a₁+a₂, and adding the mixed form 2C≥2π⁴I implies Λ_{τ,2}(1,1)≥a₁+a₂+2π⁴. Subtracting the product trial upper for λτ and using 492+16·97.3+2·97.3−2·529−2·11.53²>900 and 5·9.869−2·11.53>26 yields square spectral gap >900+26τ by compact minmax. This is not an assertion about higher-index shape optimization.

As in parent, by Cauchy–Schwarz for the separate positive forms,
\[
 |(B-A)[u_+,u_-]|\le\sqrt{X[u_+]X[u_-]},\quad
 |\tau(D_y-D_x)[u_+,u_-]|\le\sqrt{Y[u_+]Y[u_-]}.
\]
For brevity x₂=cosh(2t)−1, x₁=cosh t−1, P₂=X[u_+], P₁=Y[u_+], M₂=X[u_-], M₁=Y[u_-], N_+=∥u_+∥² and N=∥u∥². Orthogonal parity and above estimates imply
\[
\begin{split}
 q_{t,\tau}[u]-\lambda_\tau N \ \ge\
 &(2\alpha x_2+2\pi^2\tau x_1)N+\max(0,P_1+P_2-d_\tau N_+)\\
 &+\sum_{j=1}^2\{x_j P_j+(x_j+\theta)M_j-2|\sinh(jt)|\sqrt{P_jM_j}\}.
\end{split}
\]
Complete both squares independently, using sinh²(jt)=x_j(x_j+2), giving each braced term ≥−L(x_j)P_j where
\[
 L(x)=x(2-\theta)/(x+\theta).
\]
The function L is increasing, and x₁≤x₂. For 0≤x₂≤1, L(x₂)<1 and L(x₂)≤(57/43)x₂. Therefore the max term minus L(x₂)(P₁+P₂) is ≥−L(x₂)dτN_+. Since x₂=2x₁(cosh t+1), the ratio x₁/x₂≥1/(2(√(3/2)+1))>1/4.45 when 0<x₂≤1; at x₂=0 the inequalities are trivial. Exact rational comparisons
\[
 984-\frac{57}{43}\,146>790,\qquad
 \frac{19.738}{4.45}-\frac{57}{43}\,3.322>0.03
\]
give q_{t,τ}−λτI ≥ (790 x₂+0.03τ x₂)I ≥ (790 x₂+0.1τ x₁)I since x₂≥4x₁. For x₂≥1 the direct slice lower estimate gives
\[
 q_{t,\tau}-\lambda_\tau I\ge (2\alpha x_2+2\pi^2\tau x_1-d_\tau)I.
\]
Now 2α x₂−146≥838x₂ and x₁≥√(3/2)−1>0.22, so (2π²−0.1)x₁> 19.638·0.22>3.322. This gives the same lower bound 790 x₂+0.1τ x₁ for all t, with no missing regime. Taking infimum over u proves (1) at m=1.

## Scaling and perimeter

For arbitrary area m, scaling by √m gives Λτ(a,b)=m^{-2}Λ_{mτ}(a/√m,b/√m), exact from each differential form. The ratio r is unchanged, x₂=(r²+r^{-2})/2−1 and x₁=(r+r^{-1})/2−1, so (1) follows. At fixed perimeter, nonsquare m strictly less than maximum square area. Its equal-area square is improved by increasing side length to perimeter-constrained square: for each fixed normalized unit-square test function both coefficients l^{-4} and τ l^{-2} are nonincreasing as l increases, and strict inequality of first eigenvalues follows from the uniform positive lower clamped form. Hence minimal at square with strict equality only there.

Negative τ (compression), higher-dimensional boxes, nonrectangular domains, variable or anisotropic coefficients, other boundary conditions, and higher-index shape minimization are excluded. No analogue for sign-changing ground state global geometry or actual physical devices inferred.