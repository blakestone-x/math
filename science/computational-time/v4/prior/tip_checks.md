# Why the quadratic stability power is optimal

This note supplements [the predecessor moment test](tip.md). It gives examples within the observed-order model that rule out every stronger power of the distance to the nearest ellipsoid. It does not determine the best constant.

## 1. The statistic and the claim

Let $d\ge2$, $D=d+1$, and let $U$ be the unit ball in $\mathbb R^d$. For a compact convex body $B$ of positive volume write
$$
G_B(z)=\int_0^1(\mathbf 1_{uB}*\mathbf 1_{(1-u)B})(z)\,du,\qquad
b(B)=\frac{D^2}{3|B|^3}\int_{\mathbb R^d}G_B(z)^2\,dz,
$$
$$
\delta(B)=\inf_{E:\,|E|=|B|}\frac{|B\triangle E|}{|B|},
$$
where the infimum is over ellipsoids, allowing translations. The statistic $b(B)$ is the limiting probability that two specified points precede a third in the selected region. Both quantities are unchanged by any invertible affine change of section coordinates.

For context, $b(B)\le b(U)$ with deficit at least $c_d\delta(B)^2$ by Section 4 of tip.md, using [Christ's quantitative Riesz–Sobolev theorem](https://arxiv.org/pdf/1706.02007), Theorem 6. We prove that there are smooth, centrally symmetric, strictly convex sections $B_\epsilon$ of volume $|U|$ with
$$
c\epsilon\le \delta(B_\epsilon)\le C\epsilon,\qquad
0\le b(U)-b(B_\epsilon)\le C\epsilon^2
\quad(0<\epsilon<\epsilon_0).
$$
The constants can depend on $d$. Thus no exponent $p<2$ can replace two in a lower bound with a strictly positive constant for this class. In dimension $d=1$ every section is already an ellipsoid.

## 2. An explicit perturbation and its realization

On the unit sphere put
$$
Y(\theta)=\theta_1^4-6\theta_1^2\theta_2^2+\theta_2^4.
$$
This is even and has zero spherical mean, since a rotation through $\pi/4$ in the first two coordinates reverses its sign. On the great circle in that plane it equals $\cos(4t)$, so it cannot be the restriction of a polynomial of degree at most two.

Define $B_\epsilon$ by radial function
$$
R_\epsilon(\theta)=a_\epsilon(1+\epsilon Y(\theta)),\qquad
a_\epsilon=\left(\int (1+\epsilon Y)^d\,d\sigma\right)^{-1/d},
$$
where $\sigma$ is normalized spherical measure. Polar integration gives $|B_\epsilon|=|U|$, and $a_\epsilon=1+O(\epsilon^2)$. The symmetric difference from $U$ lies in a shell of thickness $O(\epsilon)$ and has volume $O(\epsilon)$, proving the upper bound on $\delta$.

For convexity consider $F_\epsilon(z)=\|z\|^2/R_\epsilon(z/\|z\|)^2$ off the origin and $F_\epsilon(0)=0$. On the unit sphere its Hessian converges uniformly to $2I$, and the Hessian is homogeneous of degree zero. Along any line avoiding zero, the function is therefore strictly convex for small $\epsilon$. On lines through zero, evenness makes it a positive multiple of a squared linear coordinate centered at zero. Thus $\{F_\epsilon\le1\}$ is strictly convex, with smooth boundary by its radial description.

These bodies genuinely occur as the sections of the order-based test. Use
$$
K_\epsilon=\{(h,hz):h\ge0,\ z\in B_\epsilon\},\qquad e=(1,0)
$$
and sample uniformly from $(0,e)$ using this cone. The nonsuccessor probability at $(h,v)$ is invariant under $v\mapsto-v$ by central symmetry, so its linear term depends only on $h$. Along the axis the probability is $1-(1-h)^D$ by scaling. Hence the selecting functional is exactly $Dh$, and its unit section is affinely equivalent to $B_\epsilon$.

## 3. Distance from translated and deformed balls

Suppose along a sequence $\epsilon\downarrow0$ there were volume-matched ellipsoids $E_\epsilon$ with $|B_\epsilon\triangle E_\epsilon|=o(\epsilon)$. Write $E_\epsilon=c+MU$ with $M$ positive definite symmetric, $\det M=1$, suppressing the dependence on $\epsilon$. Then $|E_\epsilon\triangle U|=O(\epsilon)$ and $c\to0$, $M\to I$. Indeed, if the largest eigenvalue of $M$ diverged, the fraction of the ellipsoid in $U$ would tend to zero. Project along its longest axis and use the bounded density of a one-dimensional projection of a uniform ball after scaling by this eigenvalue. The determinant condition now bounds the smallest eigenvalue away from zero, and intersection with $U$ bounds the centers. On compact parameter sets subsequential convergence gives convergence in measure, so any limit ellipsoid equals $U$. The symmetric positive definite parametrization is unique there.

Write $S=M-I$ and $\eta=\|c\|+\|S\|$. For small $\epsilon$ the origin is interior to $E_\epsilon$. Its radial function satisfies uniformly in direction
$$
R_E(\theta)=1+c\cdot\theta+\theta^{\mathsf T}S\theta+O(\eta^2).
$$
This follows by expanding $\|M^{-1}(R_E\theta-c)\|^2=1$ at the unit ball, where the radial derivative is two. The linear map $(c,S)\mapsto c\cdot\theta+\theta^{\mathsf T}S\theta$ is injective by separating odd and even parts and polarizing the quadratic form. Its spherical $L^1$ norm is therefore at least a fixed positive multiple of $\eta$ by compactness of the unit parameter sphere.

For bodies containing zero and star-shaped about it, the symmetric difference volume divided by $|U|$ equals the spherical mean of the absolute difference of their $d$th radial powers. Near radius one this is comparable to the mean absolute difference of their radii. It follows that $\eta=O(\epsilon)$. Pass to a subsequence on which $(c,S)/\epsilon$ converges. The assumption of $o(\epsilon)$ symmetric difference then forces $Y$ to equal the limiting linear-plus-quadratic restriction in $L^1$, hence everywhere by continuity. This contradicts the great-circle calculation. The lower bound on $\delta$ follows.

## 4. The deficit is at most quadratic

Write $f=G_U$. By slicing the Lorentz cone and rescaling its intervals,
$$
f(z)=\frac{|U|}{D\,2^d}(1-\|z\|^2)_+^{D/2}.
$$
In particular $f$ is bounded, radial and globally Lipschitz. Since volumes match, it suffices to bound
$$
\int(f^2-G_{B_\epsilon}^2)
=2\int f(f-G_{B_\epsilon})-\int(f-G_{B_\epsilon})^2
\ \le\ 2\int f(f-G_{B_\epsilon}).
$$
For each $u\in(0,1)$, pairing the convolution in $G_B$ with $f$ gives
$$
u^d(1-u)^d\int\!\!\int f(uz+(1-u)y)\mathbf1_B(z)\mathbf1_B(y)\,dz\,dy .
$$
Set $\Delta=\mathbf1_{B_\epsilon}-\mathbf1_U$. On expanding the difference, the term containing two copies of $\Delta$ has absolute value at most $\|f\|_\infty\|\Delta\|_1^2=O(\epsilon^2)$, uniformly in $u$. One linear term, apart from the prefactor, is $\int \Delta(z)W_u(z)\,dz$ with
$$
W_u(z)=\int_U f(uz+(1-u)y)\,dy .
$$
This function is radial by rotational invariance of both $f$ and $U$, and its Lipschitz constant is at most $|U|\operatorname{Lip}(f)$. Subtract its constant value on the unit sphere since $\int\Delta=0$. The remainder on the support of $\Delta$ is $O(\epsilon)$, and $\|\Delta\|_1=O(\epsilon)$. The other linear term has the same bound after exchanging $u$ and $1-u$. Integration over $u$ proves the required upper bound. Together with the lower bound in the companion note, the deficit on this family is of exact order $\epsilon^2$.

## 5. A check on nonuniform sampling

This family already proves sharpness in any sampling class containing the uniform law. For the extension of the moment test to a positive Lipschitz density on the closed window, the essential issue is the derivative of the lost mass. In the coordinates of Section 5 of tip.md use $K=\{(u,s):s\ge f_K(u)\}$ and $e=(0,1)$. The bottom of the fiber of successors of $(v,t)$ moves from $f_K(u)$ to $t+f_K(u-v)$. Since $t\ge f_K(v)$ this move is nonnegative. A Lipschitz density can be replaced on the removed slice by its boundary value with integrated error $O(\|(v,t)\|^2)$. The clipped fibers where the move exceeds the available height also cost that order by the homothetic shell estimate. Translating the bounded boundary weight changes its $L^1$ norm of difference by $O(\|v\|)$ since its interior restriction is Lipschitz and its domain is bounded and convex. This gives precisely the minus sign on $\nabla f_K(u)\cdot v$ in the derivative of the lost mass. A positive lower density bound transfers the uniform comparison with $\|(v,t)\|$.

On the rescaled cap the single-point law differs in total variation from uniform by $O(s)$ for cap scale $s$. Only two-point and three-point products enter the expectations, so their total variation errors are at most twice and three times the single-point error, respectively. Conditional on the cap count, the variance argument still uses independent observations and bounded kernels. No approximation of the entire growing sample by a uniform product law is needed. This verifies the rate argument under the stated density bounds.
