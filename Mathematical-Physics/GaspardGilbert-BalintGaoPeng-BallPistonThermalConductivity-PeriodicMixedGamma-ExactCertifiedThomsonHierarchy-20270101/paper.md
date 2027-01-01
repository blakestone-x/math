# Exact certified conductivity hierarchies for the stochastic ball–piston chain

## General periodic mixed-Gamma energy exchange with reversible angular kernels, including forbidden transfers

Blake Stone — January 1, 2027

## Abstract

Gaspard and Gilbert's complementary variational principle for stochastic energy exchange (2026) explicitly asks for the extension of their conductivity lower-bound construction to mechanically motivated kernels, including the alternating ball–piston chain. We prove convergence of finite upper and exact divergence-certified lower hierarchies for a broad periodic mixed-Gamma family, requiring only a uniform conditional pair spectral gap and bounded conditional exit rates. In particular the conditional redistribution law need not be independent of the incoming state, and the rate kernel may vanish on a substantial part of the possible transfers. The method combines Laguerre smoothing with finite circulation approximation on a periodic relative-particle graph and local angular Poisson inversion. A finite Neumann series with an explicit spectral remainder preserves rigorous lower certificates without solving the local inverse exactly. Applying this to the actual ball–piston kernel gives certified upper and lower sequences converging to the precise variational constant in the stationary Fourier law of Peng–Deng–Zou (2026). We also recover strict positivity and a strict dynamic correction and give an effective stopping rule for any specified accuracy. Prior quantitative spectral gaps, hydrodynamic limits, stationary Fourier laws and earlier individual ball–piston lower bounds are credited; this is a convergent certificate theorem, not their rederivation.

## 1. Exact source and normalization

Gaspard–Gilbert [1] give upper and complementary Thomson-type lower conductivity variational principles. In the actual arXiv:2612.22591v1, §5.4 p.14, they distinguish guaranteed upper approximation and the problem of density of the lower trial flows. Section 9 pp.27–28 explicitly discusses the different mechanical kernels and Gao's [2] admissible ball–piston flows, identifying extension of the lower-bound construction to such kernels as a next step. Their original model has a total-dependent rate, whereas ball–piston rates depend on both incoming and outgoing piston energy and forbid certain transfers. Peng–Deng–Zou [6], actual Appendix B Lemma 7 pp.27–29, already prove a related alternating-chain *closed-form* decomposition using (B.1), Gaussian OU smoothing, mixed Laguerre identities and a periodic occupation quotient cutoff. We instead prove density of joint divergence-free local polynomial certificates and a computable inverse-error hierarchy on general periodic shapes and kernels. Our earlier companions [3,4] establish exact dual polynomial completeness for homogeneous Gamma/Beta independent redistribution and for certain angular kernels with norm comparison. Here the mixed equilibrium shapes, periodic rather than one-site translation group, and lack of pointwise kernel comparability require further arguments.

The ball–piston kernel [5, Eq. (30)] has ball energy \(b\), piston energy \(p\), total \(S=b+p\), and postcollision piston energy \(y\) in \(0<y<b\). We use the normalization of Peng–Deng–Zou [6], actual arXiv:2612.23908v2 Eq. (1.1):
\[
 (b,p)\longmapsto(S-y,y),\quad
 y=bu,\quad
 Q(b,p;du)=\pi\max(\sqrt p,\sqrt{bu})\,\nu(du),\quad
 \nu(du)=\frac{du}{\pi\sqrt{u(1-u)}} .
\tag{1}
\]
It differs from the geometrical factor in [5] only by an overall fixed time scale. The equilibrium measures at unit temperature are independent Gamma\((1,1)\) for each ball and Gamma\((1/2,1)\) for each piston. On the alternating chain there are two representative oriented rightward bonds per two-site cell; their transported energies \(d_e\) are \(y-p\) for the ball-left bond, \(p-y\) for the piston-left bond. With \(\mathscr D_e f=\sum_{z\in\mathbb Z}D_e\tau_{2z} f\), [6], actual (1.3), defines the exact coefficient in its stationary Fourier law by
\[
 K_{\rm BP}=\frac14\inf_{f\ {\rm bounded\ local}}
     \sum_{e=1,2}\mathbb E_{\gamma_1}\int Q_e(d_e-\mathscr D_e f)^2 .
\tag{2}
\]
The arbitrary sign of the corrector is immaterial. Our result will compute precisely this normalization. Theorem 1 of [6] states a stationary current limit with this coefficient and the affine \(T^{3/2}\) temperature profile; we use the definition (2) and do not claim that stationary law as new.

Gao [2], actual aiXiv:2610.01405 main Theorems 2.1–2.2, 10.1 and Appendix B, proves nonlinear stochastic hydrodynamics under additional hypotheses, gives explicit lower and upper conductivity certificates, and identifies its finite-volume variational approximation via a continuous-energy closed-form decomposition. The paper's Appendix B p.27 gives two explicit dual flows and certified numerical bounds (with its half-cell and rate convention). These are substantial antecedents. We establish a different exact statement: a nested family of finite **local polynomial divergence certificates** whose optimized lower values converge to the full variational coefficient, with explicit finite inverse-error correction, for a broad periodic family. No first gap, positivity, hydrodynamic or mechanical Fourier law claim is made.

## 2. Periodic mixed-shape models and main theorem

Let \(\Lambda=\mathbb Z^D\times T\), where \(D\ge1\) and \(T\) is a finite nonempty set of site types. Write a site as \((z,t)\). Fix a connected undirected translation-periodic graph on \(\Lambda\), with a finite list \(\mathcal E\) of bond orbit representatives; orient each representative \(e\) from \(u_e\) to \(v_e\), and use its translates for all graph bonds. Endpoints of a bond are distinct, and local degrees are bounded. Translation \(\tau_z\) shifts the cell coordinate, preserving all types. Site \(t\) has shape \(k_t>0\), and the equilibrium is the product measure
\[
 \mu=\bigotimes_{(z,t)\in\Lambda}\Gamma(k_t,1).
\]
For each representative bond, let \(S_e=x_{u_e}+x_{v_e}\). On that pair write \(r=x_{v_e}/S_e\), so conditionally on the total and all outside energies its equilibrium law is
\(\pi_e=\operatorname{Beta}(k_{t(v_e)},k_{t(u_e)})\). Let \(R_e\) denote this conditional expectation. Given a jump, the new right proportion is \(r'\), the total and outside energies are unchanged. Assume its rate kernel is
\[
 Q_e(x,dr')=S_e^{\alpha_e}q_e(r,dr'),\qquad
 0\le\alpha_e< k_{t(u_e)}+k_{t(v_e)} ,
\tag{3}
\]
where the angular kernel \(q_e\) is measurable and reversible with respect to \(\pi_e\). It may assign zero rates to allowed redistribution fractions or may contain atoms. Assume the row bound and angular gap
\[
 \sup_{r}\int q_e(r,dr')\le M_e<\infty,\qquad
 \langle g,A_e g\rangle_{\pi_e}\ge\lambda_e\|g\|_{\pi_e}^2
               \quad(\pi_e g=0),\qquad \lambda_e>0 ,
\tag{4}
\]
where the bounded self-adjoint nonnegative angular operator is
\[
 A_e g(r)=\int q_e(r,dr')\,[g(r)-g(r')].
\]
Essential row bounds suffice. We use the angular gap only on mean-zero functions.

Use the Hilbert space \(\mathcal C=\bigoplus_{e\in\mathcal E}L^2(\mu(dx)Q_e(x,dr'))\) of real jump fields with summed inner product. Let \(D_e f=f(x')-f(x)\). For local \(f\in L^2(\mu)\) set \(\mathscr D_e f=\sum_{z\in\mathbb Z^D}D_e\tau_z f\); the sum is finite since only translates touching the bond can contribute. Define \(\mathcal G\) as the closure of these gradients for all local \(f\in L^2(\mu)\) whose vector \(\mathscr D f\) has finite norm. For an arbitrary fixed real driving vector \((a_e)_{e\in\mathcal E}\) put
\[
 J_e=a_e(x_{u_e}-x'_{u_e})=-a_eD_e x_{u_e},\qquad
 K(a)=\tfrac12\inf_{g\in\mathcal G}\|J+g\|_{\mathcal C}^2 .
\tag{5}
\]
A different constant normalization can be applied at the end. In particular with unit rightward drives on the two oriented ball–piston bonds, \(K_{\rm BP}=K(a)/2\), once the identical bounded-local and admissible-local gradient closures are verified.

Let \(\mathcal P_n\) be real polynomials of total degree at most \(n\) on the sites in the cells \([-n,n]^D\). Let \(\mathcal H_n\) be the space of polynomial fields \(h_e\in\mathcal P_n\), one for each representative, satisfying the exact finite linear conditions
\[
 R_e h_e=0,\qquad
 \sum_e h_e=\sum_{\ell=1}^D(\chi_\ell-\tau_{e_\ell}\chi_\ell)
               \text{ for some }\chi_\ell\in\mathcal P_n .
\tag{6}
\]
Here \(e_\ell\) are the lattice unit vectors and the witnesses may produce a telescoping polynomial with support one cell beyond the displayed box; (6) is literal equality of local functions, not equality in mean. Enlarge the box as necessary when a bond representative lies outside it; the nested union covers every local finite tuple. For \(h\in\mathcal H_n\) define
\[
 b_e(h)=-S_e^{-\alpha_e}D_e(A_e^{-1}h_e),
\tag{7}
\]
where the inverse acts only in the conditional angular variable, at fixed total and outside coordinates. This is well-defined since \(h_e\) is centered. Define upper and lower values
\[
 U_n(a)=\tfrac12\inf_{f\in\mathcal P_n}
                          \|J+\mathscr D f\|^2,\qquad
 L_n(a)=\tfrac12\sup_{h\in\mathcal H_n}
                 \{2\langle J,b(h)\rangle-\|b(h)\|^2\}.
\tag{8}
\]

**Theorem 1 (periodic heterogeneous, possibly forbidden transfers).** Under (3)–(4),
\[
 0\le L_n(a)\uparrow K(a),\qquad U_n(a)\downarrow K(a).
\tag{9}
\]
Both extrema are attained at each finite level. The bounded-local and admissible-local gradient closures coincide. For every trial \(f,h\) in (8), \(b(h)\in\mathcal G^\perp\), and the exact upper-minus-lower gap is \(\|J+\mathscr D f-b(h)\|^2/2\). The convergence of the quadratic forms is uniform on compact sets of driving vectors. No independent-redistribution or pointwise positivity hypothesis for \(q_e\) is imposed.

**Theorem 2 (finite inverse certificates).** At each fixed polynomial level, the exact lower objective in (8) can be bounded below by a decreasing-error finite Neumann approximation that requires only iterated conditional kernel integration and the explicit constants \(M_e,\lambda_e\). Choosing iteration count \(N=n\) yields another increasing sequence of valid optimized lower bounds converging to \(K(a)\). If all finite trial integrals are computable with certified error and the polynomial constraint space has computable dense feasible trials, then enumeration of finite certificates gives a terminating algorithm to enclose \(K(a)\) to any prescribed positive tolerance (with no asserted complexity rate).

**Corollary 3 (the actual ball–piston coefficient).** The physical normalized kernel (1) satisfies (3)–(4) with shapes \(1,1/2\), exponent \(\alpha=1/2\), and explicit uniform conditional constants. The exact coefficient (2) admits computable certified monotone upper and lower hierarchies of the indicated kind with arbitrary accuracy. It satisfies
\[
                  0<K_{\rm BP}<\sqrt{2\pi},
\tag{10}
\]
where \(\sqrt{2\pi}\) is the exact static value in convention (1)–(2). A valid but deliberately crude explicit lower estimate is \(5\sqrt\pi/(4096)\); much sharper fixed bounds in Gao's convention are prior [2]. The inequality in (10) and the convergent hierarchy do not use a hydrodynamic or mechanical billiard limit.

## 3. Pair form equivalence, dual fields and exact polynomial divergence

Write \(\|g\|_{e,+}^2=\int S_e^{\alpha_e}|g|^2d\mu\) and \(\|h\|_{e,-}^2=\int S_e^{-\alpha_e}|h|^2d\mu\). Reversibility at a fixed total and outside configuration gives the exact conditional Dirichlet identity
\[
 \|D_e g\|_{\mathcal C_e}^2
          =2\int S_e^{\alpha_e} g A_e g\,d\mu .
\tag{11}
\]
Consequently for \(R_e g=0\)
\[
 2\lambda_e\|g\|_{e,+}^2
       \le\|D_e g\|_{\mathcal C_e}^2
       \le4 M_e\|g\|_{e,+}^2 .
\tag{12}
\]
The upper estimate follows either directly from the jump norm using \((g'-g)^2\le2g'^2+2g^2\) and reversibility, or from the bound \(\|A_e\|\le2M_e\). These inequalities also apply when the weighted norm is not yet known: conditional on totals and outside data an ordinary \(L^2\) function has finite pair norm almost surely, and integration then proves equivalence including an infinite value.

Thus the pair-gradient spaces \(D_e \ker R_e\) generated by centered \(L^2(S_e^{\alpha_e}d\mu)\) functions are closed. They contain the components of \(\mathcal G\) and \(J\) by centering before applying \(D_e\) and (12). Let \(b^*=\operatorname{Proj}_{\mathcal G^\perp}J\). It is in their summed closed subspace, since \(J\) and \(\mathcal G\) lie there. Write \(b_e^*=D_e g_e\), \(R_e g_e=0\), and put
\[
 h_e^*=-S_e^{\alpha_e}A_e g_e.
\]
Boundedness of \(A_e\) and (12) give \(R_e h_e^*=0\), \(\|h_e^*\|_{e,-}<\infty\). Conversely the bounded inverse on centered angular functions gives a bijection of such \(h_e\) to pair gradients via (7) and
\[
 \|b_e(h)\|_{\mathcal C_e}^2
       =2\int S_e^{-\alpha_e}h_e A_e^{-1}h_e\,d\mu,
\tag{13}
\]
equivalent to \(\|h_e\|_{e,-}^2\) with constants \(1/M_e\) and \(2/\lambda_e\) when the centered space is nonzero. This transfer depends only on the form comparison, not a pointwise comparison of rate measures. The optimum \(b^*\) has representation (7) with \(h^*\).

For a pair gradient \(D_e F\) with ordinary local \(F\in L^2(\mu)\) and finite jump norm, polarization of (11) conditional on the total and outside variables gives
\[
 \langle b_e(h), D_e F\rangle_{\mathcal C_e}
                 =-2\int h_e F\,d\mu .
\tag{14}
\]
For general weighted \(h_e\), the right side is the conditional centered pairing with \((I-R_e)F\), integrable by inverse/positive weighted Cauchy–Schwarz; for polynomial \(h_e\) the full ordinary expectation is absolutely integrable. This avoids requiring any individual translated summand of a finite local sum to have a separate weighted norm. In particular, orthogonality of \(b^*\) implies that for every local polynomial \(f\),
\[
 \sum_e\sum_{z\in\mathbb Z^D}\int h_e^*\,\tau_z f\,d\mu=0 .
\tag{15}
\]
The ordinary expectations are well-defined by Hölder: an inverse-weight \(h_e\) is in \(L^q(\mu)\) for every \(1<q<2\) since \(\mu\) has all positive Gamma moments. Pair centering kills all terms whose supports do not touch the bond.

Conversely a polynomial field as in (6) is orthogonal by (14), for every admissible local \(f\), not just polynomial ones. The finite contributing expectations can be combined into the sum of translates tested against \(\sum_e h_e\). For each divergence \(\chi_\ell-\tau_{e_\ell}\chi_\ell\), this sum cancels by translation invariance: outside a finite set the expectations against \(\tau_z f\) are a constant product of means, and the difference is zero. Summing on boxes containing the finite nonconstant sets proves exact telescoping. Thus (6) is a rigorous sufficient dual constraint. Polynomial trial norms in (13) are finite because \(\alpha_e<k_{u_e}+k_{v_e}\) and pair-total inverse moments of that order are integrable.

The remaining lower approximation problem is to approximate any tuple \(h_e\) with pair centering, finite inverse-weight norm and (15) by polynomial tuples satisfying (6), in that norm. Sections 4–5 establish it for our periodic heterogeneous setting. Then the Hilbert identity
\[
 2\langle J,b\rangle-\|b\|^2
      =\|b^*\|^2-\|b-b^*\|^2
                     \quad(b\in\mathcal G^\perp)
\tag{16}
\]
proves convergence of the lower sequence. The exact upper-minus-lower gap in the theorem is similarly obtained by expanding the square using orthogonality.

## 4. Mixed-shape Laguerre smoothing

We use the argument of [3] for all common Gamma shapes, but need its mixed-shape and periodic versions. On each site of type \(t\), let the Laguerre generator be \(x\partial_x^2+(k_t-x)\partial_x\); their product semigroup \(P_s\) is diagonal on total polynomial degree \(m\), with eigenvalue \(e^{-sm}\). The ordinary Laguerre hypercontractivity theorem applies to every \(k_t>0\) ([7], actual Lemma 3.1 and proof including type \(k_t-1\in(-1,-1/2)\)). Since only finitely many types occur, for every \(s>0\) choose one exponent \(1<q_s<2\) sufficiently close to 2 that the contraction \(L^{q_s}\to L^2\) holds for each type. Tensorization gives this with the same bound on every finite product; cylinder approximation extends it to the countable product. Hence \(P_s h_e\in L^2(\mu)\) for every inverse-weight \(h_e\) above.

For clarity the needed weighted results also transfer without using a common shape. Conditional on current pair total \(S\), its total after time \(s\) under \(P_s\) has the Poisson–Gamma representation
\[
 (1-e^{-s})\,Y,\quad
 N\sim{\rm Pois}(e^{-s}S/(1-e^{-s})),\quad
 Y\mid N\sim\Gamma(k_{u_e}+k_{v_e}+N,1).
\]
This follows by multiplying the single-site Laplace transforms
\((1+(1-e^{-s})\lambda)^{-k_t}
 \exp[-e^{-s}x\lambda/(1+(1-e^{-s})\lambda)]\).
For \(0<\alpha<k_{u_e}+k_{v_e}\), the gamma ratio
\(\Gamma(k_{u_e}+k_{v_e}+n-\alpha)/
 \Gamma(k_{u_e}+k_{v_e}+n)\le C(1+n)^{-\alpha}\);
the Poisson estimate \(E(1+N)^{-\alpha}\le C(1+\operatorname{mean}N)^{-\alpha}\) follows by a Chernoff split at half its mean. Thus
\[
 P_s S_e^{-\alpha}\le C e^{\alpha s} S_e^{-\alpha}.
\tag{17}
\]
Positive powers similarly obey
\[
 P_s(1+S_e^\alpha)\le C(1+S_e^\alpha)\qquad(0<s\le1),
\tag{18}
\]
by integer moments of the mixture followed by Jensen. The exponent-zero case is immediate. Reversibility and Jensen imply boundedness uniformly for small \(s\) on both corresponding weighted \(L^2\) spaces. They are strongly continuous at zero: bounded continuous cylinders are dense in the finite weighted measures, the conditional means and variances of the evolved coordinates give pointwise convergence in probability to their initial values, and dominated convergence and uniform boundedness extend strong continuity to all such fields.

For site shape \(k\), put \(r_j(k)=(k)_j/j!\) and \(l_j^{(k)}=L_j^{(k-1)}/\sqrt{r_j(k)}\), its normalized Laguerre polynomial. If the pair shapes are \(k_L,k_R\), and \(p+q=m\), the exact mixed-shape conditioning formula is
\[
 R_e[l_p^{(k_L)}(x_u)l_q^{(k_R)}(x_v)]
   =\frac{\sqrt{r_p(k_L) r_q(k_R)}}{r_m(k_L+k_R)}
              L_m^{(k_L+k_R-1)}(S_e).
\tag{19}
\]
Indeed the conditional Beta moments with shapes \(k_L,k_R\) show polynomial degree at most \(m\); orthogonality against lower degrees follows by tensor orthogonality, and comparison of leading coefficients, using
\(E[(x_u/S)^p(x_v/S)^q]=(k_L)_p(k_R)_q/(k_L+k_R)_{p+q}\),
gives the stated factor. Conditioning preserves every total-degree sector; hence it commutes with \(P_s\) and sector truncations. Translation by a cell also commutes since it preserves shapes. Pair conditional expectation is a contraction in the weighted norms, as their weights depend only on the total.

For completeness, the weighted estimates on a fixed total-degree-\(m\) sector \(F\) are
\[
 \|F\|_{L^2(S_e^{-\alpha}d\mu)}
       \le C(m+1)^C e^{4\sqrt m}\|F\|_2,\qquad
 \|F\|_{L^2((1+S_e^\alpha)d\mu)}
       \le C(m+1)^C\|F\|_2 .
\tag{20}
\]
Their proof in [3, §3] applies with the two local shape constants: expand into the at most \((m+1)^2\) pair Laguerre polynomials and outside coefficients. On \(S_e\le1\), the Laguerre coefficient formula and the gamma ratio bound give \(\sup_{0\le x\le1}|l_j^{(k)}(x)|\le C(j+1)^C e^{2\sqrt j}\). Integrate the finite pair inverse moment; elsewhere the inverse weight is at most one. The positive weight is controlled by an integer power of \(S_e\), using the Laguerre three-term recurrence, whose coefficients at degree \(j\) are \(O_k(j+1)\). This proves (20) uniformly in outside support, including infinite-sector expansions by approximation. Only finitely many site shapes occur, so all local constants can be maximized harmlessly.

Now approximate any tuple \(h_e\) in (15), inverse-weight centered, by \(P_s h_e\) with \(s\downarrow0\) in the inverse-weight norm. This is justified by (17). For fixed \(s>0\) the field is in \(L^2\) and its total-degree truncations converge back in the inverse-weight norms: apply hypercontractivity at time \(s/2\) and then the degree exponential contraction at time \(s/2\), which beats (20). These operations preserve both the pair center and (15), by (19), translation invariance, and testing against one matching-degree product polynomial. Reversibility multiplies that test by \(e^{-sm}\); ordinary \(L^q\) duality and the finite number of contributing shifts justify the identity even before smoothing. Therefore it is enough to approximate each fixed positive degree by finite-site polynomial arrays preserving the constraints exactly.

## 5. Relative-particle graph for a periodic mixed-shape system

Fix degree \(m\ge1\). Write \(\xi:\Lambda\to\mathbb N_0\) for finite occupation patterns of total mass \(m\). Their normalized Laguerre tensor polynomials \(l_\xi\), with the shape at each site, form the orthonormal degree basis. Expand \(h_e=\sum_\xi a_{e,\xi}l_\xi\). Pair centering sets to zero coefficients not touching the pair. For each outside pattern \(\omega\) and total pair degree \(r=p+q\ge1\), (19) gives the constraint
\[
 \sum_{p+q=r}\sqrt{r_p(k_{u_e})r_q(k_{v_e})}
              a_{e,\omega+p\delta_{u_e}+q\delta_{v_e}}=0 .
\tag{21}
\]
The matching-degree tests in (15) give one constraint for every orbit \(O\) of occupation patterns under cell translation:
\[
       \sum_e\sum_{\xi\in O:\ \xi\text{ touches }e} a_{e,\xi}=0 .
\tag{22}
\]
There is no nonzero translation stabilizer of a finite nonempty occupation pattern. Indeed repeatedly translating by a nonzero cell displacement would force infinite support. Thus the coefficients in this sum are counted once, and there are at most \(2m|\mathcal E|\) terms.

As in [3], build a bipartite multigraph \(B_m\) with left vertices the cell-translation orbits of occupation patterns, right vertices the tuples \((e,\omega,r)\) in (21), and one edge for every indicated \((e,\xi)\). Parallel edges are retained. Its degrees are bounded at left by \(2m|\mathcal E|\) and at right by \(m+1\). Rescale the edge value by the positive multiplier
\[
 F_{e,\xi}=a_{e,\xi}\prod_{(z,t)}
                            \sqrt{r_{\xi_{(z,t)}}(k_t)}.
\tag{23}
\]
For the fixed \(m\), finite set of types, this multiplier is bounded above and below by positive constants. It is constant on each cell-translation orbit. At a right vertex its outside factor is fixed, leaving exactly the weights in (21). Thus (21) and (22) are precisely zero divergence at the right and left vertices, with a common orientation from left to right. Norms \(\ell^2\) of coefficient arrays and edge fields are equivalent.

We prove that finite circulations (finitely supported divergence-free edge fields) are dense in divergence-free \(\ell^2\) on this periodic graph. The graph differs from the homogeneous version in [3], since cell translation does not interchange distinct types. A direct proof follows.

Let \(A_m\) be the graph of \(m\) labeled particles in \(\Lambda\), modulo common cell translation, with edges given by moving a single particle one step along the specified physical graph. Anchor the last particle's cell at 0, but retain its type as well as the other types. Consequently vertices are the relative cell positions in \((\mathbb Z^D)^{m-1}\) and the finite type tuple in \(T^m\). This graph is connected (move one particle at a time using connectedness of \(\Lambda\)), bounded degree, and invariant under independent translation of each nonanchor relative cell coordinate. If \(m=1\), it is a finite type graph.

For \(m>1\), every such coordinate unit translation can be achieved by a uniformly bounded graph path: for each starting type, choose a path in the physical graph from \((0,t)\) to \((e_\ell,t)\), available by connectedness, and translate it to the current cell of that labeled nonanchor particle. Its length is bounded over the finite type set. A given graph edge belongs to at most a uniformly bounded number of these translated paths, because only finitely many path choices and relative cell shifts occur; holding the other particle positions fixed determines the starting vertex within this finite list. Consequently for any finite-energy function \(g\) on \(A_m\), its difference under such a relative coordinate translation belongs to ordinary \(\ell^2\).

To prove energy density, project the square-summable edge gradient of any finite-energy function onto the closure of gradients of finitely supported functions, with the norm defined by the sum of squared edge differences. Every limit of gradients integrates to zero on each finite cycle, so is itself the gradient of a finite-energy function by path integration from a base vertex. The residual is therefore also a gradient, orthogonal to all finite gradients; vertex indicator tests make its potential \(g\) harmonic. The coordinate translations just described are graph automorphisms, so the square-summable differences of \(g\) are harmonic. Every \(\ell^2\) harmonic function on the infinite connected bounded-degree graph vanishes: apply its bounded Laplacian and the identity between the \(\ell^2\) pairing and the sum of squared edge differences, which forces it to be constant and hence zero. It follows that \(g\) is invariant under all relative coordinate translations. It depends only on the finite type tuple. Any nonzero edge difference would repeat under infinitely many such translations, contradicting finite energy. Thus \(g\) is constant. The residual gradient vanishes, proving density of finite-function gradients on \(A_m\). For \(m=1\) this is immediate because the graph is finite.

Quotient \(A_m\) by the finite group of all label permutations, followed by reanchoring. The resulting graph \(Q_m\), with loops omitted, has as vertices the unlabeled occupation patterns modulo cell translation, and edges the single-particle feasible moves. Energies of functions lifted from \(Q_m\) and their quotient energies are comparable with finite factors, because each vertex fiber has at most \(m!\) elements and edge multiplicities are bounded. Lift a finite-energy function, approximate it by finite functions on \(A_m\), and average the approximants over the label group to preserve quotient invariance and finite support; convexity preserves convergence. This proves energy density on \(Q_m\).

To transfer this to the bipartite graph \(B_m\), identify its left vertices with \(Q_m\). Pick an incident left vertex for each right vertex and define a map \(A:B_m\to Q_m\) by this choice and the identity on left vertices. Its fibers are uniformly bounded by the left degrees. Each \(Q_m\) edge is realized as a length-two \(B_m\) path: translate the actual physical bond to its representative (orientation of the move is immaterial), keep the outside pattern fixed, and use its right tuple in (21). Conversely the images of adjacent \(B_m\) vertices differ by redistribution of at most \(m\) particles within the indicated physical bond, so their \(Q_m\) distance is at most \(m\). These paths have uniformly bounded congestion because degrees, fibers and lengths are bounded. By the elementary squared-difference Cauchy–Schwarz along each path, restriction of a finite-energy function on \(B_m\) to its left vertices gives finite \(Q_m\) energy, and pullback of a finite-energy quotient function gives finite \(B_m\) energy. The same inequalities hold for differences.

For any finite-energy \(f\) on \(B_m\), let \(g\) be its restriction to left vertices. Approximate \(g\) in quotient energy by finite functions and pull them back via \(A\). The residual \(f-g\circ A\) vanishes on left vertices and is square-summable on right vertices: at each right vertex its value is a difference across its chosen incident edge. Cut off this residual on finite sets; bounded graph degree makes its edge-energy error tend to zero. Combining establishes energy density on \(B_m\).

Finally a divergence-free square-summable edge field orthogonal to all finite circulations has zero integral along every finite oriented cycle (including parallel-edge cycles); it is therefore a global gradient by path integration. Zero divergence implies orthogonality to all finite gradients. Energy density on \(B_m\) then gives zero norm. Thus the closure of finite circulations is exactly the space of divergence-free \(\ell^2\) flows, as claimed.

Apply this claim to (23) and invert its uniformly bounded positive multiplier. We obtain finite-site polynomial tuples approximating the given fixed-degree arrays and preserving (21)–(22) exactly. Estimate (20) upgrades ordinary convergence to inverse-weight convergence. For any such finite coefficient tuple, each orbit's coefficients in \(H=\sum_e h_e\) sum to zero by (22). Write the orbit contribution \(\sum_z c_z\tau_z l_\xi\) as a finite sum of \(c_z(\tau_z-\tau_{z_0})l_\xi\). Expand each operator difference along a finite coordinate path in the cell lattice; it is a finite sum of translates of \(\pm(I-\tau_{e_\ell})\). This supplies actual local polynomial witnesses \(\chi_\ell\) of (6), without changing degree. Finite sums over degrees retain the exact constraints. Combining with §4 proves the required inverse-weight density, hence lower convergence by (13),(16).

This graph argument explicitly incorporates the finite types, periodic shift only by cells, arbitrary connected finite-range periodic bond graph, and heterogeneous Beta parameters. It is not a presumption that a shift by one physical site preserves the product law of an alternating model.

## 6. Upper closure and certified finite inverse evaluations

For every admissible local \(f\), let \(F_e\) be the finite sum of its translates touching representative \(e\), and put \(g_e=(I-R_e)F_e\). Formula (12) gives \(g_e\in L^2((1+S_e^{\alpha_e})d\mu)\) because \(F_e\) is ordinary \(L^2\) and the jump gradient has finite norm. Applying \(P_s\) and then the degree cutoff to \(f\) on its original finite support gives a local polynomial. Its centered finite translate sum is exactly the corresponding degree cutoff of \(P_s g_e\) by (19) and translation commutation. For fixed \(s>0\) the exponentially decreasing degree factors and (20) give convergence in the positive-weight norm; then let \(s\downarrow0\) using (18). Formula (12) proves gradient convergence. Polynomials are consequently an upper core for the full admissible-local domain. Conversely every local polynomial can be approximated by bounded local functions in all its touching-edge positive-weight norms, using coordinate and value truncation and dominated convergence with Gamma moments; (12) then gives gradient approximation. Thus the bounded-local closure agrees with the admissible-local closure, exactly as needed in (2).

Both finite trial spaces in (8) map linearly to finite-dimensional subspaces of \(\mathcal C\). Orthogonal projection proves attainment, with null directions harmless. Monotonicity follows from nesting. The objectives and their limits are quadratic forms in the finite vector \(a\); convergence of their coefficients follows by polarization from convergence on individual \(a\)'s, giving uniform convergence on compacts. This completes Theorem 1.

We record explicit inverse evaluation for Theorem 2. Fix \(\omega_e\ge 2M_e\) and let \(P_e=I-A_e/\omega_e\) on angular functions (unrelated to the Laguerre smoothing \(P_s\)). It is a self-adjoint Markov operator; on the centered subspace it has spectrum in \([0,\rho_e]\) with \(\rho_e=1-\lambda_e/\omega_e<1\), reducing \(\lambda_e\) if necessary. There
\[
 A_e^{-1}=\frac1{\omega_e}\sum_{r=0}^\infty P_e^r .
\]
For a polynomial centered field \(h_e\) the angular inverse quadratic in (13) is bounded above by the rigorous finite expression
\[
 B_{e,N}(h_e)=
 \frac1{\omega_e}\sum_{r=0}^N
           \int S_e^{-\alpha_e} h_e P_e^r h_e\,d\mu
 +\frac{\rho_e^{N+1}}{\lambda_e}
                          \int S_e^{-\alpha_e}|h_e|^2\,d\mu .
\tag{31}
\]
Indeed the omitted positive spectral sum is at most the second term. This bound is nonincreasing in \(N\), since
\(\langle h,P_e^{N+1}h\rangle\le\rho_e^{N+1}\|h\|^2\)
and \((1-\rho_e)/\lambda_e=1/\omega_e\). It converges to the exact inverse quadratic for every such field.

For any conditionally centered angular trial \(u_e\) of finite inverse-weight norm, an additional a posteriori estimate follows by putting \(r_e=h_e-A_eu_e\) and completing the square:
\[
\begin{split}
 \int S_e^{-\alpha_e}h_e A_e^{-1}h_e\,d\mu
 &=\int S_e^{-\alpha_e}(2h_eu_e-u_eA_eu_e)\,d\mu
       +\int S_e^{-\alpha_e}r_e A_e^{-1}r_e\,d\mu\\
 &\le\int S_e^{-\alpha_e}
             (2h_eu_e-u_eA_eu_e+\lambda_e^{-1}|r_e|^2)\,d\mu .
\end{split}
\tag{31a}
\]
This upper cost may replace (31) when smaller. A finite angular Galerkin trial and outward-certified residual norm can accelerate convergence; the monotone Neumann stopping theorem itself does not rely on observed Galerkin error.

By (14) and the definition of \(J\),
\[
 \langle J,b(h)\rangle=2\sum_e a_e\int x_{u_e} h_e\,d\mu .
\tag{32}
\]
Thus
\[
 \widetilde L_{n,N}(a)
  =\sup_{h\in\mathcal H_n}
       \left\{2\sum_e a_e\int x_{u_e}h_e\,d\mu
                          -\sum_e B_{e,N}(h_e)\right\}
                    \ \le L_n(a)\le K(a).
\tag{33}
\]
The finite objectives increase to the exact dual objective from below. Taking \(N=n\) and nested trial levels gives an increasing sequence. For any fixed trial \(h\) it eventually includes that trial and its objective tends to the exact one. Taking the supremum over all such trials and using Theorem 1 proves \(\widetilde L_{n,n}\uparrow K\). The zero trial gives nonnegativity. For computable integrals and computably dense feasible finite trials, choose rational approximations and outward rounding: enumerating all upper and lower trial values produces enclosing intervals with width tending to zero. For every specified positive tolerance one interval will have smaller width. This is a termination statement, not a polynomial-time complexity bound or a claim for a noncomputable kernel.

## 7. Verification for the physical alternating ball–piston chain

Use (1), with unit cell indexed by its ball and following piston. Orient both bonds rightward. The two site shapes are \(1,1/2\), and \(S=b+p\). If \(t=p/S\) and \(t'=y/S=(1-t)u\), the angular law in (3) has \(\alpha=1/2\) and
\[
 q(t;du)=\pi \max(\sqrt t,\sqrt{(1-t)u})\,\nu(du).
\]
As a kernel with respect to \(dt'\) this is
\[
 q(t,dt')=
       \frac{\max(\sqrt t,\sqrt {t'})}
                   {\sqrt{t'(1-t-t')}}\,\mathbf 1_{0<t'<1-t}\,dt' .
\tag{34}
\]
The conditional distribution of \(t\) is \(\pi_0(dt)=dt/(2\sqrt t)\), the Beta\((1/2,1)\) law. Multiplication of (34) by this density gives an explicitly symmetric measure in \(t,t'\), proving reversibility. The missing support \(t+t'\ge1\) is substantial; pointwise comparability to independent Beta redistribution fails. The row upper bound is \(M=\pi\) immediately from the arcsine form, since \(\max(\sqrt t,\sqrt{(1-t)u})\le1\).

We give a direct conditional gap calculation, using a two-step angular minorization. Let \(P=I-A/(2\pi)\). Its diagonal holding probability is at least \(1/2\). Put \(I_0=[1/16,1/8]\). If \(t\le3/4\), then \(I_0\subset(0,1-t)\) and the (34) density on \(I_0\) is at least one: \(\max(\sqrt t,\sqrt {t'})\ge\sqrt {t'}\), while \(1-t-t'\le1\). Thus \(P(t,dt')\) dominates \(dt'/(2\pi)\) on \(I_0\). If \(t>3/4\), a nonholding jump goes to \(t'<1/4\), and its probability under \(P\) is at least
\(\pi \sqrt t/(2\pi)\ge\sqrt3/4>1/4\). Combine these two observations: from a low or intermediate \(t\) first hold, then jump into \(I_0\); from a high \(t\) first make a nonholding jump to \(t'<1/4\), then jump into \(I_0\). In either case
\[
 P^2(t,dy)\ge \frac1{8\pi}\mathbf1_{I_0}(y)\,dy
              =\varepsilon\,\nu_{I_0}(dy),
 \qquad \varepsilon=\frac{|I_0|}{8\pi},
\tag{35}
\]
where \(\nu_{I_0}\) is the uniform probability on that interval. The exact endpoint values can be disregarded in the Beta law.

For any centered angular \(g\in L^2(\pi_0)\), the reversible Dirichlet identity for \(P^2\) and (35) give
\[
 \langle g,(I-P^2)g\rangle_{\pi_0}
    \ge \frac{\varepsilon}{2}
       \iint (g(t)-g(y))^2\,\pi_0(dt)\nu_{I_0}(dy)
    \ge\frac{\varepsilon}{2}\|g\|_{\pi_0}^2 .
\]
The uniform subinterval measure is dominated by a finite multiple of \(\pi_0\). The cross term vanishes since \(g\) is centered. The spectrum of \(P\) is contained in \([0,1]\) because \(A\) is nonnegative and bounded by \(2\pi\). Hence \(I-P^2\le2(I-P)\), and
\[
 \langle g,A g\rangle_{\pi_0}
      =2\pi\langle g,(I-P)g\rangle_{\pi_0}
      \ge \lambda\|g\|_{\pi_0}^2,\quad
 \lambda=\frac{2\pi\varepsilon}{4}
              =\frac{|I_0|}{16}=\frac1{256}.
\tag{36}
\]
This is a dimensionless local angular gap, not a new global physical spectral-gap claim. Earlier ball–piston fixed-block and global diffusive gaps of Peng et al. [8] and Gao [9] are credited. We supply (35)–(36) to make the inverse spectral remainder (31) fully explicit and independent of any ambiguity in their overall rate conventions. The radial exponent obeys \(1/2<1+1/2\), so every hypothesis of Theorem 1 holds, and by (2),(5) the coefficient in [6] is exactly \(K(a)/2\) with \(a_e=1\) on both rightward unit bonds.

For certified computation, finite polynomial constraints (6) have rational coefficients in the ordinary monomial basis, since the shapes \(1,1/2\) have rational Beta moments of every integer order. Exact rational linear algebra supplies finite feasible coefficient bases, hence rational trials dense in the relevant polynomial spaces. For finite trial integrals in (8),(31)–(33), expand polynomial functions of the two pair energies into powers of the total \(S\) and the proportion \(t\), together with outside coordinate monomials. Under equilibrium \(S\sim\Gamma(3/2,1)\) is independent of \(t\sim\pi_0\) and the outside coordinates. Radial moments, including the factors \(S^{\pm1/2}\), are explicit Gamma ratios. Angular integrals use \(t=s^2\), \(s\in[0,1]\), turning \(\pi_0\) into the uniform \(ds\), and \(u=\sin^2\theta\), \(0\le\theta\le\pi/2\), turning \(\nu\) into \(2d\theta/\pi\). In these coordinates the update is \(t\mapsto (1-t)\sin^2\theta\) and its angular rate factor is the continuous bounded function \(\max(\sqrt t,\sqrt{1-t}\sin\theta)\). Each application of \(P\) is its bounded integral operator plus a computable continuous holding factor. Consequently every fixed finite iterate in (31) is a finite combination of integrals of continuous functions over explicit compact rectangles after these substitutions. The functions have computable uniform moduli of continuity (polynomial arithmetic, sine and the square-root \(1/2\)-Hölder bound, and finite compositions). Rigorous quadrature follows directly by partitioning these rectangles and bounding oscillation on each; the moduli give explicit error bounds. Upper trial integrals involving \(d_e+\mathscr D_e f\) are handled by the same one-jump substitution. Combined with the explicit inverse remainder (31),(36) and exact Gamma moments or outward-certified evaluations of them, this gives the terminating certified enclosure procedure of Theorem 2 for the physical constant. No unproved numerical extrapolation is needed.

We give explicit qualitative values in this normalization. For positivity take the centered divergence polynomial on each oriented bond \(h_e=x_{u_e}/k_{t(u_e)}-x_{v_e}/k_{t(v_e)}\). On the two representatives these are \(b-2p\) and \(2p-b_{\rm next}\); their sum \(b-b_{\rm next}\) is a cell difference exactly, so (6) holds. Each bond satisfies \(\int h_e x_{u_e}\,d\mu=1\) by the independent Gamma first and second moments. Hence \(\langle J,b(h)\rangle=4\) in the summed jump inner product. On each pair \(h_e^2=S^2(1-3t)^2\), and \(\mathbb E_{\pi_0}(1-3t)^2=4/5\), \(\mathbb E S^{3/2}=\Gamma(3)/\Gamma(3/2)=4/\sqrt\pi\). By (13),(36),
\[
 \|b(h)\|^2\le \frac{64}{5\sqrt\pi\,\lambda}.
\]
Optimizing a scalar multiple of this admissible trial in (8), and dividing the result by two for the normalization (2), gives \(K_{\rm BP}\ge5\sqrt\pi\,\lambda/16=5\sqrt\pi/4096\). The sharper earlier Gao and source positive lower estimates are important antecedents; the purpose here is the convergent hierarchy, not this crude positivity check.

The static coefficient is the value \(f=0\) in (2). The unweighted *normal-component* energy of a ball under \(\Gamma(1,1)\) and an independent arcsine split \(u\) is \(y=bu\sim\Gamma(1/2,1)\); this follows from the standard independent Gamma splitting identity. It is independent of the piston energy \(p\sim\Gamma(1/2,1)\). Thus on one bond the equilibrium integral \(\mathbb E\int Q d_e^2\) is
\(\pi\,E[\max(\sqrt p,\sqrt y)(y-p)^2]\). In terms of \(p+y\sim\Gamma(1,1)\) and an independent arcsine fraction this equals
\[
 \pi\,\Gamma(7/2)\,\frac4\pi
                 \int_0^{\pi/4}\cos\theta\,\cos^2(2\theta)\,d\theta
                 =4\sqrt{\pi/2}.
\]
The integral is \(8/(15\sqrt2)\) after \(u=\sin\theta\). The factor \(1/4\) for two equal bonds in (2) gives \(\sqrt{2\pi}\).

Finally this static value is strictly larger than the actual coefficient. Let \(j(b,p)=\int(y-p)Q(b,p;du)\), the ball-to-piston conditional current. It is continuous up to the two axes from the integral representation (1) and grows at most \(C(b+p)^{3/2}\). Its axial and diagonal values are
\[
 j(0,p)=-\pi p^{3/2},\qquad
 j(b,0)=\tfrac43 b^{3/2},\qquad
 j(b,b)=-\tfrac\pi2 b^{3/2}.
\tag{37}
\]
Directly these follow from the arcsine moments \(E u^{3/2}=4/(3\pi)\), \(E u=1/2\). Because \(-\pi/2\ne4/3-\pi\), \(j\) is not additively separable \(f(b)+g(p)\). More explicitly, let
\[
 F(b,p)=j(b,p)-E[j\mid b]-E[j\mid p]+E j.
\]
Here the two variables have independent equilibrium Gamma laws. Then \(F\) has zero conditional means on either site, is in \(L^2(\mu)\), and is not identically zero: otherwise the additive identity
\(j(b,p)+j(b',p')=j(b,p')+j(b',p)\) would hold almost everywhere and hence everywhere in the positive quadrant by continuity, with extension to the axes contradicting (37). Polynomial growth and the row bound give finite gradient norm of this local trial. On the first bond its translated corrector sum includes the same-cell \(F\); on the second bond the touching correctors are \(F\) in each neighboring cell. The second bond has mean current \(-j(b_{\rm next},p)\), whose pairings with either adjacent \(F\) vanish by the zero conditional mean and independence of the remaining site. Consequently the summed jump inner product satisfies
\[
 \langle d,\mathscr D F\rangle
          =-2\,E[j(b,p)F(b,p)]
          =-2\,E F(b,p)^2\ne0 ,
\tag{38}
\]
where reversibility gives the sign by exchanging the old/new pair. Thus choosing the optimal scalar multiple of \(\mathscr D F\) in (2) strictly reduces the zero-corrector squared norm. The bounded-local closure approximation in §6 ensures it is a valid infimum comparison for (2). This proves the strict upper inequality of (10) independently of a numerical estimate. Earlier dynamic-correction bounds and static frequency relations for these models are credited [1,2,4,10]; the exact certified convergent two-sided hierarchy is the main new conclusion.

## 8. Sources and scope

[1] P. Gaspard and T. Gilbert, *Complementary variational principles for the thermal conductivity of stochastic energy exchange processes*, arXiv:2612.22591v1, https://arxiv.org/abs/2612.22591 . Actual §5.4 and §8.3 discuss completeness of lower families; actual conclusion §9 pp.27–28 explicitly names extensions to mechanical kernels as a next step and credits Gao's ball–piston lower flow. Their complementary variational principle and original simple model are antecedent.

[2] Y. Gao, *Nonlinear heat transport in alternating energy-exchange chains*, aiXiv:2610.01405, October 12, 2026, https://aixiv.online/pdf/2610.01405 . Actual abstract, Theorems 2.1–2.2, 10.1 and Appendix B pp.26–27 give nonlinear hydrodynamics and microscopic current, a continuous-energy closed-form decomposition/finite-volume variational coefficient limit, and two certified explicit lower-flow directions \(H=p,p^2\) together with an upper local trial. These are directly relevant prior achievements. The local polynomial divergence certificate density and finite inverse approximation theorem here concern the different hierarchy task rather than earliest variational positivity, bounds, constitutive law, or hydrodynamics. The half-cell convention and rate scale in that source differ from (2), so its numerical bracket is not copied as a bracket with our normalization.

[3] B. Stone, *Exact dual polynomial conductivity hierarchies for anisotropic Gamma–Beta redistribution on every Euclidean lattice*, January 1, 2027, https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101/GammaBeta-AllDimensions-ExactDualPolynomialConductivityHierarchy/paper.md . Common-shape, independent Beta redistribution, norm estimates and finite circulation density. We explicitly extend these arguments to mixed periodic shapes/types and transfer to arbitrary angular kernels through (12),(13),(31), with no pointwise dominance.

[4] B. Stone, *Hard disk and hard sphere exact certified two-sided conductivity hierarchy*, January 1, 2027, https://github.com/blakestone-x/math/blob/f86a1f306d019e6c267ffd66499484d2bc6adaff/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101/HardDiskHardSphere-ExactCertifiedTwoSidedHierarchy/paper.md . Earlier angular correction/comparability mechanism for homogeneous mechanical kernels. The present theorem covers periodic heterogeneous equilibrium and merely conditional spectral comparison, permitting forbidden transfers.

[5] P. Bálint, T. Gilbert, P. Nándori, D. Szász and I. P. Tóth, *On the limiting Markov process of energy exchanges in a rarely interacting ball-piston gas*, J. Stat. Phys. 166 (2017), 903–925, https://arxiv.org/abs/1510.06408. Actual Eq. (30) computes the physical kernel with geometric rate factor. We use the already specified stochastic process, not a new billiard reduction.

[6] S. Peng, C. Deng and Y. Zou, *Fourier's law in the rare-collision limit of a ball-piston chain with stochastic boundary baths*, arXiv:2612.23908v2, https://arxiv.org/abs/2612.23908v2. Actual (1.1),(1.3), Theorem 1 p.2 give exactly the rate normalization, unit-temperature variational \(K\) and stationary current law treated here. We use (1.1),(1.3) as definitions and address convergent computation of that \(K\); do not claim their stationary law, or its specified mechanical limits, anew.

[7] P. Graczyk, J. J. Loeb, I. López, A. Nowak and W. Urbina, *Higher order Riesz transforms, fractional derivatives, and Sobolev spaces for Laguerre expansions*, J. Math. Pures Appl. 84 (2005), 375–405, Lemma 3.1 and proof, including types in \((-1,-1/2)\). Classical Laguerre hypercontractivity, tensorized over the finitely many site shapes.

[8] Peng–Deng–Zou [6], actual Lemma 2 p.5 and Appendix B Eq. (B.1), give pair two-step minorization and fixed-block bounds; Lemma 7 gives the related closed-form approximation. Our explicit constant is for inverse error, not a new priority claim for the conditional gap. [9] Y. Gao, *Diffusive spectral gap for the ball–piston energy-exchange process*, aiXiv:2610.01293v2, https://aixiv.online/pdf/2610.01293v2. Actual Theorem 2.1 establishes the uniform physical global diffusive gap. We do not claim the first local or global spectral gap, using instead the explicit two-step local bound for our finite inverse error.

[10] M. Sasada, *Thermal conductivity for stochastic energy exchange models*, https://arxiv.org/abs/1611.08866 ; P. Gaspard, T. Gilbert, *Dynamical contribution to the heat conductivity in stochastic energy exchanges of locally confined gases*, https://arxiv.org/abs/1611.05809. Conductivity variational formula, gradient versus dynamic correction and earlier hard-sphere bounds.

[11] B. Stone, *BGNST Conjecture 6: sharp diffusive spectral gap for the stochastic ball–piston chain*, December 26, 2026, https://github.com/blakestone-x/math/tree/dede7eb6070ebfd67330d76a7abe420aaedef003/Mathematical-Physics/Balint-Gilbert-Nandori-Szasz-Toth-BallPiston-SpectralGap-Conjecture6-Repaired-Gamma-Comparison-20261226 . This earlier work explicitly corrects priority and credits Gao [9] for the already established physical uniform gap, as well as other local gap comparisons. It is not a new priority claim for the gap here.

Current primary, own-repository and raw WRS/AIRR screening found no exact local-polynomial divergence lower hierarchy for mixed periodic shapes with conditional form-gap comparison and a finite inverse-error certificate. Antecedents [1]–[6], [8]–[11] explicitly delimit the claim. No arbitrary-kernel hydrodynamics or fixed-contact deterministic stationary law is asserted.

Independent proof audit: four separate cold reconstructions passed the heterogeneous graph and weighted approximation, angular inverse certificates, exact ball–piston normalization and constants. The reproducible `diagnostic.py`, `diagnostic.txt` record quadrature and finite angular Galerkin residuals, not a certified numerical interval. The exact static value agrees numerically to within 10^-9; the theorem uses the analytic expression and rigorous inverse-error bound.
