# A different law for directional conductivity

**27 December 2026 · Proposed analytic proof.** The [scalar upper](upper.md) and [scalar lower](lower.md) place the maximum positive peak reversal at exponentially small scale in inverse contrast. If heat conduction can depend on direction, the corresponding answer is cubic in contrast. The lower example is a polynomial on the unit ball, with no fine layers.

## 1. Statement

On the unit ball in dimension $d\ge2$, use the same unit source and zero boundary values. For symmetric conductivity matrices $A$ write
$$
 -\operatorname{div}(A\nabla u_A)=1,\qquad M(A)=\operatorname{ess\,sup}u_A.
$$
Take the essential supremum of the operator norm for a matrix field. Write $R_d^{\rm mat}(\varepsilon,t)$ for the supremum of $M(B)-M(A)$ under
$$
 I\le A\le B\le (1+\varepsilon)I,\qquad
 \|B-A\|_\infty\le t,\qquad 0<t\le\varepsilon .
$$
The inequalities hold as quadratic forms, so conductivity increases or stays unchanged in every direction at every point.

**Theorem.** For all sufficiently small positive $\varepsilon$,
$$
 c_d t\varepsilon^2\le R_d^{\rm mat}(\varepsilon,t)\le C_d t\varepsilon^2.
$$
The upper bound allows arbitrary measurable coefficients. The lower bound uses a constant background and a rank-at-most-one positive semidefinite polynomial increase of degree at most 14. The derivatives of both materials through any fixed order are bounded independently of $\varepsilon$. In particular the full contrast budget gives $\Theta_d(\varepsilon^3)$, a larger order than is possible with scalar media.

## 2. The upper bound

Assume smooth coefficients first. At any maximizer $x$ write $G_A(x,y)$ for the Green function and use the annuli $A_r$ of the [upper paper](upper.md). The bounds in (4) and (6) there hold for matrix coefficients as well. Indeed the same operator on vector fields applies to $(A-I)\nabla u_A$ or to $(A-I)\nabla G_A$, using only the operator norm up to the sign step. Take $p=4$, $s=3/4$. With $\omega_{d-1}=|\mathbb S^{d-1}|$ set
$$
 a=d\nabla u_A(y),\qquad b=\omega_{d-1}|y-x|^d\nabla_y G_A(x,y).
$$
Both have leading vector $-(y-x)$. The cited estimates and Hölder imply
$$
 \|a-b\|_{L^2(A_r)}\le C_d\varepsilon r^{3/4+d/2}.
$$
For any symmetric $0\le D\le tI$ the polarization identity gives
$$
 -4a^\mathsf{T}Db
 =(a-b)^\mathsf{T}D(a-b)-(a+b)^\mathsf{T}D(a+b)
 \le t|a-b|^2.
$$
Dividing by $4d\omega_{d-1}|y-x|^d$ and integrating bounds the positive part of the first variation on that annulus by $C_d t\varepsilon^2 r^{3/2}$. This sums geometrically. Use $D=B-A$ and the estimate at every maximizer along the segment from $A$ to $B$. Integration of the maximum derivative gives the upper bound. Extension by $I$ followed by common nonnegative mollification preserves all constraints. The fixed-exponent $W^{1,p}$ argument and compactness in §5 of the upper paper pass the bound to measurable pairs.

## 3. An explicit polynomial increase

Fix the last unit vector $e$ and put $\eta=\varepsilon/2$, $s=\min(t,\varepsilon/2)$. The constant background
$$
 A=I+\eta ee^\mathsf T,\qquad u_A(x)=\frac{1-|x|^2}{2(d+\eta)}
$$
has its unique maximum at zero. For $x=r\theta$, $z=x\cdot e$, $v=\theta\cdot e$ set
$$
 a=v(e-v\theta),\qquad b=\tfrac12(1-r^2)|a|^2,\qquad
 w=r^5(a+\eta b\theta).
$$
Here $a$ is tangent to the sphere and $|a|^2=v^2(1-v^2)\le1/4$. In Cartesian coordinates
$$
 w=r^4 z e-r^2 z^2 x+\tfrac{\eta}{2}(1-r^2)z^2(r^2-z^2)x .
$$
Take
$$
 H=4ww^\mathsf T,\qquad B=A+sH .
$$
We have $\|H(x)\|\le r^{10}(1+\eta^2(1-r^2)^2/16)\le1$ for $\eta\le1$, with equality at $r=1$, $v^2=1/2$. The last inequality uses $r^{10}\le r^2$ and $r^2(1-r^2)^2\le 1-r^2$. Hence all constraints hold and $\|B-A\|_\infty=s\ge t/2$. Notice $w\cdot x=\eta r^6 b$. This small nonzero radial component matters. An exactly tangential change would leave $u_A$ unchanged.

## 4. The first angular correction

Let $G_A(x)=G_A(0,x)$. Its fundamental solution is
$$
 \Phi_A(x)=(\det A)^{-1/2}\Phi(|A^{-1/2}x|),\qquad
 \Phi'(r)=-r^{1-d}/\omega_{d-1}.
$$
The formula includes $d=2$ with $\Phi(1)=0$ in that dimension. Write $G_A=\Phi_A-U_A$, where $U_A$ solves the homogeneous equation with boundary values $\Phi_A$.

For the projection $\Pi_\theta=I-\theta\theta^\mathsf T$, expansion of the explicit gradient of $\Phi_A$ gives
$$
 \Pi_\theta\nabla\Phi_A=
 \frac{r^{1-d}}{\omega_{d-1}}\left(\eta a+O_d(\eta^2)\right).
$$
On the boundary $\Phi_A$ is a constant plus $\eta v^2/(2\omega_{d-1})+O_d(\eta^2)$ in every fixed smooth norm. The harmonic extension of $v^2$ for the Laplacian is $z^2-r^2/d+1/d$. Therefore
$$
 \Pi_\theta\nabla U_A=\eta r a/\omega_{d-1}+O_d(\eta^2).
$$
Indeed the approximation by the same constant plus $\eta(z^2-r^2/d+1/d)/(2\omega_{d-1})$ has residual $O_d(\eta^2)$ in the $A$ equation and boundary error of the same order. The classical boundary Schauder estimate on the ball controls the gradient error uniformly. It follows that
$$
 \begin{aligned}
 \Pi_\theta\nabla G_A &=
 \frac{r^{1-d}}{\omega_{d-1}}\big(\eta(1-r^d)a+O_d(\eta^2)\big),\\
 \theta\cdot\nabla G_A &=
 \frac{r^{1-d}}{\omega_{d-1}}\big(-1+O_d(\eta)\big).
 \end{aligned}
$$
These remainders are uniform for $0<r\le1$. Consequently
$$
 w\cdot\nabla G_A
 =\frac{r^{6-d}}{\omega_{d-1}}
 \left[\eta\big((1-r^d)|a|^2-b\big)+O_d(\eta^2)\right],
 \qquad
 w\cdot\nabla u_A=-\frac{\eta r^6 b}{d+\eta}.
 \tag{1}
$$
The leading factors have opposite signs off the equator and axis in the interior because $1-r^d\ge1-r^2$.

## 5. A finite gain

The difference $u_B-u_A$ has zero boundary data and right side $s\operatorname{div}(H\nabla u_A)$ under the $B$ operator. The vector $H\nabla u_A$ is a fixed-degree polynomial of size $O_d(\eta)$ in every fixed smooth norm by $w\cdot x=\eta r^6 b$. Uniform boundary Schauder estimates give
$$
 \|\nabla(u_B-u_A)\|_\infty\le C_d s\eta .
$$
Using the $A$ operator for the same difference and evaluating at the origin gives
$$
 \begin{aligned}
 u_B(0)-u_A(0)&=-4s\int_B(w\cdot\nabla G_A)(w\cdot\nabla u_B)\\
 &=-4s\int_B(w\cdot\nabla G_A)(w\cdot\nabla u_A)+O_d(s^2\eta^2).
 \end{aligned}
$$
Here and in the integrals below $B$ as the domain denotes the unit ball. Formula (1) gives the error bound since $r^{6-d}|w|$ is integrable in dimension $d$. Substitution of (1) gives
$$
 u_B(0)-u_A(0)=s\eta^2\big(L_d+O_d(s+\eta)\big)
$$
with
$$
 \begin{aligned}
 L_d
 &=\frac4d\mathbb E[v^4(1-v^2)^2]
 \int_0^1 r^{11}\frac{1-r^2}{2}
 \left(1-r^d-\frac{1-r^2}{2}\right)\,dr\\
 &=\frac4d\,\frac{3(d-1)(d+1)}{d(d+2)(d+4)(d+6)}
 \left(\frac1{192}-\frac1{(d+12)(d+14)}\right)>0 .
 \end{aligned}
$$
The expectation uses normalized surface measure. Because the old maximizer is the origin, the displayed gain lower bounds $M(B)-M(A)$ even if the new maximizer moves. Finally $\eta=\varepsilon/2$ and $s\ge t/2$, giving the asserted order. $\square$

## 6. Exact finite contrasts in three dimensions

The same polynomial family admits a separate proof at finite contrast. Here choose $\eta$ and $s$ independently. The bound $0\le H\le I$ in §3 remains valid for $\eta\le4$ by the displayed inequality there. In particular $I\le A\le B\le (1+\eta+s)I$.

| $\eta$ | $s$ | Maximum allowed conductivity | Certified lower bound on $(M(B)/M(A)-1)\,10^6$ |
|---|---|---|---|
| $1/2$ | $1/2$ | $2$ | $12$ |
| $1$ | $1/2$ | $5/2$ | $38$ |
| $2$ | $1$ | $4$ | $92$ |

These lower bounds are in parts per million. They are for the continuum equations on a solid ball. No spatial discretization or asymptotic remainder estimate is used.

For the certificate write $L_A=-\operatorname{div}(A\nabla)$ and $D=\operatorname{div}(H\nabla)$. Put $u_0=u_A$ and solve $L_Au_j=D u_{j-1}$ with zero boundary for $j=1,2$. Both solutions are polynomials. To see this use functions $(1-r^2)P(|y|^2,z^2)$ with $P$ of total degree at most that of the right side in these two variables. Applying $L_A$ maps this space into the equal-dimensional space of those polynomials without the boundary factor. Dirichlet uniqueness gives injectivity and therefore invertibility. The code solves and checks both equations exactly.

Write $V=u_0+s u_1+s^2u_2$. Then $L_B V=1-s^3 D u_2$. For any $m\le0$ with $D u_2\ge m$ on the ball, the maximum principle gives
$$
 M(B)\ge u_B(0)\ge \frac{V(0)}{1-s^3m}.
$$
To certify $m$, write $X=|y|^2,Y=z^2,Z=1-X-Y$. Homogenize each monomial $X^iY^j$ of $D u_2$ by multiplying by $(X+Y+Z)^{n-i-j}$ with $n$ its polynomial degree plus ten. Divide each collected coefficient by the corresponding multinomial coefficient of degree $n$. The minimum of these quotients and zero is a lower bound, since the degree-$n$ Bernstein basis is nonnegative and sums to one. The script [finite_tensor.py](finite_tensor.py) implements these steps using the polynomial operations of [tensor_check.py](tensor_check.py). All three table inequalities are verified with rational arithmetic. The [printed values](finite_tensor.txt) are rounded for display.

## 7. Interpretation and checks

The improvement in conductivity is almost tangent to the original temperature level surfaces. A precisely chosen small radial component makes the two projected gradients oppose one another. The formula uses a single smooth background and a polynomial perturbation. No exponentially small length is needed. The leading coefficient here is for one design at one point. An experimentally measurable signal would require noise and fabrication estimates beyond the mathematical bounds.

Run **python3 -B tensor_check.py** for independent rational Dirichlet solves of the center expansion through order $s\eta^2$ in seven dimensions. Run **python3 -B finite_tensor.py** for the finite contrasts in §6. The proof uses the [companion annular estimates](upper.md), Green representation and the classical global Schauder estimate for smooth uniformly elliptic Dirichlet problems on the ball, as in Gilbarg and Trudinger, *Elliptic Partial Differential Equations of Second Order*, Chapter 6. The calculation is a proposed proof, with priority and independent review outstanding.
