# Exact essential spectral ladders and finite-type phase of critical indefinite Laplacians in convex surfaces of revolution

**Frozen manuscript, independently audited and scoped source checks complete.** 2027-01-02. The critical-interface realization is imported from Cacciapuoti–Pankrashkin–Posilicano [CPP]; the cylinder result of Pankrashkin [P26] is a direct antecedent, not claimed here.

## 1. Setting and theorem

Let \(\Omega_-\) be a smooth bounded convex solid of revolution in \(\mathbb R^3\), enclosed strictly in a smooth bounded rotationally invariant domain \(\Omega\), with connected boundary \(\Sigma\) of sphere topology. Put \(\Omega_+=\Omega\setminus\overline{\Omega_-}\). Use the critical indefinite Laplacian
\[
 A u=(-\Delta u_-,\ \Delta u_+)
\]
on the closure of the piecewise \(H^2\) transmission core, with exterior Dirichlet condition, common trace on \(\Sigma\), and common outward normal derivative from the two different subdomains at \(\Sigma\). This closure is self-adjoint by [CPP], Theorem 1. A smooth bounded real axisymmetric potential \(V=(V_-,V_+)\) may be added.

Write \(s\) for arclength along the generating meridian, from one pole to the other, and \(\theta\in\mathbb R/2\pi\mathbb Z\) for rotation angle, so the interface metric is \(ds^2+r(s)^2d\theta^2\) away from the poles. Use principal curvatures with respect to the outward normal of \(\Omega_-\), positive for a strictly convex sphere. Denote them by \(\kappa_s,\kappa_\theta\) in the meridian and azimuth directions. Assume:
* \(\kappa_\theta>0\) everywhere (including the limiting value at the poles);
* \(\kappa_s>0\) except at finitely many latitudes \(s_j\) strictly between the poles;
* each zero has finite even order, \(\kappa_s(s)=a_j(s-s_j)^{2m_j}(1+O(|s-s_j|))\), \(a_j>0\), integer \(m_j\ge1\).

Let \(v(s)=(V_-|_\Sigma(s)+V_+|_\Sigma(s))/2\). At zero potential, \(v=0\).

**Theorem 1.**
If all the zeros are quadratic, i.e. all \(m_j=1\), then the exact essential spectrum is
\[
 \boxed{\displaystyle
 \sigma_{\rm ess}(A+V)=
 \bigcup_j\big\{v(s_j)-\sqrt{a_j\kappa_\theta(s_j)}(2\ell+1):
                   \ell=0,1,2,\ldots\big\}.}
 \tag{1}
\]
If no zero exists the essential spectrum is empty. The compact-resolvent case is known in [CPP]; the countably infinite ladder in (1) is the subject of this note.

For at least one higher-order zero \(m_j\ge2\), at zero potential the exact answer is
\[
 \boxed{\sigma_{\rm ess}(A)=(-\infty,0].}
 \tag{2}
\]
The proof below also yields a shifted half-line at each higher-order zero in the presence of an axisymmetric potential, and the full formula consisting of all such half-lines and all quadratic ladders; this more general assertion will be proved by localizing the converse as in §7. Explicitly, under the stated assumptions,
\[
 \sigma_{\rm ess}(A+V)=
 \left[\bigcup_{j:m_j=1}
       \{v(s_j)-\sqrt{a_j\kappa_\theta(s_j)}(2\ell+1):\ell\ge0\}\right]
 \cup\left[\bigcup_{j:m_j\ge2}(-\infty,v(s_j)]\right].
 \tag{3}
\]
A finite union is used; if the two index sets are empty, this is the empty set.

For the concrete convex body
\[
 \Omega_-=\{(x,y,z):x^2+y^2+z^4<1\},
 \tag{4}
\]
inside any larger round ball, the zero-potential answer is
\[
 \sigma_{\rm ess}(A)=\{-\sqrt6(2\ell+1):\ell\in\mathbb N_0\}.
 \tag{5}
\]
This gives a single compact smooth closed convex interface with a countably infinite discrete essential spectrum and no finite accumulation. Replacing \(z^4\) by \(z^{2m+2}\), \(m\ge2\), gives an essential half-line without any cylindrical portion of the interface. No assertion about arbitrary nonrotational geometry is made.

## 2. Exact reduction to a single boundary operator

[CPP] C. Cacciapuoti, K. Pankrashkin, A. Posilicano, *Self-adjoint indefinite Laplacians*, arXiv:1611.00696v3, https://arxiv.org/pdf/1611.00696v3, Theorem 1, Theorem 3 and Lemma 9. They prove the self-adjoint closure, convex strict compact resolvent, flat-patch nonempty essential spectrum, and identify the order-one curvature-dependent principal symbol of the normalized critical Dirichlet-to-Neumann difference (printed p. 12). They do not classify parabolic latitude zeros.
[P26] K. Pankrashkin, *A self-adjoint indefinite Laplacian with a large essential spectrum*, arXiv:2611.36111v1, https://arxiv.org/html/2611.36111v1, Theorem 1 and Corollaries 2–3. At critical contrast a cylindrical interface portion gives an essential half-line and two opposite orientations give all of \(\mathbb R\). This exact prior is credited. Our geometric regime is an isolated finite-type parabolic circle rather than an open cylindrical portion.

On boundary \(L^2\), use \(\Lambda=(1-\Delta_\Sigma)^{1/2}\), with \(-\Delta_\Sigma\ge0\), and set
\[
 B=\overline{\Lambda^{1/2}(D_-^0-D_+^0)\Lambda^{1/2}},
 \tag{6}
\]
where \(D_\pm^0\) are the outward harmonic Dirichlet-to-Neumann maps, zero exterior data. It is a symmetric classical order-one pseudodifferential operator essentially self-adjoint on smooth data, by [CPP] Lemma 9. In the following, all statements about symbols use Weyl symbols on half-densities, i.e. local coordinate \(L^2\) after multiplication by the square root of the density. Domain closure and the spectral statements are independent of this unitary normalization.

We claim the exact essential spectrum identity
\[
 \sigma_{\rm ess}(A+V)=\sigma_{\rm ess}(B+M_v).
 \tag{7}
\]
For each real \(z\), remove any decoupled Dirichlet poles in a neighborhood of \(z\) by finite-rank diagonal perturbations \(T_\pm\) on smooth Dirichlet eigenfunctions. This preserves the full operator's essential spectrum and its transmission core closure. It also preserves rotation symmetry: entire rotational eigenspaces can be shifted at a given Dirichlet eigenvalue. Write \(R=(A_V^D+T-z)^{-1}\) for the decoupled Dirichlet inverse. Define \(J_\pm^0=P_\pm^0\Lambda^{1/2}\), with \(P_\pm^0\) the harmonic Poisson maps. The normalized Poisson maps at \(z\) are
\[
 J_\pm(z)=(I-H_\pm^{-1}U_\pm)J_\pm^0,\quad
 H_\pm=-\Delta_\pm^D+U_\pm,\quad
 U_-=V_-+T_--z,\quad U_+=z-V_+-T_+.
\]
Each \(J_\pm(z)-J_\pm^0\) is compact. Moreover \(J_\pm^{0*}J_\pm^0=\frac12I+\) order-minus-one operator, since the principal boundary layer amplitude is \(|\xi|^{1/2}e^{-t|\xi|}\). For a smooth multiplier \(W\), precisely the same Poisson composition calculation gives \(J_\pm^{0*}WJ_\pm^0=\frac12W|_\Sigma+\) order-minus-one operator. These maps, and each \(J_\pm(z)\), have injective distributional trace \(\Lambda^{1/2}\), hence are bounded below.

Green's identity gives the normalized Dirichlet-to-Neumann correction
\[
 \Lambda^{1/2}(D_\pm(z)-D_\pm^0)\Lambda^{1/2}
 =J_\pm^{0*}(U_\pm-U_\pm H_\pm^{-1}U_\pm)J_\pm^0.
\]
It follows that the exact transmission pencil \(Q(z)=\overline{\Lambda^{1/2}(D_-(z)-D_+(z))\Lambda^{1/2}}\) is
\[
 Q(z)=B+M_v-zI+K(z),\quad K(z)\text{ compact}.
 \tag{8}
\]
It has the same domain as \(B\), with smooth functions a graph core. No ellipticity of \(B\) is required.

For completeness the graph-equivalence proof survives this unbounded boundary realization. Write \(J(z)h=(J_-(z)h,J_+(z)h)\). The graph of \(A+V+T-z\) is precisely
\[
 u=Rf+J(z)h,\quad h\in\operatorname{dom}Q(z),\qquad Q(z)h=J(z)^*f.
 \tag{9}
\]
For a core sequence \(u_n\to u\), \(f_n=(A+V+T-z)u_n\to f\), the identity holds on smooth-enough traces by the usual Green formula: the signed outward derivative of the inhomogeneous Dirichlet solution is \(-J(z)^*f_n\) after normalization. Since \(J(z)\) is bounded below, \(h_n\) is Cauchy, and \(Q(z)h_n\to J(z)^*f\); closedness gives (9). Conversely approximate any \(h\) in (9) by smooth \(h_n\) in the graph norm, and set
\[
 f_n=f+J(z)(J(z)^*J(z))^{-1}\big(Q(z)h_n-Q(z)h\big).
\]
Then \(f_n\to f\), \(Q(z)h_n=J(z)^*f_n\), and \(u_n=Rf_n+J(z)h_n\) is piecewise \(H^2\) with exact transmission conditions. Here the Dirichlet inverse has range \(H^2\cap H^1_0\), and smooth boundary data give \(H^2\) Poisson extensions. Thus \(u_n\) is in the core and converges in the graph, proving the reverse direction. In the first direction, the \(H^2\) core trace gives \(h_n\in H^2(\Sigma)\subset\operatorname{dom}Q(z)\), so approximation by smooth data for the boundary pencil is valid.

The kernel dimensions agree, and the range of the full operator is the preimage under the bounded surjection \(J(z)^*\) of the range of \(Q(z)\). The bounded right inverse \(J(z)(J(z)^*J(z))^{-1}\) shows that closedness of range and range codimension agree. This is exactly equivalence of Fredholmness, giving (7) by (8) and invariance under compact perturbations.

The point of (7) is that the physical spectral parameter appears with coefficient \(-I\), not an unspecified scalar density. This normalization is essential for the exact ladder constants.

## 3. The missing symbol cancellation

The principal curvature symbol of \(B\) in [CPP] determines its order-one term, but an order-zero term at a parabolic circle could shift every oscillator level. We verify that its Weyl subprincipal symbol is exactly zero.

Fix a coordinate patch on the interface and introduce inward geodesic normal distance \(t\ge0\) on each side. Since the surrounding metric is the same Euclidean metric on both sides, the tangential metrics and volume functions come from the same smooth signed-distance family, evaluated at \(t\) and \(-t\). Work in half-density coordinates on each parallel surface. Conjugating the bulk positive Laplacian by the square root of its volume density gives
\[
 -\partial_t^2+C(t),
\]
where \(C(t)\) is tangential order two with scalar Weyl principal symbol \(c_2(t)=|\xi|_{g_t}^2\), zero Weyl subprincipal (order one) symbol, and an order-zero term including the normal density correction. Specifically, if \(l=\partial_t\log\rho(t,s)\), the normal correction is \(l'/2+l^2/4\), which is invariant at zero under normal reversal. The tangential operator is the density-conjugated Laplace–Beltrami operator on the parallel surface, with zero Weyl subprincipal. Thus its order-zero Weyl term at zero is also invariant under reversal.

The inward-decaying Poisson factorization has first-order tangential root \(C_+(t)\) with symbol \(\beta_1+\beta_0+\beta_{-1}+\cdots\), satisfying the formal identity \(C_+^2-\partial_t C_+=C(t)\) modulo smoothing; this is the usual elliptic boundary parametrix (equivalently solve each homogeneous symbol order of the first-order normal system). In Weyl products the first odd bracket of a scalar symbol with itself vanishes, as does the sum of cross first brackets between its two symbol orders. Writing \(E_2(\beta_1,\beta_1)\) for the degree-zero second Weyl-product correction, the three top equations are exactly
\[
 \beta_1=\sqrt{c_2},\quad
 \beta_0=\frac{\partial_t\beta_1}{2\beta_1},\quad
 2\beta_1\beta_{-1}
 =c_0-\beta_0^2+\partial_t\beta_0-E_2(\beta_1,\beta_1).
 \tag{10}
\]
Under \(t\mapsto-t\) the first term at zero is unchanged, \(\beta_0\) changes sign, and every term on the last right-hand side is unchanged at zero, including \(\partial_t\beta_0\) by the chain rule. Therefore \(\beta_{-1}\) agrees on the two sides.

The outward derivative of the original scalar Poisson solution is the half-density root plus \(l(0)/2\); this is an order-zero multiplication and changes sign under reversal. Consequently the two harmonic Dirichlet-to-Neumann maps have equal degree-one Weyl symbol, opposite degree-zero curvature term, and exactly equal degree-minus-one Weyl symbol. Their difference has degree-zero principal symbol and vanishing degree-minus-one symbol.

For example, on the inner side, \(g_t=(I-tW)^2g_0\) with \(W\) the outward Weingarten endomorphism, whence \(\partial_t\beta_1=\langle W\xi,\xi\rangle/|\xi|\) and \(l(0)=-\operatorname{tr}W\). The degree-zero outward symbol is
\((\langle W\xi,\xi\rangle/|\xi|^2-\operatorname{tr}W)/2\); the outer side has its negative. Thus, putting \(P=-B\),
\[
 p_1(s,\theta;\xi_s,\xi_\theta)
 =\frac{\kappa_s(s)(\xi_\theta/r(s))^2+
         \kappa_\theta(s)\xi_s^2}
        {\sqrt{\xi_s^2+(\xi_\theta/r(s))^2}},
 \qquad p_{\rm sub}=0.
 \tag{11}
\]
Indeed the normalization \(\Lambda^{1/2}\) has order one-half and zero Weyl subprincipal by functional calculus of the Laplace–Beltrami operator, and the two first Weyl brackets in the symmetric triple product cancel. Formula (11) also verifies the sign convention: for a sphere \(D_-^0-D_+^0\) has negative principal order-zero symbol \(-1/R\). Curvature is positive, so \(P\) is positive to leading order and the physical ladder for \(B\) is negative.

The derivation is local and uses only the homogeneous boundary symbol expansion to degree minus one. Boundary data on the remote exterior boundary affect only smoothing terms. The subprincipal zero assertion refers to the invariant half-density subprincipal symbol of \(P\), and hence holds also for the meridional half-density calculations below.

In particular, \(P\) is positive modulo a compact bounded operator. To see this without a sharp constant in Gårding, choose a finite partition \(\sum_i\chi_i^2=1\) on coordinate patches. The nonnegative principal symbol is locally a sum of squares of smooth homogeneous degree-one-half real symbols: near a degenerate latitude use (11), the smooth signed square root of \(\kappa_s(s)= (s-s_j)^{2m_j} a(s)\), and the positive square root of \(\kappa_\theta\); away from these latitudes the curvature form is positive definite and has a smooth positive matrix square root. Multiply by \(\chi_i\) and smoothly cut off near \(\xi=0\). Quantize each such symbol as a symmetric half-density Weyl operator \(C_{i,\ell}\) of order one-half. The square \(C_{i,\ell}^*C_{i,\ell}\) has the claimed squared principal symbol and zero order-zero symbol, because the Weyl bracket of a real scalar symbol with itself vanishes. Cutoff and chart changes can be made by symmetric multiplication and extension, so the invariant subprincipal is zero. Hence
\[
 P=\sum_{i,\ell}C_{i,\ell}^*C_{i,\ell}+R_{-1}
 \quad\text{on smooth functions},\qquad R_{-1}\in\Psi^{-1}.
 \tag{12}
\]
The remainder extends to a compact bounded self-adjoint operator on boundary \(L^2\). This gives a lower bound \(P\ge-CI\) on the core and hence on its self-adjoint closure. It also proves that any weak-null normalized sequence in its graph with bounded energy has nonnegative limiting energy, since the compact term tends to zero.

## 4. Rotation sectors and high-mode localization estimates

All operators in (6) are rotation-invariant. The normalized boundary Hilbert space is the orthogonal sum of angular sectors with Fourier dependence \(e^{ik\theta}\), \(k\in\mathbb Z\). The same holds for \(P\) and \(M_v\) because the latter is axisymmetric. It is enough to classify essential spectrum of \(P-M_v=-(B+M_v)\). The self-adjoint operator in the \(k\)-th sector will be denoted \(P_k\) when \(v=0\). Smooth projected functions are a core of each sector: the bounded orthogonal Fourier projections commute with the operator on the full core and thus with its closure.

Each fixed sector has compact resolvent. Here are precise coercive estimates, also needed for high sectors. Away from the finitely many parabolic latitudes the principal symbol is bounded below by \(c|\xi|\) on a compact subpatch. Near any parabolic latitude use the two-coordinate local chart \(s,\theta\), with half-density multiplication by \(r(s)^{1/2}\) for the measure \(ds\,d\theta\). The principal symbol in (11) controls \(|\xi_s|-C|\xi_\theta|\): if \(|\xi_s|\ge|\xi_\theta|\), the second term in (11) gives a fixed multiple of \(|\xi_s|\); otherwise the proposed lower bound can be made nonpositive. Equivalently choose a smooth first-order positive meridional symbol lower bound \(c\langle\xi_s\rangle-C\langle\xi_\theta\rangle\) locally. Sharp Gårding in order one gives the corresponding form lower bound, up to a fixed \(L^2\)-bounded error. A finite smooth partition \(\sum_i\chi_i^2=1\), with axisymmetric functions separating degenerate neighborhoods and the other patches, has the order-minus-one IMS remainder
\[
 \sum_i\chi_i P\chi_i-P
 =-\tfrac12\sum_i[\chi_i,[\chi_i,P]]
\]
on smooth functions, bounded on \(L^2\). (The sign is immaterial to estimates.) Consequently for a fixed Fourier sector \(|k|\), bounded form energy controls the local \(H^{1/2}\) meridional norm and the usual \(H^{1/2}\) norms away from the parabolic circles, with a constant allowed to depend on \(|k|\); angular regularity is already fixed by the sector. Compact local Sobolev embeddings and finite charts give compactness of its form domain embedding, and hence compact resolvent. This reasoning extends the estimates from the smooth core to the closed quadratic form by lower semiboundedness from (12). The same conclusion holds for the bounded potential perturbation.

We next establish quantitative localization for an arbitrary sequence of unit sector vectors \(u_k\), \(|k|\to\infty\), with \(\langle P_k u_k,u_k\rangle\le C\), in the form domain. Fix disjoint small meridian charts centered at the zeros \(s_j\), and smooth axisymmetric cutoffs with squares summing to one and supported there or in the strictly convex complement. The same IMS identity, local lower bounds, and global semibound show:
(i) the total energy of each localized piece is bounded above;
(ii) the squared norm on the complement is \(O(|k|^{-1})\), because there the local form satisfies a lower bound \(c|k|\|\chi u_k\|^2-C\|\chi u_k\|^2\). To verify this near either pole as well, the angular generator \(-i\partial_\theta\) is a smooth global first-order vector field, bounded from \(H^{1/2}\) to \(H^{-1/2}\); ellipticity of the strictly convex localized principal symbol controls \(H^{1/2}\), and its restriction to an angular sector controls \(|k|\|\chi u_k\|^2\). One can also use the exact spectral inequality \(-\Delta_\Sigma\ge k^2/r_{\max}^2\) on the \(k\)-sector from the energy form, with square roots and the sector invariance.

For a localized piece \(f_k\) in the \(j\)-th chart identify its meridional half-density with \(L^2(ds)\) by extracting \(e^{ik\theta}/\sqrt{2\pi r(s)}\). Set \(h=1/|k|\), \(x=s-s_j\). The principal high angular Weyl symbol is
\[
 h^{-1}a_j(x,\eta)
 =h^{-1}\,\frac{\kappa_s(s)/r(s)^2+\kappa_\theta(s)\eta^2}
                  {\sqrt{r(s)^{-2}+\eta^2}},
 \qquad \eta=h\xi_s .
 \tag{13}
\]
This follows by evaluating the classical homogeneous principal at \(\xi_\theta=k\). The rotationally invariant local Weyl calculus on \(\mathbb R\times S^1\) restricts exactly to Fourier mode \(k\) in the second variable; smoothing terms between separated patches become \(O(|k|^{-N})\) for every \(N\). More explicitly, in product coordinates a rotation-invariant kernel depends on \(\theta-\theta'\); taking its Fourier coefficient yields the one-dimensional Weyl quantization with symbol evaluated at integer \(k\). A local classical symbol can be chosen smooth in \(\xi_\theta\) with the same homogeneous terms and toroidal restriction modulo smoothing, using periodic kernel localization. The half-density subprincipal cancellation in §3 means that the remaining sector symbol is order minus one, with norm \(O(h)\) on a fixed meridian chart; each derivative in \(\xi_s\) improves the high-\(|k|\) bound, and in semiclassical variables it is \(h S^{-1}\). Spatially separated errors have rapid angular decay by smoothness of their kernel. These facts also justify use of uniform local semiclassical Gårding in the next estimate.

There is a fixed \(c>0\) such that on this chart, all \(\eta\in\mathbb R\),
\[
 a_j(x,\eta)\ \ge\
 c\left(x^{2m_j}+\frac{\eta^2}{\sqrt{1+\eta^2}}\right).
 \tag{14}
\]
Indeed \(r\) is bounded above and below; \(\kappa_\theta\) bounded below gives the second term, while for \(|\eta|\le1\) the \(\kappa_s\) term controls \(x^{2m_j}\). For \(|\eta|\ge1\) the already controlled second term is bounded below by a positive constant and also controls the bounded \(x^{2m_j}\). Use a smooth extension of the local coefficients to a slightly larger compact coordinate interval satisfying the same inequality on the support of \(f_k\); outside extend \(x^{2m_j}\) by a bounded positive cutoff equal to it on that support. Uniform sharp Gårding for the nonnegative order-one semiclassical difference of symbols gives
\[
 \int x^{2m_j}|f_k(x)|^2dx+
 \left\langle\frac{(hD_x)^2}{\sqrt{1+(hD_x)^2}}f_k,f_k\right\rangle
 \le C h.
 \tag{15}
\]
Here \(D_x=-i\partial_x\), and the second term is an exact Fourier multiplier. For justification of the constants, the Gårding error for \(a_j-c(x^{2m_j}+g(\eta))\) is \(O(h)\) in \(L^2\) for a nonnegative order-one symbol in the usual semiclassical sharp Gårding inequality; in standard order-one classes one may state the remainder as \(O(h)\|f\|^2\) because the form loss is order zero. After multiplying by \(h^{-1}\), this error is uniformly bounded, which is sufficient in (15). For a compactly supported spatial localization the symbol inequality only needed on a larger chart can be extended globally by adding nonnegative cutoffs of position; the off-chart effect is smoothing with rapidly decaying angular coefficients. The compact and IMS errors above are uniformly bounded. No quantitative spectral-gap estimate has been assumed in (15).

## 5. Quadratic latitudes: exact oscillator limit

Suppose \(m_j=1\). For each localized piece \(f_k\), make the unitary rescaling \(x=\sqrt h\,y\), \(F_k(y)=h^{1/4} f_k(\sqrt h\,y)\), extended by zero outside the meridian chart. The estimate (15) becomes
\[
 \int y^2|F_k|^2\,dy+
 \int\frac{\zeta^2}{\sqrt{1+h\zeta^2}}
               |\widehat{F_k}(\zeta)|^2\,d\zeta\le C.
 \tag{16}
\]
In particular the Fourier weight is at least \(c|\zeta|\) for \(|\zeta|\ge1\), uniformly for \(h\le1\). Thus these vectors form a precompact subset of \(L^2(\mathbb R)\): the position moment controls spatial tails, and the uniform \(H^{1/2}\) bound gives compactness on each finite interval by Rellich. For completeness one may use a fixed smooth spatial cutoff and the fractional Sobolev product estimate, then send its radius to infinity using the moment bound.

For each fixed Schwartz test \(\phi\) in the \(y\)-variable, insert the rescaled wave packet \(\phi_k(x)=h^{-1/4}\phi(x/\sqrt h)\) with a smoothly supported cutoff equal to one near the latitude, and restore the angular Fourier factor. In this rescaling, the symbol (13), to leading order, is ordinary Weyl quantization at parameter one of
\[
 h^{-1}a_j(\sqrt h\,y,\sqrt h\,\zeta)
 \longrightarrow \frac{a_j^{\rm curv}}{r_j}y^2
               +\kappa_{\theta,j}r_j\,\zeta^2,
 \tag{17}
\]
where \(a_j^{\rm curv}=a_j\) in the curvature hypothesis and \(r_j=r(s_j)\). In (13) the notation \(a_j(x,\eta)\) denotes the local symbol, not this scalar curvature coefficient. The resulting test convergence holds in \(L^2\), including outside the rescaled chart:
\[
 \|P_k\phi_k-\big(\mathcal H_j\phi\big)_k\|_2\longrightarrow0,\quad
 \mathcal H_j=\frac{a_j^{\rm curv}}{r_j}y^2+
                         \kappa_{\theta,j}r_jD_y^2 .
 \tag{18}
\]
Here and below restoration of the angular sector and cutoff is included in \((\cdot)_k\).

We include details of this standard rescaled-symbol limit. In a compactly supported meridian chart, the smooth symbol \(a_j(x,\eta)\) is \(O(x^2+\eta^2)\) on its support for all \(\eta\) (for large \(\eta\) it grows only linearly). Its first derivatives vanish at \((0,0)\) and are bounded by \(C(|x|+|\eta|)\) for bounded \(x\), all \(\eta\). Higher derivatives have polynomial bounds of order at most two uniformly on the support. After the parabolic rescaling and cutoff, \(h^{-1}a_j(\sqrt h\,y,\sqrt h\,\zeta)\) and all its derivatives therefore have fixed polynomial bounds in \((y,\zeta)\), independent of \(h\le1\); derivative factors of \(\sqrt h\) offset the prefactor when there are at least two derivatives. For zero and first derivatives use the explicit vanishing bounds. It converges with all derivatives on compact sets to (17). Weyl quantization of such uniformly polynomially bounded symbols on a fixed Schwartz test converges strongly in \(L^2\) by integration by parts in the usual oscillatory kernel: for each desired decay power of output \(y\), use powers of \(1-\partial_\zeta^2\) to gain decay in \(y-y'\), and powers of \(1-\partial_{y'}^2\) to gain decay in \(\zeta\), absorbing uniform symbol derivative polynomial bounds against the Schwartz test. Then dominated convergence applies. Cutoffs at distance fixed in the original meridian become cutoffs tending to infinity in \(y\), and their missing Schwartz tails are negligible with every polynomial weight. The sector order-minus-one term in §4 has \(O(h)\) norm and off-chart terms are smoothing in the angular coordinate, hence also tend to zero. This proves (18). The bounded potential similarly acts on these localized tests as its fixed value \(v(s_j)\) in the \(L^2\) limit.

The oscillator \(\mathcal H_j\) is the positive one-dimensional harmonic oscillator, whose eigenvalues are
\[
 \omega_j(2\ell+1),\qquad
 \omega_j=\sqrt{(a_j^{\rm curv}/r_j)(\kappa_{\theta,j}r_j)}
          =\sqrt{a_j^{\rm curv}\kappa_{\theta,j}},
 \tag{19}
\]
with Schwartz Hermite eigenfunctions. This is the reason the latitude radius cancels from the exact answer. Using their rescaled tests as unit vectors, (18) gives \(P_k-M_v\) quasimodes at energies \(\omega_j(2\ell+1)-v(s_j)\). Fourier sectors with distinct \(k\) are orthogonal, giving singular Weyl sequences for the full boundary operator. These prove the ladder inclusions.

For the converse when all zeros are quadratic, let \(E\in\mathbb R\) be an essential point of \(P-M_v\). It is enough to consider a sequence of normalized vectors \(u_k\) in sectors \(|k|\to\infty\) with \(\|(P_k-M_v-E)u_k\|\to0\). To justify this reduction, the direct sum of the finitely many sectors \(|k|\le K\) has compact resolvent for each fixed \(K\). If all sufficiently large sectors have spectral distance from \(E\) bounded below by some positive number, their resolvents at \(E\) are uniformly bounded; then only the finite low sectors could contribute, so \(E\) is not essential. Otherwise select the claimed sequence by the spectral theorem, using exact or approximate eigenvectors in sectors whose distance tends to zero. Its energies \(\langle P_k u_k,u_k\rangle\) are bounded. By (15)–(16), along a subsequence all the finitely many localized and rescaled pieces converge strongly in \(L^2\), and by complement mass vanishing their squared limiting norms sum to one. Choose a nonzero limit \(F_j\). Pairing the quasimode identity with the rescaled tests of §5, using self-adjointness and (18), gives
\[
 (\mathcal H_j-v(s_j)-E)F_j=0
\]
in distributions against all Schwartz tests. The cutoff defining \(f_k\) can be taken equal to one on a smaller fixed chart; differences of rescaled test tails are negligible, as are the \(L^2\) tails of their transformed images by (18). Thus the pairing indeed extracts the \(j\)-th limit. Since the oscillator is essentially self-adjoint on Schwartz functions, this is an \(L^2\) eigenfunction in its domain. Formula (19) therefore exhausts the possible \(E\), proving (1) after the sign flip and (7).

## 6. Higher finite-type latitudes: half-lines

Suppose \(\kappa_s(s_j+x)=a_j^{\rm curv}x^{2m}(1+O(x))\) with \(m\ge2\). Fix a desired nonnegative energy \(L\) for \(P\), first \(L>0\). For \(h=1/|k|\), set
\[
 x_h=(L r_j/a_j^{\rm curv})^{1/(2m)} h^{1/(2m)},\qquad
 w_h=h^\beta,\quad \frac1{2m}<\beta<\frac12 .
\]
Take a fixed smooth compactly supported unit test \(\phi\) and the normalized localized packet \(f_k(x)=w_h^{-1/2}\phi((x-x_h)/w_h)\) in angular mode \(k\). Then \(w_h/x_h\to0\), and directly from (13),
\[
 \|(P_k-L)f_k\|_2\to0.
 \tag{20}
\]
To verify the full operator claim, use the unitary coordinate \(x=x_h+w_hy\), under which the sector Weyl symbol is
\[
 h^{-1} a_j(x_h+w_h y,\ (h/w_h)\zeta).
\]
Its positional term tends to \(L\) on every compact \((y,\zeta)\) set, since \(x_h^{2m}/h=Lr_j/a_j^{\rm curv}\) and \(w_h/x_h\to0\); its momentum contribution is \(O(h/w_h^2)\zeta^2=o(1)\) there. The denominator is bounded below and converges to \(r_j^{-1}\). After a fixed-chart cutoff there are uniform polynomial bounds for every derivative: the position term is bounded by a fixed polynomial \(C(1+|y|^{2m})\), since \(x_h^{2m}/h=O(1)\), \(w_h^{2m}/h\le C\), and \(\kappa_s=x^{2m}\) times a smooth factor; its derivatives in \(y\) have the same bound by the chain rule. The momentum term is bounded by \(C(h/w_h^2)\zeta^2\), with the analogous polynomial derivative bounds since \(h/w_h\le1\). Smooth denominator and coefficient derivatives give only uniform factors. These bounds also hold on the spatial cutoff transition, by the same estimates; its derivatives bring factors \(w_h\). Thus the rescaled-symbol argument of (18) proves (20), including norm convergence and off-chart smoothing errors. When \(L=0\), center the packet at zero and use the same \(w_h\): both \(w_h^{2m}/h\to0\) and \(h/w_h^2\to0\), so the proof applies with limiting zero. The potential acts as \(v(s_j)\) on these packets. Therefore every \(E=L-v(s_j)\), \(L\ge0\), is essential for \(P-M_v\) by orthogonal angular sectors.

At \(V=0\), the positivity modulo compact in (12) excludes any negative essential point. Indeed a singular Weyl sequence for a negative real energy would have expectation tending to that negative value, while its compact remainder tends to zero and the sum-of-squares expectation is nonnegative. Thus a single higher-order latitude gives exactly \([0,\infty)\) for \(P\), or (2) after the sign flip. Below we extend the converse to the full axisymmetric-potential formula.

## 7. Converse with mixed orders and axisymmetric potential

Let \(E\) be essential for \(P-M_v\), and select the high-sector approximate eigenvectors \(u_k\) as in §5. We need localize their equation with an error tending to zero, not just bounded. For a fixed smooth axisymmetric cutoff \(\chi(s)\) with derivative supported away from all parabolic latitudes, show
\[
 \|[P,\chi]u_k\|_2\longrightarrow0 .
 \tag{21}
\]
The commutator is order zero, and its principal support lies over the support of \(\chi'\), a strictly convex compact region disjoint from the degenerate latitudes. Choose an axisymmetric cutoff \(\widetilde\chi=1\) on a neighborhood of this derivative support, with support away from the zero latitudes. Then \([P,\chi](1-\widetilde\chi)\) is order minus one (in fact smoothing after suitable separated supports), hence compact. The \(u_k\) are weak-null by angular orthogonality, so this part tends to zero. For the other part, \([P,\chi]\) is bounded and \(\|\widetilde\chi u_k\|=O(h^{1/2})\) by §4. This proves (21). The same holds using any cutoff constant near each zero and varying only in the complement.

At least one latitude's localized piece has norm bounded away from zero along a subsequence, since the total complement mass vanishes. Choose this latitude \(j\) and a fixed cutoff \(\chi_j=1\) near it, supported in a small chart disjoint from other zero latitudes, with derivative strictly away from the zeros. By (21) its normalized localized vectors \(w_k\) satisfy \(\|(P-M_v-E)w_k\|\to0\). Their mass tends to one in every fixed smaller neighborhood of \(s_j\) by the localization estimate on each complementary strictly convex region. Therefore \(\|(M_v-v(s_j))w_k\|\to0\) by continuity of \(v\). Consequently
\[
 (P-(E+v(s_j)))w_k\to0,\qquad \|w_k\|=1,\quad w_k\rightharpoonup0.
\]
The positivity modulo compact implies \(E+v(s_j)\ge0\). If \(m_j\ge2\) this places \(E\) in the half-line already constructed. If \(m_j=1\), apply (16)–(19) to these localized vectors, giving \(E+v(s_j)=\omega_j(2\ell+1)\) for some \(\ell\). This exhausts all possibilities. If there are no degenerate latitudes, the same localization estimate on the entire compact surface rules out any high-sector finite-energy quasimode, and the fixed-sector compactness gives no essential spectrum (also directly [CPP]). We have proved (3).

The positivity argument on local vectors is justified for vectors in the operator domain, since multiplication by smooth cutoff preserves it: on the smooth core, \(P\chi=\chi P+[P,\chi]\) with bounded order-zero commutator; closure and core approximation then imply the assertion. Equation (12) gives a lower bound on these domain vectors by core approximation even if the individual order-one-half maps are initially defined only on smooth functions.

## 8. Explicit smooth examples

For (4), the generating branch is \(r(z)=\sqrt{1-z^4}\), \(-1<z<1\). Its first two derivatives for \(r>0\) are
\[
 r'=-2z^3(1-z^4)^{-1/2},\quad
 r''=-6z^2(1-z^4)^{-1/2}-4z^6(1-z^4)^{-3/2}.
\]
The outward curvatures in this graph are
\[
 \kappa_s=-r''/(1+r'^2)^{3/2},\qquad
 \kappa_\theta=1/(r\sqrt{1+r'^2}).
\]
The second is strictly positive and the first strictly positive except at \(z=0\). At each pole use the smooth graph \(z=\pm(1-r^2)^{1/4}\) over the horizontal plane, with curvature \(1/2\) there; this proves smoothness and strict convexity locally at the poles. The defining function \(r^2+z^4\) is smooth with nonzero gradient on its level one, convex, and the body is convex. Around the equator \(s=z+O(z^7)\), \(r=1+O(s^4)\), \(\kappa_\theta=1+O(s^4)\), and \(\kappa_s=6s^2+O(s^6)\). Thus \(\omega=\sqrt6\), yielding (5). The surface has no cylindrical open subset by strict positivity of meridian curvature off the unique equator.

For \(r(z)=\sqrt{1-z^{2m+2}}\) with \(m\ge2\), the same derivatives give \(\kappa_s(s)=(m+1)(2m+1)s^{2m}(1+o(1))\) at the unique equator, positive elsewhere, while \(\kappa_\theta(0)=1\) and the poles have strictly positive smooth curvature \(1/(m+1)\). Thus (2) holds and again there is no cylinder patch.

Scaling the domain by \(R>0\) scales the entire spectrum by \(R^{-2}\), as agrees with the scalar \(\omega\) formula. A bounded smooth potential with constant averaged equatorial trace shifts the ladder by that constant. For multiple finite-type latitudes formula (3) depends only on local curvature jets and averaged trace at those circles, even though the full discrete spectrum away from the essential set depends on the entire geometry.

## 9. Limits and audit scope

This result is restricted to rotationally invariant settings with smooth convex interfaces and finitely many finite-type parabolic latitudes. It does not infer a general essential spectrum classification for arbitrary nonconvex or non-axisymmetric surfaces, or claim any spectral type inside the essential set. In particular a discrete set of essential points need not consist of isolated eigenvalues of infinite multiplicity of the full transmission operator; limits of discrete eigenvalues are allowed. The theorem identifies the spectral set exactly, in Fredholm essential-spectrum sense.

Primary exact CPP/P26 scope as above. Current, own and independent cold gates are recorded below.

### Independent gates (no mathematical edits)
- Own canonical main 2a95753c1d284ddf727e8883e9f018033130c55e and nontruncated recursive Analysis (4,284), Functional-Analysis (351), Mathematical-Physics (3,746), Spectral-Theory (88) subtrees: all semantic path aliases metamaterial, indefinite Laplacian, Cacciapuoti, parabolic interface, BoutetGrigis match only the distinct planar parent. That planar parent is now published, immutable https://github.com/blakestone-x/math/blob/2a95753c1d284ddf727e8883e9f018033130c55e/Mathematical-Physics/CacciapuotiPankrashkinPosilicano-NearCriticalPlanarIndefiniteLaplacian-ExactInterfaceSpectralDensity-PotentialEssentialSpectrum-20270102/proof.md (proof blob 498b7c993ad826c0e9252b426a8986ab54c3ac2b), and supplies the analogous normalized Poisson/Fredholm argument in dimension two. No first critical self-adjointness claim.
- Fresh direct targeted external 2027-01-02 16:10 UTC and two independent native statement-only rankings 16:12 UTC over AIRR 5,406 live records / WRS 14,045 complete cached records (WRS live HTTP403): no matching exact finite-type curvature ladder or arbitrary axisymmetric trace formula. Actual Pankrashkin 2611.36111 critical cylindrical half-line and CPP strict convex/flat-patch prior credited. Curved-strip metamaterial critical zero and fixed high energy interface asymptotics distinct. Scoped GREEN, not absolute priority.
- Discovery independent cold HARD at 34,903 bytes: half-density Riccati parity, signed square roots and order-minus-one remainder, angular-sector compactness, high-mode Gårding, compact rescaled moments/Fourier weight, uniform polynomial rescaled test limits, higher-type packets and mixed localized commutator, exact explicit oscillator constant all independently reconstructed.
- Prior independent cold HARD at same 34,903 bytes: graph Fredholm, potential half-weight and sign, normalized Weyl subprincipal cancellation, sector form compactness, localization and Hermite strong test convergence, higher-type packet limits and potential localization all independently reconstructed. Actual CPP v3 printed p10 Lemma 9 reopened and exactly confirms essential self-adjointness of every symmetric first-order classical boundary pseudodifferential operator, no ellipticity requirement.

- Root independent cold HARD at 37,202 bytes: actual normalized boundary graph/Fredholm proof, normal-reversal Weyl Riccati parity through order minus one and symmetric normalization, sum of squares positivity modulo compact, fixed-sector compactness and uniform high-mode Gårding, rescaled Schwartz norm convergence, exact oscillator and converse, higher-order packets and explicit r²+z⁴ curvature all reconstructed. All three independent mathematical gates complete. No mathematical edits after these audits. Ready for repository release.
