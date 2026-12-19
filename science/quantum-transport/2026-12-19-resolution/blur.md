# How a finite energy bin changes the measured switch width

Use the normalized elliptic optimizer $W_n$, of mean zero and standard deviation $1/\sqrt3$. Write
$$
 s=\pi\sqrt{n/2},\qquad \kappa=2\tau_n\sim16e^{-s},
 \qquad \ell_n=1-R_n\sim\frac{3\kappa^2s}{16}.
$$
Here $s$ denotes the order parameter, independent of any noise notation. Consider the measurement
$$
 \widehat W_{n,h}(x)=\frac1{2h}\int_{x-h}^{x+h}W_n(u)\,du
$$
with a uniform bin of half-width $h$ in normalized energy. For $h=0$ use the unaveraged profile. Let $x_{n,h}>0$ be the measured half-power point. By evenness, the width measured at transmission $1/2$ is $2x_{n,h}$. The question is how much the measurement moves the edge at $1$.

**Proposed width law.** For each fixed $a>0$, take $h=\kappa a/2$. Then
$$
 \boxed{\displaystyle
 \frac{1-x_{n,h}}{\ell_n}\longrightarrow
 B(a)=\frac{8}{3\pi}\frac{A(a)}{\phi(a)}>0,
 \qquad B(0+)=\frac43,\quad B(+\infty)=\frac23 .}
 \tag{1}
$$
The functions $A,\phi$ are given below by integrals independent of order. For a growing number of edge scales $a=2h/\kappa\to\infty$, assume $h\le h_0<1$ and $\log a/s\to\rho\in[0,1]$. Then
$$
 \boxed{\displaystyle
 \frac{1-x_{n,h}}{\ell_n}\longrightarrow \frac{2+\rho}3 .}
 \tag{2}
$$
In both results the positive crossing is unique for sufficiently large $n$. Thus an ideal point measurement, a bin spanning $\sqrt s$ edge scales, and a small fixed bin give coefficients $4/3$, $2/3$ and $1$ respectively. A fixed bin samples the limiting *mass* deficit. The [uniform refinement](uniform.md) covers all bin widths simultaneously, including bins shrinking faster than the edge scale. It gives the first oscillatory correction to the width.

## 1. The edge functions

Use the real-axis edge expansion in the [paper on perfect transmission and rejection points](../2026-12-19-geometry/roots.md), including its notation
$$
 J(z)=\frac2\pi\int_0^1\frac{K(1-u^2)}{1+zu}\,du,\qquad
 D(z,v)=
 \begin{cases}
 \operatorname{cn}(v\mid z^2),&0\le z\le1,\\
 \operatorname{dn}(zv\mid z^{-2}),&z\ge1.
 \end{cases}
$$
For $z\ge0$ set $\phi(z)=D(z,J(z))$, $\psi(z)=-\partial_v D(z,J(z))$. Extend $\phi$ oddly and $\psi$ evenly to the line, and put
$$
 A(a)=\int_0^a\psi(z)\,dz,\qquad
 \mathcal R_n(x)=1-2W_n(x),\qquad \delta_n=\frac{\kappa(s+1)}\pi .
$$
Both functions are continuous. We have $\phi(z)>0$ for $z>0$ since $0<J(z)<K(z^2)$ for $0<z<1$, and the remaining cases use $\operatorname{sech}$ and $\operatorname{dn}$. Near zero, $\phi(z)=2z/\pi+O(z^2)$, $\psi(0)=1$. At large positive $z$, $1-\phi(z)=O(z^{-2})$, $\psi(z)=O(z^{-1})$.

We will use
$$
 \mathcal R_n(\sqrt{1+\kappa z})
 =\phi(z)+\delta_n\psi(z)+O(\kappa^2s^2),
 \qquad |\kappa z|\le 1/2 .
 \tag{3}
$$
For bounded $z$ this is the Taylor expansion of (7) of the real-axis paper. Here is the extension to growing $z$. In (10) of that paper the pole cancels before approximation. In the integral over $[0,\kappa]$, replacing $1/(1+zu)$ by one costs $O(\kappa^2s|z|)$. In its transformed second integral replacing $x=\sqrt{1+\kappa z}$ by one costs the same since $x$ is bounded away from zero. All other errors are $O(\kappa^2s)$ uniformly. Thus the shift in the Jacobi argument differs from $\mp\delta_n$ by $O(\kappa^2s(1+|z|))$ in the notation of that paper. The derivative $|\partial_v D|$ is bounded by $\min(1,1/z)$ for $z>0$, and $|\partial_v^2D|\le1$ by the Jacobi derivative formulas. This proves (3), taking the continuous limit across the turning points.

## 2. A signed integral that is always positive

The function $\psi$ changes sign. The primitive satisfies
$$
 A(a)>0\quad(a>0),\qquad A(a)\to\pi/4,\qquad
 \int_0^a z(1-\phi(z))\,dz=\tfrac14\log a+O(1)\quad(a\to\infty).
 \tag{4}
$$
We give a contour proof. Let $T_n=\lambda_n\Delta_n^\#/\Delta_n$ be the unit-modulus phase function of the [height proof](../2026-12-19-elliptic/height.md), normalized by $T_n(1)=1$. On the real axis,
$$
 \kappa\sin t_n(x)=(x^2-1)\frac{2P_nQ_n}{P_n^2+Q_n^2},\qquad T_n=e^{it_n}.
$$
The scaled functions $T_n(1+\kappa z/2)$ have continuous limiting boundary values $e^{i\theta(z)}$ with odd phase $\theta$. Indeed for $z>1$ the phase tends to $\operatorname{am}(zJ(z)\mid z^{-2})$ by the unwrapped integral of the real-axis paper. For $0<z<1$, it lies in $[0,\pi/2)$ and its limiting sine is $z\sqrt{1-\phi(z)^2}$. The negative side has the opposite limit by the interior phase identity. These formulas join at $z=1$ since $\operatorname{sn}(u\mid1)=\tanh u$, $\operatorname{cn}(u\mid1)=\operatorname{dn}(u\mid1)=\operatorname{sech}u$. Monotonicity of the phases allows the same limits in the linear coordinate $1+\kappa z/2$ as in the square-root coordinate of (3). Direct use of the Jacobi derivative formulas gives
$$
 2z\psi(z)=\sin(2\theta(z)),\qquad z^2(1-\phi(z)^2)=\sin^2\theta(z).
 \tag{5}
$$

These scaled phases are bounded analytic functions in the upper half-plane after exponentiation. Poisson integration of their real and imaginary parts and bounded convergence give an analytic limit $T(z)$ with the displayed continuous boundary values. Equivalently take normal families and use Poisson integration to identify each subsequence. It is nonconstant and $|T|<1$ inside. The boundary symmetry gives $T(iy)\in\mathbb R$ for $y>0$.

For each fixed $0<\alpha\le\pi/2$, $T(a e^{i\alpha})=O_\alpha(a^{-c_\alpha})$ as $a\to\infty$ for some $c_\alpha>0$. Indeed on the two scaled real intervals $[a,2a]$ and $[-2a,-a]$ the powers $W_n$ and $1-W_n$, respectively, are bounded by $C/a^2$ for sufficiently large $n$ at fixed large $a$. This follows from the spectral identity and the sign of $\mathcal R_n$ outside the transition. The analytic amplitudes $Q_n/\Delta_n,P_n/\Delta_n$ are bounded by one above the axis. Each interval has fixed positive harmonic measure at $ae^{i\alpha}$ in the scaled coordinates. The logarithmic Poisson inequality thus gives the claimed bound by $T_n=\lambda_n((P_n/\Delta_n)^2+(Q_n/\Delta_n)^2)$, as in the [profile estimates](../2026-12-19-elliptic/consequences.md).

Integrate $T(z)^2/z$ around the quadrant of radii $r,a$ and let $r\downarrow0$. The imaginary-axis radial integral is real. The imaginary part of the positive-axis integral converges by (5). Since $T(0)=1$ on the boundary, we get
$$
 A(a)=\frac\pi4-\frac12\int_0^{\pi/2}\Re(T(a e^{i\alpha})^2)\,d\alpha .
$$
This is strictly positive and tends to $\pi/4$ by dominated convergence. For the last part of (4), the second identity in (5) gives
$$
 z(1-\phi(z))=\frac{1-\Re(T(z)^2)}{4z}+O(z^{-3})\quad(z\to+\infty).
$$
The integral of $T(z)^2/z$ from $1$ to $a$ is bounded uniformly by rotating to the imaginary axis, where it converges absolutely at infinity by the ray estimate. This proves (4).

## 3. A finite-order correction

At fixed $a>0$ write $x=1+\kappa t/2$. The scaled measured imbalance $1-2\widehat W_{n,h}$ converges locally uniformly to the moving average of $\phi$ on $[t-a,t+a]$. Its derivative in $t$ converges locally uniformly by endpoint evaluation. This follows from (3) since $z=t+\kappa t^2/4$. At $t=0$ the limiting average vanishes and its derivative is $\phi(a)/a>0$. At any positive $t$ the limit is positive by oddness and positivity of $\phi$ on the positive axis. The negative side has the opposite sign. Beyond this bounded transition range the sign follows directly from the unique nominal half-power crossing and evenness. Therefore the positive crossing is unique for large $n$.

For $a=2h/\kappa\to\infty$ and $h\le h_0<1$, the $L^1$ error of $\mathcal R_n$ from $\operatorname{sgn}(|x|-1)$ on the line is $O(\kappa)$. Indeed outside $|x^2-1|\le 2\kappa$ the error is $O(\kappa^2/(x^2-1)^2)$ by the spectral identity. Comparing the averaged profiles shows that a positive crossing must have $|x-1|=O(\kappa)$. In this range
$$
 \frac{d}{dx}\int_{x-h}^{x+h}\mathcal R_n(u)\,du
 =\mathcal R_n(x+h)-\mathcal R_n(x-h)=2+o(1)
$$
uniformly. This gives uniqueness in the growing case as well.

Here is a correction that improves (1) even at moderate orders. For $a$ bounded away from zero and $h=o(1/s)$ define
$$
 C(a)=a^2(\phi(a)-1)+2\int_0^a z(1-\phi(z))\,dz.
$$
Then
$$
 \boxed{\displaystyle
 \frac{1-x_{n,h}}{\ell_n}=
 \frac{B(a)(s+1)+2C(a)/(3\phi(a))}{s+1/2}
 +O\big(\kappa s(1+a)\big).}
 \tag{6}
$$
For use below note that $\phi$ is locally Lipschitz and $|\phi'(z)|=O((1+\log z)/z^3)$ for $z\ge2$. On compact sets this follows from the Jacobi functions at finite arguments, which are smooth through parameter one by their first-order differential system. For large $z$ differentiate
$$
 \int_0^{\theta(z)}(1-z^{-2}\sin^2 u)^{-1/2}\,du=zJ(z).
$$
Here $zJ(z)=O(1+\log^2z)$ and $(zJ(z))'=O((1+\log z)/z)$ by splitting the integral in $J$ at $1/z$ and using $K(1-u^2)=O(1+|\log u|)$. Hence $\theta'=O((1+\log z)/z)$ since the derivative of the integral at fixed upper limit costs $O(\theta/z^3)$. The second identity of (5) gives the stated bound on $\phi'$.

Put $I_n=\int_{1-h}^{1+h}\mathcal R_n(x)\,dx$. Change variable to $z=(x^2-1)/\kappa$, so $dx=(\kappa/2)(1+\kappa z)^{-1/2}dz$ and the limits are $\pm a+\kappa a^2/4$. The integral of $\operatorname{sgn}(x-1)$ in $x$ is zero. Subtract it before substituting (3). We obtain
$$
 \frac{2I_n}{\kappa}
 =2\delta_n A(a)+\tfrac12\kappa C(a)+O(\kappa^2s^2(1+a)).
 \tag{7}
$$
In detail, on $[-a,a]$ the odd term $\phi-\operatorname{sgn}$ integrates to zero against the constant Jacobian. The linear Jacobian term $-\kappa z/2$ gives $\kappa\int_0^a z(1-\phi(z))\,dz$, and the next remainder costs $O(\kappa^2(1+a))$. Shifting both limits adds $\kappa a^2(\phi(a)-1)/2$ with error $O(\kappa^2(1+a)(1+|\log a|))$ by the derivative bound and the Jacobian estimate. Replacing the Jacobian by one and resetting the limits in the $\psi$ term costs $O(\delta_n\kappa(1+a))$ since $\psi(z)=O(1/(1+|z|))$. Finally the integrated error from (3) is $O(\kappa^2s^2a)$.

The right side of (7) is $O(\kappa s)$ by (4). At $|x-1|=O(\kappa^2s)$ the derivative of the moving integral equals $2\phi(a)+O(\kappa s)$ by (3) and the derivative bound on $\phi$. Indeed the arguments $z$ at its endpoints differ from $\pm a$ by $O(\kappa a^2+\kappa s)$, a relative $o(1)$ there. Since $\phi(a)$ is bounded away from zero, this brackets the crossing in that range. Thus
$$
 1-x_{n,h}=I_n/(2\phi(a))+O(\kappa^3s^2).
$$
The [exact power expansion](../2026-12-19-elliptic/optimum.md) gives $\ell_n=(3\kappa^2/16)(s+1/2)+O(\kappa^3s)$. Substitution proves (6), and hence (1) using (4) and the edge values at zero. At $h=0$ the coefficient $4/3$ follows directly from the unaveraged half-power asymptotic.

## 4. Bins spanning many edge scales

Assume $a\to\infty$ and $\log a/s\to\rho\in[0,1]$. First suppose $h\le s^{-3/2}$. We have $B(a)\to2/3$, $\phi(a)\to1$ and $C(a)=\tfrac12\log a+O(1)$ by (4). Equation (6) gives (2).

Finally consider $s^{-3/2}<h\le h_0$, which forces $\rho=1$ along this subsequence. The full integral on $x>0$ of $\mathcal R_n(x)-\operatorname{sgn}(x-1)$ equals $2\ell_n$ by the mass normalization. Outside the bin, the integrand is
$$
 -\operatorname{sgn}(x-1)\frac{\kappa^2(1-\Re(T_n(x)^2))}
                                    {4(x^2-1)^2}
 +O(\kappa^4/|x^2-1|^4).
$$
The integrated remainder is $O(\kappa^4/h^3)$. The constant numerator term contributes $O(\kappa^2(1+|\log h|))$ by pairing the two sides at equal distance from $1$, canceling the inverse-square singularity. Both are $o(\kappa^2s)$.

For the oscillatory term it suffices to bound the two radial integrals of $T_n(z)^2/(z^2-1)^2$ at distances between $h$ and $1/4$ from $1$ when $h<1/4$. Rotate each segment upward about $1$. On the arcs of radius $r\in[h,1/4]$, the harmonic measure argument of Section 2 using $[1+r,1+2r]$ and $[1-2r,1-r]$ gives
$$
 |T_n(1+r e^{i\alpha})|\le C(\kappa/r)^{c\sin\alpha},
 \qquad 0<\alpha<\pi .
$$
Indeed each interval has harmonic measure at least $\sin\alpha/(9\pi)$ by the Poisson kernel and length $r$. Since $\log(r/\kappa)\ge s/2$ eventually, the vertical integral is $O(e^{-c' s}/h)$. The inner arc costs $O(1/(hs))$ by integrating the angular bound, and the outer arc is bounded. The resulting $O(1+1/(hs))$ is $o(s)$ in the present range. Hence $I_n=2\ell_n+o(\kappa^2 s)$. The moving integral has derivative $2+o(1)$ near the crossing, so $1-x_{n,h}=(1+o(1))\ell_n$. This proves (2) in all cases, also for sequences visiting both ranges with $\rho=1$.

## 5. Resolution versus power

Binning a measurement changes the apparent width. A physically translated random spectrum with the same uniform law instead changes the actual transport. The distinction can be quantified. Use the [calibration theorem](resolution.md) with zero systematic error and a uniform physical displacement in the scaled thermodynamic coordinate $y$, of half-width $3h/4$. Here $3/4$ is the ideal factor converting $x$ to $y$ at zero noise. Thus the relative RMS is $\sqrt3 h/4$. After optimizing the physical width and bias, the total fractional loss from the ideal two-pair coefficient as $h\to0$ and $n\to\infty$ is
$$
 \ell_n+h^2/2+o(\ell_n+h^2).
$$
The two losses become comparable at $h\sim\kappa\sqrt{3s/8}$. This spans a diverging number of edge scales while $\log(2h/\kappa)/s\to0$. At precisely this resolution (2) gives a measured inward edge shift of $(2/3+o(1))\ell_n$ in the normalized window. The near-Carnot limit for power precedes these order and resolution limits.

## 6. Independent numerical comparisons

![](width.png)

At order 20, the finite-order prediction (6) follows the measured normalized edge displacement closely. The limiting curve by itself misses a visible fraction of that displacement. Both curves oscillate as the measurement bin includes successive extrema. The [uniform analysis](uniform.md) gives the asymptotic phase and amplitude of these oscillations.

The [diagnostic](blur_check.py) takes the established polynomial certificate centers at even orders from 8 to 20. It translates the coefficients by integer arithmetic before numerically averaging the actual rational spectra on geometric panels. A separate calculation integrates the limiting Jacobi expressions using $u=e^{-w}$ in the integral for $J$. For example at $n=20$ the results are

| $a=2h/\kappa$ | Measured shift divided by $\ell_n$ | Limit | Absolute error of (6) |
|---:|---:|---:|---:|
| 0.5 | 1.364506 | 1.297162 | 0.0000084 |
| 2 | 1.016998 | 0.913556 | 0.0000051 |
| 6 | 0.753398 | 0.622435 | 0.0000055 |
| $\sqrt{1.5s}$ | 0.706369 | 0.666667 | 0.0000068 |
| $1/\sqrt{\kappa}$ | 0.890717 | 0.833333 | 0.000126 |

Convergence to the limits can be slow and oscillatory. The finite-order correction matters even where the nominal power loss is already tiny. Run `python3 -B blur_check.py` with NumPy and SciPy alongside the sibling cubic paper, or pass that paper's folder as the first argument. The [output](blur_check.txt) includes two-grid comparisons. These floating-point tests are separate from the proof.
