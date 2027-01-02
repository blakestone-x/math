# Failure of a spin-independent coupling threshold for relativistic matter with arbitrarily small nuclear charges

## Exact neutral counterexamples by localized bosonic pair correlations

January 2, 2027

## Abstract

We disprove the proposed spin-multiplicity-independent small-coupling condition for the massless spin-independent relativistic Coulomb Hamiltonian with fixed arbitrary positive real nuclear charges, already at zero magnetic potential. For every \(\alpha>0\) there are a finite electron number \(N\), finite spin multiplicity \(q=N\), and a normalized smooth antisymmetric electron state such that, for every sufficiently large finite number \(M\) of nuclei, suitable distinct positions of equal charges \(Z=N/M\) give strictly negative total kinetic-plus-Coulomb energy. The systems are exactly charge neutral; \(\alpha Z\) and \(q\alpha(\pi\alpha Z/2)^2\) can be made arbitrarily small. One can take \(N\le C\alpha^{-4}\) for \(0<\alpha\le1\), with an absolute constant \(C\) from fixed trial functions. The mechanism is a coherent large-volume condensate and independent weak even-number excitations in disjoint zero-mean localized modes. Their pair-correlation contribution is negative to first order in the excitation amplitude, whereas their kinetic cost is second order. The direct Hartree term is canceled by a continuous background, which is then replaced by equal arbitrarily small point nuclei using an exact expectation inequality. No magnetic field, physical integer nuclear charges, or moving nuclei are required or asserted.

## 1. Statement and connection to the precise conjecture

For distinct fixed nuclei \(R_1,\ldots,R_M\in\mathbb R^3\) with charges \(Z_a>0\), define on antisymmetric spatial-spin states
\[
 H_{N,M}(\alpha,A)
 =\sum_{j=1}^N\sqrt{(-i\nabla_{x_j}+A(x_j))^2}
   +\alpha\left(
    \sum_{i<j}\frac1{|x_i-x_j|}
    -\sum_{i,a}\frac{Z_a}{|x_i-R_a|}
    +\sum_{a<b}\frac{Z_a Z_b}{|R_a-R_b|}
             \right).
 \tag{1}
\]
Here the spin space is \(\mathbb C^q\) and the operator is spin-independent. We need only \(A=0\), so the one-particle kinetic form is \(|p|=\sqrt{-\Delta}\).

The precise conjecture in [LS10, §8.7, p. 160], as recorded in [AIM1039], asks whether there exist absolute \(c_0,c_1>0\) such that
\[
 0<\alpha<c_0,\qquad
 \alpha Z_a\le 2/\pi,\qquad
 q\alpha\left(\frac\pi2\alpha Z_a\right)^2<c_1 \quad(1\le a\le M)
 \tag{2}
\]
imply \(H_{N,M}(\alpha,A)\ge0\) for every \(q,N,M\), all positive real nuclear charges, and every allowed \(A\). The point is removal of the older extra \(q^{-1/3}\)-dependent restriction on \(\alpha\); positive real charges tending to zero are essential to this specific question. We show that implication (2) is false, in the stronger exactly neutral setting.

**Theorem 1.** For every \(\alpha>0\) there exist a positive integer \(N\) and a normalized symmetric spatial wave function \(\psi_N\in C_c^\infty((\mathbb R^3)^N)\) such that the following holds. For every integer \(q\ge N\) and every integer \(M\ge1\), there are distinct point nuclei \(R_1,\ldots,R_M\) of common positive charge
\[
 Z_a=Z=\frac NM
 \tag{3}
\]
and an antisymmetric normalized spatial-spin wave function on \(\bigwedge^N L^2(\mathbb R^3;\mathbb C^q)\) having spatial factor \(\psi_N\), for which
\[
 \langle H_{N,M}(\alpha,0)\rangle<0.
 \tag{4}
\]
In particular for every \(q\ge N\) the two charge-dependent quantities in (2) tend to zero as \(M\to\infty\). The chosen \(N\) may depend on \(\alpha\), but not on \(M\) or on \(q\ge N\).

**Theorem 2 (quantitative sufficient spin multiplicity for these examples).** There is a constant \(C>0\) such that for \(0<\alpha\le1\) the integer \(N\) in Theorem 1 can be chosen with
\[
 N\le C\alpha^{-4}.
 \tag{5}
\]
Consequently any integer \(q\ge C\alpha^{-4}\) is sufficient for examples with arbitrarily small equal positive charges satisfying (3)–(4). This is an explicit sufficient growth order for instability constructions, not a claim that the \(q^{-1/4}\)-scale is the sharp critical coupling.

**Corollary 3.** No constants \(c_0,c_1>0\) with the property (2) exist, even if restricted to \(A=0\) and exactly charge-neutral systems with equal nuclear charges. In addition, for each such violating choice of \(N,M,q,Z\), the infimum over positions and normalized electron trial states is \(-\infty\) under simultaneous dilation of the electronic state and the nuclear positions. This last assertion concerns the configuration-uniform stability criterion, not unboundedness below for each individual fixed set of nuclei.

Indeed, choose \(0<\alpha<\min(c_0,1)\), then fix \(N\) from Theorem 1 and set \(q=N\). The choices (3) have \(\alpha Z\to0\) and \(q\alpha(\pi\alpha Z/2)^2\to0\), so every sufficiently large \(M\) meets the remaining conditions in (2) and contradicts nonnegativity. Exact dilation will be checked at the end.

The argument is independent of a new many-body operator inequality. It is a direct upper-bound construction. We explicitly use the well-known idea of approximating a continuous positive charge distribution by point nuclei (compare [LS10, §8.8]); the crucial feature here is a correlated spatial bosonic trial state, rather than a spatial Hartree product, and the ability to fix the nuclei's total charge to the selected finite particle number. Earlier relativistic instability criteria and nonrelativistic charged-Bose-gas results are credited in §7. In particular the standard product-state instability condition involving large \(q\alpha^3 Z^2\) cannot give the conclusion here, since our charges can make this quantity arbitrarily small.

## 2. Smooth continuous background and finite-mode trial

For real compactly supported smooth functions \(a,b\) on \(\mathbb R^3\), write
\[
 D(a,b)=\iint\frac{a(x)b(y)}{|x-y|}\,dx\,dy .
 \tag{6}
\]
The integrals are finite because the Coulomb kernel is locally integrable in dimension three and the functions have bounded compact support. Moreover \(D(a,a)\ge0\), with strict positivity for nonzero real \(a\). For example with a unitary Fourier transform, the Fourier transform of \(1/|x|\) gives a fixed positive constant times
\(\int |\widehat a(\xi)|^2/|\xi|^2\,d\xi\).
This identity follows by regularization of the Coulomb kernel or the Fourier transform of its fundamental-solution equation. The right-hand integral is finite for such \(a\), and vanishes only if \(a=0\). We will use this positivity for sign-changing \(a\) as well as for charge densities.

For an electron number \(N\ge0\) and a nonnegative smooth compactly supported background \(b\), let the spatial bosonic form be
\[
 {\mathcal H}_N(b)=\sum_{j=1}^N |p_j|
  +\alpha\left(\sum_{i<j}\frac1{|x_i-x_j|}
          -\sum_{i=1}^N (b*|\cdot|^{-1})(x_i)+\frac12D(b,b)\right),
 \tag{7}
\]
on symmetric spatial states. For \(N=0\) the value is \(\alpha D(b,b)/2\). This is an auxiliary continuous-background model only; we replace the background by actual point nuclei after selecting a finite \(N\).

Fix real \(\phi\in C_c^\infty(\mathbb R^3)\) with \(\phi=1\) on \([-1,1]^3\), \(0\le\phi\le1\), and \(\mathrm{supp}\,\phi\subset[-2,2]^3\). For a positive amplitude \(a\) and large integer \(R\) set
\[
 \phi_R(x)=a\phi(x/R).
 \tag{8}
\]
It is not normalized. Its squared norm and kinetic form are
\[
 Q_0=\|\phi_R\|_2^2=a^2R^3L_\phi,\qquad
 \langle\phi_R,|p|\phi_R\rangle=a^2R^2K_\phi,
 \tag{9}
\]
where \(L_\phi=\|\phi\|_2^2>0\), \(K_\phi=\langle\phi,|p|\phi\rangle>0\) are fixed. The second identity is the exact Fourier scaling of the homogeneous first-order kinetic operator.

Fix a real nonzero \(f\in C_c^\infty((-1/4,1/4)^3)\) with
\(\|f\|_2=1\) and \(\int f=0\), for example a normalized nonzero partial derivative of a real bump. Put
\[
 K_f=\langle f,|p| f\rangle,\quad D_1=D(f,f)>0,\quad
 D_2=D(f^2,f^2)>0.
 \tag{10}
\]
Translate \(f\) by integer centers in the cube \([-R/2,R/2]^3\), obtaining functions \(f_1,\ldots,f_J\), where
\[
 cR^3\le J=J_R\le CR^3 \quad(R\ge4)
 \tag{11}
\]
for fixed positive \(c,C\). The supports are pairwise disjoint, all lie inside the constant plateau of \(\phi_R\), and each function has norm one and integral zero. Thus \(f_i\) are orthonormal and orthogonal to \(\phi_R\). All have the same kinetic form and Coulomb integrals as \(f\).

Consider the symmetric Fock space over the finite-dimensional one-particle mode span
\[
 {\cal L}_R=\mathrm{span}\{g_0,f_1,\ldots,f_J\},\qquad
 g_0=\phi_R/\sqrt{Q_0}.
\]
This is a finite number of modes; its Fock space is equivalently the tensor product of the one-mode Fock spaces. We embed it naturally into the full bosonic Fock space. The normalized Fock vector \(\Omega_R\) is the following product over modes:
* in the \(g_0\) mode the coherent vector of real amplitude \(\sqrt{Q_0}\), with coefficients \(e^{-Q_0/2}Q_0^{n/2}/\sqrt{n!}\) in number states \(|n\rangle\);
* in each \(f_i\) mode the normalized two-component vector
\[
 \omega_\eta=\frac{|0\rangle-\eta|2\rangle}{\sqrt{1+\eta^2}},
 \qquad 0<\eta<1.
 \tag{12}
\]
All these mode states are independent in the tensor product. The noncoherent modes have finite occupation support; the coherent mode has finite moments of every order. All one-particle functions are smooth and compactly supported. For each finite particle number \(N\), the \(N\)-sector component of \(\Omega_R\) belongs to \(\mathrm{Sym}^N{\cal L}_R\) and hence is a smooth compactly supported spatial wave function.

For a noncoherent mode let \(b_i,b_i^\dagger\) denote its annihilation and creation operators. With expectation in \(\omega_\eta\),
\[
 \langle b_i\rangle=0,\quad
 n=\langle b_i^\dagger b_i\rangle=\frac{2\eta^2}{1+\eta^2},\quad
 m=\langle b_i b_i\rangle
   =\langle b_i^\dagger b_i^\dagger\rangle
   =-\frac{\sqrt{2}\eta}{1+\eta^2},\quad
 k=\langle b_i^\dagger b_i^\dagger b_i b_i\rangle=n.
 \tag{13}
\]
All odd-degree normally ordered moments vanish because \(\omega_\eta\) has even number parity. These formulas follow directly from \(b|2\rangle=\sqrt2|1\rangle\), \(b^2|2\rangle=\sqrt2|0\rangle\). In particular \(0<n<1\) for \(0<\eta<1\).

The one-particle density of \(\Omega_R\) is
\[
 \rho_R(x)=\phi_R(x)^2+n\sum_{i=1}^J f_i(x)^2.
 \tag{14}
\]
It is a nonnegative smooth compactly supported classical function. We choose exactly this auxiliary background in (7). Its mass is \(Q_0+nJ\), the expected particle number, not yet required to equal any integer.

## 3. Exact energy computation and a negative extensive correlation term

For clarity, all Fock expectations below involve only normally ordered finite-mode polynomials. They can be verified by elementary expansion in the occupation-number basis; no uncontrolled replacement of field operators or formal infinite-mode computation is involved.

Let \(b_0\) denote the \(g_0\) annihilation operator. The one-particle density matrix in mode indices is
\(\mathrm{diag}(Q_0,n,\ldots,n)\), because the coherent mode is a product with the even \(\omega_\eta\) modes and all their means vanish. For the sum of one-particle kinetic energies this gives the exact expectation
\[
 T_R=a^2R^2K_\phi+nJ K_f.
 \tag{15}
\]
Off-diagonal matrix elements of the kinetic operator between the modes do not contribute; they are multiplied by zero one-particle density matrix entries. Compression of the quadratic form to the finite one-particle mode span is well-defined since all modes lie in its form domain.

The normally ordered two-particle density is
\[
 \rho_R^{(2)}(x,y)=
  \left\langle \widehat\Psi^\dagger(x)\widehat\Psi^\dagger(y)
                   \widehat\Psi(y)\widehat\Psi(x)\right\rangle ,
 \tag{16}
\]
where the finite-mode field in this formula is
\(\widehat\Psi(x)=g_0(x)b_0+\sum_i f_i(x)b_i\).
The full Fock expectation of the normal-ordered density is exactly (16), since the trial vector lies in the finite mode span and vacuum modes give zero on the normally ordered expectation. The total electron repulsion expectation is \(\frac12\iint\rho_R^{(2)}(x,y)|x-y|^{-1}\,dxdy\); this convention corresponds to ordered particle pairs in (16). In this finite-dimensional setting the identity is also immediate from expanding the second quantization of a two-particle multiplication form.

Because the expression is normally ordered, its \(b_0,b_0^\dagger\) coherent-state expectations are the corresponding products of the real number \(\sqrt{Q_0}\). We may therefore replace the coherent part by the c-number \(\phi_R(x)\) when computing these expectations, **exactly**. Denote by \(c(x)\) the remaining formal sum \(\sum_i f_i(x)b_i\). At a point \(x\) at most one scalar coefficient \(f_i(x)\) is nonzero. If \(x\) and \(y\) are in distinct mode supports, or one is outside all mode supports, the expectations at \(x\) and \(y\) factorize, because the remaining mode operators commute and the mode state is a tensor product. In that case \(\rho_R^{(2)}(x,y)=\rho_R(x)\rho_R(y)\).

If \(x,y\) lie in the same mode support \(i\), then \(\phi_R(x)=\phi_R(y)=a\). In (16) replace the fields at these two points by \(a+f_i(x)b_i\) and \(a+f_i(y)b_i\), use normal ordering and expand. The zeroth-degree contribution is \(a^4\). The degree-two contributions are
\[
 a^2 n\big(f_i(x)^2+f_i(y)^2+2f_i(x)f_i(y)\big)
 +2a^2m f_i(x)f_i(y).
\]
The two terms with \(m\) occur from two creations or two annihilations. The odd contributions vanish and the degree-four contribution is
\(k f_i(x)^2f_i(y)^2\).
Subtracting the product of the one-particle densities (14) gives the exact excess
\[
 \rho_R^{(2)}(x,y)-\rho_R(x)\rho_R(y)
 =
 \sum_{i=1}^J\left[
    2a^2(n+m)f_i(x)f_i(y)
        +(n-n^2)f_i(x)^2 f_i(y)^2
                \right].
 \tag{17}
\]
This formula holds also outside the common supports because both sides then vanish. In particular all inter-mode direct Coulomb terms are canceled in the excess; no decay or asymptotic independence is used.

The sum of electron-background and background-background expectations in (7) with \(b=\rho_R\) is \(-D(\rho_R,\rho_R)/2\). Thus Hartree cancels exactly, and by (15), (17) the grand-canonical expectation of (7) is
\[
 \begin{split}
 {\mathcal E}_R
 &=a^2R^2K_\phi+
  J\left[nK_f+
          \alpha a^2(n+m)D_1+\frac{\alpha}{2}(n-n^2)D_2\right].
 \tag{18}
 \end{split}
\]
The bracket is the excess energy per localized mode. Crucially \(D_1>0\) even though \(f\) has zero mean and both signs. The anomalous moment \(m\) in (13) is negative of first order in \(\eta\), whereas \(n,k\) are second order.

For any fixed \(\alpha>0\), one may already take \(a=1\). As \(\eta\downarrow0\), the bracket in (18) is
\(-\sqrt2\,\alpha D_1\eta+O_\alpha(\eta^2)\), strictly negative for small enough \(\eta\). After fixing that \(\eta\), its negative \(J\)-multiple has order \(-R^3\), whereas the positive condensate kinetic cost is of order \(R^2\). A sufficiently large finite \(R\) therefore gives \({\mathcal E}_R<0\).

For the quantitative statement we specify a more useful choice in §5. At this point the simple fixed-\(\alpha\) construction already suffices for the qualitative counterexample.

All terms in (18) are absolutely finite. More explicitly, the expectation of the one-particle and two-particle forms is a finite sum over mode matrix elements, each finite by compact smooth support and the finite moments of the product state. The background potential is bounded because \(\rho_R\) is smooth and compact; the background self-energy is finite. Alternatively, on the finite one-particle mode span the kinetic form and on its tensor square the Coulomb multiplication form are positive finite matrices, with finite operator norms. Their sums on the \(N\)-particle component are bounded by constants (depending on the fixed trial parameters \(a,R,\eta\)) times \(N\) and \(N^2\). Since the particle number has finite second moment, the sum over fixed-number sectors converges absolutely. This justifies the use of a coherent vector solely as a finite-moment variational device for a family of number-conserving forms, without defining or assuming stability of a global Fock Hamiltonian.

## 4. Extracting a finite electron number and replacing the background by equal neutral point nuclei

Let \(P_N\) be the particle-number projection, \(p_N=\|P_N\Omega_R\|^2\), and for \(p_N>0\) write \(\psi_N=P_N\Omega_R/\sqrt{p_N}\). The individual terms in (7) conserve particle number, and the absolute convergence just proved gives the exact decomposition
\[
 {\mathcal E}_R
 =\sum_{N\ge0}p_N \langle\psi_N,{\mathcal H}_N(\rho_R)\psi_N\rangle .
 \tag{19}
\]
Since \({\mathcal E}_R<0\), at least one nonzero-probability sector has strictly negative energy. The \(N=0\) sector has energy \(\alpha D(\rho_R,\rho_R)/2>0\), so a negative sector has \(N\ge1\). Fix such a finite \(N\). Its spatial vector is normalized, symmetric, smooth, and compactly supported as established above.

Write \(\rho_N\) for the usual one-particle density of this fixed normalized \(\psi_N\); namely
\[
 \rho_N(x)=N\int_{\mathbb R^{3(N-1)}}|\psi_N(x,x_2,\ldots,x_N)|^2
                         \,dx_2\cdots dx_N .
\]
This is a nonnegative smooth compactly supported function of mass \(N\). We now make a deterministic improvement to the auxiliary background: replace \(\rho_R\) by \(\rho_N\). For any smooth background \(b\), the expectation of (7) on this fixed sector can be written
\[
 \begin{split}
 \langle{\mathcal H}_N(b)\rangle
 &=T_N+\alpha\left(W_N-D(\rho_N,b)+\frac12D(b,b)\right)\\
 &=T_N+\alpha\left(W_N-\frac12D(\rho_N,\rho_N)\right)
        +\frac{\alpha}{2}D(b-\rho_N,b-\rho_N),
 \tag{20}
 \end{split}
\]
where \(T_N=\langle\sum_j|p_j|\rangle\) and
\(W_N=\langle\sum_{i<j}|x_i-x_j|^{-1}\rangle\) on \(\psi_N\). Coulomb positivity (6) shows that \(b=\rho_N\) minimizes this expression over the backgrounds under consideration; it is itself an admissible nonnegative smooth background. In particular
\[
 \langle\psi_N,{\mathcal H}_N(\rho_N)\psi_N\rangle
 \le \langle\psi_N,{\mathcal H}_N(\rho_R)\psi_N\rangle<0.
 \tag{21}
\]
The total charge of this improved background is now exactly \(N\), not just the grand-canonical mean.

Take any positive integer \(M\). Independently sample \(M\) points \(R_a\) in \(\mathbb R^3\) with probability density \(\rho_N/N\), and give every point charge \(Z=N/M\). The points are pairwise distinct almost surely, since the probability measure has a Lebesgue density. Every Coulomb expectation below is finite by (6); in particular the apparent self-singularity of the random pair interaction lies on a set of probability zero and is integrable on the product density. With expectation only over the sampled nuclei, the electron-nucleus interaction energy of the *fixed* state satisfies
\[
 {\mathbb E}\left[\sum_a Z
        \int\frac{\rho_N(x)}{|x-R_a|}\,dx\right]=D(\rho_N,\rho_N),
 \tag{22}
\]
because \(MZ=N\). For the nucleus-nucleus term,
\[
 {\mathbb E}\left[\sum_{a<b}\frac{Z^2}{|R_a-R_b|}\right]
    =\frac{M(M-1)}{2}\frac{Z^2}{N^2}D(\rho_N,\rho_N)
    =\frac12(1-1/M)D(\rho_N,\rho_N).
 \tag{23}
\]
Consequently the expected energy of the actual point-nucleus form with \(A=0\), in the same spatial state, is exactly
\[
 \begin{split}
 T_N+\alpha\left(W_N
      -D(\rho_N,\rho_N)+\frac12(1-1/M)D(\rho_N,\rho_N)\right)
 &=\langle{\mathcal H}_N(\rho_N)\rangle
       -\frac{\alpha}{2M}D(\rho_N,\rho_N)\\
 &<0.
 \tag{24}
 \end{split}
\]
Therefore at least one realization of the \(M\) distinct points has strictly negative finite energy. This is a pure expectation existence argument, not an independent-discretization error estimate requiring concentration or a limiting number of nuclei. In fact it works for **every** \(M\ge1\). We will use large \(M\) only to meet the charge bounds. The sign of the self-term is helpful: removing diagonal nuclear pairs lowers the expected repulsion relative to the continuous background.

For \(q\ge N\), choose orthonormal spin vectors \(e_1,\ldots,e_N\in\mathbb C^q\) and the normalized completely antisymmetric spin tensor
\[
 \chi_N=(N!)^{-1/2}\sum_{\pi\in{\mathfrak S}_N}
     {\rm sgn}(\pi)\,e_{\pi(1)}\otimes\cdots\otimes e_{\pi(N)}.
 \tag{25}
\]
Since \(\psi_N\) is spatially symmetric, the product of its spatial factor and \(\chi_N\) is antisymmetric under simultaneous exchange of two spatial-spin variables and is a normalized vector in the required fermionic Hilbert space. The Hamiltonian (1) is spin-independent, so every quadratic form term has exactly the same expectation as in the selected spatial state. This proves Theorem 1, including exact neutrality \(MZ=N\), with a single fixed finite electron state independent of \(M\) and of \(q\ge N\).

For the small-charge consequences, we choose \(M\) arbitrarily large *after* \(N,q,\alpha\) have been fixed. Then the common \(Z=N/M\) is positive real and tends to zero. In particular the charges may be chosen strictly subcritical for each nucleus. There is no reliance on overlapping nuclei, on a nucleus of vanishing mass, or on the limit \(M=\infty\) being an admissible configuration; all constructed configurations have finite \(M\), distinct point nuclei, and strict negativity.

## 5. Quantitative selection with \(N\le C\alpha^{-4}\)

We refine the fixed-\(\alpha\) construction to obtain a uniform enough bound on the selected finite sector. Let \(0<\alpha\le1\), and in (8) take
\[
 a=\alpha^{-1/2}.
\]
Then \(\alpha a^2=1\), and the bracket in (18) is
\[
 e(\eta,\alpha)=nK_f+(n+m)D_1
                       +\frac{\alpha}{2}(n-n^2)D_2 .
 \tag{26}
\]
With the fixed functions from (8)–(10), choose a fixed \(\eta\in(0,1)\) so small that \(e(\eta,\alpha)\le-b\) for all \(0<\alpha\le1\), with some fixed \(b>0\). This is immediate from (13): since \(0<n<1\),
\[
 e(\eta,\alpha)\le
 n(K_f+D_1+D_2/2)+m D_1
 \le 2\eta^2(K_f+D_1+D_2/2)-\eta D_1/\sqrt2,
 \tag{27}
\]
and the last quantity is strictly negative for sufficiently small fixed \(\eta\). Thus no perturbative approximation is used for the uniform sign. Fix this \(\eta\) and \(b\).

Let \(L\ge4\) be a sufficiently large absolute constant, and choose an integer
\[
 R=\lceil L/\alpha\rceil .
 \tag{28}
\]
The lower and upper bounds (11) and (18) give
\[
 {\mathcal E}_R\le \alpha^{-1}R^2 K_\phi-bcR^3
 \le -bcR^3/2
 \tag{29}
\]
if \(L\ge 2K_\phi/(bc)\). The constant \(L\) may be enlarged below. The coherent particle number has Poisson law with mean
\[
 Q_0=\alpha^{-1}R^3L_\phi,
 \tag{30}
\]
as seen directly from the coherent coefficients, and the total occupation of the other \(J\) independent modes is at most \(2J\). Hence
\[
 N_{\max}=\lceil2Q_0\rceil+2J
 \tag{31}
\]
bounds the total particle number whenever the coherent occupation is at most \(2Q_0\). From \(R\le(L+1)/\alpha\), (11), and (30), there is a fixed absolute \(C_1\) with \(N_{\max}\le C_1\alpha^{-4}\).

It remains to justify that one can choose a negative sector below this cutoff, rather than merely some arbitrarily large sector. With background \(\rho_R\), each normalized \(N\)-sector has energy bounded below by
\[
 \langle{\mathcal H}_N(\rho_R)\rangle
       \ge -\alpha N\,\|\rho_R*|\cdot|^{-1}\|_\infty
       \ge -C_2 R^2N .
 \tag{32}
\]
The first bound drops the positive kinetic, electron-electron, and background self-terms. For the second, disjoint modes give
\(\|\rho_R\|_\infty\le C\alpha^{-1}\) and its support lies in a cube of volume \(CR^3\). For any \(x\),
\[
 \int_{\mathrm{supp}\,\rho_R}\frac{dy}{|x-y|}
 \le \int_{|x-y|\le R}\frac{dy}{|x-y|}
       + R^{-1}|\mathrm{supp}\,\rho_R|
 \le C R^2 .
\]
Multiplication by \(\alpha\|\rho_R\|_\infty\) proves (32) with fixed \(C_2\).

Let \(X\) denote the coherent Poisson occupation with mean \(Q_0\). In the tail of the total particle number above \(N_{\max}\), necessarily \(X>2Q_0\) and the total number is at most \(X+2J\). For a Poisson variable,
\[
 {\mathbb E}e^{tX}=\exp(Q_0(e^t-1)),\qquad
 {\mathbb E}Xe^{tX}=Q_0 e^t \exp(Q_0(e^t-1)).
\]
Take any fixed \(t>0\) with \(2t>e^t-1\), for example \(t=\log(3/2)\). Exponential Markov estimates give
\[
 \sum_{N>N_{\max}} p_N N
 \le {\mathbb E}\big[(X+2J)1_{\{X>2Q_0\}}\big]
 \le (Q_0 e^t+2J)e^{-c_tQ_0}
 \tag{33}
\]
where \(c_t=2t-(e^t-1)>0\). This does not require any probabilistic approximation.

Equations (32)–(33) bound the negative contribution of sectors above (31) in (19) by
\[
 C_3 R^2(Q_0+J)e^{-c_tQ_0}.
 \tag{34}
\]
For \(R\) as in (28), \(Q_0\ge L_\phi L^3\alpha^{-4}\), \(Q_0+J\le C(L+1)^3\alpha^{-4}\), and \(R\asymp L/\alpha\). In particular the ratio of (34) to \(R^3\) is at most
\[
 C_4 (L+1)^2\alpha^{-3}
     \exp(-c_t L_\phi L^3\alpha^{-4}),
\]
which tends to zero uniformly over \(0<\alpha\le1\) as \(L\to\infty\). Indeed, setting \(u=\alpha^{-4}\ge1\), the factor \(u^{3/4}e^{-c L^3u}\) is decreasing in \(u\ge1\) once \(cL^3\ge1\). Enlarge the fixed \(L\) so that (34) is at most \(bcR^3/4\).

By (29), the total sum (19) is at most \(-bcR^3/2\). The tail is bounded below by \(-bcR^3/4\). Subtracting the tail, the partial sum over \(0\le N\le N_{\max}\) is therefore at most \(-bcR^3/4<0\). As before the vacuum sector has positive energy, so some sector with \(1\le N\le N_{\max}\) has strictly negative energy. Section 4 applies to this sector unchanged, including its exact-neutrality improvement and point-nucleus sampling. Because \(N_{\max}\le C_1\alpha^{-4}\), Theorem 2 follows.

The qualitative construction for all \(\alpha>0\) did not require the quantitative tail estimate. One can also take the construction at any \(\alpha_0\in(0,1]\) for a larger coupling: a negative total energy at \(\alpha_0\) with nonnegative kinetic part entails a negative Coulomb expectation, so increasing the coupling preserves the negative sign for that one state and configuration. The small-charge requirements can always be met by doing the sampling with sufficiently many nuclei at the final coupling.

## 6. Homogeneous dilation and exact form interpretation

In the nonmagnetic massless model the simultaneous spatial scaling is exact. Given a fixed negative trial configuration from Theorem 1, choose \(\varepsilon>0\), set \(R_a^{(\varepsilon)}=\varepsilon R_a\), and use the normalized spatial state
\[
 \psi_N^{(\varepsilon)}(x_1,\ldots,x_N)
        =\varepsilon^{-3N/2}
          \psi_N(x_1/\varepsilon,\ldots,x_N/\varepsilon).
\]
Leave all spin factors and all charges unchanged. Every kinetic and Coulomb term in (1) is multiplied by \(\varepsilon^{-1}\): the kinetic symbol is homogeneous of degree one, and every Coulomb kernel is homogeneous of degree minus one in the coordinated positions. Thus the negative energy tends to \(-\infty\) as \(\varepsilon\downarrow0\), through distinct nuclear configurations. This proves the final assertion of Corollary 3.

The result is directly a form counterexample: all selected finite spatial states are \(C_c^\infty\), every Coulomb term is finite, and the kinetic forms are finite. It is enough to test strict subcritical nuclear charges chosen through large \(M\) in (3), if a standard closed semibounded fixed-configuration form realization is desired. A uniform nonnegative form criterion necessarily fails when one such smooth form-domain vector has negative expectation. We do not infer that each fixed configuration is unbounded below or claim instability at physical integer nuclear charges. The conjecture's stated quantifiers over arbitrary real positive charges, arbitrary spin multiplicity, and configurations are essential.

## 7. Prior results and scope

Relativistic stability and instability for fixed nuclei were studied by Lieb–Yau and subsequent authors [LY88,FLS07]. Theorem 2.1 of [FLS07] proves stability including an arbitrary external magnetic field and nuclear charges satisfying the critical bound, but requires additional coupling smallness depending on spin multiplicity. [LS10, §8.8] treats instability for large coupling or large spin degeneracy, and its product trial explicitly uses a spatial product tensored with a fully antisymmetric spin vector and replacement of a continuous charge distribution by point nuclei. We credit these mechanisms. Our argument uses the same freedom of spin and positive real nuclear charges but an additional localized pair-correlation state to establish negativity at any fixed positive coupling while making the mixed charge-spin product arbitrarily small.

The negative correlation mechanism is related to the classical Bogoliubov/Foldy approach to the charged Bose gas and its rigorous subsequent analysis, including the nonrelativistic one-component jellium and two-component charged-boson results of Lieb–Solovej [LS04]. We do not claim a new thermodynamic asymptotic of the Bose gas or a new general proof of charged-boson collapse. Here the elementary finite-mode product suffices for a **massless, fixed-point-nucleus**, exactly neutral, equal-arbitrarily-small-charge counterexample with finite spin multiplicity. The finite sector selection and replacement by its own density are what make the construction fit (1) precisely.

The mathematical distinction of (2) is between large \(q\) alone and large \(q\alpha^3Z^2\). Our construction permits \(q\) to depend on \(\alpha\) but then holds it fixed while taking \(Z=N/M\to0\). No positive coefficient \(c_1\) in (2) can exclude these examples. The exponent in (5) is a sufficient estimate arising from this construction, not a sharp threshold or a two-sided asymptotic for any fixed-spin model.

## References

[LS10] E. H. Lieb and R. Seiringer, *The Stability of Matter in Quantum Mechanics*, Cambridge University Press, 2010, Chapter 8, §8.7 pp. 157, 159–160 and §8.8 pp. 161–163, https://doi.org/10.1017/CBO9780511819681.009 . Exact conjecture and earlier instability trial.

[AIM1039] AIM problem 1039, *A coupling bound independent of spin multiplicity for relativistic matter*, precise primary-source-linked problem statement and status review dated October 30, 2026, https://github.com/MColbrook/AIM/blob/main/problems/1039-a-coupling-bound-independent-of-spin-multiplicity-for-relativistic-matter.md .

[LY88] E. H. Lieb and H.-T. Yau, *The stability and instability of relativistic matter*, Commun. Math. Phys. 118 (1988), 177–213. Earlier fixed-nucleus relativistic stability/instability.

[FLS07] R. L. Frank, E. H. Lieb and R. Seiringer, *Stability of relativistic matter with magnetic fields for nuclear charges up to the critical value*, Commun. Math. Phys. 275 (2007), 479–489, Theorem 2.1, equations (2.1)–(2.2), direct primary arXiv:math-ph/0610062, https://arxiv.org/abs/math-ph/0610062 .

[LS04] E. H. Lieb and J. P. Solovej, *Ground State Energy of the Two-Component Charged Bose Gas*, Commun. Math. Phys. 252 (2004), 485–534, arXiv:math-ph/0311010, https://arxiv.org/abs/math-ph/0311010 ; and the authors' one-component charged Bose gas/jellium work cited therein. Classical nonrelativistic pair-correlation antecedent.

[RSS26] R. Reuvers, J. P. Solovej and D. M. A. Stuart, *Stability of Matter Interacting with Classical Non-Abelian Gauge Fields*, arXiv:2610.08313, sections 1.2, 3.2, 3.3 and Theorem 10. Distinct non-Abelian and moving-species Bose-gas setting, https://arxiv.org/abs/2610.08313 .

## Verification and exact-source record

The exact target was checked against the actual printed p. 160 of [LS10, §8.7] through the indexed primary PDF page 178, which explicitly asks whether the critical additional coupling restriction can remain of order one, uniformly in arbitrarily small positive nuclear charges and spin multiplicity, rather than of order q^(-1/3). The source contrasts the older instability criterion involving large (π Z_j α/2)^2 α relative to 1/q with the conjectured spin-independent restriction in the presence of the two charge conditions. The exact statement is also independently transcribed in [AIM1039]. The older §8.8 product-state and continuous-nuclear-distribution mechanisms are credited in §7; the new conclusion fixes finite N and q, then makes Z=N/M arbitrarily small so the charge-spin product is arbitrarily small, not large. [FLS07] equations (2.1)–(2.2) directly confirm the positive-real-charge, fixed-distinct-nuclei, finite-spin formulation. [RSS26] v1 actual Theorem 10 concerns a distinct two-species, non-Abelian setting. Current adjacent AIRR ARR-2026-7RH9G4SKYD8RH8QP concerns improved sufficient stability constants at q=2 and does not establish the stated uniform-spin property or the present counterexample.

Three independent cold reviews (Director, prior-art reviewer, discovery reviewer) reconstructed all 31,049 bytes of the mathematical manuscript: exact finite-mode density and pair-moment expansion, smooth background cancellation, absolutely summable fixed-number sectors, own-density completion of the Coulomb square, equal point nuclei through the exact missing-diagonal expectation, finite antisymmetric spin wedge, quantitative Poisson cutoff and homogeneous configuration scaling. All passed. The prior reviewer directly screened live WRS (14,045 records) and AIRR (5,366 records) at 08:21 UTC under broad relativity/matter/charge/stability/bosonic-jellium/spin-multiplicity aliases, and current primary literature; no matching tiny-charge, spin-independent-threshold counterexample was identified. The Director's independent current complete canonical tree at 27135522 had no matching Lieb–Seiringer relativistic spin/tiny-nuclei or AIM1039 work. The claimed novelty is precisely the explicit counterexample to the stated spin-independent conjecture, not the first bosonic instability, the first continuous-background approximation, or a sharp q-dependent threshold.
