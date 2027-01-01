# The Reissner–Mindlin thin-domain resolvent rate on variable bilipschitz sections

Blake Stone — 1 January 2027

## Abstract

Buoso and Ferraresso's 2025 paper asks whether the norm-resolvent rate $O(\delta^{1/2})$, which they establish for constant ball or cube sections, remains valid for their general thin domains with bilipschitz varying sections. We prove this upper bound in every thin codimension for the precise free variational problem and its plane-stress limit. The new ingredient is a quantitative anisotropic strain lemma: the horizontal component of an arbitrary bounded-energy test field differs from its slice average by $O(\delta^{1/2})$ on the entire lateral slice boundary. No uniform Korn bound on the shrinking domain is required. We extract transverse rigid rotations by divergence-free tests on common interior balls, then use a two-scale interior convolution on the fixed rescaled domain to isolate the affine fibre variation. A plane-stress corrected lift and the free traction condition on the fixed base turn this bound into a bilinear residual of order $\delta^{1/2}$. The proof works with merely bilipschitz slice charts and with all physical test fields, including those with nonzero transverse means, so also with the mean-zero transverse form restriction used for the source embedding. We distinguish the variational statement from possible inconsistencies in the displayed variable-coefficient strong operator, and make no claim that the exponent is optimal or that the full unconstrained spectrum converges to the reduced one.

## 1. Source and statement

Let $D\subset\mathbb R^q$ be a bounded connected $C^2$ domain, $q=N-d\ge1,\ d\ge1$. Let $B$ be the open unit ball in $\mathbb R^d$. Suppose
$$
 L:D\times B\longrightarrow U,\qquad L(x,z)=(x,L_x(z))
$$
is a bilipschitz homeomorphism, and write $Y_x=L_x(B)$, $U=\{(x,Y):x\in D,Y\in Y_x\}$. This is exactly the slice geometry of [1, (5.1)–(5.3)] with smooth bounded base; each slice map is uniformly bilipschitz by the global assumption. Define
$$
 U_\delta=\{(x,\delta Y):(x,Y)\in U\},\quad
 g(x)=|Y_x|,\quad \bar Y(x)=g(x)^{-1}\int_{Y_x}Y\,dY .
$$
The shape is fixed as $\delta\downarrow0$. The slice volumes are uniformly bounded above and below. Both $g$ and $\bar Y$ are Lipschitz: the slices and their closed images move by at most $C|x-x'|$, and their symmetric difference lies within that thickness of their boundaries. Uniform bilipschitz maps from the ball give uniform $O(r)$ volume of boundary strips of thickness $r$, hence Lipschitz volume and first moments. For the symmetric-difference assertion, use that a homeomorphism of the closed ball maps its interior onto the slice interior: a point at distance greater than $C|x-x'|$ from the boundary of one image stays inside the other, e.g. by homotopy of the boundary maps along a short local base path and invariance of degree (equivalently by uniform convergence of the inverse maps on inner compact sets). On a smooth bounded base, such paths locally have length $O(|x-x'|)$. The same Lipschitz conclusion for $g$ is assumed explicitly in [1]; only the first moment additionally occurs in our optional centered lift.

For real parameters $a>0,\ a+N\lambda>0,\ s>0,\ m_0>0$, use the symmetric gradient $e(\beta)=(\nabla\beta+\nabla\beta^T)/2$, and the physical free positive form
$$
 b_\delta((\beta,w),(\eta,v))=
 \int_{U_\delta}\left[
   a e(\beta):e(\eta)+\lambda\,\operatorname{div}\beta\,\operatorname{div}\eta
  +s(\nabla w-\beta)\cdot(\nabla v-\eta)
  +m_0\beta\cdot\eta+wv\right]\delta^{-d}\,dx\,dy .             \tag{1}
$$
The Hilbert space is the physical vector-scalar $L^2(U_\delta,\delta^{-d}dxdy)$ with mass inner product $m_0\beta\cdot\eta+wv$. Equivalent unweighted norms change only the constants. The form domain is $H^1(U_\delta)^{N+1}$ (free boundary conditions); we may also use its closed subspace with mean-zero transverse vector component on each slice, and the corresponding restricted Hilbert space. This optional restriction is useful for the connecting spaces in [1, Theorem 5.1]. For each fixed $\delta$ Korn's inequality makes the form closed and coercive on $H^1$; the assertion and proof below do not use a Korn constant uniform in $\delta$.

The reduced coefficient is
$$
 \lambda_*=\frac{a\lambda}{a+d\lambda}.
$$
The limit form, on $H^1(D)^{q+1}$ with weighted mass inner product $g(x)(m_0\Phi\cdot\eta+wv)$, is
$$
 b_0((\Phi,w),(\eta,v))=
 \int_D g\left[
      a e_x(\Phi):e_x(\eta)+\lambda_*\,\operatorname{div}_x\Phi\operatorname{div}_x\eta
      +s(\nabla_x w-\Phi)\cdot(\nabla_x v-\eta)
      +m_0\Phi\cdot\eta+wv\right]dx.                            \tag{2}
$$
This is the variational plane-stress limit appearing in [1, §5 and the displayed functional $F_0$ in §6]. The coefficient follows by minimizing the transverse symmetric block $T$ in $a(|H|^2+|T|^2)+\lambda(\operatorname{tr}H+\operatorname{tr}T)^2$; the minimizer is $T=-\lambda\,\operatorname{tr}H\ I_d/(a+d\lambda)$, and the remaining horizontal trace coefficient is $\lambda_*$. In the source material notation one takes $a=E(1-\sigma)/(12(1-\sigma^2))$, $\lambda=E\sigma/(12(1-\sigma^2))$, $m_0=t^2/12$, and the source positive shear coefficient $s$. These satisfy our hypotheses for the physical range $-1/(N-1)<\sigma<1$. The mass convention is exactly the one in the weak forcing; the assertion also holds if the forcing is written without mass weights, by equivalent constants. Notice $a+q\lambda_*=a(a+N\lambda)/(a+d\lambda)>0$.

Let $B_\delta,B_0$ denote the inverses of the positive operators induced by (1),(2); let $E_\delta(\Phi,w)(x,y)=((\Phi(x),0_d),w(x))$. This is an isometry of the mass Hilbert spaces. Our theorem addresses the source norm in (6.2), with variational limit (2).

**Theorem 1.** Under the stated bilipschitz slice assumptions, for all $0<\delta\le1$,
$$
 \|B_\delta E_\delta-E_\delta B_0\|_{H_0\to H_\delta}
     \le C\delta^{1/2}.                                       \tag{3}
$$
The assertion holds for the full physical free form (1), and separately for its restriction to zero transverse mean on each slice. The latter is the operator induced by that restricted form, not an assertion that the unconstrained physical free operator preserves the constraint. The constant depends on the fixed geometry, the material parameters and the base, not on $\delta$.

Buoso–Ferraresso [1, §6, Conjecture and Theorem 6.2] establish (3) for $U_\delta=D\times B_d(0,\delta)$ or the cube product and ask for this rate for general (5.3). Their qualitative compact convergence in the specified connecting setting and their product bound are prior; our result supplies the all-section quantitative upper bound. We do not assert a matching worst-case lower bound. We also do not infer convergence of every eigenvalue of the unrestricted full physical space from (3): (3) is the norm of the embedded-input resolvent difference, not a norm estimate on arbitrary transverse forcing. If the source's constrained compact convergence theorem is used, its established spectral consequences of (6.2) apply in that setting.

**Precision about the reduced operator.** The variable-$g$ weak symmetric-gradient functional is the unambiguous formulation used in the source §6 proof and above. In arXiv v1 and in the published Eq. (5.6) the displayed strong expression (5.6) seems to replace $\operatorname{div}(g\nabla\Phi^T)$ by $\nabla(g\operatorname{div}\Phi)$, which agree for constant $g$ but not in general; the shear display also appears to omit a multiplicative $g$ inside the first bracket. Our result refers to the operator induced by the actual weak functional (2), not such an inconsistent literal differential display. The mass terms in that display also lack the factor $g$ inside the brackets (directly visible on arXiv v1 PDF p.16, and independently verified unchanged in the published 2025 PDF printed p.405, Eq. (5.6)). To distinguish the issue exactly, take a constant circular section of volume $g_0\ne1$, and the scalar constant forcing $f_0=(0,1)$. The physical inverse gives $(0,1)$, since all strains and gradients vanish and the mass term is one. The printed (5.6) instead maps the constant pair $(0,g_0)$ to $(0,1)$. If its literal inverse is used, the norm difference on this forcing is $|g_0-1|\sqrt{g_0|D|}$ at every $\delta$, not even $o(1)$. This observation concerns both the arXiv v1 display and the unchanged published Eq. (5.6), not the weak functional in the paper. The proof below establishes (3) for the actual intended variational $F_0$, including constant sections of every volume. The precise horizontal differential expression of (2) is $g^{-1}[-\operatorname{div}(gS)-g s(\nabla w-\Phi)+g m_0\Phi]$, with $S=a e_x(\Phi)+\lambda_*\operatorname{div}_x\Phi I$, in the non-mass-normalized form. This correction is material when $g$ varies. The formulation (2) agrees with (5.6) when correctly interpreted in its variational sense, and is the limit our proof identifies directly.

## 2. Fixed geometry and anisotropic strain

Use the fixed coordinates $(x,Y)=(x,y/\delta)$ throughout the proof. Write the rescaled physical vector as $(u(x,Y),v(x,Y))$ with horizontal $q$-vector $u$, transverse $d$-vector $v$, and scalar $w$. Normalize the energy norm $\|(u,v,w)\|_{\mathcal E_\delta}=b_\delta((\beta,w),(\beta,w))^{1/2}$, and take it at most one in the test estimates. By positivity of the full symmetric strain (use $a+N\lambda>0$), (1) controls
$$
 \|u\|_2+\|v\|_2+\|w\|_2+\|e_x(u)\|_2
 +\delta^{-1}\|e_Y(v)\|_2
 +\|\delta^{-1}\nabla_Y u+(\nabla_x v)^T\|_2
 +\|\nabla_x w\|_2+\delta^{-1}\|\nabla_Y w\|_2\le C.          \tag{4}
$$
All norms in the rest of the proof are on the fixed $U$ unless indicated. The mixed strain controls exactly the sum shown; the transpose simply pairs entries $\partial_{Y_a}u_i$ and $\partial_{x_i}v_a$. Apply fixed-domain Korn to the vector $(u,\delta v)$ on $U$: its ordinary symmetric gradient is bounded by (4), since the horizontal block is $e_x(u)$, mixed block is $(\nabla_Yu+\delta\nabla_x^Tv)/2$, and transverse block is $\delta e_Y(v)$. Its ordinary $L^2$ norm is bounded. Hence
$$
 \|u\|_{H^1(U)}+\delta\|v\|_{H^1(U)}\le C.                   \tag{5}
$$
This is a fixed-domain application, not the false uniform full gradient estimate for physical fields on $U_\delta$. The bilipschitz image of the smooth-base product is a John domain and admits the requisite Korn inequality. For each connected component the same argument applies; a smooth connected base suffices as in the source.

We need an improved structural estimate for the transverse component in (4). On each slice $Y_x$, Korn modulo rigid motions gives
$$
 v(x,Y)=c(x)+R(x)Y+r(x,Y),\quad R(x)^T=-R(x),
 \qquad \|r\|_{L^2(U)}\le C\delta,\quad
 \|c\|_{L^2(D)}+\|R\|_{L^2(D)}\le C.                         \tag{6}
$$
Indeed every slice is a uniformly bounded bilipschitz image of the ball; its John constant and Poincaré constant are uniform. The usual quantitative John-domain Korn inequality on gradients modulo their mean skew part [2,3], followed by Poincaré, gives the distance to a rigid motion bounded by the slice symmetric gradient. We choose the least-squares rigid-motion projection, which only improves this $L^2$ distance. Its coefficients are measurable, being obtained by solving the finite Gram system of constant and coordinate fields integrated over the measurable slice. This Gram system is uniformly positive definite on coefficient space: every slice contains a ball of uniformly positive radius, with center in a fixed bounded set, and the squared integral of a nonzero affine vector over such a ball controls its coefficients. The coefficients are thus bounded by the slice $L^2$ norm and integration gives (6). For $d=1$ the rotation is simply zero and the argument uses the ordinary one-dimensional Poincaré inequality.

We now show the rotations can be chosen with a **uniform $H^1(D)$ bound**, changing the remainder by at most $O(\delta)$. For each sufficiently small horizontal patch $P\subset D$ there is a fixed ball $Q$ contained in all its slices. Indeed $L_{x_0}(0)$ has a uniformly positive distance from the slice boundary and the section maps and their boundary values move by at most $C|x-x_0|$. Degree invariance, or the bilipschitz inclusion of sufficiently deep points, gives the assertion. By compactness of $\overline D$ choose finitely many such patches, including patches meeting its boundary, and a fixed smooth partition of unity $\chi_P$ on $D$ subordinate to them. Fix real $\theta\in C_c^\infty(Q)$ of integral one, and for $1\le a<b\le d$ use the divergence-free test
$$
 \psi^{ab}(Y)=e_a\partial_b\theta(Y)-e_b\partial_a\theta(Y).
$$
Its mean is zero, and for any skew $R$,
$$
 \int_Q (RY)\cdot\psi^{ab}
 =-R_{ab}+R_{ba}=-2R_{ab}.                                   \tag{7}
$$
For $S_i=\delta^{-1}\nabla_Yu_i+\partial_{x_i}v$, (4) gives $\|S_i\|_2\le C$, and because $\int_Q\nabla_Y u_i\cdot\psi^{ab}=0$, the mixed strain equation on the genuine product $P\times Q$ implies in distributions
$$
 \partial_{x_i}\int_Q v\cdot\psi^{ab}=\int_Q S_i\cdot\psi^{ab}.
$$
Therefore $\widetilde R^P_{ab}=-\frac12\int_Q v\cdot\psi^{ab}$ is $H^1(P)$ with norm uniformly bounded and by (6),(7) differs from $R_{ab}$ in $L^2(P)$ by at most $C\delta$. Extend skew symmetrically and combine with the fixed partition. This gives $\widetilde R\in H^1(D)$, uniformly bounded there, differing from $R$ by $O(\delta)$ in $L^2(D)$. Thus, replacing $r$ by $r+(R-\widetilde R)Y$, we have the exact representation (6) with $R=\widetilde R\in H^1(D)$, and still $\|r\|_2\le C\delta$. No derivative of the slice map was used in extracting rotations.

It follows from the mixed strain that each horizontal scalar component satisfies in the fixed open $U$
$$
 \nabla_Yu_i
   =\delta A_i-\delta\partial_{x_i}c(x)+\delta^2\partial_{x_i}J_i,
 \qquad A_i=S_i-(\partial_{x_i}R)Y,\quad J_i=-r/\delta,        \tag{8}
$$
where $\|A_i\|_2+\|J_i\|_2+\|c\|_{L^2(D)}\le C$. The equation is distributional and makes no assertion about $\partial_x c$ or $\partial_x r$ being uniformly bounded. It is meaningful on $U$ since the $x$-only distribution $\partial_x c$ is pulled back in the interior, or equivalently obtained by testing after integrating in $Y$ compactly supported in $U$. Formula (8) is the key decomposition; the potentially large translation derivative is separated as an affine transverse gradient.

## 3. Two-scale interior smoothing and the fibre boundary estimate

We prove the quantitative trace consequence of (5),(8), in detail because a naive $L^2$ interpolation alone would lose a square root. Write $F(x,z)=u_i(x,L_x(z))$, and let $M_F(x)=|B|^{-1}\int_B F(x,z)\,dz$. Bilipschitz change of variables and (5) give $\|F\|_{H^1(D\times B)}\le C$, hence $M_F\in H^1(D)$ uniformly. We claim
$$
 \|F-M_F\|_{L^2(D\times B)}
 +\|F-M_F\|_{L^2(D\times\partial B)}
   \le C\sqrt\delta.                                         \tag{9}
$$

Here are the necessary geometric regularizations. For small $h>0$ choose a smooth inward deformation $x\mapsto X_h(x)$ of $D$, with distance of the image from $\partial D$ at least $C_1 h$, moving points by $O(h)$, and uniformly bilipschitz onto its image. One obtains it by the time-$C_2 h$ flow of a smooth vector field pointing strictly inward near the smooth boundary and zero sufficiently far inside. For $z\in B$ set $Z_h(z)=(1-C_3h)z$. With fixed $C_1,C_3$ sufficiently large, the physical map
$$
 T_h(L(x,z))=L(X_h(x),Z_h(z))
$$
has image at distance $>2h$ from $\partial U$, since $L$ is bilipschitz on the closures. It is uniformly bilipschitz and $|T_h(P)-P|\le Ch$. Also
$$
 \|f\circ T_h-f\|_{L^2(U)}\le Ch\|\nabla f\|_{L^2(U)}
       \quad (f\in H^1(U)).                                  \tag{10}
$$
To see this pull back to the product and integrate along the path $(X_{\tau h}(x),Z_{\tau h}(z))$, $0\le\tau\le1$. Its speeds are $O(h)$ and all intermediate Jacobians are uniformly bounded above and below. Cauchy–Schwarz and change of variables prove the bound for smooth product functions, then density and bilipschitz Sobolev composition give (10). Thus no extension outside $U$ is needed for this inward step.

Let $f^h$ denote ordinary convolution with a unit-integral smooth kernel supported in a physical ball of radius $h$, defined only at distance $>h$ from $\partial U$. The convex line segments in the convolution balls stay inside $U$, and the same fundamental theorem/Cauchy–Schwarz argument, followed by (10), yields
$$
 \|f^h\circ T_h-f\|_2\le Ch\|\nabla f\|_2 .                  \tag{11}
$$
All convolution derivative estimates on interior regions follow by extending the relevant $L^2$ data by zero merely for norm estimates; the kernels in actual identities are entirely within $U$. The marginal of the convolution kernel in the horizontal coordinate defines $c^h(x)$, and for $x$ at distance sufficiently far inside $D$ convolution of the $x$-only distribution agrees with $\partial_i c^h(x)$. Thus (8) implies
$$
 \nabla_Yu_i^h+\delta\partial_{x_i}c^h
       =\delta A_i^h+\delta^2\partial_{x_i}J_i^h
$$
on the interior. Its right side has $L^2$ norm at most $C(\delta+\delta^2/h)$; also $\|\partial_i c^h\|_{L^2(D_{h})}\le Ch^{-1}\|c\|_2$. When lifted to $U$ this bound changes only a uniform slice-volume factor. Here $D_h$ denotes the part sufficiently far inside to define the marginal convolution. These estimates are standard Young convolution bounds using the $L^1$ norm $O(h^{-1})$ of the kernel derivative.

First take $h=\sqrt\delta$ (for sufficiently small $\delta$). On the interior set $T_h(U)$ we obtain
$$
 \|\nabla_Yu_i^h\|_{L^2(T_h(U))}\le C\sqrt\delta .
$$
For every horizontal $x'\in X_h(D)$, the corresponding slice in this set is $Y_{x'}^h=L_{x'}(Z_h(B))$, a uniformly bilipschitz image of a ball whose radius stays bounded away from zero. Its Poincaré constant is uniform. Applying that inequality to $u_i^h$ on each such slice and combining with (11) gives an $x$-only approximant $a_h(x)$ on the original domain with
$$
 \|u_i-a_h(x)\|_{L^2(U)}\le C\sqrt\delta .
$$
For example take the ordinary average of $u_i^h$ on $Y_{X_h(x)}^h$ and pull it back in $x$; Jacobians and volume factors are uniform. Hence the best unweighted product-chart mean $M_F$ also satisfies $\|F-M_F\|_2\le C\sqrt\delta$.

Second take $h=\delta$. Now the bound for the right-hand side of the smoothed (8) is $C\delta$. Put $p(x')=-\delta\partial_{x_i}c^\delta(x')$. By Poincaré again, there exists $a(x')$ such that on $T_\delta(U)$
$$
 \|u_i^\delta(x',Y')-a(x')-p(x')\cdot Y'\|_2\le C\delta.      \tag{12}
$$
Pull this back by $T_\delta$. By (11) and the already obtained approximation by $M_F(x)$, the pulled-back affine function differs from the $x$-only $M_F$ in $L^2(U)$ by at most $C\sqrt\delta$. On each contracted slice $Y^h_{x'}$ the covariance about its centroid is uniformly positive definite: it contains a ball of a uniform radius and has uniformly bounded volume, so the integral of $|p\cdot(Y-\bar Y^h)|^2$ is bounded below by a uniform multiple of $|p|^2$. The infimum over the intercept and change of variables thus imply
$$
 \|p\circ X_\delta\|_{L^2(D)}\le C\sqrt\delta .
$$
Because $|L_{X_\delta(x)}(Z_\delta(z))-L_x(z)|\le C\delta$, replacing the pulled-back affine approximation by
$$
 \ell(x,Y)=a(X_\delta(x))+p(X_\delta(x))\cdot Y
$$
on the original domain incurs $L^2$ error at most $C\delta\|p\circ X_\delta\|_2$. Altogether
$$
 \|u_i-\ell\|_{L^2(U)}\le C\delta,\qquad
 \|\nabla_Y(u_i-\ell)\|_{L^2(U)}\le C.                        \tag{13}
$$
The latter uses (5) and the bound on $p$. It is purposely only a transverse derivative bound, so no unjustified horizontal derivative of the affine slope is needed.

Use now the fixed-ball multiplicative trace inequality
$$
 \|f\|_{L^2(\partial B)}^2
       \le C\|f\|_{L^2(B)}
                   (\|f\|_{L^2(B)}+\|\nabla_z f\|_{L^2(B)}).
$$
It follows directly from integrating the radial derivative of a cutoff times $|f|^2r^{d-1}$ on an annulus (and is the elementary endpoint inequality for $d=1$); density gives it on $H^1(B)$. Apply it fibrewise to $(u_i-\ell)(x,L_x(z))$, integrate in $x$ and Cauchy–Schwarz. Equation (13) gives its boundary norm at most $C\sqrt\delta$. The affine term minus its chart average has boundary and volume norms at most $C\|p\circ X_\delta\|_2$, hence also $C\sqrt\delta$, because $Y$ is uniformly bounded. Subtracting the average of the residual itself costs at most $C\delta$ by its $L^2$ norm. This proves (9) for each horizontal component, hence for the vector $u$.

For the scalar $w$, (4) gives directly in the chart $\|\nabla_z(w\circ L)\|_2\le C\delta$. Fibre Poincaré and the same trace inequality show, with its unweighted chart mean $M_w(x)$,
$$
 \|w\circ L-M_w\|_{L^2(D\times B)}
 +\|w\circ L-M_w\|_{L^2(D\times\partial B)}
       \le C\delta .                                         \tag{14}
$$
Both chart means belong to $H^1(D)$ and are uniformly bounded there because the chart pulls $u,w$ back into the fixed product $H^1$. Estimates (9),(14) hold for **all physical energy-bounded test fields**, with no assumption on transverse mean, and for a general test multiply the right sides by its energy norm. They are the precise substitutes for a uniform thin-domain Korn inequality.

## 4. Fixed-base solution and boundary Green pairing

Let $f_0=(F,f)\in H_0$ and $(\Phi,w_0)=B_0 f_0$. Coercivity of (2), fixed-domain Korn, and the equivalence of $g\,dx$ to $dx$ give a uniform $H^1(D)$ norm bound by $\|f_0\|_{H_0}$. Define the horizontal stress and shear
$$
 S=a e_x(\Phi)+\lambda_*\operatorname{div}\Phi\,I_q,\qquad
 P=s(\nabla_x w_0-\Phi).
$$
We will use
$$
 \|\Phi\|_{H^2(D)}+\|w_0\|_{H^2(D)}\le C\|f_0\|_{H_0},
 \qquad S n_D=0,\quad P\cdot n_D=0.                         \tag{15}
$$
This is standard fixed-base regularity, not a shrinking-domain uniform theorem. Here is why the Lipschitz coefficient $g$ causes no loss. The Euler equations for (2) are
$$
 -g^{-1}\operatorname{div}(g S)-P+m_0\Phi=m_0 F,\qquad
 -g^{-1}\operatorname{div}(gP)+w_0=f .
$$
The natural boundary conditions are $gS n_D=0,\ gP\cdot n_D=0$; division by the bounded-away-from-zero $g$ gives the stated zero tractions. Division in the interior gives a constant-coefficient Lamé operator on $\Phi$, with lower terms involving $g^{-1}\nabla g\in L^\infty$, the first derivatives of $\Phi,w_0$, and $L^2$ forcing. The Lamé operator is strongly elliptic on symmetric matrices since $a>0,\ a+q\lambda_*>0$; its free traction problem on a fixed $C^2$ base has the standard $H^2$ regularity estimate with an additional $H^1$ bound to handle the rigid-motion kernel. This can equivalently be obtained by the usual boundary tangential difference quotients in smooth charts and recovery of the second normal derivative from the strongly elliptic equations, using fixed Korn; no singular parameter occurs. In dimension $q=1$ it is simply the one-dimensional divergence equation. For the scalar equation one obtains the constant-coefficient Laplace equation with $L^2$ right side and Neumann data $\partial_{n_D}w_0=\Phi\cdot n_D\in H^{1/2}(\partial D)$ from initial $H^1$ of $\Phi$; the fixed $C^2$ Neumann regularity estimate gives $H^2$. These two estimates prove (15). In particular $S,P\in H^1(D)$, their divergences are $L^2$, and their zero boundary traction statements are ordinary Sobolev trace identities. We use only these classical fixed-domain regularity facts.

We record the following exact integration-by-parts estimate on the fixed $U$. For a horizontal vector $u\in H^1(U)$, write $m_u(x)$ for its unweighted product-chart mean and $u'=u-m_u$. Then for a symmetric $S\in H^1(D)$ with $S n_D=0$,
$$
 \left|\int_U S(x):e_x(u)\,dx\,dY
               -\int_D g(x)S(x):e_x(m_u)\,dx\right|
 \le C\|S\|_{H^1(D)}
       \left(\|u'\|_{L^2(U)}+
               \|u'\circ L\|_{L^2(D\times\partial B)}\right). \tag{16}
$$
For a scalar $w$ and $P\in H^1(D;\mathbb R^q)$, $P\cdot n_D=0$, there is the identical bound with $S:e_xu$ replaced by $P\cdot\nabla_x w$. Indeed the difference is the integral of $S:\nabla_xu'$ by symmetry and the fact $m_u$ is $x$-only. Integrate by parts horizontally on $U$; the volume contribution is bounded by $\|\operatorname{div}_x S\|_{L^2(U)}\|u'\|_2$. On the boundary piece $L(\partial D\times B)$ the horizontal normal component is in the direction of $n_D$ and the transverse normal is zero, so $S n_D=0$ annihilates its flux. Precisely this boundary piece lies in $\partial D\times\mathbb R^d$, its tangent plane is that of this vertical cylinder for almost every point, and the a.e. normal is its outward horizontal normal. On the other piece $L(D\times\partial B)$, all normal components are bounded by one, and bilipschitz surface change of variables gives
$\|S(x)\|_{L^2(L(D\times\partial B))}\le C\|S\|_{L^2(D)}$ and the analogous estimate for $u'$ using its chart trace. This proves (16). The edge set is negligible for surface measure.

For clarity, Green's formula here remains valid for the source's bilipschitz chart, which need not be differentiable on the entire boundary. The bilipschitz image of the product has rectifiable boundary of finite surface measure and the interior/exterior density condition; its measure-theoretic boundary and a.e. normals agree with the parametrized boundary up to surface null sets (by the area formula and differentiability a.e. in the boundary charts). The Gauss–Green formula for a finite-perimeter domain applies first to smooth fields. The fixed bilipschitz image of the smooth-base product is a uniform extension domain for $H^1$; equivalently use the standard Sobolev composition and trace on its bilipschitz boundary charts. Approximate the $H^1$ vector $u'$ by smooth restrictions in $H^1$ and in the chart traces. Approximate the horizontal stress in $H^1(D)$ by smooth functions up to the boundary. Products converge in $W^{1,1}(U)$ by Cauchy–Schwarz and their boundary products converge in $L^1$ by trace continuity on the two boundary pieces. The smooth Gauss–Green identity therefore passes to these products, giving (16), including the vanishing side term at the limit. This uses no derivative of $D_zL$. One may alternatively apply the bilipschitz Piola change of variables to Gauss–Green on the product directly. All geometric constants concern fixed $U$. The same Green identity shows that for fixed $\delta$ the physical weighted slice-average projection maps $H^1(U_\delta)$ into $H^1(D)$: in the fixed coordinates differentiate $\int_{Y_x}v(x,Y)\,dY$ distributionally against an $x$-compact smooth test, integrate by parts, and express the derivative as the integral of the horizontal derivative plus a signed flux on $L(D\times\partial B)$. Its $L^2(D)$ bound follows by Cauchy–Schwarz in the fibre and boundary variables and bounded surface Jacobians; division by the positive Lipschitz $g$ preserves $H^1$. Thus the zero-mean restriction of the form is dense in its restricted $L^2$ Hilbert space: approximate an $L^2$ zero-mean field by $H^1$ fields, then subtract their weighted slice means, a bounded orthogonal $L^2$ projection that preserves $H^1$ for this fixed domain. Closedness follows from fixed-domain Korn and the closed $L^2$ constraint.

## 5. Plane-stress corrected lift and exact residual

For the source embedding $E_\delta f_0$, define on physical $U_\delta$ the approximate field
$$
 \beta^I_{\mathrm{app}}(x,y)=\Phi(x),\qquad
 \beta^{II}_{\mathrm{app}}(x,y)
   =-\frac{\lambda}{a+d\lambda}\operatorname{div}_x\Phi(x)
                         (y-\delta\bar Y(x)),\qquad
 w_{\mathrm{app}}(x,y)=w_0(x).                                \tag{17}
$$
Because the centroid is Lipschitz and $\Phi\in H^2$, this field is admissible in the physical form domain and in its optional zero-transverse-mean restriction. Its difference from $E_\delta(\Phi,w_0)$ has physical $L^2(\delta^{-d}dxdy)$ norm $O(\delta)\|f_0\|$. Its transverse normal symmetric gradient in physical variables is exactly
$$
 T=-\frac{\lambda}{a+d\lambda}\operatorname{div}_x\Phi\,I_d .
$$
Thus the transverse block of the full isotropic stress $a e(\beta_{\mathrm{app}})+\lambda\,\operatorname{div}\beta_{\mathrm{app}}I_N$ vanishes exactly. Its horizontal block is exactly $S$ of §4. Its mixed blocks have physical weighted $L^2$ norm $O(\delta)\|f_0\|$ because all horizontal derivatives of the transverse component of (17) have that bound. The horizontal shear is $P$, and the transverse shear $-s\beta^{II}_{\mathrm{app}}$ is $O(\delta)\|f_0\|$. Its transverse mass term is likewise $O(\delta)\|f_0\|$. Since the test energy controls all physical strains, shear and mass norms, these error terms are bounded by $C\delta\|f_0\|\|(\eta,v)\|_{\mathcal E_\delta}$ in the bilinear form.

Pull a physical test $(\eta,v)$ back to fixed $U$ and write its horizontal/transverse components as $u,V$ and scalar as $w$. With the notation of (16), the above block properties give
$$
 \begin{split}
 b_\delta((\beta_{\mathrm{app}},w_{\mathrm{app}}),(\eta,v))
 &= \int_U [S:e_x(u)+P\cdot(\nabla_x w-u)
                    +m_0\Phi\cdot u+w_0w]\,dx\,dY\\
 &\quad+O(\delta\|f_0\|\|(\eta,v)\|_{\mathcal E_\delta}).
 \end{split}                                                  \tag{18}
$$
In particular there is no term involving an uncontrolled full derivative of the transverse test; the mixed stress had small $L^2$ norm but is paired only against its controlled symmetric strain.

Apply (16) to the two derivative terms in (18), using (9),(14),(15). For all lower-order terms the volume difference between the fields and their $x$-only chart means is $O(\sqrt\delta)$ times test energy by (9),(14), and the coefficients have $L^2(D)$ norms bounded by $C\|f_0\|$. We obtain
$$
 b_\delta((\beta_{\mathrm{app}},w_{\mathrm{app}}),(\eta,v))
   = b_0((\Phi,w_0),(m_u,m_w))
       + O(\sqrt\delta\|f_0\|\|(\eta,v)\|_{\mathcal E_\delta}).
$$
The chart means are admissible $H^1(D)$ functions; the limit variational equation gives $b_0((\Phi,w_0),(m_u,m_w))=\int_D g(m_0F\cdot m_u+f m_w)$. The embedded forcing pairing is exactly $\int_U(m_0F(x)\cdot u+f(x)w)$. Their difference is again bounded by $C\sqrt\delta\|f_0\|\|(\eta,v)\|_{\mathcal E_\delta}$ by the volume version of (9),(14) and bounded slice volumes. Consequently
$$
 \left|b_\delta((\beta_{\mathrm{app}},w_{\mathrm{app}}),(\eta,v))
       -\langle E_\delta f_0,(\eta,v)\rangle_{H_\delta}\right|
     \le C\sqrt\delta\,\|f_0\|_{H_0}\|(\eta,v)\|_{\mathcal E_\delta}.          \tag{19}
$$
This residual bound holds on the full physical domain and hence on the optional mean-zero restricted domain.

Let the exact inverse solution be $U_\delta^*=B_\delta E_\delta f_0$ in the chosen form domain. Subtract the two variational equations and test by $U_\delta^*-(\beta_{\mathrm{app}},w_{\mathrm{app}})$. Positivity and (19) give
$$
 \|U_\delta^*-(\beta_{\mathrm{app}},w_{\mathrm{app}})\|_{\mathcal E_\delta}
          \le C\sqrt\delta\|f_0\| .
$$
The mass norm is dominated by the energy norm. Equation (17) differs from $E_\delta B_0 f_0$ by $O(\delta)\|f_0\|$ in mass norm. The triangle inequality proves (3) for sufficiently small $\delta$. For remaining $\delta\in[\delta_0,1]$ increase the constant, using the uniform inverse norm bound from the positive mass term and the isometric embedding. This completes Theorem 1.

## 6. What the proof establishes

The thin-section geometry need only be fixed and bilipschitz as in [1]. The key estimate (9) is derived by extracting the genuinely dangerous transverse rigid rotations with compact divergence-free tests, and by permitting an affine transverse variation for the horizontal component. A naive bound on the derivative of that component, or a single-scale $L^2$-to-trace interpolation, would not yield the claimed rate. The corrected lift (17) realizes plane stress exactly and then only bounded strains and trace oscillations appear. The proof permits arbitrary transverse means in test fields; if the constrained formulation of the source is chosen, the centered lift belongs to it without change.

For the constant-section products the upper bound is the established [1, Theorem 6.2]; our contribution is the same bound for the full variable bilipschitz geometry, including all $d$. We do not assert a uniform rate as the geometry or material parameters themselves degenerate, an optimal lower bound, or convergence of the full unrestricted spectrum including transverse polarization modes. In the reduced problem it is the symmetric-gradient variational form that is decisive; any strong divergence formula must retain all derivatives of the weight. In particular, no equality of $\operatorname{div}(g\nabla\Phi^T)$ and $\nabla(g\operatorname{div}\Phi)$ for nonconstant $g$ is used.

## References

[1] D. Buoso and F. Ferraresso, Spectral convergence for the Reissner–Mindlin system in arbitrary dimension, arXiv:2412.20094v1 (28 Dec 2024), https://arxiv.org/abs/2412.20094; published as Spectral convergence analysis for the Reissner–Mindlin system in any dimension, Journal of Differential Equations 422 (2025), 386–425, DOI:10.1016/j.jde.2024.12.025. The source's (5.1)–(5.3), (5.8), Theorem 5.1, (6.2), displayed limit functional $F_0$, Conjecture and Theorem 6.2 are the relevant antecedents. The published Eq. (5.6) is accessible at https://iris.uniupo.it/retrieve/f2b9f720-21bb-48be-9aef-fad14b7ebe9d/buoso%2C%20ferraresso%20%282025%29.pdf#page=20 (printed p.405). The qualitative convergence and constant-section bound are explicitly prior.

[2] G. Acosta, R. G. Durán and M. A. Muschietti, Solutions of the divergence operator on John domains, Advances in Mathematics 206 (2006), 373–401. The quantitative John-domain Korn/Poincaré framework is established prior and is used on fixed domains/slices, not as a false uniform thin-domain estimate.

[3] R. Jiang and A. Kauranen, Korn's inequality and John domains, arXiv:1603.01047, https://arxiv.org/abs/1603.01047, Corollary 2.3 and its proof. The ordinary Korn inequality on John domains and its gradient-modulo-skew versions are prior. Uniformity for our slices follows from their common bilipschitz constants, the quantitative John-domain estimates and the uniform inner balls and bounded diameters. The extraction of the horizontal derivative of the skew rotation by the local compact divergence-free tests in §2 is the new quantitative use here.

The fixed-domain elliptic $H^2$ estimates for the traction Lamé and Neumann scalar systems and the Sobolev/area formulas for bilipschitz uniform domains are classical inputs, separated explicitly in §4 from the genuinely thin-domain estimate. Only the intended variational reduced operator is claimed; the source's constant-section result is not claimed as new.


The anisotropic strain and trace proof, fixed-base Green pairing and exact variational residual were independently reconstructed in two mathematical reviews. Current exact-source checks located the original 2024/2025 conjecture, its constant-section theorem, and adjacent thin-elasticity estimates, but no matching quantitative theorem for arbitrary bilipschitz sections. The constant-mode calculation above was checked against the actual arXiv v1 equation display and independently against the published PDF p.405; the omission persists in the journal version.
