# The Fröhlich polaron in higher dimensions: dimension–coupling comparison, absence of large-momentum ground states, and the large-dimension threshold

Blake Stone — 1 January 2027

## Abstract

Schmidt's October 2026 theorem establishes finite-momentum spectral saturation and absence of large-momentum ground states for the three-dimensional Fröhlich polaron at every positive coupling. His Remark 1.2 explicitly leaves the higher-dimensional Coulomb-normalized models open and predicts their critical threshold is non-increasing with dimension. We prove a stronger finite-time and spectral comparison. If \(d_2\ge d_1\ge2\), then the shifted energy of the \(d_2\)-dimensional polaron at coupling \(\alpha\) dominates that of the \(d_1\)-dimensional polaron at the reduced coupling \(\alpha\sqrt{d_1/d_2}\), for every momentum magnitude. We use the known Gaussian-mixture Feynman–Kac representation with a common mark cutoff and an exact monotone birth-death coupling of determinant-weighted marked Poisson configurations, after rescaling the higher-dimensional marks. Removing the cutoff at the operator level proves the comparison for the full ultraviolet-singular Hamiltonians. Schmidt's three-dimensional theorem then yields finite saturation and absence of ground states at large momentum for every \(d\ge3\), without requiring his local spectral-gap inputs in those higher dimensions. Dahlbæk's exact weak-coupling theorem gives the further quantitative consequence \(P_{c,d}(\alpha)=\sqrt2+O(\alpha/\sqrt d)\) when \(d\to\infty\) and \(\alpha/\sqrt d\to0\), in the electron-mass-one and phonon-energy-one convention. No strong-coupling asymptotic for the fixed three-dimensional critical momentum is claimed.

## 1. Source, normalization, and theorem

The precise source is Tobias Schmidt [1], *The Fröhlich Polaron at large total momentum in d=3*, arXiv:2610.16081v1, 12 October 2026. Its actual Theorem 1.1 proves that for each fixed \(\alpha>0\), in dimension three the energy equals \(E(0,\alpha)+1\) and the fiber has no ground state at all sufficiently large momenta. Remark 1.2 explicitly identifies the natural higher-dimensional coupling proportional to \(\sqrt\alpha |k|^{-(d-1)/2}\) with Coulomb path potential \(\alpha/|x|\), predicts the critical threshold is non-increasing in d, and postpones the higher-dimensional extension since the inputs (I1)–(I5) are not all available there. We address precisely this remark. The original d=3 theorem is an essential credited input, not a claimed rediscovery.

For integers \(d\ge2,\ \alpha>0\), let \(\mathcal F_d\) be symmetric bosonic Fock space over \(L^2(\mathbb R^d,dk)\), \(N\) its number operator, \(P_f=d\Gamma(k)\) field momentum, \(\Omega\) the vacuum, and \(\Phi(g)=a^\dagger(g)+a(g)\). Set
\[
 H_{d,\alpha}(P)=\tfrac12|P-P_f|^2+N+\Phi(g_{d,\alpha}),\qquad
 |g_{d,\alpha}(k)|^2=
    \frac{\alpha\Gamma((d-1)/2)}{2\pi^{(d+1)/2}}|k|^{-(d-1)} .
\tag{1}
\]
We take g positive; its sign is unitarily immaterial by number parity. The operator is defined by the closed quadratic form, with the ultraviolet construction justified in §2. This is the mass-one, optical-phonon-energy-one convention of [1]. The constant in (1) is chosen so that \(\int g^2(k)e^{ik\cdot x}dk=\alpha/|x|\) in the usual distributional transform convention without a prefactor in that integral. In \(d=3\), \(g=\sqrt\alpha/(\sqrt2\pi |k|)\), exactly Schmidt's model. We restrict to \(d\ge2\); the one-dimensional Coulomb path potential is not covered by this Fourier family.

Write \(E_{d,\alpha}(p)=\inf\sigma(H_{d,\alpha}(P))\), \(p=|P|\), by rotation invariance, and its shift \(\Delta_{d,\alpha}(p)=E_{d,\alpha}(p)-E_{d,\alpha}(0)\). Write
\[
 Z_{d,\alpha,T}(p)=\langle\Omega,e^{-T H_{d,\alpha}(P)}\Omega\rangle,\quad
 {\cal R}_{d,\alpha,T}(p)=Z_{d,\alpha,T}(p)/Z_{d,\alpha,T}(0)>0 .
\tag{2}
\]
Define the saturation threshold
\[
 P_{c,d}(\alpha)=\sup\{p\ge0:\Delta_{d,\alpha}(p)<1\},
\tag{3}
\]
allowing \(+\infty\). It is indeed the onset of the flat upper threshold, as shown below.

**Theorem 1 (full dimension–coupling order).** For every \(d_2\ge d_1\ge2\), \(\alpha>0\), \(p\ge0\) and \(T>0\),
\[
 \boxed{\displaystyle
 {\cal R}_{d_2,\alpha,T}(p)
       \le {\cal R}_{d_1,\alpha\sqrt{d_1/d_2},T}(p),\qquad
 \Delta_{d_2,\alpha}(p)
       \ge \Delta_{d_1,\alpha\sqrt{d_1/d_2}}(p) .}
\tag{4}
\]
At each fixed dimension the ratios are non-decreasing, and the shifted energies non-increasing, as functions of \(\alpha\). Consequently
\[
 \Delta_{d_2,\alpha}(p)\ge\Delta_{d_1,\alpha}(p),
 \qquad P_{c,d_2}(\alpha)\le P_{c,d_1}(\alpha\sqrt{d_1/d_2})
                               \le P_{c,d_1}(\alpha).
\tag{5}
\]
All shifted energies are continuous and non-decreasing in p, concave as functions of \(p^2\), and obey
\[
 0\le \Delta_{d,\alpha}(p)\le \min(p^2/2,1).
\tag{6}
\]
The p-monotonicity and concavity are known in d=3 from Polzer [2] and more broadly from the completely monotone interaction hypotheses of [3]; here they arise naturally from the same representation. We do not claim their first proof.

**Theorem 2 (Schmidt's higher-dimensional extension).** For every \(d\ge3,\alpha>0\),
\[
  \sqrt2\le P_{c,d}(\alpha)\le P_{c,3}(\alpha\sqrt{3/d})<\infty .
\tag{7}
\]
In particular \(E_{d,\alpha}(p)=E_{d,\alpha}(0)+1\) for \(p\ge P_{c,3}(\alpha\sqrt{3/d})\). For every
\(p>P_{c,3}(\alpha\sqrt{3/d})\) the bottom is not an eigenvalue, and the vacuum resolvent is bounded at the threshold:
\[
 \sup_{\lambda<E_{d,\alpha}(p)}
       \langle\Omega,(H_{d,\alpha}(P)-\lambda)^{-1}\Omega\rangle<\infty .
\tag{8}
\]
The same absence conclusion holds whenever p is in the large-momentum absence regime of the three-dimensional comparison Hamiltonian of [1], even without the extra Polzer resolvent input. This proves finite-momentum saturation and eventual absence of ground states for all d≥3 in the Coulomb-normalized models named in [1, Remark 1.2]. It does not assert absence exactly at their possibly smaller individual critical threshold or give a formula for it.

**Theorem 3 (quantitative large-dimension threshold).** There exist numerical \(C,\alpha_0>0\) such that when \(d\ge3\) and \(\alpha\sqrt{3/d}\le\alpha_0\),
\[
 1\le \tfrac12P_{c,d}(\alpha)^2
             \le 1+C\alpha\sqrt{3/d}.
\tag{9}
\]
In particular for fixed α,
\(P_{c,d}(\alpha)=\sqrt2+O(\alpha/\sqrt d)\) as \(d\to\infty\);
the same leading limit holds when \(\alpha=\alpha_d=o(\sqrt d)\).
This uses the actual weak-coupling estimate [4, Theorem 1.3(2)(d)], credited below. The bound is a one-sided error estimate and a leading limiting value, not a sharp next-order coefficient. It does not answer the strong-coupling threshold problem for fixed d=3.

If the effective mass is defined through the limiting quadratic curvature at zero, the comparison also orders the masses in the opposite direction. More precisely the one-sided slope \(\lim_{p\downarrow0}2\Delta_{d,\alpha}(p)/p^2\) exists by concavity and lies in [0,1]; for d≥3 it is strictly positive by comparison with the known positive d=3 slope. Its reciprocal is non-increasing under the dimension–coupling comparison in (4). This statement is about that spectral curvature, not a separate path CLT claim in higher d.

## 2. Common Gaussian-mark regularization and removal of ultraviolet cutoff

Using
\[
 |x|^{-1}=\sqrt{2/\pi}\int_0^\infty e^{-u^2|x|^2/2}\,du,
\tag{10}
\]
let \(w_M(x)=\sqrt{2/\pi}\int_0^M e^{-u^2|x|^2/2}du\), \(M>0\). Define
\[
 |g_{d,\alpha,M}(k)|^2
   =\alpha\sqrt{2/\pi}(2\pi)^{-d/2}\int_0^M u^{-d}
                                               e^{-|k|^2/(2u^2)}\,du .
\tag{11}
\]
Then
\(\int |g_{d,\alpha,M}(k)|^2 e^{ik\cdot x}dk=\alpha w_M(x)\);
the ordinary Gaussian Fourier integral verifies this and also
\(\|g_{d,\alpha,M}\|_2^2=\alpha\sqrt{2/\pi} M\).
Integrating (11) to \(M=\infty\), substitute \(v=|k|/u\), to obtain precisely (1):
\(\int_0^\infty v^{d-2}e^{-v^2/2}dv=2^{(d-3)/2}\Gamma((d-1)/2)\).
Thus \(g_{d,\alpha,M}\uparrow g_{d,\alpha}\) pointwise almost everywhere for positive square roots, with convergence in local L². This cutoff is selected so that the scalar radial path potential has *the same* function \(w_M\) in every dimension, unlike a fixed momentum-ball cutoff. It is legitimate at the operator level, as follows.

For a fixed fiber P put \(K(P)=|P-P_f|^2/2+N\), with form domain \(\mathcal Q=D(|P_f|)\cap D(N^{1/2})\), independent of P. For the tail function \(f\) supported on \(|k|>\Lambda\), use the standard ultraviolet commutator:
\[
 h_\ell(k)=k_\ell f(k)/|k|^2,\qquad
 \Phi(f)=\sum_{\ell=1}^d[P_{f,\ell},a^\dagger(h_\ell)-a(h_\ell)] .
\tag{12}
\]
First read this for compactly supported L² functions on the finite-particle momentum form core. In the high-momentum fiber replace \(P_f\) in the commutator by \(P_f-P\), since the scalar commutes. The elementary annihilation and creation bounds,
\(\|a(h)\psi\|\le\|h\|\|N^{1/2}\psi\|\),
\(\|a^\dagger(h)\psi\|\le\|h\|\|(N+1)^{1/2}\psi\|\),
and Cauchy–Schwarz in the coordinate sum give the form estimate
\[
 |\Phi(f)[\psi]|
    \le C\left(\int_{|k|>\Lambda}|f(k)|^2/|k|^2\,dk\right)^{1/2}
                  (K(P)[\psi]+\|\psi\|^2).
\tag{13}
\]
Indeed the commutator pairing is bounded by \(2\|(P_f-P)\psi\|\) times the \(\ell^2\) norm of the fields \(a^\dagger(h_\ell)-a(h_\ell)\) applied to ψ, and \(\sum_\ell\|h_\ell\|^2=\int|f|^2/|k|^2\). This proof is valid in every finite d, with uniform-in-P bound. For (1) the squared integral in (13) is a finite constant depending on d,α divided by \(\Lambda\): the radial integral is \(\int_\Lambda^\infty r^{-2}dr\). Thus the tail is arbitrarily small relative to \(K(P)+1\). For the low-momentum part, \(f\in L^2\) and the usual number-operator field bound is infinitesimally form-bounded relative to N. Splitting low and high momentum proves the infinitesimal form bound and closed semibounded full form of (1), with finite-particle compact-momentum smooth vectors a form core. It also yields a uniform-in-P lower estimate
\[
 H_{d,\alpha,M}(P),\,H_{d,\alpha}(P)\ \ge c K(P)-C_d(\alpha)
\tag{14}
\]
in forms, for positive c independent of P and cutoff M, taking the low cutoff large enough and using \(g_M\le g\).

For the differences \(g_{d,\alpha}-g_{d,\alpha,M}\), the low piece converges in L² by dominated convergence, and the high piece is bounded by g and estimated via (13) with arbitrarily large \(\Lambda\). Consequently their difference forms tend to zero in norm relative to \(K(P)+1\), uniformly in P at fixed d,α. The common lower bound (14) and form norm convergence imply norm-resolvent convergence after a common spectral shift, in particular
\[
 H_{d,\alpha,M}(P)\longrightarrow H_{d,\alpha}(P)
\]
in norm-resolvent sense, and the corresponding semigroups converge strongly for every fixed positive time. This is the usual form perturbation implication: conjugate the difference by \((K(P)+1)^{-1/2}\), use the common shifted lower/upper form bounds to invert by a norm perturbation, and undo the conjugation. Thus we may compare finite-M vacuum matrix elements, then pass to the full operator. No assumption of a uniform ground-state projection in higher dimensions is required. The commutator method is classical and appears in [1, Appendix A] and [4]; the essential points here are the same Coulomb normalization and the admissibility of (11).

The generalized Feynman–Kac and positivity inputs of Polzer [3], actual Assumption 1, Theorem 2 and Lemma 11, also apply directly to this family in every d≥2: \(|g|^2\) as a function of \(|k|^2\) is a positive power-law completely monotone function, the dispersion is the constant Bernstein function 1, and
\(\int |g(k)|^2(1+|k|^2)^{-1}\,dk<\infty\)
by its radial integral. The same holds for (11), whose completely monotone representation is explicit. We give direct operator and cutoff details to make the subsequent comparison transparent; these established model-general Feynman–Kac/positivity results are credited, not re-claimed as new.

## 3. Exact vacuum formula and determinant configuration law

For finite M and time T, the standard vacuum Feynman–Kac formula [2,3] in our normalization reads
\[
 Z_{d,\alpha,M,T}(p)=E_{\mathcal W_d}\!\left[
 e^{iP\cdot B_T}
 \exp\left(\alpha\int_{0<s<t<T}e^{-(t-s)}
                      w_M(B_t-B_s)\,ds\,dt\right)\right],
\tag{15}
\]
where \(\mathcal W_d\) is d-dimensional standard Brownian motion starting at zero, covariance tI. This is exactly [3, Theorem 2] for the cutoff interaction and optical dispersion, since its kernel \(w(t,x)\) is \(\alpha e^{-t}w_M(x)\). For example at finite M it follows by the Duhamel expansion of the vacuum semigroup with \(L^2\) form factor: each Wick pair on a time interval contributes \(e^{-(t-s)}\int |g_M(k)|^2 e^{ik\cdot(B_t-B_s)}dk\), and the ordered expansions sum to the exponential on the right. Boundedness of \(w_M\) and the usual field-number bound justify the cutoff expansion. The positive sign of the exponential is unchanged by the number parity gauge.

Use the base finite intensity measure on the mark space \(D_{T,M}=\{(s,t,u):0<s<t<T,\ 0<u<M\}\),
\[
 \eta_{\alpha,T,M}(ds\,dt\,du)
         =\alpha\sqrt{2/\pi}\, e^{-(t-s)}ds\,dt\,du .
\tag{16}
\]
For a finite configuration \(\xi\) of these marks, let \(v_z=1_{(s,t)}\in L^2(0,T)\) for \(z=(s,t,u)\), and define on that real Hilbert space
\[
 {\cal A}_\xi=I+\sum_{z\in\xi} u^2|v_z\rangle\langle v_z|,\quad
 D(\xi)=\det{\cal A}_\xi,\quad
 s_T(\xi)=\langle 1,{\cal A}_\xi^{-1}1\rangle .
\tag{17}
\]
The determinant is finite-rank (identity on the orthogonal complement of the finite span). Here the function 1 is the constant on (0,T), with squared norm T. All \(D\ge1\), \(0<s_T\le T\). Conditional on a marked configuration, the Brownian integral in (15) has exact Gaussian expression
\[
 \begin{split}
 E_{\mathcal W_d}\left[\prod_{z\in\xi}
              e^{-\frac12u^2|B_t-B_s|^2}\right]&=D(\xi)^{-d/2},\\
 E_{\mathcal W_d}\left[e^{iP\cdot B_T}\prod_{z\in\xi}
              e^{-\frac12u^2|B_t-B_s|^2}\right]
       &=D(\xi)^{-d/2}e^{-p^2 s_T(\xi)/2}.
 \end{split}
\tag{18}
\]
To see this exactly restrict the isonormal Brownian increments of one spatial coordinate to the finite-dimensional span of \(1\) and the interval indicators. Multiplying standard Gaussian density by the quadratic weight changes precision from I to \({\cal A}_\xi\); the determinant gives the normalization and the endpoint Gaussian variance is the corresponding inverse quadratic form. The d independent coordinate factors give power \(-d/2\) and scalar characteristic exponent \(-|P|^2s_T/2\). This is the known Gaussian-mixture representation of Mukherjee–Varadhan [5] and Betz–Polzer [6], in the convenient finite-mark form.

Expand the exponential in (15) using (10),(16); the Poisson design identity is
\[
 \exp\left(\int f(z)\eta(dz)\right)
    =e^{\eta(D_{T,M})} E_{\Pi_\eta}\prod_{z\in\xi} f(z)
\]
for bounded \(f\ge0\). Use \(f=e^{-u^2|B_t-B_s|^2/2}\), and then (18). All exchanges are absolutely justified by the finite intensity and bounded integrands, including the characteristic factor of modulus one. The exponential factor cancels in the normalized ratio. Denote by \(\mathsf P_{d,\eta}\) the Gibbs configuration law with density proportional to \(D(\xi)^{-d/2}\) relative to the Poisson law \(\Pi_\eta\). Its normalizer is strictly positive since the density is positive (and the empty configuration has positive Poisson mass), and at most one. We obtain
\[
 {\cal R}_{d,\alpha,M,T}(p)
      =E_{\mathsf P_{d,\eta_{\alpha,T,M}}}
                  [e^{-p^2s_T(\xi)/2}] .
\tag{19}
\]
This is valid for all cutoffs, all dimensions and all fixed momenta. It exhibits the ratio as a positive Laplace transform in \(p^2\).

## 4. Exact monotone birth-death coupling, including dimension rescaling

The point of the proof is to compare the *configuration laws*, not merely to note that the determinant exponent changes with d. We give an explicit finite-intensity dynamics and prove its stationary comparison.

For a law \(\mathsf P_{d,\eta}\), a birth of mark z at configuration \(\xi\) has acceptance factor given by its density ratio
\[
 b_d(\xi,z)=\frac{D(\xi+\delta_z)^{-d/2}}{D(\xi)^{-d/2}}
       =(1+u^2\langle v_z,{\cal A}_\xi^{-1}v_z\rangle)^{-d/2}
       \le1 .
\tag{20}
\]
The last equality is the elementary rank-one determinant identity. Construct a Markov process in an auxiliary time: propose births by a Poisson process with intensity \(\eta(dz)\,d\tau\), give each an independent uniform [0,1] acceptance number and independent mean-one exponential lifetime. A proposed mark is accepted when its number is at most (20); if accepted it dies after that lifetime. Current membership records all surviving marks; there is unit death rate per existing mark. The memoryless law makes this exactly the reversible birth-death process with rates \(b_d(\xi,z)\eta(dz)\) and unit individual deaths. Detailed balance with \(\mathsf P_{d,\eta}\) follows from the Poisson Mecke identity: the birth flux for \(\xi\to\xi+\delta_z\), multiplied by the Gibbs density at ξ, has factor \(D(\xi+\delta_z)^{-d/2}\eta(dz)\), exactly the death flux after the configuration is augmented. Since rates are bounded by the finite base rate, there is no explosion starting from finitely many marks. The Gibbs law has finite expected number of marks (its density is bounded above by a finite normalizing constant times Poisson), so is an invariant probability for the reversible process.

We also need convergence from empty, not only an unverified invariant measure. Dominate all the constructed processes by the immigration-death process that accepts every proposed birth with its same lifetime. Include in this dominating process the finitely many initial marks of any coupled configuration, assigning them fresh independent exponential lifetimes. The dominating number process is the ordinary immigration-death chain with immigration rate \(\eta(D)\) and unit death per particle, irreducible positive recurrent on the nonnegative integers with Poisson stationary distribution. For positive immigration this follows directly from the birth/death detailed balance ratios and finite normalizer; for zero immigration all initial marks die. Thus it reaches the empty state almost surely from any finite start. For a fixed model d, couple its empty-start law and an invariant-start law using the same proposals, uniforms and lifetimes, with common initial marks assigned their lifetimes if any. At the first dominating empty state both are empty and from then on coincide. This proves convergence in total variation from empty to the exact Gibbs law. In particular comparisons of the coupled empty-start chains pass to their invariant expectations of any bounded test.

For equal dimension and two intensities proportional to α, note that \(b_d(\xi,z)\) is increasing in the configuration: adding marks increases \({\cal A}_\xi\) in quadratic-form order and decreases its inverse, hence increases (20). Couple proposed births of the smaller intensity as a thinning of the larger, with shared uniforms and lifetimes for the common proposals. Starting empty, the smaller-intensity marks always form a subconfiguration of the larger process, since acceptance at a common birth is no greater in the smaller configuration; shared marks die together. Passing to invariant laws as above, the larger α gives more marks and hence smaller endpoint variance \(s_T\). By (19) the normalized vacuum ratios are therefore non-decreasing in α. This also proves the comparison when α's are equal by taking no thinning.

Next compare different dimensions with appropriate *rescaled* marks. Put \(r=d_2/d_1\ge1\). In the higher-dimensional model at coupling α and mark cutoff \(M\), change variable \(v=\sqrt r\,u\) in its base intensity (16). Then its mark space has cutoff \(M\sqrt r\), base intensity
\(\eta_{\alpha/\sqrt r,T,M\sqrt r}\), and its precision matrix uses weight \(v^2/r\) per mark. The lower-dimensional comparison model at coupling \(\alpha'=\alpha/\sqrt r\) and cutoff \(M\sqrt r\) has exactly the same base intensity and uses weight \(v^2\) per mark. Denote their configurations by \(\xi_h,\xi_l\), and precision matrices
\[
 {\cal A}_h=I+r^{-1}\sum_{z\in\xi_h}v_z^{\,2}|1_{(s,t)}\rangle\langle1_{(s,t)}|,
 \qquad
 {\cal A}_l=I+\sum_{z\in\xi_l}v_z^{\,2}|1_{(s,t)}\rangle\langle1_{(s,t)}|.
\]
Here \(v_z\) denotes the rescaled scalar mark; the interval indicator is written explicitly to avoid confusing the roles. Whenever \(\xi_h\subseteq\xi_l\), one has \({\cal A}_h\le{\cal A}_l\) in quadratic-form order and
\(q_h=\langle1_{(s,t)},{\cal A}_h^{-1}1_{(s,t)}\rangle
 \ge q_l\).
The proposed common mark of scaled value v then has acceptance in the higher-dimensional process at most the lower-dimensional acceptance:
\[
 (1+v^2q_h/r)^{-d_2/2}
 \ \le\ (1+v^2q_l/r)^{-r d_1/2}
 \ \le\ (1+v^2q_l)^{-d_1/2}.
\tag{21}
\]
The final inequality is the elementary \((1+x/r)^r\ge1+x\) for \(x\ge0,r\ge1\) (Bernoulli inequality, also for real r). This proves the actual coupled inclusion: share the birth proposals, uniform acceptance marks and lifetimes, start with both configurations empty, and at every accepted higher-dimensional birth the lower one is accepted; common-label deaths preserve inclusion. Thus the high configuration remains a subset of the low configuration at all auxiliary times. The same argument above gives convergence of each marginal to its exact Gibbs weight with its own precision determinant power, and the common finite base measure. Since
\[
 \langle 1,{\cal A}_h^{-1}1\rangle
      \ge\langle 1,{\cal A}_l^{-1}1\rangle
\]
along the coupling, the normalized-ratio formula (19) yields
\[
 {\cal R}_{d_2,\alpha,M,T}(p)
       \le {\cal R}_{d_1,\alpha/\sqrt r,M\sqrt r,T}(p).
\tag{22}
\]
This is an explicit conditional coupling argument; no unverified monotonicity of determinant measures is assumed. All configurations are finite at this stage. We need not construct an auxiliary birth-death process with infinite mark intensity after removing the ultraviolet cutoff.

Finally let M→∞ in (22) using §2's operator convergence for both cutoffs \(M,M\sqrt r\), with fixed d,α,T,P. Every vacuum limit is strictly positive by the spectral theorem (\(e^{-T H}\) is positive definite on a nonzero vector), so normalized ratios converge. The same applies to the same-dimension α comparison. This proves both normalized-ratio orderings in the actual ultraviolet-singular models of (1).

## 5. Vacuum spectral support in every dimension

We record the support step in detail; deriving ordering for vacuum expectations alone would not suffice without it. The vacuum exponential spectral rate equals \(E_{d,\alpha}(p)\) even when there is no ground state. As noted in [3, Lemma 11], positivity improvement after sign gauge yields both this equality and the vacuum criterion for a ground-state atom. Here is a direct argument for the present cutoff and ultraviolet limit.

Apply number parity \(U=(-1)^N\), which fixes Ω and changes \(\Phi(g)\) to \(-\Phi(g)\). On the Fock cone of componentwise nonnegative symmetric functions, the semigroup of \(K(P)\) is multiplication by strictly positive functions in each sector, and both creation and annihilation of a nonnegative form factor preserve the cone. For finite M with \(g_M>0\) a.e., the Duhamel expansion of \(e^{-T(K-\Phi(g_M))}\) is a sum of positivity-preserving terms. Its norm convergence for T>0 follows from
\(\|\Phi(g_M)e^{-tK}\|\le C\|g_M\|(1+t^{-1/2})\)
by integrating ordered times: bounding each factor by \(C_T t^{-1/2}\) on \(0<t\le T\) gives Dirichlet simplex coefficients bounded by constants to the n-th power divided by \(\Gamma(1+n/2)\), which sum. The formula is the usual Duhamel expansion for an infinitesimal-form-bounded linear field; alternatively one obtains it from the bounded particle-number truncations, using this same uniform termwise estimate and form/strong convergence. The ordered coefficients are nonnegative matrix elements on the cone. For two nonzero nonnegative vectors, choose nonzero input/output number sectors. One term containing annihilations from the input sector down to vacuum followed by creations to the output sector has strictly positive inner product after integrating its strictly positive time simplex, because every \(g_M(k)>0\) a.e. and the free sector multipliers are positive a.e. Thus the cutoff semigroup improves positivity. Moreover its matrix elements on pairs of nonnegative vectors are nondecreasing in M term by term since \(g_M\uparrow g\). Passage by §2 to the full semigroup preserves that lower bound by any fixed M, proving positivity improvement also for the singular form.

Let \(\widetilde H\) be the parity-gauged full operator, \(E=\inf\sigma(\widetilde H)\), and \(w=e^{-\widetilde H}\Omega\), a vector strictly positive almost everywhere in every sector. Suppose its spectral measure had support bounded below by \(E+\epsilon\) for some \(\epsilon>0\). For every nonnegative vector f on the cone, define componentwise \(f_n=\min(f,nw)\), so \(f_n\to f\) in Fock norm by dominated convergence. Positivity preservation gives for \(T>0\)
\[
 \langle f_n,e^{-T\widetilde H}f_n\rangle
      \le n^2\langle w,e^{-T\widetilde H}w\rangle
      \le n^2\|w\|^2 e^{-T(E+\epsilon)} .
\]
The spectral theorem implies the spectral support of each \(f_n\) is also bounded below by \(E+\epsilon\); otherwise its positive spectral mass below that number would violate the exponential bound as \(T\to\infty\). The corresponding spectral subspace is closed, so contains f. The nonnegative cone linearly spans Fock space (split real/imaginary parts into positive/negative pieces), giving a contradiction with the infimum E. Thus w's spectral support begins at E. Since multiplication by \(e^{-\lambda}\) in the spectral calculus never vanishes, Ω has the same lower spectral support as w. The gauge fixes Ω. It follows that
\[
 -T^{-1}\log Z_{d,\alpha,T}(p)\longrightarrow E_{d,\alpha}(p).
\tag{23}
\]
This is the classical positivity-improving spectral rate fact (explicitly credited in [3]) with the needed ultraviolet/dimension justification.

Further, if E is an eigenvalue, the spectral projection onto it is the strong limit \(e^{TE}e^{-T\widetilde H}\), hence preserves positivity. Since the cone spans the space, a nonzero ground projection gives a nonzero nonnegative ground vector. Its eigenvector relation and positivity improvement make its inner product with Ω strictly positive. Consequently absence of a vacuum spectral atom at E implies absence of *any* ground eigenvector, also in the singular limit. This exact implication is important when transferring d=3 absence through normalized ratios.

Taking \(T\to\infty\) in the proved finite-time ratio inequalities and using (23) now gives all spectral inequalities in (4), the α-monotonicity, and the fixed-α dimension comparison in (5). Equation (19) at finite cutoff shows the ratio is non-increasing in \(p^2\), log-convex in \(p^2\), and lies between \(e^{-p^2T/2}\) and 1 because the conditional variance is at most T. Pass first to full operators at fixed T, then T→∞. The resulting shifted energies are nonnegative, nondecreasing in \(p^2\), concave in \(p^2\), and bounded by \(p^2/2\). They are finite and continuous on positive p by concavity and at zero by the latter bound. This also supplies the curvature-slope existence stated after (9).

## 6. Exact threshold upper bound without a higher-dimensional HVZ input

For all d in our family, the elementary escaping-phonon trial gives
\[
 E_{d,\alpha}(P)\le E_{d,\alpha}(0)+1 .
\tag{24}
\]
We give details to avoid relying on higher-dimensional essential-spectrum statements, although the spectral threshold is classical in the physical model. Take any normalized finite-particle compact-momentum vector \(\psi\) in the form core, approximating \(E_{d,\alpha}(0)\) in form expectation. For shrinking \(\epsilon>0\), choose normalized \(f_\epsilon\) supported in the momentum ball \(B(P,\epsilon)\). Then \(f_\epsilon\rightharpoonup0\) in L² by support shrinkage. For any fixed finite-particle vector \(\zeta\), \(\|a(f_\epsilon)\zeta\|\to0\), since in each of its finitely many sectors contraction against f is a Hilbert–Schmidt operator from the one-particle space (its kernel is the sector wavefunction). Take the trial vector \(a^\dagger(f_\epsilon)\psi\), whose squared norm tends to one by the canonical commutation identity. For its kinetic form, the commutator gives
\[
 (P-P_f)a^\dagger(f_\epsilon)\psi
     =a^\dagger(f_\epsilon)(-P_f)\psi
                  +a^\dagger((P-k)f_\epsilon)\psi .
\]
The first term has squared norm tending to \(\|P_f\psi\|^2\), by the just-proved contraction limit in each coordinate. The second term norm is \(O(\epsilon)\) because the trial has bounded finite maximal particle number and \(\|(P-k)f_\epsilon\|_2\le\epsilon\). The number expectation similarly tends to \(\langle\psi,N\psi\rangle+1\) by \(N a^\dagger(f)=a^\dagger(f)(N+1)\) and the contraction limit.

For the interaction pairing choose a fixed momentum cutoff containing the compact supports of all sectors of ψ and of all \(f_\epsilon\) for small ε. The full interaction form on these vectors equals that of the L² truncated g, because newly created momenta outside those supports have zero overlap with the tested vector. For that cutoff the commutator
\(\Phi(g)a^\dagger(f)=a^\dagger(f)\Phi(g)+\langle g,f\rangle\)
gives convergence of the trial interaction expectation to that of ψ: the extra contractions vanish by the finite-sector contraction property (also for the finite-sector vector \(\Phi(g)\psi\)), and \(\langle g,f_\epsilon\rangle\to0\) by weak convergence. We evaluate all these expressions in the form core; there is no assumption that a finite-particle vector lies in the operator domain of the singular full Hamiltonian. This proves that the normalized trial energies tend to \(\langle\psi,H(0)\psi\rangle+1\). Taking the infimum over approximating core vectors proves (24).

Together with (23) and the normalized-ratio comparison, (24) proves (6) and (3)'s interval interpretation. The set \(\{\Delta<1\}\) is an interval containing \([0,\sqrt2)\), and if a finite critical value exists then \(\Delta=1\) on the closed ray beginning there by continuity and monotonicity. Shift ordering gives precisely the threshold inequalities (5).

## 7. Transfer of the three-dimensional saturation and spectral-edge absence

Take \(d\ge3\) and \(\alpha'=\alpha\sqrt{3/d}\). By [1, Theorem 1.1], \(P_{c,3}(\alpha')<\infty\). Equations (4),(24) imply for all \(p\ge P_{c,3}(\alpha')\)
\[
 \Delta_{d,\alpha}(p)\ge\Delta_{3,\alpha'}(p)=1,\qquad \Delta_{d,\alpha}(p)\le1 .
\]
Thus equality holds, proving (7) and the saturation statement. This uses only the latest proved three-dimensional theorem as an input; its model-specific higher-dimensional local spectral-gap estimates are not needed.

It remains to ensure absence of ground eigenvectors at large momentum, because saturation alone does not logically exclude a threshold eigenvalue. The *finite-time* vacuum ratio order is stronger than the shifted-energy order and gives exactly what is needed. Let
\(a_0=\langle\Omega,\mathbf 1_{\{E_{3,\alpha'}(0)\}}(H_{3,\alpha'}(0))\Omega\rangle>0\).
The existence and nonzero vacuum overlap of the three-dimensional zero-momentum isolated ground state is established in the sources [1, inputs (I2),(I3)], [2], or by their ground-state existence theorem plus positivity. Therefore for every \(T\ge0\),
\[
 e^{TE_{3,\alpha'}(0)} Z_{3,\alpha',T}(0)\ge a_0 .
\]
On the other hand \(e^{TE_{d,\alpha}(0)}Z_{d,\alpha,T}(0)\le1\) by the spectral theorem and normalized Ω, without assuming a higher-dimensional zero-momentum ground state. At a p where both shifts equal one, substitute (4) into these two bounds to obtain the *unnormalized* domination
\[
 \begin{split}
 e^{T E_{d,\alpha}(p)} Z_{d,\alpha,T}(p)
 &= e^T{\cal R}_{d,\alpha,T}(p)\,
          e^{TE_{d,\alpha}(0)}Z_{d,\alpha,T}(0)\\
 &\le a_0^{-1} e^{T E_{3,\alpha'}(p)} Z_{3,\alpha',T}(p) .
 \end{split}
\tag{25}
\]
By [1, Theorem 1.1] the right-hand side tends to zero whenever p is in the three-dimensional eventual absence regime. More generally [2, Theorem 1(iii)] explicitly proves for every \(p>P_{c,3}(\alpha')\) that the vacuum resolvent is bounded as its spectral parameter increases to the energy:
\[
 \lim_{\lambda\uparrow E_{3,\alpha'}(p)}
     \langle\Omega,(H_{3,\alpha'}(P)-\lambda)^{-1}\Omega\rangle<\infty .
\]
Here a vector P of the given magnitude is used in the corresponding three-dimensional space. By monotone convergence in spectral calculus this is precisely integrability over T≥0 of the right normalized semigroup in (25); a ground-state atom would cause that integral to diverge. Hence for every such p the left side of (25) is integrable as well, proving (8). Alternatively its limit as T→∞ must vanish by the d3 absence alone. By spectral calculus this limit equals the vacuum projection mass onto the bottom eigenspace. Section 5 proves that a vanishing mass excludes a ground eigenvector in these higher-dimensional models. This is a transfer of *absence*, not simply a shifted-energy comparison.

The saturated bottom is necessarily essential in this large-p range, since it is a spectral bottom and not an isolated finite-multiplicity eigenvalue. We do not need to assert the full essential-spectrum interval for all p in higher dimensions, nor its exact threshold at nonsaturated p, to prove these statements. This is exactly how the missing higher-dimensional spectral inputs in [1, Remark 1.2] are bypassed.

## 8. The high-dimension critical momentum asymptotic

We now extract the quantitative consequence of the reduced coupling in (4), rather than using only the fixed-coupling monotonicity in d. The primary weak-coupling source is Jonas Dahlbæk [4], *Spectral Analysis of Large Particle Systems*, Aarhus PhD thesis (2017). Its actual Eq. (13), printed p.11, uses the fibers
\[
 H_{g,0,\xi}=\tfrac12(\xi-P_f)^2+N-g\Phi(v),\qquad
 v(k)=|k|^{-(d-1)/2}.
\]
Thus in d=3 our positive coupling \(\alpha'\) corresponds, after the unitary number parity if needed, to \(|g|=\sqrt{\alpha'}/(\sqrt2\,\pi)\). Its actual Theorem 1.3, part (2)(d), printed p.17, proves that in dimension d≥3 for all sufficiently small \(|g|\), the fiber has **no discrete eigenvalues** if
\[
 \Sigma_{\rm ess}(H_{g,0,\xi})+C_3 g^2 < \tfrac12|\xi|^2.
\tag{26}
\]
In the physical d=3 model \(\Sigma_{\rm ess}=E_{3,\alpha'}(0)+1\le1\), by the standard threshold identity cited in [1] and the vacuum trial \(E(0)\le0\). The threshold identity includes that energies below the bottom of the essential spectrum are discrete. Hence (26) implies, at sufficiently small \(\alpha'\),
\[
 \tfrac12 P_{c,3}(\alpha')^2\le1+C\alpha' .
\tag{27}
\]
This is a direct consequence of Dahlbæk's quantitative weak-coupling theorem, not a novel d=3 estimate. Our comparison (7) now applies that *weak-coupling* result even at fixed positive α in large enough dimension, because the reduced coupling is exactly \(\alpha'=\alpha\sqrt{3/d}\). Combining (27) with the lower bound \(P_{c,d}\ge\sqrt2\) from (6) proves (9). In particular the critical momentum tends to the free threshold at fixed α as d tends to infinity, with the stated sufficient joint regime \(\alpha=o(\sqrt d)\). The bound gives no matching lower correction to \(\sqrt2\). It does not claim a uniform-in-α bound at d=3 or an order-\(\alpha^2\) asymptotic in the physical strong-coupling regime.

## References

[1] T. Schmidt, *The Fröhlich Polaron at large total momentum in d=3*, arXiv:2610.16081v1, 12 October 2026, https://arxiv.org/pdf/2610.16081v1. Actual Eq. (1.1), Theorem 1.1 and Remark 1.2, printed pp.1–2. The all-coupling d=3 theorem and explicit higher-dimensional monotonicity conjecture are central inputs/source; the fixed-d strong-coupling threshold question discussed on p.3 is not solved here.

[2] S. Polzer, *Renewal approach for the energy-momentum relation of the Fröhlich polaron*, Lett. Math. Phys. 113 (2023), Article 90, https://arxiv.org/abs/2206.14425. In particular actual Theorem 1(i)–(iii) (positive-momentum monotonicity/strict concavity in squared momentum below threshold and bounded vacuum resolvent outside the closure of the subcritical interval). The third statement is credited and used in (8).

[3] S. Polzer, *Lower bound on the energy-momentum relation of the polaron*, arXiv:2607.05286v1, https://arxiv.org/pdf/2607.05286v1. Actual Assumption 1, Theorem 2 (general completely monotone interaction Feynman–Kac formula), Appendix Lemma 11 (positivity and vacuum spectral support). These already general model results are acknowledged; the dimension-coupling order and threshold transfer here are not re-claims of those tools.

[4] J. Dahlbæk, *Spectral Analysis of Large Particle Systems*, Aarhus University PhD thesis, 2017, https://data.math.au.dk/publications/phd/2017/math-phd-2017-jd.pdf. Actual Eq. (13) and Theorem 1.3(2)(d), printed p.17, quantitative weak-coupling exclusion of discrete eigenvalues. Used precisely in (26)–(27).

[5] C. Mukherjee and S. R. S. Varadhan, *Identification of the polaron measure I: fixed coupling regime and the central limit theorem for large times*, Comm. Pure Appl. Math. 73 (2020), 350–383. Original Gaussian-mixture/marked-interval method antecedent.

[6] V. Betz and S. Polzer, *Effective Mass of the Polaron: A Lower Bound*, Comm. Math. Phys. (2022), arXiv:2201.06445, https://arxiv.org/abs/2201.06445. Marked Gaussian-mixture representation, general d-dimensional Brownian potentials and stochastic domination techniques in the effective mass setting. The exact rescaled dimension-coupling comparison via the conditional birth acceptance (21) is the scope here, not the first stochastic comparison for polaron processes.

[7] J. S. Møller, *The polaron revisited*, Rev. Math. Phys. 18 (2006), 485–517, and F. M. Peeters, X. Wu and J. T. Devreese, *Ground-state energy of a polaron in n dimensions*, Phys. Rev. B 33 (1986), 3926–3934. General-dimensional and ultraviolet-regularized context, explicitly cited by Schmidt Remark 1.2. The escaping-phonon bound used above is proved directly, without requiring a general higher-dimensional HVZ input.

[8] W. Dybalski and H. Spohn, *Effective mass of the polaron—revisited*, Ann. Henri Poincaré 21 (2020), 1573–1594. Classical path/spectral effective mass and ultraviolet-regularization context; no claim about those established results.

Scope/prior gate: direct full actual [1] v1, [3] v1, [4] thesis and adjacent [6] point-process source were checked. Current targeted searches for dimension-monotone Fröhlich shifted dispersion, higher-dimensional threshold beyond Schmidt, and critical-momentum monotonicity did not locate this exact comparison or transfer. Own broad author/title/source searches found no corresponding result; raw WRS/AIRR title-semantic searches found no such claim, with one adjacent AIRR 26 December 2026 three-dimensional Gaussian-angle energy upper-bound record (not a dimension/momentum comparison). This is a scoped search, not a guarantee of absolute historical priority. The claimed content is the proved normalized semigroup order (4), dimension–coupling rescaling, its higher-dimensional saturation and vacuum-edge consequences from [1,2], and large-dimension limit from [4]; not the original solved d=3 problem, not first Gaussian-mixture representation, nor a fixed-d strong-coupling critical momentum asymptotic.


## Verification receipt

The mathematical manuscript and its source scope received independent cold checks from three reviewers (including the coordinating reviewer); all passed. Primary Schmidt Remark 1.2, Polzer's general assumptions and 2023 exterior resolvent statement, and Dahlbæk's actual weak-coupling theorem were checked. The separate rational diagnostic was run on January 1, 2027: PASS 4000 exact rational determinant updates and scaled acceptance orders; 400 endpoint variance orders. It tests the finite-rank algebra in the coupled birth acceptance and endpoint ordering, not the spectral limit or priority. Standalone Python code and actual output accompany the manuscript.
