# Adversarial review of the Gaussian peak for exponential inputs

26 December 2026

I checked the statement and proof in gaussian.tex against the compact outgoing estimates, the product estimate for the energy and the preceding large-mean comparison. I found no mathematical gap, including in the derivative estimates or the global tail treatment. The conclusions here require \(d=0\), \(z_*>0\), the basic logarithmic moment assumption and the stated tilt-variance condition \(r V_r\to0\). No ordinary moment at zero tilt was used. The asserted uniqueness concerns the stationary point of the approximating function on the specified interval. The conclusion for actual maximizers correctly allows nonuniqueness.

## Compact analytic control

Since \(r_*=1/\sigma\), \(\lambda=c_*/\sigma^2\) and \(B_0=c_*/\sigma\), one has exactly
\[
 r_*-r(x)=\frac{x}{c_*+\sigma x}.
\]
On each fixed complex \(x\)-disk the denominator is bounded away from zero for large \(m\) since \(c_*\to z_*>0\). With a fixed additional exponential weight the tail of the tilted law above \(z_*+\eta\) is exponentially small. This follows by taking the denominator mass below \(z_*+\eta/2\). Thus the convergence \(\Phi_m\to e^x\) is locally uniform and holomorphic on these disks, including the derivatives on smaller disks. It requires no continuation of \(Q\) at zero tilt.

The trial construction with \(X=x/2\), \(Y=H(x)/2\) has \(W(X)=\Phi_m(2X)\), \(W'(0)=2\), and a bounded convergent cubic coefficient \(b=(1+2\Phi_m''(0))/3\). The summable error estimate on the trial tail is therefore uniform on each fixed compact time interval and its sufficiently small complex neighborhood. Finite continuations also have compact complex control by the map convergence. The limiting real times have strictly positive derivative in \(x\) by the earlier clock argument. Holomorphic local inversion thus gives the required \(C^2\) compact bounds in \(x\). The additive normalization at one does not affect the derivatives.

## Logarithmic derivative estimates

With \(D=x\,d/dx\), \(r=\lambda/(x+B_0)\) and \(D r=-r x/(x+B_0)\), the identity \(\mu'(r)=-V_r\) gives
\[
 D\log W=\frac{B_0-x}{B_0+x}
          +\frac{r V_r}{\mu(r)}\frac{x}{x+B_0}.
\]
The variance term has a positive sign. On \(1\le x\le B_0/4\), \(W\asymp x\) and \(D\log W\) is uniformly bounded above and below by positive constants. The estimates for \(W\) extend to the interval down to zero and integrating gives \(\log\Phi\asymp x\) on the specified range. The lower integral bound and inversion give \(U(x)/x=O(x^{-1/2})\) there for large \(x\).

For \(q=U(x)/x\), one has \(D\log q=1/L(U(x))-1\). Hence
\[
 D\log(1-q)=\Gamma,\qquad
 D\Gamma=-\frac{q}{(1-q)^2}\left(1-\frac{1}{L(U(x))}\right)^2
       +\frac{q}{1-q}\frac{\kappa(U(x))}{L(U(x))^2}.
\]
This verifies the displayed bound for \(D\Gamma\), using \(L\ge1\). The relation \(T=x(1+J)\) gives \(L=1+h(W+\Gamma)\), and \(Dh=h(1-h)(W+\Gamma)\) gives the formula for \(DL\). Since \(1-h=O(e^{-cx})\), \(L\asymp x\), and \(DW\asymp x\), the coefficient multiplying \(|\kappa(U(x))|\) in the recursion for \(|\kappa(x)|\) is \(O(x^{-3/2})\). Choosing the cutoff for this coefficient first gives boundedness by iteration to a fixed compact interval. The subsequent insertion gives a uniform strict positive lower bound on \(\kappa\) for large \(x\le a_m\). The last point below a fixed cutoff still belongs to a fixed positive compact interval by compact convergence and monotonicity of \(U\).

The differentiated time equation gives exactly \(E(T(x))=(E(x)-\kappa(x))/L(x)\). The same iteration bounds \(E\) through \(T(a_m)\), because a single backward step puts the argument at or below \(a_m\). The estimate \(E(u)=O(1/\log u)\) follows from \(U(u)\asymp\log u\), and the sign follows by applying this bound also at \(U(u)\) while \(\kappa(U(u))\) remains uniformly positive. Integrating from a fixed large cutoff with compact control at that cutoff gives \(\log\ell(v)=O(1+\log\log v)\). Inserting this once at \(U(u)\) yields \(\ell(u)=(\log u)^{-1+o(1)}\) uniformly in the indicated range.

## Approximation and location

The exact ordinary mean differs from \((x/\lambda)Q(r(x))\) by the factor \(m(1-U(x)/x)/(m-1)\), uniformly tending to one on \(a_m\le x\le T(a_m)\). At \(a_m\) already \(H(a_m)/\lambda\) grows exponentially in \(M\), since \(a_m\asymp M\), \(\log\Phi(a_m)\asymp M\), \(U(a_m)/a_m\to0\) and \(\lambda\asymp M^2\). Monotonicity of \(H\) and the product estimate give a uniform relative error \(o(1)\) for the energy and hence uniform absolute \(o(1)\) for its logarithm. This permits comparison even when the quantities themselves are exponentially small. No differentiated error is needed.

On \([a_m,2B_0]\), \(W\asymp M\) dominates \(N=M\ell=o(M)\). On \([2B_0,\epsilon\lambda]\) the first term of \(D\log W\) is at most \(-1/3\), and the positive second term is at most \(1/12\) for sufficiently small fixed \(\epsilon\) and large \(m\), since \(r\ge1/(2\epsilon)\) and \(\mu\ge z_*\). Also \(W\ge4z_*/(9\epsilon)\). Consequently \(D\log((1+W)/N)=\frac{W}{1+W}D\log W-E\) is uniformly strictly negative there, and the endpoint comparisons ensure exactly one crossing. Repeating the sign comparisons at fixed multiples of \(B_0\) and fixed small multiples of \(\lambda\) proves \(x_p/B_0\to\infty\) and \(x_p/\lambda\to0\).

These inequalities give \(r(x_p)\to\infty\), \(W(x_p)\sim z_*\lambda/x_p\), and \(\log x_p\asymp\log M\). Thus \(N_p=M(\log M)^{-1+o(1)}\) and \(x_p/B_0=(\log M)^{1+o(1)}\). The logarithmic derivative bound over the latter interval costs \(O(\log\log M/\log M)=o(1)\) in \(\log\ell\), verifying the stated asymptotic for \(x_p\). The large-mean time comparison is applicable at \(a_m=B_0/4\), which places \(t_p\) within \(o(1)\) of \(t_0\).

## Local shape and the entire period

For \(u=\log(x/x_p)\) in fixed bounded intervals, \(r(x)\to\infty\) uniformly and \(x/B_0\to\infty\), so \(D\log W=-1+o(1)\). Together with \(E=o(1)\) this proves the stated normalized second derivative convergence. The exact zero of \(DF_m\) at \(x_p\) gives the quadratic bound on \(|u|\le1\) and the expansion on compact \(\sqrt{N_p}u\)-intervals by integration twice. The entire local interval lies in \([a_m,\epsilon\lambda]\) for all large \(m\). On the rest of that interval monotonicity gives the fixed loss \(cN_p\).

On \([\epsilon\lambda,T(a_m)]\), the term \(\log Q(r(x))\) lies between \(\log Q(1/\epsilon)\) and zero. The other two terms have second derivative \(-NE>0\) in \(\log x\). Bounding the convex part by its endpoint maximum therefore costs a fixed \(O_\epsilon(1)\) in the original function. At the far endpoint, the exact identity \(P_m(t_m(T(a_m)))=P_m(t_m(a_m))\) and the uniform logarithmic approximation yield \(F_m(T(a_m))=F_m(a_m)+o(1)\). This rules out a competing peak at arbitrarily large \(x\) in the chosen period.

Finally \((t_m(x)-t_p)/w_m=(1+o(1))\sqrt{N_p}\,u\) uniformly on the local interval by integrating \(\ell\). Its phase length is \(o(1)\) but its rescaled length on both sides tends to infinity. Thus it supplies the Gaussian bound on the local arc without wraparound at the endpoints of the centered period. The complementary integral costs \(O(w_m^{-1}e^{-cN_p})=o(1)\), in view of \(N_p=M(\log M)^{-1+o(1)}\) and \(w_m^{-1}=\sqrt{M/\ell(x_p)}\). Compact convergence and the resulting uniform and integral tail bounds justify both convergence modes, and every true maximizer has rescaled displacement \(o(1)\). Translation by such a displacement modulo the period preserves the conclusions since the endpoint tails are negligible. Testing the normalized densities against characters of modulus one gives an absolute error uniform in all integer frequencies.
