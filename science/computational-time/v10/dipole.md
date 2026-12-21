# Separating geometry and potential with the ground mode alone

## 1. What to measure

A spherical cavity can have arbitrarily many low modes that give exactly the same measurements in different geometries, even as the radius varies. The [fixed-prefix example](../v9/balls.md) achieves this by adjusting a radial potential. Here we change the **shape** slightly and keep measuring only the lowest eigenvalue.

Take dimension $n\ge2$, smooth rotational metric $dx^2+f(x)^2 d\Omega^2$ and smooth radial potential $U(x)$. Distance to the center is $x$, the sphere is round of unit radius in $d\Omega^2$, $f$ extends smoothly and oddly through zero with $f'(0)=1$, and $f(x)>0$ away from zero. The potential extends smoothly and evenly. Let $Y$ be one real spherical harmonic of any fixed positive degree $\ell$, normalized to have spherical mean square one. For the Dirichlet operator $-\Delta_g+U$, record
$$
 \begin{aligned}
 \lambda(R)&=\lambda_1(\{x<R\}),\\
 J(R)&=\left.\frac{d^2}{d\epsilon^2}
     \lambda_1(\{x<R+\epsilon Y(\omega)\})\right|_{\epsilon=0}.
 \end{aligned}                                                       \tag{1}
$$
These are measurements in distance coordinates. The perturbation is a linear radial graph. A rigid translation or a volume-preserving correction would give different second-order data.

**Proposed uniqueness theorem.** These two scalar functions on $0<R<R_*$ determine $f,U$ on the same interval. The proof in Sections 2–3 uses neither the global surjectivity argument of the earlier release nor any repeated eigenvalue. In particular one may take the dipole $Y=\sqrt n\,\omega_1$.

**Proposed sharp stability theorem.** Put $L=\ell(\ell+n-2)$ and
$$
 a=f^{-2}-x^{-2},\quad w=(f/x)^{(n-1)/2},\quad
 Q=U+\frac{w''+(n-1)w'/x}{w},\qquad P=Q+L a .
$$
Fix $0<b<R_*$, an integer $p\ge3$, upper bounds on $\|Q\|_{C^p[0,b]},\|P\|_{C^p[0,b]}$, and a positive lower bound on $1+x^2a$. Let $c_n$ be the Euclidean unit ball ground eigenvalue. For two such models write $\Delta$ for their difference and set
$$
       \eta=\sup_{0<R\le b} (|\Delta\lambda(R)|+R^2|\Delta J(R)|).
$$
Take $\ell=1$ in dimensions $2$ through $6$, or $\ell=n+1$ in any dimension. Then for $0<\eta\le1$,
$$
 \|\Delta a\|_\infty+\|\Delta Q\|_\infty\le C\eta^{p/(p+3)},\qquad
 \|\Delta U\|_\infty\le C\eta^{(p-2)/(p+3)}.                       \tag{2}
$$
The constant depends only on the fixed bounds, $b,n,p,\ell$. The first estimate also controls $\Delta f$ in uniform norm. The exponents for $a,f,U$ cannot be increased in general, even for perturbations that vanish near the center. Section 8 treats scaled noise with a different regularity class. Sections 4–6 prove the estimates using the tail equations from [the horn analysis](../v9/horn.md). Section 7 gives matching counterexamples using local ordinary differential equations.

The input here is a pair of continuous-radius records including an actual shape derivative. Finite noisy measurements at a few radii and perturbation amplitudes call for a separate experimental error model.

## 2. Exact second variation

Let $u$ be the positive normalized ground eigenfunction on the ball and $c=u'(R)$. It is radial by simplicity. Let $v$ be the regular radial amplitude of degree $\ell$ at energy $\lambda(R)$, normalized to $v(R)=1$. It exists since that sector's ground energy is strictly above $\lambda(R)$ by the additional positive angular potential $L/f^2$. Write $H_g=(n-1)f'(R)/f(R)$.

One can differentiate the eigenproblem at fixed interior points. To justify this, use a smooth radial cutoff supported away from zero to pull the moving boundary back to a fixed one. The simple eigenpair varies smoothly by the implicit function theorem with normalization and elliptic regularity. Derivatives at fixed points have boundary traces obtained by the chain rule. The first variation with respect to $\epsilon$ vanishes by the zero mean of $Y$, since its boundary contribution is $-c^2\int Y\,dS$. The normalized eigenfunction derivative is $-c\,vY$ by its trace and orthogonality to $u$. Differentiating the moving zero trace a second time yields
$$
           \ddot u(R,\omega)=c\,\big(2v'(R)+H_g\big)Y(\omega)^2,
$$
since $u''(R)=-H_g c$. The fixed-interior equation is $(-\Delta_g+U-\lambda)\ddot u=Ju$. Green's identity and the radial variation $\lambda'(R)=-c^2|\partial B_R|$ give
$$
                \frac{J(R)}{-2\lambda'(R)}=v'(R)+H_g/2 .          \tag{3}
$$
The half factor matters because the graph in (1) has zero radial acceleration. For relevant background see the [first variation on manifolds](https://www.numdam.org/item/10.5802/aif.2438.pdf#page=5) and [shape Hessians on Euclidean balls](https://arxiv.org/pdf/1410.2586#page=11). We derive (3) to fix the observation convention. These references do not settle priority of the inverse results.

Multiplication by $w$ carries radial functions to the Euclidean radial problem with potential $Q$. In degree $\ell$, write $w v$ as a multiple of $x^\ell y$. Direct differentiation gives the Euclidean radial equation in dimension $d=n+2\ell$,
$$
          y''+\frac{d-1}{x}y'=(P(x)-z)y,\qquad
          y(0,z)=1,\quad y'(0,z)=0 .
$$
Use $z=\lambda(R)$. The regular solution is strictly positive up to $R$ because a first zero would give a degree-$\ell$ eigenvalue on a smaller ball, strictly above the original ground energy. The shift of dimension also follows by integrating the conjugation on compactly supported test functions and using point cutoffs in the energy norm, as in [the earlier ball proof](../v9/balls.md). The $(n-1)f'/2f$ term in (3) cancels the unknown logarithmic derivative of the conjugating factor. Thus
$$
           \frac{J(R)}{-2\lambda'(R)}=\frac{d-1}{2R}
                  +\frac{y'(R,\lambda(R))}{y(R,\lambda(R))}.         \tag{4}
$$
Crucially the shape data reveal the angular response at the **radial** energy, without searching for that angular sector's resonance.

## 3. An independent smooth uniqueness proof

Compare two models with identical data. For the radial problem let $m=n$, $V_i=Q_i$ and $y_i(x,z)$ be the corresponding regular solutions in dimension $m$. For the angular problem let $m=d$, $V_i=P_i$, with the analogous solutions. Write $z=\lambda(R)$, $K(R,x)=y_1(x,z)y_2(x,z)$ and $D_V=V_1-V_2$. In both problems the Wronskian gives
$$
          \int_0^R x^{m-1}K(R,x)D_V(x)\,dx=0.                     \tag{5}
$$
For the radial problem both endpoint values vanish. For the angular problem their logarithmic derivatives agree by (4). The kernel is positive on the open interval. Hence every Taylor coefficient of $D_V$ at zero vanishes. Otherwise its first nonzero coefficient would give a fixed strict sign on a small interval.

For the angular problem differentiate (5) once. For the radial problem differentiate it three times. There $K$ and $\partial_R K$ vanish on the diagonal, while
$$
       (\partial_R^2 K)(R,R)=2 y_1'(R,z)y_2'(R,z)>0 .
$$
Here partial derivatives act on the first argument only. The formula follows from differentiating $y_i(R,\lambda(R))=0$.

For clarity, for $j\le3$ we have $|\partial_R^j K|\le C R^{-j}$ on $0<x\le R\le b$. The scaled solutions $y_i(Rs,\lambda(R))$ solve the unit interval equation with potential $R^2V_i(Rs)$ and energy $R^2\lambda(R)$. The latter extends smoothly to $c_n$ by simplicity at the unit ball. The normalized solutions are smooth in $s,R$ including $R=0$, by the integral equation
$$
    y'(x)=x\int_0^1 t^{m-1}(V(xt)-z)y(xt)\,dt
$$
in scaled coordinates. Applying $\partial_R-(s/R)\partial_s$ repeatedly gives the stated bounds. At the diagonal, $K(R,R)$ in the angular problem and $R^2(\partial_R^2K)(R,R)$ in the radial problem have strictly positive limits by the strict angular gap and the nonzero derivative at the first zero.

After division by the endpoint coefficient each differentiated identity implies
$$
           |D_V(R)|\le \frac C R\int_0^R |D_V(x)|\,dx.
$$
The integral divided by $R^C$ is nonincreasing and tends to zero at zero by flatness. Thus $Q,P$ both agree. Their difference recovers $a$, which fixes $f=x(1+x^2a)^{-1/2}$ and then $U$. This proves smooth uniqueness in all dimensions for every positive harmonic degree.

## 4. Quantitative estimates and regularity at zero

Use $\mathcal D=R\partial_R$ and $\|h\|_k=\max_{j\le k}\|\mathcal D^j h\|_\infty$ on $(0,b]$. Let $\phi_m$ solve the free regular radial equation in dimension $m$ at energy $c_n$, with value one at zero. Define
$$
 \begin{aligned}
  \kappa&=(d-1)/2+\phi_d'(1)/\phi_d(1),\qquad
  H=\lambda-c_n/R^2,\\
  B&=\frac1R\left(\frac{J}{-2\lambda'}-\frac{\kappa}{R}\right),\qquad
  G=R^2J-4c_n\kappa/R^2.
 \end{aligned}
$$
Directly,
$$
       G=(4c_n-2R^2\mathcal D H)B-2\kappa\mathcal D H .            \tag{6}
$$
Under the hypotheses of (2) the following bounds are uniform:
$$
       \|H\|_{p+3}+\|B\|_{p+1}+\|G\|_{p+1}\le C,\qquad
                  -R^3\lambda'(R)\ge c>0 .                        \tag{7}
$$

Here are details of the gain of three derivatives in the first component. Fix $0<r\le b$, put $R=rs$ and work with $1/2\le s\le1$ in scaled coordinates. The potential $V(x)=r^2Q(rx)$ has ordinary $C^p$ norm at most $Cr^2$ on $[0,1]$. The scaled energy $z(s)=r^2\lambda(rs)$ is the first zero branch $u(s,z(s))=0$ of the regular solution in dimension $n$. Eigenvalues are bounded on this range by comparison with the free case. Both $u_x$ and $u_z$ are nonzero at the root by ordinary uniqueness and the differentiated Wronskian. Indeed $s^{n-1}u_x u_z=\int_0^s x^{n-1}u^2\,dx$ at the root. They are bounded away from zero uniformly by compactness of the scaled potentials in $C^0$ and continuous dependence. Likewise the scaled angular endpoint value is uniformly positive. The scaled angular gap is at least $L\inf(1+x^2a)$ in the original radial variable on the truncated range, by the pointwise comparison $r^2 L/f(rx)^2\ge L\inf(1+x^2a)$ for $x\le1$. This comparison persists in the limit by the flat conjugated forms.

The radial integral equation and its spectral derivatives give bounds for $u$ and any fixed number of $z$ derivatives. They are Lipschitz in the potential in $C^0$ on bounded sets by iteration or Gronwall. The equation on $[1/2,1]$ gives the same comparison in $C^{p+2}$ in space using the $C^p$ potential norm. Differentiating the zero condition twice gives
$$
  z'=-u_x/u_z,\qquad
  z''=\big[(n-1)u_x/s-2u_{xz}z'-u_{zz}(z')^2\big]/u_z .
$$
We used the boundary equation **before** taking further derivatives. The second formula can now be differentiated $p+1$ times, since it contains at most one explicit spatial derivative of $u$. By induction and comparison with the free problem,
$\|z(s)-c_n/s^2\|_{C^{p+3}[1/2,1]}\le Cr^2$. The zeroth-order comparison uses the variational bound. The same argument for the angular solution, without a zero-condition gain, gives its scaled endpoint logarithmic derivative minus the free one of order $O(r^2)$ in $C^{p+1}$. Dividing by the corresponding powers of $r$ in $H,B$ and using (6) proves (7). The derivative lower bound follows also from the first formula for $z'$.

**A center measurement.** For $\ell=1$, the regularized value $B(0)$ has a direct interpretation. Comparing the angular solution against the free one by the Wronskian, changing $x$ to $Rs$ and taking $R\downarrow0$ gives
$$
     B(0)=(P(0)-Q(0))
          \int_0^1 s^{d-1}\phi_d(s)^2/\phi_d(1)^2\,ds
        =\frac{n-1}{6}\,K_{\rm center}.
$$
Here $H(0)=Q(0)$ by comparison to the constant potential, and $a(0)=K_{\rm center}/3$ by $K_{\rm center}=\lim_{x\to0}-f''/f$. To see that the integral is $1/2$, write $h_m(s)=-s\phi_m'(s)/\phi_m(s)$. The free derivative relation $\phi_n'=-(c_n/n)s\phi_{n+2}$ gives $h_{n+2}(1)=n$ by the equation at the zero of $\phi_n$. The integral equals $h_d'(1)/(2c_n)$ by differentiating the free logarithmic derivative with respect to energy and using the Wronskian. The equation $s h_m'=c_n s^2-(m-2)h_m+h_m^2$ gives the value.

## 5. From the ground curve to the radial potential

We need the following strengthened estimate on a bounded interval:
$$
                 \|\Delta Q\|_\infty\le C\|\Delta H\|_3.            \tag{8}
$$
We use only Sections 2–4 of [the horn analysis](../v9/horn.md), supplemented by an exponentially weighted contraction. Add a common constant $C_0$ to make both $Q+C_0$ nonnegative. Let $v$ be the positive regular solution with potential $Q+C_0$ at energy zero. Its integral equation gives $1\le v\le C$ and bounded derivatives through order two. By the ground state substitution in [the ball proof](../v9/balls.md) the horn area is $R^{n-1}v^2$. With $t=\log R$, $\nu=(n-2)/2$ and $r=\nu+\mathcal D\log v$, we have
$$
         R^2(Q+C_0)=\mathcal D r+r^2-\nu^2,\qquad
         E=R^2(\lambda+C_0).
$$
The horn hypothesis holds uniformly since $r$ is bounded and nonnegative. Write $q=2-\mathcal D\log E$, $g=E/q^2$ and use the nonnegative tail vectors $Y$ there, with $y_i=Y_i-Y_{i+1}$, $S=Y_1$. We recall
$$
  \mathcal D Y=q\mathcal F(Y,g),\qquad
  r=q(S-1/2)-(\mathcal D q)/(2q).
$$
Here $\mathcal F$ is the right side of equation (7) in that proof. By its uniform spectral gap estimate the $Y_j$ and $\mathcal F_j$ decay uniformly exponentially. The quantities $q,E$ are bounded above and bounded away from zero, and (7) here controls their required derivatives.

Let $T=Y-\widetilde Y$, $A_i=y_i+\tilde y_i$. The difference field at common forcing has components
$$
  -(j+1)T_j-3\sum_{k>j}T_k
    -(\sum_i A_i)T_j+\sum_{i<j}A_i T_{j-i}.
$$
Take the scalar product after weighting both sides by $e^{\gamma j}$, where $\gamma>0$ is small. Put $Z_j=e^{\gamma j}T_j$. The first two terms contribute at most $-\sum_j(j-1/2)Z_j^2$ since the matrix $e^{-\gamma|j-k|}$ is positive semidefinite. For example it is the Gram matrix of unit vectors with coordinates $\sqrt{1-\rho^2}\rho^{j-i}\mathbf1_{i\le j}$ indexed by integers $i$, with $\rho=e^{-\gamma}$. The last two terms contribute at most
$\sum_i A_i(e^{\gamma i}-1)\|Z\|_2^2\le\|Z\|_2^2/4$
by uniform exponential decay and small $\gamma$. The residual forcing from $\Delta q,\Delta g$ has weighted norm at most $CR^2\|\Delta H\|_1$. Integrating the contracting norm inequality from $t=-\infty$ gives
$$
    \sum_j|T_j|\le C\|Z\|_2\le CR^2\|\Delta H\|_1 .
$$
The equation for $Y_1$ now gives the same bound for $|\mathcal D\Delta S|$. Since $\Delta q$ and its first two log derivatives are bounded pointwise by $CR^2\|\Delta H\|_3$, the formulas for $r$ and $Q$ prove (8). This step needs no assumption of a uniform inverse bound for differentiation of measured data.

## 6. Inverting the angular response at the radial energy

We show, for the degrees in (2),
$$
                \|\Delta P\|_\infty
                   \le C(\|\Delta B\|_1+\|\Delta H\|_1).            \tag{9}
$$
Write $K(R,x)=y_1(x,\lambda_1(R))y_2(x,\lambda_2(R))$ for the two regular solutions in dimension $d$ at their respective radial energies. Its diagonal is bounded below by (7) and its proof. The inhomogeneous Wronskian is
$$
 \int_0^R x^{d-1}K(R,x)\Delta P(x)\,dx
    =R^d K(R,R)\Delta B(R)+\Delta H(R)\int_0^R x^{d-1}K(R,x)\,dx .
$$
Differentiate in $R$ and divide by $R^{d-1}K(R,R)$. With $t=\log R$, $h(t)=\Delta P(e^t)$ we obtain
$$
 h(t)+\int_0^\infty k_R(u)h(t-u)\,du=F(t),\qquad
 k_R(u)=\frac{s^d R(\partial_R K)(R,Rs)}{K(R,R)},\quad s=e^{-u}.
$$
The derivative acts at fixed $x$ before setting $x=Rs$. The scaled estimates of Section 4 imply $|F|\le C(\|\Delta B\|_1+\|\Delta H\|_1)$ and
$$
 \left|k_R(u)-k(u)\right|\le C R^2 s^d,\qquad
       k(u)=\frac{-2s^{d+1}\phi_d(s)\phi_d'(s)}{\phi_d(1)^2}.
$$
Indeed $R\partial_R$ at fixed $x$ is the derivative in log scale at fixed $s$ minus $s\partial_s$. Equivalently, the fixed-$x$ derivative is given by the sensitivity of the scaled solution to energy times $R^3\lambda_i'(R)=-2c_n+O(R^2)$. The scaled sensitivity is within $O(R^2)$ of its free value uniformly by the integral equation.

**The free convolution.** The derivative relation for the free solutions makes $k$ a positive constant times $s^{d+2}\phi_d(s)\phi_{d+2}(s)$. Its logarithmic derivative in $u$ is
$$
                 -(d+2)+h_d(s)+h_{d+2}(s) .
$$
Both $h_m$ are increasing up to one, since $s h_m'=c_n s^2-(m-2)h_m+h_m^2$ and a first stationary point after the initial increase would have $h_m''=2c_n>0$. For a dipole $h_d(1)=n$ and $h_{d+2}(1)=n+2-c_n/n$ by the derivative relation. Thus this logarithmic derivative is uniformly negative if $c_n>n(n-2)$, in particular for $2\le n\le6$. Here is an elementary certificate. At energy $n(n-2)$ the regular power series in $s^2$ starts with $a_0=1$ and $a_j=-a_{j-1}n(n-2)/(2j(n+2j-2))$. Through degree five it is a lower bound by the alternating tail. Its Bernstein coefficients $\sum_{j\le i}a_j\binom{i}{j}/\binom{5}{j}$, $0\le i\le5$, are all at least $17/700$ for these five dimensions. Thus there is no zero through radius one at that energy.

For $\ell=n+1$, $d=3n+2$. The test function $1-s^2$ gives $c_n\le n(n+4)/2<d(d-4)/4$. The equation for $h_m$ prevents it reaching $m/2$ for $m=d,d+2$, since the derivative would be negative at first contact. Again the logarithmic derivative of $k$ is strictly negative.

Choose $\alpha>0$ with $k'+\alpha k\le0$ on $u>0$. Extend $k$ by zero to the left. For bounded functions on any left half-line the convolution $\delta_0+k$ has a uniformly bounded causal inverse. Indeed, applying the past convolution that represents $(\partial_t+\alpha)/(\partial_t+\alpha+k(0))$ gives
$$
  \delta_0+\big(\mathbf1_{u>0} e^{-(\alpha+k(0))u}\big)
                 *\big(\mathbf1_{u>0}(k'+\alpha k)\big).
$$
The multiplier itself is the identity minus $k(0)$ times that exponential convolution. The nonidentity term in the display has absolute integral at most $(k(0)-\alpha\int k)/(\alpha+k(0))<1$. Use the Neumann series. This argument asks for no derivative of $F$.

The $O(R^2)$ operator perturbation is absorbed on a sufficiently short initial interval of radii. On the remaining compact interval the past part is already bounded and the kernel is uniformly bounded, so the ordinary Volterra Gronwall estimate finishes (9).

**Concluding stability.** On a left half-line, interpolation between the supremum norm and bounded derivatives of order $m$ gives a bound $C\eta^{1-j/m}$ for differences of order $j<m$ with supremum discrepancy at most $\eta\le1$. Use backward finite differences exact on polynomials through degree $m-1$ with spacing $\eta^{1/m}$ and Taylor's remainder. By (6)–(7),
$$
 \|\Delta H\|_3\le C\eta^{p/(p+3)},\qquad
 \|\Delta B\|_1\le C(\|\Delta G\|_1+\|\Delta H\|_2)
                 \le C\big(\eta^{p/(p+1)}+\eta^{(p+1)/(p+3)}\big).
$$
Equations (8)–(9) now bound $\Delta Q,\Delta P,\Delta a$. The formula $w=(1+x^2a)^{-(n-1)/4}$ shows that the geometric contribution to $U$ is smooth in $x,a,\mathcal Da,\mathcal D^2 a$ as long as $1+x^2a$ stays positive. To see this use $(\mathcal D^2+(n-2)\mathcal D)w/(x^2w)$ and cancel the common $x^2$. Interpolate the log derivatives of $\Delta a$ against the $p$-th order bound. This proves (2).

## 7. Matching instabilities with identical shape response

Choose $0<a_0<b$ and a nonzero smooth bump $\psi$ supported strictly inside $(a_0,b)$. Start from $Q=P=0$ and take
$$
                  Q_h(x)=h^p\psi(x)\sin(x/h)
$$
for small $h>0$. Let $\lambda_h$ be its radial curve. Uniformly on $[a_0,b]$ we have
$$
 \|\lambda_h-\lambda_0\|_\infty=O(h^{p+3}),\qquad
 \|\lambda_h-\lambda_0\|_{C^j}=O(h^{p+3-j}),\quad 0\le j\le p+3.       \tag{10}
$$
Indeed, testing the two normalized radial ground states against one another expresses their eigenvalue difference times their overlap as the integral of $Q_h$ against their product times $x^{n-1}$. The overlap is bounded below by continuity from the free problem uniformly in $R\in[a_0,b]$. The product with the bump and weight has uniformly bounded derivatives through order three on $[a_0,R]$ by the scaled equation and the uniform $C^1$ potential bound. At $R$ the product and its first derivative vanish. Three integrations by parts give the stated bound including the remaining boundary term. Interpolate using Section 4 on the fixed annulus for all other derivatives. At smaller radii the two curves agree exactly.

We can keep the *raw* shape Hessian $J_0$ unchanged by tuning the effective angular potential $P_h$. On this annulus consider the equation
$$
       \frac{y'_P(R,\lambda(R))}{y_P(R,\lambda(R))}
          +\frac{d-1}{2R}+\frac{J_0(R)}{2\lambda'(R)}=0 .            \tag{11}
$$
Extend $P$ by zero before $a_0$. For any integer $k\ge0$ use the spaces of $C^k$ perturbations of $P$ and $C^{k+2}$ perturbations of $\lambda$ vanishing with all derivatives through those respective orders at $a_0$. The residual is a $C^{k+1}$ perturbation flat to order $k+1$ there. All these spaces are ordinary Banach spaces on a closed annulus. Near the free pair the map is continuously differentiable. Indeed the regular solution up to $a_0$ for each energy is free. On the annulus its first-order system has $C^k$ coefficients and depends smoothly on the potential, by iterated Volterra integration with the spectral parameter on a compact set. Spatial derivatives through order $k+1$ of the solution and derivative pair follow from the system, with arbitrarily many parameter derivatives. Evaluation along $\lambda(R)$ and division by nonvanishing traces preserve the stated regularity.

At the free pair the derivative in $P$ is
$$
   \dot P\longmapsto\int_{a_0}^R
     \frac{x^{d-1}\phi_d(x/R)^2}{R^{d-1}\phi_d(1)^2}\dot P(x)\,dx .
$$
This follows from the Wronskian. Its diagonal kernel is one. Differentiation gives identity plus a smooth Volterra operator, invertible by the iterated integral series with factorial bounds in $C^0$ and then by differentiation in $C^k$. The derivative traces at $a_0$ are preserved recursively. Thus the derivative is an isomorphism onto the specified residual space. The implicit function theorem at $k=p$ gives $P_h$ with $\|P_h\|_{C^p}=O(h)$ by (10). At $k=2$ the same solution satisfies $\|P_h\|_{C^2}=O(h^{p-1})$ by local uniqueness. This solution is smooth. Differentiating (11) once and using the radial equation expresses $P_h(R)$ in terms of the endpoint solution and its spectral derivative, each with one more spatial derivative than $P_h$. Bootstrap, noting that where $\lambda_h=\lambda_0$ initially the unique small solution is zero. The construction can be performed on a slightly larger annulus so that the outer endpoint is interior.

Now set $a_h=(P_h-Q_h)/L$ and recover $f_h,U_h$ from Section 1. These are admissible with common bounds. Formula (4) and (11) prove exact equality of the Hessians, and (10) bounds the data discrepancy by $Ch^{p+3}$. To bound $a_h$ from below, compare three consecutive points with alternating sine values $1,-1,1$ in a subinterval where $\psi$ is bounded away from zero. Their spacing is $\pi h$. The second difference of $Q_h$ has size at least $c h^p$, while that of $P_h$ is $O(h^{p+1})$ by its $C^2$ bound. Therefore both $\|a_h\|_\infty$ and $\|f_h-f_0\|_\infty$ are at least $c' h^p$. Finally the term containing $a_h''$ in $U_h$ has coefficient $(n-1)x^2/[4(1+x^2a_h)]$, bounded away from zero on this subinterval. At a sine peak $|a_h''|\ge c''h^{p-2}$, whereas all lower derivative contributions are $O(h^{p-1})$ on the annulus, using $\|P_h\|_{C^2}=O(h^{p-1})$. This proves the second lower bound in (2).

All of the construction on the observation interval is away from the center. Outside the interval the smooth profiles can be extended and then cut off to the free model farther out while retaining positivity of $f$. The data equality is asserted only through $b$. These are deterministic stability and instability statements.

## 8. Noise in scaled frequencies and a different regularity class

A second formulation compares directly with experiments measuring several low levels. Take a positive integer $m$, $A=f/x$ bounded below by a positive constant, and uniform bounds on $\|A\|_{C^{m+2}}$ and $\|U\|_{C^m}$. This gives uniform $C^m$ bounds on $Q,P$ by evenness and Taylor's integral formula at zero. Put
$$
       \epsilon=\sup_{0<R\le b}
           (R^2|\Delta\lambda(R)|+R^4|\Delta J(R)|).
$$
Assume the dipole in dimensions two or three, or $\ell=n+1$ in any dimension. For $0<\epsilon\le1$,
$$
 \|\Delta A^{(j)}\|_\infty\le C\epsilon^{(m+2-j)/(m+5)}
       \quad(0\le j\le m+1),\qquad
 \|\Delta U\|_\infty\le C\epsilon^{m/(m+5)}.                         \tag{12}
$$
These are ordinary derivatives in $x$. The exponents for $A,U$ are optimal by Section 7 with $p=m+2$, since those examples satisfy the new bounds and the discrepancies are supported away from zero on the tested interval. The angular-degree restriction here is a sufficient condition for this quantitative proof.

To prove (12) write $E=R^2(\lambda+C_0)$ as in Section 5 and $\bar B=R^2 B$. Section 4 applies with $m$ in place of $p$, as its derivative argument only needs a nonnegative number of spatial derivatives. Thus $E,R^4J$ have bounded log derivatives through orders $m+3,m+1$ respectively. By $R^4J=2(2E-\mathcal D E)(\kappa+\bar B)$ and interpolation,
$$
 \|\Delta\bar B\|_1
 \le C(\epsilon^{m/(m+1)}+\epsilon^{(m+1)/(m+3)})
 \le C\epsilon^{(m+2)/(m+5)}.
$$
Multiply the differentiated angular equation of Section 6 by $R^2$. The forcing is bounded by $C(\|\Delta\bar B\|_1+\|\Delta E\|_1)$, using $R^2\mathcal D h=(\mathcal D-2)(R^2 h)$. For the new unknown $R^2\Delta P$ the kernel is $e^{2u}k_R(u)$, with the same integrable error estimate using $s^{d-2}$ in place of $s^d$. The limiting kernel is still strictly decreasing at a uniform exponential rate. For the dipole this follows from $c_n>n^2$ in dimensions two and three. For $n=2$ use the free series $1-s^2+s^4/4-s^6/36+\cdots$ at energy four, positive through one by truncating after the displayed terms. For $n=3$ use $\pi^2>9$. For $\ell=n+1$, in the notation of Section 6, $h_j<(j-2)/2$ for $j=d,d+2$ by $c_n<(d-2)^2/4$. The same convolution inversion gives
$$
                \|R^2\Delta P\|_\infty\le C\epsilon^{(m+2)/(m+5)}.   \tag{13}
$$

It remains to estimate $\Delta(A^{-2})=R^2(\Delta P-\Delta Q)/L$. The radial term only needs to be bounded after smoothing. Write $\delta=\epsilon^{1/(m+5)}$ and smooth in log radius using a smooth past kernel supported on $(0,\delta)$ of mass one with vanishing moments of orders one through $m+1$. Such a signed kernel is obtained by dilation of a smooth positive weight inside $(0,1)$ times a polynomial, solving the moment equations by the positive definite Gram matrix. Its derivatives of order $j$ have integral norm $O(\delta^{-j})$.

As in Section 5, $\|\Delta q\|_\infty+\|\Delta S\|_\infty\le C\|\Delta E\|_1\le C\epsilon^{(m+2)/(m+3)}$. The same contraction proof applies without the $R^2$ factor in the forcing. Also $\|\Delta r\|_\infty\le C\epsilon^{(m+1)/(m+3)}$. In $\Delta(\mathcal D r)$ smooth the derivative of $\Delta(q(S-1/2))$ at cost $C\delta^{-1}\epsilon^{(m+2)/(m+3)}$. For $\mathcal D^2\Delta\log q$ use
$$
       \Delta\log q=-W\mathcal D\Delta\log E,\qquad
       W=\int_0^1 \frac{d\xi}{\xi q+(1-\xi)\tilde q}.
$$
Here $W,\mathcal D W$ are bounded. Move two derivatives onto the kernel, then integrate by parts once more against its product with $W$. The cost is $C\delta^{-3}\epsilon$. By the formula for $Q$ in Section 5 both the smoothed $R^2\Delta Q$ and hence, using (13), the smoothed $\Delta(A^{-2})$ are bounded by $C\delta^{m+2}$. The smoothing bias of the latter is at most $C\delta^{m+2}$ by its assumed spatial regularity and moment cancellation. This proves the bound for $\Delta A$. Ordinary interpolation on $[0,b]$ gives the derivatives in (12). Finally (8) with scaled data replaced by local interpolation would lose precision at zero. Instead use
$$
             \Delta Q=\Delta P-L\Delta a,\qquad
     \|\Delta a\|_\infty\le C\|\Delta(A^{-2})''\|_\infty
                           \le C\delta^m .
$$
For $R\ge\delta$, (13) gives $|\Delta P|\le C\delta^m$. Extend this to $R<\delta$ by interpolating $\Delta P$ at the $m$ points $\delta,2\delta,\ldots,m\delta$ with a degree $m-1$ polynomial. Its order-$m$ remainder is $O(\delta^m)$ by the common $C^m$ bound. One can assume $m\delta<b$, increasing the constant for larger errors. Thus $\Delta Q$ has this bound globally. Since $w=A^{(n-1)/2}$ has zero derivative at zero, $\Delta(w'/x)$ is controlled by $\|\Delta w''\|_\infty$. Recovering $U$ gives (12).

## 9. Checks

The [diagnostic](dipole_check.py) verifies the small-dimension Bernstein certificates in rational arithmetic and uses two separate calculations of the dipole Hessian. It also checks the center coefficient and an oscillatory loss of three derivatives. For the family $f=x/\sqrt{1+kx^2}$, $U=3k/(1+kx^2)^2$ in dimension three, the angular equation in degree $j$ has constant effective potential $j(j+1)k$. We compare (4) with a second difference of lowest spectral roots under a perturbed radial graph. The code projects a nine-mode expansion of regular solutions on the perturbed boundary using Gauss–Legendre quadrature. Six tests gave discrepancies below $10^{-8}$ in $R^4J$. These are finite checks, independent of the existence argument for $P_h$ in Section 7.
