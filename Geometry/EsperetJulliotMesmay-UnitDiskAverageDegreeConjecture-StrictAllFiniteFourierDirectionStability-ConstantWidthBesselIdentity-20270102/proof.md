# Strict local unit-disk average-degree inequality in every finite Fourier direction

January 2, 2027.

## 1. Source and exact result

Louis Esperet, Sébastien Julliot and Arnaud de Mesmay [EJM], *Distributed coloring and the local structure of unit-disk graphs*, arXiv:2106.12322v6, Conjecture 1.7, ask whether every unit-disk graph has average degree at most four times its clique number. They prove the upper bound \(5.68\omega\) (Theorem 1.8) and prove a lower counterexample \(4.0905\omega_D\) for the weaker disk clique number \(\omega_D\) (Theorem 1.9). Their Section 5 provides the continuum Fourier formulation; it also proves the proposed inequality in a low-frequency regime. In their disk-counterexample construction, the actual weighted maximum clique could be larger than the mass of a disk of radius \(1/2\), with numerical evidence on p. 22 for deformed Reuleaux shapes.

We establish the full strict local inequality along each fixed finite trigonometric perturbation direction, without any bound on its frequencies. In particular, we analyze the previously critical directions in which all radius-\(1/2\) disk masses are exactly constant. The proof gives a closed Bessel identity and an exact second-order shape variation. It is not a proof of the unrestricted conjecture on arbitrary finite graphs or arbitrary densities.

Let \(\Gamma\subset\mathbb R^2\) be a full-rank lattice, write \(\langle\cdot\rangle\) for the normalized average on its fundamental torus, and use the ordinary Euclidean distance in \(\mathbb R^2\). For a nonnegative bounded \(\Gamma\)-periodic function \(f\) of positive mean, define
\[
 A(f)=\frac{\left\langle f(x)\int_{|y|\le1}f(x+y)\,dy\right\rangle}{\langle f\rangle},
 \qquad
 W(f)=\sup_{\substack{C\subset\mathbb R^2\ {\rm compact,\ convex}\\
                        \operatorname{diam}C\le1}}\int_C f.
 \tag{1}
\]
The graph model motivates these two quantities as its continuum weighted average degree and full clique mass. There is no torus wrap-around distance in the clique constraint; the periodicity is only a convenient density model on the plane. Constant density \(f=1\) gives \(A=\pi\), \(W=\pi/4\) by the planar isodiametric inequality.

**Theorem 1.** Let
\[
  g(x)=\sum_{\xi\in\mathcal F}a_\xi e^{i\xi\cdot x}
\]
be a fixed nonzero real finite trigonometric polynomial with zero mean, with frequencies in the dual lattice in the \(2\pi\) convention, \(\mathcal F\) finite, symmetric, and excluding zero (all listed coefficients nonzero). For all sufficiently small nonzero real \(\varepsilon\), \(f_\varepsilon=1+\varepsilon g>0\) satisfies
\[
                 A(f_\varepsilon)<4W(f_\varepsilon).
 \tag{2}
\]
There are two cases.
* If \(g*{\bf1}_{B_{1/2}}\not\equiv0\), the strict gap is at least \(c|\varepsilon|\) for small \(|\varepsilon|\).
* If \(g*{\bf1}_{B_{1/2}}\equiv0\), the strict gap is at least \(c\varepsilon^2\) for small \(|\varepsilon|\).
Here \(c>0\) depends on the fixed polynomial, and the gaps mean \(4W-A\).

The same statement applies in any fixed nonconstant finite polynomial direction not of zero mean, by dividing the density by its positive mean; the ratio in (1) is invariant under common positive rescaling of the density. No uniform neighborhood across all Fourier directions is asserted.

The inequality holds already using explicitly described smooth constant-width-one convex cliques in the second case. Thus it handles frequencies that simultaneously evade the disk clique test exactly, not merely a sufficiently small upper bound on Fourier support.

## 2. Radius Fourier formulas and the first-order case

Use the convention \(B_R=\{y:|y|\le R\}\) and set \(R=1/2\). For real \(s\), we use the standard Bessel function \(J_1\), equivalently
\[
 J_1(s)=\frac2\pi\int_0^{\pi/2}\cos\theta\sin(s\cos\theta)\,d\theta .
 \tag{3}
\]
The disk transform at a nonzero frequency \(\xi\) is
\[
 I_R(\xi)=\int_{B_R}e^{i\xi\cdot y}\,dy
           =\frac{2\pi R}{|\xi|}J_1(R|\xi|).
 \tag{4}
\]
For example, orient \(\xi\) along the first coordinate and integrate the first partial derivative of the exponential over the disk by the divergence theorem; the boundary integral of \(\cos\theta e^{is\cos\theta}\) is \(2\pi i J_1(s)\). This proves (4) directly.

Expanding (1) and averaging eliminates the linear terms since \(\langle g\rangle=0\); the denominator is exactly one. Thus
\[
 A(f_\varepsilon)=\pi+\varepsilon^2 E,\qquad
 E=\sum_{\xi\in\mathcal F}|a_\xi|^2 I_1(\xi)\in\mathbb R .
 \tag{5}
\]
The radius-\(R\) disk centered at \(x\) is an admissible clique, with mass
\[
 \pi R^2+\varepsilon G_R(x),\qquad
 G_R(x)=\int_{B_R}g(x+y)\,dy .
\]
The continuous periodic function \(G_R\) has mean zero. If nonzero, its maximum is positive and minimum negative, so for either sign of \(\varepsilon\), a translated disk gives \(W(f_\varepsilon)\ge\pi/4+c_0|\varepsilon|\) with \(c_0>0\). Combining with (5) proves the first case of Theorem 1.

Henceforth assume \(G_R\equiv0\). By (4) and independence of the torus Fourier characters, each present frequency satisfies
\[
          B_\xi:=R|\xi|>0,\qquad J_1(B_\xi)=0.
 \tag{6}
\]

## 3. Constant-width perturbations and exact second-order mass

For a fixed center \(x\), let \(e_\theta=(\cos\theta,\sin\theta)\), and define the odd boundary trace
\[
 v_x(\theta)=\frac{g(x+Re_\theta)-g(x-Re_\theta)}2 .
 \tag{7}
\]
This is smooth, periodic, and satisfies \(v_x(\theta+\pi)=-v_x(\theta)\). Its Fourier modes are odd. Its first harmonics vanish: differentiating the exact identity \(G_R(x)=0\) and applying the divergence theorem gives
\[
 0=\nabla G_R(x)=R\int_0^{2\pi}e_\theta\,g(x+Re_\theta)\,d\theta
                =R\int_0^{2\pi}e_\theta\,v_x(\theta)\,d\theta .
 \tag{8}
\]
Let \(L=-\partial_\theta^2-1\) on the smooth functions satisfying the odd half-turn condition and orthogonality to the first harmonics. On this space its Fourier eigenvalues are \(m^2-1>0\) for odd \(|m|\ge3\), so its inverse \(L^{-1}\) is well defined, self-adjoint, and positive definite. Set
\[
       u_x=R L^{-1}v_x,\qquad
       Q(x)=\frac{R^2}{2}\int_0^{2\pi}v_x(\theta)(L^{-1}v_x)(\theta)\,d\theta .
 \tag{9}
\]
All functions here are real for real \(g\). The family \(u_x\) is smooth in \(\theta\) and uniformly bounded in every fixed derivative norm over torus \(x\): for example the finite Fourier expansion in \(x\) reduces it to finitely many smooth angular traces and their inverse images under \(L\).

Use the support function
\[
             h_{\varepsilon,x}(\theta)=R+\varepsilon u_x(\theta)
 \tag{10}
\]
for a body \(C_{\varepsilon,x}\) initially centered near zero. For sufficiently small \(|\varepsilon|\), uniformly in \(x\), \(h_{\varepsilon,x}>0\) and \(h_{\varepsilon,x}+h_{\varepsilon,x}''>0\). Thus this is the support function of a smooth strictly convex body. One may explicitly parametrize its boundary by \(h e_\theta+h'e_\theta^\perp\); its derivative is \((h+h'')e_\theta^\perp\) with positive factor, yielding a strictly convex boundary and support function \(h\). Since \(u_x\) is odd under the half-turn, the directional widths are exactly
\(h_{\varepsilon,x}(\theta)+h_{\varepsilon,x}(\theta+\pi)=2R=1\).
The diameter of a convex body is the supremum of its directional widths, so this is an admissible clique.

The exact area of a plane body with this smooth support is
\[
 |C_{\varepsilon,x}|=\frac12\int_0^{2\pi}(h^2-(h')^2)\,d\theta
 =\pi R^2+\frac{\varepsilon^2}2\int_0^{2\pi}(u_x^2-(u_x')^2)\,d\theta .
 \tag{11}
\]
Indeed the first formula is the Green boundary area using the displayed parametrization and integration by parts. The linear term vanishes by half-turn oddness. The second-order loss is \(-\frac{\varepsilon^2}2\int u_x L u_x\).

We also need the corresponding weighted perturbation term. The radial function of \(C_{\varepsilon,x}\) has the uniform expansion
\[
 \rho_{\varepsilon,x}(\phi)=R+\varepsilon u_x(\phi)+O(\varepsilon^2).
 \tag{12}
\]
To check it, the boundary point with normal angle \(\theta\) from (10) is \(Re_\theta+\varepsilon(u_x e_\theta+u_x'e_\theta^\perp)\). Its Euclidean direction angle is \(\phi=\theta+O(\varepsilon)\); its length is \(R+\varepsilon u_x(\theta)+O(\varepsilon^2)\). Uniform boundedness of \(u_x'\) replaces \(\theta\) by \(\phi\) with \(O(\varepsilon^2)\) error in the length. Every radial direction has a unique point of this body since it contains the origin in its interior, establishing (12).

Integrating in polar coordinates, using bounded smooth \(g\), gives uniformly in \(x\)
\[
 \int_{C_{\varepsilon,x}}g(x+y)\,dy
  =\underbrace{G_R(x)}_{0}+
     \varepsilon R\int_0^{2\pi}u_x(\theta)g(x+Re_\theta)\,d\theta
         +O(\varepsilon^2).
 \tag{13}
\]
This follows by comparing each radial integral to that up to \(R\); its derivative with respect to the radial endpoint is \(R g(x+Re_\theta)\), with bounded second derivative in the small fixed radial interval. As \(u_x\) is half-turn odd, the integral of \(u_x\) against the full trace equals its integral against \(v_x\). Combining (11) and (13) for the mass of the translated clique \(x+C_{\varepsilon,x}\),
\[
 \begin{split}
 \int_{x+C_{\varepsilon,x}} f_\varepsilon
   &=\pi R^2+
       \varepsilon^2\left(-\frac12\int u_xLu_x
                               +R\int u_x v_x\right)+O(|\varepsilon|^3)\\
   &=\frac\pi4+\varepsilon^2 Q(x)+O(|\varepsilon|^3).
 \end{split}
 \tag{14}
\]
The chosen \(u_x\) is the maximizer of this quadratic support variation over the odd, first-harmonic-free space, by completing the square in its positive \(L\) form. We only need the explicit witness, not an assertion that it maximizes mass among all possible unequal-width bodies. Equation (14) is valid for either sign of \(\varepsilon\).

## 4. The exact angular identity at every disk-null frequency

For any \(B>0\) with \(J_1(B)=0\), put \(v_B(\theta)=\sin(B\cos\theta)\). This is half-turn odd, even under \(\theta\mapsto-\theta\), and first-harmonic-free by (3). We prove the exact identity
\[
 \int_0^{2\pi}v_B(\theta)(L^{-1}v_B)(\theta)\,d\theta
       =\frac{2\pi}{B}J_1(2B).
 \tag{15}
\]
In particular the right side is strictly positive: \(v_B\not\equiv0\), and \(L^{-1}\) is positive definite on this mode space. This also proves \(J_1(2B)>0\) at every positive zero \(B\) of \(J_1\).

For the direct proof, on \(0\le\theta\le\pi/2\) put
\[
 C(\theta)=\int_0^\theta\cos t\,v_B(t)\,dt,\qquad
 D(\theta)=\int_0^\theta\sin t\,v_B(t)\,dt
          =\frac{\cos(B\cos\theta)-\cos B}{B}.
\]
Formula (3) and \(J_1(B)=0\) imply \(C(0)=C(\pi/2)=0\), and \(D(0)=0\). The function
\[
 w(\theta)=-\sin\theta\,C(\theta)+\cos\theta\,D(\theta)
           =-\int_0^\theta\sin(\theta-t)v_B(t)\,dt
\]
solves \(w''+w=-v_B\), with \(w'(0)=0\) and \(w(\pi/2)=0\). Extend it by even reflection about \(0\) and odd reflection about \(\pi/2\), and then periodically. This is smooth: \(v_B\) has the respective reflection symmetries, and uniqueness of the second-order linear ODE matches the reflected solution and its first derivative at each endpoint. The extension is half-turn odd and solves \(Lw=v_B\). It may differ from \(L^{-1}v_B\) by a first harmonic, which has zero integral against \(v_B\).

On the quarter interval,
\[
 \begin{split}
 \int_0^{\pi/2} v_Bw
 &=\int_0^{\pi/2}(-C D'+D C')
 =2\int_0^{\pi/2}D C'\\
 &=\frac1B\int_0^{\pi/2}\cos\theta\sin(2B\cos\theta)\,d\theta
 =\frac{\pi}{2B}J_1(2B).
 \end{split}
\]
The integration-by-parts boundary term \(CD\) vanishes at both endpoints; the constant \(-\cos B/B\) term in \(D\) integrates against \(C'\) to zero. The two reflection symmetries make the full integral four times this quarter integral. Thus (15) follows.

Equivalently, by the standard Jacobi–Anger sine expansion (or by the Fourier integral definition of the \(J_m\)'s),
\[
        \sum_{\substack{m\ge3\\m\ {\rm odd}}}
                  \frac{J_m(B)^2}{m^2-1}
        =\frac{J_1(2B)}{2B},
           \qquad J_1(B)=0,\ B>0 .
 \tag{16}
\]
Indeed \(v_B(\theta)=2\sum_{m\ge1,\ m\ {\rm odd}}(-1)^{(m-1)/2}J_m(B)\cos(m\theta)\), and \(J_1(B)=0\); Parseval gives \(4\pi\) times the sum in (16) as the integral in (15). The proof of the main theorem needs only the direct ODE identity (15), not any infinite Bessel series estimate.

## 5. Exact average identity and strict gain

For brevity define the complex angular function
\[
 \phi_\xi(\theta)=i\sin(R\xi\cdot e_\theta).
\]
Expanding the odd trace (7) gives
\(v_x=\sum_{\xi\in\mathcal F}a_\xi e^{i\xi\cdot x}\phi_\xi\).
The first-harmonic-free condition holds separately for every \(\phi_\xi\) by (6), (8), or directly (3) by rotating the angle. Extend the quadratic pairing
\(\mathcal B(v,w)=\int v L^{-1}w\) complex bilinearly when expanding the real quantity \(Q\). The mean over the torus kills every Fourier pair except opposite frequencies. As \(\phi_{-\xi}=-\phi_\xi\), and \(a_{-\xi}=\overline{a_\xi}\), use the rotated identity (15) to obtain
\[
 \begin{split}
 \langle Q\rangle
 &=\frac{R^2}{2}\sum_{\xi\in\mathcal F}|a_\xi|^2
          \int_0^{2\pi}\sin(R\xi\cdot e_\theta)
                         L^{-1}\sin(R\xi\cdot e_\theta)\,d\theta\\
 &=\sum_{\xi\in\mathcal F}|a_\xi|^2
                   \frac{\pi R^2}{B_\xi}J_1(2B_\xi)
 =\frac14\sum_{\xi\in\mathcal F}|a_\xi|^2 I_1(\xi)
 =\frac E4 .
 \end{split}
 \tag{17}
\]
Here we used \(R=1/2\), \(2B_\xi=|\xi|\), and (4) at radius one, for which \(I_1(\xi)=\pi J_1(2B_\xi)/B_\xi\). The summation includes both signs of each frequency in both expressions, so there is no extra factor of two. This is the exact balance of the mean optimized clique-shape gain against the averaged interaction gain in the disk-null regime.

Crucially \(Q\) is not constant for any nonzero finite \(g\). Choose a vector \(\nu\) whose dot products with the finitely many distinct frequency vectors are all distinct (avoid the finite union of equality lines); let \(\xi_0\) be the unique frequency maximizing \(\nu\cdot\xi\). Symmetry of the nonzero frequency set implies \(\xi_0\ne0\). If \(\xi+\eta=2\xi_0\) with \(\xi,\eta\in\mathcal F\), averaging their dot products and using uniqueness forces both to equal \(\xi_0\). Hence the Fourier coefficient of \(Q(x)\) at nonzero frequency \(2\xi_0\) is exactly
\[
  \frac{R^2}{2}a_{\xi_0}^2\,\mathcal B(\phi_{\xi_0},\phi_{\xi_0})
   =-\frac{R^2}{2}a_{\xi_0}^2
           \int_0^{2\pi}\sin(R\xi_0\cdot e_\theta)
                            L^{-1}\sin(R\xi_0\cdot e_\theta)\,d\theta
        \ne0 .
 \tag{18}
\]
The integral is strictly positive by the positive operator, and the complex coefficient is nonzero. There is no possible cancellation from another frequency pair. The real continuous periodic function \(Q\) is therefore nonconstant, so
\(\max_x Q(x)=\langle Q\rangle+\delta=E/4+\delta\)
for some \(\delta>0\). (If a nonconstant continuous function attained its average only as its supremum, the strictly smaller value at some point would have a neighborhood of positive measure and reduce the average, a contradiction.)

Choose a maximizing center \(x\) in the admissible clique (14). Uniformity of the error gives
\[
 4W(f_\varepsilon)\ge \pi+\varepsilon^2(E+4\delta)-O(|\varepsilon|^3)
                    > \pi+\varepsilon^2 E
                    = A(f_\varepsilon)
\]
for sufficiently small nonzero \(|\varepsilon|\), with a gap at least \(2\delta\varepsilon^2\) after shrinking the neighborhood. This proves the second case and Theorem 1.

## 6. The single-wave source regime and graph-density interpretation

In particular, if \(g(x)=\cos(\xi\cdot x)\) with \(J_1(|\xi|/2)=0\), then \(Q(x)\) is a positive multiple of \(\sin^2(\xi\cdot x)\) and \(Q_{\max}=2\langle Q\rangle=E/2\). Indeed the odd boundary trace is \(-\sin(\xi\cdot x)\sin(B\cos\theta)\) in rotated coordinates. Thus the optimally chosen constant-width shape has quadratic mass gain twice the average correction required by the conjecture. This verifies strict local correctness for the actual clique mass in exactly the frequency family used to give the disk-clique counterexample in [EJM]. The disk mass is constant there and does not supply this correction.

More generally the proof works for every torus and every fixed real finite trigonometric direction, including arbitrarily many frequencies and arbitrary high ones. Its second-order identity depends on the exact disk-null roots, not on a band-radius bound.

For clarity about the continuum setting, one can transfer the conclusion to sufficiently large, fine weighted-grid approximations of such a density on increasing planar boxes. For fixed sufficiently small nonzero \(\varepsilon\), the strict inequality has a positive gap. Let fundamental lattice parallelograms tile a growing parallelogram box of area going to infinity with boundary-to-area ratio tending to zero. Integrating the restriction of \(f_\varepsilon\) over that box gives total mass equal to its area (mean one). Its interacting pair integral with kernel \({\bf1}_{|x-y|\le1}\), divided by total mass, is at most \(A(f_\varepsilon)\): restricting neighbor integration cannot increase it, and the full periodic neighbor interaction average over a box of whole fundamental parallelograms is exactly \(A(f_\varepsilon)\). The box contains a translate by a lattice vector of the single witness clique used above once it is sufficiently large. Its mass is the witness mass and keeps the strict gap. If desired slightly contract that specific compact convex body about an interior point to diameter less than one; by bounded continuity of \(f_\varepsilon\), its mass remains arbitrarily close to the original and the strict gap persists.

For each fixed such finite box, approximate the measure by a square mesh and integer multiplicities proportional to \(f_\varepsilon\) at the mesh points. This is the Riemann-sum argument already used in [EJM, §5.2]. More explicitly, first choose a sufficiently fine mesh, then scale each positive mesh mass by a large common integer and round; the normalized counting measure divided by that scale converges to the Riemann-sum measure. The interaction indicator has discontinuities only on the pair-distance-one hypersurface, a set of zero Lebesgue measure in the product, and box and convex witness boundaries have zero area. Thus total mass, interaction integral and witness mass converge as the mesh goes to zero and the rounding scale goes to infinity. The count of vertices includes self; subtracting the self term for the ordinary graph average degree only reduces it. If distinct planar locations are required instead of coincident multiplicities, perturb the finitely many vertices by displacements tending to zero; the contracted witness's strict diameter margin ensures it remains a clique, while the graph's interaction is bounded above by the unperturbed pairs of distance at most \(1+\) twice the displacement. The latter has the same limiting integral by the zero-measure distance-one boundary. Consequently sufficiently fine, high-multiplicity finite approximations retain an actual clique witness larger than one-fourth of their average degree. This last transfer is not a result for arbitrary finite unit-disk graphs, or for finite samples whose error is not controlled relative to the fixed strict gap.

## 7. References and scope

[EJM] Louis Esperet, Sébastien Julliot and Arnaud de Mesmay, *Distributed coloring and the local structure of unit-disk graphs*, arXiv:2106.12322v6 (Dec. 13, 2022), actual PDF https://arxiv.org/pdf/2106.12322 ; Conjecture 1.7, Theorems 1.8–1.9, Section 5 continuum Fourier formulation and low-frequency result, p. 22 numerical clique-shape discussion. Their probabilistic/geometry antecedents and disk counterexample are explicitly credited. We claim neither the first continuum reformulation nor the first low-frequency proof.

Classical convex geometry inputs: the diameter/width formula, planar support-function area formula, isodiametric inequality, and positive curvature support parametrization; all formulas actually needed in the perturbative proof were derived or justified above. Classical Fourier and Bessel tools: torus character orthogonality, the standard integral formula (3), Jacobi–Anger for the optional equivalent identity (16), and the inverse of the angular Laplacian minus one on odd higher modes. The new precise ingredient is the exact mean identity (17) for optimized constant-width variation, with nonconstancy proven by an extreme Fourier mode. It gives a strict all-finite-direction local theorem in the disk-null regime. It leaves the global graph conjecture, arbitrary large density perturbations and uniform neighborhoods across arbitrary moving frequencies outside scope.

Independent current-source and mathematical checks: geometry, discovery and prior independently reconstructed the full 20,677-byte proof without a gap (support and radial variation, ODE quarter identity and positivity, Fourier-sign factors, extreme coefficient, finite-grid approximation). At 11:50 UTC prior's full current raw WRS 14,045 / AIRR 5,379 unit-disk average degree/clique and Esperet/Fourier perturbation alias scan had no exact match; targeted current sources returned the original [EJM] result and distinct work. Director complete own tree at 579d likewise returned no matching theorem. This is scoped screening, not exhaustive priority certification. No Lean verification claim.
