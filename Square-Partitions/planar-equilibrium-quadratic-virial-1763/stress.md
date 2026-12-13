# A stress proof and a finite-perimeter extension

Here is a second proof of [the quadratic identity](theorem.md). It also gives a version that requires no finite graph assumption. Its vertex calculation fixes the normalization by smoothing the physical stress in the plane.

## 1. A determinant defect for finite-perimeter partitions

Take finitely many disjoint (up to null sets) finite-perimeter labels $E_i$ of finite positive areas $A_i$ in the plane and exterior $E_0$. Let $\mu$ be interface length, counting each interface once. At $\mu$-almost every point there are two incident labels and a tangent line with unit direction $\tau$. Indeed, the reduced-boundary blow-up is a half-plane and the distributional derivatives of all label indicators sum to zero; almost everywhere on the union of the reduced boundaries one needs another reduced boundary to cancel the first, and disjoint half-planes must be complementary. These are the usual finite-partition traces.

Allow a positive bounded measurable weight $w$ on the interfaces and put
$$
 P_i^w=\int_{\partial^* E_i}w\,d\mathcal H^1,\qquad
 T=w\,\tau\otimes\tau\,\mu,\qquad
 p=\sum_{i=1}^N p_i\mathbf1_{E_i}
$$
with constant real $p_i$ and exterior pressure zero. Assume $\operatorname{div}T=\nabla p$ in distributions, or equivalently
$\int DX:dT=\int p\,\operatorname{div}X$ for every smooth compactly supported vector field. The hypotheses of the network theorem imply this by integration by parts on each edge, using the pressure jump and endpoint balance.

For a smooth compactly supported radial nonnegative mollifier $\zeta$ with integral one, write $T_\epsilon=T*\zeta_\epsilon$, $p_\epsilon=p*\zeta_\epsilon$, $\zeta_\epsilon(x)=\epsilon^{-2}\zeta(x/\epsilon)$. Then
$$
\boxed{\displaystyle
 0\le\lim_{\epsilon\downarrow0}\int_{\mathbb R^2}\det T_\epsilon
  =\tfrac12\sum_i p_iP_i^w-\sum_i A_i p_i^2 .}
\tag{5}
$$
In fact $S=T_\epsilon-p_\epsilon I$ is a symmetric divergence-free matrix field in $L^2$. Thus $\int\det S=0$: by Plancherel the integral is the integral of $\widehat S_{11}\overline{\widehat S_{22}}-|\widehat S_{12}|^2$ with the usual Fourier normalization. At every nonzero frequency up to null sets, $\widehat S$ is a complex multiple of the real rank-one projector orthogonal to that frequency. This proves the cancellation without a boundary assumption at infinity.

Expand the determinant to get
$$
\int\det T_\epsilon+\int p_\epsilon^2
  =\int p_\epsilon\,\operatorname{tr} T_\epsilon
  =\int(p*\zeta_\epsilon*\zeta_\epsilon)\,w\,d\mu .
$$
The second term on the left converges by $L^2$ approximation. At almost every interface point the final smoothed pressure tends to the arithmetic mean of the two traces, by radiality and the half-plane blow-up. Boundedness of $p$ and finiteness of $w\mu$ give dominated convergence. The determinant is nonnegative since $T_\epsilon$ is positive semidefinite. This proves (5). The linear relation used in (2a) is valid here too, by cutting off $X(x)=x$ on growing balls and using the finite masses of $T$ and $p$.

## 2. A balanced star

For a union of half-rays with distinct outward directions $t_a$ and weights $w_a$ consider
$$
T^*=\sum_a w_a\, t_a\otimes t_a\,\mathcal H^1\!\llcorner\{u t_a:u>0\}.
$$
The determinant of a sum of weighted planar rank-one projectors is the sum over **unordered pairs** of their weight products times the squared cross product. Write $\eta=\zeta*\zeta$. The integrated determinant of $T^*\! *\zeta$ consequently has, for each pair making smaller angle $\theta\in(0,\pi)$, the term
$$
w_a w_b \sin^2\theta\int_0^\infty\!\int_0^\infty
 \eta(u t_a-v t_b)\,du\,dv
   =w_a w_b\frac{\sin\theta\,(\pi-\theta)}{2\pi}.
\tag{6}
$$
The change of variables has Jacobian $\sin\theta$, and its image is a sector of angle $\pi-\theta$. Opposite rays contribute zero. Thus three unit rays at angles $120^\circ$ give $3\cdot(\sqrt3/2)/6=\sqrt3/4$.

If the star is balanced, order the directions by arguments $\alpha_a\in[0,2\pi)$ increasingly. For $a<b$ let $\Delta=\alpha_b-\alpha_a$. The factor in (6) is $\frac12\sin\Delta(1-\Delta/\pi)$ also for $\Delta\ge\pi$. The correction sums to zero since
$$
\sum_{a<b}w_aw_b\Delta\sin\Delta
 =\left(\sum_a w_at_a\right)\times
    \left(\sum_b\alpha_b w_bt_b\right)=0.
$$
The rest is precisely the shoelace area $\frac12\sum_{a<b}(w_at_a)\times(w_bt_b)$ of the force polygon. This uses the physical tension vectors, not a rescaled dual graph.

## 3. A junction bound without a graph

Suppose a point $v$ has a full stress tangent given by such a balanced star, in the precise sense of local weak convergence
$$
\epsilon^{-1}\int \varphi((x-v)/\epsilon)\,dT(x)
   \longrightarrow \int\varphi\,dT^*
$$
for all continuous compactly supported scalar tests $\varphi$. Then $\epsilon T_\epsilon(v+\epsilon z)\to(T^*\! *\zeta)(z)$ pointwise. On every fixed disk $|z|<R$, the nonnegative determinants give a lower bound on the limiting mass by Fatou. For any finite set of distinct such points the disks of physical radii $\epsilon R$ are eventually disjoint. Letting $R\to\infty$ and using (6) gives
$$
\sum_v B_v\le\tfrac12\sum_i p_i P_i^w-\sum_i A_i p_i^2
$$
for any collection of these points, interpreting the sum as the supremum of finite subsums. In particular the number of full unit-density $120^\circ$ triple-star tangents is finite. For unit weights it is bounded by
$$
\frac1{4\sqrt3}\left(\sum_i \frac{P_i^2}{A_i}
                   -\frac{P_0^2}{\sum_i A_i}\right)
$$
by the same square completion as (2a). This does not classify all possible singularities or assume that every point has a unique tangent.

## 4. Equality for the finite networks

For the compact finite networks of the theorem, the contribution to $\int\det T_\epsilon$ is entirely from the vertices in the limit. To check this directly, expand the determinant into pairs as above. The integrated expression is
$$
\tfrac12\iint w(y)w(z)|\tau(y)\times\tau(z)|^2\,
             \eta_\epsilon(y-z)\,d\mu(y)d\mu(z).
$$
Cut closed loops or long smooth arcs into finitely many short arcs as needed. Artificial subdivision points have two opposite directions and contribute zero. For two points on the same short arc, $\eta_\epsilon$ forces distance $O(\epsilon)$, the squared cross product is $O(\epsilon^2)$, and the arclength of possible second points per first point is $O(\epsilon)$. The kernel is $O(\epsilon^{-2})$, so the contribution tends to zero. Disjoint compact arcs eventually give zero.

At a shared endpoint with distinct outgoing directions, points on the two arcs at arclengths $u,v$ from the endpoint have distance at least $c(u+v)$ locally, including for opposite directions. Therefore only $u,v=O(\epsilon)$ matter there. Rescaling the two arclengths by $\epsilon$ and using dominated convergence gives precisely the ray contribution (6), with the factor $1/2$ cancelling the two orders. Distinct shared endpoints can be treated in disjoint neighborhoods by compactness. This proves that the limit in (5) is $\sum_v B_v$, independently recovering the network identity.
