# Uniform escape and positive Lipschitz divergence: an exact geometric criterion with prescribed Jacobians

Blake Stone — January 1, 2027

## Abstract

We characterize closed obstacles in Euclidean space whose complements support a globally Lipschitz vector field vanishing on the obstacle and having uniformly positive distributional divergence. The exact criterion is uniform escape to every scale, equivalently rectifiable John-type rays to infinity with uniform arclength clearance. Sufficiency gives substantially more: an explicit linear divergence right inverse for smooth data with bounded distance-weighted first derivative, without a global zero-mean restriction. Necessity follows from the exponential volume growth of Lipschitz flows, which forces uniformly bounded-length paths doubling the distance to the obstacle. Moser interpolation yields global bi-Lipschitz maps fixing the obstacle and realizing every uniformly positive bounded smooth exterior density in this weighted class. The familiar Koch snowflake is one application; its prescribed-Jacobian example was separately announced by Zixuan He in December 2026, and we do not claim priority for it.

## 1. Statements and context

Let \(K\subset\mathbb R^d\) be a nonempty closed set and \(\Omega=\mathbb R^d\setminus K\) nonempty. Write \(d_K(x)=\operatorname{dist}(x,K)\). Say that \(\Omega\) has the **uniform escape property** with constant \(c_0>0\) if for each \(x\in\Omega\) and \(R>0\), there exists a continuous curve starting at \(x\), ending at a point of \(\partial B(x,R)\), and remaining in \(\Omega\cap\overline B(x,R)\), along which
\[
                    d_K(z)\ge c_0 |z-x|.                \tag{1}
\]
No length or differentiability assumption on this curve is needed in the forward proof. The property implies that every connected component of \(\Omega\) is unbounded.

Every unbounded uniform domain satisfies (1): use the distance-product formulation of uniformity, choose \(y\in\Omega\) with \(|y-x|>2R\), and follow a uniform connecting curve until its first exit from \(B(x,R)\). At every point of that portion,
\[
 d_K(z)\ge c\,\frac{|z-x||z-y|}{|x-y|}
           \ge (c/2)|z-x| .
\]
This is the formulation of uniformity explicitly recalled by Gyrya–Saloff-Coste [2], Section 1.3. The usual arclength-cigars formulation also implies (1) by the same first-exit argument.

**Theorem A (weighted Lipschitz divergence).** Suppose (1) holds. For every \(g\in C^\infty(\Omega)\) satisfying
\[
                    |g(x)|+d_K(x)|\nabla g(x)|\le M
                    \quad(x\in\Omega),                 \tag{2}
\]
there exists a globally Lipschitz vector field \(Y:\mathbb R^d\to\mathbb R^d\), smooth on \(\Omega\), zero on \(K\), with
\[
 \operatorname{div}Y=g\quad\text{pointwise on }\Omega,\qquad
 |Y(x)|\le C M d_K(x),\quad
 \|\nabla Y(x)\|\le C M\quad(x\in\Omega) .                \tag{3}
\]
Here \(C\) depends only on \(d,c_0\), not on the geometry or diameter of \(K\). The construction is linear in \(g\) for fixed choices of the Whitney forest and auxiliary cutoffs. No zero-integral compatibility is imposed on the unbounded domain. This is not a right inverse for arbitrary bounded measurable functions; the controlled local derivative in (2) is used.

**Theorem B (prescribed Jacobian fixing the closed set).** Suppose (1) holds, \(0<a\le b<\infty\), and \(f\in C^\infty(\Omega)\) satisfies
\[
       a\le f(x)\le b,\qquad d_K(x)|\nabla f(x)|\le M.   \tag{4}
\]
Extend the desired density to be identically one on \(K\). There exists a global bi-Lipschitz homeomorphism \(\Phi:\mathbb R^d\to\mathbb R^d\), fixing \(K\) pointwise and smooth on \(\Omega\), such that
\[
       \det D\Phi(x)=
         \begin{cases}f(x),&x\in\Omega,\\1,&x\in K,\end{cases}
                    \quad\text{for a.e. }x\in\mathbb R^d .              \tag{5}
\]
Its bi-Lipschitz constants admit bounds depending only on \(d,c_0,a,b,M\). No measure-zero hypothesis on \(\partial K\) is needed for the equality on \(K\).

**Theorem C (exact geometric characterization).** The following are equivalent for \(K,\Omega\) as above:

1. The escape property (1).
2. Every \(x\in\Omega\) admits a rectifiable ray \(\gamma:[0,\infty)\to\Omega\) from \(x\) to infinity parametrized by arclength, with \(d_K(\gamma(s))\ge c'(d_K(x)+s)\) for all \(s\ge0\), with a single \(c'>0\) valid for all \(x\).
3. There is a globally Lipschitz field \(Y\), smooth on \(\Omega\), zero on \(K\), and with \(\operatorname{div}Y=1\) on \(\Omega\).
4. There is a globally Lipschitz field \(Y\), zero on \(K\), and \(\operatorname{div}Y\ge a>0\) distributionally on \(\Omega\).

No boundary regularity or connectedness is required. The implications are quantitative in the indicated constants and dimension. In particular, the existence of one positive divergence field forces every component to support such escape rays.

The classical Koch snowflake provides a notable example of Theorem B, discussed in Section 8. The main focus here is the general geometric characterization and weighted data class, not priority for the snowflake example.

## 2. A quantitative Whitney decomposition and smooth bumps

Here and below constants may change from line to line but depend only on the stated dimension and escape constant. Use standard dyadic cubes in \(\mathbb R^d\), with half-open conventions to designate unique cube membership off their boundaries, and take the maximal cubes \(Q\) satisfying
\[
       \operatorname{dist}(Q,K)\ge4\sqrt d\,\ell_Q,
\]
where \(\ell_Q\) is their side length and distances here can be taken on their closures. Such maximal cubes exist and cover \(\Omega\) by their closures, with disjoint interiors: at any point outside \(K\) sufficiently small cubes satisfy the condition, while arbitrarily large cubes containing that point fail it because \(K\) is nonempty and the distance from the point to a fixed point of \(K\) is bounded. Dyadic maximality gives disjoint interiors.

Failure of the condition for the dyadic parent cube, of side \(2\ell_Q\), gives
\[
     4\sqrt d\,\ell_Q\le d_K(x)\le10\sqrt d\,\ell_Q
                           \quad(x\in Q).                \tag{6}
\]
For the upper inequality, the parent's distance to \(K\) is less than \(8\sqrt d\,\ell_Q\) and its diameter is \(2\sqrt d\,\ell_Q\). Slightly enlarge every cube concentrically, to \(Q^*=(9/8)Q\). The same two-sided comparability \(c_d\ell_Q\le d_K(x)\le C_d\ell_Q\) holds on \(Q^*\), so its closure lies in \(\Omega\). Enlarged cubes that meet have comparable side lengths by evaluating these inequalities at a common point. Because cube interiors are disjoint, enlarged cubes have uniformly bounded overlap; at each point their centers lie in a ball of radius comparable to the common side lengths, and their interiors have volumes bounded below by a fixed multiple of that radius to the power \(d\). The collection is locally finite in \(\Omega\).

Take a nonnegative smooth bump \(\theta_Q\) supported compactly in the open enlarged cube, equal to one on \(Q\), with derivatives bounded at each fixed order \(j\) by \(C_{d,j}\ell_Q^{-j}\). Rescaling fixed product cutoffs supplies these functions. By normalizing their locally finite sum, define
\[
 \phi_Q=\theta_Q/\sum_R\theta_R,\qquad
 \int_\Omega\phi_Q=\mu_Q>0,\qquad \psi_Q=\phi_Q/\mu_Q .
\]
The nonnegative \(\phi_Q\) form a smooth partition of unity on \(\Omega\); the denominator is between one and a dimension-only upper bound. Derivative bounds for the normalization follow from bounded overlap and side comparability. In particular
\[
 \begin{split}
 &0\le \phi_Q\le1,\quad \operatorname{supp}\phi_Q\Subset Q^*,\quad
     |\nabla\phi_Q|\le C_d\ell_Q^{-1},\\
 &c_d\ell_Q^d\le\mu_Q\le C_d\ell_Q^d,\qquad
     \int\psi_Q=1,\quad
     \|\psi_Q\|_\infty\le C_d\ell_Q^{-d},\quad
     \|\nabla\psi_Q\|_\infty\le C_d\ell_Q^{-d-1}.
 \end{split}                                             \tag{7}
\]
The lower integral bound uses \(\theta_Q=1\) on \(Q\) and the bounded denominator there. These normalized bumps are fixed independently of the possibly sign-changing divergence data \(g\).

## 3. A scale-increasing Whitney forest

For each cube \(Q\), choose a parent cube \(p(Q)\) of SIDE LENGTH at least twice that of \(Q\), and at most a fixed multiple of it, with a bounded chain of comparable adjacent Whitney cubes joining them. We now construct this systematically using (1).

Let \(x_Q\) be the cube center and \(d_0=d_K(x_Q)\asymp_d\ell_Q\). Fix a sufficiently large constant \(S=S(d,c_0)\), and follow an escape curve from \(x_Q\) to distance \(S\ell_Q\), contained in \(\overline B(x_Q,S\ell_Q)\), as in (1). At any point \(z\) on it, writing \(r=|z-x_Q|\), the ordinary distance function inequality gives
\[
        d_K(z)\ge\max(d_0-r,c_0 r).
\]
For \(r\le d_0/2\) the first bound is at least \(d_0/2\); for \(r>d_0/2\) the second is at least \(c_0d_0/2\). Also \(d_K(z)\le d_0+S\ell_Q\). Consequently the entire curve stays at boundary distance between fixed positive multiples of \(\ell_Q\). At its endpoint, \(d_K\ge c_0 S\ell_Q\). By the upper Whitney inequality (6), taking \(S\) large enough ensures that any cube containing this endpoint has side at least \(2\ell_Q\). Its side is also at most a fixed multiple of \(\ell_Q\), by the upper bound on the boundary distance and the lower inequality (6). Choose such a cube as \(p(Q)\).

Every cube whose closure meets this escape curve has side comparable to \(\ell_Q\) by (6), and its center is in a fixed ball \(B(x_Q,C\ell_Q)\). There are only a uniformly bounded number of such cubes by disjoint interiors and side comparability. Their intersection graph, restricted to the component meeting the starting cube, also contains the endpoint cube: if the finite collection were disconnected into two groups separating those two cubes, the respective unions of their closed cubes would be disjoint compact sets at positive distance, contradicting a connected curve covered by the union and meeting both groups. Thus there is a chain
\[
         Q=Q_0,Q_1,\ldots,Q_l=p(Q)
\]
of uniformly bounded length \(l\), with consecutive closed cubes touching, every cube of side comparable to \(\ell_Q\), and all centers within \(C\ell_Q\) of \(x_Q\). (If a starting or ending point is shared by multiple cubes, include the chosen cubes among those meeting the curve; touching connections handle this case.)

Make one such choice of parent and chain for each cube. The parent relation has no cycles, since side lengths at least double on every parent edge; there is an infinite parent chain from each cube, tending to arbitrarily large scales. Each cube has only a uniformly bounded number of immediate children, since their lengths are comparable to its length and their centers lie within a fixed multiple of that length. Even more importantly, the total volume of all descendants of a given cube is bounded by a constant times its own cube volume. Indeed if \(R\) is any descendant of \(Q\), the parent chain from \(R\) to \(Q\) has successive side lengths increasing at least geometrically by factor two. Its center displacements are bounded by \(C\) times the child lengths. Summing the resulting geometric progression gives
\[
       |x_R-x_Q|\le C'\ell_Q .
\]
Every descendant cube has side at most \(\ell_Q\), so all those cubes lie in a ball of radius \(C''\ell_Q\). Their interiors are disjoint. Thus
\[
       \sum_{R:\,R\text{ descendant of }Q,\ {\rm incl.}\ Q}
                    \ell_R^d \le C'''\ell_Q^d .          \tag{8}
\]
This is the packing estimate that permits uniform Lipschitz control of mass transfer toward infinity.

## 4. Local zero-mean divergence and link transport

We give the elementary box divergence construction explicitly. If \(C\) is an open cube of side \(l\), and \(q\in C_c^\infty(C)\) has integral zero, there is \(Z\in C_c^\infty(C;\mathbb R^d)\) with \(\operatorname{div}Z=q\) and
\[
 \|Z\|_\infty\le C_d l(\|q\|_\infty+l\|\nabla q\|_\infty),\qquad
 \|\nabla Z\|_\infty\le C_d(\|q\|_\infty+l\|\nabla q\|_\infty). \tag{9}
\]
It suffices to prove it on the unit cube and rescale. There denote by \(q_j\) the marginal of \(q\) after integration in its first \(j\) coordinates, \(q_0=q\), \(q_d=\int q=0\). Choose fixed smooth nonnegative one-dimensional bumps \(\eta_i\) of integral one, compactly supported inside the coordinate intervals. Define
\[
 Z_j(x)=\Bigl(\prod_{i<j}\eta_i(x_i)\Bigr)
     \int_0^{x_j}
       [q_{j-1}(s,x_{j+1},\ldots,x_d)
                       -\eta_j(s)q_j(x_{j+1},\ldots,x_d)]ds .
 \tag{10}
\]
Each integrand has zero total integral in \(s\), so the primitive vanishes near both coordinate endpoints. Marginals and the preceding factors are compactly supported in their remaining coordinates. Hence \(Z_j\) is compactly supported in the open cube and smooth. Differentiation in \(x_j\) yields telescoping divergence exactly \(q\); the last marginal is zero. Its function and derivative suprema are bounded by a dimension-dependent multiple of the \(C^1\) norm of \(q\), by direct integration on a bounded interval and the fixed bump bounds. The scale change to side \(l\) yields (9).

For two Whitney cubes \(Q,R\) of comparable size with intersecting closures, their enlargements \(Q^*,R^*\) contain in their intersection a ball of radius comparable to \(\min(\ell_Q,\ell_R)\). Indeed any common closure point is a distance at least \(\ell_Q/16\) from the boundary of its enlarged cube, and similarly for \(R\). Choose a normalized smooth bump \(\omega_{QR}\) compactly supported in a ball inside this intersection, integral one, with sup norm \(O(\ell_Q^{-d})\) and first-derivative norm \(O(\ell_Q^{-d-1})\). Then \(\psi_Q-\omega_{QR}\) has integral zero and is compactly supported in \(Q^*\), and \(\omega_{QR}-\psi_R\) has integral zero compactly supported in \(R^*\). Apply (9) to solve each local divergence, and add them. This gives a smooth vector field \(Z_{QR}\) supported in \(Q^*\cup R^*\) with
\[
 \operatorname{div}Z_{QR}=\psi_Q-\psi_R,\quad
 \|Z_{QR}\|_\infty\le C\ell_Q^{1-d},\quad
 \|\nabla Z_{QR}\|_\infty\le C\ell_Q^{-d}.                 \tag{11}
\]
These bounds use only the fixed side comparability. For the chosen bounded chain from \(Q\) to its parent, sum the fields (11) across its successive pairs. The intermediate bumps cancel. Denote the resulting field by \(Z_Q\). It satisfies
\[
 \operatorname{div}Z_Q=\psi_Q-\psi_{p(Q)},\qquad
 \|Z_Q\|_\infty\le C\ell_Q^{1-d},\quad
 \|\nabla Z_Q\|_\infty\le C\ell_Q^{-d},                  \tag{12}
\]
and is supported in the union of that chain's enlarged cubes. Every point in this support has \(d_K(x)\asymp\ell_Q\) and lies within \(C\ell_Q\) of \(x_Q\).

The family of all these link supports has uniformly bounded overlap, even though the forest has arbitrarily many scales. In fact if a point \(x\) belongs to the support of \(Z_Q\), then \(\ell_Q\asymp d_K(x)\) and \(|x-x_Q|\le C\ell_Q\); thus all such \(Q\)'s have comparable lengths and disjoint interiors in a ball of comparable radius, and a packing bound gives a fixed number. The same argument shows local finiteness of the link support family in \(\Omega\): on a compact subset the boundary distance is bounded above and away from zero, the corresponding center locations bounded, and the possible disjoint cube sizes bounded below. This support control is needed for smoothness and derivative bounds, not merely scalar divergence cancellation.

## 5. Proof of Theorem A

Let \(g\) satisfy (2). Decompose it using the smooth partition:
\[
                 g_Q=g\phi_Q,\qquad m_Q=\int g_Q .
\]
Then \(\sum g_Q=g\) pointwise and locally finitely. By (2), (6), (7), the local derivatives satisfy
\[
       \|g_Q\|_\infty\le C M,\qquad
       \|\nabla g_Q\|_\infty\le C M/\ell_Q,\qquad
       |m_Q|\le C M \ell_Q^d .
 \tag{13}
\]
The signs of \(m_Q\) may vary; we never divide by them. The zero-integral function \(g_Q-m_Q\psi_Q\) is supported compactly in \(Q^*\), with the same two sup and derivative bounds in (13), by (7). Apply the box construction (9) to obtain a local field \(Y_Q\in C_c^\infty(Q^*;\mathbb R^d)\) with
\[
 \operatorname{div}Y_Q=g_Q-m_Q\psi_Q,\qquad
 \|Y_Q\|_\infty\le C M\ell_Q,\quad
 \|\nabla Y_Q\|_\infty\le C M .                           \tag{14}
\]

To transfer the scalar masses toward infinity, define for every forest cube
\[
             s_Q=\sum_{R:\,R\text{ descendant incl. }Q} m_R.
\]
These series are absolutely convergent by (8) and (13), and
\[
              |s_Q|\le CM\ell_Q^d,\qquad
              s_Q-\sum_{R:\,p(R)=Q}s_R=m_Q.               \tag{15}
\]
The second identity follows by partitioning the proper descendants according to their unique immediate child; absolute convergence justifies regrouping. There are finitely many immediate children.

On \(\Omega\) define the vector field
\[
                   Y=\sum_Q(Y_Q+s_Q Z_Q).                \tag{16}
\]
Both support families have bounded overlap and are locally finite, as proved above. Thus \(Y\) is smooth there. On each nonzero contributing support \(\ell_Q\asymp d_K(x)\); equations (12), (14), (15) give
\[
      |Y_Q(x)|+|s_Q Z_Q(x)|\le C M d_K(x),\qquad
      |\nabla Y_Q(x)|+|s_Q\nabla Z_Q(x)|\le C M .
\]
Summing using the uniform overlap yields (3)'s bounds on \(\Omega\).

The divergence is EXACT:
\[
 \begin{split}
 \operatorname{div}Y
    &=\sum_Q(g_Q-m_Q\psi_Q)
             +\sum_Q s_Q(\psi_Q-\psi_{p(Q)})\\
    &=\sum_Q g_Q=g .                                   
 \end{split}\tag{17}
\]
For the second equality, the coefficient of \(\psi_Q\) in the last sum is \(s_Q-\sum_{R:p(R)=Q}s_R=m_Q\). The regrouping is valid pointwise: at a given point there are only boundedly many active normalized bumps and each has finitely many immediate children. Alternatively both field and divergence sums are locally finite by the support estimates. The infinite parent chains carry the nonzero total source away to infinity; there is no unseen finite terminal cube requiring a zero-mass constraint.

Extend \(Y=0\) on \(K\). The already established bound by \(CMd_K\) implies continuity there. The extension is globally Lipschitz. For any two points whose line segment stays in \(\Omega\), integrate the uniformly bounded derivative along the segment. If the segment meets \(K\), then the norms of the two endpoint values are bounded by \(CM\) times their respective distances to the first and last intersections with \(K\) along the segment; the sum of these two segment lengths is at most the full segment length. If either endpoint is in \(K\) its value vanishes, and the same estimate holds. This proves the Lipschitz bound in all cases (a segment disjoint from the closed set is a compact subset of \(\Omega\) and the derivative integration is valid). It completes the proof of Theorem A.

In particular, with \(g=1\), the construction yields a globally Lipschitz autonomous exterior vector field vanishing on \(K\) and of divergence exactly one on \(\Omega\). Its positive-time flow locally dilates exterior volume by a fixed factor while leaving \(K\) pointwise fixed.

## 6. Proof of Theorem B: an exact Moser flow

Let \(f\) satisfy (4), set \(g=f-1\) on \(\Omega\), and apply Theorem A to obtain \(Y\) with \(\operatorname{div}Y=f-1\). For \(0\le t\le1\) let
\[
       \rho_t(x)=(1-t)f(x)+t,\qquad
       V_t(x)=\begin{cases} Y(x)/\rho_t(x),&x\in\Omega,\\
                            0,&x\in K.
               \end{cases}                              \tag{18}
\]
The density \(\rho_t\) is bounded below by \(a_0=\min(a,1)>0\) and above by \(b_0=\max(b,1)\). On \(\Omega\), (3), (4) give
\[
 |\nabla V_t|
 \le a_0^{-1}|\nabla Y|
                 +a_0^{-2}|Y|(1-t)|\nabla f|\le C(d,c_0,a,b,M)
\]
uniformly in \(t\), and \(|V_t(x)|\le C d_K(x)\). Thus each zero extension in (18) is globally Lipschitz with a uniform constant by the same segment argument as above. It is also jointly continuous in \((t,x)\), including at \(K\) by the uniform distance bound, and has uniform at-most-linear growth because \(K\) contains a fixed point. The ordinary time-dependent globally Lipschitz ODE theorem therefore gives a unique global flow over \([0,1]\),
\[
       \partial_t\Phi_t(x)=V_t(\Phi_t(x)),\qquad
       \Phi_0(x)=x.
\]
The time evolution maps are homeomorphisms of \(\mathbb R^d\) with inverses given by the reverse-time ODE. Grönwall's inequality applied to both forward and reverse solutions gives uniform bi-Lipschitz bounds \(e^{-Lt}|x-y|\le|\Phi_t(x)-\Phi_t(y)|\le e^{Lt}|x-y|\) if \(L\) is the uniform Lipschitz constant. Every point of \(K\) is a stationary solution and is fixed; no point of \(\Omega\) can map into \(K\), by injectivity and the fact that \(K\) is fixed. Thus the flow preserves \(\Omega\). On \(\Omega\), \(V_t\) is smooth in space and time, so its flow is smooth there by ordinary smooth ODE dependence. This does not require smoothness across \(K\).

The continuity equation on \(\Omega\) is exact:
\[
             \partial_t\rho_t+\operatorname{div}(\rho_t V_t)
                 =1-f+\operatorname{div}Y=0 .           \tag{19}
\]
Along any exterior trajectory the usual differentiable flow Jacobian identity yields
\[
 \frac{d}{dt}\left[
       \rho_t(\Phi_t(x))\det D\Phi_t(x)\right]
   =\left[\partial_t\rho_t+\operatorname{div}(\rho_t V_t)\right]
      (\Phi_t(x))\det D\Phi_t(x)=0.
\]
Here all quantities are smooth along exterior trajectories; each trajectory on the compact time interval stays away from the closed set by the bi-Lipschitz bound (or simply continuity and invariance). At \(t=0\) the bracket is \(f(x)\); at \(t=1\), \(\rho_1\equiv1\). Thus
\[
                     \det D\Phi_1(x)=f(x)\quad(x\in\Omega). \tag{20}
\]
This is the exact prescribed density in the original coordinates, not just an integral volume identity or a Jacobian at the inverse location.

Finally \(\Phi_1\) fixes \(K\) pointwise and is Lipschitz globally. At almost every point of \(K\), it is differentiable by Rademacher and the point is a Lebesgue density point of \(K\). At such a point its derivative is the identity: subtract the identity map, yielding a Lipschitz map vanishing on \(K\). If its derivative there were nonzero, some open cone of directions would have a first-order norm bounded below by a fixed positive multiple of distance, and density one would supply points of \(K\) in that cone arbitrarily close, contradicting the derivative expansion. Thus the determinant is one almost everywhere on \(K\), even if its boundary has positive measure. Taking \(\Phi=\Phi_1\) proves (5).

For constant \(f=A>0\), one may also take the single autonomous field of divergence one from Theorem A and flow it for time \(\log A\) (possibly negative), since it fixes \(K\) and preserves \(\Omega\), and the classical Jacobian evolution gives precisely \(A\) outside. The time-dependent interpolation above is the general density version.

## 7. Necessity: positive divergence forces uniform escape

We prove Theorem C. The implications 2 to 1, 1 to 3 (by Theorem A with \(g=1\)), and 3 to 4 are immediate. It remains to prove 4 to 2. For this proof write \(n=d\) and \(d(x)=d_K(x)\), and assume condition 4. Scaling \(Y\) by \(1/a\), we may assume \(a=1\) and write \(L=\operatorname{Lip}Y\) for the rescaled field. Since \(Y=0\) on \(K\),
\[
 |Y(z)|\le Ld(z).
\]
The global flow \(\Phi_t\) exists for every real \(t\) by global Lipschitz continuity and linear growth. It fixes \(K\) pointwise, hence maps \(\Omega\) onto \(\Omega\) at each time, and both \(\Phi_t,\Phi_t^{-1}\) are \(e^{L|t|}\)-Lipschitz by Grönwall. As a consequence,
\[
e^{-L|t|}d(z)\le d(\Phi_t(z))\le e^{L|t|}d(z). \tag{21}
\]
For any closed ball \(B\) compactly contained in \(\Omega\) and any \(T>0\), we claim
\[
|\Phi_T(B)|\ge e^T |B|. \tag{22}
\]

For smooth fields, this is Liouville's formula and change of variables. Here is a direct justification when \(Y\) is merely Lipschitz. The compact flow tube \(\{\Phi_t(z):z\in B,\ 0\le t\le T\}\) has positive distance from \(K\) by (21). Convolve \(Y\) with a smooth nonnegative mollifier of radius \(\varepsilon\). The resulting globally Lipschitz smooth fields \(Y_\varepsilon\) converge uniformly to \(Y\), with error at most \(L\varepsilon\) (choose the mollifier supported in the unit ball before scaling) and common Lipschitz bound \(L\). Their flows therefore converge uniformly on \([0,T]\times B\). For all sufficiently small \(\varepsilon\), the approximating tube stays at distance greater than \(\varepsilon\) from \(K\). On this tube the convolution of the distributional divergence lower bound gives \(\operatorname{div}Y_\varepsilon\ge1\). Liouville's formula gives
\[
 |\Phi_T^\varepsilon(B)|\ge e^T|B|.
\]
The sets \(\Phi_T^\varepsilon(B)\) are contained in neighborhoods of radii tending to zero of the compact set \(\Phi_T(B)\), by uniform convergence. Their volumes are thus bounded above by the volumes of these neighborhoods, which converge to \(|\Phi_T(B)|\) by continuity from above for bounded measurable sets. This establishes (22) without any almost-everywhere differentiability assertion about trajectories.

### 7.2 Uniform doubling paths

Choose \(T>0\), depending only on \(n,L\), so large that
\[
                   e^T>(1+4LT)^n. \tag{23}
\]
Such a finite \(T\) exists by exponential domination of a polynomial. In fact \(L>0\) since a constant field cannot have positive divergence on nonempty \(\Omega\).

Fix \(x\in\Omega\), put \(r=d(x)>0\), and take \(B=\overline B(x,r/2)\). All its points have distance to \(K\) between \(r/2\) and \(3r/2\). Suppose no trajectory from \(B\) reached distance \(2r\) from \(K\) at any time in \([0,T]\). On the whole tube the speed then satisfies
\[
 |\partial_t\Phi_t(z)|\le 2Lr.
\]
Hence \(\Phi_T(B)\subset\overline B(x,(1/2+2LT)r)\). Comparing volumes with (22) gives \(e^T\le(1+4LT)^n\), contradicting (23).

There are therefore \(z\in B\) and \(0<t_*\le T\) such that \(d(\Phi_{t_*}(z))=2r\), choosing the first such time for this trajectory by continuity. Connect \(x\) to \(z\) by the straight segment and then follow this trajectory until \(t_*\). The segment lies in \(B\) and has length at most \(r/2\). The trajectory has speed at most \(2Lr\) until the stopping time, so the concatenated path has length at most
\[
Ar,\qquad A=1/2+2LT.
\]
Its clearance from \(K\) throughout is at least
\[
 br,\qquad b=\tfrac12e^{-LT},
\]
by (21) and the clearance of \(B\). Its endpoint has distance exactly \(2r\). This is a uniform bounded-length doubling path from every starting point, with constants independent of the point.

### 7.3 Concatenation to a rectifiable escape ray

Starting at \(x_0=x\), inductively choose the doubling path from \(x_j\) to \(x_{j+1}\) furnished above. Then \(d(x_j)=2^j d(x)\). Each path has length between \(d(x_j)\) (since the distance function is one-Lipschitz and the endpoint clearance doubles) and \(A d(x_j)\), and clearance everywhere at least \(b d(x_j)\). The infinite concatenation has infinite total length and can be parametrized by arclength, with stationary portions omitted. It is continuous at every finite arclength because the sum of the lower length bounds diverges.

At a point of the \(j\)-th path with cumulative arclength \(s\), the geometric series gives
\[
s\le A\sum_{i=0}^{j}2^i d(x)<2A\,2^j d(x).
\]
As \(d(x)\le2^j d(x)\), the clearance satisfies
\[
d(\gamma(s))\ge b\,2^j d(x)\ge \frac{b}{1+2A}\bigl(d(x)+s\bigr). \tag{24}
\]
In particular \(d(\gamma(s))\to\infty\) and hence \(\gamma(s)\) departs from every bounded set, since \(K\) is nonempty. This proves condition 2 and the asserted equivalence.


## 8. Example: the Koch snowflake and scope

For the classical snowflake region \(K\), its exterior \(\Omega\) is an unbounded uniform domain. This is not an assumed geometric property: Pavel Gyrya and Laurent Saloff-Coste, *Neuman and Dirichlet heat kernels in inner uniform domains*, Astérisque **336** (2011), Section 6.5.1, p. 127, Proposition 6.30, states explicitly that BOTH the interior and exterior of the von Koch snowflake domain are uniform. The same book's Section 1.3 states the distance-product uniformity definition used at the beginning of Section 1 above. The exact region they define is the iterative outward equilateral-triangle snowflake (their Figure 1 in Section 6.5.1). Hence taking \(f=2\) on the exterior gives a construction for this example, already announced by He [5], with the requirement that the entire closed snowflake be fixed pointwise. Taking any positive constant in place of two is equally valid.

The argument is not limited to quasidisks in the plane: any closed obstacle satisfying the stated escape property in arbitrary dimension works, including bounded convex obstacles (use a ray straight outward from a nearest supporting point) and arbitrary compact sets with uniform exterior. The density condition (4) allows arbitrary smooth variations across the exterior at the scale of the distance to the obstacle. It is a positive sufficient condition within a restricted class, not a characterization of all bi-Lipschitz Jacobians.

## 9. References and source distinctions

[1] Dmitri Burago, Dong Chen, Jinpeng Lu and Hongda Qiu, *Some open problems of geometric origin*, Groups Geom. Dyn. **20** (2026), 1245–1270, DOI 10.4171/GGD/1020, Section 11, pp. 1253–1254, https://ems.press/content/serial-article-files/54803 . Their actual text asks whether a density equal to one inside a closed snowflake curve and two outside can arise as a Lipschitz-homeomorphism Jacobian. It also asks broader questions about new continuous nonrealizable densities and general characterizations; the present theorem addresses the separate general geometric criterion and weighted divergence class, with the snowflake as an example.

[2] Pavel Gyrya and Laurent Saloff-Coste, *Neuman and Dirichlet heat kernels in inner uniform domains*, Astérisque **336** (2011), 152 pp., https://www.numdam.org/item/AST_2011__336__R1_0/ , PDF https://www.numdam.org/item/AST_2011__336__R1_0.pdf ; exact uniformity definition Section 1.3 and Proposition 6.30, p. 127, for both sides of the von Koch snowflake. The exterior uniformity of the snowflake is fully credited.

[3] Dmitri Burago and Bruce Kleiner, *Rectifying separated nets*, Geometric and Functional Analysis **12** (2002), 80–92, DOI 10.1007/s00039-002-8238-8; authors' manuscript p. 2, Problem 4, https://math.nyu.edu/~bkleiner/penrose.pdf . This is the historical origin: they suggest that a nonconstant density locally constant off a closed snowflake might never be a bi-Lipschitz Jacobian. The affirmative standard Koch snowflake case has been announced by He [5].

[4] G. Acosta, R. G. Durán and M. A. Muschietti, *Solutions of the divergence operator on John domains*, Advances in Mathematics **206** (2006), 373–401, DOI 10.1016/j.aim.2005.09.004, https://sedici.unlp.edu.ar/handle/10915/83153 . Their bounded John-domain right inverse has the \(1<p<\infty\) Sobolev range and zero-mean condition, not the weighted smooth endpoint on an unbounded exterior used here.

[5] Zixuan He, *An exact bi-Lipschitz Jacobian across the Koch snowflake*, World Research State record WRS-P005902 (December 10, 2026), https://worldresearchstate.com/research/papers/WRS-P005902 . The indexed record announces the exact Koch snowflake result. Its full text was not accessible when preparing this manuscript, so no claim is made regarding priority for that example or the breadth of He's methods. The independent construction here is included only to illustrate the general theorem.

[6] Renjin Jiang, Aapo Kauranen and Pekka Koskela, *Solvability of the divergence equation implies John via Poincaré inequality*, Nonlinear Analysis (2014), DOI 10.1016/j.na.2014.01.021, https://arxiv.org/abs/1307.1340 . This gives bounded-domain John characterizations through zero-mean divergence solvability in Sobolev spaces (the planar result assumes simple connectivity). This is an important antecedent to the broader connection between divergence and John geometry. Theorem C instead concerns an arbitrary closed obstacle in unbounded Euclidean space, a single positive divergence datum, and globally Lipschitz fields; its volume-growth proof does not use the Sobolev converse.

The classical Moser prescribed-volume interpolation and divergence methods are antecedents, not new here. The proof-specific input is the endpoint Lipschitz divergence construction on the unbounded rough exterior for the smooth distance-weighted data class (2), proved by a geometric-scale Whitney forest and exact local mass transport. Classical bounded-domain \(L^p\) divergence right inverses on John domains and general nonrealizability results for bounded densities do not by themselves supply this endpoint positive theorem. In particular, the construction does not claim a bounded right inverse from arbitrary \(L^\infty\) data to Lipschitz vector fields.

The precise scope is the weighted smooth divergence class, exact escape characterization, and its Moser consequence. No novelty claim is made for the Koch snowflake example, general bounded-data divergence, or arbitrary bi-Lipschitz Jacobian characterization.
