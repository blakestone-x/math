# Corrected deterministic heat observability: exact coupled minimax saddle, unique worst state and exponential value convergence

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: ae614c496cc1d46e568c30b7cc487251772884b206b04300dbacdb833b886373.

Companion to the counterexample and corrected large-time variational limit for Mazari-Fouquer–Privat–Trélat, arXiv:2402.03980v1, published Ann. Inst. H. Poincaré C 43 (2026), 345–370, DOI10.4171/AIHPC/152, https://ems.press/content/serial-article-files/52315. That earlier manuscript disproves both assertions of Theorem 1, Eq.9 and 10, with actual Dirichlet heat on (0,π), and proves the correct relaxed infinite-horizon limit in the positive selfadjoint simple-ground case. The present companion develops that replacement rather than weakening the source to randomized observability. No separate named-result count, priority guarantee, accepted erratum or engineering claim.

Direct primary source and exact normalization verified. Eq.3 divides observed time integral by final-state norm, Eq.8 reverses time and uses final coefficients, and Eq.9/10 incorrectly gives the first-mode value and first-mode bathtub shape convergence. The classical minimax theorem of Sion (Pacific J. Math. 8 (1958), 171–176), Hilbert weak compactness, and bathtub principle are established tools, not new claims. Direct exact-title/heat observability infinite-horizon minimax searches returned the original MPT, deterministic finite-time heat-packet designs, classical control turnpike literature, but no matching coupled replacement theorem. Priority provisional; companion under same source ID, no public work.

## 1. Setting and result

Let A be positive selfadjoint on real L²(Ω), Ω bounded of positive measure, with compact resolvent, real orthonormal eigenbasis φ_j, simple ground eigenvalue 0<λ_1<λ_2≤λ_3≤..., normalized φ_1, λ_j→∞. (The complex Hermitian version follows with real convex structures; we state the real case.) Define U_L={a∈L∞(Ω):0≤a≤1,∫a=L|Ω|}, 0<L<1. Let
\[
 E_T(a,u)=\int_0^T\int_\Omega a(x)|e^{-tA}u(x)|^2\,dx\,dt,\quad
 C_T(a)=\inf_{u\ne0}\frac{E_T(a,u)}{\|e^{-TA}u\|_2^2},
 \quad F_T(a)=2\lambda_1 e^{-2\lambda_1 T} C_T(a).
\]
The source uses C_T/γ_1(T) with γ_1=(e^{2λ_1T}−1)/(2λ_1), so this ratio equals F_T/(1−e^-2λ_1T). The earlier corrected variational theorem identifies its optimized limit as
\[
 M=\max_{a\in U_L}F_\infty(a),\qquad
 F_\infty(a)=2\lambda_1\inf_{\langle u,\phi_1\rangle=1} E_\infty(a,u).
\]
Initially the infinite-horizon infimum may be taken over L². We prove a complete minimax reformulation with attainment on the natural completion, exact primal-dual conditions, a convergent finite-mode upper hierarchy, and exponentially fast convergence of the corrected optimized VALUE.

Define the Hilbert completion \(\mathcal H\) with
\[
 \|u\|_\mathcal H^2=\sum_{j\ge1}\frac{|u_j|^2}{2\lambda_j},\quad u_j=\langle u,\phi_j\rangle.
\]
Let \(\mathcal H_1=\{u\in\mathcal H:u_1=1\}\). Extend the semigroup as below, so \(w_u(x)=\int_0^\infty |e^{-tA}u(x)|^2dt\) is an L¹ density. For a nonnegative L¹ function w write
\[
 \mathcal B_L(w)=\sup_{a\in U_L}\int aw.
\]

**Theorem.**
1. Exact saddle and attainment:
\[
 M=2\lambda_1\min_{u\in\mathcal H_1}\mathcal B_L(w_u).
 \tag{1}
\]
There exist both primal and dual optimizers. A pair (a,u) attains the two optima if and only if u_1=1, a∈U_L and the following two conditions hold:
   * a is a bathtub maximizer for the *actual coupled* density w_u: for some threshold τ it equals 1 a.e. on {w_u>τ}, equals 0 a.e. on {w_u<τ}, and is arbitrary within [0,1] on {w_u=τ} subject to the mass;
   * the modal normal equations for every k≥2 hold:
\[
 \sum_j\frac{u_j\int_\Omega a\phi_j\phi_k}{\lambda_j+\lambda_k}=0.
 \tag{2}
\]
Every primal optimizer forms such a saddle with every dual optimizer. For scalar interval Dirichlet heat the dual optimizer is unique and invariant under reflection x↦π−x.
2. If \(\phi_1^2\) is not a.e. constant, \(M>L\). If it is constant, \(M=L\). If additionally φ_1 is nonzero a.e. and \(\phi_1^2\) nonconstant, then \(M<S:=\max_{a\in U_L}\int a\phi_1^2\). In particular for actual Dirichlet interval heat L<M<S for every L∈(0,1). This strictly separates the corrected optimal deterministic value from both uniform density and source first-mode optimum.
3. Put \(M_N=2\lambda_1\min\{\mathcal B_L(w_u):u\in\mathrm{span}(\phi_1,\dots,\phi_N),u_1=1\}\). Then minima exist, \(M_N\downarrow M\). Any weak cluster of minimizing states in \(\mathcal H\) is a dual optimizer. For the interval the entire sequence of minimizing states converges weakly in \(\mathcal H\) to the unique worst state. No strong convergence rate claimed for this hierarchy.
4. The scaled values \(F_T(a)\) are nondecreasing in T for each fixed a and satisfy \(F_T(a)\le F_\infty(a)\). If \(M_T=\sup_{a\in U_L}F_T(a)\), then for sufficiently large T,
\[
 0\le M-M_T\le C e^{-\omega T},\qquad
 \omega=\min(\lambda_1,\lambda_2-\lambda_1)>0,
 \tag{3}
\]
with C depending only on L and the first two eigenvalues (not the optimizing shapes). Therefore the corrected optimized C_T/γ_1(T) differs from M by O(e^-ωT). This recovers an exponential rate for the VALUE relative to its correct limit, not the source's false shape convergence. Every exact maximizing density a_T satisfies \(M-F_\infty(a_T)\le C e^{-\omega T}\) and its weak* cluster points belong to the correct primal optimum set. For near-maximizers add their normalized deficit.

No assertion about binary equality, uniqueness of primal density, regularity of bathtub level sets of w_u, or L¹ convergence of shapes is made.

## 2. Natural energy completion and minimax

For finite sums u, orthogonality gives
\[
 \int_0^\infty\|e^{-tA}u\|_2^2dt=\sum_j|u_j|^2/(2\lambda_j).
\]
Thus the time-space heat map is an isometry into L²((0,∞)×Ω) extending to \(\mathcal H\). For each t>0 the spectral series converges in L² since \(\sup_{\lambda\ge\lambda_1}2\lambda e^{-2t\lambda}<\infty\), giving the same extension a.e. in time. The coordinate u_1 is continuous in \(\mathcal H\). The bilinear form
\[
 E_\infty(a,u,v)=\int_0^\infty\int a(x)e^{-tA}u(x)e^{-tA}v(x)\,dx\,dt
\]
is bounded by \(\|a\|_\infty\|u\|_\mathcal H\|v\|_\mathcal H\). Its diagonal is nonnegative for a≥0, continuous convex in u, hence weakly lsc on this real Hilbert space. For fixed u it is weak* continuous affine in a since \(w_u\in L^1\). Finite sums preserving u_1=1 are dense, so the infimum defining F∞ is unchanged by completing L² to \(\mathcal H_1\).

The admissible U_L is weak* compact convex, \(\mathcal H_1\) convex, and the payoff is concave continuous on U and convex continuous on \(\mathcal H_1\). Sion's minimax theorem applies with the compact variable a and gives equality of max-inf and inf-sup. This does not require compactness of the unrestricted initial-state variable. A primal optimum exists by weak* upper semicontinuity (infimum of continuous affine functions). The sup functional \(\mathcal B_L(w_u)\) is weakly lsc and coercive on \(\mathcal H\), since uniform a=L is allowed and gives at least \(L\|u\|_\mathcal H^2\). A minimizing sequence is bounded and the affine constraint is weakly closed, so a dual minimizer exists by Hilbert weak compactness. Equality of values gives the saddle inequalities for every pair of primal and dual optimizers:
\[
 E_\infty(a',u)\le E_\infty(a,u)=M/(2\lambda_1)\le E_\infty(a,v)
 \quad(a'\in U_L,\ v\in\mathcal H_1).
\]
Conversely any such saddle gives both optima. The left inequality is precisely the standard nonatomic bathtub threshold. The right inequality for a positive quadratic on an affine Hilbert space is equivalent to its vanishing first variation on {v_1=0}: \(E_\infty(a,u,v)=0\) there. By boundedness and density it suffices to test φ_k,k≥2. Expanding finite truncations of u, integrating exponentials, and passing in the bounded form proves exactly (2), the series interpreted in natural partial sums. Sufficiency also follows directly by expanding \(E(a,u+v)=E(a,u)+2E(a,u,v)+E(a,v)\) and dropping the final nonnegative term. This provides exact necessary and sufficient coupled conditions, not a claim of first-mode optimality or artificial diagonal Gram structure.

## 3. Uniqueness of the dual state and hierarchy

For interval Dirichlet heat, every nonzero real u∈\(\mathcal H\) has nonzero heat state at each t>0, by injectivity of nonzero spectral multipliers. The sine expansion is real analytic in x for t>0: each fixed t>0 gives absolute uniform convergence on compact complex x sets since \(|u_j|\le\sqrt{2\lambda_j}\|u\|_\mathcal H\) and λ_j=j². A nonzero analytic function cannot vanish on a set of positive Lebesgue measure. As any admissible a has positive-mass support, for every t>0 its observed squared integral is strictly positive. Integration shows \(E_\infty(a,u)>0\) for u≠0 and every a∈U_L. Therefore each quadratic is strictly convex.

The sup on the dual side is itself strictly convex: for distinct u,v and 0<θ<1 choose an a maximizing the payoff at θu+(1−θ)v (weak* compactness). Its quadratic parallelogram identity subtracts the strictly positive term θ(1−θ)E∞(a,u−v), so its value is strictly below θ sup_a E(a,u)+(1−θ) sup_a E(a,v). Consequently the dual minimum on the affine set is unique. Reflection is an isometry preserving constraint u1=1 and U_L and commuting with heat, so uniqueness forces the worst state invariant under reflection. No primal strict convexity is implied.

The finite-mode minimizers exist by the same coercivity and weak lsc. The subspaces nested give M_N nonincreasing and ≥M. Strong truncation in \(\mathcal H\) preserving first coefficient approximates any dual minimizer; uniformly in a∈U_L,
\[
 |E_\infty(a,u)-E_\infty(a,v)|
 \le(\|u\|_\mathcal H+\|v\|_\mathcal H)\|u-v\|_\mathcal H.
\]
Thus M_N→M. Uniform coercivity bounds all minimizing states, and weak lsc puts every weak cluster at the full dual minimum. In the interval uniqueness implies convergence of the whole sequence weakly (every subsequence has a further weak convergent subsequence on the separable Hilbert bounded ball).

## 4. Strict value improvement over uniform, strict failure of first-mode optimum

If \(\phi_1^2\) is nonconstant, choose bounded real b with zero integral and \(J=\int b\phi_1^2>0\). Such a b exists by choosing the positive-indicator upper level of \(\phi_1^2\) and subtracting its spatial mean; strict positivity follows from nonconstancy (a threshold strictly between two essential values). For small ε>0, a=L+εb belongs to U_L and a≥positive. Write u=φ_1+v with v_1=0, so \(\langle\phi_1,v\rangle_\mathcal H=0\). Then
\[
 E_\infty(a,u)\ge
 L\|\phi_1\|_\mathcal H^2+\epsilon J/(2\lambda_1)
 +(L-\epsilon\|b\|_\infty)\|v\|_\mathcal H^2
 -2\epsilon\|b\|_\infty\|\phi_1\|_\mathcal H\|v\|_\mathcal H.
\]
Minimizing the final quadratic over the nonnegative norm of v loses at most
\(\epsilon^2\|b\|_\infty^2\|\phi_1\|_\mathcal H^2/(L-\epsilon\|b\|_\infty)\).
After multiplying by 2λ1, the positive linear εJ dominates that quadratic loss. Hence F∞(a)>L and M>L. If φ_1² constant then all first-mode tests equal L, while uniform gives L, proving the converse.

Suppose also φ_1 nonzero a.e. and nonconstant squared, and that M=S. Let a maximize F∞. Since F∞(a)≤∫aφ_1²≤S, both equalities must hold. Thus φ_1 is a minimizing state and its normal equations (2) force ∫aφ_1φ_k=0 for every k≥2. Completeness gives aφ_1=cφ_1, hence a=c a.e., and mass forces c=L. This contradicts M>L. Therefore M<S. This strict upper criterion does not need a unique binary first-mode bathtub or regularity of its level.

## 5. Correct scaled value is monotone and converges exponentially

For fixed nonzero u∈L² write its scaled denominator
\[
 D_T(u)=e^{2\lambda_1T}\|e^{-TA}u\|_2^2
       =\sum_j |u_j|^2 e^{-2(\lambda_j-\lambda_1)T}.
\]
It is positive nonincreasing, while E_T(a,u)≥0 is nondecreasing in T. Therefore every quotient \(2\lambda_1 E_T/D_T\) is nondecreasing, and so is its inf F_T. For u_1=1, D_T≥1 and E_T≤E∞. Taking these trials gives F_T(a)≤F∞(a); hence M_T≤M and M_T nondecreasing. For the quantitative lower, let a∞ maximize F∞ and a_η=(1−η)a∞+ηL for 0<η≤1. Then a_η≥ηL and F∞(a_η)≥(1−η)M+ηL.

Fix T sufficiently large that 1−e^-2λ1T≥1/2. Choose arbitrarily accurate near-minimizers of F_T(a_η), rescaled by D_T(u)=1. Their E_T can be bounded by \(1/\lambda_1\) uniformly from the first-mode trial, by taking error sufficiently small (the exact trial is ≤1/(2λ1)). By a_η≥ηL and orthogonality,
\[
 E_T(a_\eta,u)\ge\frac{\eta L}{4}\sum_j|u_j|^2/\lambda_j,
 \qquad
 \sum_j |u_j|^2/\lambda_j\le \frac{4}{\lambda_1 \eta L}=:K_\eta .
\]
Set \(m_T=\sup_{\lambda\ge\lambda_2}\lambda e^{-2(\lambda-\lambda_1)T}\). Then
\[
 1-|u_1|^2\le K_\eta m_T,\qquad
 0\le E_\infty(a_\eta,u)-E_T(a_\eta,u)
 \le (K_\eta/2)e^{-2\lambda_1 T}.
\]
For *every* u, including first coefficient zero, homogeneous definition gives \(2\lambda_1 E_\infty(a_\eta,u)\ge F_\infty(a_\eta)|u_1|^2\): if nonzero divide by coefficient, otherwise use nonnegativity. Combining yields
\[
 2\lambda_1 E_T(a_\eta,u)
 \ge F_\infty(a_\eta)-K_\eta m_T F_\infty(a_\eta)
                 -\lambda_1 K_\eta e^{-2\lambda_1 T}.
\]
Take the near-minimizer error to zero. Since F∞≤1 by the ground trial, and M≤1, we obtain
\[
 0\le M-M_T\le
 \eta +\frac{4}{\lambda_1\eta L}
           (m_T+\lambda_1 e^{-2\lambda_1 T}).
 \tag{4}
\]
For T≥1/(2λ_2) the function λe^-2(λ−λ1)T is nonincreasing for λ≥λ2, so \(m_T=\lambda_2e^{-2(\lambda_2-\lambda_1)T}\). Choose η=e^-ωT with ω=min(λ1,λ2−λ1), then (4) gives the explicit constant \(C=1+4(\lambda_2+\lambda_1)/(\lambda_1 L)\). This proves (3). The source normalization multiplies M_T by (1−e^-2λ1T)^−1; since ω≤λ1, that correction is no larger order than the stated error. Finally any exact optimal a_T has \(M\ge F_\infty(a_T)\ge F_T(a_T)=M_T\), hence corrected primal deficit exponential; weak* cluster attainment follows by upper semicontinuity. Relaxed finite-T maxima do exist by weak* upper semicontinuity (inf of continuous linear fixed-u tests) and compactness; if near-optimal, the corresponding additive deficit simply appears in the inequality.

## Scope and limitations

This companion establishes an attained exact coupled minimax saddle, unique interval dual state, convergent finite-mode hierarchy, strict L<M<S, and exponential corrected value convergence. It is not a numerical solution of the saddle, not a claim that the worst state belongs to L² rather than its natural energy completion, and not a proof of binary realization or shape-rate convergence. The original article's deterministic Eq9 and Eq10 failures are separate exact counterexamples already audited; no claim regarding unrelated source theorems or randomized observation. No external acceptance or priority claim; two independent cold mathematical audits passed for the companion scope.
