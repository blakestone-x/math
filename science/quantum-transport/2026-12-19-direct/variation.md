# A spectral variation constraint makes time sharing strictly useful

**Proposed theorem.** In the [one-channel direct model](direct.md) impose
$$
 0\le\tau\le1,\qquad \operatorname{TV}_{\mathbb R}(\tau)\le1
$$
on each static setting. Total variation counts the absolute increases and decreases in transmission along the energy axis. We use essential variation, ignoring changes on null sets. A full step uses one unit and a rectangular band of height one half also uses one unit. A full rectangular band uses two. This is a mathematical resource constraint. It does not follow from a limit on the number of poles.

For **every** $0<T_C/T_H<1$, there is a nonempty open interval of heat budgets where time sharing two settings with different voltages strictly beats the supremum over all fixed voltages and all allowed transmissions. Outside this interval, static settings already attain the time-sharing optimum. The statement concerns averages of equilibrated settings with no switching overhead. The unrestricted direct frontier has no such interval.

## 1. Two competitors exhaust the linear objective

Use the notation of the direct paper. In particular $s=1-r$ and $q,P$ are scaled by $T_H^2$. Write
$$
 U(c)=\max_v F(v,c),\qquad U_0(c)=\max_v G(v,c)
$$
for the unconstrained boxcar and full step supports at price $0<c<s$. Their respective biases are $v(c),b(c)$. We claim the constrained support is
$$
 \boxed{\max\{U_0(c),\,U(c)/2\}.}
$$

At each positive bias the integrand for unit transmission has three sign intervals with integrals $-A,B,-C$ from left to right. Here $B=F>0$, $C=J>0$, $B-C=G$ and $A>B$ by the strictly negative objective of a decreasing step ending at $Yv$. Replace the transmission by its three averages weighted by the absolute integrand. This preserves the objective. If these averages are $a,m,d$, then $|m-a|+|m-d|\le1$ by integrating the three-point variation inequality over independent points in the three intervals. Also $a,m,d\in[0,1]$.

Since $2m\le1+a+d$, the objective is bounded above by
$$
 B/2+(B/2-A)a+(B/2-C)d\le \max(B/2,B-C).
$$
Both alternatives are feasible. When one wins strictly, equality determines the transmission almost everywhere. It requires $a=0$, and either $d=1,m=1$ or $d=0,m=1/2$. In the latter case the two empty tails force $\tau\le1/2$ also in the middle by the variation constraint. The two global maximizing biases are distinct since
$$
 J_v=s[-L(\alpha v)+r(1-c)L(\beta v)]<0,\qquad
 \beta>\alpha,
$$
so $F_v(b(c),c)<0$ and $v(c)<b(c)$. Consequently even at equality of the two global supports each bias has a strict winner.

## 2. There is exactly one change of winner

Put $k=1+r$, $Y=s/c-1$ and $t=Y/k$ in this note. Thus $t$ increases as the heat price falls. We prove
$$
 U_0>U/2\quad(t\ge0.55),\qquad
 \frac{d}{dt}\log(U_0/U)>0\quad(0<t\le0.55).
$$
As $t\downarrow0$, $U_0/U\to0$. Indeed $b=(1+1/t)L(b)/f(b)>1+1/t$, so $G(b,c)\le cs k\,t b e^{-b}$, while any fixed positive bias gives $F$ of order $t^3$ with a strictly positive leading coefficient by expansion of $H$ at zero. Hence equality occurs at a single price and the derivative there is nonzero.

### A uniform comparison for $t\ge0.55$

Using $-f'(u)\le e^{-u}$ inside the Fermi difference gives $H(v,x)\le e^{-v}(e^{-x}-e^{-x/r})$ on $x>0$. Divided by $s$, the difference in parentheses is the probability density of $X_1+rX_2$ for independent mean-one exponential variables. Since $u\mapsto(tv-u)_+$ is convex, evaluating it at $(X_1+rX_2)/k$ costs at most the weighted average of its values at $X_1,X_2$. Therefore
$$
 \frac{F(v,c)}{csk}\le e^{-v}\mathbb E(tv-X_1)_+
 =e^{-v}(tv-1+e^{-tv}).
$$
The latter expression has a unique positive maximizer $u$, satisfying $a=tu=(1+t)(1-e^{-a})$, and the maximum is $te^{-u}(1-e^{-a})$. For the step at $b_0=1+1/t$, use $L\ge e^{-b_0}-e^{-2b_0}/2$, $D\le e^{-b_0}$ to obtain
$$
 \frac{U_0}{csk}\ge t b_0 L(b_0)-D(b_0)
 \ge t e^{-b_0}(1-b_0 e^{-b_0}/2).
$$
The resulting upper bound for $U/(2U_0)$ is
$$
 Z=\frac{e^{b_0-u}(1-e^{-a})}{2-b_0e^{-b_0}}.
$$
At $t=0.55$, $1.729<u<1.730$ gives $Z<0.997$. On $0.55\le t\le2$, direct differentiation using stationarity gives
$$
 t^2\frac{d\log Z}{dt}=-\frac{a}{e^a-1}+
 \frac{(b_0-1)e^{-b_0}}{2-b_0e^{-b_0}}<0 .
$$
Indeed $a<3$ so the first magnitude exceeds $3/(e^3-1)>0.15$, and the second is at most $e^{-2}/(2-e^{-1})<0.09$. For $t\ge2$ use $F/(csk)\le tv e^{-v}\le t/e$. Twice the last step lower bound divided by $t$ is at least $2e^{-1.5}(1-0.75 e^{-1.5})>1/e$ by monotonicity for $1\le b_0\le1.5$. This proves the comparison.

### Separation of slopes for $t\le0.55$

At either maximizing bias $z$ let $m$ be the mean of $x/(Yz)$ with density proportional to $H(z,x)$ on the transmitting region. In the step case the range extends to infinity. For $W=U_0$ or $U$ the envelope identity gives
$$
 t\,\frac{d}{dt}\log(W/c)=\frac{1}{1-m}.
$$
This follows by differentiating $Yz-x$ at fixed bias, with the boxcar contribution zero at its moving boundary. Both means are below one by positivity of support. It suffices to show the step mean is larger.

For the step,
$$
 m_0=\frac{D(b)}{t b L(b)}=\frac{D(b) f(b)}{(1+t)L(b)^2}>
 \frac{0.985}{1+t}.
$$
Indeed $z_0=e^{-b}<e^{-1-1/0.55}<0.06$. Use $D(b)\ge z_0-z_0^2/4$, $L(b)\le z_0(1-z_0/2+z_0^2/3)$, and $(1+z_0)(1-z_0/2+z_0^2/3)^2<1$ on this interval.

For the boxcar, $H(v,x)/x=\int_1^{1/r}\rho(v+ux)du$ has logarithmic derivative in $x$ at most $-\tanh(v/2)$, since $\rho'/\rho=-\tanh(\cdot/2)$. On $0<z=x/(Yv)<1$ its normalized density is thus tilted toward smaller values relative to $z e^{-\lambda z}$ for $\lambda=Yv\tanh(v/2)$. More precisely the ratio is decreasing, so the mean is no larger by the covariance inequality. Denote the comparison mean by
$$
 M(\lambda)=\frac{2-(2+2\lambda+\lambda^2)e^{-\lambda}}
 {\lambda(1-(1+\lambda)e^{-\lambda})}.
$$
It decreases from $2/3$ because its derivative is minus the variance. For $t\le0.47$ the step mean exceeds $2/3$.

For $0.47<t\le0.55$ we have $Y\le1.1$ and $v(c)>1.7$. For the latter, use the bias monotonicities in the direct paper. It suffices to consider $Y=1.1$ and $r\downarrow0$. The limit of $F_v/c$ at bias 1.7 is
$$
 2.1[L(1.7)-L(3.57)]-1.87 f(1.7)>0
$$
by the exact formula $F=G+J$. Thus the maximizing bias is above 1.7 for sufficiently small positive $r$ at that $Y$, and hence for all the indicated parameters. Therefore $\lambda>0.47\cdot1.7\cdot0.69>0.55$. The boxcar mean is below $M(0.55)<0.6351$ whereas $m_0>0.985/1.55>0.6354$. The finite numerical inequalities above are checked by [rational series bounds](constants.py). This completes the proof of the single crossing.

## 3. The missing heat interval

Write $\widehat c$ for the price at equality. The derivative comparison gives
$$
 q_-=-U'(\widehat c)/2 < -U_0'(\widehat c)=q_+,
$$
since $dc/dt<0$. Every budget $q_-<q<q_+$ attains the time-sharing bound $U_0(\widehat c)+\widehat c q$ by spending fraction $(q-q_-)/(q_+-q_-)$ at the step optimum and the rest at the half-height window optimum. Any optimizer has those proportions up to reflection, because every constituent must maximize the same linear objective and the budget must be exhausted. This includes arbitrary probability laws of static operating points with defined averages.

No static sequence can approach this bound at an interior budget. A near-maximizing sequence has positive power bounded away from zero, so $s^2vL(v)$ confines its biases to a compact subinterval of $(0,\infty)$. After reflection and extraction the biases converge. Choose bounded-variation representatives in $[0,1]$. Helly selection on nested compact intervals gives an almost everywhere limit with total variation at most one. Uniform exponential tails for the current integrands on the compact bias range allow passage of both currents to the limit. This would give a static setting attaining equality, contradicting the two distinct required heat values. The same argument permits randomization of filters at one common bias since averaging them preserves the variation bound.

For $0<q\le q_-$ the half-height window maximizes the support at the price with $-U'/2=q$. For $q_+\le q<q_*$ use the full step with $Q_0(b)=q$, and for higher budgets use the maximum-power step. At zero heat close the device. The constrained time-sharing frontier is therefore precisely the half-height curve, one straight segment and the monotone curve followed by its plateau.
