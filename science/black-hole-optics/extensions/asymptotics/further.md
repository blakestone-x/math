# Which information about the asymptotic end is essential?

This note extends the two-sequence argument in *What light cannot tell us about a black hole*. The data are ideal scattering data of free test fields on fixed four-dimensional static spherical exteriors. The geometry is smooth, the horizon is regular and nondegenerate, and time is normalized at infinity. We use signature $(-+++)$ and $G=c=1$. The results below are mathematical claims for independent review.

**Result 1.** A common metric near infinity suffices for recovery from two frequency sequences. The common end may contain matter at arbitrarily large radii. Finite positive ADM mass and the radial dominant energy condition suffice for the required tail estimates.

**Result 2.** With an unspecified end, a continuum of distinct exteriors obeying the full dominant energy condition have exactly the same Maxwell scattering in all angular modes and the same complex minimally coupled scalar monopole transmission at every positive frequency. They even have the same ADM mass, horizon area and surface gravity.

**Measurement convention.** In Result 2 the Maxwell data are the scattering amplitudes for the two-form at infinity, with the common time $t$ and tortoise phase convention, no incident field from a past horizon, and no interaction between the matter and the test field. In four dimensions the Hodge star on two-forms is conformally invariant, so the same coordinate two-form solves the same source-free Maxwell equations. The conformal factors tend to one at infinity. At a finite detector the proper clock rate instead scales by the conformal factor and the components of a fixed two-form in the correspondingly rescaled orthonormal frame scale by its inverse square. Equal asymptotic scattering does not guarantee identical local readings, proper source calibrations, or detector locations identified by equal areal radius. Result 1 compares candidates with a shared outer metric. In that case clocks and frames can also be identified in the common region.

The second result uses one specific choice of scalar mode. It does not address the addition of scalar reflection phases, a second scalar mode, or a specified matter Lagrangian.

## 1. A common nonvacuum end

### Statement

Write the metric in tortoise coordinate $x$ as

$$
g=R^2\big[J^2(-dt^2+dx^2)+d\Omega^2\big].
$$

In each candidate assume the two radial potentials decay exponentially as $x\to-\infty$. They are

$$
q_{\rm em}=\ell_e(\ell_e+1)J^2,\qquad
q_{\rm sc}=R''/R+\ell_s(\ell_s+1)J^2,
$$

where $\ell_e\ge1$, $\ell_s\ge0$ and primes here denote $x$ derivatives. Suppose the two candidates agree in their metric on a neighborhood of infinity, after aligning the additive origins of their tortoise coordinates. In areal coordinates on that end assume

$$
g=-e^{2\Phi} f\,dt^2+f^{-1}dr^2+r^2d\Omega^2,\qquad
f=1-2m(r)/r,\quad r=R(x),\quad m(\infty)=M>0,\quad \Phi(\infty)=0.
$$

Assume the static Einstein equations with $\rho\ge |p_r|$ there. If the transmission probabilities for the two candidates agree in each of these two modes on a sequence of positive frequencies tending to zero, the entire exterior metrics agree. The two sequences may differ. The common metric need only be shared by the candidates in this uniqueness statement. No assumption of analytic continuation in real frequency away from zero is required.

### The reduced potential

We recall the tail reduction to make explicit how matter enters the argument. Put $P=dr/dx=e^\Phi f$. From $m_r=4\pi r^2\rho$ and $\Phi_r=4\pi r(\rho+p_r)/f$ one has, sufficiently far out,

$$
0\le-\Phi(r)\le 2(M-m(r))/(r-2M)=o(1/r).
$$

Thus $P=1-2M/r+o(1/r)$, $r\sim x$, and $J^2=r^{-2}-2Mr^{-3}+o(r^{-3})$. Also

$$
\frac{R''}{R}=Pe^\Phi \left(\frac{2m}{r^3}-4\pi(\rho-p_r)\right).
$$

The matter term $b=-4\pi Pe^\Phi(\rho-p_r)$ satisfies $\int^\infty x^2|b(x)|\,dx<\infty$ by $P\,dx=dr$ and $0\le\rho-p_r\le2\rho$. This estimate allows narrow spikes and no eventual pointwise sign condition on the reduced potential.

For either mode write $q_\ell$ for its potential. For $n=\ell,\ldots,1$ use the right-end Darboux factorization $q_n=W_n^2+W_n'$ and $q_{n-1}=W_n^2-W_n'$. Given

$$
q_n=n(n+1)/r^2+c_n/r^3+o(r^{-3})+b_n,\qquad
\int^\infty x^2|b_n(x)|\,dx<\infty ,
$$

take $W_n=-n/r+d$. The equation for $d$ is

$$
d(r)=-r^{2n}\int_r^\infty t^{-2n} H(t,d(t))\,dt,\quad
H=\frac{q_n-n^2/r^2-nP/r^2+2n(1-P)d/r-d^2}{P}.
$$

On a fixed ball in $\sup_{r\ge r_0}r^2|d|$ the nonlinear terms are $O(r^{-4})$, and their differences are bounded by $Cr^{-4}$ times the distance in that norm. The contribution of $b_n$ is bounded by $r^{-2}\int_{x(r)}^\infty R(s)^2|b_n(s)|\,ds=o(r^{-2})$. A ball of radius larger than $|c_n+2Mn|/(2n+2)$ is invariant for large $r_0$, and the map has contraction constant $O(1/r_0)$. Therefore

$$
d=-\frac{c_n+2Mn}{2(n+1)r^2}+o(r^{-2}),\qquad
c_{n-1}=\frac{(n-1)c_n+4Mn^2}{n+1},\quad b_{n-1}=-b_n .
$$

The last formulas follow by $q_{n-1}=2W_n^2-q_n$, so no derivative of a remainder is taken. For both modes the final tail, including the scalar monopole with no reduction, is

$$
q_0(x)=c x^{-3}+o(x^{-3})+b_0(x),\qquad c=2M>0,\quad
B(x)=\int_x^\infty t^2|b_0(t)|\,dt\longrightarrow0.
$$

### The logarithm persists

For $x\ge X$ large use the solution $F_0=e^{ikx}h(k,x)$ outgoing on the right. Its Volterra kernel is $D_k(t-x)q_0(t)$, where $D_k(s)=(e^{2iks}-1)/(2ik)$ and $D_0(s)=s$. Since $|D_k(s)|\le s$ for real $k$, the $j$th iterate on bounded functions is bounded by $(\int_X^\infty (t-X)|q_0(t)|\,dt)^j/j!$. In particular $h$ is uniformly bounded and converges to $y=h(0,\cdot)$ pointwise as $k\to0$.

The signed remainder contributes at most $C B(x)/x$ to $h-1$ and $C B(x)/x^2$ to $h_x$, by bounding the outer Volterra integral and its derivative. Consequently $h-1=O(1/x)$ and $h_x=O(x^{-2})$ uniformly. At zero, integrating $(t-x)q_0(t)y(t)$ gives

$$
y=1+\frac{c}{2x}+o(x^{-1}),\quad y'=O(x^{-2}),\quad
w=y^2=1+\frac{c}{x}+o(x^{-1}),\quad w'=O(x^{-2}).
$$

Increase $X$ so that $y\ge1/2$. No positivity of $q_0$ was used. Write $F_0=yz$ and $z=e^{ikx}\eta$, so $\eta=1+O(1/x)$ and $\eta'=O(x^{-2})$. The equation $(wz')'=-k^2 w z$ gives

$$
(w e^{2ikx}\eta')'=-ik w'e^{2ikx}\eta,\qquad
[e^{ikx}(wz'-ikz)]'=(w-1)e^{2ikx}[-2k^2\eta+ik\eta'] .
$$

Both expressions inside derivatives vanish at infinity. The first yields $|\eta'|\le C k/x$ for $k>0$. In the second identity replacing $\eta,\eta'$ by $1,0$ costs an integrable error bounded by $C k^2/x^2$. With $L=\log(k_*/k)$ for fixed $k_*>0$,

$$
\int_X^\infty(w-1)e^{2ikx}\,dx=cL+o(L).
$$

The tail beyond $1/k$ is $O(1)$ by integration by parts using $w'=O(x^{-2})$. Below $1/k$ replacing the exponential by one costs $O(1)$, and the integral of $o(1/x)$ is $o(L)$. In particular the signed matter remainder cannot cancel the logarithm. Since $e^{ikX}z(X,k)\to1$, the right logarithmic derivative is

$$
m_0(k)=\frac{y'(X)}{y(X)}
          +\frac{ik+2c k^2L+o(k^2L)}{w(X)}.
$$

The inverse Darboux step on outgoing solutions is proportional to $-\partial_x-W_n$. Thus the right logarithmic derivatives at $X$ obey

$$
m_n(k)=W_n(X)-\frac{k^2}{m_{n-1}(k)+W_n(X)} .
$$

The denominator at zero is asymptotic to $-(2n-1)/X$ as $X\to\infty$. Indeed the successive zero solutions have leading terms $(2n-1)!!\,x^{-n}$ with derivatives $-n(2n-1)!!\,x^{-n-1}+o(x^{-n-1})$, by applying the step and using the factorization for its derivative. Choose $X$ sufficiently large for all denominators. The imaginary part squared in the reciprocal affects its real contribution by $O(k^{4n})=o(k^{2n+2}L)$ for $n\ge1$. Induction gives

$$
u+iv=m_\ell(k),\quad
u=P_\ell(k^2)+\gamma_\ell k^{2\ell+2}L+o(k^{2\ell+2}L),\quad
v=O(k^{2\ell+1}),
$$

where the polynomial has degree at most $\ell$, $\gamma_0=2c/w(X)>0$, and each successive coefficient is divided by the square of the corresponding zero denominator.

### Separating the horizon data

No global bounded zero solution occurs. For $\ell\ge1$ the quadratic form dominates the positive angular term because the scalar radial part factors as $(-\partial_x-R'/R)(\partial_x-R'/R)$ and the electromagnetic potential is positive. Testing a bounded zero solution with a cutoff supported in $[-2D,2D]$, equal to one in $[-D,D]$ and with derivative $O(1/D)$, makes the form of the cutoff solution $O(1/D)$. This forces the solution to vanish. At $\ell_s=0$ the zero solutions are $R$ and $R\int^x R^{-2}\,ds$. The latter diverges at the horizon and the former at infinity.

The left Jost data $p_i=f_{-,i}(X,k)$ and $p'_i=\partial_x f_{-,i}(X,k)$ are analytic near zero by exponential horizon decay. The left Volterra series is dominated in a strip $|\operatorname{Im} k|\le\epsilon$ by the exponential first moment with weight $e^{2\epsilon(X-x)}$ for sufficiently small $\epsilon$. Each left zero solution has a growing component by the preceding argument and reduction of order. Hence $X$ may be chosen so both $p_i(0)$ are nonzero. Put $s=k^2$, $B_i(s)=|p_i|^2$, $d_i(s)=\operatorname{Re}(p'_i/p_i)$. These functions are real analytic at zero by conjugation symmetry, and $\operatorname{Im}(p'_i/p_i)=-k/B_i$ by current conservation. The nonresonance condition gives $u(0)-d_i(0)\ne0$.

The common tail fixes the outgoing solution at $X$. Equal transmission probabilities on the sequence therefore imply equality of the two squared Wronskians. Dividing by the common right amplitude squared and canceling $2kv$ gives equality of

$$
H_i(s,u,v^2)=B_i(s)[(u-d_i(s))^2+v^2]+s/B_i(s).
$$

If the analytic pairs differ, divide $H_1-H_2$ by $s^N$ for the smaller vanishing order $N$ of $B_1-B_2$ and $d_1-d_2$. At $(0,u(0),0)$ the quotient vanishes by continuity along the sequence. Its derivative in $u$ cannot vanish. For $N=0$ both vanishings would equate $B_i(0)y_i^2$ and $B_i(0)y_i$ across the candidates for $y_i=u(0)-d_i(0)\ne0$, forcing the initial pairs equal. For $N>0$ write $B=B_i(0)$, $y=y_i$, and let $b,d$ be the order-$N$ difference coefficients. Both vanishings would give $b y^2-2Byd=2by-2Bd=0$, forcing $b=d=0$.

The implicit function theorem would now give $u=G(s,v^2)$ on the sequence with $G$ real analytic. Since $v^2=O(s^{2\ell+1})$, this is a polynomial of degree at most $\ell$ plus $O(s^{\ell+1})$. Comparing successive coefficients and then the nonzero logarithm gives a contradiction even along a sequence. The analytic pairs must agree. Current conservation recovers $p'_i/p_i$ on an interval, hence the same left Weyl function by continuation, and the half-line Borg–Marchenko theorem identifies the potential on the left. This works separately for both modes. Maxwell determines $J>0$, and the scalar potential then determines $R''/R$. The shared right Cauchy data fix $R$ by ODE uniqueness. This proves Result 1.

## 2. A continuum with an unspecified end

### A background with strict energy margins

On $r\ge1$ take the reference metric

$$
g=-e^{2\Phi} f\,dt^2+f^{-1}dr^2+r^2d\Omega^2,\quad
f=1-\frac{11}{8r}+\frac{1}{2r^2}-\frac{1}{8r^3},\quad
\Phi=-\epsilon/r^2,\quad \epsilon=1/512.
$$

Use $P=e^\Phi f$, $dx/dr=1/P$ and $J=e^\Phi\sqrt f/r$. Then $f(1)=0$, $0<f<1$ for $r>1$, $f_r>0$, $rf_r\le11/(8r)$ and $\sigma=P_r(1)=3e^{-\epsilon}/4>0$. The ADM mass is $11/16$. The static Einstein tensor gives

$$
\begin{aligned}
8\pi r^4\rho&=\tfrac12-\tfrac1{4r},\\
8\pi r^4(\rho+p_r)&=4\epsilon f,\\
8\pi r^4p_t&=\tfrac12-\tfrac3{8r}
  +\epsilon[-4f+4\epsilon f/r^2+3rf_r].
\end{aligned}
$$

Thus $8\pi r^4(\rho-p_r)\ge1/2-4\epsilon$, and $p_t>0$. Moreover

$$
8\pi r^4(\rho-p_t)
\ge (1/8-33\epsilon/8)/r+4\epsilon(1-\epsilon)f\ge\epsilon,
$$

using $1/r+f\ge5/8$. The radial null margin vanishes linearly at the horizon. We must preserve exactly that weight.

### Two steps with a common total shift

Fix $\delta>0$ sufficiently small. Begin with the auxiliary radius $R_0=r+\delta(1-1/r)$ and $V_0=R_0''/R_0$, now with primes again denoting $x$ derivatives. For each $\tau\in(0,\delta/2]$ perform two Darboux steps with

$$
b_1=1/\tau,\qquad b_2=1/(\delta-\tau).
$$

For one step solve $u=b+d$, $u'+u^2=b^2+V$, with $u\to b$ at both ends as established below. Put

$$
\widehat V=V-2u',\qquad
\widehat R=(uR-R')/b .
$$

The operator $\partial_x-u$ intertwines $-\partial_x^2+V$ with $-\partial_x^2+\widehat V$, by multiplying the two first-order factors. Thus $\widehat R''=\widehat V\widehat R$. Applying $(\partial_x-u)/(-ik-b)$ to the left Jost solution preserves its normalization at the horizon and the coefficient of $e^{-ikx}$ at infinity. The complex transmission is unchanged at each $k>0$. The final metric is

$$
g_\tau=R_\tau^2[J^2(-dt^2+dx^2)+d\Omega^2]=(R_\tau/r)^2g .
$$

All these metrics have precisely the same $J(x)$, so all test Maxwell scattering data agree. Their scalar monopole transmissions are the same as for the auxiliary $V_0$. The auxiliary radius is a device for canceling the net shift at infinity. No energy condition on that intermediate object is needed.

### Uniform differentiable control

For an integer $N$ and $j\ge0$ use the norm

$$
\|H\|_{j,N}=\max_{0\le m\le N}\sup_{r\ge1} r^{j+m}|\partial_r^m H(r)| .
$$

Write $H=O_N(r^{-j})$ for a uniform bound in that norm. The backward flow $Y(t,r)=r(x(r)-t)$ solves $Y_t=-P(Y)$ and starts at $r$. For fixed $N$ and $t\ge0$,

$$
 r e^{-Ct}\le Y(t,r)\le r,\qquad
 |\partial_r^mY(t,r)|\le C_N e^{C_Nt}r^{1-m}\quad(1\le m\le N).
$$

The first estimate follows from bounded $P(y)/y$. For the second, differentiate the flow equation. The term linear in the highest derivative has bounded coefficient $-P_r(Y)$. All remaining terms contain $P^{(j)}(Y)=O(Y^{-j})$ multiplied by $j\ge2$ lower derivatives of total order $m$. By induction they are bounded by $C_N e^{C_N t}r^{-m}$. Integration gives the estimate, including the fixed point $r=1$. Consequently $H\mapsto H(Y(t,\cdot))$ has norm at most $C_{j,N}e^{C_{j,N}t}$ by the chain rule.

Solve the Riccati correction by

$$
d(r)=K_b(V-d^2)(r),\qquad
K_b H(r)=\int_0^\infty e^{-2bt}H(Y(t,r))\,dt .
$$

In $\|\cdot\|_{3,N}$ the norm of $K_b$ is $O(1/b)$ for large $b$. This space of weighted $C^N$ functions is closed under multiplication with a fixed product bound. Thus for $V=O_N(r^{-3})$ the map is a contraction on its unit ball for sufficiently large $b$, giving $d=O_N(b^{-1}r^{-3})$. If $V(1)=0$ then iteration from zero gives $d(1)=0$. Differentiation along the flow yields $d'+2bd=V-d^2$.

Initially $V_0=P(P R_{0,r})_r/R_0=O_5(r^{-3})$ uniformly in small $\delta$, with $V_0(1)=0$. Each step gives $\widehat V=V-2P d_r=O_{N-1}(r^{-3})$, still zero at the horizon. Thus the constants are uniform for both steps, since $b_i\ge1/\delta$. The radius update is

$$
\widehat R=R-\frac1b+\frac{1-PR_r+dR}{b}.
$$

Initially $R_0=r+\delta+O_5(\delta/r)$ and $P=1+O_5(r^{-1})$. Whenever $R=r+c+O_N(\delta/r)$ with $|c|\le\delta$, the final fraction is $O_{N-1}(\delta/r)$ by the preceding estimates. Since $1/b_1+1/b_2=\delta$, both constant shifts cancel the auxiliary one. Hence

$$
 R_\tau=r+O_3(\delta/r),\qquad
 \omega_\tau=\log(R_\tau/r)=O_3(\delta/r^2).
$$

In particular the final areal radius is positive and strictly increasing for small $\delta$. All transformed potentials are integrable at both ends. At the horizon they are $O(r-1)$ and $r-1$ decays exponentially in $x$. At infinity the conformal correction is $O(r^{-2})$ with the corresponding derivative bounds, preserving the ADM mass and the time normalization.

### Smooth horizon and distinct metrics

The initial $P,R_0$ are analytic near $r=1$. At each step $p=\exp(bx+\int_{-\infty}^x d\,ds)$ solves $p''=(b^2+V)p$ and $p\sim e^{bx}$ at the horizon. The integral converges since $d(1)=0$. In $z=r-1$ the indicial roots are $\pm b/\sigma$. The larger-root Frobenius solution is $z^{b/\sigma}$ times a nonvanishing analytic function, so $u=p'/p$ is analytic near the horizon. This proves inductively that the metric extends smoothly in ingoing coordinates across the nondegenerate horizon. Away from it the ODEs give smoothness. For an explicit black hole extension take $v=t+x$. In the regular ingoing coordinates the metric is

$$
 g_\tau=e^{2\omega_\tau}
 \big[-e^{2\Phi}f\,dv^2+2e^\Phi\,dv\,dr+r^2d\Omega^2\big].
$$

Use the analytic continuation of $\omega_\tau$ just below $r=1$ and smoothly cut it off to zero farther inside, retaining the displayed reference $f,\Phi$ for $0<r<1$. The factor is everywhere positive. Since $f=(r-1)(8r^2-3r+1)/(8r^3)$, the interior has $f<0$. Orient the ingoing null direction $-\partial_r$ to the future. Future causal curves have $dv\ge0$, with $dr/dv\le e^\Phi f/2$ when $dv>0$, and the only remaining nonzero future causal directions are ingoing radial. No point inside can escape to the chosen infinity. Every point outside has an outgoing radial null ray reaching future null infinity, and $r=1$ is the boundary of that escape region. The energy inequalities below concern the exterior and its horizon. No energy condition is imposed on the continuation farther inside.

If $R=1+C z+O(z^2)$, substitution gives

$$
 V=\sigma^2 C z+O(z^2),\qquad
 d=\frac{\sigma^2 C}{2b+\sigma}z+O(z^2),\qquad
 \widehat C=C\frac{2b-\sigma}{2b+\sigma}.
$$

The horizon thus has radius one in every final metric. Its surface gravity is $\sigma/2$ since the positive, time-independent conformal factor equals one there. But the final derivative is

$$
 C(\tau)=(1+\delta)
 \frac{4-2\sigma\delta+\sigma^2\tau(\delta-\tau)}
      {4+2\sigma\delta+\sigma^2\tau(\delta-\tau)} .
$$

This is strictly increasing on $(0,\delta/2]$. The derivative at the horizon of the squared norm of the normalized static time translation, with sign reversed, with respect to the invariant areal radius is $e^{\Phi(1)}\sigma/C(\tau)$. The exteriors are therefore pairwise distinct.

### The full dominant energy condition survives

Put $\omega=\omega_\tau$. In four dimensions

$$
 \widehat G_{ab}=G_{ab}-2\nabla_a\nabla_b\omega
  +2\nabla_a\omega\nabla_b\omega
  +g_{ab}\big(2\Box\omega+|\nabla\omega|^2\big).
$$

Use the static orthonormal frame of $g$. The diagonal Hessian entries are
$-(f\Phi_r+f_r/2)\omega_r$, $f\omega_{rr}+f_r\omega_r/2$, and $f\omega_r/r$ twice. They are all $O(\delta/r^4)$. The gradient terms are $O(\delta^2/r^6)$. The stress components of $g_\tau$ in its own orthonormal frame acquire the common positive multiplier $e^{-2\omega}$. In particular

$$
8\pi e^{2\omega}(\widehat\rho+\widehat p_r)
 = 8\pi(\rho+p_r)
   +2f\big[-\omega_{rr}+\Phi_r\omega_r+\omega_r^2\big].
$$

The radial null error is $O(\delta f/r^4)$ uniformly all the way to the horizon. The remaining errors are $O(\delta/r^4)$. Choosing $\delta$ small relative to the fixed background margins proves $\widehat\rho\ge|\widehat p_r|,|\widehat p_t|$ everywhere in the exterior, with the condition extending to the horizon by smoothness and closedness of the causal cone. This proves Result 2.

The example does not contradict Result 1. A common end of two members would force their metrics to agree by that result. In this family the detailed matter tails may vary despite equal leading asymptotic masses. The Einstein tensor defines the stress in the example. A shared microscopic matter theory and dynamical stability are separate questions.
