# Almost-sure diffusion in Schenker's colored random Schrödinger model without static disorder

Blake Stone — 1 January 2027

## Abstract

Schenker (2015), Conjecture 1.3, asks whether the intensity of an individual wave function in a spatially independent fluctuating random potential converges at diffusive scales almost surely to the deterministic Gaussian profile, rather than merely after averaging. We prove that conjecture in the original periodic-Brownian colored-noise setting with no static disorder and a smooth nonconstant potential function, in every dimension and for all square-summable normalized initial states. The argument combines a quantitative common-noise two-copy collision estimate with an augmented-environment perturbative corrector. For the collision estimate we also allow the source's bounded static disorder: a first Schur complement over mean-zero dynamic environments induces coercive dephasing on unequal two-particle occupations; a second complement over those off-diagonal occupations yields the relative-coordinate Dirichlet estimate after environment averaging. Thus the time-integrated expected inverse participation ratio has order at most \(\sqrt t,\log t,1\) in dimensions one, two, and at least three, respectively, and time-average delocalization is almost sure even with static disorder. Without static disorder the one-copy augmented generator has an actual hypocoercive gap modulo the identity observable. Locality, product Brownian hypercontractivity, and gradient smoothing give spatially localized high-moment Fourier correctors. Their martingale quadratic variation is controlled by the same-trajectory collision estimate, yielding a summable uniform characteristic-function error on dyadic scales and ultimately the quenched Gaussian profile on all scales. No assertion of the full static-disorder quenched conjecture is made.

## 1. Precise source model and result

Schenker [1], actual Eqs. (1.1)–(1.3), considers
\[
 i\partial_t\psi_t(x)=\sum_{|e|_1=1}\psi_t(x+e)
    +\lambda\, U_\omega(x)\psi_t(x)
    +g\,v(\alpha_x(t))\psi_t(x),\quad x\in\mathbb Z^d .
\tag{1}
\]
Here \(g>0\), \(\lambda\ge0\), the static variables \(U_\omega(x)\) are iid with bounded density supported in \([-1,1]\), and the \(\alpha_x(t)\) are independent standard Brownian motions on the unit circle \(\mathbb T\), initially iid uniform, independent of the static environment. The potential \(v:\mathbb T\to[-1,1]\) is real, piecewise continuous and nonconstant in (L^2(mathbb T)) (positive Haar variance), as understood in the source; for our quenched profile theorem we impose \(v\in C^\infty(\mathbb T)\) and \(\lambda=0\). Additive constants in v are immaterial. The source's main Theorem 1.1 proves the annealed normalized Gaussian probability profile for every normalized \(\ell^2\) state. It explicitly asks (Conjecture 1.3, printed pp.4–5) for the almost-sure version, uniformly on compact macroscopic time intervals; the source proof does not yield it.

Write
\[
 \mu_{T,t}=\sum_x |\psi_{Tt}(x)|^2\,\delta_{x/\sqrt T},\quad
 I(t)=\sum_x|\psi_t(x)|^4 .
\]
The normalized probability is preserved pathwise. Indeed the Hamiltonian (1) is uniformly bounded self-adjoint for every t, and its time-dependent diagonal potential is strongly measurable (and strongly continuous for smooth v). Its integral evolution is well-defined by the norm-convergent bounded Picard/Dyson construction and preserves both norms and differences, first for strongly continuous bounded Hamiltonians by differentiation, then for bounded strongly measurable ones by the absolutely continuous integral equation. This is a linear pathwise isometry with continuous wave trajectories for all initial states.

Let \(D(g,0)>0\) be the annealed *total mean-square-displacement* coefficient of [1, Eq. (1.4)] with \(\lambda=0\); thus the source Gaussian heat profile \(G_t\) has per-coordinate variance \(D(g,0)t/d\).

**Theorem 1 (source Conjecture 1.3 with \(\lambda=0\) and smooth v).** For \(g>0,\lambda=0,v\in C^\infty(\mathbb T)\) real nonconstant, on one probability-one event of all the circle Brownian motions, simultaneously for every normalized \(\psi_0\in\ell^2(\mathbb Z^d)\) and every A<∞,
\[
 \sup_{0\le t\le A}d_{\rm BL}(\mu_{T,t},G_t)\longrightarrow0
                                  \quad (T\to\infty).
\tag{2}
\]
In particular the weak convergence of every individual unaveraged wave intensity holds with the source's time-uniform interpretation. We do not identify a new annealed diffusion coefficient; it is exactly the already proved \(D(g,0)\) in [1].

**Theorem 2 (collision delocalization, including static disorder).** Under the full model (1), allowing \(\lambda\ge0\) and bounded real piecewise continuous v of positive Haar variance, for each compactly supported normalized state (or \(\ell^1\cap\ell^2\) state),
\[
 \int_0^T\mathbb EI(t)\,dt
  \le C_{\psi_0}
 \begin{cases}
  \sqrt T,&d=1,\\
  1+\log T,&d=2,\\
  1,&d\ge3,
 \end{cases}\qquad T\ge2 .
\tag{3}
\]
Here \(\mathbb E\) averages both the static and dynamic environment as in [1]. Consequently for almost every static/dynamic sample and every normalized \(\ell^2\) initial state,
\[
 \frac1T\int_0^T I(t)\,dt\longrightarrow0.
\tag{4}
\]
The latter holds simultaneously for all initial states. For \(d\ge3\) and any fixed \(\ell^1\cap\ell^2\) initial state, the full time integral of I is finite almost surely and in expectation. These statements do not establish the quenched diffusive spatial shape with static disorder, but rule out a persistent time-proportion of concentrated wave intensity. In particular by \(\sum_{x\in F}|\psi_t(x)|^2\le |F|^{1/2}I(t)^{1/2}\), the time-average occupation of every fixed finite-size region tends to zero even if the region's location is allowed to depend on the sample and t, provided its cardinality remains uniformly bounded.

The proof of Theorem 2 adapts the two-copy approach in [2] (diagonal *white-noise* potential) to the actual colored model with static disorder. Theorem 1 then uses the non-static augmented one-copy corrector, which is genuinely different from the white-noise Itô Hamiltonian corrector of [2]. Source and current priority are discussed in §8.

## 2. Common colored noise: two-copy augmented generator

We prove (3) first for \(\psi_0=\delta_0\). Use the symmetric occupation basis \(\mathcal X\) of multisets \(a=\{x,y\}\), as in [2, §3]. Let \(n_z(a)\) be the occupation count, and \(H_2\) the two-copy unit-nearest-neighbor hopping. Its nonzero nearest occupation move coefficients are 1 or \(\sqrt2\), with degree uniformly bounded in d. The static and colored potentials in this basis are the diagonal sums
\[
 U_\omega(a)=\sum_z n_z(a)U_\omega(z),\qquad
 V_\alpha(a)=\sum_z n_z(a)v(\alpha_z).
\]
The two factors of \(\Psi_t=\psi_t\otimes\psi_t\) experience the same environment, and no temporal independence of the copies is assumed. The conditional averaged matrix is
\[
 R_t(\omega,\alpha;a,b)
   =\mathbb E[\Psi_t(a)\overline{\Psi_t(b)}\mid\omega,\alpha(t)=\alpha].
\]
Let \(B\ge0\) be minus the generator of the product of independent circle Brownian motions; for smooth cylinder functions \(B=-\frac12\sum_z \partial_{\alpha_z}^2\). Its stationary measure \(\mathbb P_\alpha\) is product Haar measure, and
\[
 \langle f,B f\rangle=\tfrac12\|\nabla_\alpha f\|_2^2,\quad
 B\ge b_* I\text{ on the orthogonal complement of environment constants}
\tag{5}
\]
for some \(b_*>0\), by one-circle Fourier decomposition and tensorization (the gap is \(2\pi^2\) for the unit circle convention). These assertions apply also for Hilbert-valued functions by expansion into components; the product operator is the self-adjoint closure of the cylinder form.

The exact augmented forward equation for R is
\[
 \partial_t R=-B R-i[H_2,R]
       -i\lambda(U_\omega(a)-U_\omega(b))R_{ab}
       -ig(V_\alpha(a)-V_\alpha(b))R_{ab}.
\tag{6}
\]
To justify it, test a matrix entry against a smooth bounded cylinder function of \(\alpha(t)\), and an arbitrary bounded static-environment test, apply Itô to their product with \(\Psi_t(a)\overline{\Psi_t(b)}\). The wave entries evolve by the bounded Hamiltonian integral equation and hence are absolutely continuous in time; there is no quadratic covariation with the environmental Brownian part. Product Haar reversibility of B moves the environment generator onto R, giving (6). The conditional matrix is Hilbert–Schmidt with expected squared norm at most one (conditional Jensen applied to the norm-one pure two-copy density). Equation (6) thus identifies it with the unique mild \(L^2(\omega,\alpha;\ell^2(\mathcal X^2))\) solution: the positive self-adjoint generator B plus the bounded skew-adjoint commutator and multiplication is a maximal dissipative bounded perturbation, and weak solutions against its cylinder/finite-matrix core agree by the semigroup duality. One can also justify uniqueness by the Duhamel formula against the contraction \(e^{-tB}\) followed by the usual bounded-perturbation iteration. This equation remains valid for piecewise continuous bounded v: multiplication is bounded on the coefficient space and the wave integral equation uses its measurable values on Brownian paths.

As in [2], we quotient simultaneous translations of the two occupation indices, **also translating the environmental coordinates**. Write \(\tau_x\xi\) for the shifted environment, \((\tau_x U)_z=U_{z+x},(\tau_x\alpha)_z=\alpha_{z+x}\), and \(\mathcal O=(\mathcal X\times\mathcal X)/\mathbb Z^d\). Choose one representative (a,b) per orbit. The appropriate map on absolutely summable coefficient families is
\[
 (\mathfrak Q R)(\xi;[a,b])=\sum_x
                  R(\tau_{-x}\xi;a+x,b+x).
\tag{7}
\]
Representatives are fixed throughout; changing one by a translation corresponds to a unitary shift of the corresponding environment-function coordinate, so there is no ambiguity after fixing them. The \(-x\) convention ensures that a potential at physical site \(z+x\) in that term is \(v(\alpha_z)\) in the relative environment. The sums are rigorous in the Banach space \(\ell^1(\mathcal X^2; L^2(\mathbb P_\omega\otimes\mathbb P_\alpha))\): (6) acts there by the contraction environment semigroup plus a bounded finite-degree hopping matrix and bounded potential multiplier. The initial single diagonal occupation entry lies in that Banach space; its mild solution there embeds into the Hilbert solution just established. The orbit sum (7) converges absolutely in environmental \(L^2\), and the bounded terms and environment semigroup intertwine by finite-neighbor reindexing and environmental shift commutation. Thus the orbit-evolved vector is a well-defined Hilbert evolution on
\[
 \mathscr H_2=L^2(\mathbb P_\omega\otimes\mathbb P_\alpha;
                                    \ell^2(\mathcal O))
\]
with generator \(L_2=-B+A\), where A is the sum of bounded skew Hamiltonian hopping (with unitary shifts of the environment due to the quotient representatives), the imaginary static multiplication and the imaginary dynamic multiplication. Skew-adjointness of hopping in the quotient follows as in [2] by reversing each finite-degree orbit edge and applying the inverse environment shift. The product environment measure is shift invariant, so these shifts are unitary. The action is free on pairs of finite nonempty occupations; hence coefficients are neither duplicated nor lost on reversal. All terms are bounded, except the self-adjoint B, which acts diagonally in the occupation coordinate. Hence \(L_2\) is maximal dissipative and its semigroup is contractive.

Let \(\eta\) be the diagonal collision orbit \([\{0,0\},\{0,0\}]\), with constant environment function 1. The orbit initial condition is exactly \(\eta\). The collision expectation is therefore
\[
 \langle\eta,e^{tL_2}\eta\rangle
 =\mathbb E_{\omega,\alpha}\sum_x R_t(\tau_{-x}\xi;\{x,x\},\{x,x\})
 =\mathbb E I(t)\ge0.
\tag{8}
\]
The second equality uses shift invariance of the environment integration term by term; absolute environmental \(L^2\) convergence of (7) justifies that interchange. This is the analog of [2, Eq. (10)] for the actual colored/noisy potential.

## 3. Two Schur complements yield the colored-model collision estimate

Let \(P_{\rm dyn}\) be dynamic environment averaging (conditional on static \(\omega\) and the occupation orbit) and \(Q_{\rm dyn}=I-P_{\rm dyn}\). On \(\operatorname{Ran}Q_{\rm dyn}\), B has its positive spectral gap (5). The hopping and static part of A preserve both subspaces, since their environment shifts commute with dynamic averaging. The only off-block term is the dynamic multiplication
\(-ig(V_\alpha(a)-V_\alpha(b))\). Its mean is zero for every (a,b), because the difference of the occupation counts sums to zero. Thus on \(\operatorname{Ran}P_{\rm dyn}\), \(P_{\rm dyn} A P_{\rm dyn}=A_{\rm st}\), the bounded static-environment/hopping operator. The coupling
\[
 U=Q_{\rm dyn} A P_{\rm dyn}
\]
is exactly multiplication by the imaginary potential difference. It vanishes on diagonal occupation orbits \(a=b\). On every off-diagonal orbit \(a\ne b\), writing \(c_z=n_z(a)-n_z(b)\), the dynamic variables are independent and \(\sum_z c_z=0,\ \sum_z c_z^2\ge2\); at most four sites occur. Hence
\[
 \|U f\|^2=g^2\operatorname{Var}(v)\sum_{[a,b]}
                      \Big(\sum_z c_z^2\Big)\,
                      \| f(\cdot;[a,b])\|_{L^2(\omega)}^2 ,
\tag{9}
\]
which is uniformly comparable to the squared norm of its off-diagonal occupation part. The upper bound is uniform because the counts never exceed 2.

For \(0<s\le1\) let
\(K_s=s+B_Q-Q_{\rm dyn}A Q_{\rm dyn}\) on the dynamic mean-zero subspace with domain that of \(B_Q\). This operator and its adjoint have real part ≥\(b_* I\), so its inverse exists with norm at most \(1/b_*\) (closed range from the lower bound and dense range by the adjoint inequality; it is closed as bounded perturbation of B). Although B is unbounded, the following uniform lower bound holds for the relevant coupling:
\[
 \operatorname{Re}\langle U f,K_s^{-1}U f\rangle
                 \ge c\|P_{\rm off}f\|^2,
                    \qquad f\in\operatorname{Ran}P_{\rm dyn},
\tag{10}
\]
where \(P_{\rm off}\) projects to unequal occupations. Here is a direct form-domain proof that also covers piecewise continuous v. Choose a real smooth circle function w with \(\operatorname{Cov}(w,v)>0\); this exists by density of smooth functions in \(L^2(\mathbb T)\) and \(\operatorname{Var}(v)>0\). Define \(U_w\) as the same imaginary multiplication coupling with w in place of v (and the same g). For \(x=U f\), \(y=K_s^{-1}x\), \(x'=U_w f\), independence gives
\(\operatorname{Re}\langle x',x\rangle
 \ge c_0\|P_{\rm off}f\|^2\) by the covariance calculation in (9).
Also
\[
 \|x'\|+\|B_Q^{1/2}x'\|\le C\|P_{\rm off}f\|
\]
by the smooth derivative norm of w and the at most four-site difference. Since \(x'=0\) on diagonal orbits, all norms are controlled by the off-diagonal part. As \(y\in\operatorname{Dom}B_Q\),
\[
 \begin{split}
 c_0\|P_{\rm off}f\|^2
 &\le|\langle x',K_sy\rangle|\\
 &\le \|B_Q^{1/2}x'\|\|B_Q^{1/2}y\|
       +(1+\|A\|)\|x'\|\|y\|\\
 &\le C\|P_{\rm off}f\|\ \|B_Q^{1/2}y\|,
 \end{split}
\]
using the gap in the last step. Since
\(\operatorname{Re}\langle x,K_s^{-1}x\rangle
 =s\|y\|^2+\|B_Q^{1/2}y\|^2\), (10) follows, with the case \(P_{\rm off}f=0\) immediate. The bounded-operator upper estimate is also uniform by (9) and the inverse norm.

Eliminate the dynamic mean-zero part of \(u=(s-L_2)^{-1}\eta\). The projected equation on \(f=P_{\rm dyn}u\) is
\[
 (s-A_{\rm st}+S_s)f=\eta,\qquad S_s=U^*K_s^{-1}U .
\tag{11}
\]
The sign is fixed by skew-adjointness of A. The Schur operator \(S_s\) is uniformly bounded, is supported on the off-diagonal occupation subspace on both sides (since \(U\) annihilates the diagonal), and its real part dominates cI there by (10). Now split \(P_0\) diagonal occupations and \(Q_0=1-P_0\) within the dynamic-constant Hilbert space \(L^2(\omega;\ell^2(\mathcal O))\). We have \(P_0 A_{\rm st}P_0=0\): the static potential difference vanishes on the diagonal, and a hopping commutator sends diagonal entries to off-diagonal entries. The second block
\[
 K'_s=s+S_s-Q_0 A_{\rm st}Q_0
\]
on \(Q_0\) has real part uniformly positive and uniformly bounded norm by (10),(11); hence invertible with uniformly bounded inverse and uniformly positive inverse real part, by the same bounded accretive argument of [2, §4]. Put \(U_0=Q_0 A_{\rm st}P_0\) and \(f_0=P_0 f\). Eliminating \(Q_0 f\) gives
\[
 (sI+U_0^*(K'_s)^{-1}U_0)f_0=\eta ,
 \qquad
 E_s:=\operatorname{Re}\langle\eta,u\rangle
 \ge s\|f_0\|^2+c\|U_0 f_0\|^2 .
\tag{12}
\]
The scalar product with η lives in the diagonal dynamic-constant space, so all eliminated components are orthogonal to it.

A diagonal orbit corresponds to relative displacement \(r\) up to reversal; denote \(\bar f_0(r)=\mathbb E_\omega f_0([\,\{0,r\},\{0,r\}\,];\omega)\), with even extension to all r. If the representatives for these diagonal occupations differ by shifts, this average is unambiguous by stationarity. For each nearest-neighbor directed occupation move a→b, the off-diagonal entry \(U_0 f_0\) is, up to phase and its nonzero hopping coefficient, the difference of the two diagonal fields evaluated with their appropriate static shifts. Each such entry has expected square at least the square of the difference of their environmental means, by Jensen and stationarity of the shifted argument. Taking all occupation moves \((\{0,r\},\{0,r+e\})\) and using the same bounded-multiplicity orbit count as [2, Eq. (11)], we obtain
\[
 \|U_0 f_0\|^2\ge c\sum_{r,e}
              |\bar f_0(r+e)-\bar f_0(r)|^2,\qquad
 \|f_0\|^2\ge\tfrac12\|\bar f_0\|_{\ell^2(\mathbb Z^d)}^2 .
\tag{13}
\]
This is exactly where the static disorder is averaged in the collision estimate; no static-environment spectral gap is assumed. Finally \(\langle\eta,u\rangle=\bar f_0(0)\) is real and nonnegative by its physical Laplace representation (8). Apply the lattice Fourier point-evaluation bound of [2, §4] to (12),(13):
\[
 0\le \int_0^\infty e^{-st}\mathbb E I(t)\,dt
       =\bar f_0(0)\le C F_d(s),\quad
 F_d(s)=\int_{[-\pi,\pi]^d}\frac{d\theta}{(2\pi)^d}
                     \frac1{s+\sum_j(1-\cos\theta_j)}.
\tag{14}
\]
Indeed \(|\bar f_0(0)|^2\le CF_d(s)E_s\) by (12),(13), and its equality to \(E_s\) proves (14). Integrating the elementary radial behavior near zero gives the three dimension-dependent bounds of (3) for a delta initial wave, using \(\int_0^T\mathbb EI\le e\int_0^\infty e^{-t/T}\mathbb EI\). The linear superposition and weighted Cauchy–Schwarz argument of [2, §4] extends this to \(\ell^1\) initial data, since the full noise law including static disorder is spatially stationary. For compact initial data, Markov's inequality and Borel–Cantelli along dyadic T prove almost-sure \(T^{-1}\int_0^T I\to0\), and nonnegativity interpolates between dyadics. The isometry estimate
\(\sum_x\big||\psi_t|^2-|\varphi_t|^2\big|\le2\|\psi_0-\varphi_0\|\)
implies the corresponding Lipschitz bound (with factor at most two further) for I, since populations lie in [0,1]. A countable dense compact-state approximation thus proves (4) simultaneously for all normalized \(\ell^2\) states. For d≥3 the total time integral of I has finite expectation by (3) and monotone convergence, hence is finite almost surely. This proves Theorem 2 completely.

## 4. One-copy Fourier fibers and augmented gap without the static potential

For the rest of the proof set \(\lambda=0\), \(v\in C^\infty(\mathbb T)\). On \(\mathscr H_1=L^2(\mathbb P_\alpha;\ell^2(\mathbb Z^d))\), a function \(f(\alpha,r)\) represents the Fourier-fiber observable
\[
 O_k^f(\alpha)_{x,x+r}=e^{ik\cdot x} f(\tau_x\alpha,r).
\tag{15}
\]
For bounded cylinder coefficients of finite r support it is a bounded operator. The environmental generator together with the Heisenberg Hamiltonian commutator induces
\[
 \mathcal L_k=-B+\mathcal A_k,\quad
 \mathcal A_k f(\alpha,r)=i\sum_{|e|_1=1}
 [e^{ik\cdot e}f(\tau_e\alpha,r-e)-f(\alpha,r-e)]
     +ig(v(\alpha_0)-v(\alpha_r))f(\alpha,r).
\tag{16}
\]
This follows by direct multiplication of \(H O\) and \(O H\) and the diagonal potential difference. For real k the shifted operators \(f(\tau_e\alpha,r-e)\) are unitary with adjoints the shifts \(-e\); their phased sum is symmetric, as is the unshifted hopping sum and real potential multiplication. Hence \(\mathcal A_k\) is bounded skew-adjoint, and \(S_t^{(k)}=e^{t\mathcal L_k}\) is contractive. The k dependence is analytic in bounded-operator norm. This does not assert a spectral gap in the presence of static disorder.

Put \(f_*(\alpha,r)={\bf1}_{r=0}\) independent of the environment; both \(\mathcal L_0 f_*=\mathcal L_0^*f_*=0\). Let P be projection onto environment constants, Q its complement. Because the static potential is absent, P functions depend only on r; at k=0 the hopping sums cancel on P, the mean of the potential difference vanishes, and \(P\mathcal A_0P=0\). The coupling
\[
 K=Q\mathcal A_0P:\ p(r)\mapsto ig(v(\alpha_0)-v(\alpha_r))p(r)
\tag{17}
\]
on P vectors orthogonal to \(f_*\) obeys \(\|Kp\|^2=2g^2\operatorname{Var}(v)\|p\|^2\); also \(BK\) is bounded P→Q because v has bounded second derivative and only two environment coordinates occur. These facts give a true augmented gap:
\[
 \|S_t^{(0)} f\|_{\mathscr H_1}\le C e^{-ct}\|f\|_{\mathscr H_1}
                              \quad(f\perp f_*).
\tag{18}
\]
For proof write \(f(t)=p+q\), with \(p=Pf\) orthogonal to \(f_*\), \(q=Qf\). Then \(\dot p=P\mathcal A_0Q q,\ \dot q=-Bq+Q\mathcal A_0Qq+Kp\). For small \(\epsilon>0\) use the equivalent squared norm
\(\mathcal M(f)=\|f\|^2-\epsilon\operatorname{Re}\langle Kp,q\rangle\).
The squared norm derivative is \(-2\langle q,Bq\rangle\). The cross derivative equals \(\|Kp\|^2\) plus terms bounded by \(C\|q\|^2+C\|p\|\|q\|\): the term involving \(\dot p\) is quadratic in q; the B pairing moves B to Kp using its bounded BK norm; all remaining operators are bounded. With the environment gap (5),
\[
 \dot{\mathcal M}\le-2b_*\|q\|^2-\epsilon c_1\|p\|^2+
                               \epsilon C(\|q\|^2+\|p\|\|q\|).
\]
Young's inequality and a small enough \(\epsilon\) give \(\dot{\mathcal M}\le-c_2\mathcal M\). The calculation holds first on the generator domain because \(Kp\in\operatorname{Dom}B\) with bounded BK, then extends by density and semigroup continuity. This proves (18). In the static-disorder model the P space instead includes arbitrary environment-dependent r=0 fields, annihilated by K, so this argument does not extend there.

## 5. Local high-moment augmented correctors

Write \(|\cdot|\) for lattice \(\ell^1\) distance. For p≥2 and \(\eta\ge0\) define
\[
 \|f\|_{p,\eta}=\left\|\left(\sum_r e^{2\eta|r|}|f(\alpha,r)|^2
                         \right)^{1/2}\right\|_{L^p(\mathbb P_\alpha)},\quad
 \|\nabla f\|_{p,\eta}=\left\|\left(\sum_{r,z}e^{2\eta(|r|+|z|)}
                   |\partial_{\alpha_z} f(\alpha,r)|^2\right)^{1/2}\right\|_p .
\tag{19}
\]
Derivatives are product-circle weak derivatives. These spaces admit smooth finite-cylinder, finite-r approximants: conditional expectation onto finitely many environment coordinates commutes with retained derivatives and annihilates discarded derivatives, and converges by vector-valued martingale approximation and the summable tails. Truncation in r and heat smoothing on the retained circles finish the approximation. The same holds with the B-image norm because B commutes with these approximations.

**Weighted propagation.** For any p≥2, \(\eta>0\),
\[
 \|S_t^{(0)}f\|_{p,2\eta}+\|\nabla S_t^{(0)}f\|_{p,\eta}
 \le C_\eta e^{C_\eta t}
             (\|f\|_{p,2\eta}+\|\nabla f\|_{p,\eta}).
\tag{20}
\]
The heat semigroup is contractive in each weighted coefficient norm by Jensen for the Hilbert norm and commutes with derivatives. Hopping shifts r by a unit, changing the coefficient weight by a bounded factor; environmental translation preserves the measure. On derivative families the shifted hopping also translates z by a unit, and so is bounded in the weighted derivative norm. Multiplication by \(v(\alpha_0)-v(\alpha_r)\) is bounded; its derivative has extra terms only at z=0 or z=r and is thus controlled by \(\|f\|_{p,2\eta}\), since \(e^{\eta(|r|+|z|)}\le e^{2\eta|r|}\) there. Apply Duhamel in the coefficient and derivative-family equations and use Gronwall. Smooth finite-cylinder initial data and the bounded-perturbation Duhamel series justify this differentiation: each finite iteration has finite dependency support and the stated weighted estimates give convergence in the closed derivative spaces. No estimate grows with the number of retained environment coordinates.

**Unweighted smoothing and decay.** The one-circle heat semigroup satisfies the classical logarithmic Sobolev inequality and hypercontractivity, and these tensorize to the product [3]. In particular for every p≥2 it maps \(L^2\to L^p\) with norm one after a fixed time \(t_p\), via the exponent curve \(p(t)-1=e^{c_{\rm LS}t}\). It holds also in the vector-valued \(L^p(\ell^2)\) norm by \(\|e^{-tB}f\|\le e^{-tB}\|f\|\) pointwise and scalar hypercontractivity. On these unweighted spaces the perturbation \(\mathcal A_0\) is bounded with a single constant for all exponents 2≤q<∞ (finite shifts are isometries, and multiplication bounded). Apply the Trotter product \((e^{-tB/n}e^{t\mathcal A_0/n})^n\), changing exponent after each heat factor according to its hypercontractive curve; all bounded factors contribute at most \(e^{Ct}\). Strong \(L^2\) convergence from the bounded-perturbation product formula and Fatou on an almost-everywhere Hilbert-norm convergent subsequence show that \(S_{t_p}^{(0)}\) maps \(L^2\to L^p\) with finite norm. By (18),
\[
 \|S_t^{(0)}f\|_{p,0}\le C_p e^{-ct}\|f\|_{2,0}
                       \quad (t\ge t_p,\ f\perp f_*).
\tag{21}
\]
Finite-time \(L^p\) growth is bounded by \(e^{Ct}\).

The dimension-free heat gradient estimate is
\[
 \|\nabla e^{-sB}f\|_{p,0}\le s^{-1/2}\|f\|_{p,0}.
\tag{22}
\]
For a finite-cylinder Hilbert-valued f the derivative in z equals \(s^{-1}\mathbb E[W_z(s) f(\alpha+W(s))]\) using the Gaussian kernel lifted periodically; the variables \(W_z(s)/\sqrt{s}\) form an orthonormal family in the increment probability. Bessel's inequality, expanded in Hilbert components and summed, bounds the pointwise squared full gradient norm by \(s^{-1}e^{-sB}\|f\|_{\ell^2}^2\). Taking \(L^{p/2}\) and density proves (22), without a dimension-dependent factor. Apply it to the Duhamel formula
\(S_1^{(0)}f=e^{-B}f+\int_0^1 e^{-(1-s)B}\mathcal A_0S_s^{(0)}f\,ds\);
the integral kernel \((1-s)^{-1/2}\) is integrable and \(\mathcal A_0\) is bounded on \(L^p\). Hence \(\|\nabla S_1^{(0)}f\|_{p,0}\le C_p\|f\|_{p,0}\). The closed weak derivative allows differentiation under this Bochner integral. Combining with (21) gives unweighted gradient exponential decay for \(t\ge t_p+1\) on \(f_*\)-orthogonal data.

**Localized inverse.** Suppose \(f\perp f_*\) with the two right side norms of (20) finite for some p,η. Interpolate (20) with the decaying unweighted estimates: pointwise Hölder on weighted square sums then Hölder in \(L^p\) yields
\(\|h\|_{p,\theta a}\le\|h\|_{p,0}^{1-\theta}\|h\|_{p,a}^\theta\)
for \(0<\theta<1\), and likewise in derivative-family norm. Choose \(\theta\) sufficiently small that the resulting exponent is negative. For some \(\eta'>0\),
\[
 \|S_t^{(0)}f\|_{p,2\eta'}+\|\nabla S_t^{(0)}f\|_{p,\eta'}
                 \le C_f e^{-c't}\quad(t\ge t_p+1).
\tag{23}
\]
Thus the inverse \(\mathcal R_0 f=\int_0^\infty S_t^{(0)}f\,dt\) has these strictly positive localized coefficient and derivative norms, solves \(\mathcal L_0\mathcal R_0f=-f\) and is orthogonal to \(f_*\). The generator identity follows from the finite-time semigroup-integral identity, norm convergence and closedness. Since \(\operatorname{Dom}\mathcal L_0=\operatorname{Dom}B\), \(B\mathcal R_0 f=\mathcal A_0\mathcal R_0 f+f\) also belongs to the weighted coefficient space. In particular we have actual B-graph and gradient regularity of the correctors. The exponent may become smaller at each use; only finitely many uses are needed. No uniform in p rate or exponent is claimed.

## 6. Perturbed Fourier observable and stochastic estimates

### 6.1 Construction

Expand the bounded perturbation of (16) as
\[
 \mathcal L_k=\mathcal L_0+\sum_j k_j L_j+
                           \tfrac12\sum_{jl}k_j k_l L_{jl}+O(|k|^3).
\tag{24}
\]
The derivatives are finite sums of the same shifts with fixed coefficients; the Taylor remainder bounds hold in all the fixed weighted coefficient and derivative-family norms by their shift bounds. \(L_j f_*\) is a finite-r supported environment-constant field off r=0, so orthogonal to \(f_*\). Fix \(p>4d+4\), and define
\[
 f_j=\mathcal R_0(L_j f_*),\qquad
 h_{jl}=L_j f_l+\tfrac12 L_{jl}f_*,
 \quad c_{jl}=\langle f_*,h_{jl}\rangle,\qquad
 f_{jl}=\mathcal R_0(h_{jl}-c_{jl} f_*).
\tag{25}
\]
There are no mean-solvability issues: the two input types are orthogonal to \(f_*\) and the first is localized; shifts preserve localization of the first correctors, so (23) applies again to the second source after subtraction of the constant term. Thus all \(f_j,f_{jl}\), their B-images and their gradients have finite weighted \(L^p\) norms at a common \(\eta>0\), and belong to the generator domain as needed.

Let \(F_k=f_*+\sum_j k_j f_j+\sum_{jl}k_j k_l f_{jl}\) and \(b(k)=\sum_{jl}k_jk_l c_{jl}\). Ordered j,l are summed intentionally. Since \(\mathcal L_0f_j=-L_j f_*\) and \(\mathcal L_0 f_{jl}=-h_{jl}+c_{jl}f_*\), (24) cancels all nonconstant terms through second order:
\[
 \mathcal L_k F_k=b(k)F_k+R_k,\qquad
                    \|R_k\|_{p,\eta}\le C|k|^3 \quad(|k|\le1).
\tag{26}
\]
The surviving \(b(k)f_*\) differs from \(b(k)F_k\) by order |k|³, and remaining terms have that bound from (24) and the finite family of localized correctors. Also \(F_k-f_*\), its B-image and gradient have weighted norms at most \(C|k|\). Dissipativity of \(\mathcal L_{\epsilon k}\), (26) and \(F_{\epsilon k}\to f_*\) imply \(\operatorname{Re}b(k)\le0\): divide the real pairing by \(\epsilon^2\) and let \(\epsilon\downarrow0\). We will identify the quadratic coefficient by the already-proved annealed theorem, rather than assume its precise value.

### 6.2 Deterministic wave tails and random coefficient envelopes

Fix compactly supported normalized \(\psi_0\) and a horizon A>0. The finite-range hopping gives the pathwise exponential propagation bound for any fixed small \(a>0\),
\[
 \|e^{a|x|}\psi_s\|_{\ell^2}\le C_{\psi_0,a}e^{C_a s}.
\tag{27}
\]
Indeed conjugate the hopping by bounded truncated exponential weights; neighbor ratios are at most e^a, and the real diagonal potential commutes with the weight and contributes zero to the squared-weighted-norm derivative. Gronwall and monotone convergence in the truncation prove (27) uniformly over environment paths. For scale T≥2 choose \(R_T=K_A T\) large enough and \(w_T(x)=e^{a(|x|-R_T)_+}\). Then
\[
 \|w_T\psi_s\|_2\le C,\quad
 \|(w_T-1)\psi_s\|_2\le C e^{-cT}\qquad(0\le s\le AT).
\tag{28}
\]
The latter inequality follows by bounding it by \(e^{-aR_T}\|e^{a|x|}\psi_s\|_2\).

For a coefficient field F of finite weighted norm, define the instantaneous random envelope
\[
 M_F(s,T)=\sup_x w_T(x)^{-1}
          \left(\sum_r e^{2\eta|r|}|F(\tau_x\alpha(s),r)|^2\right)^{1/2}.
\]
By stationarity of the environment and the bound \(\sum_x w_T(x)^{-p}\le C_A T^d\),
\[
 \mathbb E M_F(s,T)^p\le C_A T^d\|F\|_{p,\eta}^p.
\tag{29}
\]
This just bounds the supremum's pth power by the weighted site sum. The same estimate holds for the derivative family with norm \(\|\nabla F\|_{p,\eta}\) using the extra derivative-site weights in (19). There is no conditioning on the wave, so (29) does not assert an independence that could fail due to ψ's dependence on the environmental history.

We also need the supremum of the endpoint corrector over \(0\le s\le AT\). If F,BF and its gradient have the stated weighted norms, stationarity and the unit-time Hilbert-valued Itô estimate give
\[
 \mathbb E\sup_{s\in[n,n+1]}
    \left(\sum_r e^{2\eta|r|}|F(\alpha(s),r)|^2\right)^{p/2}
 \le C_p(\|F\|_{p,\eta}^p+\|BF\|_{p,\eta}^p+
                              \|\nabla F\|_{p,\eta}^p).
\tag{30}
\]
For smooth finite cylinders use the Itô equation of the circle Brownian motion with drift \(-BF\) and gradient noise coefficient in the weighted r-Hilbert space. Jensen bounds the unit-time drift integral, and Hilbert-valued Burkholder–Davis–Gundy plus Jensen bounds the martingale supremum by the stationary gradient norm. For general F in these spaces, approximate F, BF and gradient simultaneously by the graph-norm approximations after (19); (30) for differences yields a continuous Hilbert-valued version of the evaluated process and passes the identity and estimate. The extra z weights in the gradient norm only strengthen the ordinary weighted-r Hilbert–Schmidt norm in this estimate. Taking the maximum over x with \(w_T(x)^{-1}\), and over \(O(1+AT)\) unit intervals, gives
\[
 \mathbb E\sup_{s\le AT} M_F(s,T)^p\le
 C_{A,p} T^{d+1}
       (\|F\|_{p,\eta}^p+\|BF\|_{p,\eta}^p+\|\nabla F\|_{p,\eta}^p).
\tag{31}
\]
All envelopes are measurable via the countably many shifts and continuous coefficient-process versions. These estimates avoid any assumption of an essential supremum of the environment-dependent corrector over the infinite spatial lattice.

### 6.3 Corrector evaluation, stochastic terms and error

Define the corrected random Fourier observable along the wave by
\[
 Z_t^k=\sum_{x,r}e^{ik\cdot x}
             \overline{\psi_t(x)}\psi_t(x+r)F_k(\tau_x\alpha(t),r).
\tag{32}
\]
For any kernel F in its place, the absolute sum at a finite-horizon time s is bounded by
\[
 M_F(s,T)\sum_r e^{-\eta|r|}
       \|w_T\psi_s\|_2\|\psi_s\|_2\le C M_F(s,T),
\tag{33}
\]
by (28), so all such evaluations are well-defined in the indicated stochastic versions.

The actual Itô formula for (32) is
\[
 dZ_t^k=b(k)Z_t^kdt+r_t^kdt+d\mathcal M_t^k ,
\tag{34}
\]
where \(r_t^k\) is the evaluation (32) with \(R_k\), and the Brownian coefficient at site z is
\[
 m_z(t)=\sum_{x,r}e^{ik\cdot x}
     \overline{\psi_t(x)}\psi_t(x+r)
                 (\partial_{\alpha_{z-x}}F_k)(\tau_x\alpha(t),r).
\tag{35}
\]
Indeed for smooth finite-cylinder, finite-r coefficients this is Itô's product rule and (16); there is no cross variation with the wave, which follows the time-integrated colored Hamiltonian. First truncate the sum in x, apply the formula, then let the x cutoff grow: the deterministic exponential wave bound (27) and the moment envelopes ensure convergence of all omitted terms, including the hopping commutators with shifted x. The martingale coefficient sum is square summable by the estimate below. Next approximate F_k in its coefficient, B-image, and gradient norms as in (30). Equations (29)–(33) for differences give convergence of the observables uniformly in time in \(L^2\), and convergence of integrated drift by the generator-graph approximation and bounded shift terms of (16). The gradient norm convergence gives the martingale convergence by the stochastic isometry and maximal inequality with the estimate below (or just its bound with \(I\le1\)). Thus these same arguments justify the limiting exact formula (34)–(35), using (26) for its drift.

For the quantitative martingale bound, write \(M_\nabla(s,T)\) for the derivative-envelope version of (29) applied to \(F_k\). Since the \(f_*\) part has zero derivative, its pth moment is at most \(C |k|^p T^d\). Bounding (35) pointwise gives
\[
 |m_z(s)|\le M_\nabla(s,T)\sum_{x,r}
         w_T(x)e^{-\eta(|r|+|z-x|)}
                     |\psi_s(x)\psi_s(x+r)|.
\]
By the \(\ell^1\) spatial convolution inequality in z and summing the exponential relative-shift weights, followed by (28),
\[
 \begin{split}
 \Big(\sum_z |m_z(s)|^2\Big)^{1/2}
 &\le C M_\nabla(s,T)\sum_r e^{-\eta|r|}
     \| w_T(x)\psi_s(x)\psi_s(x+r)\|_{\ell^2_x}\\
 &\le C M_\nabla(s,T)(I(s)^{1/2}+e^{-cT}).
 \end{split}
\tag{36}
\]
For the last inequality the unweighted product norm is bounded by \(I(s)^{1/2}\) using Cauchy–Schwarz on the translated populations; the extra weighted part is bounded by \(\|(w_T-1)\psi_s\|_2\sup|\psi_s|\le Ce^{-cT}\). This also justifies the stochastic sum. It is the pointwise use of the same-trajectory collision variable, not a factorization of joint environment/wave expectations.

Hölder with p/2 and its conjugate, \(I\le1\), (29), and (3) now yield
\[
 \begin{split}
 \mathbb E\int_0^{AT}\sum_z |m_z(s)|^2ds
 &\le C|k|^2 T^{2d/p}
           \left[\int_0^{AT}(\mathbb EI(s))^{1-2/p}\,ds
                                        +T e^{-cT}\right]\\
 &\le C|k|^2 T^{1/2+(2d+1)/p}.
 \end{split}
\tag{37}
\]
For the last line use Jensen in time and the worst-dimensional collision bound \(\int_0^{AT} EI\le C\sqrt T\) (absorbing constants at small AT). The exponent is \(2d/p+2/p+(1/2)(1-2/p)\). Thus correlations between ψ and the current environment cost only an arbitrarily small power by high moments.

For the residual from (26), (29),(33) and Cauchy–Schwarz in time give
\[
 \mathbb E\Big(\int_0^{AT}|r_s^k|ds\Big)^2
                            \le C |k|^6 T^{2+2d/p}.
\tag{38}
\]
For the endpoint corrector difference between (32) and the ordinary characteristic, use the evaluation of \(F_k-f_*\), its \(O(|k|)\) coefficient/generator/gradient bounds and (31),(33). This gives
\[
 \mathbb E\sup_{s\le AT}
 |Z_s^k-\langle\psi_s,D_k\psi_s\rangle|^2
                        \le C |k|^2 T^{2(d+1)/p},
 \quad D_k(x)=e^{ik\cdot x}.
\tag{39}
\]
All bounds are uniform for \(|k|\le1\), T≥2, with the fixed p,A,initial state and model parameters. These are the uniform stochastic estimates, including the random corrector endpoints, needed for almost-sure rather than merely annealed convergence.

### 6.4 Identification of the macroscopic coefficient

Set \(k=\theta/\sqrt T\). Since \(\operatorname{Re}b(k)\le0\) and \(|b(k)|\le C|k|^2\), integration by parts in the martingale convolution gives
\[
 \sup_{t\le A}\left|\int_0^{Tt}e^{b(k)(Tt-s)}d\mathcal M_s^k\right|
            \le(1+C A|\theta|^2)\sup_{s\le AT}|\mathcal M_s^k|.
\]
The drift convolution is bounded by its absolute integral. Apply Doob's inequality to (37), then (38),(39). The compact initial characteristic differs from one by \(O_{\psi_0}(|k|)\), and the initial corrected-value discrepancy is included in (39). Because \(Tb(k)=b(\theta)\) exactly, the result is, for some \(\varepsilon>0\) and finite m,
\[
 \mathbb E\sup_{0\le t\le A}
      |\widehat\mu_{T,t}(\theta)-e^{t b(\theta)}|^2
                   \le C_{A,p,\psi_0}(1+|\theta|)^m T^{-\varepsilon}
                \quad (|\theta|\le\sqrt T,\ T\ge2).
\tag{40}
\]
In detail the scale exponents in the three stochastic error estimates are \(-1/2+(2d+1)/p\), \(-1+2d/p\), and \(-1+2(d+1)/p\), all strictly negative for our \(p>4d+4\). Polynomial theta factors from the correcting terms and convolution factor are absorbed into the finite m. Choose \(\varepsilon\) smaller than each absolute negative exponent. This directly proves convergence of the mean characteristic function at each fixed theta,t. Comparing with [1, Theorem 1.1] in the same no-static smooth-colored case (unit nearest-neighbor hopping exactly as (1)), the annealed Gaussian scaling at \(\sqrt T\) gives \(e^{-tD(g,0)|\theta|^2/(2d)}\). This determines
\[
 b(\theta)=-D(g,0)|\theta|^2/(2d),
\tag{41}
\]
since the two exponentials agree for every nonnegative t. The diffusion coefficient is therefore exactly that of the source. Its strict positivity is inherited from the source theorem, not assumed from a formal eigenvalue expansion.

## 7. Almost-sure dyadic upgrade and uniform all-scale probability profile

At dyadic \(T=2^n\), the estimate (40) is summable in n for each fixed theta,A. Markov and Borel–Cantelli, intersecting rational theta and positive integer A, prove almost-sure characteristic convergence uniformly in \(t\le A\) along the dyadics at those frequencies.

To obtain uniform tightness we cannot infer it from countably many characteristic limits alone. For fixed \(\delta>0\), let \(w_\delta(\theta)\) denote the Gaussian probability frequency density with Fourier transform \(e^{-\delta|x|^2}\). Integrate (40) against this weight on \(|\theta|\le\sqrt{2^n}\) and use the trivial error bound 2 outside (both the characteristic function and the identified heat characteristic have modulus ≤1). Its polynomial theta moment is finite and the outside tail exponentially small. The expected integrals of the squared sup errors are summable in n. Tonelli and Cauchy–Schwarz with the unit-mass weight then yield almost surely
\[
 \sup_{t\le A}\left|\int e^{-\delta|x|^2}d\mu_{2^n,t}(x)
                    -\int e^{-\delta|x|^2}dG_t(x)\right|\longrightarrow0 .
\tag{42}
\]
Suprema and integrals are measurable because ordinary wave characteristics are continuous in theta and t. Take the common probability-one intersection for \(\delta=1,1/2,\ldots\) and integer A. The bound
\[
 \mu_{2^n,t}(|x|>R)\le
       \frac{1-\int e^{-\delta|x|^2}d\mu_{2^n,t}}
                 {1-e^{-\delta R^2}}
\]
shows uniform tightness of the dyadic measures across \(t\le A\): choose a small δ so that the Gaussian numerator is uniformly small (bounded second moment on \([0,A]\)), then R large enough to keep the denominator away from zero, and use (42). This holds for the dyadic tail. Uniform tightness gives equicontinuity in theta on compact sets, uniformly in t and dyadic n: on \(|x|\le R\) the difference of exponentials is at most \(R|\theta-\theta'|\), outside use twice the uniformly small tail. A finite rational frequency net now upgrades the rational-frequency limits to uniform characteristic convergence on compact frequency and time sets.

It follows that \(\sup_{t\le A}d_{\rm BL}(\mu_{2^n,t},G_t)\to0\). Indeed otherwise select a subsequence with offending times \(t_n\to t_*\); by tightness extract a weakly convergent subsequence of \(\mu_{2^n,t_n}\), whose characteristic is forced by the uniform convergence to be that of \(G_{t_*}\); also \(G_{t_n}\to G_{t_*}\) weakly, contradiction. For arbitrary T write \(T=2^n a,\ 1\le a<2\). The exact identity \(\widehat\mu_{T,t}(\theta)=\widehat\mu_{2^n,at}(\theta/\sqrt a)\) and the corresponding Gaussian identity imply uniform characteristic convergence on compact theta/time sets for all T. Tightness transfers by the spatial rescaling, so the weak-metric conclusion holds for every T→∞.

Finally take the probability-one intersection for a countable dense family of rational compactly supported normalized initial states and the common pathwise isometric evolution of §1. For two coupled normalized initial states,
\[
 \sum_x\left||\psi_t(x)|^2-|\varphi_t(x)|^2\right|
 \le2\|\psi_0-\varphi_0\|_2
\]
uniformly in physical time; this dominates bounded-Lipschitz distance and is unchanged by taking the same pushforward. Approximation by that dense family proves (2) for all normalized \(\ell^2\) states simultaneously on the common event. Theorem 1 is proved.

## 8. References and scope

This is a source-exact colored potential result for \(\lambda=0\) and a smooth nonconstant v, a substantial subcase of Conjecture 1.3. The static-disorder collision bound holds without the no-static restriction and for bounded piecewise continuous v, but no quenched spatial heat-profile convergence with static disorder follows from that estimate alone. The one-copy difficulty there is that the environment-constant r=0 sector includes an entire static random-field space and the coupling (17) vanishes on it; hence the gap (18) does not extend by this argument. The smoothness assumption in Theorem 1 is used for the localized derivative correctors; a smooth approximant suffices only for the collision bound. We make no claim in nonlinear measurement-collapse evolutions or physical material experiments.

[1] J. Schenker, *Diffusion in the mean for an ergodic Schrödinger equation perturbed by a fluctuating potential*, Commun. Math. Phys. 339 (2015), DOI 10.1007/s00220-015-2432-7, arXiv:1406.4932, https://arxiv.org/abs/1406.4932. Actual Eqs. (1.1)–(1.3) define exactly the iid circle Brownian potential with optional static disorder; Theorem 1.1 proves the annealed limit and Conjecture 1.3 printed pp.4–5 explicitly asks for almost-sure unaveraged diffusion. We address the actual no-static smooth-colored case with the source's coefficient.

[2] B. Stone, *Almost-sure diffusion of white-noise quantum waves and dimension-dependent centre motion*, January 1, 2027. Earlier white-noise manuscript, symmetric two-copy occupation quotient and relative resolvent estimate. Immutable paper: https://github.com/blakestone-x/math/blob/4e3fc91f8bc3c3f5d44bc0c9533611902e0a13d5/Mathematical-Physics/SchenkerHofmannDrossel-WhiteNoiseTightBinding-AlmostSureQuantumDiffusion-TwoCopyCollisionBounds-20270101/paper.md . The present argument changes the generator to the actual bounded time-dependent colored potential of [1], introducing the environmental Schur coercivity and a different localized environment-dependent Fourier corrector.

[3] L. Gross, *Logarithmic Sobolev inequalities*, Amer. J. Math. 97 (1975), 1061–1083; F. B. Weissler, *Logarithmic Sobolev inequalities and hypercontractive estimates on the circle*, J. Funct. Anal. 37 (1980), 218–234. Classical heat hypercontractivity and tensorization, not claimed new.

Direct source scope checked against actual [1], printed pp.2–5. Targeted current queries for Conjecture 1.3, quenched colored stochastic-potential Schrödinger diffusion and Schenker's author list located the annealed diffusion papers, unrelated static homogenization and white-noise literature, not an exact proof of this no-static smooth-colored almost-sure profile. Raw WRS/AIRR and own-repository exact/semantic checks did not locate a matching result at initial gate. The complete argument was independently audited twice; the exact source and current prior-art scope were also checked. No substantive mathematical blocker was identified.


Independent mathematical audit: the reviewers reconstructed the common-environment occupation quotient, both coercive Schur complements, nonnegative Laplace collision integral, no-static one-copy hypocoercive gap, product-circle hypercontractivity, weighted inverse and corrector regularity, pathwise wave and coefficient envelopes, martingale bound, and dyadic tightness and passage to all scales.

Reproducible finite checks: `Schenker-ColoredQuantum-AugmentedSchurCorrector-NumericalDiagnostic-20270101.py` (4727 bytes, SHA-256 e3a9f2b6f0a32c0b9a7e8f925c15160d55dbf1125468903d10d0662af11d3322) and output `Schenker-ColoredQuantum-AugmentedSchurCorrector-NumericalDiagnostic-20270101.txt` (490 bytes, SHA-256 f53e066bd39911fe8c724fc57068f5d5b4b3078c603079125ea999ace9e29d24). Run `OPENBLAS_NUM_THREADS=1 python Schenker-ColoredQuantum-AugmentedSchurCorrector-NumericalDiagnostic-20270101.py`. The finite circle-Fourier occupation quotient agrees under direct and nested Schur elimination, the induced gap is positive, and the one-copy quadratic symbol and residual scaling checks agree. The diagnostics check algebra and conventions only.
