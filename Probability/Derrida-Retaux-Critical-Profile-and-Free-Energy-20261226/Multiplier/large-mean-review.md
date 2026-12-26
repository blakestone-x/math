# Large offspring means and the outgoing multiplier

26 December 2026

I checked the proposed result for \(d=0\) and obtained an
independent fixed positive spacing analogue. Use the outgoing
coordinates of outgoing.tex with \(t_m(1)=0\), \(X_m=t_m^{-1}\),
\(Y_m=H_m\circ X_m\), and write \(f_m(x)\) for the energy at
abscissa \(x\). Set
\[
   D_m(\theta)=m^{-\theta}
       \frac{f_m(X_m(t_0+\theta))}{f_m(\lambda)},
   \qquad t_0=t_m(\lambda).
\]
This ratio of the periodic multipliers is unaffected by an
additive change of clock. The deduction law is fixed with
\(\mathbb E\log(1+Z)<\infty\) and \(z_*=\operatorname{ess\,inf}Z>0\).

## Continuous spacing

The proposed limit \(\log_m D_m(\theta)=-\theta+o(1)\)
holds uniformly for \(0\le\theta\le1-\delta\) for each fixed
\(0<\delta<1\). Here are details beyond the fixed-interval
flat clock formula.

The Laplace principle \(-\log Q(r)/r\to z_*\) follows by
bounding the expectation above using \(Z\ge z_*\), and below on
\(Z<z_*+\eta\) for any \(\eta>0\). Consequently
\[
         \sigma\sim z_*/\log m,\qquad
         \lambda=c_*/\sigma^2\sim(\log m)^2/z_* .
\]
For fixed \(C>0\), throughout \(0\le y\le C\log\lambda\)
the formula for \((\log\Phi)'(y)\) gives \(1+o(1)\) uniformly.
Indeed \(\sigma y\to0\) uniformly there and the tilted Laplace
argument tends uniformly to infinity. For \(y\asymp\log\lambda\),
\(U(y)/y=O(y^{-1/2})\) by the inverse estimate. Hence
\(T(y)=y+\Phi(y)(y-U(y))\) gives \(\log T(y)=(1+o(1))y\).
Bounding the inverse between fixed multiples of the log of
its argument gives for fixed \(\epsilon>0\)
\[
    U(\lambda)\sim\log\lambda,\qquad
    U(\epsilon\lambda\sigma)\sim \tfrac12\log\lambda .
\]

On the interval between those inverse values,
\(\sup y t_m'(y)\to0\). Indeed \(L_m(y)=yT_m'(y)/T_m(y)\)
is at least \(1+c\) on \([R,U(\lambda)]\) for sufficiently
large fixed \(R\). Pull back any \(y\) in the interval by
\(U\) until the last point above \(R\), in \([R,T_m(R)]\).
There \(y t_m'(y)\) is uniformly bounded. The number of
pullbacks tends uniformly to infinity because the interval's
lower endpoint diverges and each fixed number of forward steps
from \(R\) stays bounded. Use
\(T_m(y)t_m'(T_m(y))=y t_m'(y)/L_m(y)\) to obtain the
assertion. The logarithmic length tends to \(\log 2\).
Thus \(t_m(\lambda)-t_m(\epsilon\lambda\sigma)\to0\)
by applying the time shift to both endpoints.

Put \(x=\epsilon\lambda\sigma\). For \(0\le\theta\le1-\delta\)
and all sufficiently large \(m\),
\[
       f_m(\lambda)\le f_m(X_m(t_0+\theta))\le m f_m(x).
\]
The left endpoint energy tends to \(Q(1)>0\). By the
ordinary mean bound at \(x\),
\[
    m f_m(x)\le
       \frac{m^2}{m-1}\epsilon\sigma
            Q\left(\frac1{(1+\epsilon)\sigma}\right)
       =m^{\epsilon/(1+\epsilon)+o(1)} .
\]
Take first \(m\to\infty\), then \(\epsilon\downarrow0\).

For concentration, \(D_m(\theta)\ge m^{-\theta}\) on \([0,1]\)
gives \(\int_0^1D_m\ge(1-m^{-1})/\log m\). On each
\([\delta,1-\delta]\) the upper bound is \(m^{-\delta+o(1)}\).
Thus the associated probability measures on the circle
converge to the mass at zero. Since
\(-\theta\le\log_mD_m(\theta)\le1-\theta\), the log profiles
also converge in every finite \(L^q([0,1])\) to the sawtooth.
Uniform convergence on the full closed interval is impossible
since \(D_m(1)=D_m(0)=1\).

## Fixed positive spacing

Let \(r=z_*/d\in\mathbb N_{>0}\), \(q=r+1\), and
\(\pi=\mathbb P(Z=z_*)>0\). Then
\(\beta\sim d(\pi m)^{-1/r}\), \(\lambda\beta\to r\)
and \(\log m\sim r\log\lambda\).
The limiting graph has \(\Phi_\infty(x)=(1+x/r)^r\).
Write \(X=X_\infty\), \(Y=Y_\infty\) in the normalization
\(t_\infty(1)=0\). The compact convergence of \(t_m'\) in
outgoing.tex and the normalization give \(C^1\) convergence of
\(X_m\) on compact real intervals. The same holds for \(Y_m\)
by convergence of the graphs and their derivatives.

For \(1\le x\le\lambda\),
\[
      \Phi_m(x)\asymp x^r,\qquad T_m(x)\asymp x^q .
\]
Indeed \(u=(\beta+x/\lambda)/(\sigma+x/\lambda)\asymp x/\lambda\)
and \(\pi u^r\le\mathbb E u^{Z/d}\le u^r\), while
\(m\asymp\lambda^r\). Use \(H_m=\Phi_m(x)(x-U_m(x))\)
and \(U_m(x)/x=O(x^{-1/2})\) for large \(x\), with
compact convergence on the remaining interval.
For the limiting map the same estimates apply on \(x\ge1\).

Define \(A_m=\log X_m\) and
\(E_m(x)=\log T_m(x)-q\log x\).
For the limiting graph put
\[
     G(s)=\lim_{k\to\infty}q^{-k}A_\infty(s+k)
       = A_\infty(s)+\sum_{j\ge0}q^{-j-1}
                               E_\infty(X(s+j)).
\]
The series converges uniformly on compact sets by the uniform
bounds on \(E_\infty\) away from zero. It gives
\(G(s+1)=qG(s)\). As \(s\to\infty\), \(A_\infty(s)\to\infty\)
and the series is bounded, so \(G\) is strictly positive
everywhere by shifting.

For any compact interval of \(s\), along \(m,k\to\infty\)
one has
\[
       q^{-k} A_m(s+k)=G(s)+o(1)
\]
uniformly over those \(s\) for which \(X_m(s+k-1)\le\lambda\).
To prove this use the same telescoping sum with \(m\) and
\(0\le j<k\). The inputs are bounded below by a positive
constant and above by \(\lambda\). The tails have a common
geometric majorant. Every fixed initial segment converges
uniformly on the whole compact interval, which proves the
claim even for a varying subset of the interval.
The cutoff matters. For a fixed finite \(m\) the growth
far beyond \(\lambda\) is asymptotically linear in the
abscissa instead of the power \(q\).

For the derivative version one can impose
\(X_m(s+k-1)\le\lambda^{1-\delta}\) for fixed \(\delta>0\).
In the range \(R\le x\le\lambda^{1-\delta}\) we have
\[
       L_m(x)=\frac{xT_m'(x)}{T_m(x)}
                     =q+O(x^{-1/2}+x/\lambda).
\]
Indeed if \(P(u)=\mathbb E u^{Z/d}\), then
\(uP'(u)/P(u)=r+O(u)\) near zero. Also
\[
    \frac{d\log u}{d\log x}
       =\frac{x}{x+\lambda\beta}\frac{d}{\sigma+x/\lambda}
       =1+O(x^{-1}+x/\lambda).
\]
Use \(T_m(x)/x=1+\Phi_m(x)(1-U_m(x)/x)\),
\(x|(U_m(x)/x)'|\le U_m(x)/x\), and the growth bounds.
The limiting map has the corresponding estimate without
\(x/\lambda\).
Now
\[
     q^{-k} A_m'(s+k)
       = A_m'(s)\prod_{j=0}^{k-1}\frac{L_m(X_m(s+j))}{q}.
\]
From any fixed sufficiently large \(R\), every further
abscissa at least doubles in the indicated range. The sum
of the \(x^{-1/2}\) tails after first reaching \(R\) is
\(O(R^{-1/2})\), and that of \(x/\lambda\) is
\(O(\lambda^{-\delta})\). Compact convergence on fixed
initial segments and these tail estimates give uniform
convergence of the products to the corresponding positive
infinite product. Applied also to the limiting graph, this
proves \(G\in C^1\), \(G'>0\), and
\(q^{-k}A_m'(s+k)=G'(s)+o(1)\) under the stronger cutoff.

## Strict convexity without differentiating the limiting graph twice

Put \(A=\log X\), \(B=\log Y\). Both functions are convex.
To see this start at time \(s-N\), for \(s\) in a compact
interval and \(N\) large. Write
\(t_\infty(x)=-2/x+\chi\log x+c+o(1)\) near zero and
\(H_\infty(x)=x^2/2+C_*x^3+O(x^4)\).
Choose \(z\) from
\(-2/z+\chi\log z+c=s-N\) and the trial state
\((z,z^2/2+C_*z^3)\). Its two coordinate logarithms are
convex in \(s\). Indeed \(z'=z^2/(2+\chi z)\),
\((\log z)''=2z^2/(2+\chi z)^3\), and the second
logarithm has second derivative twice this plus \(O(z^3)\).
The shift in the two log coordinates is
\[
  A_{\rm new}=\log(e^A+e^B),\qquad
  B_{\rm new}=B+r\log(1+e^{A_{\rm new}}/r).
\]
Each operation preserves convexity by convexity and coordinate
monotonicity. The iterates from the trial state converge to
the required coordinates. In fact sandwich the trial
state by the exact graph states at \(z\pm K z^3\) with
\(K\) fixed sufficiently large, using \(H_\infty'(z)\sim z\).
The initial times of both bounding states are \(s-N+o(1)\)
uniformly. The map is order preserving and the two bounding
terminal states converge to \((X(s),Y(s))\). This proves
convexity after passing to limits.

For \(s=(1-a)u+a v\), \(u<v\), \(0<a<1\), denote Jensen
deficits of \(A(\cdot+j),B(\cdot+j)\) by \(D_j,E_j\).
At \(x_j=X(s+j), y_j=Y(s+j)\), the supporting tangent
inequality gives
\[
 D_{j+1}\ge (y_j/x_{j+1})E_j,\qquad
 E_{j+1}\ge E_j+r\frac{x_{j+1}}{r+x_{j+1}}D_{j+1}.
\]
Also \(E_1>0\) since \(\log(1+e^t/r)\) is strictly convex
and \(A\) strictly increasing. Thus
\[
      E_{j+1}\ge
      \left(1+r\frac{y_j}{r+x_{j+1}}\right)E_j .
\]
Each factor divided by \(q\) is positive and differs from one
by \(O((1+x_j)/x_{j+1})\), summable by growth. It follows that
\(\liminf q^{-j}E_j>0\). Since
\(Y(s+j)=X(s+j+1)-X(s+j)\sim X(s+j+1)\), the limit of
\(q^{-j}B(s+j)\) is \(qG(s)\). This proves strict convexity
of \(G\).

## Using the cutoff at the observation time

Write \(t_0=N+\varphi_m\), \(N\) integral,
\(0\le\varphi_m<1\). Then \(N\to\infty\).
For \(s\in[-1,\varphi_m+1-\eta]\) and fixed \(0<\eta<1\),
the input at index \(N-1\) is at most \(\lambda\), so the
uniform limit for \(q^{-N}A_m(N+s)\) holds on that interval.
For the derivative cutoff, apply the same value estimate
with \(s-1\) on a slightly larger compact domain. Then
\[
 \frac{A_m(N+s-1)}{\log\lambda}
       =\frac{G(s-1)}{G(\varphi_m)}+o(1)
       \le \frac{G(\varphi_m-\eta)}{G(\varphi_m)}+o(1).
\]
The right hand side is uniformly below one by strict increase.
This gives the stronger cutoff and therefore the derivative
limit on the required range. In particular
\(
      A_m'(t_0)/\log m=
       G'(\varphi_m)/(rG(\varphi_m))+o(1)
\).
The strict Jensen inequalities for the endpoints of a period
give \(1<rG/G'<q\), with uniform margins by periodicity.

For \(x=X_m(t_0+\theta-1)\), \(0\le\theta\le1\), we have
\(U_m(\lambda)\le x\le\lambda\). Here
\(f_m(x)\asymp H_m(x)/(\lambda(m-1))\asymp (x/\lambda)^q\).
For the lower estimate the ordinary mean is at least a
positive constant times \(1/m\), and the next conditional
mean is \(\sigma+T_m(x)/\lambda\ge\sigma+1\).
Thus the next ordinary mean is bounded below by a positive
constant and is comparable to \(m\) times the original.
Apply the product bound to the restarted state.
Combining the estimates gives, uniformly on the full period,
\[
 \log_m D_m(\theta)=
   \frac{G(\varphi_m+\theta)/G(\varphi_m)-1}{q-1}
                    -\theta+o(1).
\]
Strict convexity gives uniform negativity on compact subsets
of the interior, hence concentration by the same elementary
integral lower bound as in the continuous case.
