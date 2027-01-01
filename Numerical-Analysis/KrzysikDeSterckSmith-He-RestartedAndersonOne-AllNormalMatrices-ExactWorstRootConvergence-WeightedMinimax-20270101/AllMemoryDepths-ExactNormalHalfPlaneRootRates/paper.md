# Exact worst root convergence of restarted Anderson acceleration at every memory depth for normal half-plane systems

Blake Stone — January 1, 2027

## Abstract

For the linear fixed-point map \(x\mapsto Mx+b\), write \(A=I-M\). We determine the worst-case root convergence factor for Anderson acceleration of arbitrary memory \(m\), with the memory completely flushed every \(m+1\) iterations (the restarted scheme of Both–Kumar–Nordbotten–Radu). Assume that \(M\) is normal, that \(A\) is nonsingular, and that the spectrum of \(A\) is contained in an open half-plane bounded by a line through zero (for real coefficients a strict sign of the real parts suffices). This includes every normal strictly contractive fixed-point iteration. The exact factor, measured per original fixed-point evaluation, is
\[
 \left(\min_{\deg p\le m,\,p(0)=1}\max_{\lambda\in\sigma(M),\,\lambda\ne0}
          |\lambda p(1-\lambda)|\right)^{1/(m+1)}.
\]
All coefficients are over the field of the algorithm. The minimum is attained, a maximizing initial residual is constructed from positive weights on at most \(m+1\) real spectral blocks or \(2m+1\) complex spectral modes, and the bound holds for every orbit. We give a necessary and sufficient finite moment condition for strict acceleration over the underlying fixed-point rate, particularly strong for real symmetric matrices at every depth \(m\ge2\). This is a genuinely asymptotic all-orbit theorem; standard equivalence to GMRES in the absence of stagnation and classical ideal GMRES minimax theory are credited ingredients, not new claims. It does not concern sliding-window AA without resets.

## 1. Algorithm and prior scope

Work over \(\mathbb F=\mathbb R\) or \(\mathbb C\). Let \(A=I-M\) be nonsingular and let \(r=b-Ax\), so \(r(x+\Delta)=r(x)-A\Delta\) and \(r(Mx+b)=Mr(x)\).

A cycle of full-memory restarted AA starts at \(x_0\), sets \(x_1=Mx_0+b\), and for \(j=1,\dots,m\) forms
\[
 y_j=\sum_{i=0}^j\alpha_i x_i,\qquad
 \sum_{i=0}^j\alpha_i=1,\qquad
 \left\|\sum_{i=0}^j\alpha_i r_i\right\|_2
 =\min_{\sum\alpha_i=1}\left\|\sum_{i=0}^j\alpha_i r_i\right\|_2 ,
 \quad x_{j+1}=My_j+b.                                      \tag{1}
\]
The endpoint \(x_{m+1}\) starts the next cycle. Put \(y_0=x_0\). Even when minimizing coefficient vectors are not unique the minimizing residual, and hence \(y_j\), is unique, because this is orthogonal projection onto an affine space and \(A\) is invertible. The algorithm is undamped.

This is the restart rule in Both–Kumar–Nordbotten–Radu [BKNR], actual printed p.14, §7.1, changing the depth modulo \(m+1\) and completely flushing memory. For \(m=1\) it is exactly the scheme analyzed by Krzysik–De Sterck–Smith [KDS], equations (7)–(9). The companion [P] solves their worst-root problem for every normal \(M\), including indefinite cases with depth one. Classical full-memory AA versus GMRES, including the possible stagnation obstruction, is characterized by Potra–Engler [PE]. In particular we do not claim a new AA/GMRES equivalence. We include an elementary proof of precisely the nonstagnation case needed here. Classical worst-case versus ideal GMRES for normal matrices is discussed by Liesen–Tichy [LT]; our weighted polynomial and its repeated-cycle invariant extremal residual differ from ordinary GMRES. The asymptotic rate below keeps the extra post-minimization multiplication by \(M\), which cannot simply be dropped.

For a given initial \(r_0\), define
\[
 \rho(r_0)=\limsup_{k\to\infty}\|r_k\|_2^{1/k},\qquad
 \rho_{\rm wc}(M,m)=\sup_{r_0\ne0}\rho(r_0).                  \tag{2}
\]
Multiplication by any fixed positive constant inside the root does not change this rate, and residuals that vanish thereafter have rate zero.

## 2. No stagnation before convergence and the exact cycle map

For complex coefficients suppose some phase \(\zeta\in\mathbb C\), \(|\zeta|=1\), satisfies
\[
     \Re\langle v,\zeta A v\rangle>0\quad(v\ne0).              \tag{3}
\]
For real coefficients assume \(\zeta=1\) or \(-1\) with the same strict inequality. The inner product here is conjugate-linear in its first argument. For normal \(A\), this holds exactly when its eigenvalues lie in the stated open half-plane in the complex case, and when the real parts all have one strict sign in the real case. In particular \(\rho(M)<1\) and normality imply (3), with \(\zeta=1\). Some results in this section apply even without normality.

Let \(\mathcal K_j=\mathrm{span}_{\mathbb F}\{r_0,Ar_0,\dots,A^{j-1}r_0\}\), with \(\mathcal K_0=\{0\}\). GMRES at rank \(j\) chooses \(z_j\in x_0+\mathcal K_j\) to minimize the residual. Call its residual \(s_j=r(z_j)\). The unique minimizer satisfies \(s_j\perp A\mathcal K_j\); also \(s_j\in\mathcal K_{j+1}\). If the residual at the next step were the same nonzero vector, then \(s_j\perp A\mathcal K_{j+1}\), so \(s_j\perp As_j\), contradicting (3). Thus the GMRES residual norm strictly decreases at every step before convergence. In particular no \(s_j\ne0\) can belong to \(\mathcal K_j\), because that would also contradict its own orthogonality condition.

We show by induction that before convergence
\[
  \mathrm{aff}\{x_0,\ldots,x_j\}=x_0+\mathcal K_j,\quad
  y_j=z_j,\quad r_{j+1}=Ms_j.                               \tag{4}
\]
The affine span at \(j=0\) is immediate. Equality of affine spaces implies \(y_j=z_j\). Since \(Mx+b=x+r(x)\),
\[
 x_{j+1}=z_j+s_j,\qquad x_{j+1}-x_0=(z_j-x_0)+s_j.
\]
If \(s_j\ne0\), the second summand lies outside \(\mathcal K_j\) but in \(\mathcal K_{j+1}\). Thus adjoining \(x_{j+1}\) expands the affine span to \(x_0+\mathcal K_{j+1}\), proving the induction. If \(s_j=0\), (1) gives the exact solution and all remaining residuals zero (the zero residual is among the feasible affine combinations). This also covers convergence before the memory depth and Krylov dimensions smaller than \(m\).

Writing \(\mathcal P_m=\{p\in\mathbb F[z]:\deg p\le m,\ p(0)=1\}\), the exact complete-cycle map is therefore
\[
 F_m(v)=M p_v(A)v,\qquad
   p_v\in\arg\min_{p\in\mathcal P_m}\|p(A)v\|_2.              \tag{5}
\]
The formula remains valid if the minimizing polynomial is not unique, as its residual vector is unique. This algorithm uses \(m+1\) fixed-point evaluations per full cycle, not one. At every intermediate step \(x_{j+1}\) one has
\(\|r_{j+1}\|_2\le\|M\|_2\|r_0\|_2\), since \(x_0\) is a feasible choice in (1).

## 3. Exact weighted minimax rate

Let \(M\) be normal as well as satisfying (3) for \(A=I-M\). Set \(E=(\ker M)^\perp\), a reducing subspace for both \(M,A\). Write the distinct eligible eigenvalues of \(M\) as \(\lambda_i\ne0\) and \(t_i=1-\lambda_i\ne0\). For real normal matrices group a nonreal pair into a real invariant block; then the two values \(|p(t)|\) agree for real coefficients and the squared norm of the block is its spectral weight. All eligible modes are counted once in the complex case, and one per block in the real case. Put
\[
 R_m=\min_{p\in\mathcal P_m}\max_i|\lambda_i p(t_i)|.         \tag{6}
\]
For an empty set put \(R_m=0\). Existence of a minimizer follows by taking the affine image of coefficients under evaluation at the finite set of eligible \(t_i\): the image is a closed affine subspace of a finite-dimensional space (over the real field if coefficients are real). The maximum weighted modulus is a norm on the evaluation space; its sublevel sets are compact. Thus a minimum is attained. All subsequent minima use the same field as (1).

**Theorem 1.** Under these hypotheses,
\[
                 \rho_{\rm wc}(M,m)=R_m^{1/(m+1)}.          \tag{7}
\]
If \(R_m=0\), every initial residual is zero by at most two complete cycles. If \(R_m>0\), equality in (7) is attained by an explicit real or complex initial residual on at most \(m+1\) real blocks or \(2m+1\) complex eigenmodes. On this residual each complete cycle has the same modal magnitudes \(R_m\). The statement holds for \(m=0\) as well (Picard iteration).

*Proof.* The first complete cycle puts the residual in \(E\) by (5). On \(E\) define the fixed equivalent norm \(\|v\|_*=\|M_E^{-1}v\|_2\). Then
\[
 \begin{aligned}
 \|F_m(v)\|_* &=\min_{p\in\mathcal P_m}\|p(A)v\|_2 \\
 &\le \|p_*(A)M_E\|_2\|v\|_*=R_m\|v\|_* ,                 \tag{8}
 \end{aligned}
\]
using normality, commutativity, and a minimizer \(p_*\) of (6). This proves the upper rate for complete-cycle endpoints, and the uniform intermediate-step bound following (5) proves it for the original iteration sequence. If \(R_m=0\), (8) gives termination on \(E\).

For the lower bound, represent a polynomial by \(p_c(z)=1+\sum_{j=1}^m c_j z^j\), with \(c\) in a real coordinate space of dimension \(D=m\) for real coefficients or \(D=2m\) for complex coefficients. Define the differentiable convex functions
\[
     g_i(c)=|\lambda_i|^2|p_c(t_i)|^2.
\]
At any minimizing \(c_*\) for their pointwise maximum, zero lies in the convex hull of the gradients of the active functions. Indeed otherwise a common strict descent direction for these finitely many gradients would strictly decrease the maximum. By Carathéodory choose active weights \(\theta_i>0\) summing to one, on at most \(D+1\) active modes, with \(\sum_i\theta_i\nabla g_i(c_*)=0\). Put
\[
     w_i=\theta_i|\lambda_i|^2
\]
on this support, and take \(v\in E\) with block/eigencomponent norm squared \(w_i\), arbitrary fixed unit vector in each chosen component. Such real vectors exist in every grouped real normal block. Then
\[
 \sum_i w_i|p_c(t_i)|^2=\sum_i\theta_i g_i(c)
\]
is convex quadratic with zero gradient at \(c_*\), so \(p_*\) minimizes the GMRES residual for \(v\). The multiplier in block \(i\) of the next complete-cycle residual is \(\lambda_i p_*(t_i)\), of modulus \(R_m\) on every chosen active block. The new squared weights equal \(R_m^2 w_i\). Consequently precisely the same \(p_*\) remains a minimizer at each subsequent complete cycle by homogeneity (any other minimizer gives the same vector). The residual norm at cycle endpoints is exactly \(R_m^\ell\|v\|_2\), establishing the matching lower bound and (7). Since \(A\) is nonsingular, every chosen residual is attainable by an initial iterate \(x_0=A^{-1}(b-v)\). For \(m=0\) one chosen peripheral block suffices. \(\square\)

The role of \(M_E^{-1}\) in (8) is crucial: ordinary Euclidean one-cycle worst bounds do not automatically control the exact repeated-cycle rate. A related norm works for invertible nonnormal \(M\) under (3) to give the upper bound \(\min_{p\in\mathcal P_m}\|Mp(A)\|_2^{1/(m+1)}\), but we do not assert its equality or a pure spectral characterization in that case.

Note that \(R_m=0\) exactly when \(m\) is at least the number of distinct eligible complex eigenvalues (conjugate pairs counted twice for real polynomials); a nonzero polynomial with value one at zero can vanish at all these eigenvalues only with at least that degree, and the product gives a real polynomial for conjugation-stable sets. Zero modes are already eliminated by the post-multiplication. Thus finite termination is included in the exact formula.

## 4. Exact strict-acceleration test

Assume \(M\) normal, \(0<r=\rho(M)<1\). At \(p_0(z)=(1-z)^m\) the maximum in (6) is \(r^{m+1}\). Hence (7) implies \(\rho_{\rm wc}\le r\). Equality holds exactly if \(p_0\) is a minimizer of the convex problem. We next give a precise geometric criterion, valid also for complex spectra.

Let \(u_i=\lambda_i/r\) for the peripheral eigenvalues \(|\lambda_i|=r\), on the unit circle.

**Theorem 2.** In the complex case, no strict improvement occurs if and only if there is a probability measure \(\nu\) supported on the peripheral \(u_i\) such that
\[
            \int u^j\,d\nu(u)=r^j,\qquad j=1,\ldots,m.     \tag{9}
\]
In the real case exactly the same condition applies with \(\nu\) conjugation-symmetric on the full peripheral set (a real weight on a nonreal grouped block is shared equally between its two conjugates). Thus it is a finite convex-hull calculation in \(2m\) real coordinates, or in \(m\) real cosine moments after symmetrization.

*Proof.* At \(p_0\) only peripheral modes are active; for \(m=0\) the condition is vacuous. For \(m\ge1\), the convex stationary condition for \(g_i\) from Section 3 is necessary and sufficient. Writing the perturbation polynomial as \(\sum_{k=1}^m c_k z^k\), the complex gradient conditions read
\[
 \sum_i\theta_i|\lambda_i|^2\overline{\lambda_i}^{\,m}
                 (1-\lambda_i)^k=0,\qquad k=1,\ldots,m.    \tag{10}
\]
Both real and imaginary parts are needed because the coefficient directions include \(1\) and \(i\). For real coefficients only real parts are imposed; distributing grouped weights equally on conjugate pairs makes the full sums real, hence (10) again holds. Conversely such a symmetric measure induces grouped block weights.

On the peripheral circle, \(\overline{\lambda_i}^{\,m}=r^{2m}\lambda_i^{-m}\). Divide (10) by the common positive factor \(r^{2m+2}\); the resulting equations are
\[
       \sum_i\theta_i\lambda_i^{-m}(1-\lambda_i)^k=0.
\]
If \(a_j=\sum_i\theta_i\lambda_i^{-j}\) and \(a_0=1\), the equation at \(k=1\) says \(a_m=a_{m-1}\). Expanding the binomial at each successive \(k\), and using these previous equalities and \(\sum_{\ell=0}^k(-1)^\ell\binom{k}{\ell}=0\), inductively gives \(a_m=\cdots=a_{m-k}\). At \(k=m\) all \(a_j=1\). The converse follows by the same binomial expansion. Taking complex conjugates and using \(\lambda_i=r u_i\) gives (9). \(\square\)

For a real symmetric strictly contractive \(M\) with \(0<r<1\), peripheral \(u_i\) equal \(1\) or \(-1\). If \(m\ge2\), \(\int u^2\,d\nu=1\ne r^2\), so improvement is always strict. For \(m=1\) the condition is precisely the real moment \(r\in\mathrm{conv}\{u_i\}\) on the peripheral set, recovering the depth-one obstruction in [P]. In particular a symmetric map with both \(+r\) and \(-r\) at its perimeter may have no worst-case improvement at depth one, while depth two always improves it (and terminates if these are the only eligible eigenvalues).

More generally, if the number of distinct nonzero peripheral eigenvalues is at most \(m\), strict improvement is automatic, even if there are many smaller interior eigenvalues. Indeed if there were equality in (9), any polynomial \(f\) in \(u\) of degree at most \(m\) would satisfy \(\int f(u)\,d\nu=f(r)\). Apply this to the product of \(u-u_i\) over all peripheral eigenvalues. Its integral is zero but its value at \(r\in(0,1)\) is nonzero. This proof also covers real coefficients since the full set is conjugation-stable.

The moment condition is not vacuous for larger spectra. For \(N>2m\) equally spaced unit roots \(\omega_j=e^{2\pi i j/N}\), choose
\[
    \theta_j=N^{-1}\left(1+2\sum_{k=1}^m r^k\cos(2\pi k j/N)\right).
\]
For \(0<r<1/3\), these are strictly positive because \(2\sum_{k=1}^m r^k<1\), and the weights sum to one by the roots-of-unity sums. Orthogonality gives \(\sum_j\theta_j\omega_j^\ell=r^\ell\) for \(1\le\ell\le m\) (the frequencies \(\ell\pm k\) cannot be multiples of \(N\) except \(\ell=k\)). Thus \(M\) equal to \(r\) times a cyclic permutation matrix of order \(N\) has no worst-case strict improvement at memory depth \(m\), despite being a normal strict contraction. This supplies exact real counterexamples to any blanket claim that larger but fixed memory always accelerates every normal contraction.

## 5. Scope and references

This resolves the arbitrary-depth strict-contraction case of the all-orbit worst root problem in the precise flush-at-restart full-memory scheme. The open half-plane condition is used for actual AA/GMRES equivalence in (4), not merely for spectral approximation. Without it, GMRES can stagnate before degree \(m\) and actual full-memory AA may no longer be represented by (5). We do not extend (7) to such general indefinite systems for \(m>1\); the depth-one case in [P] does not require the half-plane condition. We make no claim about ordinary sliding AA(\(m\)), nonlinear maps, or arbitrary finite-precision behavior. No asymptotic assumption on projective residual directions is required.

[BKNR] J. W. Both, K. Kumar, J. M. Nordbotten and F. A. Radu, *Anderson accelerated fixed-stress splitting schemes for consolidation of unsaturated porous media*, arXiv:1805.04211, https://arxiv.org/pdf/1805.04211 . Actual printed p.14 (§7.1) defines changing memory depth modulo \(m+1\) and flushing memory; the paper studies a special linear case at depth one.

[PE] F. Potra and H. Engler, *A characterization of the behavior of the Anderson acceleration on linear problems*, Linear Algebra Appl. 438 (2013), 1002–1011, arXiv:1102.0796, https://arxiv.org/abs/1102.0796 . Exact equivalence before stagnation and the obstruction from stagnation are established prior.

[LT] J. Liesen and P. Tichý, *The worst-case GMRES for normal matrices*, BIT Numerical Mathematics 44 (2004), 79–98. Author PDF https://page.math.tu-berlin.de/~liesen/Publicat/LieTic04.pdf . Classical ideal GMRES minimax versus worst-case residual norm and spectral weighting antecedents. Our weighted post-\(M\) objective and attainment for the repeated actual AA cycles are the scope here.

[KDS] O. A. Krzysik, H. De Sterck and A. Smith, *Asymptotic convergence of restarted Anderson acceleration for certain normal linear systems*, SIAM J. Sci. Comput. (2025), https://doi.org/10.1137/24M1672262 ; arXiv:2312.04776v4 https://arxiv.org/html/2312.04776v4 . Depth-one restarted analysis and exact root problem.

[P] Blake Stone, *Exact worst-case root convergence of restarted Anderson(1) for every normal linear map*, January 1, 2027. Immutable source: https://github.com/blakestone-x/math/blob/6a6bd753d87c5162ca1041d900f0963f37780e8e/Numerical-Analysis/KrzysikDeSterckSmith-He-RestartedAndersonOne-AllNormalMatrices-ExactWorstRootConvergence-WeightedMinimax-20270101/paper.md . The weighted endpoint norm at depth one is the previous result; here we derive actual full-memory equivalence throughout longer cycles in the half-plane case and its exact polynomial criterion and all-depth moment obstruction.

Scoped prior check: direct current searches for arbitrary-depth restarted Anderson worst-root normal minimax found the original depth-one papers, standard equivalence before stagnation and ordinary GMRES, but no matching weighted post-multiplication formula and invariant attainment for the restarted Anderson dynamics. Raw WRS (14,045) and AIRR (5,021) each returned zero exact IDs 1805.04211, 1102.0796, 2312.04776 and relevant restarted-AA/worst-case GMRES terms. This is a scoped comparison, not a universal first claim about AA or Krylov methods.
