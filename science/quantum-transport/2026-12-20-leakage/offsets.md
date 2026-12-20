# Additive temperature and rate corrections for an exponentially hot probe

Take the [leakage model](leak.md) with a fixed original device, $A>0$, resonant leakage $\eta\downarrow0$ and no constant background. Assume $p$ is even in the centered coordinate $x$ and $p(x)=O(|x|^{-4})$ at infinity. The three-resonance chain satisfies both conditions. The lead attached by the resonant leakage is fixed. Denote its occupation by $f_L$.

In this regime a relative error of order $\eta$ can correspond to an exponentially large absolute temperature error. The following formulas determine both the temperature and the square root of the relaxation time to **vanishing absolute error**.

## Corrections

Use $g=F(1-F)$ and the original constants of [the leakage law](leak.md). Define
$$
 N_L=\int_{\mathbb R}\frac{f_L(\tau+x)}{1+x^2}\,dx,\quad
 b=\frac{Bm+\eta N_L}{B+\pi\eta},\quad
 u_0=\log((1-b)/b),\quad R_0=c+u_0^2,\quad H_0=(B+\pi\eta)b(1-b).
$$
Here $R_0$ is a dimensionless coefficient. Keep the leakage-dependent $u_0$ inside the exponential and put
$$
 L=\exp(A/\eta+K_L-k(u_0)),\qquad
 J=(D/\eta-\pi)b(1-b)-\frac{\eta k'(u_0)^2}{H_0},\qquad
 W=\frac{\eta u_0^2}{H_0 R_0^2}.
$$
For the exact equilibrium and its slow decay rate define
$$
 Z=\sqrt{\frac{\eta}{a R_0\gamma_{\rm slow}}}.
$$
Then
$$
 \begin{aligned}
 T_*&=L+J-\frac{J^2}{2L}+O\!\left(\frac1{\eta L}\right),\\
 Z&=L+\frac{J+W}{2}-\frac{J^2}{8L}+O\!\left(\frac1{\eta L}\right).
 \end{aligned}                                                        \tag{1}
$$
Since $J\sim C/\eta$, both displayed inverse-$L$ terms dominate the corresponding error. In particular the residual after $L+(J+W)/2$ in the rate variable is asymptotically one quarter of the residual after $L+J$ in temperature.

For the width-$1/4$ chain with $\tau=8$ and leads $(0,2),(16,1)$, using the second lead for leakage, $\eta=0.005$ gives $T_*\simeq2.45845048848\times10^{10}$. In the [high-precision calculation](offset_check.txt) the error $T_*-L-J$ is about $-2.26\times10^{-9}$. Replacing $u_0$ by $\alpha$ in the exponential at these parameters would introduce a temperature difference of order $10^7$.

## Proof

Write $T=T_*$, $u=(\tau-\mu_*)/T$ and $\delta=1/T$. By the leading law $u\to\alpha$, $T\sim L$ since $u_0\to\alpha$. The estimates that follow are uniform in $u$ near $\alpha$. First,
$$
 \begin{aligned}
 N(T,u)&=\int_{\mathbb R}\frac{F(u+\delta x)}{1+x^2}\,dx
       =\pi F(u)+\delta k'(u)+O(\delta^2),\\
 K(T,u)&=\log T+k(u)+\pi g(u)\delta+O(\delta^2).
 \end{aligned}                                                       \tag{2}
$$
For the first identity pair the half-lines and put $P(y)=F(u+y)+F(u-y)-2F(u)$. The difference from $\pi F(u)$ is $\delta\int_0^\infty P(y)/(y^2+\delta^2)\,dy$. Replacing the denominator by $y^2$ costs $O(\delta^2)$ since $|P(y)|\le C_1\min(1,y^2)$. Integration by parts gives
$$
 \int_0^\infty P(y)y^{-2}\,dy
 =\int_0^\infty [g(u-y)-g(u+y)]\frac{dy}{y}=k'(u).
$$
Differentiation of $k$ is justified by the cancellation at zero and exponential decay at infinity. For the second identity subtract $\mathbf1_{y<1}$ in the scaled integral for $K$. Its contribution is $\log T+O(\delta^2)$. In the remaining term the difference from $k(u)$ is
$$
 -\delta^2\int_0^\infty
 \frac{U(u,y)-\mathbf1_{y<1}}{y(y^2+\delta^2)}\,dy.
$$
The numerator for $0<y<1$ is $-2g(u)y+O(y^3)$. This proves (2).

The original particle and energy integrals give
$$
 \int p F(u+\delta x)=B F(u)+O(\delta^2),\qquad
 -\int x p F(u+\delta x)=Dg(u)\delta+O(\delta^2).
$$
For the latter assertion pair signs and bound the error of the linear approximation by a constant times $\min((\delta x)^3,\delta x)$ for $x>0$. Integrating against $xp(x)$ and splitting at $1/\delta$ gives the claimed bound. Particle balance now yields
$$
 u=u_0+\delta q+O(\delta^2),\qquad q=\eta k'(u_0)/H_0.
$$
Indeed $0=(B+\pi\eta)(F(u_0)-F(u))-\eta\delta k'(u)+O(\delta^2)$ and $H_0$ is bounded away from zero. Substituting in the energy equation gives
$$
 \log(T/L)=J/T+O(1/(\eta T^2)).
$$
It follows first that $T-L=O(1/\eta)$, then by expanding $T\log(T/L)$ about $L$ that the first line of (1) holds.

For the rate use the matrices $H,G$ of the leakage law with indices $1,2$. With $d=(D-\pi\eta)b(1-b)$ one has
$$
 H_{11}=H_0+O(\delta),\qquad
 H_{12}=-\eta k'(u_0)+O(\delta),\qquad
 H_{22}=\eta T+d+O(\delta).
$$
The first estimate follows by the same pairing as for $N$ with $g$ in place of $F$. For $H_{12}$, the original part is $O(\delta)$ by centering and the Lipschitz bound on $g$. The resonant part uses the integral of $[g(u+y)-g(u-y)] y/(y^2+\delta^2)$, which differs from $-k'(u)$ by $O(\delta)$ by the linear cancellation at zero. For $H_{22}$ the original part differs from $Dg(u)$ by $O(\delta)$ after pairing and bounding the second difference by a constant times $\min(1,\delta^2x^2)$. The resonant part uses $x^2/(1+x^2)=1-1/(1+x^2)$ and $\int g(u+\delta x)\,dx=T$.

Let $y=a\gamma_{\rm slow}T^2$. The leading rate gives $y\sim\eta/R_0$. The exact determinant equation, divided by its first diagonal factor bounded away from zero, is
$$
 y(c+u^2)=\delta H_{22}
       -\delta\frac{(H_{12}+yu)^2}{H_{11}-y\delta}.
$$
It gives first $y=\eta/R_0+O(\delta)$. A second substitution, using $H_0q=\eta k'(u_0)$, yields
$$
 \begin{aligned}
 yR_0&=\eta+\delta\left[d-
    \frac{(-H_0q+\eta u_0/R_0)^2}{H_0}
    -\frac{2\eta u_0q}{R_0}\right]+O(\delta^2)\\
 &=\eta+\eta\delta(J-W)+O(\delta^2).
 \end{aligned}
$$
Thus $Z=T-(J-W)/2+3(J-W)^2/(8T)+O(1/(\eta T))$. Combining with the temperature expansion and using $W=O(\eta)$ proves the second line of (1).

## Numerical check

Run the [high-precision script](offset_check.py) with mpmath and Python 3.

~~~sh
python3 -B offset_check.py
~~~

It uses 60 decimal digits and the [chain residues](../2026-12-20-existence/drift.md). For the extra pole it uses residue $i/2$ at $-i$. For a Fermi state with centered logit $u$ the kernel constants follow from
$$
 N(T,u)=\pi/2-\Im\psi(X),\qquad
 K(T,u)=\log(2\pi T)+\Re\psi(X),\qquad
 X=1/2+(1/T+iu)/(2\pi).
$$
Indeed the [residue formulas](../2026-12-19-nine-poles/residues.md) give differences of these expressions. Sending a reference state with $u=0$ to zero temperature fixes the constants using $\psi(x)\sim\log x$. Sending $T$ to infinity in the second formula gives $k(u)$ after subtracting $\log T$. The last two columns normalize the measured remainders by $-J^2/(2L)$ and $-J^2/(8L)$ respectively. They approach one. This is a floating-point diagnostic. The direct [real-axis check](realaxis.md) uses neither partial fractions nor special functions.
