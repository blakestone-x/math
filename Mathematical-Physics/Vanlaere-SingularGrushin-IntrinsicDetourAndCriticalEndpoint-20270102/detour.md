# The Euclidean-distance conjecture for higher-dimensional singular Grushin observability is false: an intrinsic Agmon obstruction on smooth detour domains

## Abstract

The conjecture following Theorem 1.3 of Vanlaere's *Observability properties of the singular Grushin equation* (arXiv:2602.08044v2, September 2026) asserts that for the critical Grushin heat equation with an interior inverse-square singularity, the minimal observability time from any tensorized open observation region is the squared Euclidean distance of the region from the singularity divided by \(4(1+\nu)\). Under the stated higher-dimensional hypotheses the transverse domain is an arbitrary bounded connected smooth domain containing the origin; star-shapedness is not required. We prove a stronger necessary time expressed in the **intrinsic Agmon path distance inside the transverse domain**, and show this distance can be arbitrarily larger than the ambient radial value. Smooth connected helical detour domains contained in one fixed bounded box have a fixed origin ball, fixed observation ball, and fixed Euclidean distance, but their minimal observability times tend to infinity. This disproves the literal conjecture on its unrestricted domain class. The proof uses the standard localized ground-oscillator trial and an intrinsic-distance cutoff Agmon identity. We do not assert sufficiency of the intrinsic time or disprove the conjecture on star-shaped domains.

## 1. Exact source conjecture and formulation

Let \(d\ge3\), let \(U\subset\mathbb R^d\) be a bounded connected smooth domain containing \(0\), let \(\nu>0\), and set
\[
 c_\nu=\nu^2-\frac{(d-2)^2}{4}.
\]
Let \(Y=\mathbb S^1\) with its ordinary circle Laplacian; it is a compact connected Riemannian manifold without boundary. Consider the Dirichlet critical singular Grushin heat equation on \(U\times Y\),
\[
 \partial_t f-\Delta_x f-|x|^2\Delta_y f
                  +\frac{c_\nu}{|x|^2}f=0.
 \tag{1}
\]
Use the Friedrichs form realization, precisely the higher-dimensional interior singular setting of Vanlaere [1, §1.1 assumption H2 and §2.1], not the separate one-dimensional transmitting realization of Morancey. Let \(W\Subset U\) be any nonempty open observation set with \(0\notin\overline W\), and observe on \(\omega=W\times Y\). Define
\[
 T_U(W)=\inf\left\{T>0:
  \exists C_T<\infty\ \ 
   \|f(T)\|_{L^2(U\times Y)}^2
    \le C_T\int_0^T\|f(t)\|_{L^2(W\times Y)}^2dt
   \text{ for every initial datum}\right\},
 \tag{2}
\]
with \(+\infty\) if the set is empty.

The actual source [1, arXiv:2602.08044v2] Theorem 1.3, printed pp.3–4, proves
\[
 T_U(W)\ \ge\ \frac{\operatorname{dist}(0,W)^2}{4(1+\nu)}
\]
and proves an upper bound under a surrounding-ring condition. Immediately after that theorem the author explicitly conjectures equality with this lower bound for any open observation set in its domain class. The higher-dimensional hypothesis H2 is only \(0\in\Omega_x\), \(d_x\ge3\), where the transverse domain is bounded and smooth. No star-shapedness, convexity, or straight-path condition is imposed. Choosing \(Y=\mathbb S^1\) avoids any product-boundary corner issue. The distance in the conjecture is the Euclidean one; this is further explicit in [1, equation (12) and the radial calculation on printed p.6], where the ambient Agmon distance is defined on \(\mathbb R^{2d_x}\) and the radius calculation gives \(|x|^2/2\). We distinguish this **ambient** distance from the path distance restricted to \(U\). Section 3.1 of [1] motivates removing the observation-ring restriction in particular on a ball; the literal conjectural equality stated after Theorem 1.3 is not so restricted. A subsequent result by the same author, [5, arXiv:2611.19661v1, Theorem 1.2], directly proves the equality for arbitrary open transverse observation sets on the unit ball cylinder (with more singular Hardy parameters allowed), and its Theorem 1.3 establishes arbitrary-time subcritical control on that ball class. We explicitly credit that November 2026 result. Our examples are non-star-shaped domains, not balls, and do not contradict the subsequent theorem. We credit [1] for its ambient lower bound, its ring upper bound, and the underlying Agmon method. Neither of its proved assertions is questioned.

For \(x,x'\in U\), define the intrinsic weighted path distance
\[
 D_U(x,x')=\inf_{\substack{\gamma:[0,1]\to U\ {\rm piecewise}\ C^1\\
                           \gamma(0)=x,\ \gamma(1)=x'}}
                    \int_0^1|\gamma(t)|\,|\gamma'(t)|\,dt .
 \tag{3}
\]
For subsets of \(U\) take the infimum over both endpoints, in particular \(D_U(0,W)=\inf_{x\in W}D_U(0,x)\). The domain is connected and open, hence any two points can be joined by a piecewise-linear path inside it; all such distances between points are finite. The weight vanishes at one point only, but that does not impede the elementary path arguments below.

**Theorem 1 (intrinsic necessary time).** In the exact class (1)–(2), for every \(U,W,\nu\) as above,
\[
 \boxed{\qquad T_U(W)\ge \frac{D_U(0,W)}{2(1+\nu)} .\qquad}
 \tag{4}
\]
The same proof applies for any compact connected \(Y\) with Laplacian frequencies tending to infinity and the observation containing all of \(Y\); we use the fixed circle for explicit examples.

The ambient-path distance is \(|x|^2/2\): the lower estimate
\(\int |\gamma||\gamma'|\ge |\gamma(1)|^2/2\) follows from the absolute derivative of \(|\gamma|^2/2\) along the path starting at zero, and equality is attained by the straight radial segment in \(\mathbb R^d\). Thus \(D_U(0,x)\ge |x|^2/2\), with equality if that radial segment lies in \(U\). Formula (4) therefore contains the source's preceding Euclidean lower bound. For non-star-shaped \(U\) the inequality may be strict.

**Theorem 2 (counterexamples with bounded exterior geometry).** Fix \(d=3\) and any \(\nu>0\). There is a sequence of smooth bounded connected domains \(U_N\) in a single fixed bounded box, all containing the same ball about zero and the same fixed observation ball \(W\Subset U_N\), such that
\[
 T_{U_N}(W)\ge c_\nu N\longrightarrow+\infty .
 \tag{5}
\]
In particular the Euclidean-distance expression in [1]'s conjecture is a fixed finite number on this sequence, whereas the actual minimal times have no finite uniform bound. The same construction works in every \(d\ge3\). We do not claim that each individual minimal time is finite; inequality (5) includes the possibility of infinite minimal time, which would only strengthen the counterexample. The domains and observation region satisfy all the stated smoothness and geometric assumptions of the literal conjecture.

## 2. Transverse high-frequency ground trial

Taking the Fourier mode \(e^{iny}\) on the circle, \(q=|n|\to\infty\), the selfadjoint transverse operator in (1) is
\[
 A_q=-\Delta_x+\frac{c_\nu}{|x|^2}+q^2|x|^2
 \quad\text{on }U,\quad\text{Dirichlet form on }H^1_0(U).
 \tag{6}
\]
By the \(d\ge3\) Hardy inequality with \(H=(d-2)^2/4>0\), as in [1, (2)–(3)],
\[
 \int_U\left(|\nabla u|^2+
               \frac{c_\nu}{|x|^2}|u|^2\right)dx
 \ge \min(1,\nu^2/H)\int_U|\nabla u|^2 dx.
\]
The upper form bound also follows from Hardy and the bounded multiplier \(q^2|x|^2\) for each fixed \(q\). Thus the form is closed and nonnegative, with compact form embedding and compact resolvent on this bounded domain. It has normalized ground eigenfunctions \(u_q\) with ground eigenvalue \(\lambda_q>0\), and the product data \(u_q(x)e^{iny}\) give the exact separated heat eigenmode needed to test (2).

We need only the upper bound
\[
 \lambda_q\le 2(1+\nu)q+o(q).
 \tag{7}
\]
It follows from the usual local singular harmonic oscillator trial, and we give the direct calculation. Set
\[
 \alpha=\nu-\frac{d-2}{2},\qquad
 v_q(x)=|x|^\alpha e^{-q|x|^2/2}.
\]
For \(r=|x|>0\), the radial Laplacian gives
\(\alpha(\alpha+d-2)=c_\nu\), and
\[
 (-\Delta+c_\nu/r^2+q^2r^2)v_q
       =q(2\alpha+d)v_q=2q(1+\nu)v_q .
 \tag{8}
\]
Near zero, \(v_q\in H^1_{\mathrm{loc}}\) and \(r^{-1}v_q\in L^2_{\mathrm{loc}}\): the potentially worst radial integrand is \(r^{d-1+2\alpha-2}=r^{2\nu-1}\), integrable for \(\nu>0\). Thus the weak equation (8) extends across the origin. For example integrate by parts away from a ball of radius \(\epsilon\); the boundary term against a fixed smooth test is bounded by a constant times \(\epsilon^{\alpha+d-2}+\epsilon^{\alpha+d}\), which tends to zero since \(\alpha+d-2=\nu+(d-2)/2>0\). The potential form terms are legitimate by the preceding integrability and Hardy. The same identity extends to compactly supported \(H^1\) test functions by form continuity.

Choose a fixed real smooth radial cutoff \(\chi_0\) equal to one near zero and supported in a ball compactly contained in \(U\). The trial \(\chi_0 v_q\) belongs to \(H^1_0(U)\). Testing the weak equation (8) with \(\chi_0^2 v_q\) and expanding the gradient gives the exact identity
\[
 \mathfrak a_q[\chi_0v_q]
  =2q(1+\nu)\|\chi_0 v_q\|_2^2+
                          \int|\nabla\chi_0|^2 |v_q|^2dx ,
 \tag{9}
\]
where \(\mathfrak a_q\) is the form of (6). The numerator correction is \(O(e^{-cq})\) because the derivative cutoff is supported at a fixed positive radius (the power of \(r\) is bounded there). The norm denominator is at least \(c q^{-(\nu+1)}\) for all large \(q\), by integrating the radial mass \(r^{2\nu+1}e^{-q r^2}\) on \(0<r<q^{-1/2}\) where the cutoff is one. The min–max principle therefore gives (7), even with an exponentially small error times a fixed power of \(q\). We do not need a full eigenvalue asymptotic, or any new singular oscillator theorem, for this step.

## 3. Intrinsic weight and Agmon estimate

Fix \(r_0>0\) small enough that \(\overline{B(0,r_0)}\subset U\) and the ball is disjoint from \(\overline W\). Define
\[
 d_{r_0}(x)=D_U(B(0,r_0),x),\qquad
 \Phi(x)=(1-\eta)\min\{d_{r_0}(x),M\},
 \quad 0<\eta<1,
 \tag{10}
\]
where \(M>D_U(0,W)+1\) is fixed and finite. This is a bounded weight. We verify the local derivative estimate without supposing any global bi-Lipschitz control of \(U\).

For two nearby points \(x,x'\) in a small ball compactly contained in \(U\), concatenating a path to one point with the straight segment to the other gives
\[
 |d_{r_0}(x)-d_{r_0}(x')|
 \le \left(\sup_{z\in[x,x']} |z|\right)|x-x'|.
\]
Thus \(d_{r_0}\) is locally Lipschitz and has \(|\nabla d_{r_0}(x)|\le |x|\) almost everywhere, by the local difference bound and Rademacher's theorem. Truncation in (10) preserves this local bound. Because \(U\) is bounded, \(\Phi\) and its distributional first derivatives are bounded, i.e. \(\Phi\in W^{1,\infty}(U)\), whether or not it is globally Lipschitz in the ambient Euclidean metric. In particular
\[
 |\nabla\Phi|\le(1-\eta)|x|\quad\text{a.e.},\qquad
 \Phi=0\text{ on }B(0,r_0).
 \tag{11}
\]
For each fixed \(q\), multiplication by \(e^{q\Phi}\) is a bounded Sobolev multiplier preserving the Dirichlet \(H^1_0(U)\) form domain. This follows from the bounded function and derivative product rule and density of compactly supported smooth approximations in \(H^1_0\); for a compactly supported \(H^1\) product it may first be approximated locally by smooth functions. Hardy then gives the full singular form continuity. No smoothness of a distance geodesic or uniqueness of minimizers is needed.

The observation distance in (10) differs from (3) only by the first small radial segment. For \(z\in B(0,r_0)\), the radial segment from zero to \(z\) lies in \(U\) and has weighted length \(|z|^2/2\le r_0^2/2\). Concatenating with paths starting at \(z\), then taking infima, gives
\[
 D_U(B(0,r_0),W)\ge D_U(0,W)-r_0^2/2.
\]
Conversely \(D_U(B(0,r_0),W)\le D_U(0,W)\) since the ball contains zero. Thus the cap in (10) does not truncate the infimum over \(W\) by the choice of \(M\), and
\[
 \inf_{x\in W}\Phi(x)
  =(1-\eta)D_U(B(0,r_0),W)
  \ge (1-\eta)(D_U(0,W)-r_0^2/2).
 \tag{12}
\]

Choose a smooth real radial cutoff \(\chi\) equal to zero on \(B(0,r_0/2)\) and equal to one for \(r\ge r_0\). Arrange its derivative support inside \(B(0,r_0)\), so \(\Phi=0\) there and \(\nabla\Phi=0\) almost everywhere there. Test the eigenfunction equation \(A_q u_q=\lambda_q u_q\) with \(\chi^2e^{2q\Phi}\overline{u_q}\), or its equivalent sesquilinear form pairing, and take real parts. The weighted energy identity gives exactly
\[
 \begin{split}
 &\int_U |\nabla(\chi e^{q\Phi}u_q)|^2 dx\\
 &\quad+\int_U
       \left(q^2 |x|^2+\frac{c_\nu}{|x|^2}
                     -\lambda_q-q^2|\nabla\Phi|^2\right)
           \chi^2 e^{2q\Phi}|u_q|^2dx
     =\int_U|\nabla\chi|^2 |u_q|^2dx .
 \end{split}
 \tag{13}
\]
To see the exact right side, the general real identity with weight \(w=\chi e^{q\Phi}\) has right side \(\int|\nabla w|^2|u_q|^2\); expanding \(w\), moving the \(q^2\chi^2|\nabla\Phi|^2\)-term to the left and noting that \(\Phi=\nabla\Phi=0\) almost everywhere on the derivative cutoff gives (13). The cutoff is zero near the inverse-square singularity, so the form calculation in fact takes place with bounded scalar potentials there; the Dirichlet outer boundary has no additional terms.

On the support of \(\chi\), \(r\ge r_0/2\). By (11) and (7), the scalar coefficient on the left of (13) is bounded below by
\[
 q^2(2\eta-\eta^2)(r_0/2)^2-C_{r_0,\nu}-O(q)
 \ge c_{\eta,r_0}q^2
\]
for large \(q\). The right side is bounded by a constant since \(\|u_q\|_2=1\). Since \(\chi=1\) on \(W\),
\[
 \int_W |u_q|^2dx
 \le C_{\eta,r_0}q^{-2}
                    \exp\bigl(-2q\inf_W\Phi\bigr).
 \tag{14}
\]
This is the intrinsic Agmon decay estimate. It uses the path restriction in (3) rather than the ambient radial weight and is valid without a straight radial path to the observation set.

## 4. Deduction of the intrinsic time obstruction

Suppose (2) holds in some fixed finite time \(T>0\). Apply it to \(u_q(x)e^{iny}\) normalized also in \(Y\), so that the left side is \(e^{-2T\lambda_q}\). Its observation integral is at most
\(T\|u_q\|_{L^2(W)}^2\), since the energy decays and \(\lambda_q\ge0\). Equations (7),(14) give the necessary inequality
\[
 e^{-4(1+\nu)qT-o(q)}
 \le C_T C_{\eta,r_0} T q^{-2}
               \exp\bigl(-2q\inf_W\Phi\bigr).
 \tag{15}
\]
If \(T<\inf_W\Phi/[2(1+\nu)]\), the ratio of the left to the right tends to infinity along the circle frequencies, contradicting the fixed constant. Hence every finite observable time is at least \(\inf_W\Phi/[2(1+\nu)]\). First take \(r_0\downarrow0\) and then \(\eta\downarrow0\) in (12), proving (4). No noncontrol at the exact intrinsic endpoint is asserted, and no upper bound at that endpoint is inferred. This proof imports the usual localized oscillator/Agmon method, explicitly credited to [1]; the additional necessary factor comes entirely from using the domain-restricted path metric. On star-shaped domains it agrees with the ambient necessary bound (up to the usual distinction between radial segments lying on the boundary and in the interior, irrelevant if the segment is inside \(U\)). The new obstruction concerns the unrestricted non-star-shaped domain geometry.

## 5. Smooth connected fixed-box examples

We construct the domains of Theorem 2 in \(\mathbb R^3\), with ordinary coordinate notation \(x=(x_1,x_2,z)\). For each integer \(N\ge1\), define the embedded helical arc
\[
 h_N(t)=(2\cos(2\pi Nt),\,2\sin(2\pi Nt),\,t),\qquad 0\le t\le1 .
 \tag{16}
\]
Join its initial point \((2,0,0)\) to zero by the horizontal straight segment in \(z=0\), and its terminal point \((2,0,1)\) to \(p=(2,0,5/4)\) by the vertical segment. Denote the entire connected path by \(\Gamma_N\). Fix
\[
 \delta_N=\frac{1}{1000N},\qquad
 V_N=\{x:\operatorname{dist}(x,\Gamma_N)<\delta_N\}
          \ \cup\ B(0,1/4)\ \cup\ B(p,1/8).
 \tag{17}
\]
This is a bounded open connected set in one fixed box, though we do not require its boundary to be smooth. It contains the compact connected core
\(\mathcal K_N=\Gamma_N\cup\overline{B(0,1/8)}\cup\overline{B(p,1/16)}\).
Choose a smooth function of compact support in \(V_N\) equal to one on \(\mathcal K_N\), with values in \([0,1]\); the core is compactly contained in \(V_N\), so such a function exists by elementary smooth cutoffs. Choose any regular value \(c\in(0,1)\), which exists by Sard's theorem. The connected component \(U_N\) of its superlevel set containing \(\mathcal K_N\) is a bounded connected smooth domain. The level is a compact smooth hypersurface, and the boundary of this component is locally the regular level bounding its superlevel side. The core is contained in one component because it is connected and the cutoff is identically one there. Thus
\[
 \mathcal K_N\subset U_N\Subset V_N .
\]
In particular every \(U_N\) contains the same ball \(B(0,1/8)\) about zero, lies in the same bounded box, and contains the fixed observation ball
\[
 W=B(p,1/32)\Subset U_N .
 \tag{18}
\]
This smoothing step does not add any unwanted shortcut, since \(U_N\subset V_N\). Both the observation ball and its Euclidean distance from zero are independent of \(N\).

We now prove a path-length lower bound on every admissible path from zero to \(W\). At any point of \(V_N\) with \(z\in[1/4,3/4]\), membership can only come from the \(\delta_N\)-neighborhood of the helix. Indeed the origin ball and initial segment tube have \(z<1/4\) or \(z\le\delta_N\), while the terminal segment tube and the observation-side ball have \(z>3/4\). So on this region there is \(t\in[0,1]\) for which \(|x-h_N(t)|<\delta_N\). Put
\[
 \varrho=(x_1^2+x_2^2)^{1/2},\qquad
 \zeta(x)=\frac{x_1+i x_2}{\varrho}\in\mathbb S^1 .
\]
There \(\varrho\ge2-\delta_N\). Moreover \(|z-t|<\delta_N\), and
\[
 |\zeta(x)-e^{2\pi iNt}|\le
 \frac{\delta_N+|2-\varrho|}{\varrho}
 \le \frac{2\delta_N}{2-\delta_N}.
\]
The principal angular discrepancy between these two circle values is at most \(\pi\delta_N\), for \(\delta_N\le1/1000\), by the elementary chord-angle relation (or the inequality angle \(\le(\pi/2)\) times chord for shorter circular arcs). Thus
\[
 \bigl|\operatorname{Arg}(\zeta(x)e^{-2\pi iNz})\bigr|
      \le \pi\delta_N+2\pi N\delta_N<\pi/4
 \tag{19}
\]
with the principal argument indeed unambiguously in \((-\pi/4,\pi/4)\). Here the second angle is the real phase change bounded by \(2\pi N\delta_N\); the sum is below \(\pi/4\), so no hidden modulo ambiguity occurs.

Consequently
\[
 \Theta_N(x)=2\pi N z+
                   \operatorname{Arg}(\zeta(x)e^{-2\pi iNz})
 \tag{20}
\]
is a well-defined smooth real lift of the angular coordinate, \(e^{i\Theta_N}=\zeta\), on a neighborhood of the relevant helix tube slab. Its local differential is the ordinary angular differential:
\[
 d\Theta_N=\frac{-x_2\,dx_1+x_1\,dx_2}{\varrho^2},
 \qquad |d\Theta_N|\le |dx|/\varrho .
 \tag{21}
\]
This follows either by differentiating (20) locally (the \(2\pi N dz\) terms cancel), or by differentiating its exact lift identity. In particular apparent large derivatives in the helix's vertical parameter have not been mistaken for Euclidean gradient bounds.

Let \(\gamma\) be any continuous piecewise \(C^1\) path in \(U_N\) from zero to \(W\). Its third coordinate must cross from zero to above \(3/4\). Take the first time it reaches \(z=3/4\), and the last time before then at which \(z=1/4\). On the intervening path portion it remains in the closed slab \(1/4\le z\le3/4\), hence in the helix tube where (19)–(21) apply. The difference of the continuous lifted angle at the two endpoints is at least
\[
 2\pi N(3/4-1/4)-\pi/2
 =\pi N-\pi/2\ge \pi N/2 .
\]
Throughout the slab \(|x|\ge\varrho\ge2-\delta_N\). Therefore on that portion of the path,
\[
 \int|\gamma|\,|\gamma'|\,dt
 \ge (2-\delta_N)^2\int|(\Theta_N\circ\gamma)'|dt
 \ge (2-\delta_N)^2\,\frac{\pi N}{2}.
 \tag{22}
\]
The full path integral is at least this much, and the estimate holds for every path from zero to every point of \(W\). Consequently
\[
 D_{U_N}(0,W)\ge (2-\delta_N)^2 \frac{\pi N}{2}
              \ge (2-10^{-3})^2 \frac{\pi N}{2}.
\]
From (4),
\[
 T_{U_N}(W)\ge
       \frac{(2-10^{-3})^2\pi}{4(1+\nu)}N.
 \tag{23}
\]
Meanwhile \(\operatorname{dist}(0,W)=\sqrt{4+(5/4)^2}-1/32\) is fixed. Hence the Euclidean conjectural value \(\operatorname{dist}(0,W)^2/[4(1+\nu)]\) is fixed, while (23) tends to infinity. This proves Theorem 2 in dimension three; in higher dimensions embed the same path, balls and tubes in the first three coordinates with the remaining coordinates zero, and repeat the construction. The slab argument, planar radius bound, and form proof continue unchanged. The examples retain one fixed origin ball and one fixed observation ball and bounded ambient diameter. No claim is made about uniform curvature or a lower bound on the thickness of the connecting corridor, neither of which is imposed in [1]'s conjecture.

## 6. Scope and references

The counterexample uses the exact interior singular Friedrichs model of [1], with \(d_x\ge3,\ \gamma=1\), any fixed \(\nu>0\), smooth connected transverse domain and observation region compactly inside the domain, and a closed circle tangential manifold. It is distinct from the one-dimensional transmitting singular model of Morancey. It disproves the literal unrestricted upper equality conjecture after [1, Theorem 1.3] on smooth non-star-shaped domains, while retaining and strengthening the proved ambient lower estimate. It also demonstrates why an observation distance defined without reference to the boundary cannot be a universally sharp time in this broad geometric class.

The natural intrinsic distance (3) now supplies a necessary time. Whether it gives the exact time for arbitrary domains or additional geometry is a separate open question; the present argument has no intrinsic upper bound. In particular we make no negative statement for star-shaped domains where straight radial segments are available, for the surrounding-ring cases already proved in [1], or for arbitrary open observation sets on balls, whose minimal critical time is settled by the newer [5, Theorem 1.2].

[1] R. Vanlaere, *Observability properties of the singular Grushin equation*, arXiv:2602.08044v2 (22 September 2026). Direct actual source §1.1 H2, equations (1)–(3), Theorem 1.3 and subsequent explicit conjecture (pp.3–4), equation (12) and the ambient radial-distance calculation (p.6), spectral and Agmon estimates in §5. The original paper proves its stated ambient lower bound and ring upper bound. https://arxiv.org/pdf/2602.08044v2

[2] K. Beauchard, L. Miller and M. Morancey, *2D Grushin-type equations: Minimal time and null controllable data*, J. Differential Equations 259 (2015), 5813–5845. Classical radial/one-dimensional Agmon-time mechanism in the appropriate model, not the new non-star-shaped counterexample.

[3] K. Beauchard, J. Dardé and S. Ervedoza, *Minimal time issues for the observability of Grushin-type equations*, Ann. Inst. Fourier 70 (2020), DOI 10.5802/aif.3313. Classical Grushin minimal-time methods and Agmon weights are credited. https://www.numdam.org/item/10.5802/aif.3313.pdf

[4] The standard weighted Agmon identity for scalar Schrödinger eigenfunctions and local Lipschitz eikonal estimates; here it is derived explicitly at (10)–(14) to check domain restriction and the singular form cutoff, rather than importing an unrestricted distance formula.

[5] R. Vanlaere, *Minimal time of null-controllability of the multi-dimensional singular Grushin equation*, arXiv:2611.19661v1 (14 November 2026), actual full PDF §1.1, Theorem 1.2 (printed p.4) and Theorem 1.3 (p.5); exact ball/cylinder positive result for arbitrary transverse open sets in critical regime, and arbitrary-time subcritical control. https://arxiv.org/pdf/2611.19661v1 . This later theorem is distinct from the unrestricted non-star-shaped conjecture phrasing in [1].

Current direct targeted searches for the exact Vanlaere conjecture, restricted Agmon path distance, nonconvex/detour Grushin domain counterexamples found the above primary antecedents and related lower-bound methods, but no matching unrestricted-domain counterexample or intrinsic bound. Cached all-record WRS/AIRR scans of broad Vanlaere/Agmon Grushin aliases found no exact match; root own complete tree 4ea4497e found only the distinct Morancey transmitting result. Independent live registry/current review (WRS 14,045; AIRR 5,303) found no matching detour result. Root and two independent reviewers reconstructed the full mathematical argument; the final editorial version was also reviewed. No claim of a first general Agmon estimate or of an intrinsic sufficiency theorem is made.
