# Smooth radial analytic densities with no supporting Coulomb potential: the explicit obstruction alternative in Physics Problem 064

Blake Stone — January 1, 2027

## Abstract

For every electron number \(N\ge2\), we construct a strictly positive, real analytic, radially strictly decreasing density on \(\mathbb R^3\), with precisely exponential asymptotics and finite kinetic energy, which is not even ensemble interacting \(v\)-representable by a potential from \(L^{3/2}+L^\infty\). Its Lieb subdifferential is empty. The obstruction is a classical marginal Schrödinger inequality, applied to an explicit small, rapidly oscillating curvature correction which does not affect monotonicity or leading exponential asymptotics. Moreover representable densities form a meagre subset in the relative topology of square-root \(H^1\) convergence and local smooth convergence among all positive smooth densities with two-sided exponential decay. This supplies the explicit obstruction alternative of Physics Open Problems [1], No. 064, not a full characterization of representable densities and not a solution of the physical-density Kohn–Sham questions Nos. 029 or 065.

## 1. Precise statement and setting

Write \(X=L^1(\mathbb R^3)\cap L^3(\mathbb R^3)\) with norm \(\|\cdot\|_1+\|\cdot\|_3\); its dual is \(X^*=L^\infty+L^{3/2}\), under integration. Let \(\mathcal D_N\) consist of strictly positive \(C^\infty\) densities with mass \(N\), square root in \(H^1\), and two-sided exponential decay: there exist \(A,B,a,b>0\) with
\[
 A e^{-a|x|}\le\rho(x)\le B e^{-b|x|}.
\]
Constants may depend on the density. Consider the usual spinful fermionic Coulomb Hamiltonian
\[
 H_v=\sum_{i=1}^N(-\Delta_i+v(x_i))+\sum_{i<j}|x_i-x_j|^{-1},\qquad
 v\in X^*,\quad v\text{ real}.
\]
The argument also holds with spin suppressed. The kinetic prefactor \(1\), rather than \(1/2\), is a convention and does not affect the obstruction. The quadratic form is closed and bounded below on the antisymmetric \(H^1\) space: truncate the \(L^{3/2}\) part at large values, apply the three-dimensional Sobolev inequality coordinatewise, and bound the remaining bounded part in \(L^2\). Coulomb pair potentials likewise are infinitesimally form bounded, by splitting each relative-coordinate \(1/r\) into its short-range \(L^{3/2}\) and bounded parts.

Let \(F_N:X\to(-\infty,\infty]\) be the ensemble Levy–Lieb intrinsic constrained-search functional [2,3]. Its finite domain consists of nonnegative densities with mass \(N\) and finite square-root kinetic energy. We use the convex subdifferential in the dual pair \(X,X^*\).

**Theorem.** For \(r=|x|\), define
\[
 b(r)=e^{-\sqrt{1+r^2}},\quad f(r)=\frac{\sin(r^4)}{(1+r^2)^2},\quad
 h(r)=b(r)(2+f(r)/16),\qquad
 \rho_*(x)=\frac{Nh(|x|)^2}{\int_{\mathbb R^3}h(|y|)^2\,dy}.
\]
Then \(\rho_*\in\mathcal D_N\), \(\rho_*\) is real analytic and strictly decreasing radially away from the origin, \(\rho_*(x)e^{2|x|}\) has a strictly positive finite limit, and \(|\nabla\log\rho_*|\) is bounded. All derivatives of \(\rho_*\) decay exponentially (up to polynomial prefactors), but \(\partial F_N(\rho_*)=\varnothing\).

Furthermore, the subset of \(\mathcal D_N\) with nonempty \(\partial F_N\) is meagre in the relative topology induced by
\[
 \rho\longmapsto \sqrt{\rho/N}\in H^1(\mathbb R^3)\cap C^\infty_{\mathrm{loc}}(\mathbb R^3).
\]
Every density of \(\mathcal D_N\) can be approximated in this topology by nonrepresentable densities coinciding, apart from normalization, with that density on arbitrarily large balls. In particular, no nonempty relatively open class is representable throughout in this topology. There is no claim about stronger weighted uniform derivative topologies.

## 2. Supporting potentials and a necessary marginal inequality

For completeness, constrained-search attainment on our exponential class follows directly from compactness. Finite intrinsic energy is the standard finite-kinetic-energy representability theorem [3]. Alternatively, put \(u=\sqrt{\rho/N}\), take the one-coordinate marginal probability density \(m(t)=\int u(t,y,z)^2\,dy\,dz\), and its distribution function \(M(t)=\int_{-\infty}^t m(s)\,ds\). The \(N\) orbitals \(u(x)e^{2\pi i j M(x_1)}\), \(0\le j<N\), are orthonormal because \(M\) pushes \(m(t)\,dt\) to Lebesgue measure on \([0,1]\). The exponential upper bound on \(\rho\) makes \(m\) bounded, so their kinetic energies are finite. Their Slater determinant realizes \(\rho\).

Choose density matrices \(\Gamma_n\ge0\) of trace one with density \(\rho\) and intrinsic energies tending to \(F_N(\rho)\). Their kinetic energies are bounded by positivity of Coulomb repulsion. Their expectations of \(\sum_i |x_i|^2\) are exactly \(\int|x|^2\rho(x)\,dx<\infty\). Thus the expectations of the confining operator \(\sum_i(-\Delta_i+|x_i|^2+1)\) are uniformly bounded. Its finite-rank low-energy spectral projections \(P_R\) have \(\operatorname{Tr}[(1-P_R)\Gamma_n]\le C/R\). The trace norm bound
\[
 \|\Gamma_n-P_R\Gamma_nP_R\|_1
 \le 2\sqrt{\operatorname{Tr}[(1-P_R)\Gamma_n]}
\]
follows by expanding \(\Gamma_n-P_R\Gamma_nP_R=(1-P_R)\Gamma_n+P_R\Gamma_n(1-P_R)\) and Hilbert–Schmidt Cauchy–Schwarz on each term. Finite-dimensional compactness and a diagonal subsequence yield trace-norm convergence to a positive trace-one \(\Gamma\), preserving antisymmetry and density (test against \(\sum_i\phi(x_i)\) for bounded \(\phi\)). The trace of the nonnegative intrinsic Hamiltonian is lower semicontinuous by monotone bounded spectral truncations. Hence \(\Gamma\) attains the constrained search.

By the subgradient inequality, \(-v\in\partial F_N(\rho)\) means \(F_N(\rho)+\int v\rho\) is the infimum over densities of the corresponding intrinsic-plus-external energy. The constrained-search minimizer \(\Gamma\) therefore attains the bottom \(E=\inf\sigma(H_v)\), which is finite. Since \(H_v-E\ge0\), the spectral decomposition \(\Gamma=\sum_j p_j|\Psi_j\rangle\langle\Psi_j|\) has every positive-weight \(\Psi_j\) in the ground eigenspace. Conversely, an ensemble ground-state density yields the subgradient \(-v\). Thus it is enough to exclude ensemble ground-state realization.

We establish the following necessary marginal inequality in the convention of the Hamiltonian above:
\[
 v(x)\le C+\frac{\Delta u(x)}{u(x)}
 \quad\text{a.e.},\qquad u=\sqrt{\rho/N},                 \tag{1}
\]
for some finite constant \(C\) depending on the realizing potential and energy. This is a marginal Schrödinger inequality of the type introduced by Hoffmann–Ostenhof and Hoffmann–Ostenhof [4]; we give the direct ensemble argument to make the scope precise.

Suppose \(\Gamma=\sum_j p_j|\Psi_j\rangle\langle\Psi_j|\) is a ground ensemble with density \(\rho\). Every eigenvector in that sum has ground energy \(E\); the form bound on the potential and positivity of repulsion give a common upper bound on its kinetic energy. Include spin in the residual variables and in the finite direct sums. Let
\[
 {\cal U}(x)=(\sqrt{p_j}\Psi_j(x,\cdot))_j
\]
in the Hilbert direct sum of residual-variable spaces (including the first electron spin). It belongs to the Hilbert-valued \(H^1\) space, and by symmetry \(\|{\cal U}(x)\|=u(x)\). The chain rule for the Hilbert norm gives
\[
 |\nabla u|^2\le\|\nabla{\cal U}\|^2,\qquad
 \operatorname{Re}\langle{\cal U},\nabla{\cal U}\rangle
 =u\nabla u.
\]
Choose nonnegative \(\chi\in C_c^\infty(\mathbb R^3)\) and test each weak eigen equation with \(\chi(x_1)\Psi_j\). Although this test may not be antisymmetric, one can antisymmetrize it: the form and \(L^2\) pairing with antisymmetric \(\Psi_j\) are unchanged by that projection, since the full Hamiltonian is permutation invariant. Taking real parts and summing with weights \(p_j\), the first-coordinate kinetic term equals
\[
 \int \chi(x)\|\nabla{\cal U}(x)\|^2\,dx+
 \int u\nabla u\cdot\nabla\chi\,dx.
\]
The first-coordinate external potential contributes \(\int\chi vu^2\). At each first-coordinate value the other \(N-1\) coordinates have kinetic-plus-external form bounded below by \(-C_0\), uniformly in \(x\): sum the one-body form lower bounds in those coordinates. Every repulsion term is nonnegative. All the local integrals and the ensemble sum are legitimate by the uniform kinetic bound, form bounds, and Fubini; in particular \(v u^2\) is locally integrable by Hölder. Therefore
\[
 \int \chi (|\nabla u|^2+(v-E-C_0)u^2)
       +\int u\nabla u\cdot\nabla\chi\le0.
\]
Since \(u\) is smooth positive, the sum of its two kinetic expressions equals \(-\int \chi u\Delta u\), by integration by parts. Thus (1) follows with \(C=E+C_0\).

Consequently every representable density of our class satisfies
\[
 \int_{\mathbb R^3}(-C'-\Delta u/u)_+^{3/2}\,dx<\infty
 \quad\text{for some finite }C'.                         \tag{2}
\]
Indeed write \(v=v_{\mathrm b}+v_{\mathrm s}\), with \(v_{\mathrm b}\in L^\infty,\ v_{\mathrm s}\in L^{3/2}\). By (1),
\(v_{\mathrm s}\le C+\|v_{\mathrm b}\|_\infty+\Delta u/u\).
The positive part of the negative of the right side is bounded by \(|v_{\mathrm s}|\).

## 3. The analytic example

Both \(b\) and \(f\) are real analytic functions of \(x_1^2+x_2^2+x_3^2\) on \(\mathbb R^3\). Since \(|f|\le1\), \(2+f/16\in[31/16,33/16]\). The function \(h\) is strictly positive and lies in \(H^1\). More specifically
\[
 h/e^{-r}\to2,\qquad
 \frac{b'}b=-\frac{r}{\sqrt{1+r^2}},\qquad
 |f'|\le\frac{4r}{(1+r^2)^3}
           +\frac{4r^3}{(1+r^2)^2}
       \le \frac{8r}{\sqrt{1+r^2}} .
\]
It follows that \(h'/h\le(-1+8/31)r/\sqrt{1+r^2}<0\) for \(r>0\). Also \(f'=O(r^{-1})\) at infinity, so \(h'/h\to -1\). All derivatives are bounded by polynomials in \(1+r\) times \(e^{-r}\), by repeated differentiation of the displayed factors; in particular all the stated smoothness, decay and bounded log-gradient properties hold. Explicit two-sided bounds are obtained from
\[
 (31/16)e^{-1}e^{-r}\le h(r)\le(33/16)e^{-r}.
\]

Now write \(g=(1+r^2)^{-2}\) and \(s=\sin(r^4)\). The radial Laplacian in dimension three gives
\[
 \Delta s=20r^2\cos(r^4)-16r^6\sin(r^4),\qquad
 2\nabla g\cdot\nabla s
     =-\frac{32r^4}{(1+r^2)^3}\cos(r^4).
\]
The formula \(\Delta g=-12(1+r^2)^{-3}+24r^2(1+r^2)^{-4}\) shows \(|\Delta g|\le36\). Using \(r\ge1\) and \(\sin(r^4)\ge1/2\), we have \(16r^6g\sin(r^4)\ge2r^2\), whereas the absolute values of the remaining three terms in \(\Delta f=g\Delta s+2\nabla g\cdot\nabla s+s\Delta g\) sum to at most \(20+32+36=88\). Hence
\[
 \Delta f\le -2r^2+88.
\]
In addition \(|\nabla\log b|\le1\), \(|\nabla f|\le8\) and \(\Delta b/b\le4\) (differentiate \(\log b\), or simply note it has nonpositive Laplacian and gradient norm at most one). We conclude on these bands that
\[
 \frac{\Delta h}{h}
 =\frac{\Delta b}{b}
  +\frac{\Delta f+2\nabla\log b\cdot\nabla f}{32+f}
 \le 4+\frac{-2r^2+104}{32+f}
 \le -c r^2\qquad(r\ge R_0)                            \tag{3}
\]
for suitable absolute constants \(c,R_0>0\). The last inequality uses \(31\le 32+f\le33\), with the numerator negative once \(r\) is large.

The set of \(x\) satisfying \(r\ge R_0,\ \sin(r^4)\ge1/2\) has infinite Lebesgue measure: put \(q=r^4\), so radial volume is \(4\pi r^2dr=\pi q^{-1/4}dq\); on each interval \([2\pi k+\pi/6,2\pi k+5\pi/6]\) the condition holds, and the resulting volume sum diverges by comparison with \(\sum k^{-1/4}\). Normalization of \(h\) leaves \(\Delta h/h\) unchanged. Thus (3) violates (2) for every finite \(C'\), proving the asserted empty subdifferential.

The construction need not create radial oscillations in the density itself; the defect is in its curvature. Ordinary cusp-based nonrepresentable densities do not establish this analytic monotone certificate.

## 4. Relative-topology density and category

Fix any \(\rho\in\mathcal D_N\), \(u=\sqrt{\rho/N}\), and let \(w=h/\|h\|_2\) be the preceding inadmissible square root. Choose a smooth radial cutoff \(0\le\chi_R\le1\) equal to one on \(|x|\le R\), zero on \(|x|\ge 2R\), with \(\|\nabla\chi_R\|_\infty\le C/R\). Set
\[
 u_R=\frac{\chi_Ru+(1-\chi_R)w}
 {\|\chi_Ru+(1-\chi_R)w\|_2},\qquad \rho_R=Nu_R^2.
\]
Positivity and smoothness hold everywhere. Outside \(2R\) the function is a positive constant times \(w\), so it has two-sided exponential decay globally (adjust constants over the compact ball), and violates (2). The unnormalized numerator converges to \(u\) in \(H^1\): the difference is supported outside \(R\), its derivative is bounded in \(L^2\) by the two \(H^1\) tails plus \(C/R\) times the \(L^2\) tails. Normalizing has a factor tending to one. On every fixed compact set the unnormalized function eventually agrees identically with \(u\). Hence \(u_R\to u\) in the claimed relative topology.

For \(m=1,2,\ldots\), consider the relative sets
\[
 A_m=\left\{\rho\in\mathcal D_N:
 \int (-m-\Delta\sqrt{\rho}/\sqrt{\rho})_+^{3/2}\le m
 \right\}.
\]
Local \(C^2\) convergence of strictly positive square roots implies pointwise convergence of the displayed quotient, and Fatou's lemma proves that every \(A_m\) is relatively closed. The preceding approximants are outside every \(A_m\), so each closed set has empty relative interior. By (2), every representable density belongs to some \(A_m\). Thus representables are meagre. Their complement includes the dense set just explicitly constructed, so the complement is dense independently of whether the relative space is Baire.

## 5. Source scope and antecedents

The precise source [1], No. 064, dated July 20, 2026, explicitly requests an example of a regular density with empty Lieb subdifferential as one verification alternative. This theorem meets that alternative. The larger classification of the representable subset is not supplied.

Levy [2] and Lieb [3] established the constrained-search framework. The marginal differential inequality is classical [4], not a novel inequality. Englisch and Englisch [5] established nonrepresentability examples, and Lammert [6] studied representability and topology in the Lieb framework. Garrigue [7, Corollary 2.1] proved topological smallness of the set of representable densities for bounded connected domains and potential exponent strictly above d/2, via compactness of the density map. Our relative category statement instead uses the whole-space critical potential class and a tail-gluing argument preserving local smoothness and square-root kinetic energy. No claim of first nonrepresentability, first topology obstruction, or first marginal Schrödinger bound is made. The specific result here is the displayed analytic strictly monotone, leading-exponential density, its ensemble obstruction, and the relative \(H^1\)-plus-local-smooth category statement. The full text of [5] was not recovered in the source search, so we do not claim that no earlier example of comparable regularity exists. The catalogue's open-status assessment is provisional.

The example is not asserted to be a physical Coulomb ground-state density of another admissible potential. In particular, it cannot refute physical-density Kohn–Sham representability (catalogue Nos. 029 and 065), since those inputs are already interacting representable. Neither molecular measurements nor approximate DFT accuracy are addressed.

## References

[1] Physics Open Problems, No. 064, *Interacting v-representability of a regular continuum density class*, https://jgmcm.github.io/problems/ (entry dated July 20, 2026).

[2] M. Levy, *Universal variational functionals of electron densities, first-order density matrices, and natural spin-orbitals and solution of the v-representability problem*, Proc. Natl. Acad. Sci. USA 76 (1979), 6062–6065. https://doi.org/10.1073/pnas.76.12.6062

[3] E. H. Lieb, *Density functionals for Coulomb systems*, Int. J. Quantum Chem. 24 (1983), 243–277. https://doi.org/10.1002/qua.560240302

[4] M. Hoffmann-Ostenhof and T. Hoffmann-Ostenhof, *Schrödinger inequalities and asymptotic behavior of the electron density of atoms and molecules*, Phys. Rev. A 16 (1977), 1782–1785. https://doi.org/10.1103/PhysRevA.16.1782

[5] H. Englisch and R. Englisch, *Hohenberg–Kohn theorem and non-V-representable densities*, Physica A 121 (1983), 253–268. https://doi.org/10.1016/0378-4371(83)90254-6

[6] P. E. Lammert, *Differentiability of Lieb functional in electronic density functional theory*, Int. J. Quantum Chem. 107 (2007), 1943–1953. https://doi.org/10.1002/qua.21342

[7] L. Garrigue, *Some properties of the potential-to-ground state map in quantum mechanics*, Commun. Math. Phys. (2021), arXiv:2012.04054v2, Corollary 2.1. https://doi.org/10.1007/s00220-021-04140-9
