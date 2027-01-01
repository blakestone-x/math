# Exact worst-case root convergence of restarted Anderson(1) for every normal linear map

Blake Stone — January 1, 2027

## Abstract

Krzysik, De Sterck and Smith (2025) find a sharp two-eigenmode lower bound for the worst-case root-convergence factor of restarted Anderson acceleration with memory one, and conjecturally identify it as the exact factor for symmetric linear maps. The Euclidean one-cycle norm conjecture that would imply their equality is false (He, 2025). We prove the actual asymptotic equality by a different, elementary norm: weighting each residual by the inverse fixed-point matrix converts the nonlinear two-step residual into exactly the usual one-dimensional minimal-residual problem. For every real normal fixed-point matrix, and every complex normal matrix with complex Anderson coefficients, the worst-case factor is the square root of a one-variable weighted spectral Chebyshev minimum. It is attained by an initial residual on at most two real spectral blocks or three complex eigenvalues. This gives a global sharp convergence bound for every initial residual, not only those converging to a periodic direction. It also identifies exactly when acceleration fails to strictly improve the underlying normal fixed-point iteration. A companion paper characterizes all three- and four-eigenspace nonlinear fixed directions of the four-step map, the separate question left open by He.

## 1. Problem and theorem

Let \(M\) be a square matrix over \(\mathbb F=\mathbb R\) or \(\mathbb C\), let \(A=I-M\) be invertible, and consider the affine fixed-point problem \(x=Mx+b\), equivalently \(Ax=b\). Use \(\mathbb F\)-valued Anderson coefficients. For the ordinary restarted AA(1) with restart after each two steps, if \(v\) denotes a residual at an even step, the next residuals are
\[
 r_{2k+1}=M r_{2k},\qquad
 r_{2k+2}=F(r_{2k}),\qquad
 F(v)=M(I-\alpha(v)A)v,                                     \tag{1}
\]
where \(\alpha(v)=\arg\min_{a\in\mathbb F}\|(I-aA)v\|_2\) for \(v\ne0\). Once a residual is zero the method terminates, and we continue it by zero for purposes of rates. Formula (1) is exactly [KDS], equations (7)–(9), for real coefficients. For complex coefficients the same derivation from the complex least-squares problem gives (1). Explicitly, when \(w=Av\ne0\), the minimizer is \(w^*v/\|w\|^2\) in the complex case and \(w^{\mathsf T}v/\|w\|^2\) in the real case. No rank-deficient least-squares issue occurs away from an exact solution, since \(A\) is invertible.

For all finite-dimensional matrices and residuals define the root factor
\[
 \varrho(v)=\limsup_{k\to\infty}\|r_k\|_2^{1/k},\qquad r_0=v.
                                                               \tag{2}
\]
When it is less than one this is the usual root-linear convergence factor; the formula also applies to nonconvergent iterations as a growth factor. When \(A\) is invertible the residual and error root factors agree by norm equivalence.

For normal \(M\), let \(t_i\) be the distinct eigenvalues of \(A\) such that \(t_i\ne1\), or equivalently \(m_i=1-t_i\ne0\). They are all nonzero because \(A\) is nonsingular. In the real case include both members of each nonreal conjugate pair, or just one as a real spectral block (the scalar minimax terms below are identical for a real parameter). Define
\[
 c_i=|t_i(1-t_i)|,\qquad z_i=1/t_i,\qquad
 R_*=\min_{a\in\mathbb F}\ \max_i c_i|a-z_i|.                \tag{3}
\]
If there are no such modes, set \(R_*=0\). If \(M\) is real, \(a\) ranges over the real line even when eigenvalues are complex; if \(M\) is complex we mean complex Anderson coefficients and \(a\) ranges over the complex plane.

**Theorem 1.** For every normal \(M\) as above the exact worst-case root factor of (1) is
\[
                         \sup_{v\ne0}\varrho(v)=\sqrt{R_*}. \tag{4}
\]
The supremum is attained. Every initial residual with nontrivial active components is subject, after at most the first two-step cycle, to the uniform sharp one-cycle estimate in the fixed norm \(\|M_E^{-1}v\|_2\) defined in §2. The formula remains valid for singular \(M\) (while \(A\) is invertible), residuals with zero modes, and exact finite termination. If \(R_*>0\), a worst initial residual can be chosen with fixed Anderson parameter along the entire iteration, on at most two real spectral blocks in the real case or at most three distinct complex modes in the complex case.

The symmetric real formula is especially explicit. For the set of active distinct real \(t_i\), write \(c_i=|t_i(1-t_i)|>0\), \(z_i=1/t_i\). If this set has at least two members,
\[
 R_*=\max_{i\ne j}\frac{c_ic_j |z_i-z_j|}{c_i+c_j}
 =\max_{i\ne j}
  \frac{|(1-t_i)(1-t_j)(t_i-t_j)|}
       {|t_i(1-t_i)|+|t_j(1-t_j)|}.                         \tag{5}
\]
If there is at most one active real mode, \(R_*=0\). Equations (4)–(5) give equality in [KDS], Theorem 9, equation (25), for all dimensions, without its false Euclidean norm conjecture. They also recover the exact pairwise expression in [H], Theorem 19, equation (37), at the appropriate fourth-root scaling for four original iterations.

**Theorem 2 (exact improvement criterion).** Let \(0<r=\rho(M)<1\) for a normal \(M\) and let
\(\mathcal P=\{m\in\sigma(M): |m|=r\}\) be the peripheral eigenvalues. Then the worst-case rAA(1) factor is at most \(r\), and equality (no strict worst-case acceleration) holds precisely when
\[
 \begin{cases}
  r^2\in\operatorname{conv}\{\Re m:m\in\mathcal P\},
          &\mathbb F=\mathbb R,\\
  r^2\in\operatorname{conv}_{\mathbb R^2}\mathcal P,
          &\mathbb F=\mathbb C.
 \end{cases}                                                \tag{6}
\]
In the real case the peripheral set is conjugation invariant, so these two geometric criteria agree for that set. In particular for a real symmetric strict contraction with \(r>0\), the worst-case factor equals \(r\) exactly when both \(r\) and \(-r\) occur in the spectrum. The fixed-point map's spectral radius is the ordinary linear iteration's exact worst-case root factor.

We state (4) for the memory-one restarted algorithm, not ordinary non-restarted sliding-window AA. The latter has a different residual history and the present proof does not apply directly.

## 2. The sharp weighted-norm idea

The one-cycle step in (1) commutes with \(M\) as a scalar polynomial. First suppose \(M\) is invertible, without requiring normality. Define the fixed norm
\[
                         \|v\|_*=\|M^{-1}v\|_2.
\]
Then immediately
\[
 \begin{split}
 \|F(v)\|_*
   &=\|(I-\alpha(v)A)v\|_2\\
   &=\min_{a\in\mathbb F}\|(I-aA)v\|_2\\
   &\le \|(I-aA)M\|_2\,\|v\|_*
        \quad\text{for every fixed }a .
 \end{split}                                               \tag{7}
\]
This is the crucial distinction from the usual Euclidean norm comparison. The minimizing coefficient minimizes the residual *before* the last multiplication by \(M\); applying \(M^{-1}\) in the output norm is exactly what restores the minimization. In particular for every invertible (possibly nonnormal) \(M\) with nonsingular \(A\), it gives a rigorous upper bound
\[
 \varrho(v)\le
 \left(\inf_{a\in\mathbb F}\|M(I-aA)\|_2\right)^{1/2}.
                                                               \tag{8}
\]
We do not assert equality for nonnormal \(M\).

Now suppose \(M\) is normal and possibly singular. Let \(E=(\ker M)^\perp\), over the same real or complex field, and let \(M_E\) denote the restriction to \(E\). Normality gives a reducing orthogonal decomposition, \(M_E\) is invertible on \(E\), and \(A\) preserves \(E\). Every residual after one ordinary step belongs to \(E\); in particular \(F(v)\in E\) and \(F|_E\) never leaves it. If \(E=\{0\}\), \(M=0\) and one ordinary step solves the system. Otherwise apply (7) to \(M_E,A_E\) and norm \(\|v\|_*=\|M_E^{-1}v\|_2\) on \(E\). For real normal matrices the complex spectral theorem still gives the operator norm of a real polynomial in the matrix as the maximum absolute value on its complex eigenvalues. Thus (7) yields (3) and
\[
                        \|F(v)\|_*\le R_*\|v\|_*
                              \quad(v\in E).               \tag{9}
\]
Because \(c_i>0\), the minimum in (3) is attained (the finite maximum is continuous and tends to infinity as \(|a|\to\infty\) when the active set is nonempty). If \(R_*=0\), (9) says that \(F(v)=0\) on \(E\) and every initial residual vanishes after at most two two-step cycles. Thus (4) holds in this case.

For \(R_*>0\), if the first even residual \(r_2\) is nonzero, (9) gives \(\|r_{2k}\|_*\le R_*^{k-1}\|r_2\|_*\) for every \(k\ge1\). If \(r_2=0\) the rate is zero. The intervening odd residuals are \(M r_{2k}\) by (1), bounded by a fixed matrix norm times the even residual. Equivalence of the norms on \(E\), and taking original-iteration \(2k\)-th or \((2k+1)\)-st roots, gives \(\varrho(v)\le\sqrt{R_*}\) for every initial residual. No assumption that residual directions converge or become periodic is used.

This argument also applies separately on the reducing subspace of every fixed initial spectral support (after deleting zero modes), giving the same upper bound with the minimax restricted to that support. It is not necessary to assume that every initial vector has a component in globally dominant modes.

## 3. Exact attainment for normal matrices

It remains to prove the matching lower bound and the claimed small supports. Work on the nonempty active spectrum and suppose \(R_*>0\). For convenience square the minimax functions:
\[
 f_i(a)=c_i^2|a-z_i|^2,\qquad
 \mathcal I(a_*)=\{i:f_i(a_*)=R_*^2\},
\]
where \(a_*\) is a minimizer. Regard the scalar parameter space as \(\mathbb R^d\) with \(d=1\) for real coefficients, \(d=2\) for complex coefficients. For real coefficients the gradient of \(f_i\) is
\(2c_i^2(a-\Re z_i)\); its imaginary part in \(z_i\) merely gives a constant inside the square. For complex coefficients the Euclidean gradient in the complex plane is \(2c_i^2(a-z_i)\), under the usual complex identification of \(\mathbb R^2\).

The convexity optimality condition for a maximum of finitely many differentiable convex functions is
\[
 0\in\operatorname{conv}\{\nabla f_i(a_*):i\in\mathcal I(a_*)\}. \tag{10}
\]
One can see necessity directly: if zero were outside this convex hull, strict separation would give a common direction of strict decrease for all active functions, while the others have a finite gap and remain below the current maximum for a sufficiently small displacement. This contradicts the minimum. Sufficiency follows by taking a convex combination of their supporting hyperplanes. By Carathéodory's theorem choose nonnegative weights \(\theta_i\) summing to one, supported on at most \(d+1\) active indices, giving this zero gradient. Only their positive-weight support is needed.

In the complex case select unit eigenvectors of \(A\) at these indices and choose an initial residual \(v\) with squared spectral component norms
\[
                  w_i=\theta_i |1-t_i|^2.                 \tag{11}
\]
Normality gives orthogonality of the selected eigenvectors. In the real case choose the mutually orthogonal real spectral blocks (one-dimensional for real eigenvalues; a two-dimensional rotation-scaling block for a chosen nonreal conjugate pair). If both conjugate indices were listed in (10), combine their identical gradient weights into one \(\theta_i\), reducing the number of blocks. Choose any real vector in each selected block with squared norm (11). For a normal real block of a nonreal eigenvalue \(t_i\), the scalar action \(A_i\) is the usual two-dimensional representation of multiplication by \(t_i\) or its conjugate; in particular \(\|A_i v_i\|^2=|t_i|^2 w_i\) and \(\langle A_i v_i,v_i\rangle=\Re(t_i)w_i\). These identities follow by choosing the real orthonormal block basis of a real normal matrix. Arbitrary eigenspace multiplicity does not change them.

For the chosen residual the minimizing coefficient in (1) is
\[
 \alpha(v)=
 \begin{cases}
 \dfrac{\sum_i |t_i|^2w_i\,\Re z_i}{\sum_i |t_i|^2w_i},
             &\mathbb F=\mathbb R,\\[6pt]
 \dfrac{\sum_i |t_i|^2w_i\,z_i}{\sum_i |t_i|^2w_i},
             &\mathbb F=\mathbb C .
 \end{cases}
\]
Using (11), \(|t_i|^2w_i=\theta_i c_i^2\), and the zero-gradient identity (10), this is exactly \(a_*\). At each selected mode the multiplier \(m_i(1-a_*t_i)\) has modulus \(R_*\). Hence \(F(v)\) has precisely the same modal squared weights multiplied by \(R_*^2\). Its minimizing coefficient remains \(a_*\), and induction gives \(\|r_{2k}\|_2=R_*^k\|v\|_2\). In particular \(\varrho(v)\ge\sqrt{R_*}\) by the even subsequence, and the upper bound in §2 gives equality. The odd subsequence has the same root value since \(M\) is invertible on this chosen support; it is enough, in any case, to use the even subsequence. This proves Theorem 1 including exact attainment, and the stated support bounds. For complex modes the residual may rotate; no projective-cycle hypothesis is needed.

An explicit check in the real-skew-symmetric case illustrates consistency with [KDS]'s separate exact result: each conjugate block has \(m_i=\pm i\mu\), \(t_i=1\mp i\mu\), \(c_i=\mu\sqrt{1+\mu^2}\), and \(\Re(1/t_i)=1/(1+\mu^2)\). The single-block minimal value is \(\mu^2/\sqrt{1+\mu^2}\), attained at this real reciprocal part. Taking \(\mu_0=\max|\mu|\) and \(a_*=1/(1+\mu_0^2)\), the squared block objective for \(\mu\) is
\[
 \mu^2[(1-a_*)^2+a_*^2\mu^2],
\]
increasing in \(\mu^2\); hence its maximum occurs at \(\mu_0\), and simultaneously attains that single-block lower bound. Thus the worst original-step rate is \(\mu_0/(1+\mu_0^2)^{1/4}\), the previously known skew-symmetric factor. The general minimax theorem is not a new claim for that special case.

## 4. The symmetric formula and the exact old conjectural equality

For real symmetric \(M\) all \(z_i\) are real. The inequalities \(c_i|a-z_i|\le R\) are closed intervals \([z_i-R/c_i,z_i+R/c_i]\). They have a common intersection exactly when every pair intersects, since on a line the maximum of left endpoints must not exceed the minimum of right endpoints. Pairwise intersection is equivalent to
\[
 |z_i-z_j|\le R(1/c_i+1/c_j).
\]
Taking the smallest feasible \(R\) proves (5). The minimizing point for a maximizing pair is
\[
 a_*=\frac{c_i z_i+c_j z_j}{c_i+c_j}
\]
if \(z_i<z_j\), since the two opposite endpoint intervals just touch there (the formula holds regardless of order). By pairwise feasibility at \(R_*\), all other intervals contain this touching point. For the chosen pair the root rate (4) is attainable by the explicit primitive two-mode construction in §3. More directly one may choose positive squared weights \(w_i,w_j\) so that their \(t_i^2w_i,t_j^2w_j\)-weighted mean of \(z_i,z_j\) equals this \(a_*\). Both multipliers have magnitude \(R_*\), so \(F^2(v)=R_*^2v\) and the iteration sustains exactly the claimed root rate.

In terms of \(m_i=1-t_i\), (5) becomes
\[
 R_*=\max_{i\ne j}\frac{|m_i m_j(m_j-m_i)|}
                         {|m_i(m_i-1)|+|m_j(m_j-1)|}.
\]
Including a single zero \(m_i\) in a pair contributes zero and changes no maximum; a pair of two identical zero modes can simply be omitted, or assigned value zero by continuity of the expression. Distinct active \(m_i\)'s have nonzero denominators. This gives equality in the source [KDS]'s Theorem 9 (25) with the intended nonnegative root of its pair expression. Its numerical discussion explicitly says that equality should hold for all dimensions; the authors attempted to derive it from Conjecture 10 (27), the stronger claim \(\max_v\|F^2(v)\|_2/\|v\|_2=\max \lambda_{ij}\). He [H], Example 2.1, disproves that Euclidean-norm identity by explicit symmetric examples. The present weighted argument (7)–(9) proves the actual asymptotic equality without that false identity. In fact \(\|F^2(v)\|_*/\|v\|_*\le R_*^2\) on \(E\), exactly attained by the worst pair. There is no contradiction with [H]'s Euclidean counterexamples, since the norms are different.

The same proof shows that every nonzero four-step nonlinear eigenvalue for symmetric \(A\) is at most \(R_*^2\) in modulus, regardless of spectral support; indeed apply (9) twice to its eigenvector. An exact classification and strict positive three/four-mode examples are given separately in the companion.

## 5. Exact strict acceleration criterion

For normal \(M\), substituting \(a=1\) in (3) gives \(I-aA=M\), so \(R_*\le\|M^2\|_2=\rho(M)^2=r^2\). Thus (4) gives worst-case root factor at most \(r\). For \(0<r<1\), equality holds if and only if \(a=1\) is a minimizer of the squared minimax: the objective there equals \(r^4\), and minimizing it gives \(R_*^2\). At \(a=1\) the active functions are exactly those associated with \(|m_i|=r\), since \(f_i(1)=|m_i|^4\). Their gradients in the complex plane are
\[
 \nabla f_i(1)=2|m_i|^2|1-m_i|^2
              \left(1-\frac1{1-m_i}\right)
             =2r^2(r^2-m_i).
\]
In the real parameter case take the real parts of these gradients, giving \(2r^2(r^2-\Re m_i)\). Condition (10) at \(a=1\) is therefore precisely (6). If it fails, some parameter gives a strictly smaller objective and hence a strict acceleration factor. If it holds, \(a=1\) is optimal and (4) shows exact non-improvement for some initial residuals. For a real spectrum with peripheral entries in \(\{r,-r\}\), the number \(r^2\) lies strictly between \(-r\) and \(r\) because \(0<r<1\); its membership in their available convex hull is exactly the presence of both signs. In the real normal case the peripheral set is closed under conjugation, so any convex combination of real parts can be realized as the real-axis combination of conjugate pair averages. This proves the equivalence of the real and planar criteria for a real normal spectrum.

For example a real rotation-scaling \(M=r R(\theta)\), \(0<r<1\), has a single real normal block. Directly minimizing its one quadratic gives
\[
 R_*=\frac{r^2|\sin\theta|}{|1-r e^{i\theta}|},
 \qquad \varrho^{\rm worst}
      =r\sqrt{\frac{|\sin\theta|}{|1-r e^{i\theta}|}}
\]
for real Anderson coefficients. The factor is exactly \(r\) iff \(\cos\theta=r\) (when the threshold relation \(\Re m=r^2\) holds); otherwise it is strictly smaller. For \(\theta=0,\pi\) the real eigenvalue is scalar and the factor is zero, consistent with exact one-dimensional termination. With complex coefficients and a single complex scalar eigenvalue the minimax is zero, as expected; for a conjugate-pair matrix both distinct modes must be considered. This example distinguishes the coefficient-field conventions.

## 6. Computational interpretation and precise scope

The finite minimax (3) is particularly simple. In the real case an admissible \(R\) must exceed each single-mode minimum \(c_i|\Im z_i|\), and then imposes the intervals
\[
 \left[\Re z_i-\sqrt{R^2/c_i^2-(\Im z_i)^2},\
       \Re z_i+\sqrt{R^2/c_i^2-(\Im z_i)^2}\right].
\]
Test their common intersection by comparing the maximum left endpoint and minimum right endpoint. This gives a direct scalar computation of the exact rate for arbitrary real normal \(M\), including mixtures of real and complex spectral blocks. In the complex coefficient problem the conditions are discs centered at \(z_i\) of radii \(R/c_i\); the minimal feasible radius is a weighted enclosing-circle problem. Equation (10) gives exact active sets, with at most three positive support weights. These tests operate only on the spectral data, not on unknown residual trajectories.

All conclusions are deterministic finite-dimensional theorems. No normal-matrix asymptotic distribution or numerical simulation is needed. We explicitly distinguish our exact asymptotic worst-case root result from the false same-norm one-cycle bound, and from the unresolved separate question of convergence of projective residual directions to nonlinear eigenvectors. We do not assert that the residual direction of every initial vector converges or that no other periodic orbit exists. We also do not claim extension to memory beyond one, arbitrary nonnormal maps (except the upper bound (8)), or ordinary sliding-window AA.

## References and priority

[KDS] Oliver A. Krzysik, Hans De Sterck and Adam Smith, *Asymptotic convergence of restarted Anderson acceleration for certain normal linear systems*, SIAM Journal on Scientific Computing (2025), DOI 10.1137/24M1672262, https://epubs.siam.org/doi/10.1137/24M1672262 ; actual full preprint arXiv:2312.04776v4, https://arxiv.org/html/2312.04776v4 . Assumptions A1–A3; equations (7)–(9) give the residual map, Definition 1 gives the original-step root factor; Lemma 8 and Theorem 9, equation (25), prove the pairwise lower bound and exact two-dimensional result. The discussion immediately before Conjecture 10 explicitly anticipates the general exact equality, which would follow from its stronger equation (27). Their separate skew-symmetric case is credited.

[H] Yunhui He, *The worst-case root-convergence factor of GMRES(1)*, arXiv:2501.10248v1, https://arxiv.org/html/2501.10248 . Section 2.3, Theorem 19, equations (36)–(37), credits and develops the two-mode nonlinear eigenvalues; Example 2.1 disproves the stronger conjectured Euclidean one-cycle equality by actual symmetric examples and explicitly distinguishes it from the asymptotic rate. Theorem 21 and the paragraph following it ask the separate three/four-mode eigenproblem, addressed by the companion.

Current targeted searches for both original source IDs, author names and exact weighted-norm restarted AA convergence found the two original papers and distinct ordinary non-restarted convergence results, not the full general equality. Raw WRS 14,045-record and AIRR 5,021-record searches for these source IDs, Krzysik and restarted-Anderson exact terms gave no matches; own exact source and weighted AA searches zero. The direct new mathematical mechanism is (7) in the inverse fixed-point-map norm and its exact supporting active-set attainment for arbitrary normal spectra. Existing pairwise and skew-symmetric results are explicitly credited. No first claim is made for the minimax or convex optimality principles themselves.
