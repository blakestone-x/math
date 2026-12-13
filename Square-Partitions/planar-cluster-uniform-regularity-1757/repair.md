# Area repair with a compensated pressure term

This is the analytic input in the [uniform planar cluster proof](theorem.md). All lengths here are in units where the prescribed areas $M_i=|E_i|$ are at least one. Use its notation $\mu$ for interface length, $T=\tau\otimes\tau\,\mu$, $p=p_i$ on $E_i$, $p_0=0$. We use
$$
\int DX:dT=\int p\,\operatorname{div}X 
\tag{R1}
$$
for smooth vector fields: it suffices that $X$ be smooth near the compact cluster. Indeed one can cut off outside; on each edge the usual first variation follows by integration by parts, with the endpoint terms cancelling by the triple angles.

## 1. A right inverse of the volume derivative

Assume, for $0<s<1/4$ and a fixed $H\ge1$,
$$
\mu(B_s(x))\le Hs\quad\text{for all }x,\qquad
P(E_i)\le HM_i/s\quad (1\le i\le N). \tag{R2}
$$
Constants $C_H$ can change from line to line but depend only on $H$ and a fixed smooth radial nonnegative mollifier $\zeta$ supported in the unit disk, of integral one. Write $L=\log(e/s)$, $\zeta_b(x)=b^{-2}\zeta(x/b)$ and $b=s/(16H)$. Given a real vector $z=(z_i)_{1\le i\le N}$ set
$$
f=\sum_{i=1}^N z_i\mathbf1_{E_i}/M_i,\qquad 
Y_z=\nabla\Phi*(\zeta_b*f),\qquad \Phi(x)=\tfrac1{2\pi}\log|x|.
$$
Then $\|f\|_1,\|f\|_\infty\le\|z\|_1$ and $\operatorname{div}Y_z=\zeta_b*f$. The linear volume derivative
$$
(Bz)_i=\int_{E_i}\operatorname{div}Y_z
$$
satisfies $\|B-I\|_{\ell^1\to\ell^1}\le1/16$. In fact column $i$ has error bounded by
$\|\zeta_b*\mathbf1_{E_i}-\mathbf1_{E_i}\|_1/M_i\le bP(E_i)/M_i$ by the translation estimate for sets of finite perimeter (obtain it by integration along lines for smooth indicators and approximation). In particular $\|B^{-1}\|_{\ell^1\to\ell^1}\le2$. All estimates here and below are independent of $N$ and $\max_i M_i$.

We need the following bounds, where $Y=Y_z$:
$$
\begin{aligned}
 \|Y\|_\infty+\|DY\|_2 &\le C\|z\|_1,&
 \|DY\|_\infty &\le C_H L\|z\|_1,\\
 \int |DY|^2\,d\mu &\le (C_H/s)\|z\|_1^2,&
 \left|\int p\,\det DY\right|&\le (C_H L/s)\|z\|_1^2.
\end{aligned}\tag{R3}
$$
The last estimate involves the signed integral, not the integral of the absolute value. There is **no assumed bound on any pressure**.

## 2. Kernel and trace estimates

By homogeneity it suffices to prove (R3) when $\|z\|_1=1$. Let $K=D^2\Phi$ as a distribution. Off zero,
$$
 K(x)=\frac{I|x|^2-2x\otimes x}{2\pi|x|^4},\quad
 |K(x)|\le C|x|^{-2},\quad |DK(x)|\le C|x|^{-3}.
$$
In the full distribution add $\tfrac12 I\delta_0$ to the spherical principal value of this kernel: integrating by parts outside a circle of radius $r$ gives the boundary average of the matrix of radial unit projectors against the test function there, tending to $\tfrac12 I$ times its value at zero. In particular the ordinary kernel has integral zero on every centered annulus. By the harmonic mean-value property off zero and dilation inside $B_b$, $|K*\zeta_b(x)|\le C(b+|x|)^{-2}$. For the dilation, the additive $\log b$ term disappears after two derivatives. Similarly $|\nabla\Phi*\zeta_b(x)|\le C/(b+|x|)$.

Splitting at radius one and using $\|f\|_1,\|f\|_\infty\le1$ proves the two sup estimates. Also
$$
\|Y\|_4\le C,\qquad \|DY\|_{4/3}\le C_H L. \tag{R4}
$$
Indeed the kernels within radius one have $L^1$ norms at most $C,C_H L$, respectively, so convolve those against $f$ in the target norms; the outer kernels already belong to the target spaces with bounded norms and can be convolved against $f$ in $L^1$.

The Fourier multiplier of $K*$ on scalar functions is the matrix $\xi\otimes\xi/|\xi|^2$, of Frobenius norm one. This follows from $\Delta\Phi=\delta_0$: for smooth compactly supported functions the convolutions are smooth and decay at least quadratically at infinity, so Fourier equality away from zero suffices; use $L^2$ density. Thus $W=K*f$ has $\|W\|_2\le1$ and $DY=\zeta_b*W$, proving the Lebesgue $L^2$ bound. For every translation $h$,
$$
\int |DY(x+h)|^2\,d\mu(x)\le C_H/s,\qquad
\int |D^2Y(x+h)|^2\,d\mu(x)\le C_H/s^3. \tag{R5}
$$
For the first, use $|\zeta_b*W|^2\le \zeta_b*|W|^2$ and $\sup_x\zeta_b*\mu(x)\le Cb^{-2}Hs$. For the second replace the averaging kernel by $|D\zeta_b|$, of $L^1$ norm at most $C/b$ and sup norm at most $C/b^3$, and apply Cauchy–Schwarz.

## 3. The determinant estimate

Set $g=\det DY$. Use (R1) with $X=\nabla\Phi*g$ to write
$$
\int p\,g=\int (K*g):dT.
$$
This is legitimate since $Y$ is smooth and outside a large disk its derivatives of order $j$ decay as $O(|x|^{-1-j})$ for each fixed network. Thus $g$ is smooth with integrable decay and the potential is smooth near the cluster. No uniform bound on the support radius is used.

By (R5) and Cauchy–Schwarz,
$$
\sup_h\int |g(x+h)|\,d\mu(x)\le C_H/s,\qquad
\sup_h\int |Dg(x+h)|\,d\mu(x)\le C_H/s^2.
$$
In the principal value integral for $K*g$, subtract $g(x)$ for $|y|<s$ in $g(x-y)$. Integrating the difference against $\mu$ costs at most $C_H |y|/s^2$ by the second bound and the line segment formula. Hence the part with $|y|<s$ costs at most $C_H/s$ after integrating $C|y|^{-2}$ in the plane. The point mass costs the same by the first bound. Use a smooth radial cutoff $\eta$ equal to zero within radius one and to one beyond radius two. The remaining kernel for $s\le |y|\le2$ multiplied by $1-\eta$ costs at most $C_H L/s$ by the first bound.

For the far kernel $\eta K$, use the cancellation
$$
g=\operatorname{div}V,\qquad
 V=(Y_1\partial_2Y_2,-Y_1\partial_1 Y_2),\qquad
 \|V\|_1\le C_H L
$$
by (R4). The derivative of $\eta K$ is bounded by $C(1+|x|)^{-3}$. Its integral against every translate of $\mu$ is at most $C_H/s$: cover a disk of radius $R\ge1$ by $O((R/s)^2)$ balls of radius $s$ and sum dyadically. Moving the derivative onto the far kernel now bounds the far part by $C_H L/s$. These estimates prove (R3). The cancellation at infinity is what removes the dependence on the total diameter or number of bubbles.

## 4. Exact repair after a relabeling

Let $\widetilde E$ be any new partition agreeing with $E$ except on a bounded set of area $a$ where the label changes. Assume $a L\le c_H$ for a sufficiently small constant. There exists $z$ with $\|z\|_1\le8a$ such that $F=\operatorname{id}+Y_z$ is an orientation-preserving bi-Lipschitz map onto the plane, $\|DY_z\|_\infty\le1/4$, and $|F(\widetilde E_i)|=M_i$ for every prescribed label. Indeed the area equations, by the exact planar Jacobian formula, read
$$
0=d+Bz+U(z),\qquad d_i=|\widetilde E_i|-M_i,\qquad
U_i(z)=\int(\mathbf1_{\widetilde E_i}-\mathbf1_{E_i})\operatorname{div}Y_z+
        \int_{\widetilde E_i}\det DY_z .
$$
We have $\|d\|_1\le2a$ and $\|U(z)\|_1\le C_H(aL\|z\|_1+\|z\|_1^2)$ by (R3), disjointness and the bound of two on the pointwise number of changed indicators. The continuous map $-B^{-1}(d+U(z))$ takes the closed $\ell^1$ ball of radius $8a$ into itself, so has a fixed point. Throughout the ball the derivative bound follows by decreasing $c_H$; global invertibility then follows by contraction for the inverse equation. Write $J_F=\det DF$, so $1/2\le J_F\le2$.

Let $\widetilde p=\sum p_i\mathbf1_{\widetilde E_i}$ with **the old constants** on the new labels. Multiplying the exact volume identities by the old pressures gives
$$
\int p\,\operatorname{div} Y_z
    =\int(p-\widetilde p)J_F-\int p\,\det DY_z.
$$
The length of the deformed old graph is bounded by its old length plus $\int DY_z:dT+C\int |DY_z|^2d\mu$. By (R1) and (R3),
$$
\mathcal P(F(E))-\mathcal P(E)
 \le\int(p-\widetilde p)J_F+C_H (L/s)a^2 . \tag{R6}
$$
This comparison uses the **old** graph. To compare the new graph, every deleted piece of original seam saves at least half its length under $F$, and every inserted piece costs at most twice its length. For our finite-arc competitors write $d_-$ for deleted length, $d_+$ for added length. By minimality of the original cluster and the exact repair,
$$
\tfrac12 d_-\le 2d_++\int(p-\widetilde p)J_F+C_H(L/s)a^2 .
\tag{R7}
$$
In particular if the change is from label $i$ to label $j$ on a set of area $a$, the pressure term is precisely $(p_i-p_j)$ times its deformed area. Sign control is preserved even for very large multipliers.
