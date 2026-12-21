# Prescribing the first Dirichlet eigenvalue of every centered ball

## 1. Geometry

Write $c_n$ for the first Dirichlet eigenvalue of the Euclidean unit ball in dimension $n\ge2$. A smooth model with a pole has
$$
   ds^2=dx^2+f(x)^2\,d\Omega_{n-1}^2,\quad
   f(0)=0,\quad f'(0)=1,\quad f(x)>0\quad(x>0)
$$
with $f$ smooth and odd across zero. Here $x$ is distance to the pole and the angular metric is the unit round sphere. Use the whole radius range $0<R<R_*$, possibly $R_*=\infty$. In the latter case the resulting metric is complete, since distance from the pole is proper. Radial lines are its geodesics from the pole and the polar chart has no further singularities.

**Proposed range and rigidity theorem.** A smooth function $\Lambda$ on this radius range is the first Dirichlet eigenvalue of every corresponding centered ball in some such model precisely when
$$
 \Lambda>0,\qquad \Lambda'<0,\qquad
 \Lambda(R)=c_n/R^2+H(R)
 \quad\text{with }H\text{ smooth and even across }0.               \tag{1}
$$
The model is unique. There are no bounds at the far end of the radius range in this statement.

**Consequence.** For *every* smooth complete Riemannian $n$-manifold with a pole there is a unique complete rotationally symmetric model with the same first eigenvalue at **every** radius about the pole. The local version holds out to the injectivity radius. This matches one eigenvalue curve. It gives no general isometry or match of higher eigenvalues, volumes, or areas.

The distinction is significant. [Gimeno and Sarrión-Pedralva](https://files.ele-math.com/articles/jmi-16-28.pdf) preserve the areas of geodesic spheres and get a sharp upper bound on the eigenvalue, with equality characterized by radial mean curvature. Here we preserve the eigenvalue itself and let areas change. [Borisov and Freitas](https://arxiv.org/abs/1603.02399) study the forward problem and small-ball expansions. [Bessa and Montenegro](https://arxiv.org/abs/math/0507318) give comparison results and examples illustrating the limits of rigidity. Our range theorem depends on the accompanying [global inverse theorem](horn.md) and awaits independent review.

### Necessary conditions for any smooth metric before the cut locus

Use normal coordinates and pull back to the fixed unit ball by $z\mapsto Rz$. After removing the factor $R^2$ in the metric the coefficients are $g_{ij}(Rz)$. The scaled eigenvalue $R^2\Lambda(R)$ is smooth in $R$ including at zero, with value $c_n$ there, and even since reflection $z\mapsto-z$ identifies the two signs. For smooth dependence, on a neighborhood of any given $R$ the Dirichlet energy and mass forms on the fixed $H_0^1$ depend smoothly in operator norm. By coercivity the energy operator is an isomorphism onto the dual, with a smoothly varying inverse. Compose that inverse with the mass form to get a smooth compact operator on $H_0^1$. Its simple isolated leading eigenvalue varies smoothly by the resolvent projection. Evenness and Taylor's formula with integral remainder yield the last condition in (1).

Positivity is the Dirichlet inequality. For the negative derivative take a positive normalized ground state $u$. Differentiating at fixed interior points gives $(-\Delta-\Lambda)\dot u=\Lambda' u$. Differentiating the zero trace on the unit-speed moving boundary gives $\dot u=-\partial_\nu u$. Green's identity gives $\Lambda'=-\int_{\partial B_R}|\partial_\nu u|^2<0$ by the boundary point lemma. Differentiation up to the boundary follows on the fixed smooth ball by elliptic regularity applied to the differentiated equations, or equivalently by the Dirichlet shape derivative formula.

### Recovering regularity at the pole

We prove a useful endpoint assertion for the horn theorem. Fix any $C_*>0$ and suppose $E(t)=G(e^t)$ with $G$ smooth down to zero, $G(0)=C_*$. Suppose also $E>0$ and $2E-E'>0$. On every truncated interval with finite upper endpoint strictly inside the range, the bounds of the horn theorem hold by compactness and the limiting values at zero radius. Thus there is a unique $r$ locally in the sense of that theorem. The inverses patch because earlier lengths depend only on the earlier input. Write $r_*$ for the constant inverse of $C_*$.

We claim $r(\log R)$ has a representative smooth down to $R=0$ with value $r_*$. It is even across zero for even $G$, and differs from $r_*$ by $O(R^2)$ if $G'(0)=0$. The issue is that the inverse takes values only in uniformly local $L^2$, where point evaluation is unavailable.

For small $R$ use the translated observations
$$
                    E_R(u)=G(R e^u),\qquad -\infty<u<0 .
$$
They form a smooth family in the $Z$ norm from the horn theorem including at $R=0$. Indeed every parameter derivative and its first two $u$ derivatives are uniformly controlled by smooth functions on a compact interval of radii, with a uniform Taylor remainder. Smooth extension of $G$ permits negative $R$ locally. The same argument works around every positive $R$ in the range. The analytic inverse gives a smooth family of $X$ inputs. At endpoint $u=0$ the regular Laurent coefficient $B_1$ in (3)–(5) of the horn proof is an analytic scalar functional of this input by the kernel and contour argument there. It uses only $u<0$. For a translated input it is exactly the coefficient at $\log R$ by continuity. Therefore
$$
          r(\log R)=q/2-B_1-q'/(2q),\qquad q=2-E'/E                \tag{2}
$$
gives a smooth representative, since $q'$ here can be calculated from the ordinary derivatives of $G$ at $R$ using $R\,d/dR$. At zero this gives the constant input. All terms respect parity for even $G$ and have zero first derivative if $G'(0)=0$. This proves the claim without taking traces of general $X$ functions.

### Sufficiency and uniqueness

The ground state on a model ball is radial by simplicity and invariance. Its variational problem is the horn problem with area $A=f^{n-1}$. In fact the finite weighted energy and mass domain for the radial pressure equals the radial $H_0^1$ domain. Near zero the weight is comparable to $x^{n-1}$. Truncate the function in value first, then cut it off at the point using cutoffs of arbitrarily small gradient energy. For $n>2$ take an ordinary cutoff at scale $\epsilon$, and for $n=2$ a linear ramp in $\log x$ between $\epsilon^2$ and $\epsilon$, of energy $1/|\log\epsilon|$. Interior smoothing finishes the approximation.

For (1) take $G(R)=R^2\Lambda(R)$. Its two positivity conditions are exactly $E>0$ and $2E-E'=-R^3\Lambda'(R)>0$. The Euclidean area $x^{n-1}$ gives $r_*=(n-2)/2$ for $C_*=c_n$. Equation (2) therefore gives a smooth even $h(x)=r(\log x)-r_*$ vanishing to order two at zero. Set
$$
       f(x)=x\exp\left(\frac{2}{n-1}\int_0^x h(y)\frac{dy}{y}\right).
$$
This is positive for $x>0$, smooth and odd at zero with derivative one. Those conditions suffice for smoothness of the metric in Cartesian coordinates, since $(f(x)/x)^2$ is smooth even with value one. Its horn area has exactly the recovered input. This proves existence. Conversely any candidate model has admissible input on each finite interior truncation by smoothness at zero, so horn uniqueness and $f'(0)=1$ give uniqueness. The necessary conditions just proved for a general metric imply the stated consequence.

## 2. Smooth potentials of either sign

In the Euclidean ball add a real radial potential $V(x)$, smooth as a function of radius down to $x=0$. We allow odd derivatives there when only a smooth radial profile is required. The potential is smooth as a function of Cartesian coordinates at the origin precisely for even profiles.

**Proposed theorem.** The range of the first Dirichlet eigenvalue curve is exactly
$$
          \Lambda'(R)<0,\qquad \Lambda(R)=c_n/R^2+H(R)
                        \quad\text{with }H\text{ smooth down to zero}.    \tag{3}
$$
There is a unique such $V$. Even profiles correspond exactly to even remainders. For $n=3$ this is also the exact range and uniqueness theorem for **all smooth signed potentials on an ordinary interval**, with Dirichlet conditions at both ends and $c_3=\pi^2$. Multiplication of the radial eigenfunction by $x$ gives the interval operator. Equivalently the two energy forms agree on test functions supported away from zero after this multiplication and close to the stated domains.

Necessity follows as in Section 1 using the bounded multiplication operator $R^2 V(R|z|)$ on the unit ball. Its first derivative vanishes at zero and its dependence on $R$ is smooth in the uniform norm. No spatial differentiability at the center is needed for this claim. The shape derivative uses only regularity near the boundary and the unchanged physical potential in the common interior.

For sufficiency first work up to any finite interior radius. Add a constant $C$ making $\Lambda+C$ strictly positive there, allowing a little slack in the radius. Apply the horn theorem and (2) with $G(R)=c_n+R^2(H(R)+C)$. Write
$$
  w(x)=\exp\left(\int_0^x [r(\log y)-r_*]\,\frac{dy}{y}\right),
   \qquad V(x)=\frac{w''(x)+(n-1)w'(x)/x}{w(x)}-C .
$$
The recovered $w$ is smooth, positive, $w(0)=1$ and $w'(0)=0$. Therefore $V$ is smooth in radius, with evenness when prescribed. The substitution $u=wp$ gives
$$
 \int_0^R x^{n-1}\big(|u'|^2+(V+C)u^2\big)\,dx
               =\int_0^R x^{n-1}w^2 |p'|^2\,dx.
$$
Integrate by parts first on compactly supported tests and then use the density argument in Section 1. The mass weight for $p$ is also $x^{n-1}w^2$, which has exactly the prescribed horn input. The lowest eigenfunction for the radial potential can be chosen radial by positivity and simplicity. This proves existence on each truncation.

For uniqueness choose a common large shift so $V_i+C\ge0$ for both candidate potentials on a finite truncation. Solve $w''+(n-1)w'/x=(V_i+C)w$ with $w(0)=1$, $w'(0)=0$. There is a positive smooth solution. Indeed
$$
        w'(x)=x\int_0^1 z^{n-1}(V_i(xz)+C)w(xz)\,dz .
$$
After integration this is a contraction on a short initial interval, then bootstraps to smoothness. Monotonicity while positive and ordinary continuation give the claim. By the same identity both horn areas $x^{n-1}w_i^2$ realize $\Lambda+C$. Their leading coefficient at zero fixes the overall scale, so $w_1=w_2$ and $V_1=V_2$. This also proves consistency under arbitrary choices of shifts and truncations. Exhaustion proves (3) on the whole range, even if the physical energies are unbounded below as $R\to\infty$.

## 3. How much of the curve is indispensable?

On a closed interval of positive radii $[a,d]$, every positive smooth curve with strictly negative derivative is realized by infinitely many smooth models, and likewise by infinitely many regular horns with a cylindrical initial segment. For signed potentials positivity can be dropped. Indeed smoothly continue the curve slightly beyond the ends preserving the strict conditions. Near zero prescribe $c_n/R^2$ for the ball problems or $\pi^2/(4R^2)$ for the horn. Taking the joining radius small gives the correct order of the two endpoint values. On the gap choose a positive smooth function agreeing near the ends with the negatives of the two derivatives. Its integral can first be made arbitrarily small by short collars and a small positive interior value. Add a nonnegative interior bump to achieve exactly the required drop. There are infinitely many choices. Integration now gives a smooth strictly decreasing completion.

Use (1) or (3) for the ball cases. For regular horns use the endpoint argument with $r_*=-1/2$, which gives a smooth positive area after integration, constant on the initial segment by uniqueness. All objects may be continued smoothly outside the observed radii by extending slightly first and then using a smooth cutoff to a positive constant for the area or warping function, or to zero for the potential. Different completions on the gap guarantee different objects already inside $a$. The same construction interpolates any strictly decreasing finite list of values at distinct increasing radii, with the same sign conventions.

Thus perfect continuous data starting at radius zero give a unique solution in each specified class. Even perfect data on a later band leave infinitely many choices. The geometric, potential and horn classes use different conventions, and one curve does not identify which physical mechanism generated it.

## 4. Geometry and forces give the same data

**Consequence for a general background.** Let $(M,g)$ be a smooth complete $n$-manifold with a pole $p$, and $U$ any real smooth potential. Even without symmetry in $g$ or $U$, there exists a unique smooth radial potential on flat $\mathbb R^n$ such that
$$
 \lambda_1(-\Delta_g+U,B_g(p,R))
             =\lambda_1(-\Delta_{\rm flat}+V,B_{\rm flat}(0,R))
                     \quad\text{for every }R>0 .
$$
When this curve is positive it also has a unique representation by a plain Laplace operator on a model geometry. The assertions localize to every radius below the injectivity radius. Indeed the pulled-back scaled potential $R^2 U(\exp_p(Rz))$ preserves smooth dependence and the reflection symmetry in Section 1. The shape derivative remains strictly negative. Apply (3), and (1) in the positive case. No boundedness at infinity or lower bound on the operator on the entire manifold is needed to compare finite balls.

For the pure geometric model the exact potential on flat space is particularly simple. Set $w=(f/x)^{(n-1)/2}$. Then
$$
         V=\frac{w''+(n-1)w'/x}{w}.
$$
The computation of Section 2 shows this directly. In dimension three $V=f''/f$. Thus $f(x)=\sinh x$ and $f(x)=\sin x$ correspond to the constant potentials $+1$ and $-1$, respectively, the latter only before radius $\pi$. In both cases the scaled eigenvalue is $\pi^2\pm R^2$. The [diagnostic](geometry_check.py) reconstructs these warping functions through their logarithmic slopes. It also tests the dimension-dependent center condition on Euclidean balls.

This ambiguity holds for the first Dirichlet eigenvalue as a function of radius around one center. Changing centers, measuring other modes or observing eigenfunctions supplies different data.

## 5. Two curves determine geometry and potential together

There is an important difference between the **first repeated eigenvalue** and the **second eigenvalue**. The former means the smallest spectral value with multiplicity at least two, with no prescribed index. It can lie arbitrarily far down the list.

**Proposed theorem.** Consider a smooth rotationally symmetric model of dimension $n\ge2$ with an unknown smooth radial potential $U$. For every radius record the first eigenvalue $\Lambda_0$ and the first repeated eigenvalue $\Lambda_1$ of the Dirichlet operator $-\Delta_g+U$. These two curves determine both $f$ and $U$ uniquely. In contrast, for every fixed positive integer $m$, even the first $m$ ordered eigenvalues at every radius, counted with multiplicity, can agree for infinitely many distinct pairs on complete models.

Here is an exact range test for the two curves. Check (3) with an even remainder in dimensions $n$ and $n+2$, respectively. Recover the corresponding flat potentials $Q_0,Q_1$ by Section 2. The only further condition is
$$
        D(x):=\frac1{x^2}+\frac{Q_1(x)-Q_0(x)}{n-1}>0
                      \quad(0<x<R_*).                               \tag{4}
$$
Then $f=D^{-1/2}$ and
$$
          U=Q_0-\frac{w''+(n-1)w'/x}{w},\qquad w=(f/x)^{(n-1)/2}.
$$

**Proof.** Separation into spherical harmonics of degree $\ell$ adds $\ell(\ell+n-2)/f^2$ to the radial operator. Radial eigenvalues within any single degree are simple as one-dimensional levels, by ordinary uniqueness at the outer Dirichlet boundary. This simplicity concerns the radial factor. Degree zero has one angular function, and degree one has $n$. The lowest degree-one level lies strictly below the lowest level of every higher degree by comparison of the added potentials, which differ by a strictly positive amount bounded below on each finite ball. One may make the comparison on smooth radial amplitudes supported away from both ends. They form a core by the point cutoff argument and angular projection, or by first cutting off smooth functions near the center and then projecting.

Thus the first repeated eigenvalue is exactly the first degree-one level, even if a radial level crosses it. Below this level all eigenvalues are simple and radial. There is no assumption on the order of the second radial and first degree-one levels.

Multiplication by $w$ as in Section 4 carries the radial problem to dimension $n$ in flat space with potential $Q_0$. For degree one decompose its additional term as
$$
 \frac{n-1}{f^2}=\frac{n-1}{x^2}+(n-1)(f^{-2}-x^{-2}).
$$
The second summand is smooth and even at zero. Writing the flat radial amplitude as $xv$ takes the first summand together with the radial Laplacian to the radial Laplacian in dimension $n+2$ acting on $v$. Indeed the mass weight becomes $x^{n+1}$, and integrating the derivative cross term by parts cancels the inverse-square term. The identities on the cores extend by form closure. The new potential is $Q_1=Q_0+(n-1)(f^{-2}-x^{-2})$. This proves necessity and gives the only possible pair. Conversely (4) makes $f=x(1+x^2(Q_1-Q_0)/(n-1))^{-1/2}$ positive and smooth with the required odd extension and derivative one. The formulas give a smooth radial $U$. The same reductions prove both data are realized.

### Why any fixed number of low modes can fail

Take dimension three, $k>0$, and
$$
   f_k(x)=\frac{x}{\sqrt{1+kx^2}},\qquad
   U_k(x)=-f_k''/f_k=\frac{3k}{(1+kx^2)^2}.
$$
These are complete models with $Q_0=0$, $Q_1=2k$. Thus **all** radial levels are $j^2\pi^2/R^2$ for $j=1,2,\ldots$, while the first repeated level is $c_5/R^2+2k$. For any fixed $m$ choose $a>0$ and $2k>m^2\pi^2/a^2$. At every $R\ge a$ the first $m$ levels are strictly below the first repeated level.

Now take any smooth nonnegative bump $h$ compactly supported in $(a,\infty)$. Replace $f_k$ by $f_k e^{-h}$ and again set $U=-f''/f$. The flat radial potential is unchanged, and the effective degree-one potential can only increase. The first $m$ levels therefore stay identical for every $R\ge a$. For $R<a$ the entire operators agree. Choosing distinct bumps gives an infinite-dimensional family. The same argument allows a common compact region of variation strictly inside a finite maximal radius.

The obstruction holds in **every** dimension $n\ge2$. Keep the same warping functions. Set $U=-(w''+(n-1)w'/x)/w$ so that $Q_0=0$. Before deformation $Q_1=(n-1)k$, and afterward it can only increase. If $d_{n,m}$ is the $m$-th radial Dirichlet level on the flat unit ball, choose $(n-1)k>d_{n,m}/a^2$. Radial scaling gives exactly the previous argument.

The examples can even have strictly positive sectional curvature and positive bounded potentials. On a fixed compact annulus choose bumps small in $C^2$. The strict inequalities $f''<0$ and $0<f'<1$ of the starting model persist there. The radial and tangential sectional curvatures are $-f''/f$ and $(1-(f')^2)/f^2$ where the respective planes exist, with positive limit $3k$ at zero. These formulas follow by the warped product connection, which acts on radial unit normal by $f'/f$ times the identity in tangent directions. Outside the annulus $w=(1+kx^2)^{-(n-1)/4}$ gives a bounded potential by differentiation. Inside, the smallness condition gives a common bound. Adding one common constant makes all potentials positive and shifts every eigenvalue equally. Different positive bumps give different sphere areas as functions of distance, hence distinct pointed geometries.

In particular, the two-curve experiment can require access to arbitrarily high indices. It requires enough spectral information to identify the first multiplicity. This is a different data model from, for example, [joint rigidity from the Dirichlet spectrum on a fixed domain](https://arxiv.org/abs/2503.19866). No conclusion here resolves that fixed-domain problem.
