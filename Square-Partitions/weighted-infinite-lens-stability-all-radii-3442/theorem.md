# Removing the volume scale: sharp lens stability at every radius

This note uses the notation, statement and transport identities of [the full-partition stability theorem](https://github.com/blakestone-x/math/blob/9863c6abb4c88f4cf585de3f442641579f21931b/Square-Partitions/weighted-infinite-lens-full-stability-3440/theorem.md) (SHA-256 `38b58219b48112eed6b679e6432c5fe24dd4c7099354196e320a9387f0dbe688`). The same labeled distance $\Delta$, weighted excess $\delta$, finite mass $V$ and arbitrary perturbation ball $B_R(x_*)$ are used. The dimension is $n=d+1\ge2$, and the three tensions are positive and satisfy all strict triangle inequalities.

**Theorem.** For **every** $R,V>0$,
$$
                     \boxed{\ \Delta^2\le C R^{n+1}\delta\ } .
\tag{S1}
$$
The constant depends only on $n,\alpha,\beta,t$ and may be taken uniform on compact subranges of strict tensions. The example in §5 of the main proof shows the matching lower bound on the best constant multiplying $\delta$, of order $R^{n+1}$ for every $R,V$, and the sharpness of the quadratic exponent. In particular the finite-volume scale does not enter.

## 1. Reduction and localized trace

The inequality has matching dimensions under simultaneous dilation. Normalize $V=k$, so the reference solid is $K$ and $\lambda=1$. Fix a sufficiently small $R_0>0$ depending only on dimension and the tensions. At $R\ge R_0$ the main theorem proves (S1) with an adjusted constant. Assume $0<R<R_0\le1$. Write $\mathbb B=B_R(x_*)$ and use the initial alignment from (1) of the main proof, so the mismatch is compactly contained in $\mathbb B$.

If $\delta\ge R^d$, the trivial bound $\Delta\le\omega_n R^n$ suffices. Assume $\delta<R^d$. If $\overline{\mathbb B}$ misses $K$, the distant-ball argument of §3 of the main proof works without change at every radius. If it lies in the interior of $K$, preservation of the finite volume allows no change. It remains to consider a point $p\in\overline{\mathbb B}\cap\partial K$. In $\mathbb B$ the total reference interface area is $O(R^d)$: it lies on two fixed spheres and one plane. Therefore the total perturbed area there is also $O(R^d)$, by positivity of the weights and $\delta<R^d$. It follows from (4) of the main proof that
$$
 \int_{AB\cap\mathbb B}|\nu_A-e|\,dS\le C R^{d/2}\sqrt\delta.
\tag{S2}
$$
We prove the localized signed trace estimate
$$
 \int_{\partial^*E\cap\mathbb B}|x-w|\,dS\le C R^{d/2}\sqrt\delta .
\tag{S3}
$$
In contrast to (6) of the main proof this uses no translation vector. The unchanged boundary in a collar fixes the translation.

Let $T$ be the same transport as in the main proof and set $f=T-\mathrm{id}$. For any region $O$ of volume $O(R^n)$ we have
$$
 |Df|(E^{(1)}\cap O)\le C\big(R^{n/2}\sqrt\delta+\delta\big)
                           \le C R^{d/2}\sqrt\delta .
\tag{S4}
$$
Indeed, the integrated singular trace and the integral on $E$ of $\operatorname{tr}\nabla T-n$ are each nonnegative and bounded by $D\le\delta$. Apply the eigenvalue argument in §2 of the main proof on $E\cap O$: the squared factor $\sum_i(\sqrt{\mu_i}-1)^2$ integrates to at most $\delta$, and $\sum_i(\sqrt{\mu_i}+1)^2$ to at most $C(R^n+\delta)$. The singular derivative is bounded by the singular trace mass as before. The last inequality in (S4) uses $R\le1$ and $\delta\le R^d$.

Here are the collar details, including points at the rim. The convex solid contains a fixed ball about zero and is contained in a fixed larger ball. With $u=p/|p|$, local coordinates near $p$ are
$$
          \Phi(\xi,s)=p+\xi+(g(\xi)-s)u,\qquad \xi\in u^\perp ,
$$
where $g(0)=0$, $K$ corresponds locally to $s\ge0$, and the map is uniformly bi-Lipschitz on a fixed-size box. In fact the upper height along $u$ is concave over the projection of the inner ball, bounded by the outer radius, and hence uniformly Lipschitz over half that disk. The lower height is separated from it there by the chord of the inner ball. This gives the uniform chart without any smoothing at the rim.

Choose $r=M R$ with $M$ fixed sufficiently large so $\overline{\mathbb B}\subset\Phi(\|(\xi,s)\|_\infty<r/2)$. Decrease $R_0$ so the box of radius $2r$ stays in the chart. Use the open inner shell
$$
 U=\Phi\big(\{s>0,\quad r<\|(\xi,s)\|_\infty<2r\}\big),\qquad
 F=\Phi\big(\{s=0,\quad r<\|\xi\|_\infty<2r\}\big).
$$
Here $E=K$ on the shell and near the face $F$, and $w=x$ almost everywhere on $F$. Since $F$ has area $O(R^d)$, (7) of the main proof gives $\int_F|f_*|\,dS\le C R^{d/2}\sqrt\delta$.

The BV Poincaré and trace inequalities give
$$
 R^{-1}\int_U |f|\,dx
    \le C\left(|Df|(U)+\int_F|f_*|\,dS\right)
    \le C R^{d/2}\sqrt\delta.
\tag{S5}
$$
Indeed pull back and rescale to the fixed half-box annulus $s>0,\ 1<\|(\xi,s)\|_\infty<2$, connected and Lipschitz even when $n=2$. The $L^1$ norm of a component minus its mean, including its boundary trace norm, is bounded by its variation there. The face at $s=0$ has positive measure and controls the mean by that bound and the trace norm on this face. Scaling back gives (S5); bi-Lipschitz changes control both variation and trace area, with the interior traces corresponding by the approximate one-sided limit. For the last inequality use (S4) since $U\subset E^{(1)}$.

Take a Lipschitz cutoff $\eta$ equal to one on the box of radius $r$ in the chart and zero outside the box of radius $2r$, with $|\nabla\eta|\le C/R$. Its gradient on $E$ is confined to $U$ up to null sets. For each component $f_i$, apply the additive trace estimate $J+|G|\le C(I+D)$ from §2 of the main proof to the sets $E\cap\{\eta f_i>q\}$ and $E\cap\{\eta f_i<-q\}$ for $q>0$. Their volumes are at most $O(R^n)<k/2$ by reducing $R_0$ again, and the range of $\eta f_i$ is bounded independently of $R$. Coarea as there gives
$$
 \int_{\partial^* E\cap\mathbb B}|(f_i)_*|\,dS
 \le C\left(|D(\eta f_i)|(E^{(1)})+ D\right)
 \le C R^{d/2}\sqrt\delta.
$$
The last step uses the BV product rule, (S4) on the closed outer box and (S5). Finally (7) of the main proof controls $w-T_*$ in $L^2$ with squared norm at most $C\delta$; use the local area bound and Cauchy–Schwarz. This proves (S3).


## 2. Wrong-side contacts

Write $\rho=(\alpha^2-a^2)^{1/2}=(\beta^2-b^2)^{1/2}>0$ for the rim radius. We use $x_h=y$ for the horizontal component and also identify horizontal vectors with vectors in $\mathbb R^n$ having last component zero. Let
$$
 \mathcal W=(EA\cap H^+)\cup(EB\cap H^-),\qquad
 W=|A\cap H^+|+|B\cap H^-|.
$$
These contacts and wrong-side volumes are confined to $\mathbb B$ up to null sets. We claim
$$
                 W+R\mathcal H^d(\mathcal W)
                 \le C R^{1+d/2}\sqrt\delta .
\tag{S6}
$$
By (9) of the main proof, for every field $Y=y-y_*$ with constant horizontal $y_*$ and $|Y|\le 6R$ in $\mathbb B$,
$$
 dW+\int_{\mathcal W}\nu\cdot Y\,dS
   =\int_{AB\cap H^+}\nu_A\cdot Y\,dS
       -\int_{AB\cap H^-}\nu_A\cdot Y\,dS
   =O(R^{1+d/2}\sqrt\delta)
$$
by (S2). The plane $z=0$ contributes no horizontal flux.

Choose a fixed $h>0$ so small that $|p_z|\le h$ on $\partial K$ implies $|p_h|\ge\rho/2$. This choice is uniform on compact tension ranges since on either cap $|p_h|^2=\rho^2+2\sigma p_z-p_z^2$ for the corresponding $\sigma$. All subsequent reductions of $R_0$ are likewise uniform.

If $|p_z|\le h$, put $\tau=p_h/|p_h|$ and take $Y=y-p_h+4R\tau$. Since $|x-p|\le 2R$ in $\mathbb B$, we have $|Y|\le6R$ and
$$
              Y\cdot y\ge 2R|p_h|-8R^2\ge cR
$$
for $R_0$ small. Thus
$$
 \nu\cdot Y=\gamma^{-1}w\cdot Y\ge c'R-CR|w-x|
$$
on $\mathcal W$. Apply (S3) to get (S6).

If $p_z<-h$, the entire ball is below the plane for $2R_0<h$. At $p$ we have $|p+be|^2=\beta^2+2tp_z\le\beta^2-2th$. On $\mathcal W$ the contact must be $EB$ and $|w+be|=\beta$. Thus $|x-w|\ge c>0$ for $R_0$ sufficiently small. If $p_z>h$, interchange the roles using $|p-ae|^2=\alpha^2-2tp_z$ and $|w-ae|=\alpha$ on the wrong $EA$ contact. In either case (S3) now bounds $\mathcal H^d(\mathcal W)$ directly; use $Y=y-p_h$ in the flux identity to bound $W$. This proves (S6), including overhanging cap geometries.

## 3. Tangential rotations detect the solid mismatch

On each open half-space set
$$
 (\gamma_0,\sigma_0)=
 \begin{cases}(\alpha,a),&z<0,\\(\beta,-b),&z>0.\end{cases}
 \qquad q(x)=|x-\sigma_0e|^2-\gamma_0^2 .
$$
These coefficients depend on the **side**, not on the actual contact label. The two defining sphere polynomials of $K$ differ by $-2tz$ (lower minus upper), so in each half-space $K$ is exactly $\{q\le0\}$. We construct on each relevant half-ball a smooth field $Z$ satisfying
$$
             Z\cdot \nabla q=0,\quad |Z|\le CR,\quad
             \operatorname{div}Z\ge c>0
\tag{S7}
$$
and vanishing at $z=0$ if the ball touches that plane.

For $|p_z|\le h$, take $\tau$ as in §2. Put $z_c=0$ if $|p_z|\le4R$, and $z_c=p_z$ otherwise. Use
$$
          Z=(z-z_c)\big(-(z-\sigma_0)\tau+(y\cdot\tau)e\big).
$$
The expression in parentheses is a rotation about the sphere center, hence tangent and divergence-free. The full divergence is $y\cdot\tau\ge\rho/2-2R$. Also $|z-z_c|\le6R$ and $z_c=0$ whenever the ball meets the plane.

For $|p_z|>h$, the ball lies in one open half-space. Write $N=(p-\sigma_0e)/\gamma_0$, a unit vector, and take any unit vector $u\perp N$; this works also for $n=2$. Use
$$
 Z=\big(u\cdot(x-p)\big)
    \left[\big(N\cdot(x-\sigma_0 e)\big)u
             -\big(u\cdot(x-\sigma_0 e)\big)N\right].
$$
Again the bracket is a divergence-free rotation tangent to the level spheres. The divergence of $Z$ is $N\cdot(x-\sigma_0e)\ge\gamma_0-2R$. Thus (S7) holds in both cases.

Take a smooth cutoff $0\le\zeta\le1$ compactly supported in $\mathbb B$ and identically one on a neighborhood of the compact perturbation. On each half-space test the difference of the two characteristic functions $1_E-1_K$ against the divergence of $\zeta\tanh(jq)Z$. There is no boundary term from $z=0$ by the zero flux there, and none involving the gradient of $\zeta$ because the mismatch vanishes on the support of that gradient. Tangency removes both the derivative of $\tanh(jq)$ and the entire $\partial K$ term. Hence, for either half-space $H$,
$$
 \int_{H\cap\mathbb B}(1_E-1_K)\tanh(jq)\operatorname{div} Z\,dx
   =\int_{\partial^*E\cap H\cap\mathbb B}
                 \zeta\tanh(jq) Z\cdot\nu\,dS .
$$
As $j\to\infty$, the sum of the left sides tends by dominated convergence to at least $c|E\triangle K|$, since the sign of $1_E-1_K$ away from the sphere, when nonzero, is the sign of $q$. On correct contacts $Z\cdot\nu=\gamma_0^{-1} Z\cdot(w-x)$ by tangency, and on wrong contacts $|Z\cdot\nu|\le CR$. Therefore (S3) and (S6) give
$$
 |E\triangle K|\le CR\left(
             \int_{\partial^*E\cap\mathbb B}|w-x|\,dS
                   +\mathcal H^d(\mathcal W)\right)
             \le C R^{1+d/2}\sqrt\delta .
$$
Together with (S6) and (8) of the main proof at translation zero this proves (S1). In fact at these small radii the bound holds in the **original alignment**, before optimizing over rigid motions. Rescaling completes the proof. $\square$
