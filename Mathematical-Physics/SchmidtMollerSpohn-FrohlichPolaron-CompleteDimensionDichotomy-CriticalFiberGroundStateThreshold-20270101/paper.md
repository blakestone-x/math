# The dimension transition at the Fröhlich polaron's critical fiber

Blake Stone — 1 January 2027

## 1. Statement and scope

Consider the optical Fröhlich family in dimension \(d\ge2\) with kinetic coefficient \(1/2\), phonon energy 1 and Coulomb path normalization,
\[
 H(P)=\tfrac12|P-P_f|^2+N-\Phi(g),\qquad
 g(k)^2=\frac{\alpha\Gamma((d-1)/2)}{2\pi^{(d+1)/2}}|k|^{-(d-1)},\quad\alpha>0.
\]
The minus sign is the unitary number-parity gauge. All Fock-space inequalities concerning component positivity below use this gauge. Write \(E(p)=\inf\sigma H(P)\), \(p=|P|\), \(E_*=E(0)+1\), \(P_c=\sup\{p:E(p)<E_*\}\).

We use the exact dimension-comparison theorem [1] and the all-dimensional essential-spectrum and renewal theorem [2]. Together these prove \(\sigma_{\rm ess}(H(P))=[E_*,\infty)\), subcritical isolated ground states, finite \(P_c\) for every \(d\ge3\), and no ground state at every \(p>P_c\). The remaining concerns are the precise boundary fiber and the two-dimensional case.

**Theorem.** For every fixed \(\alpha>0\), the following hold.

* In \(d=2\), \(P_c=+\infty\). Every finite-momentum fiber has an isolated simple ground state.
* In \(d=3,4\), \(P_c<\infty\). The fiber has a ground state exactly for \(0\le p<P_c\); at \(p=P_c\) it has none.
* In every \(d\ge5\), \(P_c<\infty\). The fiber has a ground state exactly for \(0\le p\le P_c\), and the endpoint ground state is an eigenvector at the lower endpoint of essential spectrum, not an isolated eigenvalue. Along any fixed radial direction the positive normalized subcritical ground states converge strongly to the normalized endpoint ground state. In particular the vacuum overlap has a strictly positive limit. The one-sided derivative of energy as a function of \(p^2\) at \(P_c^2\) from below is strictly positive; the plateau derivative from above is zero.

The d=2 and d=3,4 phenomena have important classical precedents. Møller's [3, Theorem 2.6(i),(ii)] proves exactly the low-dimensional isolated-versus-absent behavior for square-integrable couplings with locally positive essential infimum, extending earlier works of Spohn and Fröhlich. The same paper's subsequent ultraviolet extension assumes \(\omega^{-1/2}v\in L^2\), thus expressly does not include the uncut optical Fröhlich form factor here (\(\omega=1\)). Gerlach–Kalina [4] explicitly note known lower-dimensional contrast. Polzer's published 2023 article [6, §1, paragraph before Theorem 1] further explicitly states that for Fröhlich models in dimensions one and two the full momentum interval is subcritical, citing Spohn [7]. Thus the two-dimensional part below is a self-contained ultraviolet-uniform verification of a known qualitative result. We rigorously transfer the low-dimensional reasoning to the uncut model; we do not claim first discovery of that qualitative contrast. The distinctive endpoint result is the actual higher-dimensional embedded eigenstate at the finite critical momentum, with a compactness proof that does not assume ultraviolet tightness from the number bound alone. The finite threshold itself was established in d=3 by Schmidt [5] and in higher dimensions through [1]; it is not reproved here.

## 2. Uniform form estimates and sharp cutoffs

We record the precise facts needed from [1]. Let \(K(P)=\tfrac12|P-P_f|^2+N\) and \(H_R(P)=K(P)-\Phi(g_R)\), \(g_R=1_{\{|k|\le R\}}g\). The free form domain is common for P in compact sets. The field forms have an arbitrarily small relative bound, uniformly in P and in the sharp cutoff:
\[
 H(P),H_R(P)\ \ge\ cK(P)-C,\quad c>0,\ C<\infty,\qquad R\ge1.
 \tag{1}
\]
Moreover the commutator tail estimate gives
\[
 |(H-H_R)(P)[v]|\le\epsilon_R\big(K(P)[v]+\|v\|^2\big),\quad \epsilon_R\to0.
 \tag{2}
\]
Indeed for a tail f the norm of the vector \(k_\ell f/|k|^2\) squared summed over \(\ell\) is \(\int |f|^2/|k|^2\), here \(O(R^{-1})\), and the form commutator against \(P_f-P\) proves (2). Both estimates are uniform in P over the entire momentum space. At bounded P the free form norms are uniformly equivalent, so the corresponding resolvent convergence holds from Hilbert space to the common free form domain, uniformly in P on compact sets and on compact subsets of the common resolvent regions. This follows directly by the bounded sandwich of the form perturbation in (2) with a positive free-form reference operator. Analytic dependence on P follows by the same sandwich because the difference of the kinetic forms is linear-quadratic in P.

We shall also use the stronger global energy approximation
\[
 \sup_{P\in\mathbb R^d}|E_R(P)-E(P)|\longrightarrow0.          \tag{3}
\]
Here and below \(E_R(P)=\inf\sigma H_R(P)\), and by rotation invariance the notation E_R(p) is equivalent. To prove (3), the bottom \(E(P)\) is uniformly bounded above by \(E(0)+1\) by [1], and uniformly bounded below by (1). A unit form vector approximating its bottom to error at most one has \(K(P)[v]\le C'\) uniformly in P, by (1). Equations (1),(2) therefore give \(E_R(P)\le E(P)+C''\epsilon_R\) after taking the approximate minimization error to zero. In particular \(E_R(P)\) is uniformly bounded above. Interchanging the operators in this argument and using the second lower bound in (1) proves the reverse inequality. Thus (3) does not rely on exact momentum monotonicity of the sharp cutoff model.

For the Gaussian-mark cutoff \(\widetilde H_M\) used in [1,2], the same assertions hold on compact momentum sets and (1) holds globally. Its coupling \(\widetilde g_M\) is nonnegative and is bounded above by g, increasing locally pointwise away from zero; its energy has a global minimum at zero by the exact finite-cutoff Gaussian integral. Throughout the proof we use sharp cutoffs for high-mode decoupling and Gaussian cutoffs when we need exact nonnegative covariance monotonicity.

## 3. Pull-through identities, including at a putative edge eigenvector

We give the domain justification for the ultraviolet-singular formula. Let \(\psi\in D(H(P))\) be a normalized ground vector with energy \(e\le E_*\). Estimate (1) implies \(\psi\in D(N^{1/2})\), so \(a(k)\psi\) is a well-defined element of \(L^2(\mathbb R^d;{\cal F})\) with squared norm integral \(\langle N\rangle_\psi\). For subcritical e, every momentum k has \(E(P-k)+1-e>0\); for e=E_* it is positive provided \(k\ne P\), by the strict global minimum of the energy established in [2] (strict increasing initially and nondecreasing thereafter).

The desired identity on this open resolvent set is
\[
 a(k)\psi=g(k)(H(P-k)+1-e)^{-1}\psi\quad\text{a.e.}          \tag{4}
\]
For the finite sharp cutoff, it is the standard Fock commutator identity with the sign of the field as chosen here. For completeness, let \(\varphi\in D(H_R(P))\) and \(r=(H_R(P)-e)\varphi\in D(N^{1/2})\). For smooth compact k tests and finite-particle smooth compact vector tests in the other variables, the creation integral and commutators give
\((H_R(P-k)+1-e)a(k)\varphi=a(k)r+g_R(k)\varphi\) in the distributional weak sense. One way to justify the identity is to test against vector-valued functions \(F(k)\) in the algebraic product of smooth compact k tests and a countable dense free operator core. The wavepacket creation operator
\[
 ({\cal C}F)^{(m+1)}(k_0,\ldots,k_m)
 =\sqrt{m+1}\,{\rm Sym}\{F^{(m)}(k_0;k_1,\ldots,k_m)\}
\]
maps such functions into the free operator core, and its adjoint pairing is integration against \(a(k)\varphi\). The commutator on these vectors is verified directly on particle-number components. The regular operator has the same operator domain as \(K(P)\), and the algebraic core is a core for every fixed P. Since \(r\in D(N^{1/2})\), both right-hand terms are locally square-integrable. Countability of the core and Fubini give the weak equation at almost every k; self-adjointness then gives the operator-domain equation at those k. In any compact region of strict resolvent positivity it can be inverted.

Now choose \(b>0\) large enough that \(H_R(P)+b\) and \(H(P)+b\) are strictly positive, and put
\[
 \varphi_R=(e+b)(H_R(P)+b)^{-1}\psi,\qquad
 r_R=(H_R(P)-e)\varphi_R=(e+b)(\psi-\varphi_R).
\]
By (2) and the resolvent convergence to the free form domain, \(\varphi_R\to\psi\) and \(r_R\to0\) in that domain. In particular \(a(\cdot)\varphi_R\to a(\cdot)\psi\) and \(a(\cdot)r_R\to0\) in \(L^2(dk;{\cal F})\). On each compact region of the strict resolvent set, (3) bounds the inverses of \(H_R(P-k)+1-e\) uniformly for large R, and form convergence gives their uniform operator-norm convergence to the uncut inverses. Also \(g_R\to g\) locally in \(L^2\). Passing to the limit in the regular identity proves (4) there, and exhaustion proves it almost everywhere. This argument does not assume the existence of cutoff ground states converging to a putative boundary eigenvector.

## 4. Non-existence at the critical fiber in d=3,4

Assume \(d=3\) or 4 and \(p=P_c\). The nonzero momentum \(P\) has \(|P|\ge\sqrt2\); indeed the energy shift is bounded above by \(p^2/2\). Suppose a normalized ground vector \(\psi\) exists, with energy \(E_*\). By positivity improvement choose it nonnegative with \(\langle\Omega,\psi\rangle>0\). The positive normalized low-momentum ground vector \(\psi_q\), \(|q|\) small, is analytic up to the normalization and continuous, with a positive vacuum component bounded below uniformly on a small ball around zero. Consequently
\[
 \langle\psi_q,\psi\rangle
 \ge\langle\psi_q,\Omega\rangle\langle\Omega,\psi\rangle\ge c_0>0.
\]
Set \(k=P-q\) in (4), project onto the low-momentum ground state of \(H(q)\) and use (1) and (6) of [1]:
\[
 \|a(P-q)\psi\|
 \ge g(P-q)\frac{\langle\psi_q,\psi\rangle}{E(|q|)-E(0)}
 \ge \frac{c_1}{|q|^2}, \qquad 0<|q|<\delta.
\]
Here g is bounded below in the chosen compact ball about the nonzero P, and \(E(q)-E(0)\le |q|^2/2\). The squared lower bound has divergent integral precisely when \(d\le4\). This contradicts the finite number form norm. The low-dimensional regular-case obstruction of [3, Theorem 2.6(ii)] is thus valid also for the uncut model without assuming the ultraviolet-regular pull-through formula at the boundary.

## 5. Existence and strong convergence at the critical fiber in d≥5

Fix \(d\ge5\) and final momentum \(P_* = P_c e\) with unit vector e. Choose any radial sequence \(P_j=p_j e\to P_*\) with \(0\le p_j<P_c\). Put \(e_j=E(p_j)\), so \(e_j\to E_*\), and choose positive normalized isolated ground vectors \(\psi_j\). We prove precompactness in Fock norm.

### 5.1 Number bound and ultraviolet tightness

From (1), \(\sup_j(K(P_j)[\psi_j])<\infty\) and in particular \(\sup_j\langle N\rangle_{\psi_j}<\infty\). Thus particle-number truncation is uniformly good. This alone does not exclude pairs of large and oppositely directed phonons, so a separate tightness argument is necessary.

By (3), let \(a_R=\sup_P|E_R(P)-E(P)|\to0\). The cutoff form exactly decouples high-momentum phonons with \(|k|>R\):
\[
 {\cal F}\cong{\cal F}_{\le R}\otimes{\cal F}_{>R},\qquad
 H_R(P)\big|_{\text{n high phonons}}
 = H_R^{\le R}(P-\textstyle\sum_{\ell=1}^n k_\ell)+n
\]
as a direct integral over the n high momenta. The low-mode fiber bottom in this expression is at least the bottom \(E_R(P-\sum k_\ell)\) of the full cutoff fiber, since the no-high sector is a reducing summand of that full cutoff. Let \(Q_R\) be the projection onto at least one high phonon, which commutes with \(H_R(P)\).

For two or more high phonons the bottom is at least \(E(0)+2-a_R\). For exactly one high phonon, and \(|P|\le P_c+1\), choose R so large that \(|P-k|\ge1\). The strict global minimum and monotonicity of full E imply \(E(|P-k|)\ge E(0)+h\), where \(h=E(1)-E(0)>0\). Thus the one-high sector bottom is at least \(E_*+h-a_R\). Put \(c_2=\tfrac12\min(h,1)>0\). For large R both high sector bounds are at least \(E_*+c_2\), while the no-high sector bottom is at least \(E(P)-a_R\). As \(E(P_j)\le E_*\), the spectral form decomposition yields
\[
 H_R(P_j)[\psi_j]\ge E(P_j)-a_R+c_2\|Q_R\psi_j\|^2 .
\]
On the other hand, (2) and the uniform free form bound give \(H_R(P_j)[\psi_j]\le e_j+O(\epsilon_R)\). Consequently
\[
 \sup_j\|Q_R\psi_j\|^2\le (a_R+C\epsilon_R)/c_2\to0.         \tag{5}
\]
This controls all high phonons, not merely their total field momentum.

### 5.2 Local equicontinuity and integrable threshold singularity

There is a constant \(c>0\) such that
\[
 E(q)-E(0)\ge c\min(|q|^2,1).
 \tag{6}
\]
For instance concavity of the shifted energy in squared magnitude and strict positivity at magnitude 1 imply the bound on \(|q|\le1\), and monotonicity implies it on \(|q|\ge1\). In particular this does not require a separate finite effective-mass theorem.

Apply (4) to the subcritical \(\psi_j\). Positivity of the resolvent gives
\[
 \|a(k)\psi_j\|\le
 \frac{g(k)}{E(|P_j-k|)+1-e_j}
 \le \frac{g(k)}{c\min(|P_j-k|^2,1)}
 \tag{7}
\]
away from the exceptional point where the last denominator is zero. For a ball about \(P_*\) of radius \(r<|P_*|/4\), g is bounded and, if \(|P_j-P_*|\le r\), integration of (7) gives
\[
 \int_{|k-P_*|\le r}\|a(k)\psi_j\|^2 dk
 \le C\int_{|u|\le2r}|u|^{-4}du\le C' r^{d-4}.
 \tag{8}
\]
For a ball about zero of radius \(r<|P_*|/4\), all sufficiently large j have \(|P_j-k|\ge |P_*|/2\), so (7) gives an integral bound \(C\int_{|k|\le r}g(k)^2 dk=O(r)\). Thus both potential exceptional regions have vanishing local \(L^2\) mass along the tail of the sequence. Finitely many earlier vectors require no uniform formula; they have individual integrable annihilator functions and hence their small-ball masses also vanish. Equivalently, we may choose any sufficiently late subsequence and use (8) for all its terms after a finite prefix for each fixed radius.

On a compact momentum set away from \(\{0,P_*\}\), the denominators of (7) have uniform positive lower bounds for large j. There the map
\[
 k\mapsto (H(P_j-k)+1-e_j)^{-1}
\]
is uniformly locally Lipschitz in norm. Here is a direct form argument: over a slightly larger compact set the free form norms are equivalent, kinetic form differences are bounded by \(C|k-k'|\) in that common form norm, and the shifted operators have a uniform positive lower bound and the lower estimate (1). Adding a fixed positive multiple of their operator bound to (1) gives uniform coercivity in the common form norm. The form-resolvent identity (or sandwiching this difference between the two uniformly bounded Hilbert-to-form resolvents) gives the claimed norm Lipschitz estimate. Since g is smooth away from zero, (4) proves uniform vector-valued Lipschitz continuity of \(a(k)\psi_j\) on such compact sets (using the displayed resolvent formula as a representative).

### 5.3 Strong compactness

For any fixed \(m\ge1\), the m-particle wave function has tight support in all its variables by (5). To check uniform translation continuity in one variable, use \(a(k)\psi_j\), whose \((m-1)\)-particle component is \(\sqrt m\,\psi_j^{(m)}(k,\cdot)\). The integrated squared difference in k over a fixed compact set away from the two exceptional balls tends uniformly to zero with the translation, by the preceding local Lipschitz estimate. On enlarged exceptional balls, the squared norm difference is bounded by twice the current and translated squared norms and hence tends uniformly to zero as the radii shrink, using (8) and the corresponding zero-ball estimate, after ignoring a finite prefix for each radius. Outside a large compact set, the corresponding m-sector integrals (not the entire \(a(k)\)-field integral) are uniformly small by (5), also after any sufficiently small translation. This proves translation continuity uniformly in j: choose the cutoffs/radii for a given error, deal with the finite exceptional prefix by individual \(L^2\) translation continuity, and then reduce the translation size. Symmetry gives the same result for all remaining variables. The Kolmogorov–Riesz theorem implies precompactness of each fixed m-sector in its \(L^2\) norm. The vacuum component lies in a bounded finite-dimensional set. Diagonal subsequence extraction, with the uniform particle-number truncation from §5.1, now gives norm convergence along a subsequence
\(\psi_{j_\ell}\to\psi_*\in{\cal F}\), \(\|\psi_*\|=1\).

Finally choose a common strictly sub-spectral point \(-b\) for these fibers. Norm-resolvent continuity of the forms in P implies
\[
 (H(P_*)+b)^{-1}\psi_*
 =\lim_{\ell}(H(P_{j_\ell})+b)^{-1}\psi_{j_\ell}
 =(E_*+b)^{-1}\psi_*.
\]
Thus \(\psi_*\) is an actual endpoint ground eigenvector. It is at the lower endpoint of essential spectrum, by [2]. Positivity improvement makes it simple with strictly positive vacuum component. Any subsequential limit of the positive normalized subcritical eigenvectors must equal this uniquely normalized positive eigenvector. Sequential precompactness therefore proves strong convergence of the entire radial family.

## 6. Positive left slope at the high-dimensional boundary

The renewal notation from [2] is
\[
 M(p,\lambda)=\int e^{-p^2\sigma^2/2+\lambda\tau}d\mu,\qquad
 G_p(\lambda)=\frac1{(p^2/2-\lambda)(1-M(p,\lambda))}.
\]
The fixed positive cycle variance \(\sigma^2\) satisfies \(0<\sigma^2\le\tau\). Existence of the endpoint vacuum atom \(a_*=|\langle\Omega,\psi_*\rangle|^2>0\) and the exact resolvent identity give \(M(P_c,E_*)=1\). Define the probability law
\(d\nu=e^{-P_c^2\sigma^2/2+E_*\tau}d\mu\).
Also by spectral monotone convergence
\[
 \lim_{h\downarrow0}hG_{P_c}(E_*-h)=a_*.
\]
By the resolvent identity and \((1-e^{-h\tau})/h\uparrow\tau\),
\[
 0<\mathbb E_\nu \tau
 =\frac{1}{(P_c^2/2-E_*)a_*}<\infty.                         \tag{9}
\]
The denominator is positive because \(E_* = E(P_c)<P_c^2/2\), proved in [2]. In particular \(0<\mathbb E_\nu\sigma^2\le\mathbb E_\nu\tau<\infty\).

For \(p<P_c\) set \(h_p=P_c^2-p^2>0\) and \(k_p=(E_*-E(p))/h_p\). Since both the endpoint and subcritical renewal transforms are exactly one,
\[
 1=\mathbb E_\nu\exp\big(h_p[\sigma^2/2-k_p\tau]\big).
\]
Jensen and (9) give \(k_p\ge\mathbb E_\nu\sigma^2/(2\mathbb E_\nu\tau)>0\). Concavity of \(z\mapsto E(\sqrt z)\) guarantees existence of its left derivative at \(z=P_c^2\) as the limit of these secant slopes; the slopes are bounded above by \(1/2\) (concavity and the zero-momentum shift upper bound). Thus the left derivative is strictly positive. Above the critical value the energy is flat. This is an exact cusp assertion; no formula for the critical momentum itself is inferred from (9).

## 7. The two-dimensional uncut model

This section explains the ultraviolet-uniform version of the classical low-dimensional bound-state mechanism. The (regular-coupling) qualitative phenomenon is not new, as described in §1.

Fix \(d=2\) and \(P\ne0\). Work first with the Gaussian-mark cutoff \(\widetilde H_M(P)\), write \(e_M(q)=\inf\sigma \widetilde H_M(q)\), and put \(e_{*,M}=e_M(0)+1\). Its essential spectrum begins at this value by [3, Theorem 2.1] exactly as in [2]. For \(|q|<1\) the bound \(e_M(q)-e_M(0)\le |q|^2/2\) guarantees an isolated positive normalized ground vector \(\eta_{q,M}\). All cutoff statements for low q are uniform for large M. More explicitly the uncut zero-momentum ground state is isolated simple by [2]; norm-resolvent convergence implies its rank-one spectral projection and its vacuum overlap are limits of the corresponding cutoff projections. The form sandwich yields uniform norm-resolvent continuity in q near zero and large M, so a fixed spectral contour separating the simple zero-momentum ground state and the rest of the spectrum stays in the resolvent set for every sufficiently small q and all sufficiently large M. Consequently, for some fixed \(\delta_0>0\) and \(a>0\),
\(\langle\Omega,\eta_{q,M}\rangle\ge a\) on \(|q|\le\delta_0\). Positive normalized vectors may be chosen continuously, and \(\langle N\rangle_{\eta_{q,M}}\) is uniformly bounded by (1). This uses only an isolated low-momentum eigenstate, not the sought arbitrary-momentum one.

Choose \(\delta_0\) smaller if necessary so \(\delta_0<|P|/4\) and \(\delta_0<1\). The cutoff pull-through identity and minimum energy at zero give
\[
 \|a(P-q')\eta_{q,M}\|
 \le \frac{\widetilde g_M(P-q')}{1-|q|^2/2}\le C
 \quad (|q|,|q'|\le\delta_0).
 \tag{10}
\]
Here and below constants may depend on fixed \(P,\alpha,\delta_0\) but not on large M. On this compact nonzero set \(\widetilde g_M\) is bounded above and below by positive constants uniformly in large M. The same pull-through gives a **positive lower** estimate. Let
\(R=(\widetilde H_M(q-P+q')+1-e_M(q))^{-1}\).
Its positivity-preserving property in the sign gauge, and \(\eta_{q,M}\ge a\Omega\), imply
\[
 \langle\Omega,a(P-q')\eta_{q,M}\rangle
 \ge \widetilde g_M(P-q') a\langle\Omega,R\Omega\rangle
 \ge \frac{\widetilde g_M(P-q')a}
 {|q-P+q'|^2/2+1-e_M(q)}.
\]
The second inequality is Jensen's inequality for the inverse of a strictly positive operator in the vacuum spectral law; its denominator is bounded above uniformly by (1). Since \(\eta_{q',M}\ge a\Omega\), it follows that
\[
 \widetilde g_M(P-q)\langle\eta_{q',M},a(P-q')\eta_{q,M}\rangle
 \ge c_3>0.
 \tag{11}
\]
This is only a compact nonzero k estimate and entails no infrared or ultraviolet inverse lower bound.

Let \(f\ge0\), real, supported on \(|q|\le\delta\le\delta_0\), square-integrable, and form the trial vector
\[
 J_M f=\int f(q)a^\dagger(P-q)\eta_{q,M}\,dq.
\]
This creation integral is the wavepacket operator \({\cal C}\) of §3 applied to \(F(k)=f(P-k)\eta_{P-k,M}\). In general
\(\|{\cal C}F\|^2\le\int\|(N+1)^{1/2}F(k)\|^2dk\), by contraction of symmetrization on each sector. Hence
\[
 \|J_M f\|^2\le C\int f^2.
 \tag{12}
\]
The resolvent of the regular cutoff Hamiltonian has common operator domain \(D(P_f^2+N)\). On the compact small-q ball its isolated simple projections are continuous also into this operator domain, by ordinary type-(A) resolvent perturbation at fixed M. Thus the vectors \(\eta_{q,M}\) are bounded in this domain there, for fixed M (no uniform graph-domain bound in M is needed). In particular \(J_M f\) belongs to the free form domain. Indeed the sector symmetrization estimate for the number half-norm reduces to \(\int\|(N+1)F\|^2\); for the kinetic half-norm it reduces to \(\int\|(N+1)^{1/2}(q-P_f)F\|^2\), bounded by the square of the common graph norm since N commutes with field momentum. Testing against the algebraic finite-particle compact operator core gives the commutation identity
\[
 (\widetilde H_M(P)-e_{*,M})J_M f
 = J_M[(e_M(q)-e_M(0))f(q)]
   -\int f(q)\widetilde g_M(P-q)\eta_{q,M}\,dq.               \tag{13}
\]
The right side belongs to the Hilbert space by (12) and boundedness on the compact set. The core test therefore gives the domain identity for the full self-adjoint operator. The creation vector measurability follows from continuous \(q\mapsto\eta_{q,M}\) and the jointly measurable pull-through field in (10); it can also be checked using sector symmetrization directly. The mechanism of (13) is the same commutator underlying [5, Proposition 3.4], here entirely at a regular cutoff with the sign-gauged negative interaction.

The Gram identity (canonical commutation relation, or direct symmetrization) is
\[
 \langle J_M f,J_M u\rangle
 =\int f(q)u(q)dq+
 \iint f(q')u(q)\,
       \langle a(P-q)\eta_{q',M},a(P-q')\eta_{q,M}\rangle\,dq\,dq'.
 \tag{14}
\]
The interchange of variables is valid with these jointly measurable fields; (10) bounds the exchange term. Since all components are real nonnegative, (14) also ensures \(\|J_M f\|^2\ge\int f^2>0\) for \(u=f\ne0\).

Apply (14) with \(u=(e_M(q)-e_M(0))f\), whose coefficient lies between zero and \(|q|^2/2\). The first term in (13) then contributes at most
\(\tfrac12\int |q|^2 f^2+C\delta^2(\int f)^2\).
The scalar product of the second term in (13) with \(J_M f\) is at least \(c_3(\int f)^2\) by (11). Thus
\[
 \langle J_M f,(\widetilde H_M(P)-e_{*,M})J_M f\rangle
 \le \tfrac12\int |q|^2 f^2+
       (C\delta^2-c_3)(\int f)^2 .                           \tag{15}
\]
Choose a fixed \(\delta\le\delta_0\) with \(C\delta^2\le c_3/2\). In two dimensions use \(f(q)=1_{\{|q|<\delta\}}/(|q|^2+\varepsilon)\). Exact polar integration gives
\[
 \int f=\pi\log(1+\delta^2/\varepsilon),\qquad
 \int |q|^2 f^2=
 \pi\left(\log(1+\delta^2/\varepsilon)
                +\frac{\varepsilon}{\delta^2+\varepsilon}-1\right).
\]
The ratio of the second expression to the square of the first goes to zero. Choose one sufficiently small positive \(\varepsilon\), fixed independently of M. Then (15) is bounded above by a strictly negative constant \(-\zeta<0\), while (12) bounds the trial norm above by a fixed finite positive multiple of \(\int f^2\). This gives a strict positive gap below \(e_{*,M}\) uniform in all large M. Passing to the uncut norm-resolvent bottom limits proves \(E(P)<E_*\). Zero momentum is already isolated. Since P was arbitrary, \(P_c=+\infty\) in dimension two.

The choice of a uniform gap at each fixed P is essential: merely applying the classical regular theorem at each M and taking an ultraviolet limit could lose the gap. The trial calculation prevents precisely that failure.

## References

[1] Blake Stone, *The Fröhlich polaron in higher dimensions: dimension–coupling comparison, absence of large-momentum ground states, and the large-dimension threshold*, January 1, 2027. https://github.com/blakestone-x/math/blob/9cd6b6f9ee411a39c2d2cc470214ee07de1802a7/Mathematical-Physics/SchmidtPolzer-FrohlichPolaron-HigherDimensionThreshold-MonotoneDimensionCoupling-ExactLargeDimensionLimit-20270101/paper.md. Companion paper: full ultraviolet form construction, finite-time determinant coupling, finite higher-dimensional threshold and large-dimension limit.

[2] Blake Stone, *The individual critical momentum of the higher-dimensional Fröhlich polaron: exact spectral threshold and renewal classification*, January 1, 2027. https://github.com/blakestone-x/math/blob/6e388f7ca2ae0c302f624a807981f9700289398b/Mathematical-Physics/SchmidtPolzer-FrohlichPolaron-AllDimension-IndividualThresholdRenewalExactGroundStateClassification-20270101/paper.md. Companion paper: essential-spectrum transfer from Møller, exact renewal transfer from Polzer, strict subcritical dispersion, absence of ground states strictly above the individual threshold.

[3] Jacob Schach Møller, *The polaron revisited*, Rev. Math. Phys. 18 (2006), 485–517, DOI 10.1142/S0129055X0600267X. Actual author's PDF https://data.math.au.dk/publications/pp/2006/imf-pp-2006-04.pdf, Theorem 2.6 (printed preprint p. 8) and its subsequent ultraviolet restriction. This classical low-dimensional regular-coupling theorem and its Spohn/Fröhlich antecedents are explicitly credited.

[4] B. Gerlach and F. Kalina, *Energy spectrum of the optical polaron at finite total momentum*, Phys. Rev. B 60 (1999), 10886, https://doi.org/10.1103/PhysRevB.60.10886. Its actual abstract notes the known lower-dimensional qualitative contrast. We make no priority claim on that contrast.

[5] Tobias Schmidt, *The Fröhlich Polaron at large total momentum in d=3*, https://arxiv.org/abs/2610.16081v1. Actual Theorem 1.1, Remark 1.2, Proposition 3.4 and Remark 5.3 (failure of the quadratic integrability in dimensions 1 and 2). His threshold theorem and the creation channel identity are credited.

[6] Steffen Polzer, *Renewal approach for the energy-momentum relation of the Fröhlich polaron*, https://arxiv.org/abs/2206.14425v2. Published version https://link.springer.com/article/10.1007/s11005-023-01711-w; §1 explicitly cites Spohn for the known d=1,2 all-momentum subcritical interval and Møller for d=3,4 regular-coupling absence. Propositions 2–3, Remark 4 and Corollary 5. Exact dimension-three renewal relation and exterior absence; used through [2].

[7] Herbert Spohn, *The polaron at large total momentum*, J. Phys. A: Math. Gen. 21(5) (1988). Explicit low-dimensional antecedent cited in [6, reference 24] and [3].

All dimension statements refer to the specified uncut Coulomb-normalized optical Fröhlich fibers. There is no claim about other dispersions, massless fields, or a measured material transition.


## Audit receipt

The full proof, including the ultraviolet-uniform two-dimensional test, endpoint pull-through, high-mode tightness, sector compactness and the high-dimensional one-sided slope, passed three cold mathematical reviews. The source review directly checked Møller's regular-coupling theorem and ultraviolet limitation, Polzer's published low-dimensional attribution to Spohn, and Schmidt's higher-dimensional question; the known lower-dimensional phenomena are credited. The scoped current search did not locate an exact all-coupling uncut d≥5 critical-fiber eigenstate theorem.
