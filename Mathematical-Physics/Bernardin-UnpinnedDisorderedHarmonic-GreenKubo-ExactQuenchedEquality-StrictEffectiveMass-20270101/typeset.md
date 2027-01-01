# The unpinned disordered harmonic Green–Kubo formula: exact quenched homogenization and strict effective-mass inequality

Blake Stone — January 1, 2027

## Abstract

Cédric Bernardin's 2008 Remark 2 on noisy disordered harmonic lattices asks whether the homogenized Green–Kubo conductivity equals the homogeneous comparator with harmonic-mean mass, and expects equality between the quenched thermodynamic Green–Kubo formula and its homogenized expression. Earlier work [2,3] settled these statements with strictly positive pinning. We remove the pinning in every dimension, including \(d=1,2\) where no infinite-volume displacement Gibbs field exists. In mass-normalized momenta and local gradient variables, the quadratic generator has bounded finite-range coefficient evolution, and the gradient Gibbs Fourier multipliers are uniformly bounded and have only a removable measure-zero Riemann-integrability obstruction at the origin. This proves the almost-sure quenched thermodynamic limit for each positive Laplace parameter, on one common event. A finite-volume strictness estimate using the pseudoinverse of the zero-mode stiffness then passes to the limit and gives a positive explicit disorder-dependent deficit whenever the stationary ergodic mass field is nonconstant. Thus, for Bernardin's energy-conserving but momentum-nonconserving noise, both parts of Remark 2 are resolved also at zero pinning. The statement is the precise iterated Green–Kubo Laplace limit, not a simultaneous scaling or boundary-reservoir Fourier-law theorem.

## 1. Exact source, earlier pinned work, and the unpinned theorem

Cédric Bernardin, *Thermal conductivity for a noisy disordered harmonic chain*, J. Stat. Phys. 133 (2008), 417–433, DOI 10.1007/s10955-008-9620-1, arXiv:0808.0660v1 [1], proves existence and positivity of the infinite-volume homogenized Green–Kubo formula (Theorem 1). His actual Remark 2, PDF p.15, explicitly asks whether the upper bound by the homogeneous harmonic-mean-mass conductivity is an equality, and expects that the periodized finite-volume quenched iterated formula equals the homogenized expression. The source defines the Hamiltonian-noise model with pinning coefficient \(\nu\geq0\), spring strength \(\omega>0\), noise strength \(\gamma>0\) and bounded positive masses. His Appendix explicitly switches to a zero-tilt gradient Gibbs field at \(\nu=0\) in dimensions 1 and 2. We use that convention. The noise here is exactly his nearest-neighbor momentum-coordinate rotation noise, which conserves energy but does not conserve momentum. No momentum-conserving variant is claimed.

The two earlier manuscripts [2,3] settled this source's strictness and quenched equality questions for every \(\nu>0\) and all dimensions; both explicitly left \(\nu=0\) outside their scope. Their exact source and proof dependencies are pinned below. The result here completes their missing unpinned case; it does not claim the existing pinned theorems as new.

For every \(d\geq1\), assume a stationary ergodic mass field \(m_x\), \(x\in\mathbb Z^d\), satisfying deterministic \(0<m_-\leq m_x\leq m_+<\infty\). Write \(M_x=m_x^{-1}\), \(M_+=m_-^{-1}\), \(\mu=E^*M_0\), \(T=\beta^{-1}>0\). Use the source's periodic-box convention: on \(F_N=\{0,\ldots,N-1\}^d\) restrict a single mass realization and periodize it to the torus \(\mathbb T_N^d\). Let \(\pi_x=p_x/\sqrt{m_x}\) be the normalized momentum, \(K=-\omega\Delta\) the unpinned stiffness, and \(D=S_{e_1}-S_{-e_1}\) the skew centered difference in the first direction. Source Hamiltonian current (choose a single consistent nonzero normalization \(c_0\)) is
\[
 j_x=-c_0\sqrt{M_x}\,\pi_x\cdot (Dq)_x,\qquad J_N=\sum_x j_x .
 \tag{1}
\]
The source's displayed current and variance coefficients use conventions differing by the common factor \(\omega\) (as noted in [2]); the proof works with either \(c_0=1\) or \(c_0=\omega\), consistently in both the disordered and homogeneous systems. The physical temperature normalization can likewise be reinstated on both sides.

Let \(P_{N,t}^m\), \(P_t^m\) denote the conditional equilibrium semigroups on the finite torus and infinite lattice, with Gibbs conditional inner products \(\langle\cdot,\cdot\rangle_{N,m}\), \(\langle\cdot,\cdot\rangle_m\). Let \(C_N(t;m)=N^{-d}\langle P_{N,t}^m J_N,J_N\rangle_{N,m}\).

**Theorem 1 (unpinned quenched thermodynamic equality).** On one mass-law probability-one event, for all \(t\geq0\),
\[
 C_N(t;m)\longrightarrow C(t)
   :=E^*\sum_{z\in\mathbb Z^d}\langle P_t^m j_0,j_z\rangle_m ,
 \tag{2}
\]
uniformly on compact time intervals. The sum is absolutely convergent conditional on the environment, with deterministic bound \(C(1+t)^{d/2}\) on the sum of absolute values. Consequently simultaneously for all \(\lambda>0\),
\[
 \lim_{N\to\infty}\int_0^\infty e^{-\lambda t} C_N(t;m)\,dt
 =\int_0^\infty e^{-\lambda t} C(t)\,dt
 =:R_{\mathrm{hom}}(\lambda).
 \tag{3}
\]
In particular, using the source's already-proved existence of \(\lim_{\lambda\downarrow0}R_{\mathrm{hom}}(\lambda)\) and adding the identical source noise contribution, the quenched iterated Green–Kubo formula equals the homogenized formula for the unpinned model almost surely. There is no simultaneous \(N,\lambda\) limit claim.

**Theorem 2 (strict conductivity deficit).** For every nonconstant stationary ergodic bounded mass field, the homogeneous harmonic-mean-mass upper bound of [1, Remark 2] is strict also at \(\nu=0\):
\[
 \kappa_{\mathrm{hom}}^{11}(m)
 <\kappa^{11}(\{1/\mu\}).
 \tag{4}
\]
Equality holds if and only if the masses are spatially constant and deterministic almost surely. By Theorem 1 this also classifies equality for the quenched iterated conductivity. A quantitative positive deficit is specified in Section 7 in the common Green–Kubo normalization.

The two assertions together extend the earlier pinned results [2,3] to the complete pinning range of [1]. We do not address the nonequilibrium boundary-driven conductivity or the case of momentum-conserving noise.

## 2. Gradient Gibbs coordinates and Fourier covariance

At zero pinning it is inappropriate to rely on uniformly bounded displacement variances in dimensions 1 or 2. Instead use oriented nearest-neighbor gradient variables
\[
 \eta_{x,i}=q_{x+e_i}-q_x,\qquad 1\leq i\leq d,
 \qquad Dq_x=\eta_{x,1}+\eta_{x-e_1,1}.
 \tag{5}
\]
Each variable is an \(\mathbb R^d\)-valued displacement gradient. The finite torus Gibbs gradient field is the image of the centered Gaussian \(q\) on the mean-zero displacement subspace with covariance \(TK_N^\dagger\), the Moore–Penrose inverse of \(K_N=-\omega\Delta_N\) multiplied by \(T\). A common spatial translation of \(q\) is not a physical state variable. The momenta \(\pi_x\) are independent \(N(0,T I_d)\), independent of \(q\), for every conditional mass environment. The law of \((\eta,\pi)\) is therefore independent of the masses in the mass-normalized variables. We take zero tilt, exactly as the equilibrium convention used by the source for its infinite gradient field.

For each displacement component and \(i,j\) the torus Fourier covariance is
\[
 E_N[\eta_{x,i}\eta_{y,j}]
 =\frac{T}{N^d}\sum_{k\in{\cal K}_N,\ k\ne0}
 e^{ik\cdot(x-y)}
 \frac{(e^{ik_i}-1)(e^{-ik_j}-1)}
 {\omega\,\ell(k)},\qquad
 \ell(k)=4\sum_{a=1}^d\sin^2(k_a/2),
 \tag{6}
\]
where \({\cal K}_N\) is the torus Fourier grid \((2\pi/N)\{0,\ldots,N-1\}^d\) viewed modulo \(2\pi\). The array is real after summing paired frequencies. The infinite-volume gradient Gibbs covariance is the same Fourier integral over the Brillouin torus with normalized Lebesgue measure.

For completeness, the Fourier formula is obtained by taking the difference multipliers in the Gaussian inverse stiffness \(T/(\omega\ell(k))\) for each nonzero mode. It is precisely the zero-tilt Gaussian harmonic gradient Gibbs covariance: the gradient factors satisfy the lattice curl-free relations, and the finite-dimensional torus laws tend to the Gaussian measure with this covariance, which is the zero-tilt equilibrium gradient law of [1, Appendix, Lemma 4]. In dimension 1 it is the independent Gaussian gradient field of variance \(T/\omega\); the finite torus gradient field is that law conditioned on its total gradient being zero. In dimensions where a displacement field itself exists, taking its differences gives the same law.

The multipliers in (6) have absolute modulus bounded by \(1/\omega\), by the inequality
\[
 |e^{ik_i}-1|\,|e^{ik_j}-1|
 \leq \sum_a|e^{ik_a}-1|^2=\ell(k).
\]
They are continuous away from the single origin frequency, so assign any bounded value there and use the Riemann integral. Thus all covariances of local gradients in the finite torus converge at every fixed relative lattice offset to those of the infinite gradient law. The same is true of every finite collection of Gaussian moments by Wick's identity. In particular,
\[
 \sup_{N,m,x,i}E_{N,m}|\eta_{x,i}|^2<\infty,
 \qquad
 \sup_{m,x,i}E_m|\eta_{x,i}|^2<\infty.
 \tag{7}
\]
Cross-species covariances with \(\pi\) vanish, and momentum covariances agree exactly. All these facts require no mass mixing or decay assumption on the environment.

Let
\[
 v_{D,N}=N^{-d}\sum_{k\in{\cal K}_N\setminus\{0\}}
           \frac{|2\sin k_1|^2}{\omega\ell(k)},\qquad
 v_D=\int_{[-\pi,\pi]^d}\frac{|2\sin k_1|^2}{\omega\ell(k)}
             \frac{dk}{(2\pi)^d}.
 \tag{8}
\]
Then \(v_{D,N}\to v_D\in(0,\infty)\) by the same argument. Each displacement component of \(Dq_x\) has variance \(T v_{D,N}\) or \(T v_D\). The operator norm bound \(\|D K_N^{\dagger\,1/2}\|\leq2/\sqrt\omega\) follows from the same frequency calculation.

## 3. Exact local quadratic dynamics in gradients

Write \(r_x=\sqrt{M_x}\). The unpinned Hamiltonian drift in the gradient and momentum variables is
\[
 \begin{split}
 A\eta_{x,i}&=r_{x+e_i}\pi_{x+e_i}-r_x\pi_x,\\
 A\pi_x&=\omega r_x\sum_{i=1}^d(\eta_{x,i}-\eta_{x-e_i,i}).
 \end{split}
 \tag{9}
\]
The periodic mean-zero coordinate convention for \(q\) does not alter (9), because gradients eliminate the additive constant. The source noise \(S\) acts only on momenta, as a fixed weighted sum of squares of bond momentum-coordinate rotation derivatives; it sends each \(\pi_x^a\) to \(-\pi_x^a\) and each gradient to zero. The full equilibrium generator is \(L=A+\gamma S\). These are exactly the source's unpinned gradient-coordinate equations (his Appendix describes the gradient construction when displacement Gibbs fails).

Index the products \(p_I=Z_IZ_{I'}\) of two scalar coordinates from \(\eta,\pi\), with any fixed ordering of redundant pairs, so that each index labels the type and sites involved. Equations (9) and the linear bond rotations show that \(L\) maps every such product to a finite linear combination of products:
\[
 L p_I=\sum_{I'}G_{I,I'}p_{I'},\qquad
 \sup_I\sum_{I'}|G_{I,I'}|\leq K_0<\infty
 \tag{10}
\]
uniformly for all \(N\) and all environments satisfying the fixed mass bounds. Every new site in \(I'\) is within a bounded fixed nearest-neighbor distance of an original site in \(I\), because (9) has finite range and the momentum rotations are nearest-neighbor; their coefficients and the number of incident directions are bounded. One may take this distance to be a fixed constant depending only on the indexing convention of gradient bonds and the generator. The same is true of the sites whose masses enter its coefficients. Each of the current monomials in (1),(5) is initially a bounded-coefficient product with one momentum and one neighboring gradient.

This formal closure gives an actual convergent semigroup expansion. By (7) and Gaussian fourth moments, \(\sup_I\|p_I\|_2\leq C_1\) uniformly conditional on the masses. The finite torus Gibbs laws are invariant: on the zero-mean displacement quotient the Hamiltonian linear drift preserves the Gaussian energy, and each momentum rotation preserves the product momentum Gaussian. For the infinite gradient process we give the required construction, since [1, Appendix] describes the gradient dynamics but presents its detailed infinite-process argument only in the simplified pinned setting.

Fix an infinite admissible environment and work on the weighted real Hilbert space of gradient and momentum arrays with squared norm \(\sum_x e^{-c|x|_1}(|\pi_x|^2+\sum_i|\eta_{x,i}|^2)\), \(c>0\). By (7) the infinite Gaussian equilibrium arrays lie in this space almost surely and in mean square. The finite-range linear Hamiltonian drift (9) and the linear Itô correction from the noise are bounded linear operators there: each shift is bounded since neighboring weight ratios are at most \(e^c\). Each bond-coordinate rotation noise coefficient is linear on its two endpoint momentum coordinates. The sum over the countably many noise directions of squared weighted norms is at most \(C\) times the input's squared weighted norm, because each site occurs in boundedly many directions and neighboring weights have bounded ratios. The same estimate holds for differences. These are the global Lipschitz and linear-growth conditions for the Hilbert-space Itô equation with Hilbert–Schmidt coefficient acting on the countable independent Brownian coordinates. Standard Picard iteration with Itô isometry, or its usual Hilbert-space SDE theorem, gives a unique continuous solution on all finite time intervals. Curl-free relations are preserved since the gradient equation is the discrete gradient of \(r_x\pi_x\).

Here is also a direct stationarity check. Use expanding centered torus boxes of the fixed environment for this check alone, and view each finite stationary torus array as an array on its box extended by zero to the infinite lattice. Couple the finite torus Gaussian initial law to the infinite gradient Gaussian law to make their mean-square weighted norm difference tend to zero. To construct the coupling, on each fixed inner box use the finite Gaussian covariance square roots on a common standard normal vector (these converge by (6), including if the gradient covariance is singular). Extend the initial variables outside that inner box by their conditional laws. Choose the inner box to grow sufficiently slowly for the finite-dimensional coupling error to vanish, and bound the remaining weighted norm in mean square by the uniformly bounded coordinate variances (7) times the tail of the summable weights. Couple Brownian rotations at interior edges to the matching infinite Brownian variables; torus wrap edges use extra independent Brownian variables. With the finite field viewed as a zero-extended array, its equation differs from the infinite weighted equation evaluated at that array only on sites within a fixed distance of the box boundary or beyond it, and in the extra wrap noise directions. Every affected drift term has uniformly bounded mean-square coordinate size by stationarity and the bounded finite-range coefficients; its weighted mean-square norm is bounded by a constant times the sum of weights outside the inner boundary. Likewise the sum of the mean-square weighted norm errors of all affected noise coefficients is bounded by that same tail: each physical site appears only boundedly many times, and the torus wrap terms have both endpoints in the outer boundary. Taking the extra independent Brownian variables as additional noise directions with zero coefficient in the infinite equation, the ordinary Itô/BDG estimate for the difference equation and Gronwall show that the coupled finite and infinite arrays converge in mean square weighted norm on each fixed time interval (uniformly in time in the usual expected-square supremum estimate). The common interior drift/noise difference is controlled by the global Lipschitz constants already verified. This proves convergence of all fixed local marginals at fixed times. Since the finite processes are stationary and their initial local Gaussian marginals converge by (6), the infinite gradient process is stationary with exactly the infinite Gibbs law. No pinning covariance bound is used.

All polynomial monomials are in its local generator domain, in the following elementary sense: apply the finite-variable stochastic product identity (Itô's formula) and take expectations to obtain the integral equation for \(P_t p_I\) in \(L^2\) using bounded stationary fourth moments for the generator and the local square-integrable martingale coefficients. Equivalently one can approximate the polynomial by coordinate smooth cutoffs and use stationarity and Gaussian moments to pass to the same integral identity. No small-frequency inverse displacement covariance enters because all variables are gradients or momenta.

The array \(Q_I(t)=P_tp_I\) is locally bounded in the supremum of \(L^2\) norms by stationarity and semigroup contraction, and satisfies
\[
 Q(t)=p+\int_0^tGQ(s)\,ds.
\]
Iterating this equation, its \(R\)-th remainder is bounded in supremum \(L^2\) norm by \(C_1(K_0t)^{R+1}/(R+1)!\), by (10). This proves uniqueness and equality to the coefficient series in this class. In particular for the local current,
\[
 P_t j_x=\sum_{r=0}^\infty \frac{t^r}{r!}L^r j_x
 \tag{11}
\]
in conditional \(L^2\). Its coefficient row has total absolute norm bounded by \(C_0e^{K_0t}\). The \(R\)-step truncation \(P_t^{[R]}j_x\) uses only site and mass data in a ball of radius \(c_1(R+1)\) around \(x\), for a fixed constant \(c_1\). Its coefficient absolute tail is bounded by
\[
 C_0 E_R(t),\qquad E_R(t)=\sum_{r>R}(K_0t)^r/r!,
 \tag{12}
\]
uniformly on tori, in infinite volume, and over the conditional mass law. This is the same bounded-row factorial locality mechanism as the pinned result [3], but the uniform coordinates used here do not contain the singular displacement field.

## 4. Uniform conditional summation bounds

For any elementary monomial \(p_I\) in (10),
\[
 \sum_z|\langle p_I,j_z\rangle|\leq C_2
 \tag{13}
\]
uniformly in its sites and all parameters fixed above. Indeed \(j_z\) contains exactly one independent momentum at \(z\) and one centered gradient field; pure gradient-gradient or momentum-momentum monomials pair to zero with it by Gaussian species parity. For a mixed gradient-momentum monomial only the matching momentum site and component can give a nonzero pairing. That single covariance is uniformly bounded by (7) and Gaussian Cauchy–Schwarz. This is the key fact avoiding any spatial absolute-summability assumption on the unpinned gradient covariance itself.

It follows by (11)–(13) that the summed correlations converge absolutely conditional on the masses and that
\[
 \sum_z|\langle (P_t-P_t^{[R]})j_x,j_z\rangle|
 \leq C E_R(t)
 \tag{14}
\]
uniformly. For full all-time control choose \(R(t)=\lceil a(1+t)\rceil\) with \(a\) a sufficiently large fixed number, so that \(E_{R(t)}(t)\leq2^{-R(t)}\) by the bound \(r!\geq(r/e)^r\). The truncated coefficient's correlation can be supported only at momentum sites in the ball of radius \(c_1(R(t)+1)\) around \(x\). Thus the true sum outside that ball is bounded by the error in (14). Inside the ball, the \(j_z\)'s at distinct sites are orthogonal in Gibbs \(L^2\) by independence of momentum sites. Their norms are bounded by (7). Bessel's inequality and \(L^2\) contraction give
\[
 \sum_{z\text{ inside}}|\langle P_tj_x,j_z\rangle|
 \leq C(1+R(t))^{d/2}\|P_tj_x\|_2
 \leq C'(1+t)^{d/2}.
\]
The site count is valid for finite tori as well, even if the ball wraps around, because the count only decreases from the unrestricted lattice bound. We obtain the deterministic conditional bound
\[
 \sum_z|\langle P_tj_x,j_z\rangle|\leq C(1+t)^{d/2}
 \tag{15}
\]
on both the torus and infinite lattice, for all \(t\geq0\), all sites and all mass environments. Thus the spatial sum, time Laplace integration at every positive parameter, and mass expectation are absolutely integrable in the sense required by the source formula. This polynomial envelope is essential: an exponential coefficient bound alone would not justify small-Laplace-parameter convergence.

## 5. Almost-sure thermodynamic limit

Fix \(R\). For the infinite system define
\[
 F_R(t;m)=\sum_z\langle P_t^{[R]}j_0,j_z\rangle_m.
\]
By the finite support of the coefficient series and (13), this is a bounded local function of the mass field for each fixed \(R,t\): the required masses are only those within a fixed radius depending on \(R\). Moreover it is polynomial in \(t\) of degree at most \(R\), with bounded local measurable coefficients. Define \(F_{N,R}(t;m;x)\) analogously in the periodized system.

For \(x\) separated by the fixed locality radius from the boundary of \(F_N\), all generator coefficients through order \(R\) agree exactly with the infinite ones for the shifted environment \(\tau_xm\). The corresponding torus and infinite Gibbs moments converge for each of the finite list of relative offsets by (6); each finite list has uniform convergence, and the coefficients stay uniformly bounded. Therefore
\[
 \sup_{x\text{ away from the boundary}}
 |F_{N,R}(t;m;x)-F_R(t;\tau_xm)|\to0
\]
uniformly in the admissible mass environments and on bounded time intervals. The boundary fraction tends to zero, and each quantity is uniformly bounded at fixed \(R\) there as well. Consequently their site averages differ by \(o(1)\).

The ergodic theorem for the stationary ergodic \(\mathbb Z^d\) mass action along cubes gives
\[
 N^{-d}\sum_{x\in F_N}F_R(t;\tau_xm)\to E^*F_R(t;m)
\]
almost surely. For each fixed \(R\) apply it to the finitely many time-polynomial coefficients and then intersect those events over integer \(R\). This gives a single probability-one event and uniform convergence for bounded times in every fixed truncation. By (14) the difference between the true and truncated finite site-average correlations, and between their infinite expectations, is at most \(C E_R(t)\) uniformly. The identity
\[
 C_N(t;m)=N^{-d}\sum_{x,z}
              \langle P_{N,t}^m j_x,j_z\rangle_{N,m}
\]
and \(E_R(t)\to0\) uniformly on bounded time intervals now prove (2).

Finally (15) is an integrable bound after multiplication by \(e^{-\lambda t}\) for every \(\lambda>0\). Apply dominated convergence and absolute Fubini, conditional on the common event where (2) holds for every \(t\), to obtain (3) simultaneously for all \(\lambda>0\). The infinite expression is precisely the homogenized Hamiltonian term of source Eq. (9) or its resolvent form. Source Theorem 1 gives existence and positivity of its \(\lambda\downarrow0\) limit. The source's constant noise contribution \(\gamma/d\) is unchanged by periodization or pinning. This proves Theorem 1. The proof gives the stated order of limits, not an interchangeable or simultaneous limit.

## 6. Finite-volume strictness witness with inverse zero mode removed

To prove strictness without having to control an infinite-volume displacement norm, work on the finite torus, then pass using Theorem 1. Use mean-zero \(q\) and product \(\pi\), as in Section 2. For clarity all quantities in this section are conditional on the chosen mass realization. Write \(K=K_N=-\omega\Delta_N\), \(D=S_{e_1}-S_{-e_1}\), \(M=\operatorname{diag}(M_x)\). The Hamiltonian vector field in quotient displacement variables is the same as in Section 3; the mean-zero projection in \(Aq\) is killed by \(D\) or \(K\). In each scalar displacement component,
\[
 A(-c_0\pi^{\mathsf T}\sqrt M Dq)
   =c_0 q^{\mathsf T} KM D q
       -c_0\pi^{\mathsf T}\sqrt M D\sqrt M\,\pi .
\]
The second term is zero exactly on the torus, since \(\sqrt M D\sqrt M\) is skew symmetric. Thus the full total-current derivative is a *pure* position-gradient observable
\[
 W_N=AJ_N=c_0\sum_{a=1}^d (q^a)^{\mathsf T}C_N^0 q^a,
 \qquad
 C_N^0=\frac12(K M D-D M K).
 \tag{16}
\]
Here \(C_N^0\) is a symmetric coefficient matrix, distinguished from the time correlation \(C_N(t;m)\) in (2). It annihilates the constant vector, because \(K\) and \(D\) both do. Its quadratic form is independent of the \(q\) representative and has mean zero as \(A\) is skew in the equilibrium inner product. The noise satisfies
\[
 SJ_N=-J_N,\qquad SW_N=0,\qquad S(AW_N)=-AW_N .
 \tag{17}
\]
The last equality holds because \(W_N\) is purely quadratic in \(q\), so its Hamiltonian derivative is linear in the momenta with coefficients depending on gradients; the noise acts as \(-1\) on each linear momentum coordinate, leaving all position coefficients unchanged. These are exact source noise identities, with no unjustified spectral gap for the whole state space.

The finite-volume resolvent variational formula of [1, Eq. (15)] gives for \(\lambda>0\)
\[
 R_N(\lambda)=\langle J_N,(\lambda-A-\gamma S)^{-1}J_N\rangle
  =\sup_u\left\{2\langle J_N,u\rangle
             -\|u\|_{1,\lambda}^2-\|Au\|_{-1,\lambda}^2\right\},
 \quad
 \|u\|_{\pm1,\lambda}^2=\langle u,(\lambda-\gamma S)^{\pm1}u\rangle .
 \tag{18}
\]
In this section \(R_N\) is not normalized by \(N^d\). The Gibbs law on the mean-zero displacement quotient and momenta is finite-dimensional nonsingular on that state space. The source formula applies there at zero pinning because gradient observables descend to this quotient and the generator leaves them invariant. Alternatively it is the ordinary bounded-resolvent variational identity on the invariant quadratic sector. The polynomial tests in (16),(17) are square integrable and admissible in the corresponding dual pairings (as in the source's own polynomial use of (18)); the Gaussian integrability also allows smooth cutoffs if desired.

Since \(SJ_N=-J_N\), dropping the nonnegative last term and completing the square gives
\[
 \frac{\|J_N\|_2^2}{\lambda+\gamma}-R_N(\lambda)
 =\inf_u\left\{
  \left\|u-\frac{J_N}{\lambda+\gamma}\right\|_{1,\lambda}^2+
       \|Au\|_{-1,\lambda}^2\right\}.
\]
Exactly as in the pinned proof [2], test against \(W_N\) and use skewness of \(A\), (17), and weighted Cauchy–Schwarz:
\[
 \frac{\|W_N\|_2^2}{\lambda+\gamma}
 \leq\|Au\|_{-1,\lambda}\sqrt\lambda\|W_N\|_2
       +\left\|u-\frac{J_N}{\lambda+\gamma}\right\|_{1,\lambda}
                 \frac{\|AW_N\|_2}{\sqrt{\lambda+\gamma}}.
\]
Consequently
\[
 \frac{\|J_N\|_2^2}{\lambda+\gamma}-R_N(\lambda)
 \geq\frac{\|W_N\|_2^4}
 {(\lambda+\gamma)\big(\|AW_N\|_2^2+
                       \lambda(\lambda+\gamma)\|W_N\|_2^2\big)}
 \tag{19}
\]
whenever \(\|W_N\|_2>0\). If the latter vanishes, use the trivial upper bound. No coercivity in the global displacement norm is needed by this argument. It remains to establish a positive thermodynamic lower bound for the numerator per volume, and uniform upper bounds for the denominator per volume; this is the substantive zero-pinning part of the comparison.

## 7. Uniform unpinned norm bounds and the positive disorder deficit

Let \(V=N^d\) and \(\Lambda_*=4d\omega\), an upper bound for \(\|K_N\|\) at every size. On the mean-zero displacement subspace, the covariance of each \(q^a\) equals \(T K^\dagger\) and has smallest eigenvalue at least \(T/\Lambda_*\). The coefficient \(C_N^0\) in (16) annihilates constants. Hence its full Frobenius norm equals its Frobenius norm on the mean-zero subspace. The Gaussian variance identity for a symmetric quadratic form and its covariance lower bound yield
\[
 \frac{\|W_N\|_2^2}{V}
 =\frac{2dc_0^2T^2}{V}\|K^{\dagger\,1/2}C_N^0K^{\dagger\,1/2}\|_F^2
 \geq \frac{2dc_0^2T^2}{\Lambda_*^2 V}\|C_N^0\|_F^2.
 \tag{20}
\]
This does not require a uniform upper bound on \(K^\dagger\); using its lower bound on the correct mean-zero subspace is legitimate even in dimensions 1 and 2.

The coefficient's local off-diagonal entries, for large enough \(N\) so these offsets and paths are distinct, are
\[
 (C_N^0)_{x,x+e_1}=\frac{2d\omega}{2}(M_x-M_{x+e_1}),
 \quad
 (C_N^0)_{x,x+e_1+e_i}
    =-\frac{\omega}{2}(M_{x+e_i}-M_{x+e_1})\quad(2\leq i\leq d).
 \tag{21}
\]
The first formula is the diagonal stiffness contribution: no two off-diagonal nearest-neighbor steps yield displacement \(e_1\), so only \(K_{xx}=2d\omega\) survives in the two products. In the second, the first product passes through \(x+e_i\) and the reversed product through \(x+e_1\), and the off-diagonal stiffness is \(-\omega\). The listed entries are distinct and their squared sum gives a valid Frobenius lower bound (we do not need the equal transpose entries a second time).

Use the stationary ergodic theorem for these finite-coordinate mass functions, with the periodization boundary discrepancy confined to \(O(N^{d-1})\) terms of uniformly bounded size. Then on a probability-one event,
\[
 \liminf_{N\to\infty}\frac{\|W_N\|_2^2}{V}\geq b_m,
 \quad
 b_m=\frac{2dc_0^2T^2}{(4d\omega)^2}
       \left[
       d^2\omega^2 E^*(M_0-M_{e_1})^2
       +\frac{\omega^2}{4}\sum_{i=2}^d E^*(M_{e_i}-M_{e_1})^2
       \right].
 \tag{22}
\]
If \(b_m=0\), the first term implies equality of neighboring masses in direction \(e_1\) almost surely, and the remaining terms imply equality in all transverse directions as well. Stationarity and countability give simultaneous equality for all lattice neighbors almost surely, hence a spatially constant mass field. Ergodicity then makes that constant deterministic. Conversely a deterministic constant gives \(b_m=0\). Thus \(b_m>0\) for every nonconstant admissible ergodic mass law.

For the upper bounds use the finite torus energy coordinates \(Q=K^{1/2}q\) in each scalar component. They are centered Gaussian with covariance \(T I\) on the mean-zero subspace, independent of \(\pi\) with covariance \(TI\) on the full torus momentum space. Set
\[
 \widetilde C=K^{\dagger\,1/2}C_N^0K^{\dagger\,1/2},
\]
acting on the mean-zero subspace and zero on constants. The first term of this symmetrized matrix is \(\tfrac12 K^{1/2}M D K^{\dagger\,1/2}\), and the second its transpose, so by (8) and \(\|K^{1/2}\|\leq2\sqrt{d\omega}\),
\[
 \|\widetilde C\|\leq
    (2\sqrt{d\omega})M_+(2/\sqrt\omega)
    =4\sqrt d\,M_+.
 \tag{23}
\]
The same result follows from compressing the two factors to the mean-zero subspace; compression cannot increase the norm. Hence by the Wick variance formula,
\[
 \frac{\|W_N\|_2^2}{V}\leq w_*,
 \qquad w_*:=32d^2c_0^2T^2 M_+^2.
 \tag{24}
\]

In these same energy coordinates the Hamiltonian drift is
\[
 AQ=K^{1/2}\sqrt M\,\pi,\qquad
 A\pi=-\sqrt M K^{1/2}Q
 \tag{25}
\]
with the zero mode removed automatically by \(K^{1/2}\). This is a bounded skew linear operator on the energy coordinates, despite the original unbounded low-dimensional displacement variance. Apply it to \(W_N=c_0\sum_a (Q^a)^{\mathsf T}\widetilde C Q^a\):
\[
 AW_N=2c_0\sum_{a=1}^d
       (Q^a)^{\mathsf T}\widetilde C K^{1/2}\sqrt M\,\pi^a .
\]
The coefficient matrix here has norm bounded by
\(2|c_0|(4\sqrt d\,M_+)(2\sqrt{d\omega})\sqrt{M_+}
=16|c_0|d\sqrt\omega\,M_+^{3/2}\).
The \(Q,\pi\) species are independent Gaussian, and the \(d\) components are independent. The mixed-form second moment is \(T^2\) times the squared Frobenius norm for one component, bounded by \(T^2 V\) times the squared operator norm. Thus
\[
 \frac{\|AW_N\|_2^2}{V}\leq a_*,
 \qquad a_*:=256d^3c_0^2T^2\omega M_+^3 .
 \tag{26}
\]
The constants are simple explicit uniform estimates; no optimization of them is needed.

Divide (19) by \(V\), put \(w_N=V^{-1}\|W_N\|_2^2\), \(a_N=V^{-1}\|AW_N\|_2^2\). For large \(N\) on the ergodic event and \(b_m>0\), \(w_N\geq b_m/2>0\). Equations (19),(22),(24),(26) show
\[
 \liminf_{N\to\infty}
 \left[\frac{\|J_N\|_2^2}{V(\lambda+\gamma)}
          -\frac{R_N(\lambda)}{V}\right]
 \geq \frac{b_m^2}{(\lambda+\gamma)
                         [a_*+\lambda(\lambda+\gamma)w_*]}.
 \tag{27}
\]
The inequality uses the full liminf \(w_N\geq b_m-o(1)\) and the fixed independent upper bounds \(a_*,w_*\); the square numerator is continuous and monotone for nonnegative \(w_N\). It is uniform in the chosen realization after the ergodic event has been fixed.

The current norm is simple and has no Pinning issue:
\[
 \frac{\|J_N\|_2^2}{V}
   =dc_0^2T^2 v_{D,N}\frac1V\sum_x M_x
   \longrightarrow dc_0^2T^2 v_D\,\mu .
 \tag{28}
\]
Indeed currents at distinct sites are orthogonal by the independent momenta, and (8) supplies the common gradient variance. In the homogeneous comparator with constant mass \(1/\mu\), \(M\) is scalar, \(K\) and \(D\) commute, so \(C_N^0=0\) and \(AJ_N=0\). Together with \(SJ_N=-J_N\), this shows that the homogeneous resolvent value is exactly \(\|J_N\|_2^2/(\lambda+\gamma)\) and attains the dropped-term upper bound. Its thermodynamic normalized current norm is exactly the right side of (28).

By Theorem 1, the normalized resolvent in (27) converges to \(R_{\mathrm{hom}}(\lambda)\) of (3). Let \(\lambda\downarrow0\) using source Theorem 1 and the homogeneous computation. The strict deficit for the Hamiltonian part of the conductivity, in the common resolvent normalization, is at least
\[
 \boxed{\displaystyle
 \frac{dc_0^2T^2 v_D\,\mu}{\gamma}
       -\lim_{\lambda\downarrow0}R_{\mathrm{hom}}(\lambda)
 \ \geq\ \frac{b_m^2}{\gamma a_*}>0
       \quad\text{if the ergodic mass field is nonconstant}.}
 \tag{29}
\]
Any common source temperature prefactor multiplies both sides of this Hamiltonian comparison by the same positive factor. Adding the identical noise part \(\gamma/d\) to both does not change the gap. If the mass field is deterministic constant, \(C_N^0=0\) at every size and the homogeneous equality is immediate. This proves Theorem 2 and the quantitative missing zero-pinning branch of the source's Remark 2.

## References and distinction from pinned prior work

[1] C. Bernardin, *Thermal conductivity for a noisy disordered harmonic chain*, J. Stat. Phys. 133 (2008), 417–433, DOI 10.1007/s10955-008-9620-1, arXiv:0808.0660v1, https://arxiv.org/pdf/0808.0660 . Actual Section 3 Eqs. (7)–(10), Theorem 1; Section 4 Eq. (15) and Remark 2, PDF p.15; Appendix gradient Gibbs construction and Lemmas 3–4. These are the exact model, already-proved homogenized limit, variational identity, and open strict-comparison/expected quenched-equality anchors. We use the source's energy-conserving noise, not momentum-conserving noise or random velocity flips.

[2] B. Stone, *Strict effective-mass Green–Kubo inequality for pinned noisy harmonic lattices*, December 27, 2026. Immutable proof:
https://github.com/blakestone-x/math/blob/ea7a1d4a5734713d0bded5ebf2331b20d0dcf484/Mathematical-Physics/Bernardin-Pinned-Disordered-Harmonic-GreenKubo-Remark2-20261227/paper.md
The pinned witness and dual test (19) are its direct antecedents, expressly excluding zero pinning. We reuse this identity but supply a different finite-torus zero-mode lower bound and uniform gradient/energy-coordinate upper bounds.

[3] B. Stone, *Exact quenched thermodynamic Green–Kubo limit for pinned disordered harmonic lattices*, December 27, 2026. Immutable proof:
https://github.com/blakestone-x/math/blob/ea7a1d4a5734713d0bded5ebf2331b20d0dcf484/Mathematical-Physics/Bernardin-Pinned-Disordered-Harmonic-GreenKubo-Remark2-20261227/quenched.md
Its bounded-row factorial locality and orthogonal-current summation mechanism is a direct antecedent, expressly using a pinned uniformly bounded displacement field. We now work in gradients, prove the bounded Fourier/Riemann covariance needed at all dimensions including 1 and 2, and establish the corresponding unpinned thermodynamic equality.

[4] C. Bernardin, *Homogenization results for a linear dynamics in random Glauber type environment*, Ann. Inst. H. Poincaré Probab. Stat. 48 (2012), 792–818, DOI 10.1214/11-AIHP424, arXiv:1105.0495v2, actual Theorem 2 and Lemma 12. This is an adjacent known homogenization result based on degree-two coefficient dynamics and resolvent locality for a different random velocity-flip-intensity linear system, already credited in [3]. No first generic quadratic-closure homogenization claim is made.

Current targeted source, strict-effective-mass and unpinned quenched formula searches found the original theorem, the acknowledged related random-intensity models, and weak-noise/pinned or momentum-conserving variants, not the exact unpinned completion here. Own exact-source search recovered only the pinned manuscripts [2,3], and their explicit restriction was reopened. Raw WRS/AIRR exact-source and relevant semantic checks showed no matching result. The claimed new scope is solely the zero-pinning branch for Bernardin's original bounded stationary ergodic mass and neighbor-rotation-noise model, with the explicit strict-deficit and quenched limit together. We do not count the earlier pinned source questions as solved again. No claim is made concerning the time-domain conductivity without the prescribed Abelian limit, a simultaneous thermodynamic/zero-Laplace scaling, a physical laboratory experiment, random unbounded masses, or the zero-noise limit.
