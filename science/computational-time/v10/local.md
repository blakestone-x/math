# Reconstructing a metric from the curvature of the lowest eigenvalue under shape changes

## 1. A local statement

Fix a smooth Riemannian manifold of dimension $n\ge2$, a center, and a real smooth potential $V$. Use the operator $-\Delta_g+V$ with zero Dirichlet boundary condition. Work before the injectivity radius of the center, with compact closed balls at every interior radius. Identify the unit tangent sphere with a labeled sphere once for all radii. In geodesic polar coordinates,
$$
                  g=dr^2+h_{ij}(r,y)\,dy^i dy^j .
$$
The angular metric $h$ is unknown. The coordinate chart $y$ and radial lengths in these polar coordinates specify the experiment. They cannot be changed independently at different radii.

Let $\lambda(\rho)$ be the lowest eigenvalue in the region enclosed by the graph $r=\rho(y)$. All graphs here are smooth, positive and in the coordinate range. Use the Hessian in **radial graph coordinates**, evaluated on a real test $\eta$,
$$
       \mathcal B_\rho(\eta,\eta)=
          \left.\frac{d^2}{d\epsilon^2}\lambda(\rho+\epsilon\eta)\right|_{\epsilon=0}.
$$
The path matters because the first shape derivative usually does not vanish. At a ball write $\rho=R$.

**Proposed theorem.** Fix any nonempty open patch of angular directions and any $0<R_* \le \operatorname{inj}$ within the stated setting. The Hessians at every $0<R<R_*$, restricted to tests supported in that patch, determine $g$ on the corresponding open cone and $V$ there up to one additive constant. In fact only the first four high-frequency coefficients of certain diagonal evaluations are needed. When the patch is the whole sphere, three coefficients suffice. With one unperturbed eigenvalue at a known radius the additive constant is fixed in the full-sphere problem. The same calibration works in the patch problem using the third coefficient as explained below.

This uses no rotational symmetry, known eigenfunction, measured normal derivative, or measurement of a higher mode. It requires angular control at arbitrarily fine scale, a continuum of radii extending to zero, and exact data. It does not recover general coordinates beyond the cut locus. In unlabeled terms the conclusion is in geodesic polar gauge under the chosen identification, and hence up to the corresponding center-preserving isometry on the recovered region.

The proof supplies a boundary calculation for general graphs as well. The standard ingredients include the Dirichlet eigenvalue shape variation, as in [Dambrine and Lamboley, Section 2](https://webusers.imj-prg.fr/~jimmy.lamboley/fichiers/Stability22-02-18-Final.pdf#page=13) for the Euclidean Laplacian, and local expansions of the Dirichlet-to-Neumann operator, as in [Polterovich and Sher, Section 2](https://arxiv.org/pdf/1304.7233#page=6). We derive the terms needed here directly at a spectral pole using an approximate solution in a collar. The key cancellation in Section 4 uses both the leading and constant terms of the measured Hessian. Priority is unassessed.

## 2. Shape variation at resonance

Let $u$ be the positive ground state, normalized in $L^2$ of the domain, and put
$$
       \lambda=\lambda(\rho),\qquad L=-\Delta_g+V-\lambda,
       \qquad d=\partial_\nu u<0,
$$
where $\nu$ is outward. Simplicity and strict boundary sign follow from the ground state maximum principle and the boundary point lemma. In particular these facts allow either sign of $V$. Locally one can add a constant to the zeroth order term in the boundary minimum argument to obtain a nonnegative coefficient and a nonnegative supersolution. All functions on the boundary are pulled back to the angular chart.

For justification of smooth variation, identify nearby domains using a radial shift supported in a collar and equal to the graph displacement at the boundary. The energy and mass forms on the resulting fixed Dirichlet space vary smoothly in sufficiently high $C^k$ norms of the graph. Adding a sufficiently large constant to the operator makes the energy map to the dual coercive on a neighborhood. Its inverse composed with the mass map is compact and varies smoothly in operator norm. A contour around its simple top eigenvalue gives a smooth normalized eigenpair. Higher spatial regularity and parameter differentiation up to the boundary follow by differentiating the pulled-back equation and using Dirichlet elliptic estimates. In particular, for any fixed finite number of shape derivatives of $\lambda$, continuity and the chain rule hold on the space of smooth graphs. For the scalar eigenvalue, smooth dependence on a small $C^1$ neighborhood already follows from the form argument.

Use the notation
$$
 \begin{aligned}
 J&=\sqrt{\det h(\rho(y),y)},\qquad w=d_y\rho,\qquad k=h+w w^{\mathsf T},\\
 \beta&=(1+w^{\mathsf T}h^{-1}w)^{-1/2},\qquad
 \partial_r=\beta\nu+T,\qquad dS=(J/\beta)\,dy .
 \end{aligned}
$$
Here $k$ is the induced metric, $T$ is tangent to the graph, and $J$ is a density in these angular coordinates. Write $H$ for the trace of the second fundamental form with outward sign, positive on a Euclidean sphere, and $H_r=\partial_r\log\sqrt{\det h}$ evaluated at the graph with $y$ held fixed. Put $b=Jd^2$.

The derivative $v_\eta$ of $u$ at fixed interior points satisfies
$$
  L v_\eta=\lambda'[\eta]u,\quad
  v_\eta|_{\partial}=-\beta d\eta=:f_\eta,\quad
  \int u v_\eta\,d\operatorname{vol}_g=0 .
$$
The last identity follows by differentiating normalization, since the boundary value of $u$ vanishes. Green's formula gives the compatibility relation
$$
          \lambda'[\eta]=\int_{\partial} d f_\eta\,dS=-\int b\eta\,dy . \tag{1}
$$
These equations uniquely specify the derivative at the eigenvalue. They also specify its complexification by linearity. In particular one must remove the component along the ground state.

The derivative of the moving trace $d$ equals
$$
       \partial_\nu v_\eta+\eta\big(-\beta H d+T(d)\big).
$$
Indeed the material derivative of the unit normal is perpendicular to the boundary gradient $d\nu$. The normal-normal entry of the Hessian of $u$ equals $-H d$ by the boundary equation, and its tangential-normal entry along $T$ equals $T(d)$. Differentiating (1), including the change of $J$, yields
$$
 \begin{aligned}
 \mathcal B_\rho(\eta,\eta)
 &= 2\int_{\partial} f_\eta \partial_\nu v_\eta\,dS
       +\int D\,\eta^2\,dy,\\
 D&=J\big((2\beta H-H_r)d^2-2dT(d)\big).
 \end{aligned}                                                     \tag{2}
$$
For $\rho=R$ this gives $D=bH$. There is no derivative of $\eta$ in the local multiplier in (2). Indeed the normal speed and area of the graph have opposite factors $\beta$ and $1/\beta$ in (1).

## 3. A direct expansion of the boundary response

Fix a real smooth compactly supported amplitude $a$ in one chart, a nonzero constant covector $\xi$, and $\phi(y)=\xi\cdot y$. The data for our calculation are real.
$$
 \mathcal D_\rho(\tau)=
 \mathcal B_\rho(a\cos(\tau\phi),a\cos(\tau\phi))+
 \mathcal B_\rho(a\sin(\tau\phi),a\sin(\tau\phi)).
$$
By (2), with $F=-\beta d a$ and $\eta=a e^{i\tau\phi}$, this is
$$
        2\operatorname{Re}\int_{\partial}
          F e^{-i\tau\phi}\partial_\nu v_\eta\,dS+\int D a^2\,dy.
$$
Let $s$ be inward normal distance from the graph, keeping $y$ constant along the normal lines. In this collar write
$$
 \begin{aligned}
 g&=ds^2+k_{ij}(s,y)dy^i dy^j,\quad G^{ij}=(k^{-1})^{ij},
        \quad j=\sqrt{\det k},\\
 \gamma&=\partial_s\log j,\qquad c^i=j^{-1}\partial_l(jG^{li}),\quad
 P=G^{ij}\xi_i\xi_j,\qquad p=\sqrt{P(0,y)} .
 \end{aligned}
$$
Repeated coordinate indices are summed. In particular $\gamma(0)=-H$. Define the following operators on functions of $(z,y)$, with $s$ an independent parameter and $z=\tau s$ substituted after applying the operators.
$$
 \begin{aligned}
 M_1(s)&=-\gamma\partial_z-2iG^{ij}\xi_i\partial_j-i c^j\xi_j,\\
 M_2(s)&=-G^{ij}\partial_{ij}-c^j\partial_j+V-\lambda .
 \end{aligned}
$$
Conjugation of $L$ by $e^{i\tau\phi}$ gives
$\tau^2(-\partial_z^2+P)+\tau M_1+M_2$.
Taylor expansion in $s$ uses the following coefficients of $\tau^{2-l}$.
$$
 \begin{aligned}
 L_0&=-\partial_z^2+p^2,\qquad L_1=zP_s+M_1,\\
 L_2&=z^2P_{ss}/2+z(M_1)_s+M_2,\\
 L_3&=z^3P_{sss}/6+z^2(M_1)_{ss}/2+z(M_2)_s.
 \end{aligned}
$$
All coefficient values on the right are taken at $s=0$. Differentiating coefficients in $s$ does not differentiate the unknown functions of $z$.

Use $U_0=F e^{-p z}$ and recursively solve
$$
 L_0 U_l=-\sum_{i=1}^l L_i U_{l-i},\qquad
 U_l(0,y)=0,\quad U_l(+\infty,y)=0,\quad 1\le l\le3 .
$$
Each right side is a polynomial in $z$ times $e^{-p z}$ with smooth coefficients of compact angular support. Factoring out the exponential reduces the scalar equation to $-Q''+2pQ'$ on a polynomial with zero constant coefficient. This triangular map is invertible onto the polynomials of one degree less. Thus the construction is explicit, including at chart edges by zero extension. Write $N_l=-\partial_z U_l(0,y)$. For later use,
$$
 L_0 U=G_0,\quad U(0)=U(+\infty)=0
 \quad\Longrightarrow\quad
        \partial_z U(0)=\int_0^\infty e^{-pz}G_0(z)\,dz .           \tag{3}
$$

**Remainder at an eigenvalue.** Multiply $e^{i\tau\phi}\sum_{l=0}^3\tau^{-l}U_l(\tau s,y)$ by a smooth cutoff in $s$ equal to one near zero and supported in the collar. Call this $W$. The boundary value is exact. The $L^2$ norm of $LW$ is $O(\tau^{-5/2})$. Indeed the terms of orders $\tau^2,\tau,1,\tau^{-1}$ cancel. Taylor remainders and remaining terms are bounded pointwise by $C\tau^{-2}(1+\tau s)^m e^{-c\tau s}$ with $c>0$, up to exponentially small cutoff errors. Integration in $s$ gives the additional half power. Also $\lambda'[\eta]$ and $\int W u\,d\operatorname{vol}_g$ decay faster than every inverse power by repeated tangential integration by parts against the nonstationary phase. Derivatives of the amplitude cost only polynomial factors in $\tau s$ under an exponential bound. The boundary direction $\xi$ is fixed.

The difference $v_\eta-W$ has zero trace. Its component along $u$ is rapidly decreasing by the last estimate. On the orthogonal complement the inverse of the Dirichlet $L$ on its range is bounded from $L^2$ to $H^2$, by the spectral gap and elliptic regularity on the fixed smooth domain. Consequently the trace estimate for the normal derivative gives
$$
 \partial_\nu v_\eta
    =e^{i\tau\phi}\left(\tau p F+N_1+\tau^{-1}N_2+\tau^{-2}N_3\right)
       +O_{L^2(\partial)}(\tau^{-5/2}).                             \tag{4}
$$
All constants may depend on the fixed leaf and probe.

For any smooth finite-dimensional family of graphs near the leaf these estimates also apply after any fixed finite number of mixed parameter derivatives in the moving chart. To check this use a smooth family of identifications equal to the normal collar maps near the boundary, extended to the interior by a cutoff of the small displacement in a larger collar. In the pulled-back coordinates $s,y$ the phase, scaled distance and cutoff are fixed. Differentiation of the amplitude and residual changes only the polynomial bounds. The inverse needed for the zero-trace difference is the inverse of $L+\Pi_u$, with $\Pi_u$ the orthogonal ground projection, acting from $H^2\cap H^1_0$ to $L^2$. Its pullback is smooth by smoothness of the coefficients and bounded operator inversion, and the projected difference is rapidly decreasing with every fixed mixed derivative. Repeated product differentiation preserves the same powers of frequency because only coefficients and amplitudes are being differentiated at fixed moving collar coordinates. This proves the asserted differentiated estimate without exchanging an uncontrolled limit and a shape derivative.

## 4. Recovering the metric with no first variation data

From (3),
$$
     \operatorname{Re}N_1
        =F\left(\frac{P_s}{4p^2}+\frac{\gamma}{2}\right)
        =\frac F2\left(\partial_s\log\sqrt P-H\right).
$$
Indeed $M_1$ has imaginary tangential terms and its real part on $U_0$ is $\gamma p U_0$. Substituting in (2) and (4) gives
$$
     \mathcal D_\rho(\tau)=
          \tau\int C_1 a^2\,dy+\int C_0 a^2\,dy+
          \tau^{-1}I_{-1}+\tau^{-2}I_{-2}+O(\tau^{-5/2}),            \tag{5}
$$
where
$$
 C_1=2b\beta p,\qquad
 C_0=b\beta\big(\partial_s\log\sqrt P-H\big)+D.
$$
Each coefficient is available by successive limits subtracting earlier terms. A continuous density integrated against all $a^2$ is determined pointwise by taking normalized smooth bumps. The high-frequency limit is taken first at each fixed bump.

On centered balls the last two mean-curvature terms cancel. Since $s=R-r$, the densities at fixed chart and fixed covector satisfy
$$
     C_1(R)=2b(R)p(R),\qquad
     C_0(R)=-b(R)\partial_R\log p(R),\qquad
     p(R)^2=\xi^{\mathsf T}h(R)^{-1}\xi .
$$
Thus the unknown boundary flux cancels from the ratio. This gives the direct reconstruction
$$
          \boxed{\displaystyle
          \frac{1}{p(R,y,\xi)}
             =\int_0^R \frac{2C_0(t,y,\xi)}{C_1(t,y,\xi)}\,dt .}     \tag{6}
$$
The integrand is the derivative of $1/p$. The integration constant is zero because $h(R)/R^2$ tends to the angular metric of the unit tangent sphere. This also proves convergence of the improper integral. The denominator is strictly positive by the boundary point lemma. No monotonicity of $h$ is required.

Taking the coordinate covectors and their pairwise sums gives all entries of $h^{-1}$ by polarization. Formula (5) then gives $b=C_1/(2p)$, hence $d=-\sqrt{b/J}$. The recovered functions are smooth on the open cone, so their derivatives there are determined. Formula (6) needs all earlier radii. In particular the analysis of a single leaf does not set the integration constant.

## 5. Recovering the potential

For any leaf with known metric in a collar and known $b$ on the patch we now know $F$, the geometric terms in (2), and all angular derivatives required by the recursion. Put $C=V-\lambda$ with $\lambda$ fixed at the current leaf. The coefficient $I_{-1}$ in (5) is $2\operatorname{Re}\int F N_2\,dS$. Compute a reference $I_{-1}^{(0)}$ by the same local recursion with $C=0$ and with the **same** $F$. No auxiliary eigenvalue problem is involved. The difference in $U_2$ is $-C(0,y) F z e^{-pz}/(2p)$. Consequently
$$
        I_{-1}-I_{-1}^{(0)}
                =\int b\beta\,\frac{C(0,y)}{p}\,a^2\,dy .           \tag{7}
$$
Localization gives $V-\lambda$ pointwise on the patch. On a full sphere (1) gives $\lambda'(R)=-\int b\,dy$, with the density integrated globally. Integration and a single ground eigenvalue therefore give $\lambda$ and $V$. This requires only the first three coefficients in (5).

For a proper patch use $I_{-2}=2\operatorname{Re}\int F N_3\,dS$. Compute $I_{-2}^{(0)}$ with the boundary function $C(0,y)$ from (7) and its tangential derivatives, setting $C_s(0,y)$ to zero. Now the difference in the right side of the $U_3$ equation is just $-z C_s(0,y)F e^{-pz}$. By (3),
$$
      I_{-2}-I_{-2}^{(0)}
             =\int b\beta\,\frac{\partial_s V}{2p^2}\,a^2\,dy .
$$
At a ball this recovers $-\partial_r V$ on the patch. Integrate along each ray from zero radius. Smoothness at the common center supplies the same unknown value $V(0)$ for every ray, even for a disconnected patch. If $\lambda(R_0)$ is given, (7) fixes the potential itself at any one point of that radius in the patch, fixing the constant. Otherwise adding a constant to the potential everywhere shifts every eigenvalue by that amount and leaves all Hessians unchanged. This proves the theorem.

The proof distinguishes a first **spectral** mode from low spatial frequency of the **actuation**. Only the first spectral mode enters the data. The experiment still calls for unbounded angular resolution. Formula (6) divides by the ground flux and the later formulas subtract large terms before taking limits. No stability for noisy finite measurements follows here.
