# Which fundamental tones can a horn produce as its length varies?

## 1. A global inverse theorem

Consider the one-dimensional equation
$$
          -(A p')'=\lambda A p,\qquad 0<x<R,\qquad p(R)=0.
$$
Here $A(x)>0$ is area and wave speed is one. Use the natural condition at the left. More precisely take the infimum of $\int A|p'|^2/\int A|p|^2$ over nonzero, locally absolutely continuous functions of finite numerator and denominator vanishing at $R$. This specifies the endpoint convention even for singular horns. In regular examples the left end is closed, $p'(0)=0$. Denote the lowest eigenvalue by $\lambda(R)$ and its scaled value by $E(t)=R^2\lambda(R)$, where $t=\log R$.

**Proposed theorem.** Fix $b$ real or $+\infty$ and use the interval $t<b$. Let $X$ be real uniformly local $L^2$ and $Z$ uniformly local $H^2$, with norms the supremum of the corresponding norms on unit intervals contained in this half-line or line. Parameterize the area, up to overall scale, by
$$
 \log A(e^t)=\text{constant}+t+2\int_{t_0}^t r(s)\,ds.
$$
The fundamental eigenvalue map $r\mapsto E$ is a real analytic bijection, with real analytic inverse, between the following **open convex sets**.
$$
 \begin{aligned}
 \mathcal U&=\left\{r\in X:\ \int_s^t(1+r)\ge \delta(t-s)-C
                       \ \text{for all }s<t<b,\ \text{some }\delta>0, C<\infty\right\},\\
 \mathcal V&=\{E\in Z:\ \inf E>0,\quad \inf (2E-E')>0\}.
 \end{aligned}                                                     \tag{1}
$$
Primes on log-coordinate quantities denote derivatives with respect to that coordinate. Openness on the input side uses the bound $(1+t-s)\|\Delta r\|_X$ on the change of the integral. On the output side use the uniform one-dimensional Sobolev embedding. For fixed upper bounds on $\|E\|_Z$ and positive lower bounds in (1), the inverse is Lipschitz into $X$. The corresponding forward estimate holds with fixed bounds on $\|r\|_X,C,1/\delta$.

Thus every curve in (1) is attainable and uniquely determines the area ratios. Only one mode is used, measured at **all** truncation lengths. The theorem allows horns narrowing or widening without bound near zero. It makes no claim of physical manufacturability, applicability of a one-dimensional model to every such shape or robustness of numerical differentiation of raw measurements.

The proof combines four facts. A compact integral operator gives uniform spectral control. Removing its first spectral pole leaves a contracting evolution. That contraction makes the image relatively closed and the derivative bounded below everywhere. The derivative is onto at a cylinder, which propagates to the whole domain and makes the image open. This last step turns recovery into an existence theorem for prescribed data.

**Context.** The [Webster horn equation](https://euphonics.org/4-2-3-the-webster-horn-equation/) also arises in inverse problems using [entrance reflectance](https://pmc.ncbi.nlm.nih.gov/articles/PMC3316681/) or [scattering data](https://arxiv.org/abs/math-ph/0410003). [Recovering the density of a string from only lowest frequency data](https://doi.org/10.1137/140992059) varies added mass. The [first-zero formulation](https://arxiv.org/pdf/0710.3524#page=7) is particularly close to our changing-length experiment. See the accompanying [Dirichlet analysis](inverse.md) for that comparison. These distinctions do not establish priority.

## 2. A compact forward map

Put $x=e^s$, $f(s)=e^{-s/2}\sqrt{A(e^s)}p(e^s)$, $d=f'-rf$. Then
$$
 E(t)=\inf_{f(t)=0}\frac{\int_{-\infty}^t |d|^2\,ds}
                                 {\int_{-\infty}^t e^{2(s-t)}|f|^2\,ds}.
$$
For every $d\in L^2(-\infty,t)$, solving backwards gives $e^{s-t}f(s)=-(K_t d)(s)$ with integral kernel
$$
 K_t(s,a)=\mathbf1_{s<a<t}\exp\left(a-t-\int_s^a(1+r)\right).
$$
Conversely this gives all competitors. For the trace $f(t)=1$ the solution is $w_t-K_t d$ in the weighted coordinate, with $w_t(s)=\exp(-\int_s^t(1+r))$. Both kernels are square integrable by (1). The zero-trace energy space is complete in the norm of $d$, and its weighted image is dense since compactly supported smooth $f$ are allowed. We get
$$
                  E=\|K_t\|^{-2},\qquad H_t=K_tK_t^* .
$$
Here $H_t$ is the inverse in the weighted coordinate, a positive injective compact operator. Use eigenvalues $1/\rho_i$ in decreasing order and a real orthonormal eigenbasis $u_i$. Write $b_i=\langle w_t,u_i\rangle$. The top eigenvalue is simple with a positive eigenfunction. Indeed the kernel of $H_t$ is strictly positive almost everywhere, hence taking absolute value strictly improves a sign-changing maximizer. Positivity then follows from the equation, and orthogonality precludes a second maximizer.

Uniformly in $t$ and on the input classes of Section 1 we have
$$
 0<c\le E=\rho_1\le C_0,\qquad E/\rho_2\le1-c,\qquad
 b_1\ge c,\qquad \|w_t\|_2\le C_0 .                              \tag{2}
$$
Translate $t$ to zero and take a subsequence of any sequence of translated coefficients converging weakly in $L^2$ on compact intervals up to zero, by diagonal selection. Every interval integral converges. The limit satisfies the same growth bound, so dominated convergence gives convergence of $K_t$ in Hilbert–Schmidt norm and of $w_t$ in $L^2$. The nonzero simple top eigenvalue and positive overlap persist at the limit. This proves (2) and also continuity under translations.

## 3. Boundary response and regularity

For $f(t)=1$, the stationary equation of the quadratic functional with scaled spectral parameter $z$ reads
$$
   g=e^{s-t} f=w_t-K_t d,\qquad d=-zK_t^*g,\qquad
   g=(1-zH_t)^{-1}w_t .
$$
Consequently the response $m(t,z)=d(t)$ is
$$
          m(t,z)=-z\langle w_t,(1-zH_t)^{-1}w_t\rangle
                 =-z\sum_i\frac{\rho_i b_i^2}{\rho_i-z}.           \tag{3}
$$
Use bilinear continuation for complex variables. The endpoint value follows directly from the kernel of $K_t^*$. Locally the equations are
$$
   f'=rf+d,\qquad d'=-rd-z e^{2(s-t)} f .
$$
For fixed physical parameter $z e^{-2t}$, restricting a solution to a smaller endpoint preserves the interior equation and the integral condition on $d$. To justify a common left solution near any fixed pole, choose an earlier endpoint with physical first eigenvalue above the neighborhood by (2). Solve there with trace one, then extend by the two first-order equations. Extension preserves the integral condition by variation of constants. Every such left solution is a multiple of this one by the earlier resolvent. Its data are locally absolutely continuous in the endpoint and analytic in the parameter by iteration of the integral equation. Hence the ratio $d/f$ satisfies
$$
             m_t+2z m_z=-2r m-m^2-z                               \tag{4}
$$
almost everywhere off poles. Coefficients can be differentiated by integration on fixed local contours. The first pole is isolated uniformly by (2). Writing $m=A_1/(z-E)+B_1+\cdots$, the contour integrals of $m,zm$ give local absolute continuity of $A_1=E^2b_1^2$ and $E$. Comparing negative powers yields
$$
 A_1=2E-E',\qquad A_1'=A_1(2-2r-2B_1),\qquad
 q=A_1/E=2-E'/E,\quad q'/q=q-2r-2B_1 .                            \tag{5}
$$
In particular $q$ is uniformly positive and bounded. Equation (3) at the moving pole bounds $B_1$ uniformly by (2). Hence $q'\in X$, $E\in Z$ and $E\in\mathcal V$.

Here are details that ensure analyticity in the stated norms. The maps from $r$ to the translated $K_t,w_t$ are analytic in the supremum of their Hilbert–Schmidt and vector norms. Expand the exponential in the perturbation. On a sufficiently small complex ball the absolute series is dominated by a constant times the old exponential bound with $\delta$ replaced by $\delta/2$, since an interval integral of the perturbation grows at most linearly. This gives uniformly convergent power series on smaller balls. Use transpose in the complex extension. At each $t$ fix a circle about the original $E(t)$, of one small radius independent of $t$, separating it from zero and the other poles. On these circles the resolvents in (3) have a uniform bound by (2). Their Neumann series on a common ball therefore give analytic contour integrals in the supremum norm. This proves analyticity of $A_1,E$ by the residue and its first moment, and of $B_1$ by integrating $m(t,z)/(z-E(t))$ after updating the pole center in the denominator. Equations (5) give analytic first and second derivatives of $E$ in $X$ by multiplication with bounded coefficients. The closed graph of weak differentiation now gives analyticity into $Z$. All radii and norm estimates here depend only on the input bounds. The derivative bound integrated along segments gives the claimed forward Lipschitz estimate.

## 4. Controlling the inverse without knowing the area

Expand (3) at zero and remove the first pole as follows.
$$
 \begin{aligned}
 m&=-q\sum_{j\ge1}(1+y_j)(z/E)^j,\qquad
 y_j=\frac{E}{q}\sum_{i\ge2} b_i^2(E/\rho_i)^{j-1},\\
 Y_j&=\sum_{k\ge j} y_k,\qquad S=Y_1,\qquad B_1=q(1-S).
 \end{aligned}
$$
These nonnegative sequences decay exponentially by (2), uniformly for each input class. In particular (5) gives the exact reconstruction
$$
                r=q(S-1/2)-q'/(2q).                               \tag{6}
$$
The essential point is to bound $S$ using **only** the observations.

Put $d\tau=q\,dt$, $g=E/q^2$. Comparing Taylor coefficients in (4) gives, with $c_j=q(1+y_j)$,
$$
 c_j'=E\mathbf1_{j=1}-(2r+jq)c_j+\sum_{1\le i<j} c_i c_{j-i}.
$$
Insert (6), divide by $q^2$ and sum the resulting equations for $y_k$ over $k\ge j$. This gives
$$
 \frac{d Y_j}{d\tau}=g\mathbf1_{j=1}-(j+1)Y_j-3\sum_{k>j}Y_k
                    -S Y_j+\sum_{1\le i<j}y_i Y_{j-i}.             \tag{7}
$$
For example the unsummed linear terms are $-2Y_j-(j-1)y_j$. The quadratic terms are $-2S y_j+\sum_{i<j}y_i y_{j-i}$. Uniform summability of the resulting derivatives follows from exponential decay.

Denote the right side by $\mathcal F(Y,g)$. For two such vectors let $T=Y-\tilde Y$, $a_i=y_i+\tilde y_i$. The quadratic difference is
$-(\sum a_i)T_j+\sum_{i<j}a_i T_{j-i}$, as follows by subtracting the unsummed equations and summing. Its scalar product with $T$ is nonpositive by the norm bound on shifts and $a_i\ge0$. The linear difference has scalar product
$$
     -\sum_j(j-1/2)T_j^2-\tfrac32(\sum_j T_j)^2.
$$
In particular comparing to the zero vector with zero input gives
$\|Y\|_2\le2\sup g$ by integration from the infinite past. Here $\tau$ tends to minus infinity by (5) and the individual trajectory is bounded there by (2). At a zero of the norm one may regularize by $\sqrt{\|Y\|^2+\varepsilon^2}$ before integrating.

For an output class with the fixed bounds of Section 1, this controls $S$ and hence $\|r\|_X$ by (6). We next recover **uniform growth bounds** from this same information. From the first Taylor coefficient in (3),
$$
 J(t)=\int_{-\infty}^t\exp\left(-2\int_s^t(1+r)\right) ds
      =\|w_t\|^2= q(1+y_1)/E .
$$
Thus $0<c_1\le J\le C_1$ on the output class. Since $J'=1-2(1+r)J$,
$$
       2\int_s^t(1+r)=\int_s^t J^{-1}+\log J(s)-\log J(t)
                  \ge (t-s)/C_1-\log(C_1/c_1).
$$
This recovers a common input class. In particular (2) and the exponential decay are now uniform in terms of the output bounds alone.

Compare two outputs in that class at the same $t$. The evolution in this coordinate has right side $q\mathcal F(Y,g)$. Its difference consists of a contracting term at rate $q/2$ and forcing bounded in $\ell^2$ by
$$
         q|g-\tilde g|+|q-\tilde q|\,\|\mathcal F(\tilde Y,\tilde g)\|_2 .
$$
The field norm is uniformly bounded by the recovered exponential estimates. Both scalar differences are bounded by a constant times $\|E-\tilde E\|_Z$. Integration from the past proves the same bound for $|S-\tilde S|$. By (6) and the $X$ bound on differences of $q'$ we obtain
$$
                    \|r-\tilde r\|_X\le C_2\|E-\tilde E\|_Z .       \tag{8}
$$
This proves injectivity. The image is relatively closed in $\mathcal V$. Indeed a convergent sequence there has common output bounds, so its inputs are Cauchy in $X$. The recovered growth bounds pass to the limit, which belongs to $\mathcal U$. Forward continuity finishes this step.

## 5. Surjectivity at a cylinder

We show that the Fréchet derivative at $r=-1/2$ is an isomorphism from $X$ onto $Z$. The dependence of the energy domain on $r$ makes a formal derivative with $f$ fixed potentially invalid. Differentiate $K_t$ instead. For a ground mode write $w=e^{s-t}f=-K_t d$, $K_t^*w=-d/E$. For perturbation $h\in X$ put $\dot K(s,a)=-K_t(s,a)\int_s^a h$. Then
$$
    D E[h](t)=\frac{2E\langle w,\dot K d\rangle}{\|w\|_2^2}
             =-\frac{2\int_{-\infty}^t h(s)d(s)f(s)\,ds}{\|w\|_2^2}.
$$
The first equality follows by differentiating the simple eigenvalue of $K_t^* K_t$ and using $\|d\|^2=E\|w\|^2$. For the second, integrate first on $s<u<a$ using $K_t(s,a)=K_t(s,u)\exp(-\int_u^a r)$. The absolute integral is finite by the Hilbert–Schmidt estimate with $|h|$. At the cylinder put $x=e^{s-t}$, so the ground mode has $f=x^{-1/2}\cos(\pi x/2)$, $d=-(\pi/2)x^{1/2}\sin(\pi x/2)$ and $\|w\|^2=1/2$. Therefore
$$
      D E[h](t)=\int_0^\infty k(u)h(t-u)\,du,\qquad
          k(u)=\pi\sin(\pi e^{-u}).
$$
This is a past convolution, also meaningful on a left half-line.

Write $D_t$ for differentiation. Extend $k$ by zero on negative arguments. Since $k(0)=0$, $k'(0+)=\pi^2$,
$$
        (D_t+a)(D_t+1)k=\pi^2\delta_0+L_0+aL_1,
$$
where on $u>0$, $y=\pi e^{-u}$,
$$
        L_1=\pi(\sin y-y\cos y)>0,\qquad
        L_0=L_1'=-\pi y^2\sin y<0 .
$$
Both functions are integrable and zero on negative arguments. We have $\|L_0\|_1=\pi^2$. The right derivative at zero of $\|L_0+aL_1\|_1$ is $-\int_0^\infty L_1<0$ by dominated convergence. Choose small $a>0$ to get strict inequality $\|L_0+aL_1\|_1<\pi^2$.

Convolution with the right side is then invertible on $X$ by a Neumann series, since past translation has norm at most one and Minkowski bounds convolution. Meanwhile $(D_t+a)(D_t+1)$ is an isomorphism from $Z$ to $X$. Invert each first-order factor by past convolution with the decaying exponential of the corresponding rate. The equation supplies the next weak derivative, and any nonzero homogeneous solution grows exponentially towards the past. These distributional computations apply on either interval by testing on compact subintervals and using the exponential kernel bounds on the past. This proves the derivative assertion.

## 6. Continuation and consequences

Fix any input and follow the line from the cylinder to that input. The Fréchet derivatives vary continuously in operator norm. By (8) they are bounded below with one strictly positive bound along the segment. Indeed the continuous image of the compact path has common output bounds with room to spare, so (8) applies also to sufficiently small perturbations at every point. The invertible derivatives form an open set along the segment. They also form a closed set, since their inverse norms are bounded uniformly by the reciprocal lower bound, and any sufficiently close operator is invertible by the Neumann series. Section 5 therefore proves invertibility everywhere.

By the analytic inverse function theorem for Banach spaces the image is open. Section 4 showed relative closedness. Since $\mathcal V$ is connected and the image nonempty, the image equals $\mathcal V$. Injectivity identifies the analytic local inverses on overlaps. This proves the theorem.

The inverse is causal in length. Restricting the curve to any smaller interval of lengths determines $r$ there by the result with the corresponding finite $b$. For actual reconstruction (7) can be truncated by the projected algorithm of [Section 5 of the Dirichlet analysis](inverse.md). Here $g$ is uniformly Hölder of exponent $1/2$ by the $X$ bound on $q'$ and the time change. Thus in that proof the one-step time error is $O(h^{3/2})$ instead of $O(h^2)$, since all tail terms have uniformly summable first derivatives with polynomial weights. Summing gives $O(h^{1/2})$ in addition to the two exponentially small errors. Formula (6) needs only the weak second derivative of the measured $E$, which is already part of the assumed norm.

On the full line, translating the input translates the output. Thus constant scaled ground energy forces $r$ constant, or $A(x)$ proportional to $x^\alpha$ for a unique $\alpha>-1$. Conversely each constant $E>0$ occurs. For a periodic scaled curve of period $T$, $r$ has that period by uniqueness, so
$$
                  A(e^T x)=e^{T(1+2\bar r)}A(x)
$$
with $\bar r$ the period mean. A periodic tone pattern in log length need not give a periodic area. The [numerical example](horn-example.md) designs one such horn and checks its first mode by a separate shooting equation.
