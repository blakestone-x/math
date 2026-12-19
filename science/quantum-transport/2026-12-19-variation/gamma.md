# How a time-sharing advantage disappears as the filter budget grows

**19 December 2026 · Proposed computer-assisted theorem.** This paper extends the [direct frontier and unit-variation case](../2026-12-19-direct/README.md). Its direct-engine input consists of the bias bounds, strict log concavity and linear-support formulas in [Sections 1–5 of the direct proof](../2026-12-19-direct/direct.md). We refer there for the prior work of [R. S. Whitney, Phys. Rev. B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425) on the unrestricted filter. We make no historical priority claim.

We work with the direct one-mode model with $0\le\tau\le1$ and essential total variation at most $\gamma$ on the real energy axis. For **each** $0<r=T_C/T_H<1$ and **each** $1<\gamma<2$, the optimum over averages of static settings has exactly one open interval of heat caps on which it strictly exceeds the supremum over single static settings. The supporting price there has exactly two maximizing filters up to particle-hole reflection and null sets. They operate at different biases. At their respective biases the filters are

* a boxcar of height $\gamma/2$ on the favorable band,
* a unit-height band followed by a semi-infinite tail of height $2-\gamma$.

The switch is transverse. Its normalized width coordinate $m=(s/c-1)/(1+r)$ is strictly increasing in $\gamma$ and strictly decreasing in $r$, where $s=1-r$ and $c$ is the heat price in the direct normalization. This coordinate extends analytically through $\gamma=2$ as the two filters merge. The length of the missing heat interval vanishes **linearly** in $2-\gamma$, with a strictly positive coefficient at each fixed $r$. At a fixed interior fraction of that interval, time sharing improves power by an amount asymptotic to a strictly positive multiple of $(2-\gamma)^2$.

The only computer-assisted parts are a few rational scalar comparisons and a uniform curvature bound for a two-variable density. Run **python3 check.py** using the [rational verifier](check.py) with assertions enabled. No external libraries are needed.

## 1. Reduction to two supports

Set $k_B=h=1$, $T_H>T_C>0$, $\mu_H=0$ and $\mu_C=(T_H-T_C)v$. We allow one lossless elastic channel, no probes and no parasitic heat leaks. Particle-hole reflection lets us take $v>0$, $x=E/T_H-v$, $f(z)=(1+e^z)^{-1}$, $H(v,x)=f(v+x)-f(v+x/r)$, $L(z)=\log(1+e^{-z})$ and $D_0(z)=\int_z^\infty L(u)\,du$. Write $P$ and $Q$ for electrical power and outgoing hot heat current divided by $T_H^2$. For transmission $\tau$ their integrals are $sv\int \tau H\,dx$ and $\int(v+x)\tau H\,dx$ respectively. We impose a cap on average $Q$. Each static setting must obey its own variation constraint. We assume equilibrated settings and omit transition losses, voltage-switching costs and the dynamics of accommodating fluctuating heat demand. The integrand of $P-cQ$ at full transmission is $c(Yv-x)H(v,x)$ with $0<c<s$ and $Y=s/c-1=(1+r)m$. Write $R=Yv$. The sign intervals separated by $0,R$ have integrated rewards $-A,B,-C$, where $A>B>0$ and $C>0$. Indeed $xH\ge0$ and $\int_{-\infty}^R H<-sv$.

Take the three transmission averages $l,u,t$ on these intervals with weights equal to the absolute integrand. Here total variation counts the sum of all absolute rises and falls across energy, ignoring changes on null sets. The three-point variation inequality averaged over independent draws gives $|u-l|+|u-t|\le\gamma$. Therefore
$$
 -Al+Bu-Ct\le -Al+B\min(1,(\gamma+l+t)/2)-Ct.
$$
The right side decreases strictly in $l$, so set $l=0$ and optimize in $t$. The candidates are $t=0$ and $t=2-\gamma$, giving exactly $\gamma B/2$ and $B-(2-\gamma)C$. Both are feasible. A strict winner determines the transmission almost everywhere. In the first case the two empty tails force middle height at most $\gamma/2$. In the second case the left and middle averages require transmission zero then one, forcing right-tail height at least $2-\gamma$. The respective averages then give equality almost everywhere.

Normalize by $c(1-r^2)$, write $a=2-\gamma\in(0,1)$ and introduce
$$
 \Phi(v,R)=\int_0^R(R-x)H(v,x)\,dx,\qquad
 \Psi(v,R)=\int_R^\infty(x-R)H(v,x)\,dx .
$$
Define $h(v,m)=\Phi(v,Yv)/(1-r^2)$ and $j(v,m)=\Psi(v,Yv)/(1-r^2)$. With $g=h-j$ the direct integration formulas give
$$
 g=m v L(v)-D_0(v),\qquad
 j=\frac{D_0(\alpha v)-r^2D_0(\beta v)}{1-r^2},\quad
 \alpha=1+Y,\quad\beta=1+Y/r.
$$
The two optimized supports after normalization are $(1-a/2)B_*(m)$ and $K(m,a)$, where
$$
 B_*(m)=\max_v h(v,m),\qquad K(m,a)=\max_v[h(v,m)-a j(v,m)].
$$
Throughout the proof $r$ is fixed unless a temperature derivative is specified.

## 2. Unique optimizing biases

The direct-paper results give the unique boxcar bias $w$ maximizing $h$ and the step bias $b$ maximizing $g$. The former has $(\log h)_{vv}<0$ at all positive biases. The latter solves $b=(1+1/m)L(b)/f(b)$, and $g_v$ has the signs positive then negative. Direct differentiation gives $j_v<0$ and hence $w<b$.

The intermediate maximizer $d=d(m,a)$ is unique, nondegenerate and analytic, with $w<d<b$. To see this, consider the derivative divided by $h$,
$$
 (\log h)_v + a\frac{-j_v}{h}.
$$
The first term decreases strictly. The second ratio also decreases strictly. Indeed put
$$
 q(v,x)=-\partial_v\log H(v,x)=1-f(v+x)-f(v+x/r).
$$
Its mean $\bar q$ with weight $(R-x)H$ on the band is below $1-f(\alpha v)$. Differentiating the integral along $R=Yv$ gives
$$
 (\log h)_v>1/v-\bar q.
$$
Meanwhile $(1-r^2)(-j_v)$ is the integral from $r$ to $1$ of
$$
 \frac{d}{du}\left[u^2\alpha_u L(\alpha_u v)\right]
 =(2u+Y)L(\alpha_u v)+Yv\alpha_u f(\alpha_u v),\qquad
 \alpha_u=1+Y/u.
$$
Each positive summand has logarithmic derivative in $v$ strictly below $1/v-\bar q$, since $f(z)/L(z)>1-f(z)$ and $\alpha_u\ge\alpha>1$. This proves the ratio claim. The displayed derivative divided by $h$ is positive at $w$ and negative at $b$ for $0<a<1$. Its derivative in $v$ is strictly negative, proving uniqueness, nondegeneracy and analyticity by the implicit function theorem. At $a=0,1$ the same argument gives analytic continuation with $d=w,b$ respectively. In particular $d_a>0$ even at $a=0$.

## 3. A common compact switch range

For all $0<a\le1$, the winner is the scaled boxcar when $m\le0.36$, and the band with a tail when $m\ge1.2$.

For the lower endpoint it suffices to prove $\max g<B_*/2$ since $h-a j=(1-a)h+a g$. At fixed $v,m$, the normalized boxcar $h$ decreases with $r$. Indeed with $p=\alpha v$, $z=\beta v$,
$$
 (1-r^2)^2\partial_r h
 =2r\left[\int_p^z L(u)\,du-\frac{z-p}2(L(p)+L(z))\right]<0
$$
by strict convexity of $L$. Its limits as $r$ tends to 0 and 1 are
$$
 h_0=g+D_0((1+m)v),\qquad
 h_1=g+D_0((1+2m)v)+mv L((1+2m)v).
$$
At $m=0.36$, $h_1(2.5,m)>0.01619$ while $\max g<0.008022$. For the latter bound, $g_v(3.81)\in(0,0.00008)$, $g_v(3.82)<0$ and $g(3.81)<0.008021$. On the increasing side $g_v$ decreases since $f$ and $g_v/f=(1+m)L/f-mv$ both decrease.

For smaller $m$, the logarithmic derivatives with respect to $\log m$ of the two normalized supports are $1/(1-\mu)$, with $\mu$ the mean of $x/R$ weighted by $H$ on the transmitted interval, by differentiating at the optimum. On the band $H/x$ decreases since $H/x=\int_1^{1/r} f(v+ux)(1-f(v+ux))\,du$. Thus $\mu_{\rm box}<2/3$. On the step,
$$
 \mu_{\rm step}=\frac{D_0(b) f(b)}{(1+m)L(b)^2}>
 \frac{1-e^{-b}/4}{1+m}>2/3\qquad(m\le0.36).
$$
Here $b>1+1/m>3$, $D_0(b)>e^{-b}-e^{-2b}/4$ and $(1+z)\log^2(1+z)\le z^2$ from $2\sinh(u/2)\ge u$ at $u=\log(1+z)$. Thus $\max g/B_*$ increases on this range.

At $m\ge1.2$ the direct-paper bias lower bound gives $w>v_*>1.14$. At $v=1.14,m=1.2$ the checker gives
$$
 m v L(v)>D_0(v)+D_0((1+m)v).
$$
After division by $L(v)$ the right side decreases with $v$ by log concavity of $L$, writing both quotients as integrals of $L(v+t)/L(v)$ with lower limits $0$ and $mv$. Log concavity follows from the decrease of $L/f$. The inequality persists for larger $m$ and $v$, proving $g(w,m)>h_0(w,m)/2\ge B_*/2$. Testing the tailed support at $w$ proves its strict victory.

On the remaining strip $0.36\le m\le1.2$, $1.5<w\le d\le b<3.82$. Indeed $b$ decreases with $m$. The boxcar lower bound follows from the direct-paper bias monotonicities at fixed $Y$ and fixed $r$. Use $Y\le2.4$ and the limit $r\downarrow0$ at $Y=2.4$. At $v=1.5$ the limiting bias derivative of $\Phi(v,Yv)$ is $3.4[L(1.5)-L(5.1)]-3.6 f(1.5)>0$.

## 4. A slope comparison throughout the strip

For clarity, define four dimensionless derivatives at independent $v,R$, then evaluate along $R=Yv$:
$$
 D=-v\partial_v\log\Phi,\qquad E=R\partial_R\log\Phi,\qquad
 T=-v\partial_v\log\Psi,\qquad N=-R\partial_R\log\Psi.
$$
The letter $D$ here denotes a derivative and $D_0$ the Fermi primitive. On the band $D=v\bar q$. On the tail $T$ is $v$ times the corresponding tail mean of $q$. Thus $D<T<v$ by strict increase of $q$ in $x$. Both $E,N$ are positive. Write $I=D(w)=E(w)$ by stationarity of the boxcar.

We need three inequalities on the strip for $0<a\le1$. They are
$$
 D(d)>I,\quad D(d)+E(d)>2I,\quad T(d)-N(d)<2I. \tag{1}
$$

The first holds since $D$ increases strictly along $R=Yv$. At fixed $R$, $\Phi$ is log concave in $v$ by the marginal log-concavity argument of the direct paper, using joint log concavity of $(R-x)H(v,x)$ on $0<x<R$. Hence $\bar q=-\partial_v\log\Phi$ is nondecreasing in $v$ at fixed $R$. It also increases in $R$ at fixed $v$ by the positive covariance of $q(v,x)$ and $1/(R-x)$ in the band law.

For the second, put $\omega=R H(v,R)/\int_0^R H(v,x)\,dx$. Along $R=Yv$ the mixed partials cancel, giving
$$
 v\frac{d}{dv}(D+E)=D-v^2\partial_{vv}\log\Phi-E(E-1-\omega).
$$
By log concavity the middle term on the right is nonnegative. Also $D\ge v\tanh(v/2)>0.93$ on this strip. The density estimate in Section 5 proves $E(E-1-\omega)<0.93$, hence the left side is positive. This proves the second inequality by integration from $w$ to $d$.

For the third, $I>1.25$. Indeed for $w\ge1.8$ this follows from $w\tanh(w/2)>1.25$. Otherwise $R=Yw<4.32$. The ratio $H(w,x)/e^{-x}$ is increasing on the positive half line by the explicit Fermi difference. The mean of $x/R$ with weight $H$ on the band therefore exceeds the corresponding truncated exponential mean $1/R-1/(e^R-1)$, which exceeds $0.2$ at $R=4.32$ and decreases with $R$. Thus $I=1/(1-\mu_{\rm box})>1.25$.

At $v=d$, put $R=Yd$ and use the identity
$$
 H(d,x)=\frac{e^{-d}(e^{-x}-e^{-x/r})}
 {(1+e^{-d-x})(1+e^{-d-x/r})}.
$$
On $x\ge R$ the reciprocal denominator is between $(1+e^{-d-R})^{-2}$ and one. Therefore
$$
 N=\frac{R\int_R^\infty H}{\int_R^\infty (x-R)H}
 \ge \frac{R}{(1+e^{-d-R})^2}
 \frac{1-r e^{-(1/r-1)R}}{1-r^2 e^{-(1/r-1)R}}
 \ge \frac{m d}{(1+e^{-1.36d})^2}.
$$
Using $m\ge0.36$ and splitting $1.5\le d\le3$ and $3\le d\le3.82$ gives $T-N<d-N<2.5<2I$. This proves (1).

Now use the four derivatives at $v=d$. Stationarity of $h-a j$ says
$$
 \theta=\frac{a j}h=\frac{D-E}{T+N},\qquad 0<\theta<1.
$$
The logarithmic derivative $M=m\partial_m\log K$ is
$$
 M=\frac{E+\theta N}{1-\theta}=\frac{DN+ET}{T+N-D+E}.
$$
Subtract the boxcar derivative $I=m\partial_m\log B_*$ to get
$$
 M-I=\frac{(D-I)(N+I)+(E-I)(T-I)}{T+N-D+E}
 >\frac{(D-I)(N+2I-T)}{T+N-D+E}>0. \tag{2}
$$
Here $T>D>I$, the denominator is $(1-\theta)(T+N)>0$ and the strict inequalities follow from (1). Hence $K/B_*$ increases strictly throughout the switch strip, with nonzero derivative.

## 5. A uniform curvature bound

For all $v\ge1.5$, $R>0$, $0<r<1$,
$$
 E(E-1-\omega)<0.93.
$$
Under the probability law proportional to $H(v,Rx)$ on $0<x<1$, write $t=1-\mathbb E x$. Then $t=1/E$ and $\omega$ is the normalized density evaluated at $x=1$. The required inequality is $\omega>p(t)=1/t-1-0.93t$. The function $p$ is decreasing and convex. By Jensen it is enough to prove the inequality for each normalized component of any positive mixture. The integral formula for $H/x$ used above gives components with unnormalized density
$$
 P_{A,z}(x)=\frac{x e^{-Ax}}{(1+z e^{-Ax})^2},\qquad A>0,\quad 0<z=e^{-v}<1/4.
$$
Indeed the component parameter is $A=uR$ with $1\le u\le1/r$. Normalize each component and mix with weights proportional to its mass.

As $A$ increases the normalized component moves toward zero in likelihood-ratio order. As $z$ increases it moves toward one. To verify these claims, the logarithmic derivatives of the unnormalized density are respectively
$$
 -x\frac{1-z e^{-Ax}}{1+z e^{-Ax}},\qquad
 -\frac{2e^{-Ax}}{1+z e^{-Ax}},
$$
decreasing and increasing in $x$, respectively, allowing weak monotonicity at the boundary. Thus $t$ increases in $A$ and decreases in $z$, and the normalized endpoint height $\omega$ varies oppositely.

Use rectangles $[i/8,(i+1)/8]\times[j/8,(j+1)/8]$ with $0\le i<48$, $0\le j<2$. On each, bound $t$ below at the upper-left corner and $\omega$ below at the lower-right corner. The checker verifies $\omega_{\rm low}>p(t_{\rm low})$ on every rectangle. For $A\ge6$, $p(t(6,1/4))<0$ suffices.

For reproducibility, let $y=e^{-A}$, $L_z=\log(1+z)$ and $C_z=\sum_{k\ge1}(-1)^{k-1}z^k/k^2$. By integration by parts the mass and unnormalized first moment are
$$
 J=\frac{L_z-L_{zy}-Azy/(1+zy)}{z A^2},\qquad
 K_1=\frac{2(C_z-C_{zy}-A L_{zy})-A^2zy/(1+zy)}{z A^3}.
$$
Thus $t=1-K_1/J$ and $\omega=y/[(1+zy)^2J]$. At $A=0$ the normalized density is $2x$. At $z=0$ and $A>0$ the mass and first moment are $(1-(1+A)y)/A^2$ and $(2-(2+2A+A^2)y)/A^3$. The checker bounds $e^{-A}$ by alternating sums through degrees 44 and 45 and rounds outwards at scale $10^{18}$. It bounds $L_z,C_z$ by alternating sums through 24 and 25 terms. All comparisons are rational and the same primitives enclose the finite scalar tests.

## 6. Consequences for the heat frontier

Sections 3 and 4 give a unique root $m_*(a,r)$ of
$$
 \Delta(m,a)=K(m,a)/B_*(m)-(1-a/2)=0
$$
with $\partial_m\Delta>0$. Put $c_*=s/(1+(1+r)m_*)$. At equality each of the two maximizing biases has a strict winner at that bias because $d>w$ and both maxima are unique. The two filters from Section 1 therefore exhaust all support equalities up to reflection. Write $q_-$ for the heat of the scaled boxcar and $q_+$ for the heat of the band with a tail. The envelope theorem gives the strict gap
$$
 q_+-q_-=c_*(1-r^2)B_*(m_*)\,(-dm/dc)_{c_*}\,\partial_m\Delta(m_*,a)>0. \tag{3}
$$

For $q_-<q<q_+$ the optimum over averages of static settings is the supporting line at $c_*$. It is attained by spending fraction $(q-q_-)/(q_+-q_-)$ at the tailed optimum and the rest at the scaled boxcar. Equality requires exactly these proportions. No single setting even approaches the bound for such a fixed cap. A sequence approaching equality would have positive power bounded away from zero, which confines the reflected biases to a compact positive interval by $P\le s^2vL(v)$. Take a convergent subsequence of biases. Helly selection for bounded-variation representatives on nested compact energy intervals and a diagonal subsequence give almost everywhere convergence to a transmission with the same variation bound. Uniform exponential tails allow passage to the limit in both currents. This would yield one maximizing setting with strictly intermediate heat, which is impossible. Mixing filters at a common bias cannot improve the single-setting optimum since averaging preserves the variation constraint.

Outside this interval the respective static filters attain the averaged optimum. On the high-price side the scaled boxcar heats vary continuously from $q_-$ down to zero. On the low-price side the optimal tailed heat varies continuously from $q_+$ up to the maximum-power heat as $c\downarrow0$. For the limit, $w<d<b$ and both bounding biases tend to $v_*$, while $Yd\to\infty$. The supports are strictly convex on their respective price branches. At fixed positive bias the tailed objective is $(1-a)F+aG$ in the direct-paper notation. Its second price derivative is $(1-a)F_{cc}>0$ since $G$ is affine. Optimizing over bias adds a nonnegative term by nondegeneracy of the maximum. The scaled boxcar has the same property. At zero heat close the filter and at higher budgets use the maximum-power step.

## 7. Dependence on the variation budget

At equality $h(d,m)<B_*$, so
$$
 \partial_a\Delta=1/2-j(d,m)/B_*>0
$$
by $h(d,m)-a j(d,m)=(1-a/2)B_*$. Hence the switch coordinate decreases in $a$ and increases strictly in $\gamma$.

At $a=0$ the ordinary support difference vanishes identically. Divide by $a$ and extend analytically to
$$
 Z(m,0)=\tfrac12-j(w,m)/B_*(m),\qquad
 Z(m,a)=\Delta(m,a)/a\quad(a>0).
$$
Throughout the closed switch strip $\partial_m Z(m,0)>0$. Indeed divide (2) by $a$ and use
$$
 \lim_{a\downarrow0}\frac{D(d)-I}{a}
 =D'(w)\,d_a(m,0)>0
$$
along $R=Yv$, together with $N(w)+2I-T(w)>0$. The remaining factors are positive and finite. Since $\partial_m\Delta=(K/B_*)(M-I)/m$, this proves the claim. At the lower endpoint $g(w,m)<B_*/2$ and at the upper endpoint $g(w,m)>B_*/2$, by Section 3. Thus $Z(m,0)$ has a unique interior zero $m_2$, and the analytic implicit function theorem extends the switch coordinate through $a=0$. For $a\downarrow0$ formula (3) becomes
$$
 q_+-q_-\sim a\,c_2(1-r^2)B_*(m_2)(-dm/dc)_{c_2}\,\partial_m Z(m_2,0),
 \quad c_2=\frac{s}{1+(1+r)m_2}.
$$
The coefficient is strictly positive. At $\gamma=2$ the variation constraint permits the entire unit boxcar, so the time-sharing interval disappears.


## 8. Dependence on the temperature ratio

The switch coordinate decreases strictly in $r$ at fixed $\gamma$. In the direct-paper integral representation, substitute $Y=(1+r)m$ and divide by $1-r^2$. With $\rho=f(1-f)$ one obtains
$$
 h=v^3\int_0^{Y/r}\rho(v(1+y)) A(y)\,dy,\qquad
 A(y)=\begin{cases}
 y(m-y/2),& 0<y<Y,\\
 (Y-ry)^2/[2(1-r^2)],&Y<y<Y/r.
 \end{cases}
$$
At fixed $m$ the negative logarithmic derivative $-\partial_r\log A$ vanishes on the first interval and equals
$$
 \frac{2(y-Y)}{(Y-ry)(1-r^2)}
$$
on the second. It is nondecreasing in $y$ and strictly increasing on the second interval. Its singularity at $Y/r$ is integrable against $A$. The branches agree at the moving seam and the outer endpoint has zero weight. Thus $-\partial_r\log h$ is the mean of this nonnegative function in the displayed law. It decreases strictly with $v$ by the negative covariance with the log-density derivative $-(1+y)\tanh(v(1+y)/2)$.

In particular $0<-h_r(d,m)<-h_r(w,m)$ since $d>w$ and $h(d,m)<h(w,m)$. Here subscripts denote derivatives at fixed $m$ and bias. As $g$ is independent of $r$, the envelope theorem at the switch gives
$$
 \partial_r\Delta
 =\frac{(1-a)h_r(d,m)-(1-a/2)h_r(w,m)}{B_*}
 \ge\frac{-a h_r(w,m)}{2 B_*}>0 .
$$
Together with $\partial_m\Delta>0$ this proves $\partial_r m_*<0$. Dividing by $a$ and taking the limit along the switch curve extends the strict derivative sign to $m_2$ as well.

## 9. The time-sharing power advantage vanishes quadratically

A separate local calculation gives the size of the power improvement as the two filters merge. In the original scaled power units put
$$
 F(v,c)=c\Phi(v,Yv),\qquad J(v,c)=c\Psi(v,Yv).
$$
Use the point $(v,c)=(w(m_2),c_2)$ for all derivative constants below and put
$$
 A=-F_{vv}>0,\quad H_2=F_{cc}>0,\quad C=-F_{vc},\quad
 \kappa=J_v/F_{vv}>0,\qquad \Lambda=\lim_{a\downarrow0}(q_+-q_-)/a>0.
$$
Here $\Lambda$ was computed in Section 7. Equivalently $\Lambda=J_c-F_c/2+C\kappa$ by differentiation of the branch heats at $a=0$. For a fixed fraction $0<u<1$, take the heat cap $q=(1-u)q_-+u q_+$ at each $a$. Let $p_{\rm mix}$ be the highest averaged power and $p_{\rm stat}$ the supremum over single settings. Then
$$
 \lim_{a\downarrow0}\frac{p_{\rm mix}(q)-p_{\rm stat}(q)}{a^2}
 =\frac12\min_{0\le t\le1}
 \left[
 A\kappa^2 t(1-t)+
 \frac{\Lambda^2}{H_2+C^2/A}(t-u)^2
 \right]. \tag{4}
$$
This is strictly positive at every such $u$. At the midpoint it equals one eighth the smaller of $A\kappa^2$ and $\Lambda^2/(H_2+C^2/A)$.

To prove (4), write $c_a$ for the switch price, $S_a$ for the common supporting value and $v_0,v_1$ for the maximizing biases of
$$
 B_0(v,c)=(1-a/2)F(v,c),\qquad B_1(v,c)=F(v,c)-aJ(v,c)
$$
at that price. Thus $p_{\rm mix}(q)=S_a+c_a q$. The stationarity equations imply $v_1-v_0=a\kappa+o(a)$ by differentiating at $a=0$ with fixed price, since the displacement due to $c_a$ is common to both optima. For bounded $z,y$, Taylor expansion at each branch optimum gives, uniformly,
$$
 \frac{S_a-B_i(v_0+az,c_a+ay)-ayq}{a^2}
 =\frac A2(z-i\kappa)^2
 +y\big[C(z-i\kappa)+(i-u)\Lambda\big]-\frac{H_2}2 y^2+o(1)
 =L_i(z,y)+o(1).
$$
The term linear in $y$ uses $-\partial_c B_i(v_i,c_a)=q_-+i(q_+-q_-)$.

First construct static filters. At the single bias $v_0+az$ use the convex combination of the two transmissions described by $B_0,B_1$ at the same shifted price, with weight $t$ on the second. This is one admissible filter since total variation is convex. Choose the shifted price so that heat is exactly $q$. The implicit function theorem applies because the derivative of heat in price at the limiting bias is $-H_2<0$. The required shift is $ay$ with
$$
 y=\big[C(z-t\kappa)+(t-u)\Lambda\big]/H_2+o(1).
$$
Consequently the gap divided by $a^2$ for this construction tends to
$$
 L(z,t)=\frac A2\big[(z-t\kappa)^2+\kappa^2t(1-t)\big]
 +\frac{[C(z-t\kappa)+(t-u)\Lambda]^2}{2H_2}.
$$
Minimizing in $z$ by completing the square, then in $t$, gives the upper bound on the gap in (4).

For the converse consider near-optimal static settings within $o(a^2)$ of the supremum. Their gaps are $O(a^2)$ by the construction. At $c_a$ the gap dominates $S_a-\max_i B_i(v,c_a)$. The biases stay in a compact positive interval by the power bound, and any limit point must maximize $F(v,c_2)$, which has a unique maximum. Both $B_i$ have uniformly negative bias curvature there for small $a$. Hence the distance to one of $v_0,v_1$ is $O(a)$, so along a subsequence $v=v_0+az_a$ with $z_a\to z$. Supporting this single setting at $c_a+ay$ for arbitrary fixed $y$ gives the lower bound
$$
 \sup_y\min_i L_i(z,y)=\min_{0\le t\le1} L(z,t).
$$
For the equality, minimize $L(z,t)$ in $t$ at fixed $z$. It is the maximum over $y$ of $(1-t)L_0+tL_1$, which is strictly concave quadratic in $y$ and affine in $t$. Its unique maximizing $y$ at the minimizing $t$ also makes that $t$ minimize the affine combination, since the derivative in $t$ equals $L_1-L_0$ there, with the appropriate one-sided condition at the endpoints. This gives the stated equality. Finally minimizing over $z$ proves the lower bound. The proof addresses attainable single-setting power, so the quadratic difference is a genuine cost of the common-bias restriction.


## 10. Numerical checks and scope

At $r=0.5$ and $\gamma=1.5$, numerical evaluation gives the scaled voltages $2.34247$ and $2.95323$, with endpoint heats about $0.068479$ and $0.094274$. At their midpoint the two settings run for equal times. These figures illustrate the support theorem. They do not constitute a finite-device tolerance test.

At the same temperature ratio, as $a=2-\gamma$ tends to zero, the computed interval width is approximately $0.10178a$ to leading order. The midpoint power advantage is approximately $0.00132145a^2$. These asymptotic predictions use limiting derivatives. The [recorded values](examples.txt) include direct quadratures of the endpoint currents and the [coefficient table](coefficients.txt) gives separate evaluations of the derivatives.

The proof addresses the best static strategy over arbitrary measurable transmission functions satisfying the variation bound. It also allows convex averages of static settings with finite mean currents. A time-dependent scatterer that exchanges energy with particles requires a different model.
