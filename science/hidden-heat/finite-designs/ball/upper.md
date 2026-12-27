# How much hotter can the ball get?

**27 December 2026 · Proposed analytic proof.** A [previous argument](../../geometric-bounds/local-increase.md) showed that a peak increase at contrast $\varepsilon$ in the ball requires exponentially large conductivity gradients. That left its size unresolved if the gradient restriction is dropped. Here is a bound uniform even over arbitrary measurable microstructure.

## 1. Result

Let $B$ be the unit ball of $\mathbb R^d$, $d\ge2$. Heat it at unit rate per volume with its entire boundary kept at zero. For a scalar conductivity $k$ write $u_k$ for the weak solution of $-\operatorname{div}(k\nabla u_k)=1$ in $H^1_0(B)$ and $M(k)=\operatorname{ess\,sup}u_k$.

**Theorem.** For constants $c,C,\varepsilon_0>0$ depending only on $d$, every pair of measurable coefficients satisfying $1\le k\le l\le1+\varepsilon$ almost everywhere with $0<\varepsilon<\varepsilon_0$ obeys

$$
 M(l)-M(k)\le C\|l-k\|_\infty \exp(-c/\varepsilon).
 \tag{1}
$$

The left side may of course be negative. Together with the [lower construction](lower.md) this gives the two-sided order

$$
 \log(1/R_d(\varepsilon))\asymp \varepsilon^{-1},
 \qquad R_d(\varepsilon)=\sup_{1\le k\le l\le1+\varepsilon}\big(M(l)-M(k)\big).
$$

The order holds whether the supremum is over smooth or measurable coefficients and also for fractional peak increase. We give no sharp value of the exponential constant. The proof uses only estimates on fixed domains, with no length scale for the material imposed.

**Idea.** At a hottest point the temperature gradient vanishes. Subtracting its value there buys one derivative in a distant kernel estimate. On concentric annuli the temperature gradient is then close to a vector pointing toward that point. The Green gradient is close to a vector pointing the same way. We prove this in high moments instead of pointwise, which tolerates arbitrarily fine layers. On all but the smallest annuli a sign error requires a rare deviation. The remaining annuli have exponentially small integrated influence.

## 2. Annular estimates for the Laplacian

Use the positive Dirichlet Laplacian $-\Delta$ on $B$, with Green function $G_0$. Write
$$
 T=\nabla(-\Delta)^{-1}(-\operatorname{div}),\qquad
 K(y,z)=\nabla_y\nabla_z G_0(y,z).
$$

The operator includes the diagonal distributional term. Off the diagonal $|K(y,z)|\le C|y-z|^{-d}$ and $|\nabla_y K(y,z)|\le C|y-z|^{-d-1}$. In addition,

$$
 \|Tf\|_{L^p(B)}\le C p \|f\|_{L^p(B)},\qquad 4\le p<\infty .
 \tag{2}
$$

Here are details of the classical input to (2). With $\Phi$ the free fundamental solution, the ball formula is
$$
 G_0(y,z)=\Phi(|y-z|)-\Phi\left(\sqrt{1-2y\cdot z+|y|^2|z|^2}\right).
$$
The second distance dominates $|y-z|$ and first derivatives of its square are bounded by a constant times that distance. Differentiation gives the kernel estimates. For the free term, extend by zero. The second derivative operator on all of space is bounded on $L^2$ by Fourier transform, and has weak type $(1,1)$ by the classical Calderón–Zygmund theorem. Distribution-function interpolation yields norm at most $C/(q-1)$ for $1<q\le4/3$. Indeed at each threshold $t$ bound the part $|f|>t$ by weak type and the remainder by the squared $L^2$ estimate, then integrate against $q t^{q-1}dt$. Duality gives (2) for the free term.

For the image term $|z|\le1/2$ is harmless. For $1/2<|z|<1$ use inversion $z^*=z/|z|^2$ in the second distance $|z|\,|y-z^*|$. The mixed derivative is a sum of free second derivatives at $y-z^*$ and free first derivatives there, with bounded coefficients depending on $z$ only. In dimension two the extra logarithm of $|z|$ disappears. The changed integration variable has bounded Jacobian in this region, its support is outside $B$, and the first derivative kernel is integrable on bounded sets. This proves (2) with no boundary loss.

Fix an interior point $x$. Write $A_r=B\cap\{r<|y-x|\le2r\}$ for $r=1,1/2,1/4,\ldots$. Define
$$
 \|f\|_{s,p}=\sup_r r^{-s-d/p}\|f\|_{L^p(A_r)}.
$$
We use the full scaling $r^d$ even for an incomplete annulus. For $1/2\le s<1$,
$$
 \begin{aligned}
 \|Tf\|_{1-d,p}&\le C p \|f\|_{1-d,p},\\
 \|Tf-(Tf)(x)\|_{s,p}
   &\le C\left(p+\frac{1}{1-s}\right)\|f\|_{s,p}.
 \end{aligned} \tag{3}
$$
For the second estimate take smooth $f$ vanishing at $x$. The subtracted value is an absolutely convergent integral since its local diagonal term vanishes. In particular $|(Tf)(x)|\le C\|f\|_{s,p}$ by summing $C t^s\|f\|_{s,p}$ over dyadic $t$. The first estimate will initially be used only on smooth fields.

To verify (3), normalize the relevant norm on the right to one. For evaluation on $A_r$ split the input into $A_t$ with $t\le r/4$, $r/2\le t\le 2r$, and $t\ge4r$. In the middle use (2). For either exponent $a$ on the right the inner part of $Tf$ is pointwise bounded by $C r^{-d}\sum_{t\le r/4}t^{d+a}\le C r^a$. The subtracted values for inner and middle inputs cost $C r^s$ when used. On the outer part the first estimate uses $\sum_{t\ge4r} t^{1-d}\le C r^{1-d}$, since $d\ge2$. The second uses the kernel difference and convexity of the ball to obtain
$$
 C r\sum_{t\ge4r} t^{s-1}\le C r^s/(1-s).
$$
The annular split is used only for the integral estimates. The local singular integral is evaluated on the whole middle input. This proves (3).

## 3. Two fields around the same point

Assume for now that $k$ is smooth on the closed ball. Choose any maximizer $x$ of $u=u_k$, necessarily interior. Put $s=1-\alpha$ with $0<\alpha\le1/2$. The norm $\|\nabla u\|_{s,p}$ is finite by smoothness and $\nabla u(x)=0$. With $f=(k-1)\nabla u$, the identity $\nabla u(y)=-y/d-(Tf)(y)$ and its value at $x$ give
$$
 \nabla u(y)=-\frac{y-x}{d}-(Tf)(y)+(Tf)(x).
$$
Let $b=\varepsilon(p+1/\alpha)$. If $b$ is sufficiently small, (3) and absorption give
$$
 \|\nabla u\|_{s,p}\le C,\qquad
 \|\nabla u+(\,\cdot-x)/d\|_{s,p}\le C b,\qquad |x|\le C\varepsilon .
 \tag{4}
$$
The last bound uses $x/d=-(Tf)(x)$ and the absolute integral estimate at $x$. All bounds are independent of derivatives of $k$ and of the choice of maximizer.

For the Green function $G_k(x,y)$ of the operator with coefficient $k$, one has, for $p\ge4$ and $\varepsilon p$ small,
$$
 \|\nabla_y G_k(x,\cdot)-\nabla_y G_0(x,\cdot)\|_{1-d,p}
 \le C p\varepsilon .
 \tag{5}
$$
This estimate holds for any interior pole, without the maximizer condition. Indeed regularize the pole by smooth nonnegative unit-mass mollifiers supported in radius $h<\operatorname{dist}(x,\partial B)/2$, bounded by $C h^{-d}$. Write $V_h,V_h^0$ for the two resulting potentials. The free gradient satisfies $|\nabla V_h^0(y)|\le C|y-x|^{1-d}$ by integrating the Laplace kernel estimate separately at distances below and above $2h$. In
$$
 \nabla V_h=\nabla V_h^0-T((k-1)\nabla V_h)
$$
use the first inequality of (3) to absorb and then estimate the correction. Passing to the limit by smooth convergence away from the pole and Fatou proves (5).

For our maximizing $x$, the gradient of the image term is bounded uniformly by $C|x|$ since $|x|\le1/2$ for small $\varepsilon$. Writing $\sigma_{d-1}$ for the area of the unit sphere gives
$$
 \left\|\nabla_y G_k(x,\cdot)+\frac{\,\cdot-x}{\sigma_{d-1}|\,\cdot-x|^d}\right\|_{1-d,p}
 \le C p\varepsilon.
 \tag{6}
$$

## 4. Exponentially small influence of the wrong sign

For a fixed sufficiently small dimensional $\delta>0$, take
$$
 p=\delta/\varepsilon,\qquad \alpha=\varepsilon/\delta,\qquad
 r_0=e^{-1/\alpha}.
$$
Thus $b=2\delta$ and for sufficiently small $\varepsilon$ the previous estimates apply. On every $A_r$ with $r\ge r_0$ one has $r^{-\alpha}\le e$. Normalize the temperature gradient by dividing by $r$, and the Green gradient by dividing by $r^{1-d}$. With measure $dy/r^d$, their $L^p$ deviations from the two reference vectors in (4) and (6), normalized the same way, are bounded by $C\delta$. Those reference vectors are parallel in the same direction and have lengths between positive dimensional constants.

There is therefore a fixed $\eta_d>0$ such that a negative dot product requires at least one deviation of length greater than $\eta_d$. Choose $\delta$ with $C\delta<\eta_d/2$. Markov's inequality bounds the normalized measure of this exceptional set by $2^{1-p}$. Both normalized gradients have bounded $L^p$ norm. Hölder's inequality with exponents $p,p,p/(p-2)$ now gives
$$
 \int_{A_r}(-\nabla u\cdot\nabla_y G_k(x,y))_+\,dy
 \le C r^2 2^{-p/2}.
$$
For $r<r_0$ bound the full absolute product by (4), (6) and Hölder to obtain $C r^{2-\alpha}$. The two geometric sums give the uniform bound
$$
 \int_B(-\nabla u\cdot\nabla_y G_k(x,y))_+\,dy
 \le C\left(2^{-p/2}+r_0^{2-\alpha}\right)\le C e^{-c/\varepsilon}.
 \tag{7}
$$

## 5. Finite changes and rough materials

For smooth ordered endpoints apply (7) at every point of the segment $k_\theta=k+\theta(l-k)$. The solution is differentiable in the uniform norm along this segment by smooth elliptic regularity. The maximum is Lipschitz along the segment and its right derivative is the largest partial derivative at a current maximizer. This follows by evaluating the increment at old and new maximizers and using compactness. At each current maximizer $x$ the partial derivative is
$$
 -\int_B(l-k)(y)\nabla_y G_{k_\theta}(x,y)\cdot\nabla u_{k_\theta}(y)\,dy .
$$
Differentiate the weak equation and use Green representation to get this identity. Since $l-k\ge0$, (7) bounds the derivative above by the right side of (1). Integrate over the segment. In particular switches between different hottest points do not invalidate the estimate.

For measurable ordered endpoints extend by one outside $B$ and convolve with a common nonnegative approximate identity. This preserves the range, ordering and upper bound on the difference. For fixed $p_0>\max(4,d)$, (2) and $\nabla u=-y/d-T((k-1)\nabla u)$ bound the smooth solutions uniformly in $W^{1,p_0}$ for small enough $\varepsilon$. Energy comparison with the limiting solution gives strong $H^1$ convergence by dominated convergence applied to the coefficient error times the limiting gradient. Morrey compactness gives uniform convergence, including maxima. This also gives a uniform upper bound on $M$ and, by comparison in the same $L^{p_0}$ identity with the constant solution, $M=1/(2d)+O(\varepsilon)$. Thus (1) passes to the limit. $\square$

## 6. Scope and antecedents

The unweighted input is classical singular integral theory, as in E. M. Stein, *Singular Integrals and Differentiability Properties of Functions*, Princeton University Press (1970), Chapter II. The Liouville flow and sign argument in the [earlier paper](../../geometric-bounds/local-increase.md) concern a different constraint. That proof does not bound the integrated wrong-sign sensitivity uniformly as conductivity gradients grow. Here the simultaneous annular estimates at a maximizer are essential.

This is an analytic research draft pending external review and a broader search for prior results. The smallness threshold and constants in (1) are not calibrated. The statement does not cover mixed boundary conditions, a nonuniform heat source, non-spherical bodies or general matrix perturbations. A positive semidefinite matrix change cannot in general be pulled out of a dot product like a scalar.
