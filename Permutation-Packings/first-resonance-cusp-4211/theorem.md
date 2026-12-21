# Sharp onset of extra terminal exponents immediately above first resonance

Use the homogeneous all-anchor pure-power moment sequence \(R_n(a,b)\) of [4202](../terminal-power-laws-4202/theorem.md). Fix an integer \(g\ge3\), write
\[
 a_0=\frac{g}{g-2},\quad d=g+a,\quad A=\frac2g,\quad
 r_0=\frac{a+1}{d},\quad D=\frac{a+2}{d},\quad
 r=\frac{b+1}{d},\quad \epsilon=r_0-A.
\]
Let \(Q=3/g\) for \(g\ge4\) and \(Q=4/3\) for \(g=3\) (the second distinct tied numerator shift). Let \(D_0=D(a_0)\). For sufficiently small \(a-a_0>0\), the positive terminal region has finite attained upper endpoint \(r_*(a)\), and
\[
 r_*(a)-D\sim L_g\epsilon^\theta,\qquad
 \theta=\frac{Q-D_0}{Q-A}
 =\begin{cases}3/4,&g=3,\\1/(g-1),&g\ge4.\end{cases}
\]
Here \(L_g>0\) is given explicitly below. This complements [4204](../terminal-cutoff-asymptotic-4204/theorem.md) at the other endpoint; it neither gives the finite threshold for all \(a\) nor solves the two-sided beta or raw BKS Conjecture 10.6.

## Signed density and its three leading terms

Use \(H_a(s)=R_s(a,a)\) for the tied beta product. Its numerator shifts are \(2/g,\ldots,(g-1)/g,(g+1)/g\), and its ordered denominator shifts are \((a+2)/d,\ldots,(a+g-1)/d,1+r_0\). The paired beta differences are strictly positive near \(a_0\). If \(h_a(y)\) is its log density under \(y=-\log x\), the exact signed density at terminal rate \(r\) is
\[
 F_{a,r}(y)=\frac r{r_0}\left(h_a(y)-(r-r_0)\int_0^y e^{-rz}h_a(y-z)\,dz\right).
\]
Its pushforward has the required integer moments and is the only signed compact representative by polynomial density; any positive Stieltjes law must also be supported in \([0,1]\), because the normalized moment roots tend to 1. Thus nonnegativity of \(F\) is sufficient and a negative value, by continuity, is impossible for a positive representation.

Choose \(H\) strictly between \(Q\) and all subsequent relevant decay rates (the next numerator shift, if any, and \(A+1,Q+1\)). Uniformly for \(a\) near \(a_0\), the tied density has an expansion \(h_a(y)=c_A(a)e^{-Ay}+c_Q(a)e^{-Qy}+O(e^{-Hy})\) for \(y\ge1\). For each first or second beta log density subtract its positive first exponential; the remainder is integrable at zero and \(O(e^{-(p+1)y})\) for \(y\ge1\), where \(p=A\) or \(Q\). Other factors already decay faster than \(H\). Convolve the two pure exponentials explicitly. Convolving any faster weighted-integrable remainder with a pure exponential multiplies its coefficient by the remainder transform at that rate, and the omitted integral tail is \(O(e^{-Hy})\). Two faster remainders retain the bound: split the convolution at \(y/2\), use the pointwise bound on the long argument and the finite \(e^{Hy}\)-weighted \(L^1\) norm on the other. These arguments with strict margins give uniformity and identify \(c_p(a)=\operatorname{Res}_{s=-p}H_a(s)\), for \(p=A,Q\), since the remaining transform is analytic to the right of \(-H\).

For \(r\) near \(D_0\) (strictly between \(A\) and \(Q\)), convolving with \(e^{-ry}\) gives the exact coefficients at the original two shifts \((r/r_0)(r_0-p)c_p(a)/(r-p)\) and at rate \(r\) the coefficient \(-(r/r_0)(r-r_0)H_a(-r)\). Here \(H_a(-r)\) is the gamma continuation, not the integral of the unmodified density at \(-r\). This follows by integrating the two exponentials and the weighted integrable remainder separately; the continuation of their transforms agrees. The reciprocal denominator gamma at \(D\) gives a simple zero of \(H_a(-r)\) at \(r=D\); its quotient by \(r-D\) extends continuously and positively near \(a_0,D_0\), because \(\Gamma(D-r)^{-1}\sim -(r-D)\), \(\Gamma(A-r)<0\), and all other numerator and noncolliding denominator gamma factors are positive near that point. The residues have \(c_A(a_0)>0,\ c_Q(a_0)>0\): at \(-A\) all other arguments are positive; at \(-Q\) the first numerator and first denominator gamma arguments \(A-Q,D_0-Q\) lie in \((-1,0)\) and have canceling signs, and the remaining nonpole arguments are positive.

Therefore
\[
 F_{a,r}(y)=U(a,r)\epsilon e^{-Ay}
 - V(a,r)(r-D)e^{-ry}+W(a,r)e^{-Qy}+O(e^{-Hy}),
\]
with locally uniform error for \(y\ge1\) and continuous coefficients with positive limits:
\[
 U_0=\frac{D_0 c_A(a_0)}{A(D_0-A)},\quad
 V_0=\frac{D_0(D_0-A)}{A}
     \lim_{r\to D_0}\frac{H_{a_0}(-r)}{r-D_0},\quad
 W_0=\frac{D_0(A-Q)c_Q(a_0)}{A(D_0-Q)}.
\]

## The point of first negativity

Let \(\alpha=1-\theta=(D_0-A)/(Q-A)\). Put
\[
 x_0=\frac{\alpha U_0}{(1-\alpha)W_0},\qquad
 L_g=\frac{U_0+W_0x_0}{V_0x_0^\alpha}.
\]
This is the unique minimum of \((U_0+W_0x)/(V_0x^\alpha)\) over \(x>0\), by differentiation and divergence at both endpoints.

At \(r=D+\lambda\epsilon^\theta\) with fixed \(\lambda>0\), let \(x=e^{-(Q-A)y}/\epsilon\) and \(\alpha_r=(r-A)/(Q-A)\). For \(y\ge Y\) the normalized sign is the sign of
\[
 U(a,r)+[W(a,r)+O(e^{-(H-Q)Y})]x
      -V(a,r)\lambda\,\epsilon^{\alpha_r-\alpha} x^{\alpha_r}.
\]
Since \(D-D_0=O(\epsilon)\) and \(\epsilon^\theta|\log\epsilon|\to0\), the extra power tends to 1. If \(\lambda<L_g\), choose \(Y\) large to make the possible coefficient error small; the minimum test, continuous in its positive coefficients and exponent strictly between zero and one, gives positivity for all \(y\ge Y\) once \(a\) is close. Uniformly near \(y=0\), the beta simplex expansion is \(h_a(y)\sim C_a y^{S(a)-1}\), with \(S(a)\) bounded away from zero; the convolution term is \(O(y)h_a(y)\). Hence \(F\) is positive on a fixed short initial interval. On the remaining compact interval it converges uniformly to the strictly positive resonant beta-product density: at \(a_0,r=D_0\) the first tilted factor of 4202 is the beta law with shifts \(A+1,D_0+1\), with the other tied factors unchanged. Compact uniformity follows from the same uniform small-argument power bound and continuous beta densities. If \(\lambda>L_g\), set \(x=x_0\), which forces \(y\to\infty\); the normalized expression tends to a strictly negative number. This proves the claimed asymptotic. Downward closure follows by multiplying by the moment factor \(r'/r+(1-r'/r)r'/(s+r')\) for \(0<r'\le r\). Compact weak limits preserve the moments, giving attainment at the finite endpoint.

At that endpoint the density must touch zero at an interior point: for each fixed sufficiently close \(a>a_0\), the small-\(y\) positivity and the strictly dominant positive tail at rate \(A\) persist locally in \(r\). If the density were strictly positive on the remaining compact interval, a slight increase in \(r\) would still be feasible. Every zero at the terminal threshold satisfies
\[
 y=\frac{\log(1/\epsilon)-\log x_0+o(1)}{Q-A}.
\]
Indeed the zero leaves any fixed compact interval and the small-\(y\) positive zone. The normalized equation with uniformly positive constant and linear coefficients and an exponent away from 0 and 1 keeps \(x\) away from both 0 and infinity. Every limit of \(x\) then attains the unique minimum \(x_0\).

Equivalently, \(b_*(a)-(a+1)\sim d_0L_g[(g-1)/d_0^2]^\theta(a-a_0)^\theta\), where \(d_0=g+a_0\). The gamma-ratio and beta-convolution method is classical; see [Karp–Prilepkina](https://arxiv.org/abs/1501.05388) for general gamma-ratio prior art. The new part is the balance of the three distinct rates at this resonance for the homogeneous terminal model. Independently reconstructed the tail expansion and all signs, matched the minimum in both directions, and checked the exact rational ordering and exponent identities on 16,109 exact shift comparisons over 178 gaps in the companion script. No external priority or peer-review claim.
