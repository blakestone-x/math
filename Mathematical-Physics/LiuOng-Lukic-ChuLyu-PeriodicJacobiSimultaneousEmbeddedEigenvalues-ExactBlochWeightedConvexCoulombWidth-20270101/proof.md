# Exact simultaneous embedded-eigenvalue envelopes for periodic Jacobi operators: a discrete Bloch-weighted convex criterion

## Abstract

For a real periodic Jacobi background with positive hopping coefficients, perturbed only on its diagonal, we establish the exact simultaneous embedded-eigenvalue feasibility region under a fixed signed Coulomb-scale asymptotic coefficient envelope. For any finite or countable list of regular band-interior energies whose Bloch angles are jointly rationally independent with the lattice, realizability is equivalent to one family of convex support inequalities. These inequalities average the resultant length of independent unit vectors weighted by the inverse Bloch phase velocities over the periodic cell. Every feasible boundary point is attained under the asymptotic envelope, not merely its interior. The exact single-energy threshold is again \(\pi|dE/d\kappa|/2\) in terms of the physical per-site Bloch group velocity; the known free irrational single-target threshold and even its recently established critical attainment are explicitly credited. The new result is the simultaneous fixed-width classification on arbitrary periodic Jacobi backgrounds with the indicated independence, with a single construction for all feasible countable lists. We also give the corresponding full-line and aggregate results. The proof derives the exact generalized discrete Prüfer update, controls its summable quadratic error, proves a uniform harmonic mode sum on the finite cell times the irrational phase torus, and constructs admissible diagonal feedback coefficients from finite convex controls.

## 1. Jacobi setting and theorem

Let \(q\in\mathbb N\), let \(a_n>0\) and \(b_n\in\mathbb R\) be \(q\)-periodic sequences on \(\mathbb Z\), and use the indexing
\[
(J_0u)_n=a_nu_{n+1}+a_{n-1}u_{n-1}+b_nu_n .
\tag{1}
\]
Consider only a real diagonal perturbation
\[
(Ju)_n=a_nu_{n+1}+a_{n-1}u_{n-1}+(b_n+V_n)u_n .
\tag{2}
\]
On the right half-line \(n\geq1\) we may take the usual Dirichlet boundary \(u_0=0\) or any fixed finite real Robin relation \(u_0=\xi u_1\), incorporated as the usual real change to the first diagonal coefficient. Our construction additionally realizes solutions satisfying independently given nonzero real initial directions \((u_1,u_0)\); when these directions agree with a common prescribed selfadjoint boundary condition the solutions are eigenvectors of one common half-line operator.

Fix finite real numbers \(v_-\leq v_+\). We impose the asymptotic envelope
\[
\liminf_{n\to\infty} nV_n\geq v_-,\qquad
\limsup_{n\to\infty} nV_n\leq v_+,\qquad W=v_+-v_-.
\tag{3}
\]
The perturbation is bounded and tends to zero, so the essential spectrum of the half-line operator is the background band spectrum. This is immediate from compactness of a decaying diagonal multiplication on \(\ell^2\), by truncating finitely many sites. We prescribe only regular elliptic band-interior energies, meaning the period-\(q\) background transfer determinant is one and its trace has absolute value strictly less than two. This excludes even collapsed-gap points with repeated Floquet multiplier.

For such an energy \(E\) choose a complex Bloch solution \(\varphi_n\) of \(J_0\varphi=E\varphi\) with positive conserved current
\[
J_E=a_n\operatorname{Im}(\overline{\varphi_n}\varphi_{n+1})>0.
\tag{4}
\]
The sign is achieved by selecting one of the conjugate Floquet solutions with distinct nonreal reciprocal multipliers. Their discrete Wronskian is nonzero, and \(J_E\) is independent of \(n\) by the real background recurrence. Every \(\varphi_n\) is nonzero since otherwise this current vanishes. Write
\[
\varphi_n=e^{i\kappa(E)n}p_n,\qquad p_{n+q}=p_n,\quad
p_n=r_n e^{i\beta_n},\quad r_n>0.
\tag{5}
\]
Here \(\kappa(E)\) is the physical Bloch wavenumber *per site*, so the period multiplier is \(e^{iq\kappa(E)}\); \(\beta_n\) is any real choice of argument of the periodic complex numbers \(p_n\), made \(q\)-periodic by choosing it once on the finite residue group. Define the positive periodic weight
\[
w_E(n)=\frac{|\varphi_n|^2}{J_E}=\frac{r_n^2}{J_E}.
\tag{6}
\]
This weight is independent of Bloch amplitude normalization, constant phase, and the chosen reciprocal-lattice representative of the wavenumber.

For a finite or countable list of prescribed regular interior energies \(E_j\), let \(\kappa_j,w_j\) be the associated quantities. Assume
\[
1,\quad \frac{q\kappa_1}{\pi},\quad \frac{q\kappa_2}{\pi},\quad\ldots
\quad\text{are rationally independent},
\tag{7}
\]
meaning every finite integer linear relation is trivial. The hypothesis is invariant under reciprocal-lattice shifts or reversing any choice of phase sign. It is stronger than the milder pairwise conditions in earlier Jacobi multi-eigenvalue constructions; it excludes rational Floquet angles and resonant combinations. It is exactly what ensures the full phase Haar law in this proof. No Diophantine quantitative assumption is made.

For a finite sublist of length \(m\) and a real coefficient vector \(\lambda\), define
\[
\mathcal H_{J_0,m}(\lambda)
=\frac1q\sum_{s=0}^{q-1}
\mathbb E\left|\sum_{j=1}^m\lambda_j w_j(s)e^{i\Theta_j}\right|,
\tag{8}
\]
where the \(\Theta_j\) are independent uniform angles on \([0,2\pi]\).

**Theorem 1 (exact fixed-width Jacobi criterion).** Suppose the target list is nonempty and satisfies (7). The following are equivalent.

(i) A real diagonal perturbation satisfying (3) has every \(E_j\) as a point-spectrum energy for a common prescribed half-line boundary condition.

(ii) There is such a bounded real diagonal perturbation with
\[
\liminf nV_n=v_-,\qquad \limsup nV_n=v_+ .
\tag{9}
\]
It can vanish on an initial finite interval. Alternatively when \(v_-\geq0\), it can be strictly positive on every site.

(iii) For every finite sublist of length \(m\) and every \(\lambda\in[0,\infty)^m\),
\[
\boxed{\quad \sum_{j=1}^m\lambda_j
\leq\frac W\pi\mathcal H_{J_0,m}(\lambda).\quad}
\tag{10}
\]
For a finite list it suffices to impose this on the whole list. No nonempty list is feasible at \(W=0\).

The sufficiency construction realizes any independently prescribed real nonzero initial direction for each target solution, and gives the corresponding common-boundary eigenvectors whenever a common boundary is specified. It claims inclusion of the target list and does not assert that no other embedded eigenvalues occur. A countable feasible list is realized by one perturbation, not by a sequence of different finite operators. The asymptotic coefficient width is allowed an \(o(1)\) overshoot at individual sites, which disappears in (9).

In particular for one nonresonant regular band-interior energy, let \(E(\kappa)\) be its local Bloch band dispersion in physical per-site wavenumber. The exact minimum width is
\[
W_{\min}(E)=\frac{\pi}{2}|E'(\kappa)|.
\tag{11}
\]
We state the further aggregate and full-line consequences in Section 6.

## 2. Exact generalized Prüfer update and finite-mode averaging

We derive all factors and signs directly in the indexing (1)–(2). This is the diagonal-only specialization of the generalized Jacobi Prüfer equations of Lukić–Ong [2] and Liu–Ong [3, Eq. (89)–(90)], not priority for their transform.

For a fixed target and nonzero real solution \(u_n\), define the complex coefficient \(Z_n=R_ne^{i\eta_n}\) by
\[
(u_n,u_{n-1})=\operatorname{Im}\big(Z_n(\varphi_n,\varphi_{n-1})\big),\qquad R_n>0.
\tag{12}
\]
There is a unique \(Z_n\) because the real-linear map from its real and imaginary parts to the two real entries has determinant, up to sign, \(\operatorname{Im}(\overline\varphi_{n-1}\varphi_n)=J_E/a_{n-1}\ne0\). This map and its inverse have uniformly bounded norms, using the bounded periodic amplitudes and hopping coefficients. Thus
\[
C^{-1}(|u_n|^2+|u_{n-1}|^2)
\leq R_n^2\leq C(|u_n|^2+|u_{n-1}|^2).
\tag{13}
\]
Put \(\gamma_n=\kappa n+\beta_n\), so \(\varphi_n=r_ne^{i\gamma_n}\), and \(\theta_n=\eta_n+\gamma_n\) modulo \(2\pi\).

If the step from \(n\) to \(n+1\) were unperturbed, its predicted next value would be \(\operatorname{Im}(Z_n\varphi_{n+1})\). By the actual recurrence (2) this value differs from the true \(u_{n+1}\) by \(V_nu_n/a_n\). The modification
\[
\delta Z_n=-\frac{V_n}{J_E}u_n\overline\varphi_n
\]
has \(\operatorname{Im}(\delta Z_n\varphi_n)=0\) and \(\operatorname{Im}(\delta Z_n\varphi_{n+1})=-V_nu_n/a_n\) by (4). Thus uniqueness of the representation for the next pair gives the exact update
\[
Z_{n+1}=Z_n-\frac{V_n}{J_E}u_n\overline\varphi_n.
\tag{14}
\]
Since \(u_n=R_nr_n\sin\theta_n\), dividing (14) by \(Z_n\) gives
\[
\frac{Z_{n+1}}{Z_n}
=1-V_nw_E(n)\sin\theta_n e^{-i\theta_n}
=1-\frac{i V_n w_E(n)}2(e^{-2i\theta_n}-1).
\tag{15}
\]
The last equality uses \(\sin\theta\,e^{-i\theta}=(1-e^{-2i\theta})/(2i)\). In particular
\[
\frac{R_{n+1}^2}{R_n^2}
=1-V_nw_E(n)\sin(2\theta_n)
+V_n^2 w_E(n)^2\sin^2\theta_n.
\tag{16}
\]
Every \(Z_n\) is nonzero by uniqueness of the initial-value recurrence; hence the ratio is also nonzero. For \(V_n=O(1/n)\), choose consecutive lifts of \(\eta_n\) on a sufficiently large tail by taking the argument of (15) near one. Uniformly in the current phase at each fixed energy,
\[
\log R_{n+1}-\log R_n
=-\frac{V_n w_E(n)}2\sin(2\theta_n)+O_E(V_n^2),
\qquad
\eta_{n+1}-\eta_n=O_E(|V_n|).
\tag{17}
\]
These follow by Taylor expansion of \(\log(1+z)\) uniformly when \(|z|\leq1/2\); the real part from (15) is \(-V_n w_E(n)\sin(2\theta_n)/2\). Before this range the lifted arguments may be chosen arbitrarily, since only their phase mod \(2\pi\) matters. No differentiability or variation bound on the diagonal perturbation is required. The quadratic errors in (17) are summable for \(V_n=O(1/n)\).

For the first \(m\) target solutions define the phase variables
\[
s(n)=n\bmod q,\qquad t_j(n)=2\eta_j(n)+2\kappa_j n\pmod{2\pi}.
\tag{18}
\]
Then \(2\theta_j(n)=t_j(n)+2\beta_j(s(n))\) modulo \(2\pi\). Consider a character of the compact group
\(\mathcal T_m=(\mathbb Z/q\mathbb Z)\times(\mathbb R/2\pi\mathbb Z)^m\), given by
\[
z_n=\exp\!\left(\frac{2\pi i\ell_0 n}{q}
+i\sum_{j=1}^m\ell_j t_j(n)\right),
\qquad 0\leq\ell_0<q,\ \ell_j\in\mathbb Z .
\]
If the character is nontrivial, by (7)
\[
c_\ell=\exp\!\left[i\left(\frac{2\pi\ell_0}{q}
+2\sum_{j=1}^m\ell_j\kappa_j\right)\right]\ne1 .
\tag{19}
\]
To check this, \(c_\ell=1\) would give an integer relation
\(\ell_0+\sum_j\ell_j q\kappa_j/\pi\in q\mathbb Z\), so all \(\ell_j=0\) and \(\ell_0=0\). The phase bound in (17) yields, on any interval where \(|V_n|\leq C/n\) and the indices are sufficiently large for the local log expansion,
\[
r_n^{(\ell)}=z_{n+1}-c_\ell z_n=O_\ell(1/n),
\tag{20}
\]
independently of the initial phases. The constant depends on the finite set of background coefficients/energies, the character, and the uniformly prescribed bound \(C\), not on the particular evolving profile. This estimate also follows immediately from (15) and the bound on its argument.

For \(M\geq N\) in such an interval, solve (20) for \(z_n\):
\[
\begin{aligned}
\sum_{n=N}^{M}\frac{z_n}{n}
&=\frac1{c_\ell-1}
\left(\sum_{n=N}^{M}\frac{z_{n+1}-z_n}{n}
-\sum_{n=N}^{M}\frac{r_n^{(\ell)}}n\right),\\
\sum_{n=N}^{M}\frac{z_{n+1}-z_n}{n}
&=\frac{z_{M+1}}M-\frac{z_N}{N}
+\sum_{n=N+1}^{M}z_n\left(\frac1{n-1}-\frac1n\right).
\end{aligned}
\tag{21}
\]
The last expression has absolute value at most \(3/N\), and the second residual sum in the first line is \(O_\ell(1/N)\). Hence every nontrivial character has harmonic weighted sum \(O_\ell(1/N)\), uniformly in the ending index \(M\), including all partial prefixes.

Every finite-group/Fourier polynomial \(P\) on \(\mathcal T_m\) consequently satisfies
\[
\sum_{n=N}^M \frac{P(s(n),t(n))}{n}
=\langle P\rangle\sum_{n=N}^M\frac1n+O_P(1/N),
\tag{22}
\]
where brackets are the product Haar mean (uniform residue, independent uniform continuous angles). For a continuous function \(f\) on this compact group, approximate uniformly by these polynomials, which gives
\[
\lim_{M\to\infty}\frac1{\log M}
\sum_{n=N}^M\frac{f(s(n),t(n))}{n}=\langle f\rangle
\tag{23}
\]
when the \(O(1/n)\) tail bound holds. This limit is qualitative for general continuous functions; in the constructive part we rely only on the quantitative finite-Fourier estimate (22), with constants accommodated by stage times. Thus no unproved rate for Liouville rotations is assumed.

The exact amplitude observables on \(\mathcal T_m\) are
\[
f_j(s,t)=w_j(s)\sin(t_j+2\beta_j(s)).
\tag{24}
\]
Each is itself a finite-group/Fourier polynomial because its cell coefficients are functions on the *finite* residue group. Conditionally on \(s\), the independent phase shifts in (24) do not change the uniform law. Hence the mean of each \(f_j\) is zero and for all real \(\lambda_j\),
\[
\left\langle\left(\sum_j\lambda_j f_j\right)_+\right\rangle
=\frac1\pi\mathcal H_{J_0,m}(\lambda).
\tag{25}
\]
The proof is the same elementary common-rotation average as in the continuum theorem: the sine sum is a symmetric real random variable, so its positive part has one half its absolute mean; that absolute mean is \(2/\pi\) times the complex resultant mean length. The finite cell average gives (25).

## 3. Necessity of the full finite support constraints

Suppose a finite target sublist is realized by a common perturbation satisfying (3). We use real nonzero eigenvectors as the recurrence and boundary data are real. By (13) square summability of \(u\) implies square summability of \(R_n\). The logarithmic amplitude estimate (17) implies uniform comparability \(R_{n'}\geq cR_n\) for \(n\leq n'\leq2n\) on a sufficiently large tail, since the sum of the harmonic bounds on that interval is bounded. Therefore \(nR_n^2\leq C\sum_{n'=n}^{2n}R_{n'}^2\to0\), and
\(\limsup \log R_n/\log n\leq-1/2\). Summing (17), absorbing its convergent error, gives for each target
\[
\liminf_{M\to\infty}\frac1{\log M}
\sum_{n=N}^M V_n f_j(s(n),t(n))\geq1.
\tag{26}
\]
Note the positive sign, consistent with (15)–(17) in the positive-hopping convention.

Given \(\varepsilon>0\), take \(N\) so large that
\(v_- -\varepsilon\leq nV_n\leq v_++\varepsilon\)
on the whole tail. For \(\lambda_j\geq0\) let \(F=\sum_j\lambda_j f_j\). The pointwise inequality is
\[
(nV_n)F\leq (v_- -\varepsilon)F+(W+2\varepsilon)F_+ .
\tag{27}
\]
Sum with weight \(1/n\), divide by \(\log M\), and use (23), zero mean of \(F\), and (25). Combining with (26) yields
\[
\sum_j\lambda_j\leq\frac{W+2\varepsilon}{\pi}\mathcal H_{J_0,m}(\lambda).
\]
Letting \(\varepsilon\downarrow0\) proves (10). The argument applies to every finite sublist of a countable list, and to the restriction of a full-line eigenvector. It uses actual eigenvectors, not merely formal subordinate solutions.

## 4. Exact finite convex controls at equality

Assume for now (10) on a finite list and \(W>0\). Let \(g:\mathcal T_m\to[0,1]\) be real measurable. The set of possible mean drift vectors
\[
\mathcal K=\{(W\langle g f_j\rangle)_{j=1}^m:0\leq g\leq1\}
\tag{28}
\]
is compact and convex: the order interval is weak-* closed in the \(L^\infty\) unit ball and its finitely many integrals are weak-* continuous. By taking the pointwise maximizing indicator of the positive region of \(\sum\lambda_jf_j\), its support function in any real direction is exactly \(W\langle(\sum\lambda_j f_j)_+\rangle=(W/\pi)\mathcal H_{J_0,m}(\lambda)\). The set \(\mathcal K-[0,\infty)^m\) is closed convex by compactness of \(\mathcal K\) and closedness of the cone. Its finite support directions are precisely the \(\lambda_j\geq0\). Hence separation shows that (10) is exactly equivalent to the existence of a measurable \(0\leq g\leq1\) such that
\[
W\langle g f_j\rangle\geq1\qquad(j=1,\ldots,m).
\tag{29}
\]
This repeats the exact convex mechanism of the continuous theorem [1], with the present discrete observable and sign.

For \(0<\epsilon\leq1\) convolve \(g(s,\cdot)\) at each residue \(s\) with positive normalized product Fejér kernels. This gives a finite-group/Fourier polynomial \(g_\epsilon\) on \(\mathcal T_m\) with real values in \([0,1]\), and converges in \(L^1\) as the degrees grow. Indeed on the finite residue group every coefficient function is exactly a finite Fourier sum, and only the continuous angles need approximation. Taking the degrees large enough gives
\[
W\langle g_\epsilon f_j\rangle\geq1-\epsilon/4,\qquad
(1+\epsilon)W\langle g_\epsilon f_j\rangle
\geq1+\epsilon/2 ,
\tag{30}
\]
using boundedness of all finitely many \(f_j\) and \((1+\epsilon)(1-\epsilon/4)\geq1+\epsilon/2\). The enlarged coefficient width is \(W(1+\epsilon)\), to be reduced to \(W+o(1)\) over stages. This proves exact finite convex solvability with controllably small surplus, including at a boundary of (10).

## 5. One perturbation for any feasible finite or countable list

We give a complete deterministic construction. Enumerate the targets and let \(m_r=r\) for an infinite list, or \(m_r=\min(r,m)\) for a finite list of size \(m\). At stage \(r\), put \(\epsilon_r=1/r\) and choose by (29)–(30) a fixed real finite-group/Fourier polynomial \(g_r\in[0,1]\) on the active phase group \(\mathcal T_{m_r}\) such that
\[
(1+\epsilon_r)W\langle g_r f_j\rangle\geq1+\epsilon_r/2
\quad(j\leq m_r).
\tag{31}
\]
The coefficient feedback is
\[
A_r(s,t)=v_-+(1+\epsilon_r)Wg_r(s,t),
\tag{32}
\]
with the fixed range \([v_-,v_++W\epsilon_r]\). For strict positivity when \(v_-\geq0\) use the additional baseline \(V_*(n)=e^{-n}\); otherwise take \(V_*(n)=0\). Both choices are summable and have \(nV_*(n)\to0\). On the main interval of stage \(r\) use
\[
V_n=V_*(n)+\frac{A_r(s(n),t_1(n),\ldots,t_{m_r}(n))}{n}.
\tag{33}
\]
All these coefficients have a uniform bound \(|nV_n|\leq C\) depending only on the stated envelope and baseline. The product \(A_rf_j\) is a finite-group/Fourier polynomial in this discrete background, unlike its smooth but generally non-polynomial periodic spatial analogue. Its Haar mean is at least \(1+\epsilon_r/2\) by (31) and \(\langle f_j\rangle=0\). Thus (22) supplies for every such product a finite uniform prefix error constant. Take \(D_r\) to be the maximum across the finitely many active targets of those constants, computed with the fixed bound \(C\), not with any unknown future phases. Also choose \(K_r<\infty\) so large that for all these active targets the local expansion in (17) is valid at every \(n\geq K_r\) under \(|V_n|\leq C/n\). Neither \(D_r\) nor \(K_r\) needs a bound uniform across stages; small relevant Floquet divisors and large \(w_j\) only enlarge those finite constants.

Choose a strictly increasing sequence of integers \(N_r\) such that
\[
N_{r+1}\geq N_r+3,\qquad N_r\geq \max\{2,K_r,e^{r^2}\},\qquad
D_r/N_r\leq2^{-r},\qquad N_r^{-1}\leq2^{-r}.
\tag{34}
\]
Such choices are possible regardless of their growth rate. Use \(V_n=V_*(n)\) at all sites before \(N_1\). At the first two sites of each stage set
\[
V_{N_r}=V_*(N_r)+v_-/N_r,\qquad
V_{N_r+1}=V_*(N_r+1)+v_+/(N_r+1),
\tag{35}
\]
then use the feedback (33) on \(N_r+2\leq n<N_{r+1}\). The two sites in (35) ensure the exact extremal liminf and limsup in (9). Their effect on any fixed target's logarithmic decay and on harmonic stage sums is bounded by \(C_j/N_r\), hence globally summable. No smooth interpolation is needed on the integer lattice. The coefficient is bounded everywhere and its eventual asymptotic range is as claimed. In the strictly positive option every term in (33) and (35) is nonnegative before adding the positive baseline \(e^{-n}\), so \(V_n>0\) at every site; the other option gives an initial zero block.

Here the feedback is even simpler to define than the continuous ODE. Prescribe the real initial pair direction (and any nonzero magnitude) for every target. At the time \(N_r\) a new target becomes active, compute its pair \((u_{N_r},u_{N_r-1})\) by the ordinary second-order recurrence under all already constructed sites \(n<N_r\). Its pair never vanishes simultaneously because all \(a_n>0\). Obtain its complex coefficient \(Z_{N_r}\) and phase from (12). All previously active target pairs are already known. At each successive site \(n\), these current pairs determine the current phase vector \(t(n)\); use it to choose the single coefficient (33), or choose the prescribed plateau (35), and then advance every active solution by the recurrence (2). This is a well-defined deterministic iteration: it never requires solving simultaneously for an unknown future coefficient and future angle, and the earlier values of inactive target solutions are computed from a fixed already known potential on activation. The next active pair is nonzero and coincides with the genuine solution of (2) by uniqueness. Induction constructs exactly one diagonal perturbation and all target solutions on the full half-line, even for an infinite target list. The construction does not use limiting potentials or compactness of finite eigenfunctions.

To verify square summability, fix target \(j\), and consider all stages from its activation onward. On every main interval or its partial prefix \(N_r+2\leq n\leq M<N_{r+1}\), (22), (31), (32), and (34) give
\[
\sum_{n=N_r+2}^M \frac{A_r(s(n),t(n))f_j(s(n),t(n))}{n}
\geq (1+\epsilon_r/2)\sum_{n=N_r+2}^M\frac1n-2^{-r}.
\tag{36}
\]
This bound is valid for the actual phase path under our chosen feedback because (20)–(22) are uniform in initial phases and depend only on the fixed bound \(C\). The optional baseline term \(V_*(n)f_j\) has total absolute sum at most \(\sup_s w_j(s)\sum |V_*|<\infty\). The omitted plateau contributions (35) and their omitted harmonic baseline and surplus have absolutely summable total bounds \(O_j(\sum_r N_r^{-1})\). Thus summing (36) over full stages up to the current partial stage gives, uniformly for all sufficiently large \(M\),
\[
\sum_{n=N_j}^{M} V_n f_j(s(n),t(n))
\geq \log M+\frac12\sum_{n=N_j}^{M}\frac{\epsilon(n)}n-C_j,
\tag{37}
\]
where \(\epsilon(n)=1/r\) throughout stage \(r\), including plateaus. The notation \(N_j\) is the activation stage's starting site for the \(j\)-th target (after relabeling trivially if the list is finite). Constants for its finite preactivation segment have no bearing on convergence. If \(M\) lies in the first two sites of a stage, the same bounded plateau error controls that partial interval and the estimate remains valid.

From \(N_r\geq e^{r^2}\) one obtains
\(\epsilon(n)\geq1/\sqrt{\log n}\) for all \(n\) in stage \(r\). A usual integral comparison therefore gives
\[
\sum_{n=N_j}^{M}\frac{\epsilon(n)}n
\geq2\sqrt{\log M}-C'_j .
\tag{38}
\]
This lower bound is unaffected by arbitrarily large ratios of consecutive stage endpoint sizes. Moreover the uniform quadratic amplitude errors in (17), for each fixed target once it is activated and beyond its local expansion threshold, have absolute sum bounded by \(C_j\sum_n V_n^2<\infty\). Combining (17) with (37)–(38) gives
\[
R_{M+1}^{(j)}
\leq C''_j M^{-1/2}\exp(-\tfrac12\sqrt{\log M}) .
\tag{39}
\]
Since \(\sum_{M\geq2} M^{-1}e^{-\sqrt{\log M}}<\infty\) by the integral test and substitution \(x=\log t\), (39) implies \(R^{(j)}\in\ell^2\), and (13) implies \(u^{(j)}\in\ell^2\). All Jacobi coefficients are bounded, so the half-line Jacobi operator is bounded selfadjoint with the fixed background hopping and diagonal perturbation; its domain is the Hilbert space itself, with the boundary implemented as specified. The nontrivial square-summable solution with the prescribed common boundary is genuinely an eigenvector. The energies are in the unchanged essential band spectrum. For independently specified initial directions the same assertion is the square-summable solution statement needed for full-line gluing below.

Every single list member is activated at a finite stage and thereafter included in every stage. The preceding proof is for that fixed target, with an error sequence summable across all subsequent stages even if their finite-dimensional Fourier constants diverge with \(r\). Thus the countable construction is exact including the boundary of (10). Necessity and sufficiency together prove Theorem 1.

The use of a vanishing overshoot to attain a critical *asymptotic* envelope is credited explicitly to recent scalar prior [6, Theorem 1.4], which proves the sharp critical coefficient is attained at every interior energy of the free discrete operator via growing blocks with vanishing coefficient enlargement. Our stage construction uses this same general critical-summability principle, now for a weighted simultaneous convex feasibility problem in arbitrary periodic backgrounds; we do not claim priority for the scalar critical endpoint or the generic idea of overshoot.

## 6. Dispersion, aggregate and full-line consequences

### 6.1 Exact single-energy cost and group velocity

For one target with \(q\kappa(E)/\pi\) irrational, define
\[
\bar w_E=q^{-1}\sum_{s=0}^{q-1} w_E(s).
\]
Then (8) equals \(\lambda\bar w_E\) for a single nonnegative \(\lambda\). Theorem 1 gives the exact critical width \(W_{\min}(E)=\pi/\bar w_E\), including attainment under the asymptotic envelope.

To identify it with group velocity, consider the finite Bloch matrix on \(q\)-periodic sequences
\[
(J_0(\kappa)p)_n=a_n e^{i\kappa}p_{n+1}
+a_{n-1}e^{-i\kappa}p_{n-1}+b_np_n.
\tag{40}
\]
Indices in this finite matrix are taken modulo \(q\); for \(q=1,2\) both directed hopping terms are retained even when they contribute to the same entry. This is the precise physical per-site Bloch wavenumber convention. At a regular interior multiplier the corresponding eigenvalue is simple, since the period transfer has distinct reciprocal multipliers, and the finite Bloch matrix is selfadjoint. Differentiating its simple branch by Feynman–Hellmann gives
\[
\begin{aligned}
E'(\kappa)
&=\frac{\sum_{n=0}^{q-1}
\overline p_n\big(i a_n e^{i\kappa}p_{n+1}
-i a_{n-1}e^{-i\kappa}p_{n-1}\big)}
{\sum_{n=0}^{q-1}|p_n|^2}\\
&=\frac{-2\sum_{n=0}^{q-1}a_n
\operatorname{Im}(\overline p_n e^{i\kappa}p_{n+1})}
{\sum_{n=0}^{q-1}|p_n|^2}
=\frac{-2qJ_E}{\sum_{n=0}^{q-1}|\varphi_n|^2}
=-\frac2{\bar w_E}.
\end{aligned}
\tag{41}
\]
In the second line reindex the second hopping sum cyclically; it is the negative \(i\)-multiple of the conjugate of the first unsigned hopping sum, giving \(-2\operatorname{Im}\) of that sum. The identity remains correct at \(q=1,2\) by the expression (40). The positive-current branch thus has negative derivative here, in contrast to the negative-Laplacian continuum convention, and the absolute group velocity is \(2/\bar w_E\). This proves (11).

For the free discrete operator \(a_n=1,b_n=0,q=1\), \(E=2\cos\kappa\), \(0<\kappa<\pi\), \(J_E=\sin\kappa\), and \(w_E=1/\sin\kappa\). Thus under the signed symmetric envelope \(v_-=-A,v_+=A\), our one-target threshold is \(A_{\min}=\pi\sin\kappa/2\). This is exactly the classical irrational free discrete value in Liu [5], with critical attainment covered by the recent Chu–Liu–Lyu [6, Theorems 1.3–1.4]. They also solve additional rational cases, not covered by our independence hypothesis. The new scalar formula (11) concerns general periodic Jacobi backgrounds and is a consequence of the stronger simultaneous convex classification; no novelty is claimed for the free scalar threshold or its endpoint.

### 6.2 Aggregate bound and countable sufficient condition

Let \(B_j=q^{-1}\sum_{s=0}^{q-1}w_j(s)^2>0\). By conditional independent phase averaging and Cauchy–Schwarz on the joint finite cell and phase probability space,
\[
\mathcal H_{J_0,m}(\lambda)
\leq\left(\sum_{j=1}^m\lambda_j^2 B_j\right)^{1/2}.
\tag{42}
\]
Take \(\lambda_j=B_j^{-1}\) in (10). This gives for any feasible list, finite or countable by monotone convergence,
\[
\sum_j\frac1{B_j}\leq\frac{W^2}{\pi^2}.
\tag{43}
\]
The inequality is strict when there are at least two targets. For a finite list, condition on the cell and all but one nonzero phase term. The remaining fixed complex sum outside that term is nonzero with positive probability since its conditional second moment is the sum of the other positive squared coefficients. On that event varying the final uniform phase makes the resultant length nonconstant; hence Cauchy–Schwarz in (42) is strict. For an infinite list the independent resultant sums with \(\lambda_j=B_j^{-1}\) converge in \(L^2\) on the joint probability space by (43), since their squared tail second moments are \(\sum B_j^{-1}\). Their expected lengths converge, their limiting squared norm expectation is \(\sum B_j^{-1}\), and the same conditional argument shows the limiting length is nonconstant (conditionally on each cell, the remaining series has positive second moment and independent final uniform phase). Therefore the strict inequality passes to the infinite list by taking (10) to the limit with these \(\lambda_j\).

An elementary sufficient condition follows from independent one-angle controls: \(g_j(s,t)=1_{\{\sin(t_j+2\beta_j(s))>0\}}\) has zero mean product with the other \(f_\ell\) and satisfies \(\langle g_jf_j\rangle=\bar w_j/\pi\). Thus any list satisfying
\(\sum_j\pi/\bar w_j\leq W\) admits the convex control \(\sum_j[\pi/(W\bar w_j)]g_j\) on every finite sublist (the coefficients sum to at most one). By Theorem 1 it follows that
\[
\sum_j|E'_j(\kappa_j)|\leq 2W/\pi
\quad\Longrightarrow\quad
\text{simultaneous realization under (3)} .
\tag{44}
\]
The full convex support criterion may be strictly more permissive than this separate resonance-allocation sufficient condition. In the free case \(B_j=1/\sin^2\kappa_j=4/(4-E_j^2)\), so (43) reads \(\sum_j(4-E_j^2)\leq4W^2/\pi^2\). In the symmetric signed class this is \(16A^2/\pi^2\), under joint rational independence, to be compared with broader earlier free aggregate estimates of Liu [5, Theorem 2.11]. Likewise [7] gives prior periodic bandwise aggregate bounds under milder conditions. We do not claim to replace those broader estimates on resonant target lists.

### 6.3 Full-line matching with possibly different signed envelopes

A full-line perturbation can be constructed with the same list whenever (10) holds separately for the right and left widths \(W_+\) and \(W_-\) of the respective envelopes for \(|n|V_n\) as \(n\to+\infty\) and \(n\to-\infty\). Necessity follows by restriction to each half-line and reflecting the negative side. To see sufficiency reflect the background to the left coordinate \(m=-n\):
\[
a_m^{\rm left}=a_{-m-1},\qquad
b_m^{\rm left}=b_{-m}.
\tag{45}
\]
Its positive-current Bloch solution is \(\varphi_m^{\rm left}=\overline{\varphi_{-m}}\), with the same current \(J_E\), Bloch wavenumber representative \(\kappa\) and inverse weight \(w_E(-m)\). Indeed the reflected current at the bond \(m,m+1\) is \(a_{-m-1}\operatorname{Im}(\varphi_{-m}\overline{\varphi_{-m-1}})=J_E\). The periodic cell weight is merely reflected; its average in (8) is unchanged and hence the same criterion applies. Set \(V_0=0\) at the central site of the perturbation (subscript here denotes the lattice index, not the background). Choose any nonzero real pair \((u_1,u_0)\) for each energy and use Theorem 1 to prescribe its right solution direction; scale it to those values. At the central site \(n=0\), the equation prescribes the left next value uniquely:
\[
u_{-1}=\frac{(E-b_0)u_0-a_0u_1}{a_{-1}} .
\tag{46}
\]
The pair \((u_{-1},u_0)\) is nonzero since \(a_0,a_{-1}>0\) and the right pair is nonzero. Apply the left Theorem 1 with that pair direction and scale to these values. The two square-summable solutions then match exactly across the central recurrence (46), producing an \(\ell^2(\mathbb Z)\) eigenvector of a single full-line Jacobi operator with the constructed two tails. The perturbation vanishes near the origin on both sides if requested, with no loss of boundary control. This proves the exact full-line statement for all targets satisfying the joint independence and the two envelope conditions. No spurious half-line boundary condition is imposed at the central gluing site.

### 6.4 Literal eventual coefficient envelope

Theorem 1 uses a vanishing overshoot at its critical support boundary. It is useful to distinguish this from insisting on \(v_-\leq nV_n\leq v_+\) pointwise at all sufficiently large sites. For a finite list satisfying all inequalities (10) strictly for nonzero \(\lambda\geq0\), continuity and compactness on the normalized simplex \(\sum\lambda_j=1\) give a strictly positive simultaneous margin. Thus the all-ones vector in (29) may be scaled to \((1+\delta)\) for some \(\delta>0\). Fejér approximation then produces controls with positive drift surplus without enlarging the width at all. The stage proof applies with the feedback \(A_r=v_-+Wg_r\) and an arbitrarily chosen small surplus below its achieved mean. The exact plateaus (35) realize the two limiting endpoints. In the countable case where each finite sublist satisfies all its strict inequalities, choose possibly varying positive surplus \(\delta_r\leq1\) for each stage, again without enlarging width, and choose the stage starts additionally above \(\exp(1/\delta_r^2)\). Then \(\delta_r\geq1/\sqrt{\log n}\) throughout its stage, and the same summable-error argument proves \(\ell^2\) realization. In these pointwise claims one uses the zero, rather than strictly positive summable, baseline when enforcing the exact eventual interval (or absorbs a strictly positive baseline into a strictly smaller feasible width). This is a sufficient strict-interior statement, not a classification of the exact eventual pointwise boundary. For irrational non-Diophantine discrete phases the weighted average of a general nonsmooth extremal sign profile need not have the uniform \(O(1/N)\) remainder of a finite Fourier polynomial, so the critical literal-pointwise envelope is deliberately not inferred from this proof.

## 7. Historical scope

The generalized discrete Prüfer variable and exact update (15) are classical [2,3]. Liu–Ong [3] construct finite and countable periodic Jacobi embedded spectra under unspecified \(O(1/n)\) and arbitrarily enlarging \(h(n)/(1+n)\) envelopes, respectively, with milder pairwise nonresonance. Liu [5] gives the classical arithmetic-dependent free discrete single-target thresholds for irrational and even-denominator Floquet angles, earlier bounds for odd denominators, and unoptimized multiple-target constructions. Chu–Liu–Lyu [6] complete the odd-denominator sharp free threshold (Theorem 1.1) and prove exact critical coefficient attainment at *all* free energies (Theorem 1.4), using vanishing blockwise overshoot and summable controls. Both the single-target free critical coefficient and attainment and the general growing-block idea are credited, not claimed new. Liu–Lyu [8] treat the distinct resonant multi-eigenvalue free embedding question, which is outside our joint-independence scope.

Our earlier free continuous theorem [1] gives the fixed-width simultaneous criterion, while the periodic continuous companion [9] gives the corresponding Bloch-weighted criterion for differential operators. The new contribution here is the discrete periodic Jacobi version with the exact finite-group phase law, diagonal feedback including its quadratic amplitude correction, simultaneous exact width and countable feasibility, and physical group-velocity formula for general Jacobi bands. It uses, rather than replaces, the earlier discrete arithmetic-specific and generalized-Prüfer work.

The main scope is the exact simultaneous closed asymptotic signed-width region for diagonal perturbations of a periodic Jacobi background at jointly rationally independent regular band-interior energies. No edge or resonant classification, no general off-diagonal perturbation criterion, no uniform rate in arithmetic divisors, no absence of further eigenvalues, and no optimal literal-pointwise equality envelope theorem are asserted.

## References and review scope

[1] *Sharp simultaneous embedded eigenvalue feasibility for one-dimensional Schrödinger operators with a prescribed signed tail envelope*, preceding continuous free theorem, immutable https://github.com/blakestone-x/math/blob/6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9/Mathematical-Physics/AtkinsonEveritt-Liu-KiselevLastSimon-SimultaneousEmbeddedEigenvalueFeasibility-ExactConvexCoulombEnvelope-RationallyIndependentCountableSpectrum-20270101/paper.pdf .

[2] M. Lukić and D. C. Ong, *Generalized Prüfer variables for perturbations of Jacobi and CMV matrices*, J. Math. Anal. Appl. 444 (2016), 1490–1514, https://doi.org/10.1016/j.jmaa.2016.07.036 and arXiv:1409.7116 . The generalized discrete transform and its recurrence are credited.

[3] W. Liu and D. C. Ong, *Sharp spectral transition for eigenvalues embedded into the spectral bands of perturbed periodic operators*, actual full author manuscript arXiv:1805.01569, https://arxiv.org/abs/1805.01569 . Actual Theorems 2.7–2.9 concern the Jacobi problem; Theorems 2.8–2.9 give smooth/decaying diagonal perturbations with unspecified finite coefficient and arbitrarily growing coefficient bounds for finite/countable nonresonant sets respectively. Their Eq. (89)–(90) is exactly the diagonal-only generalized amplitude update in the corresponding site convention.

[4] A. Kiselev, C. Remling and B. Simon, *Effective perturbation methods for one-dimensional Schrödinger operators*, J. Differential Equations 151 (1999), 290–312, https://doi.org/10.1006/jdeq.1998.3514 ; actual author PDF https://math.caltech.edu/papers/bsimon/p268.pdf . Prior generalized continuous transform and growing-envelope phase-alignment construction for periodic backgrounds.

[5] W. Liu, *Criteria for embedded eigenvalues for discrete Schrödinger operators*, Int. Math. Res. Not. 2021 (20), 15803–15832, https://doi.org/10.1093/imrn/rnz262 ; actual author manuscript arXiv:1805.02817, https://arxiv.org/abs/1805.02817 . Theorems 2.1, 2.3–2.4 and the definitions of \(A_0=2/\pi,A_q\) give the prior sharp free irrational/even-denominator coefficient, Theorem 2.11 the broader free sum bound, and Theorems 2.12–2.13 earlier unoptimized finite/countable embeddings.

[6] J. Chu, W. Liu and K. Lyu, *Optimal bounds for embedded eigenvalues of one-dimensional discrete Schrödinger operators with decaying potentials*, actual full manuscript arXiv:2609.03224v1, September 2, 2026, https://arxiv.org/abs/2609.03224v1 . Theorem 1.1 completes the sharp odd-denominator free coefficient, Theorem 1.3 credits the earlier irrational/even cases, Theorem 1.4 proves attainment of the critical asymptotic coefficient for every free interior energy and uses growing blocks with vanishing coefficient surplus. This is direct prior both for the single-target free threshold and critical endpoint mechanism; no first claim made for either.

[7] W. Liu, *The asymptotical behaviour of embedded eigenvalues for perturbed periodic operators*, actual author manuscript arXiv:1809.04699v1, https://arxiv.org/abs/1809.04699v1 . Theorem 1.1 and the Jacobi proof in §4 give earlier periodic bandwise sum bounds and edge accumulation estimates under the milder nonresonance regimes. The present (43) is for jointly independent lists and a different sharp support criterion.

[8] W. Liu and K. Lyu, *One dimensional discrete Schrödinger operators with resonant embedded eigenvalues*, arXiv:2207.00194, https://arxiv.org/abs/2207.00194 . Prior separate resonant-target constructions for the free discrete model, not superseded by this nonresonant result.

[9] *Exact simultaneous embedded-eigenvalue envelopes for periodic Schrödinger backgrounds: a Bloch-weighted convex criterion and group-velocity threshold*, accompanying independently audited continuum periodic-background manuscript. Published immutable manuscript: https://github.com/blakestone-x/math/blob/a7823c0a2c603f823e78f3275efa5cdce67cca91/Mathematical-Physics/LiuOng-KiselevRemling-PeriodicSchrodingerEmbeddedEigenvalues-ExactBlochWeightedConvexWidth-GroupVelocityThreshold-20270101/paper.pdf . The discrete proof is self-contained.

Current direct primary searches for periodic Jacobi simultaneous embedded spectra, exact coefficient thresholds and Coulomb-envelope optimality returned the above generalized transform, old unoptimized finite/countable embeddings, the exact scalar free critical coefficient theorem including the new September 2026 odd rational and equality results, and prior resonant constructions. No exact generalized fixed-width simultaneous convex support criterion appeared. Cached WRS14,045/AIRR5,212 broad periodic Jacobi/discrete embedded spectra, coefficient envelope/group velocity, convex support and Liu–Ong aliases returned no relevant exact match. The fresh canonical own-tree scan at 72cb5ab4 returned no exact Jacobi aliases. Independent mathematical cold reviews of the frozen core by two reviewers (including the director) reconstructed the exact recurrence signs, harmonic phase averaging, activation stages, Feynman–Hellmann formula and full-line gluing with no blocking gap. The third independent cold review likewise reconstructed all recurrence, dyadic necessity, convex separation, finite-stage, and reflection details, with no mathematical gap. The final live WRS 14,045 / AIRR 5,298 gate returned no exact fixed-width match; current author-primary searches also found geometric countable existence work arXiv:1805.03701, with no prescribed sharp width. The scope is therefore kept distinct from its free and unoptimized periodic antecedents.

