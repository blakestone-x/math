# Recovering an unknown manifold from one controlled Robin eigenvalue

## 1. What is measured

Let $M$ be a smooth compact connected Riemannian manifold of dimension $n\ge2$ with nonempty smooth boundary. The metric $g$, smooth real potential $V$ and smooth real Robin coefficient $\omega$ are unknown. For a prescribed change $a$ of the coefficient, write $\lambda(a)$ for the **lowest** eigenvalue of
$$
        (-\Delta_g+V)u=\lambda u,\qquad
        \partial_\nu u+(\omega+a)u=0.
$$
The normal points out. The only accessible part of the boundary is a nonempty labeled open patch. We may use a smaller connected coordinate ball $\Gamma$ whose closure lies there. Choose coordinates $x$ with values in a bounded subset of the positive orthant, and a smooth taper $\chi$ supported on $\overline\Gamma$, positive throughout $\Gamma$, flat at its edge. All prescribed changes are known as functions of the labels. The physical surface density is unknown.

**Proposed theorem.** The following data determine the isometry type of $(M,g)$ and the functions $V,\omega$ up to the corresponding identification. Take the vector $m(x)$ of all linear and degree-two monomials in the $d=n-1$ coordinates. Set $N=2+d+d(d+1)/2$, $\beta=2^{1/N}$. For $s>0$ let
$$
 t=e^{-1/s},\qquad b=e^{-\beta/s},\qquad
 z_j=e^{-\beta^{j+1}/s}\quad(1\le j\le N-2).
$$
Measure only the number $\lambda(a_s)$ at each point of **any sequence** $s_k\downarrow0$ of distinct positive numbers, with
$$
       a_s(x)=t\chi(x)+b\chi(x)\exp\big(-|x|^2+z\cdot m(x)\big)        \tag{1}
$$
on the patch and zero elsewhere. This is one fixed, smooth, nonnegative family, pointwise increasing in $s$ and flat at zero. There is also a **real analytic control through the original coefficient**, with a nonzero first derivative. Instead of (1) one may use only the measurements $\lambda(A_\sigma)$ along any sequence $\sigma_i\downarrow0$ of distinct positive numbers, where
$$
                         A_\sigma=\sigma a_{1-\sigma}.            \tag{1a}
$$
This family is real analytic near zero, $A_0=0$, and $A'_0=a_1$ is strictly positive on $\Gamma$. It increases pointwise there for small positive $\sigma$. Indeed after removing the common factor $\chi$ the derivative is uniformly positive at zero on the closure. The conclusion also holds with the value, first and second impedance variations at every scalar bias $t\chi$ for $t$ in a neighborhood of zero.

The one-parameter statement is an **exact uniqueness** assertion. The family is designed to encode many coefficients at very different scales. Observing them would require unbounded relative precision. It gives no stable experimental protocol or claim for finite data. The exponential rates are known, as are the coordinate labels. The measurements do not include boundary fluxes or eigenfunctions.

The prior result used in the final step is [Kurylev, Lassas and Weder, Theorem 1.3(b)](https://arxiv.org/pdf/math/0406582#page=4) ([journal article](https://doi.org/10.1088/0266-5611/21/5/011)). They use every eigenvalue, including multiplicities, at all sufficiently small local changes in Robin impedance. We reduce those data to observations of the lowest branch. The intervening argument does not assume the higher eigenvalues simple. The manuscript makes no claim of priority.

## 2. Why one path can encode independent variations

For any real smooth bias the ground state is simple, with a normalized eigenfunction $u$ positive up to the boundary. Indeed minimization permits a nonnegative minimizer, the strong minimum principle gives interior positivity and the boundary point lemma excludes a boundary zero in view of the Robin condition. Simplicity follows since the absolute value of a minimizer also minimizes and an orthogonal second minimizer would change sign. The closed form on $H^1(M)$ is
$$
 \int_M (|\nabla u|^2+Vu^2)\,d\mathrm{vol}_g+
        \int_{\partial M}(\omega+a)u^2\,dS.
$$
The trace inequality with an arbitrarily small relative gradient bound gives coercivity after a sufficiently large scalar shift, uniformly on bounded sets of controls. A convergent inverse series for the shifted form operator from $H^1$ to its dual, compact embedding in $L^2$ and a contour about the simple eigenvalue give real analytic dependence on $a$ in $L^\infty$. This also gives the normalized branch in $H^1$, with smoothness in space for smooth controls.

Consequently
$$
            F(t,b,z)=\lambda(t\chi+b h_z),\qquad
            h_z=\chi\exp(-|x|^2+z\cdot m(x))
$$
is a real analytic function of $N$ independent real parameters near the origin. The $N$ numbers $1,\beta,\ldots,\beta^{N-1}$ are rationally independent by Eisenstein's criterion applied to $X^N-2$. After substitution in (1) each Taylor monomial becomes $e^{-c/s}$ for a distinct nonnegative exponent $c$, with only finitely many below any bound. If two such functions differed as germs there would be a least exponent with nonzero difference. Dividing the difference on the path by its exponential and sending $s$ to zero gives that nonzero coefficient. Absolute convergence at a small fixed $s$ dominates all remaining terms after this division. Equality along the given sequence rules this out. Thus the sequence determines the germ, including its values at small **negative** $t$.

For (1a) the measured function is real analytic on $(-\infty,1)$ since the form perturbation is analytic there and the lowest eigenvalue stays simple for every finite real bias. Equality on the given sequence yields equality near zero and hence on the connected interval up to $\sigma=1$. As $\sigma\uparrow1$, put $s=1-\sigma$. We now evaluate $F(\sigma t,\sigma b,z)$ instead of $F(t,b,z)$. Each monomial in the earlier expansion gains a factor $\sigma^{j+k}$ where $j,k$ are its degrees in $t,b$. These factors are bounded by one and converge to one. The same least-exponent argument gives equality of multivariate germs. The analytic continuation is an additional source of instability, even though the physical input near the measurement point has nonzero slope.

In particular at each such fixed bias we know $\lambda(t\chi)$ and the first and second derivatives with respect to $b$ at zero for all small $z$. The next observation explains why the particular profiles in (1) suffice.

### A lemma on diagonal tests

Let $L$ and $B$ be a continuous linear functional and a continuous symmetric bilinear form on smooth functions on the boundary. Knowledge of $L(h_z)$ and $B(h_z,h_z)$ for $z$ near zero determines them on all smooth functions compactly supported in $\Gamma$. This lemma applies to shape variations as well as impedance variations, with the specified fixed chart and taper.

Indeed, derivatives of $L(h_z)$ at zero yield tests against $h_0$ times any polynomial. For the bilinear form write the action on $h_0(x)h_0(y)P(x,y)$ by linearity from monomials in $x,y$, using the two slots separately. Parameter derivatives determine this action for every polynomial in the entries of
$$
                     x+y,\qquad xx^{\mathsf T}+yy^{\mathsf T}.
$$
These generate all polynomials symmetric under simultaneous interchange of the two vectors. In coordinates $v=x+y$, $w=x-y$ an invariant polynomial is even in $w$, so each monomial in $w$ factors into products $w_i w_j$. Use
$$
             ww^{\mathsf T}=2(xx^{\mathsf T}+yy^{\mathsf T})-vv^{\mathsf T}.
$$
Symmetrizing $P(x)Q(y)$ therefore gives $B(h_0P,h_0Q)$ for all polynomials $P,Q$. For any test compactly supported in $\Gamma$, its quotient by $h_0$ extends smoothly by zero in the chart. Approximate that extension on the compact chart closure by polynomials with any required finite number of derivatives. One proof takes a compactly supported smooth extension to Euclidean space, convolves with a narrow Gaussian, then approximates the entire convolution by Taylor polynomials on the compact set. Multiplying back and passing to the limit proves the lemma.

## 3. The Cauchy relation at a pole

Fix such a $t$, put $E=\lambda(t\chi)$, and let $u$ denote the positive normalized eigenfunction there. Use a fixed known density $dx$ on the patch and write $dS=J\,dx$. Denote the Robin boundary operator at the bias by $B_t=\partial_\nu+\omega+t\chi$. For each real test $h$ supported in the patch, the first variation is
$$
       D\lambda[h]=\int_\Gamma h p^2\,dx,\qquad p=\sqrt J\,u|_\Gamma>0 .
$$
Thus $p$ is known despite the unknown $J$. The derivative $v_h$ of the normalized eigenfunction satisfies
$$
 \begin{aligned}
 (-\Delta_g+V-E)v_h&=D\lambda[h]u,\qquad B_t v_h=-hu,\\
 \langle u,v_h\rangle_{L^2(M)}&=0,\qquad
 D^2\lambda[h,k]=2\int_\Gamma k p\,\sqrt J\,v_h\,dx .
 \end{aligned}                                                       \tag{2}
$$
These follow by differentiation of the form, equation and normalization. Hence the weighted boundary value $\sqrt J\,v_h$ is known for every such $h$.

Let a boundary pair consist of $F=\sqrt J\,B_t v$ and $Y=\sqrt J\,v$ on $\Gamma$, where $v$ solves the homogeneous interior equation at $E$ and $B_t v=0$ elsewhere. Restrict $F$ to smooth functions compactly supported on the patch. The full relation is
$$
  \int_\Gamma pF\,dx=0,\qquad
  Y=\sqrt J\,v_{-F/p}|_\Gamma+c p,\qquad c\in\mathbb R .              \tag{3}
$$
Green's identity forces the first equality. When it holds, the derivative in (2) is a homogeneous solution with precisely that source. All other solutions differ by a multiple of $u$ by simplicity. This is why division by a nonexistent inverse at the pole is unnecessary.

## 4. Recovering all the spectra

Take now any small real smooth control $a$ compactly supported in $\Gamma$. For the same interior solution its weighted Robin source with coefficient $\omega+a$ is
$$
                              F_a=F+(a-t\chi)Y.                    \tag{4}
$$
The taper touches the edge of $\Gamma$, so one technical point is important. Formula (3) extends to smooth $F$ supported on $\overline\Gamma$ and flat at the edge. Indeed $p$ is strictly positive on the compact closure and $F/p$ extends smoothly by zero there. Such tests are smooth limits of interior tests by cutting off a shrinking edge layer, using infinite order vanishing. Thus (2) also determines the required derivative. The smooth outputs in (3) extend up to the edge for these sources. In particular (4) can be inverted as a relation on this enlarged source class for any compactly supported $F_a$.

Choose a fixed closed interval of negative $t$ of positive length inside the parameter neighborhood. There $E$ is strictly below $\lambda(0)$, since $dE/dt=\int_\Gamma\chi p^2\,dx>0$. For all sufficiently small $\|a\|_\infty$ that entire interval of energies is below $\lambda(a)$ by continuity. In a comparison of two systems use the smaller common threshold. Consequently (3)–(4) give the graph of the local Robin-to-Dirichlet operator at these energies, sending $F_a$ to $Y$. For each such $F_a$ existence and uniqueness hold by ordinary coercivity below the spectrum. Conversely its solution has $F=F_a-(a-t\chi)Y$ in the enlarged source class, so none is lost.

For fixed $a$ this response is meromorphic in the spectral parameter. For example, solve first for the same source at a fixed real $z_0<\lambda(a)$. To the solution $v_0$ add
$$
               (z-z_0)(A_a-z)^{-1}v_0 ,
$$
where $A_a$ is the self-adjoint operator with homogeneous Robin condition. Taking the weighted trace gives the continuation. Scalar pairings against compactly supported tests suffice for the identity theorem. For a real orthonormal basis $\phi_j$ of the eigenspace at $\mu$, the coefficient of $(\mu-z)^{-1}$ is
$$
           F_a\longmapsto
           \sum_j p_j\int_\Gamma p_j F_a\,dx,\qquad
           p_j=\sqrt J\,\phi_j|_\Gamma .
$$
This follows from Green's formula at $z_0$. The $p_j$ are linearly independent. Any vanishing combination gives an eigenfunction with zero trace and normal derivative on an open boundary patch by the common Robin condition, hence zero by boundary unique continuation. The rank therefore gives the multiplicity and no eigenvalue disappears.

We now have all eigenvalues with multiplicities at every sufficiently small local perturbation, as in [Theorem 1.3(b) of Kurylev, Lassas and Weder](https://arxiv.org/pdf/math/0406582#page=4). Reverse the sign of the impedance and its variations for their inward normal convention. That theorem concludes the proof. Because we only used the measured lowest value and the first two variations at a continuum of scalar biases after Section 2, the simpler data assertion follows as well.

## 5. Tests and limitations

[The finite diagnostic](robin_check.py) tests the conversion (2)–(4) on a connected matrix model with unknown positive boundary weights. It also checks generation of symmetric polynomial pairs and exhibits the scale separation in (1). No discretization of a manifold or recovery from noisy measurements is claimed. The difficult analytic continuations and the invoked global theorem are outside the scope of the tests.
