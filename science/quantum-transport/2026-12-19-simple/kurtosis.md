# A stronger constant for the anchor inequality

In [the anchor bound](anchor.md), the centered comparison weight is
$g(z)/(z^2+d^2)$ for $g(z)=1/(4\cosh^2(z/2))$ and arbitrary $d>0$. Denote its moments by $u_j$. We prove the uniform estimate
$$
 \frac{u_0u_4}{u_2^2}>\frac{99501}{25000}=3.98004 .
$$
Thus one may replace the Gaussian-mixture constant $3$ by $3.98004$ in the centered comparison. The rest of the argument works verbatim with
$h_0=\operatorname{artanh}\big(2/(1+\sqrt{3.98004})\big)$.

## 1. Transforming the moments

Write $r=d/\pi$, $H=\pi d\,u_0$. The Fourier transform
$$
 \int_{\mathbb R}e^{isz}g(z)\,dz
 = \int_0^\infty \frac{w^{is}}{(1+w)^2}\,dw
 =\Gamma(1+is)\Gamma(1-is)=\frac{\pi s}{\sinh(\pi s)}
$$
follows from $w=e^z$, the beta integral and Euler reflection, with the continuous value at zero. Consequently the mass of $g$ is one and its second moment is $\pi^2/3$. Using
$$
 \frac1{z^2+d^2}=\frac1d\int_0^\infty e^{-ds}\cos(sz)\,ds
$$
and expanding the reciprocal hyperbolic sine yields
$$
 H=\frac12\sum_{j=0}^\infty(x+j)^{-2},\qquad x=(r+1)/2.
$$
The first integration is absolutely convergent and the expanded transform has positive terms. Polynomial division gives
$$
 u_0=\frac{H}{\pi^2r},\qquad u_2=1-rH,\qquad
 u_4=\pi^2\big[1/3-r^2(1-rH)\big].
$$

## 2. A rational lower bound

For $y>0$ let
$$
 F(y)=\frac1y+\frac1{2y^2}+\frac1{6y^3}-\frac1{30y^5}.
$$
Direct subtraction gives
$$
 \frac1{y^2}-F(y)+F(y+1)=\frac{5y^2+5y+1}{30y^5(y+1)^5}>0 .
$$
Telescoping, then writing $z_*=r+13$, gives the explicit strict lower bound
$$
 H>\frac12\left[\sum_{j=0}^5\frac1{(x+j)^2}+F(x+6)\right]
 =\sum_{j=0}^5\frac2{(r+2j+1)^2}
   +\frac{15z_*^4+15z_*^3+10z_*^2-8}{15z_*^5}
 =\frac{P(r)}{Q(r)}.
$$
Here $P,Q$ are the polynomials obtained using denominator $15z_*^5\prod_{j=0}^5(r+2j+1)^2$, positive for $r>0$. Put $R=Q-rP$. It suffices to prove
$$
 G(r)=25000 P(Q-3r^2 R)-3\cdot99501\,r R^2>0.
$$
In fact $R/Q>1-rH>0$. The last inequality for $G$ implies $Q-3r^2R>0$ and proves the desired comparison with $H$ replaced by $P/Q$. Increasing from $P/Q$ to $H$ increases both numerator factors of $H[1/3-r^2(1-rH)]$ and decreases $r(1-rH)^2$.

## 3. Finite check

The [integer checker](kurtosis.py) multiplies out $G$ of degree 31. With $c=16541/10000$, all coefficients of both
$$
 10000^{31} G(c+t),\qquad
 10000^{31}(1+t)^{31}G(c/(1+t))
$$
are strictly positive. This covers $r\ge c$ and $0<r\le c$ by $t\ge0$. Run the checker with standard Python and assertions enabled. No claim of a sharp constant is needed.
