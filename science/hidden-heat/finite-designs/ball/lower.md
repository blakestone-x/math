# How large a positive peak change can be forced on a ball?

**27 December 2026 · Working proof.** This is a quantitative lower construction for the [small-contrast sign problem](../../geometric-bounds/local-increase.md). It treats a fully cooled unit ball, unit generation throughout the volume and time-independent scalar conductivity. A conductivity increase at one end of a short axis raises the temperature at the other end. The proof uses a finite change of conductivity, with estimates for both its size and its support. The [upper estimate](upper.md) gives the matching order for the logarithm.

## 1. The result

Let $d\ge 2$, let $B$ be the unit ball in $\mathbb R^d$, and write

$$
 -\operatorname{div}(k\nabla u_k)=1,\qquad u_k|_{\partial B}=0,\qquad M(k)=\max_B u_k .
$$

For $0<\varepsilon<1$ put
$$
 R_d(\varepsilon)=
 \sup_{1\le k\le l\le 1+\varepsilon}\big(M(l)-M(k)\big),
$$
where both conductivities are smooth on the closed ball. Use normalized surface measure for the spherical expectation below. Let $T$ be the last coordinate of a uniform point on the unit sphere. Define
$$
 C_d^*=\frac{2}{d\,\mathbb E[(dT^2-1)_+]}.
$$

**Theorem.** For every $C>C_d^*$ and all sufficiently small $\varepsilon>0$ there are such pairs with
$$
 M(l)-M(k)\ge e^{-C/\varepsilon},\qquad
 \max(\|\nabla k\|_\infty,\|\nabla l\|_\infty)\le e^{C/(2\varepsilon)} .
$$
In fact one smooth background $k$ and one nonnegative smooth function $\psi$ with maximum one, supported in a small cylinder, work simultaneously for every amplitude $0<\tau\le\varepsilon$. For $l_\tau=k+\tau\psi$,
$$
 1\le k\le l_\tau\le 1+\varepsilon,\qquad
 M(l_\tau)-M(k)\ge \frac{\tau}{\varepsilon}\,e^{-C/\varepsilon}
$$
with the same gradient bound. This includes perturbations reaching the full available contrast at one point. In particular
$$
 \limsup_{\varepsilon\downarrow0}\varepsilon\log\frac{1}{R_d(\varepsilon)}
 \le C_d^* .
$$
We have $C_2^*=\pi$ and $C_3^*=\sqrt3$. This bounds the exponential constant from one side. Nothing here proves those constants optimal. Since $M(k)$ stays between fixed positive constants, the same logarithmic conclusion holds for relative peak excess. For example the energy comparison against $k=2$ bounds the mean below, while the zero-boundary Sobolev truncation estimate bounds the maximum above.

The [tensor comparison](tensors.md) gives a different rate when direction-dependent conductivities are allowed. The estimates here concern an ideal mathematical model. The support is exponentially small in inverse contrast and the lower bound can be much too small for observation. No uniform fabrication scale or readout accuracy is assumed.

## 2. An explicit temperature profile

Let $x=(y,z)$ with $y\in\mathbb R^{d-1}$ and $r=|x|$. Write $e$ for the last unit vector and
$$
 P(x)=z^2-\frac{|y|^2}{d-1},\qquad p(t)=\frac{dt^2-1}{d-1}.
$$
Thus $P$ is harmonic and $P(x)=r^2p(z/r)$. Choose an even polynomial $F:[-1,1]\longrightarrow[0,1]$ with positive projection onto $p$. Write its restriction to the sphere in spherical harmonics, with $F_j$ homogeneous harmonic polynomials of degree $j$ evaluated on the sphere,
$$
 F(\theta_d)=F_0+f_2p(\theta_d)+\sum_{j=4,6,\ldots}F_j(\theta),\qquad
 f_2=\frac{\mathbb E[F(T)p(T)]}{\mathbb E[p(T)^2]} .
$$
The sum is finite. Each term is invariant under rotations and reflections of the first $d-1$ coordinates and under $z\mapsto-z$, by uniqueness of the spherical harmonic projection. Fix $0<\sigma<1$, put $\lambda=\sigma\varepsilon$ and define
$$
 A=f_2/(d+2)>0,\quad q=(1+\lambda F_0)/(2d),\quad
 H_j=F_j/((j-2)(j+d)),\quad H=\sum_{j\ge4}H_j .
$$
Constants in the proof may depend on $d,F,\sigma$. They are independent of $\varepsilon$.

The zero-boundary solution of $-\Delta v=1+\lambda F(z/r)$ is
$$
 v(x)=q(1-r^2)+\lambda A P(x)\log(1/r)
       +\lambda r^2 H(x/r)-\lambda\sum_{j\ge4}H_j(x).
 \tag{1}
$$
Here $v(0)=q$. Indeed $-\Delta(P\log(1/r))=(d+2)p(z/r)$ and $-\Delta(r^2H_j(x/r))=(j-2)(j+d)H_j(x/r)$. The gradient is $O(r(1+\lambda|\log r|))$ at zero, so no point source enters. The resonance at degree two is the source of the small length scale.

### Location and height

Define the reference scale and point by
$$
 \rho=\exp\left(-\frac{q}{\lambda A}+\frac{H(e)}A-\frac12\right),
 \qquad x_*=\rho e .
$$
Then $\log(1/\rho)=1/(2d\sigma A\varepsilon)+O(1)$. On the axis the extension (1) gives
$$
 v(re)-q=\lambda A r^2\left(\frac12+\log(\rho/r)\right)+O(\lambda r^4).
$$
In particular the value at $x_*$ is above $q$ for small $\varepsilon$. Any point with $v(x)>q$ must satisfy $q\le\lambda A\log(1/r)+O(\lambda)$, hence $r\le C_0\rho$. For these radii the maximum on each sphere is axial. Indeed $1-p(t)=d(1-t^2)/(d-1)$, and the angular differences of $H$ and each $H_j$ from their axial values are bounded by a fixed constant times $1-t^2$ by even polynomial symmetry. The positive coefficient $\lambda A\log(1/r)$ of $p$ dominates the remaining angular terms. The function $r^2(1/2+\log(\rho/r))$ attains its maximum at $\rho$. Consequently
$$
 0\le \max v-v(x_*)\le C\lambda\rho^4 .
 \tag{2}
$$

### A region of opposite gradients

On the short cylinder
$$
 E=\left\{ |y|\le b\sqrt\varepsilon\,\rho,\quad
                -3\rho/5\le z\le-2\rho/5\right\}
$$
take $b>0$ small, depending only on the fixed data. Along the negative axis in this interval,
$$
 \partial_z v(0,z)=2\lambda A z\log(\rho/|z|)+O(\lambda\rho^3)
 \le -c\varepsilon\rho .
$$
The Hessian is bounded uniformly there and throughout $E$. The third derivatives on this cylinder are $O(1/\rho)$ by (1). Transverse symmetry and Taylor expansion therefore give, reducing $b$ if necessary,
$$
 \partial_z v(y,z)\le -c_1\varepsilon\rho,\qquad
 |\nabla_y v(y,z)|\le C|y| .
 \tag{3}
$$
For the Dirichlet Green function $G_0$ of $-\Delta$ with pole $x_*$ the gradient at $x\in E$ is
$$
 \nabla_x G_0(x_*,x)=\frac{x_*-x}{|\mathbb S^{d-1}|\,|x-x_*|^d}+O(\rho).
$$
This follows from the ball's explicit image formula, including its logarithmic version in $d=2$. Its last component is at least $c\rho^{1-d}$ and the transverse part is $O(|y|\rho^{-d}+\rho)$. Thus with $b$ sufficiently small,
$$
 \nabla_x G_0(x_*,x)\cdot\nabla v(x)
 \le -c_2\varepsilon\rho^{2-d}\qquad(x\in E).
 \tag{4}
$$
The inequality remains valid with a pole $X=(Y,Z)$ in place of $x_*$ whenever $Z/\rho\to1$ and $|Y|=o(\sqrt\varepsilon\,\rho)$. Indeed this changes the transverse estimate to $O((|y|+|Y|)\rho^{-d}+\rho)$ while preserving the axial lower bound. The point of a cylinder is to retain volume of order $\rho^d\varepsilon^{(d-1)/2}$ while allowing a transverse gradient larger than the axial one.

## 3. Regularization at the origin

We want a smooth profile with bounded Hessian to control the forward flow. Choose $h=\rho\,\varepsilon^{d+3}$ and a smooth cutoff $0\le\chi\le1$ vanishing on $[0,1]$ and equal to one on $[2,\infty)$. Let $v_h$ solve
$$
 -\Delta v_h=1+\lambda \chi(r/h) F(z/r)=:f_h,\qquad v_h|_{\partial B}=0 .
$$
The difference in sources is bounded by $\lambda$ and supported in $B_{2h}$. Integration against the free Dirichlet Green kernel and its gradient gives
$$
 \|v_h-v\|_\infty\le C\lambda h^2(1+|\log h|),\qquad
 \|\nabla(v_h-v)\|_\infty\le C\lambda h .
 \tag{5}
$$
For the first bound integrate $C|x-z|^{2-d}$ in $d>2$ or $C\log(2/|x-z|)$ in dimension two. For the second integrate $C|x-z|^{1-d}$. These bounds follow directly from the ball formulas. In particular (3) and (4) still hold for $v_h$, with adjusted constants. Also (2) now yields
$$
 0\le \max v_h-v_h(x_*)=o\big(\varepsilon^{(d+3)/2}\rho^2\big).
 \tag{6}
$$

### A one-sided Hessian bound

Although $\|\nabla f_h\|_\infty\le C\lambda/h$ is large, the largest eigenvalue of $D^2v_h$ is at most $C\varepsilon(1+|\log\varepsilon|)$. To see this, for $r\ge 4h$ the Hessian error in replacing $v_h$ by $v$ is $O(\lambda)$, by integrating the second derivative of the kernel off the support of the source difference. Equation (1) gives there
$$
 D^2v_h=-2q I+\lambda A D^2P\,\log(1/r)+O(\lambda).
$$
For $r\le4h$ the same formula holds with $\log(1/h)$ in place of $\log(1/r)$. Indeed on $B_{8h}$ subtract $q(1-r^2)+\lambda A P(x)\log(1/h)$ from $v_h$. Subtract also the constant $(v_h-v)(0)$, harmless for the Hessian. The remaining function has boundary values $O(\lambda h^2)$ on $\partial B_{8h}$ by (1) and the second estimate in (5). The rescaled source after subtraction and division of the remainder by $\lambda h^2$, with spatial variable $x/h$, is bounded with bounded first derivative. The maximum principle and interior estimates for the Poisson equation bound the rescaled Hessian on $B_4$. This proves the core formula.

The largest eigenvalue of $D^2P$ is two. The asserted bound follows since
$$
 -2q+2\lambda A\log(1/h)
 =O(\varepsilon(1+|\log\varepsilon|)).
$$
The absolute Hessian is uniformly bounded too. In particular the transverse estimate in (3) for $v_h$ follows by symmetry. The one-sided bound controls stretching of the flow.

## 4. A conductivity giving that profile

Use the forward gradient flow $\dot X_t=\nabla v_h(X_t)$ starting at $x\in B$. It exists for all positive time, since $v_h$ increases along the orbit and the initial positive superlevel set is compact in the interior. Define
$$
 J_t(x)=\det DX_t(x)=\exp\left(-\int_0^t f_h(X_s(x))\,ds\right),\qquad
 a(x)=\int_0^\infty J_t(x)\,dt .
$$
Then $1/(1+\lambda)\le a\le1$ and the Jacobian composition rule gives
$$
 a(X_t(x))J_t(x)=a(x)-\int_0^tJ_s(x)\,ds.
$$
Integrate against a compactly supported test function, change variables on the left and differentiate at time zero. This yields $-\operatorname{div}(a\nabla v_h)=1$. This realization is the gradient-flow argument of the preceding sign paper.

For sufficiently small $\varepsilon$, the largest Hessian eigenvalue is at most $1/2$, whence
$$
 |X_t(x)-X_t(y)|\le e^{t/2}|x-y|.
$$
The line segment between the two trajectories lies in the ball. The bound follows by differentiating the squared distance. Since $f_h\ge1$, the difference of the two Jacobians is bounded by
$$
 e^{-t}\|\nabla f_h\|_\infty |x-y|\int_0^t e^{s/2}\,ds .
$$
Integration gives $\operatorname{Lip}(a)\le C\lambda/h$. In particular $a$ extends continuously to the closed ball. Put
$$
 k=(1+\lambda)a,\qquad u_k=v_h/(1+\lambda).
$$
Now $1\le k\le1+\lambda$, leaving a fixed fraction of the allowed contrast available for a local increase.


### Preserving a point at the minimum conductivity

We use polynomials with $F(1)=1$, as in §6. Then $k(x_c)=1$ at $x_c=-\rho e/2$. Indeed the forward orbit of $x_c$ stays on the axis by symmetry. Its starting temperature exceeds $q+c\lambda\rho^2$ by (1) and (5), while on $r\le2h$ the temperature is at most $q+o(\lambda\rho^2)$. Thus it stays outside the cutoff core. Along that orbit $f_h=1+\lambda$, which gives the asserted equality by the Jacobian integral. This also holds at $-x_c$.

Extend $k$ by composition with nearest-point projection onto the closed ball and convolve with smooth radial approximate identities of radius $\delta$. Inside balls of radius $2\delta$ about $\pm x_c$ smoothly interpolate the results to one by multiplying their excess over one by a radial cutoff, zero at distance at most $\delta$ and one from $2\delta$ on. The cutoff gradient is bounded by $C/\delta$ while the excess in these balls is at most $3\delta\operatorname{Lip}(k)$. The resulting $k_\delta$ therefore takes values in $[1,1+\lambda]$, is symmetric under axial reflection, equals one at $x_c$, converges uniformly to $k$, and has Lipschitz constant at most $C\lambda/h$.

For fixed $\varepsilon$ the temperatures converge in $W^{1,2d}$ and uniformly. Subtraction gives vector forcing $(k_\delta-k)\nabla u_k$ tending to zero in $L^{2d}$. The ordinary gradient estimate for the Dirichlet Laplacian applied to the difference allows the term with $k_\delta-1$ to be absorbed for small $\varepsilon$ at this fixed exponent. Then use Sobolev embedding. Choose $\delta$ sufficiently small for each $\varepsilon$ to make
$$
 \|u_{k_\delta}-u_k\|_\infty\le\varepsilon^2\rho^2,\qquad
 \|\nabla(u_{k_\delta}-u_k)\|_2\le\varepsilon^2\rho\,|E|^{1/2}.
$$

Let $X=(Y,Z)$ be a maximizer of $u_{k_\delta}$ with $Z\ge0$, using symmetry. Then $Z/\rho\to1$ and $|Y|=o(\sqrt\varepsilon\,\rho)$. To see this, (5) and the uniform approximation imply $v(X)\ge v(x_*)-o(\lambda\rho^2)>q$. Thus $|X|\le C_0\rho$. The axis gives the largest value at that radius. Its normalized height above $q$, after division by $\lambda A\rho^2$, is $s^2(1/2+\log(1/s))+o(1)$ uniformly in $s=|X|/\rho\le C_0$, with the continuous extension at $s=0$. This function has a unique maximum at one, so $s\to1$. At these radii the angular loss from the axis is at least $c|Y|^2$ by the comparison before (2), hence $|Y|^2=o(\lambda\rho^2)$. The pole version of (4) therefore holds for $X$.

## 5. A quantitative finite increase

Choose a smooth cutoff $\xi$ supported in $E$, bounded between zero and one and identically one on a subcylinder about $x_c$ of comparable volume. Rescaling a fixed function gives $\|\nabla\xi\|_\infty\le C/(\rho\sqrt\varepsilon)$. Define
$$
 \psi=\xi\frac{1+\varepsilon-k_\delta}{\varepsilon},\qquad
 l=k_\delta+\tau\psi,\qquad 0<\tau\le\varepsilon.
$$
Then $(1-\sigma)\xi\le\psi\le\xi$, $\psi(x_c)=1$ and $l\le1+\varepsilon$. Both gradient bounds are at most $C\varepsilon/h$, since $\varepsilon\|\nabla\xi\|_\infty\le C\sqrt\varepsilon/\rho$.

The exact finite difference at the actual old maximizer is
$$
 u_l(X)-u_{k_\delta}(X)=
 -\tau\int_E \psi(x)\,\nabla_x G_l(X,x)\cdot\nabla u_{k_\delta}(x)\,dx .
 \tag{7}
$$
Here $G_l$ is the Green function of the **increased** conductivity. This identity follows by subtracting the two weak equations and testing with the new Green function. Equivalently one may first test with a regularized pole supported away from $E$ and pass to the limit.

We only need a fixed-exponent perturbation estimate. For $p=2d$ and $s>0$,
$$
 \|\nabla(G_l-G_0)\|_{L^p(B\cap\{s<|x-X|<2s\})}
 \le C\varepsilon s^{1-d+d/p}.
 \tag{8}
$$
For completeness, write $\mathcal T=\nabla(-\Delta_D)^{-1}\operatorname{div}$ on the ball. Thus $\mathcal T=-T$ in the notation of the [upper estimate](upper.md). The ordinary Dirichlet $W^{1,p}$ estimate gives its boundedness on $L^p$, and off the diagonal the kernel is bounded by $C|x-y|^{-d}$ from the explicit formula. Both facts are also covered by the companion annular estimate. On the norm
$$
 \|w\|_{\mathcal X}=\sup_{s>0}s^{d-1-d/p}\|w\|_{L^p(B\cap\{s<|x-X|<2s\})}
$$
the operator is bounded. Indeed on the output annulus use the $L^p$ bound for inputs at distances in $[s/2,4s]$. Each input annulus at scale $t$ has $L^1$ mass at most $C t\|w\|_{\mathcal X}$ by Hölder. Summing the inner dyadic scales costs $C s^{-d}\sum_{t\le s/2}t\|w\|_{\mathcal X}$ pointwise. For outer dyadic scales the cost is $C\sum_{t\ge4s}t^{1-d}\|w\|_{\mathcal X}$. Both are bounded by $C s^{1-d}\|w\|_{\mathcal X}$.

For a smooth nonnegative unit-mass mollifier of radius $\delta$ centered at $X$, bounded by $C\delta^{-d}$, the free gradient has bounded $\mathcal X$ norm uniformly by the explicit kernel. The gradient with coefficient $l$ equals this free gradient plus $\mathcal T$ applied to $(l-1)$ times the new gradient. Absorbing $C\varepsilon$ first bounds the new gradient in $\mathcal X$, then gives the difference estimate. The regularized solutions belong to $W^{1,p}$ for fixed $\delta$, since the coefficient is Lipschitz and positive. Passing to the pole gives (8), or one can use the regularized bound directly in (7).

First replace $\nabla u_{k_\delta}$ by $\nabla v_h/(1+\lambda)$ on the right of (7). With the free Green function this contributes at least $c\tau\varepsilon\rho^{2-d}|E|$ by (4), (5) and the pole comparison. Meanwhile $|\nabla v_h|\le C\sqrt{\varepsilon}\rho$ on $E$. By (8) with $s=\rho$ and Hölder, the ratio of the error from replacing the Green function to the free contribution is bounded by
$$
 C\sqrt{\varepsilon}\left(\frac{\rho^d}{|E|}\right)^{1/p}
 \le C\varepsilon^{\,1/2-(d-1)/(2p)}=o(1).
$$
In particular $\|\nabla G_l(X,\cdot)\|_{L^2(E)}\le C \rho^{1-d}|E|^{1/2}$ by (8) and the free bound. Thus the initial temperature gradient replacement costs at most $C\tau\varepsilon^2\rho^{2-d}|E|$ by Cauchy–Schwarz. These bounds are uniform over $\tau$. Comparing the new maximum with the value at $X$ now gives
$$
 M(l)-M(k_\delta)\ge c\tau\varepsilon^{(d+1)/2}\rho^2 .
 \tag{9}
$$
The temperature integral strictly decreases by the energy variational principle. For smooth coefficients the equation precludes a zero gradient throughout the open region where the conductivities differ.

## 6. Choosing the angular profile

It remains to optimize the rate in this family. Spherical symmetry gives
$$
 \mathbb E[T^2]=1/d,\qquad \mathbb E[T^4]=3/(d(d+2)),\qquad
 \mathbb E[p(T)^2]=\frac{2}{(d-1)(d+2)}.
$$
Consequently $A=\tfrac12\mathbb E[F(T)(dT^2-1)]$. The supremum over the allowed polynomials is $\tfrac12\mathbb E[(dT^2-1)_+]$. Indeed approximate $\mathbf 1_{T^2>1/d}$ by the binomial tails
$$
 F_N(t)=\sum_{j>N/d}\binom Nj t^{2j}(1-t^2)^{N-j}.
$$
These polynomials lie in $[0,1]$ and converge away from the two cutoff points by the law of large numbers. Dominated convergence suffices.

For a fixed choice with $A>0$, at full amplitude $\tau=\varepsilon$, estimates (9) and $\operatorname{Lip}k_\delta,\operatorname{Lip}l\le C\varepsilon/h$ imply
$$
 \limsup_{\varepsilon\downarrow0}\varepsilon
 \log\frac{1}{M(l)-M(k_\delta)}\le\frac1{d\sigma A},\qquad
 \limsup_{\varepsilon\downarrow0}\varepsilon
 \log\max(\operatorname{Lip}k_\delta,\operatorname{Lip}l)\le\frac1{2d\sigma A}.
$$
Given a target $C>C_d^*$ first fix $\sigma<1$ close enough to one and a finite $N$ large enough that $1/(d\sigma A)<C$. Only then take $\varepsilon$ small. The same choice proves the uniform result for smaller amplitudes by the factor $\tau/\varepsilon$ in (9). This proves the theorem. In dimension two $2T^2-1$ has the distribution of the cosine of a uniform angle. In dimension three $T$ is uniform on $[-1,1]$ and the positive-part expectation is $2/(3\sqrt3)$. $\square$

### Checks, inputs and limits

The analytic argument uses the standard harmonic expansion on the sphere, the Dirichlet Green representation, the ordinary Dirichlet $W^{1,p}$ estimate for the Laplacian on a ball, and classical interior regularity. The Jacobian realization in §4 comes from the [prior note](../../geometric-bounds/local-increase.md). For background on a related realization problem with zero divergence, see M. Briane, [Isotropic realizability of electric fields around critical points](https://arxiv.org/abs/1306.0236). The argument here needs the nonzero volume source.

Run **python3 -B lower_check.py** in this directory to check the polynomial rates and an axial instance of (1)–(4) using the standard library. The script verifies algebra and a numerical profile. It cannot establish the uniform estimates or replace review of the proof. The rate constant is an upper bound on the logarithmic cost in this construction. An exact leading constant for optimal ordered conductivities remains open.

