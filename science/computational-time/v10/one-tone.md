# The lowest eigenvalue along one shrinking sequence can determine the entire manifold

## 1. Statement

Let $(M,g)$ be a smooth compact connected Riemannian manifold of dimension $n\ge2$ with smooth nonempty boundary, and $V$ a smooth real potential. The operator is $P=-\Delta_g+V$. Only an open boundary patch is accessible. Fix a labeling of that patch by coordinates $y$ in an open ball $S\subset\mathbb R^{n-1}$. No metric on the label set is supplied. Write $r$ for inward distance along the original unit normals. In a collar of any compactly contained subpatch,
$$
               g=dr^2+g_r(y),\qquad M=\{r\ge0\}.
$$
A prescribed graph $\rho(y)\ge0$ supported in the patch removes the layer $0\le r<\rho(y)$. Let $\lambda(\rho)$ be the first Dirichlet eigenvalue on the remaining domain, with the original coefficients there. Displacements are calibrated in normal distance. Labels, distances and the order of the observations are essential data.

**Proposed theorem.** Fix a smaller open ball $S_0$ with closure in $S$. There is one prescribed smooth family $\rho_s$, independent of the unknown manifold, metric and potential, with the following properties.

- It is supported in a compact subset of $S$, vanishes to infinite order at $s=0$, and moves the wall strictly inward on $S_0$ as $s>0$ increases near zero. The corresponding domains are nested.
- For **any** prescribed positive sequence $s_i\downarrow0$, the numbers $\lambda(\rho_{s_i})$ for all sufficiently large $i$ determine $(M,g,V)$ up to a potential-preserving isometry respecting the labels on $S_0$. Even the undeformed eigenvalue need not be supplied.

Only a tail of the sequence is used, so no common lower bound on collar width is necessary. Neither symmetry, a known topology, absence of trapped rays nor a global normal chart is assumed. Two systems are compared using the same graphs in their respective normal coordinates. No claim is made for an arbitrary family, a rigid translation, a finite list of graphs, uncalibrated displacements or noisy data.

**Information content.** Each observation is one real number. The sequence contains infinitely many numbers with unbounded precision. The path is deliberately designed to carry infinitely many independent spatial directions. Its construction in Section 6 separates the Taylor coefficients of the shape functional by distinct decay rates. The derivatives of the resulting *one-variable* measured curve at zero are all zero above order zero. We require the actual values along the sequence. This is an identifiability theorem, with severe instability.

## 2. From shape derivatives to boundary metric derivatives

First suppose the value and all shape derivatives of $\lambda$ at zero are known on all tests supported in $S_0$. These multilinear forms will be called the shape data. For calculation one may extend $g,V$ smoothly a little beyond the wall. A collar diffeomorphism pulls the operator back to a fixed domain. The energy and mass forms depend smoothly on the parameters. Shift by a large constant and use the resolvent projection onto the simple first level to obtain smooth dependence of the positive normalized eigenpair. This also proves smooth dependence of the eigenvalue in a small $C^1$ neighborhood, since the form estimates use at most first derivatives of the graph. Higher spatial estimates on smooth families follow by differentiating the fixed Dirichlet problem and applying elliptic regularity. Inward variations determine the derivatives independently of the extension.

Use $u$ for the positive ground state of unit $L^2$ norm. At a graph let $a$ be its **inward** unit normal derivative, strictly positive by the boundary point lemma. Write $J(r,y)=\sqrt{\det g_r(y)}$. The first derivative density in graph coordinates is
$$
           D\lambda(\rho)[f]=\int B_\rho f\,dy,\qquad
           B_\rho=J(\rho,y)a^2.                                   \tag{1}
$$
Indeed the Eulerian derivative of $u$ has boundary value $-a\beta f$ with $\beta=(1+|d\rho|_{g_\rho}^2)^{-1/2}$. Green's formula gives the boundary integral of $a^2\beta f$ against the surface measure $J\,dy/\beta$. In (1) the Jacobian from the sloping wall cancels the normal component of the displacement.

Fix a small subpatch $U$ and a test $\chi$ supported in $S_0$ identically one near its closure. Use graphs $\rho=t\chi$ and measure derivatives on $U$. They are parallel surfaces there. For $\eta\in C_c^\infty(U)$ real, a constant nonzero coordinate covector $\xi$, and $f_k=\eta e^{ik\xi\cdot y}$, the complex bilinear extension of the real Hessian satisfies
$$
 \frac{D^2\lambda(t\chi)[f_k,\overline{f_k}]}{2k}
       \ \longrightarrow\
   \int_U B_{t\chi}\,\eta^2\,|\xi|_{g_t}\,dy .                      \tag{2}
$$
The numerator is the sum for cosine and sine tests. The convergence holds with any fixed number of $t$ derivatives near zero. We provide the estimate below since interchanging a large tangential frequency with shape differentiation without control could invalidate the argument.

Consequently all derivatives at zero of $B_{t\chi}$ and $B_{t\chi}|\xi|_{g_t}$ are determined by (1) and (2). Integrals against squares determine a smooth density by polarization. Divide the series by $B_{t\chi}$, square and polarize in $\xi$. Inverting the matrix gives all normal derivatives of the metric on $U$. Cover $S_0$ by such subpatches.

For any graph $t h$ supported in $S_0$, (1) and the recovered metric derivatives give the Taylor series of its moving ground state's value and inward coordinate derivative on that graph. Indeed the value is zero and the derivative is
$$
     \partial_r u_{th}|_{r=th}
          =\beta \sqrt{B_{th}/J(th,y)} .                            \tag{3}
$$
Taylor series here mean coefficients to all finite orders. We never assume analyticity in shape.

## 3. Recovering the potential derivatives

On the graph $t\chi$ let $v$ be the Eulerian eigenfunction derivative for $f_k$. It solves
$$
 (P-\lambda)v=D\lambda[f_k]u,\qquad v|_{\partial}=-a f_k,\qquad
 \langle v,u\rangle=0 .
$$
Differentiating (1) on $U$ gives a density $2Ja\,\partial_r v-J_r a^2 f_k$. Indeed the change of normal is tangent, the tangential gradient of $u$ vanishes there, and $\partial_r^2u=-(J_r/J)\partial_r u$ at the parallel wall.

Put $p=|\xi|_{g_t}$, $z=k(r-t)$, $A=-a\eta$. Use a boundary approximation for $v$ of the form
$$
       e^{ik\xi\cdot y-pz}\sum_{j=0}^m k^{-j}P_j(z,y,t)
$$
with a fixed smooth cutoff in $r-t$ supported near zero and equal to one there. Take $P_0=A$. For $j\ge1$ take polynomials in $z$ with $P_j(0)=0$. Indeed
$$
 P-\lambda=-\partial_r^2-(\partial_r\log J)\partial_r
                 -\Delta_{g_r}+V-\lambda .
$$
Taylor expand at $r=t$. After removing the exponential the coefficient at $k^{2-j}$ is
$$
           (-\partial_z^2+2p\partial_z)P_j
             +\text{a polynomial determined by previous terms}.
$$
The polynomial equation has a unique solution with the required zero value, by triangular inversion in descending powers. All coefficients are supported inside the patch. The first occurrence of $V-\lambda$ is at $j=2$, adding $(V(t,y)-\lambda)A$ to that known polynomial, so the contribution to $P_2$ is $-(V(t,y)-\lambda)Az/(2p)$.

For clarity, taking $m=4$ makes the residual in $L^2$ of size $O(k^{1/2-m})$. Indeed the unremoved terms are bounded by $k^{1-m}$ times a fixed polynomial in $z$ times a decaying exponential. The cutoff derivatives cost exponentially little, and the normal integral contributes $k^{-1/2}$ in norm. This argument includes Taylor remainders by bounded derivatives on a compact collar. It is unchanged by any fixed number of $t$ derivatives **in the translated chart**, since the phase is fixed and derivatives of the decaying exponential only add polynomial factors in $z$.

The interior source $D\lambda[f_k]u$ is rapidly decreasing in $k$ by tangential integration by parts in (1). So is the projection of the approximation onto $u$, by the same integration on each collar slice. These bounds also allow any fixed number of parameter derivatives. The difference from $v$ has zero trace. Apply the inverse of $P-\lambda$ with the ground projection added, uniformly bounded from $L^2$ to Dirichlet $H^2$ near the reference domain by simplicity, the gap and elliptic estimates. This inverse varies smoothly in operator norm after a fixed-domain pullback equal to translation on the working patch, by differentiation of the inverse. Thus the same $O(k^{1/2-m})$ bound applies to the error in the $L^2$ normal derivative on the boundary and its parameter derivatives.

The leading derivative is $-kpA$, proving (2). The coefficient of $k^{-1}$ in the unscaled Hessian, after subtracting the terms computed with the scalar zeroth order term $V-\lambda$ set to zero in the polynomial recursion, is
$$
                 \int_U B_{t\chi}\,\eta^2
                         \frac{V(t,y)-\lambda(t\chi)}{p}\,dy.        \tag{4}
$$
The subtraction uses the actual measured $a$ in the amplitude. It is purely local and requires no second physical system. Extract the coefficients successively in decreasing powers of $k$, also after each $t$ differentiation at zero. With the metric derivatives and (1) already available, (4) determines all normal derivatives of $V$ by localization and division. Smoothness permits taking tangential derivatives of the recovered functions.

The resonant boundary calculation is related to [Dambrine and Lamboley](https://arxiv.org/pdf/1410.2586#page=11) and the symbol recursion to [Liu and Tan](https://arxiv.org/pdf/2108.07611#page=10). The [context note](context.md) lists further precedents. Our use of the reduced inverse addresses the Dirichlet pole directly.

## 4. A fixed wall at a moving energy

We now leave the collar. The key distinction is between smooth dependence on shape, where the Taylor series may miss terms flat at zero, and meromorphic dependence on the spectral parameter, where it cannot.

Let $\lambda_0=\lambda(0)$ and $b=\partial_r u_0|_{r=0}>0$. On the original manifold let $N(z)$ be the partial Dirichlet-to-Neumann operator. Prescribe a smooth Dirichlet trace supported in $S_0$, solve $(P-z)u=0$ with zero trace elsewhere, and read the inward derivative on $S_0$. For $z$ off the Dirichlet spectrum the solution is unique. A fixed extension of the trace and the Dirichlet resolvent give a meromorphic family. In particular around the simple ground eigenvalue,
$$
        N(z)=\frac{P_{-1}}{z-\lambda_0}
                       +\sum_{j\ge0}(z-\lambda_0)^j N_j,\qquad
        P_{-1}F=-b\int_{S_0} bF\,dS .                              \tag{5}
$$
The sign follows by Green's formula with the inward normal. Both $b$ and $dS$ are known by (1)–(2). The expansion holds, for example, after testing on arbitrary fixed smooth data and against arbitrary smooth compactly supported observations. By the resolvent formula the regular part is also analytic between fixed sufficiently high Sobolev spaces of traces and responses, with derivative loss allowed.

Fix $h\ge0$ smooth, nonzero, compactly supported in $S_0$. Set $z(t)=\lambda(th)$, so $z'(0)=s_h=\int b^2h\,dS>0$. For small $t>0$ this energy lies strictly between the first two distinct eigenvalues of the original domain. Smoothly continue the moving normalized ground state across its wall to the original wall and call its original-wall value and inward derivative $F(t),G(t)$. Only their Taylor coefficients are needed. The trace $F$ vanishes outside the support of $h$.

All these coefficients on $S_0$ are known. At $r=th(y)$ use (3) and the equation to recover all successive normal derivatives. In the coordinate $v=r-th(y)$ the coefficient of $\partial_v^2$ is $-(1+t^2|dh|_{g_r}^2)$, so one solves recursively for the next derivative using tangential derivatives of the earlier ones. Translation through $-th(y)$ by finite Taylor expansion gives the required coefficients at zero. In particular,
$$
                F(t)=-t b h+O(t^2),\qquad G(t)=b+O(t).
$$
There is no use of elliptic Cauchy existence across a smooth nonanalytic surface. A smooth extension of the function suffices. In the flattened chart one can use ordinary smooth extension from a half-space, or a Taylor polynomial of sufficiently high order for each finite estimate. The equation residual of a smooth extension has every spatial derivative zero at the moving wall, since these derivatives vanish on the interior side. Joint smoothness gives uniform bounds on every compact subpatch. The added strip has width $O(t)$ and the residual vanishes elsewhere, so it is $O(t^m)$ for every $m$ in every fixed Sobolev norm. This includes the edges of the strip by smoothness.

Correct this residual on the original domain with zero trace. Its Dirichlet resolvent has at most a simple pole, losing at most a factor $O(t^{-1})$, also for the normal response by elliptic estimates. Hence on the patch
$$
                  G(t)=N(z(t))F(t)+O(t^\infty).                    \tag{6}
$$
Here $O(t^\infty)$ means smaller than any fixed power in the specified finite-order estimates. In particular the constant term contributed by the pole is $P_{-1}(-bh)/s_h=b$, as required.

After subtracting the pole and the terms already found through $N_{j-1}$, the coefficient of $t^{j+1}$ in (6) is exactly
$$
                              -s_h^j N_j(b h).                       \tag{7}
$$
Higher terms have an extra factor of $t$ because $F(0)=0$. The pole subtraction needs $F$ through order $j+2$, which is available. Since $b>0$ and nonnegative tests span the compactly supported smooth functions, (7) recovers all the operators $N_j$. This is the step that obtains a full frequency-dependent boundary response from a single spectral branch. Local high-frequency coefficients alone would not give this conclusion.

## 5. Global determination by boundary control

For each input and output test the identity theorem for meromorphic functions now determines the response for all $z$, in particular $z=-p^2$ for every sufficiently large positive real $p$. This determines the time-dependent local wave Dirichlet-to-Neumann operator. Indeed solve $(\partial_\tau^2+P)u=0$ with zero initial data, with smooth Dirichlet sources supported in positive time and in $S_0$. After the Laplace transform in time the solution satisfies the elliptic boundary problem at $-p^2$. The transformed output equals $N(-p^2)$ applied to the transformed input. Smooth compactly time-supported inputs suffice, and wave energy estimates permit exponential growth since $V$ is bounded below. Uniqueness of the Laplace transform gives equality of all the time responses for two candidates with the same observations.

Apply [Kurylev, Oksanen and Paternain, Theorem 1.1](https://arxiv.org/pdf/1509.02645#page=3) to the trivial Hermitian line with its ordinary connection and scalar potential. The metrics on $S_0$ have already been identified. The label identification with the identity on scalar fibers intertwines the wave operators. Take the observation time $2T$ with $T$ larger than the maximum distance to the patch in either compact manifold. This is possible because all times are available. Their theorem gives an isometry extending the patch identification and carrying the potentials to one another. The final global determination is an established theorem. Our proposed contribution is the reduction to its data.

## 6. One path and countably many scalar readings

Here is a direct encoding of the shape data for smooth, possibly nonanalytic systems. The next section gives an alternative using finitely many scalar controls.

Fix $\alpha\ge0$ smooth, equal to one near $\overline{S_0}$ and compactly supported in $S$. Choose smooth real $f_j$ compactly supported in $S_0$ with span dense among such tests in the smooth topology. For example use a sequence of cutoffs on an exhaustion, times polynomials with rational coefficients. Choose $1<\gamma_1<\gamma_2<\cdots$ tending to infinity so that every finite subset together with 1 is linearly independent over the rationals. One explicit choice is $\gamma_j=\pi^j$ by transcendence of $\pi$. Take strictly positive $a_j$ so small that
$$
      \sum_j a_j\gamma_j\|f_j\|_\infty<1/2,\qquad
      \sum_j a_j(1+\gamma_j)^m\|f_j\|_{C^m}<\infty
                       \quad\text{for every }m .
$$
For example take $a_j=2^{-j-2}(1+\gamma_j)^{-j}/(1+\|f_j\|_{C^j})$. Put $x=e^{-1/s}$ for $s>0$, and use the displacement
$$
                \rho_s=x\alpha+\sum_{j\ge1} a_j x^{\gamma_j} f_j . \tag{8}
$$
Its derivative in $x$ is at least $1/2$ on $S_0$ and nonnegative elsewhere for $0<x<1$. After extension by zero for $s\le0$ the path is smooth and flat at zero, since any fixed number of derivatives costs only powers of $1/s$ and of $\gamma_j$ against exponential decay.

For any finite order $A$, omit all terms with $\gamma_j>A$ at a cost $o(x^A)$ in $C^1$. The eigenvalue changes by $o(x^A)$ as well by local smoothness. Taylor expand the remaining finite-variable shape map past order $A$ with the ordinary finite-order remainder. In a multi-index $\nu$ including index 0 for $\alpha$, the powers
$$
                      \nu_0+\sum_{j\ge1}\nu_j\gamma_j
$$
are distinct and locally finite. Each coefficient is the corresponding mixed shape derivative at zero times the known factor $\prod_{j\ge1}a_j^{\nu_j}/\prod_{j\ge0}\nu_j!$. Thus successive subtraction, division by the indicated power and passage to the limit along **any** sequence $x_i=e^{-1/s_i}\to0$ gives every coefficient. Equivalently the first differing coefficient of two systems would dominate their difference on that sequence. Continuity and multilinearity supply the shape data on all tests in $S_0$. This proves the theorem.

## 7. A version with only finitely many control parameters

The countable list of spatial patterns in (8) can be replaced by a tapered offset plus a single tapered exponential of a quadratic polynomial. The wall is still a labeled continuum. The coefficients of the polynomial change with $s$.

Choose coordinates on a neighborhood of $\overline{S_0}$ in the positive orthant. Take $\chi$ smooth, positive in $S_0$, zero outside and flat on its edge. Let $m(y)$ list all linear and quadratic monomials once, $d=n-1$, $N=2+d+d(d+1)/2$, $\beta_*=2^{1/N}$. For $s>0$ put
$$
 \begin{aligned}
     t&=e^{-1/s},\quad c=e^{-\beta_*/s},\qquad
       z_i=e^{-\beta_*^{i+1}/s}\quad(1\le i\le N-2),\\
     \rho_s&=t\chi+c\chi\exp(-|y|^2+z\cdot m(y)).
 \end{aligned}                                                    \tag{9}
$$
This is strictly increasing on $S_0$ and zero outside. **The theorem holds with this path as well.** Here are the additional points needed to prove it.

### Which derivatives are available

Consider the smooth function of independent variables $(t,c,z)$ obtained by applying $\lambda$ to the second line of (9). The rates $1,\beta_*,\ldots,\beta_*^{N-1}$ are rationally independent by Eisenstein's criterion at 2. Exactly the finite Taylor argument of Section 6 yields every mixed derivative at zero. In particular we have every $t$ derivative at zero of the eigenvalue, its first variation and its Hessian at $t\chi$, initially tested on the common profile $\chi\exp(-|y|^2+z\cdot m(y))$ through all its $z$ derivatives at zero.

These determine the linear and bilinear forms on every pair of interior tests. Indeed by differentiating in $z$ we test the linear functional against $\chi e^{-|y|^2}$ times any polynomial. In the bilinear case we obtain symmetric polynomials generated by $y+y'$ and $yy^\top+y'y'^\top$ multiplying the product of the two base profiles. These generate every polynomial invariant under exchanging $y,y'$, since the difference variable enters only in even total degree, and
$$
 (y-y')(y-y')^\top=2(yy^\top+y'y'^\top)-(y+y')(y+y')^\top .
$$
Apply this to the symmetrization of any product of two polynomials. Smooth compactly supported tests divided by the positive base profile extend by zero near the edge. They admit polynomial approximation with any prescribed finite number of derivatives, by Gaussian smoothing followed by Taylor approximation of the resulting entire function on a compact set. Continuity proves the assertion. This diagonal argument also appears in the [Robin version](robin.md).

### Recovering jets under a nonuniform offset

In contrast to Section 2 we now have only the single offset $t\chi$. Let $w=t\,d\chi$, $k_0=g_{t\chi}+ww^\top$ the induced metric, and $\beta=(1+|w|^2_{g_{t\chi}})^{-1/2}$. The principal density in (2) becomes $B_{t\chi}\beta|\xi|_{k_0}$. To see this, use inward boundary normal coordinates of the moving leaf. The boundary amplitude is $-a\beta\eta$. The variation of $a$ is the inward derivative of $v$ plus the displacement applied to the gradient of $u$ and the variation of the normal paired with that gradient. The last term vanishes because the normal varies orthogonally to itself under covariant differentiation. The displacement term uses only the boundary Hessian of $u$, determined by the boundary metric, second fundamental form, $a$ and its tangential derivatives, since the trace is zero and the equation gives the second normal derivative. It is order zero in the test. Thus the calculation in Section 3 applies in moving normal coordinates. Smooth dependence of the normal chart on $t$ permits all finite parameter derivatives by the same fixed-coordinate estimate.

Dividing by $B_{t\chi}$, squaring and polarizing determines the series of $M=\beta^2 k_0^{-1}$. Since $w^\top M w=\beta^2(1-\beta^2)$ we take the unique series root starting at $\beta^2=1$. This gives $g_{t\chi}=\beta^2 M^{-1}-ww^\top$. At each point in $S_0$, $\chi>0$ gives all original normal metric derivatives. They also give the metric derivatives in moving normal coordinates by the geodesic equation. In (4) the multiplier of $V-\lambda$ becomes $B_{t\chi}\beta/|\xi|_{k_0}$ by the same amplitude substitution. Hence we recover all original potential derivatives in the patch.

### Why two variation slots suffice

Use (6) first with $h=\chi$. In addition use its first derivative in $h$ along any compactly supported test $f$ in $S_0$, at $h=\chi$. Small variations $\chi+\epsilon f$ remain nonnegative. The needed derivatives of $z(t)$ and (3) are available since
$$
 \left.\partial_\epsilon\right|_0 D\lambda(t(\chi+\epsilon f))[g]
                         =tD^2\lambda(t\chi)[f,g].
$$
The coefficients of $F,G$ and their first profile variations are therefore known. The flat residual argument may be differentiated as well, by taking a smooth extension jointly in the two parameters or differentiating the finite-order Taylor identities. Traces supported on $\overline{S_0}$ that arise in this argument are flat at its edge whenever extended by zero, in particular the coefficients of $F$. This follows from smoothness and vanishing off the closed patch. They can be approximated in every smooth norm by cutting off a shrinking edge layer. Previously determined operators act on them by continuity. No division at the edge is required.

At step $j$, (7) for $\chi$ gives $N_j(b\chi)$. Differentiating (7) then gives $N_j(bf)$ because the scalar derivative of $s_h^j$ and $N_j(b\chi)$ are known and $s_\chi>0$. This proves the same global determination with (9). In particular the data are concentrated in one moving eigenvalue, while the response of the other modes is implicit in its derivatives. No finite set of scalar measurements or finite error tolerance follows from this encoding.

### Another realization with three scalar parameters

For arbitrary dimension one can trade profile simplicity for a shorter parameter list. Enumerate the coordinate monomials on the positive label set as $f_j$ for $j\ge0$. With positive coefficients $a_j$ small enough to ensure convergence with every spatial derivative for $|z|\le 1$, use
$$
       \rho=t\chi+c\chi\sum_{j\ge0}a_j z^{3^j}f_j .
$$
Take the same path rule as in (9) with three variables and $\beta_*=2^{1/3}$. The series is analytic at zero and the path nested. A first derivative in $c$ tests the monomials separately. In the second derivative the exponents $3^j+3^k$ identify each unordered pair uniquely by base-three expansion, including the diagonal. This gives the same linear and bilinear data by polynomial approximation. Here the spatial profile itself stores an infinite series. This option gives no finite-resolution advantage.
