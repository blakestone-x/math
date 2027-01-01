# Certified convergence of two-sided conductivity hierarchies for the Gaspard–Gilbert hard-disk and hard-sphere stochastic kernels

Blake Stone — January 1, 2027

## Abstract

We prove convergence of explicit finite-dimensional upper and lower variational bounds for the conductivity of both original Gaspard–Gilbert stochastic energy-exchange kernels associated with confined hard disks and hard spheres. These are non-heat-bath kernels and have unbounded angular densities, so the earlier uniform redistribution proof is not directly applicable. We use a general result for reversible conditional Beta exchange kernels whose angular density has a positive lower bound and bounded row integrals. A local correction of a polynomial pair gradient imposes its exact polynomial divergence using only one conditional integral and division by the original rate density. Our all-dimensional Gamma–Beta polynomial-divergence theorem supplies the required density. For the two original kernels, the upper and lower bounds give a terminating algorithm for any prescribed additive accuracy in the exact variational conductivity. This makes no claim about derivation of stochastic limits from microscopic deterministic billiards, wall-clock complexity, or a new numerical value of the conductivity.

## 1. Conditional exchange model and theorem

We use the setting of [2]. Fix \(k>0\), \(d\geq1\), and \(\mu=\operatorname{Gamma}(k,1)^{\mathbb Z^d}\). For direction \(i\), write \(E_i=x_0+x_{e_i}\), \(s=x_0/E_i\), and \(s'\) for the updated proportion \(x'_0/E_i\). The common conditional law of the old proportion is \(\nu_k=\operatorname{Beta}(k,k)\). Outside the pair, coordinates are unchanged. The reference old/new pair law is \(\mu(dx)\nu_k(ds')\), symmetric under old/new interchange. The actual rate density relative to that law is
\[
  \phi_i(E_i) q_i(E_i,s,s'),\qquad
  c_i E^{\alpha_i}\leq\phi_i(E)\leq C_i E^{\alpha_i},
  \quad 0\leq\alpha_i<2k,\quad 0<c_i\leq C_i<\infty.
  \tag{1}
\]
Assume the measurable angular density \(q_i\) is symmetric in \(s,s'\) and obeys
\[
 q_i(E,s,s')\geq a_i>0\quad\text{a.e.},\qquad
 \underset{E,s}{\operatorname{ess\,sup}}\int q_i(E,s,s')\,\nu_k(ds')\leq A_i<\infty .
 \tag{2}
\]
The essential supremum is with respect to the product of the Gamma\((2k,1)\) and Beta\((k,k)\) laws. In particular these assumptions do not require a uniform upper bound on \(q_i(E,s,s')\). Values on null sets can be set arbitrarily positive and finite. Let \(\mathcal C_i^q\) be \(L^2\) for this actual weighted pair law, and \(\mathcal C^q\) its finite direct sum. Define \(D_iF=F(x')-F(x)\), \(R_i\) the conditional expectation keeping the pair total and outside coordinates fixed, and \(\mathscr D_i f=\sum_z D_i\tau_z f\) as before. The closure \(\mathcal G_q\) is the closure of these vectors for local \(f\in L^2(\mu)\) with finite total norm. For \(v\in\mathbb R^d\), \(J_i=v_i(x_0-x'_0)\), and
\[
 K_q(v)=\tfrac12\inf_{a\in\mathcal G_q}\|J+a\|_q^2 .
 \tag{3}
\]
Let \(\mathcal P_n\) consist of degree-at-most-\(n\) polynomials on sites in \([-n,n]^d\cap\mathbb Z^d\), and \(\mathcal H_n\) consist of tuples \(h_i\in\mathcal P_n\) with \(R_i h_i=0\) and
\[
 \sum_i h_i=\sum_{\ell=1}^d(\chi_\ell-\tau_{e_\ell}\chi_\ell),
 \qquad \chi_\ell\in\mathcal P_n.
 \tag{4}
\]
These are finite-dimensional polynomial trial spaces (for \(\mathcal H_n\), take the linear image of the space of tuples including the witnesses \(\chi_\ell\)).

For a local pair function \(p\), define the positive conditional operator
\[
 (T_i p)(x)=\int q_i(E_i,s,s')\,[p(x)-p(x')]\,\nu_k(ds') .
 \tag{5}
\]
For \(p_i\in\mathcal P_n\) independently in each direction and \(h\in\mathcal H_n\), put
\[
 r_i=-\phi_i(E_i)T_i p_i-h_i,\qquad
 b_i(p,h)=D_i p_i+\frac{D_i r_i}{\phi_i(E_i)q_i(E_i,s,s')}.
 \tag{6}
\]
The fields \(r_i\) are local but need not be polynomial; they are specified entirely by one conditional integral in (5) and the polynomial coefficients. Define
\[
 \begin{aligned}
 U_n^q(v)&=\tfrac12\inf_{f\in\mathcal P_n}\|J+\mathscr Df\|_q^2,\\
 L_n^q(v)&=\tfrac12\sup_{p_i\in\mathcal P_n,\ h\in\mathcal H_n}
 \{2\langle J,b(p,h)\rangle_q-\|b(p,h)\|_q^2\}.
 \end{aligned} \tag{7}
\]

**Theorem 1.** Under (1)–(2), both extrema in (7) are attained, and
\[
 0\leq L_n^q(v)\uparrow K_q(v),\qquad U_n^q(v)\downarrow K_q(v)
 \tag{8}
\]
for all \(v\), uniformly on compact sets of \(v\). Each trial flow in (6) is exactly admissible, and for individual upper/lower trials the difference of their objective values is exactly \(\|J+\mathscr D f-b(p,h)\|_q^2/2\).

**Theorem 2.** The assumptions hold for the original two-dimensional hard-disk and three-dimensional hard-sphere Gaspard–Gilbert stochastic kernels, respectively at \(k=1\) and \(k=3/2\), with \(\phi_i(E)=E^{1/2}\), in the conventional normalization with collision-frequency constant fixed as in [3], Eq. (1.2) and (1.3). For either model on every fixed finite-dimensional nearest-neighbor Euclidean lattice and every rational driving vector \(v\), \(K_q(v)\) at unit temperature is a computable real: a finite terminating algorithm, given a positive rational tolerance, returns certified rational upper and lower endpoints within that tolerance. At any computable positive temperature the usual rate scaling gives the corresponding computable variational conductivity after the specified temperature normalization. No quantitative convergence rate in \(n\) is asserted.

## 2. Conditional operator and corrected flow

We will repeatedly use a conditional inequality proved directly here. On a fixed pair total and outside configuration, use the probability \(\nu=\nu_k\) on the old proportion and let
\[
 {\cal E}_q(g)=\int \nu(ds)\nu(ds')q(s,s')|g(s')-g(s)|^2 .
\]
Writing \(R g=\int g\,d\nu\), symmetry and (2) give
\[
  2a_i\|g-Rg\|_{L^2(\nu)}^2
  \leq{\cal E}_q(g)\leq4A_i\|g-Rg\|_{L^2(\nu)}^2 .
  \tag{9}
\]
The lower bound uses independent old/new proportions. The upper uses \(|u-w|^2\leq2(|u|^2+|w|^2)\) and both row and column bounds, after centering. For a centered \(g\), \(T_i\) is bounded in conditional \(L^2(\nu)\) by \(2A_i\): its multiplication part is at most \(A_i\), and the integral part has norm at most \(A_i\) by weighted Cauchy–Schwarz followed by the row and column bounds. It is self-adjoint and centered. These properties integrate in the weight \(\phi_i(E_i)\) because it is fixed on the conditional pair. The formula for \(T_i\) thus makes sense on the centered weighted space. On polynomials it is the actual absolutely convergent conditional integral for almost all data.

As a consequence of (9), the pair gradients of centered functions in \(L^2(\phi_i d\mu)\) form a closed subspace of \(\mathcal C_i^q\). They include all components of \(\mathcal G_q\): for a finite sum \(F_i\) of translates of an admissible local \(f\), the centered \(g_i=(I-R_i)F_i\) is in \(L^2(\phi_i d\mu)\) by the lower bound in (9) applied conditionally, and \(D_iF_i=D_i g_i\). The current \(J_i\) is one such gradient, since \(J_i=D_i(-v_i x_0)\); it has finite norm by the upper bound in (9) and (1). Therefore the projected optimal flow \(b^*=\operatorname{Proj}_{\mathcal G_q^\perp}J\) has components \(D_i g_i\) with \(R_i g_i=0\), \(g_i\in L^2(\phi_i d\mu)\).

For an antisymmetric pair field \(b_i(x,x')=-b_i(x',x)\) of finite norm, define its conditional rate divergence
\[
 (\operatorname{div}_i b_i)(x)
 =\phi_i(E_i)\int q_i(E_i,s,s')b_i(x,x')\,\nu_k(ds').
 \tag{10}
\]
This function is in \(L^2(\phi_i^{-1}d\mu)\), because conditional Cauchy–Schwarz followed by the row bound gives
\[
 \|\operatorname{div}_i b_i\|_{L^2(\phi_i^{-1}d\mu)}
 \leq \sqrt{A_i}\|b_i\|_{\mathcal C_i^q}.
 \tag{11}
\]
It is centered under \(R_i\) by interchange symmetry. By (5),
\(\operatorname{div}_i(D_i g_i)=-\phi_i T_i g_i\).
For pair-gradient tests, interchange gives
\[
 \langle b_i,D_iF\rangle_q=-2\int (\operatorname{div}_i b_i)F\,d\mu
 \tag{12}
\]
whenever the integral terms are absolutely integrable. In particular it applies to local polynomial \(F\) because \(\int\phi_i F^2<\infty\). The same identity applies to a general finite local sum \(F_i\) with \(D_iF_i\) admissible by first replacing it with its centered version \(g_i\in L^2(\phi_i d\mu)\); both sides then converge absolutely by Cauchy–Schwarz. If the divergence is a local polynomial and the original \(F_i\in L^2(\mu)\), the right-hand side can be written with the original \(F_i\), since ordinary conditional expectation and Cauchy–Schwarz give \(\int h_i R_iF_i=0\).

Put \(h_i^*=\operatorname{div}_i b_i^*=-\phi_i T_i g_i\). By (11) it is centered and in \(L^2(\phi_i^{-1}d\mu)\). Orthogonality of \(b^*\) to the gradients of polynomial local functions and (12) yield
\[
    \sum_i\sum_z\int h_i^*\,\tau_z f\,d\mu=0
    \quad\text{for every local polynomial }f.
    \tag{13}
\]
The sums are finite by pair centering and testing only shifts touching the pair. Absolute integrability of each polynomial pairing follows from (1) and the weighted norm.

We use precisely the polynomial-divergence density theorem of [2], Sections 3–6: for Gamma\((k,1)\) product measure on \(\mathbb Z^d\), every vector of functions satisfying weighted centering and (13), with weights comparable to \(E_i^{-\alpha_i}\), \(0\leq\alpha_i<2k\), has a sequence of local polynomial vectors \(h^{(n)}\) converging in \(\sum_i L^2(\phi_i^{-1}d\mu)\) with exact centering and joint spatial-divergence identity (4). That theorem is exclusively a statement about the equilibrium conditional expectation and translation constraints; it does not depend on the actual angular exchange kernel. Its proof identifies each degree with a bounded coefficient-weight rescaling of a finite-support circulation approximation on the graph of occupation patterns. It applies to \(h^*\) exactly as in (13).

Independent local polynomials \(p_i\) can approximate \(g_i\) in weighted \(L^2(\phi_i d\mu)\). To see this without assuming ordinary \(L^2\) for \(g_i\), first truncate values and approximate by bounded local functions in the finite weighted measure (conditional expectations on finite boxes converge in that weighted \(L^2\), or use density of simple cylinders). Then approximate bounded local functions in \(L^2((1+E_i^{\alpha_i})d\mu)\) by polynomials: use the strong continuity and exponential degree approximation for the product Laguerre semigroup with positive weights proved in [2, Section 3, Eq. (14),(17)]. This transfers by (1). Nothing requires \(p_i\) themselves to be centered; \(T_i\) and \(D_i\) ignore their conditional constant part, so centering is immaterial.

For any such \(p,h\), the function \(r_i=-\phi_i T_i p_i-h_i\) belongs to \(L^2(\phi_i^{-1}d\mu)\) and is centered. It follows that (6) has finite norm: its first term is finite by (9); its second term has
\[
 \left\|\frac{D_i r_i}{\phi_i q_i}\right\|_{\mathcal C_i^q}^2
 =\iint\frac{|D_i r_i|^2}{\phi_i q_i}\,d\mu\,d\nu_k
 \leq\frac{2}{a_i}\int |r_i|^2\phi_i^{-1}\,d\mu.
 \tag{14}
\]
Both terms are antisymmetric. Crucially the divergence of (6) is exact:
\[
 \operatorname{div}_i b_i
 =-\phi_i T_i p_i+\int D_i r_i\,d\nu_k
 =-\phi_i T_i p_i-r_i=h_i .
 \tag{15}
\]
For any admissible local \(f\), (12) after centering and then restoring its original finite sum of translates gives
\(\langle b,\mathscr D f\rangle_q=-2\sum_{i,z}\int h_i\,\tau_z f\,d\mu\).
Equation (4) makes this zero by translation invariance and telescoping exactly as in [2, §2]. Thus \(b\in\mathcal G_q^\perp\).

Choose simultaneously \(h\to h^*\) and \(p_i\to g_i\) in the respective weighted norms. The bound for \(T_i\) gives
\[
 \|r_i\|_{L^2(\phi_i^{-1}d\mu)}
 \leq 2A_i\|p_i-g_i\|_{L^2(\phi_i d\mu)}
       +\|h_i-h_i^*\|_{L^2(\phi_i^{-1}d\mu)}\to0.
\]
The first term of (6) converges to \(b_i^*\) by (9), the second goes to zero by (14). Every finite collection of these local trials belongs to the increasing trial spaces for sufficiently large \(n\).

This proves the lower limit by the identity
\[
 2\langle J,b\rangle_q-\|b\|_q^2
 =\|b^*\|_q^2-\|b-b^*\|_q^2,\quad b\in\mathcal G_q^\perp .
\]
For the upper limit, the domain of finite \(\mathscr D f\) is precisely the same as that for the heat-bath reference weighted by \(\phi_i\), by (9) conditionally. Their form norms are equivalent on pair-gradient vectors, again by (9). The polynomial upper-core proof in [2, Section 7] therefore carries over verbatim. Finite dimensionality of the linear trial images in \(\mathcal C^q\) gives attainment and shows both objectives are quadratic forms in \(v\). Polarization gives compact-uniform convergence. The upper-minus-lower trial gap follows by expanding the norm and using \(\langle\mathscr D f,b\rangle_q=0\). Theorem 1 follows.

## 3. Application to the actual Gaspard–Gilbert stochastic kernels

The original source [4] for hard disks is arXiv:0809.3967, and [5] for hard spheres arXiv:0905.1051, notably printed Eq. (59), with equilibrium marginal printed Eq. (19). We use the explicit normalized forms in Sasada [3], pp.2–3 Eqs. (1.2), (1.3), (1.5), and p.8 Eqs. (4.7), (4.9). This is important: the older kernel papers' static-equals-dynamic conductivity claim is *not* used. Sasada [3], Theorem 1 and Appendix A, shows the actual conductivity variational formula (A.1) and proves that it is strictly below the static value for these original non-gradient kernels. The current theorem concerns rigorous approximation of that variational conductivity; it is not a first non-gradient proof.

We write \(s=\epsilon_a/E\), \(t=(\epsilon_a-\eta)/E\), with \(E=\epsilon_a+\epsilon_b\). The jump density \(W\,d\eta\) becomes \(E^{1/2}w(s,t)\,dt\), using the degree \(-1/2\) homogeneity of the kernels and the absolute Jacobian \(E\). The normalized \(q(s,t)\) relative to \(\nu_k(dt)\) is \(w(s,t)/\nu_k'(t)\). The source's equilibrium shape is \(k=1\) for disks and \(k=3/2\) for spheres; this shape parameter is independent of the dimension of the lattice of cells.

### 3.1 Hard disks (shape 1)

Here \(\nu_1(dt)=dt\). Define \(K_{\rm ell}(m)=\int_0^{\pi/2}(1-m^2\sin^2\theta)^{-1/2}\,d\theta\) for \(0\leq m<1\), the complete elliptic integral using the modulus \(m\). From [3, Eq. (4.7)], up to the positive normalized constant \(C_{\rm D}=\sqrt2/\pi^{3/2}\) in Eq. (1.2),
\[
 q_{\rm D}(s,t)=C_{\rm D} A^{-1/2}K_{\rm ell}(\sqrt{B/A}),\quad
 A=\max\{\min(s,t),\min(1-s,1-t)\},\quad
 B=\min\{s,1-s,t,1-t\}.
 \tag{16}
\]
We may disregard the logarithmic singular set \(A=B\), which has two-dimensional measure zero. Formula (16) is symmetric in \(s,t\), also invariant under simultaneous reflection. Since \(A\leq1\) and \(K_{\rm ell}\geq\pi/2\), it gives \(q_{\rm D}\geq C_{\rm D}\pi/2\).

To check the row bound, by reflection take \(s=a\leq1/2\), \(b=1-a\). Equation (1.2) of [3] (or (16)) has three branches, as \(t\) increases:
\[
 \frac{q_{\rm D}(a,t)}{C_{\rm D}}
 =
 \begin{cases}
 b^{-1/2}K_{\rm ell}(\sqrt{t/b}), &0<t<a,\\
 (1-t)^{-1/2}K_{\rm ell}(\sqrt{a/(1-t)}), &a<t<b,\\
 a^{-1/2}K_{\rm ell}(\sqrt{(1-t)/a}), & b<t<1.
 \end{cases}
 \tag{17}
\]
For the first and last branches, by substitution their integrals are at most
\(\sqrt b\,I\) and \(\sqrt a\,I\), where
\[
 I=\int_0^1 K_{\rm ell}(\sqrt r)\,dr
 =\int_0^{\pi/2}\frac{2\,d\theta}{1+\cos\theta}\leq\pi .
 \tag{18}
\]
This follows from Tonelli and integration in \(r\), including the removable endpoint. For the middle branch set \(y=1-t\in[a,b]\) and split it at \(2a\) when that lies in the interval. On \(a<y\leq2a\), put \(u=y/a\), then \(r=1/u\); the integral is at most
\(\sqrt a\int_{1/2}^1 r^{-3/2}K_{\rm ell}(\sqrt r)dr\leq 2^{3/2}I\).
On \(y>2a\), \(K_{\rm ell}(\sqrt{a/y})\leq K_{\rm ell}(1/\sqrt2)\leq \pi/\sqrt2\) directly by its defining integral, and \(\int_0^1 y^{-1/2}dy=2\). Thus the full row integral is bounded independently of \(a\in(0,1/2]\). This proves (2) with no false pointwise upper bound on the singular kernel.

### 3.2 Hard spheres (shape 3/2)

Here \(\nu_{3/2}'(t)=8\sqrt{t(1-t)}/\pi\). From [3, Eq. (1.3),(4.9)] with its positive constant \(C_{\rm S}=\sqrt{\pi/8}\), equivalently [5, Eq. (59)], the normalized angular density is
\[
 q_{\rm S}(s,t)=
 \frac{\pi C_{\rm S}}8\,
 \frac{\sqrt{\min(s,1-s,t,1-t)}}{\sqrt{s(1-s)t(1-t)}} .
 \tag{19}
\]
Writing \(u(s)=\min(s,1-s)\), \(v(s)=\max(s,1-s)\), this simplifies to
\[
 q_{\rm S}(s,t)=\frac{\pi C_{\rm S}}8
  \{v(s)v(t)\max(u(s),u(t))\}^{-1/2} .
 \tag{20}
\]
The rewrite is exact because the smaller of the two factors \(u(s),u(t)\) cancels. Symmetry is explicit. The density is bounded below by \(\pi C_{\rm S}/8\) since the product in braces is at most one. Also \(v(s),v(t)\geq1/2\) and \(\max(u(s),u(t))\geq u(t)\), hence
\[
 q_{\rm S}(s,t)\leq (\pi C_{\rm S}/4)\,u(t)^{-1/2}.
\]
The latter is integrable against \(\nu_{3/2}\) with a fixed bound (the beta density contains \(\sqrt{u(t)v(t)}\)). This proves the row bound. A positive multiplicative change of time convention in either source merely changes the constants in (2).

Both kernels are now within Theorem 1, with \(\phi(E)=\sqrt E\). In particular all pairwise angular singularities present in the original stochastic models are permitted. The conclusion is not a derivation of their stochastic or hydrodynamic descriptions from deterministic mechanical models.

## 4. Effective evaluation and a terminating bracketing algorithm

We give a detailed computability argument for the *normalized* physical kernels in Section 3, not for arbitrary measurable rates in Theorem 1. It does not rely on proving invertibility of finite Gram matrices. The constants in (16),(19) are computable reals.

Take rational coefficients for polynomials in site energies, including the divergence witnesses in (4). Conditions \(R_i h_i=0\) and (4) are finite linear polynomial identities with rational coefficients when \(k=1\) or \(k=3/2\): each conditional monomial is
\[
 R_i(x_0^p x_{e_i}^q)
 = E_i^{p+q}\frac{(k)_p(k)_q}{(2k)_{p+q}},
\]
which is rational-coefficient, and equality of polynomials means equality of their finite coefficient vectors on the union of variable supports. A rational homogeneous linear system has a basis over \(\mathbb Q\) whose real span is the entire real kernel. Rational solutions including witnesses are consequently dense in each finite-dimensional real trial space. Projections onto the \(h\) coordinates preserve this density, and \(p,f\) can have arbitrary rational coefficients. The continuity of the finite-dimensional trial maps, even if they have null directions, follows from finite norm of their basis images. Thus rational admissible trials suffice to approximate the extremal values in (8).

For completeness, their objective integrals are computable uniformly from the rational trial data. There are finitely many outside site energies; their appearing powers can be integrated using the independent Gamma moments. More explicitly, on the pair express each polynomial as a finite sum of a monomial in the outside variables times a power of \(E\) times a polynomial in \(s\). The updated terms replace \(s\) by \(t\). In (5) the kernel depends only on \(s,t\); the same expansion leaves
\[
 T_i p_i=\sum M(x_{\rm out}) E^j F(s),\qquad
 F(s)=\int q(s,t)[P(s)-P(t)]\,\nu_k(dt)
 \tag{21}
\]
with \(P\) polynomial. Thus \(r_i\) is a finite sum of the same products with powers \(E^{j+1/2}\) from the first term and integer powers from \(h_i\). The bond objectives expand into finitely many separated products. Their radial moments are Gamma moments of real half-integer powers, possibly with \(-1/2\) from the factor \(\phi^{-1}\) after expanding the square, but never more negative than \(-1/2\). They are finite and computable for shape \(2k=2\) or \(3\); the outside moments are ordinary nonnegative integer Gamma moments. Concretely the angular factors needed are integrals with one factor \(q\) (from the gradient-square term), with no angular weight (cross terms), or with \(1/q\) (from the correction-square term). Factors multiplying these weights are bounded polynomials in \(s,t\) and the finitely many functions \(F(s),F(t)\) in (21). Each \(F\) has a known uniform bound \(2 A_i \sup_{[0,1]}|P|\); for a polynomial of rational coefficients the latter supremum can be bounded by the sum of coefficient absolute values. The cross term with \(J\) has the same types of factors. This proves absolute finiteness.

Here are constructive procedures for the angular integrals, including the inner functions in (21). We can truncate the old and new proportions to \([\delta,1-\delta]\), for positive rational \(\delta<1/4\), since both marginals of the positive measure \(q(s,t)\nu(ds)\nu(dt)\) are bounded by \(A_i\nu\). The removed measure is at most \(2 A_i\nu([0,\delta)\cup(1-\delta,1])\), with an effective bound tending to zero for both beta shapes. For the unweighted angular integral and \(1/q\)-weighted one the same assertion follows with constants \(1\) and \(1/a_i\). Uniformly bounded factors therefore give an effective bound on the truncated contribution, even when they include the functions \(F\).

For the hard spheres, on any compact interior rectangle the formula (20) is a continuous computable function bounded above and below with an effective modulus. The minimum and maximum functions are Lipschitz, all square-root reciprocals have positive bounded denominators there. To compute \(F(s)\) uniformly for \(s\in[\delta,1-\delta]\), use the bound \(q_{\rm S}(s,t)\leq C u(t)^{-1/2}\); the integral over \(t\) near 0 or 1 against the beta density is bounded by a known constant times the truncated length. Then the compact rectangle admits effective uniform Riemann sums. Equivalently this proves that \(F\) has a computable modulus on the old compact interval. All the outer factors, including \(1/q\), can then be integrated on the compact rectangle, with the previous marginal bound controlling its complement.

For the disks we detail the only extra issue, the elliptic-integral singularity. On \(s\in[\delta,1-\delta]\), (16) satisfies \(A\geq\delta\) for all \(0<t<1\). Indeed at least one of the two minima in \(A\) is the minimum of two quantities both at least \(\delta\), as either \(t\geq\delta\) or \(1-t\geq\delta\). Furthermore the following inequality is sufficient:
\[
    A-B\geq \min\{|s-t|,|s+t-1|\}
    \qquad(0<s,t<1).
    \tag{23}
\]
For \(s=a\leq1/2\), on \(t<a\) we have \(A=1-a\), \(B=t\), so \(A-B=1-a-t\geq a-t\) (strict except \(a=1/2\)); on \(a<t<1-a\), \(A=1-t\), \(B=a\), hence \(A-B=1-a-t\); on \(t>1-a\), \(A=a\), \(B=1-t\), hence \(A-B=t-(1-a)\). These directly prove (23); the case \(s>1/2\) follows by reflecting both. We do not need equality in (23). In particular the singular set is contained in the two lines \(t=s\) and \(t=1-s\).

For \(0\leq r<1\),
\(K_{\rm ell}(\sqrt r)\leq(\pi/2)(1-r)^{-1/2}\), directly from the integral. In (16) this gives, for all proportions away from the singular set,
\[
 q_{\rm D}(s,t)\leq C\big(\min\{|s-t|,|s+t-1|\}\big)^{-1/2}
 \leq C (|s-t|^{-1/2}+|s+t-1|^{-1/2}).
 \tag{24}
\]
For any interval of length \(h\), integration of either inverse-square-root distance is bounded by \(4\sqrt h\) uniformly in its center. Thus the contribution to the inner integral from two strips of width \(2\eta\) around the lines, or from the endpoint intervals of length \(\eta\) in \(t\), is at most a computable constant times \(\sqrt\eta\), uniformly over the old compact interval. Outside these sets, \(A\) and \(A-B\) are bounded below by computable positive quantities. The elliptic integral defining (16) is then itself computable by uniform quadrature, with a computable modulus on this compact set, because its integrand and derivatives are bounded by explicit powers of the positive denominator. The kernel uses minima and maxima, so no continuity problem occurs at branch boundaries away from the singular lines. For uniform evaluation of \(F(s)\), one may replace the removed \(t\)-regions by continuous piecewise-linear cutoff factors vanishing for distances at most \(\eta\) from each line or endpoint and equal to one beyond \(2\eta\). This avoids moving integration discontinuities; the discarded contribution is still uniformly \(O(\sqrt\eta)\). The resulting continuous compact-integrand quadrature is uniform in \(s\), with explicit modulus from the construction, and the uniform error proves computability and an effective modulus for \(F\) on the compact old interval. The same continuous cutoffs can be applied to the outer pair integrals; (24), or the previous row bound for endpoint truncation, gives the prescribed error. Since \(1/q\) is bounded by \(1/a_i\), all these removals also control the reciprocal-weight terms. On the remaining compact set it is continuous computable with a known lower denominator. This completes the effective integral proof for disks.

For rational \(v\), enumerate increasing finite lists of all rational local polynomials \(f,p\) and all rational tuples \(h,\chi\) satisfying (4), including the centering identities, using finite exact rational arithmetic. Include all supports and degrees eventually; a dovetailed enumeration of rational coefficient numerators/denominators suffices. For each pair of upper/lower trials, evaluate their objective values with certified rational error enclosures tending to zero, as just proved. Keep the least certified upper endpoint and greatest certified lower endpoint, starting with lower zero and a certified finite upper endpoint from \(f=0\). All such intervals contain \(K_q(v)\) by exact admissibility. Equation (8), density of rational trials and arbitrarily accurate integral enclosures ensure that the interval length eventually falls below any prescribed positive rational tolerance. Therefore the algorithm halts with a certified bracket. The proof gives no bound on its running time; finite-dimensional optimization and numerical quadrature will normally be preferable to this enumeration. Temperature rescaling changes \(x=T y\), the rate by \(\sqrt T\) and a gradient/current energy by \(T\); choosing correspondingly rescaled corrector functions gives scaling \(T^{5/2}\) for the unnormalized quadratic expression (3), or \(\sqrt T\) after the conventional division by \(T^2\) for thermal conductivity. Computable positive \(T\) preserves computability. This completes Theorem 2.

## 5. Scope and antecedents

The complementary variational principle itself is due to Gaspard–Gilbert [1], with earlier variational and homogenization antecedents discussed there. Their numerical hierarchy in the uniform redistribution case is handled by our companion [6]. The needed all-dimensional polynomial divergence density for arbitrary Gamma shapes and rate powers is proved in [2]. The exact correction (6), the relaxed conditions (2) admitting unbounded angular kernels, and application to both original hard-particle stochastic kernels are the distinct content here. Gaspard–Gilbert [7] obtained systematic upper bounds and numerical extrapolation of the hard-sphere dynamic contribution (approximately −0.000373 in their dimensionless normalization), with kinetic Monte Carlo corroboration. Our lower hierarchy is a rigorous converging counterpart, not a claim to that numerical prediction. In particular we give a constructive finite bracket scheme rather than merely strict positivity or a comparison with static conductivity. We use the actual variational formula and the known failure of the static equality from Sasada [3]; we do not reclaim either. Grigo–Khanin–Szász and later Sasada and Carlen et al. studied spectral gaps for stochastic energy exchange, which are different from convergence of this dual finite local-flow hierarchy. Nothing here depends on establishing those many-site spectral gap bounds, proving the rare-collision mechanical limit, or generating a numerical conductivity estimate.

## References

[1] P. Gaspard and T. Gilbert, *Complementary variational principles for the thermal conductivity of stochastic energy exchange processes*, arXiv:2612.22591v1. https://arxiv.org/abs/2612.22591 .

[2] B. Stone, *Exact dual polynomial conductivity hierarchies for anisotropic Gamma–Beta redistribution on every Euclidean lattice*, January 1, 2027. Immutable companion theorem, specifically Sections 3–7: https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101/GammaBeta-AllDimensions-ExactDualPolynomialConductivityHierarchy/paper.md .

[3] M. Sasada, *Thermal conductivity for stochastic energy exchange models*, arXiv:1611.08866v1. https://arxiv.org/pdf/1611.08866 . Eqs. (1.2),(1.3),(1.5),(4.7),(4.9),(A.1), Theorem 1.

[4] P. Gaspard and T. Gilbert, *On the derivation of Fourier's law in stochastic energy exchange systems*, J. Stat. Mech. (2008) P11021, DOI 10.1088/1742-5468/2008/11/P11021, arXiv:0809.3967. https://arxiv.org/abs/0809.3967 .

[5] P. Gaspard and T. Gilbert, *Heat transport in stochastic energy exchange models of locally confined hard spheres*, J. Stat. Mech. (2009) P08020, DOI 10.1088/1742-5468/2009/08/P08020, arXiv:0905.1051. https://arxiv.org/pdf/0905.1051 . Eq. (59) and canonical marginal Eq. (19).

[6] B. Stone, *Exact convergence of the Thomson lower hierarchy for uniform energy redistribution*, January 1, 2027. https://github.com/blakestone-x/math/tree/990ab8e991937472a42c8ec7bb6d31bc89eae97e/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101 .

[7] P. Gaspard and T. Gilbert, *Dynamical contribution to the heat conductivity in stochastic energy exchanges of locally confined gases*, arXiv:1611.05809v3. https://arxiv.org/abs/1611.05809 . Sections 3–4: upper variational bounds and numerical extrapolation.
