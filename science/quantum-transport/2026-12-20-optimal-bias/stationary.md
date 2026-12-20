# Local and global power maxima have different voltage ceilings

## 1. What happens above the temperature threshold

Use the notation and model of the [temperature threshold theorem](voltage.md). In particular $r=T_C/T_H$, $w=|\mu_C-\mu_H|/(T_H-T_C)$, $w_0$ is the normalized voltage of the power-maximizing single line, and $r_c$ is approximately $.8600055101$. For fixed $r$ let

* $W_{\rm global}$ be the supremum of $w$ over positive global power maxima of fixed spectra,
* $W_{\rm local}$ the corresponding supremum over positive strict local maxima, and
* $W_{\rm stat}$ the supremum over all positive stationary points.

The potentials are independent variables, both polarities are allowed, and the spectrum stays fixed during each maximization. The suprema over spectra may use all bounded measurable transmissions and finite positive measures. The results also hold if only reciprocal one-channel transmissions equal to one on one or two finite intervals and zero elsewhere are allowed.

For $r\le r_c$ the first theorem gives
$$
             W_{\rm global}=W_{\rm local}=W_{\rm stat}=w_0 .
$$
This note establishes the following sharp change for every $r_c<r<1$.

**Theorem.** Write $t=(1-r)/r$, $g(x)=F(x)(1-F(x))$ and $F(x)=1/(1+e^x)$. Define
$$
    M(w)=\max_{x>w}
    \frac{F(x)^2-F(y)^2}{g(y)},\qquad y=x+t(x-w).
$$
There is a unique $w_s>w_0$ solving
$$
                    M(w_s)=t(w_s-1).
$$
Then
$$
       w_0<W_{\rm global}<W_{\rm local}=W_{\rm stat}=w_s .
$$
No stationary point attains $w_s$. Any sequence approaching it has a prescribed split of its normalized transmission weight between a finite energy and a tail escaping to infinity. This forces a more powerful operating point elsewhere on the same device, even at unchanged voltage. The exact global ceiling in this regime is left open.

## 2. A unique maximizing energy

Orient by reflection so $V=(1-r)w>0$. Put $p=F(x)$, $q=F(y)$ and $m_w(x)=(p^2-q^2)/g(y)$. We use $w\ge w_0>1$ and $0<t<1/6$, the latter following from $r>r_c$. For $z=x-w>0$, $u=e^{-x}$ and $s=e^{tz}$, the identity
$$
                m_w(x)=(1-s^{-1})g(x)(1+s+2u)
$$
shows decay at infinity locally uniformly in $w$. At $x=w$ it is zero and for $x<w$ negative. In particular $M$ is positive and continuous. It decreases strictly in $w$, since at fixed $x>w$ increasing $w$ toward $x$ increases $q$ while $q<p<1/2$.


The maximum occurs at a unique $x_m(w)$. Indeed, writing $A(x)=\tanh(x/2)$ gives
$$
  \partial_x\log m_w=\frac{t}{s-1}-A(x)+\frac{ts-2u}{1+s+2u}.
$$
This tends to positive infinity at the left endpoint. For $s\ge2$ it is at most $2t-\tanh(1/2)<0$. For $1<s<2$, the second derivative is
$$
       -\frac{t^2 s}{(s-1)^2}-2g(x)+\operatorname{Var}(Z),
$$
where $Z$ takes values $0,t,-1$ with probabilities proportional to $1,s,2u$. Put $\pi=\Pr(Z=-1)\le p<1/2$. Conditioning on this event gives
$$
 \operatorname{Var}(Z)\le t^2/4+\pi(1-\pi)(1+t)^2
                \le t^2/4+g(x)(1+t)^2 .
$$
The second derivative is strictly negative there. This proves uniqueness, strict increase then strict decrease of $m_w$ on $x>w$, and continuity of $x_m$.

## 3. The sharp bound from the two stationary equations

Set
$$
 d_w=1-t(w-1),\qquad
 D^*_w(x)=g(x)-d_wg(y)-(p-q)=g(y)[t(w-1)-m_w(x)] .
$$
At a stationary point, the two equations (1) of the first paper give $\int D^*_w\,d\sigma=0$.

For each $w\ge w_0$ let $x_b(w)>w$ solve $g(y)=r g(x)$. Such a solution is unique and continuous, since $g(y)/g(x)$ decreases from one to zero on this interval. At $w_0$ it is the single-line offset $x_*$. Moreover $x_b,y_b$ both increase with $w$ by the monotonicities in (2) of the first paper. At this balanced offset
$$
   \frac{D^*_w(x_b)}{g(x_b)}
       =(1-r)\left[w-\frac{2}{A(x_b)+A(y_b)}\right].
$$
It vanishes at $w_0$ and is strictly positive thereafter.


At $w=w_0$ compare $D^*$ with $D$ in (3) of the first paper. Using its constants $a,b,c,d$, with $c<1$ here,
$$
 D^*_{w_0}=D_{w_0}+(1-c)[g(x)-g(y)/r],\qquad
 \partial_x D^*_{w_0}(x_*)=(1-c)g(x_*)[b/r-a]>0 .
$$
Indeed $\partial_x D_{w_0}(x_*)=0$ also for $c<1$. It follows that $m_{w_0}$ is strictly decreasing at $x_*$, so $x_m(w_0)<x_b(w_0)$ and $M(w_0)>t(w_0-1)$. Strict monotonicity now gives the unique $w_s>w_0$ in the theorem. For $w_0<w\le w_s$, $D^*_w(x_m)\le0<D^*_w(x_b)$, so by continuity
$$
                  x_m(w)<x_b(w)\quad (w_0\le w\le w_s).
$$
For $w>w_s$ the integrand $D^*_w$ is strictly positive, which rules out stationarity. At equality it is nonnegative with its only zero at $x_m(w_s)$, where $g(y)/g(x)>r$. This contradicts the other stationary equation.

## 4. How the ceiling is approached

At a positive stationary point let $G_H=\int g(x)\,d\sigma$ and form a probability measure in the hot offset $x$ by
$$
              d\mu(x)=g(x)\,d\sigma/G_H .
$$
Define $B_w(x)=g(y)/g(x)$ and $C_w(x)=D^*_w(x)/g(x)$. The stationary equations are equivalent to
$$
             \int B_w\,d\mu=r,\qquad \int C_w\,d\mu=0 .
$$
Consider these on the compactified line $[-\infty,+\infty]$. Both functions are jointly continuous in $x,w$ near $w_s$, including at the endpoints where $B_w=0$ and
$$
             C_w(-\infty)=2,\qquad C_w(+\infty)=0 .
$$
This follows from the exponential tails of the two occupations and their complements, with the cold tails decaying faster.


Write $\xi=x_m(w_s)$ and $\zeta=\xi+t(\xi-w_s)$. On every stationary sequence with $w\to w_s$ the normalized measures converge weakly on this compactification to
$$
            \theta\delta_\xi+(1-\theta)\delta_{+\infty},
              \qquad \theta=\frac{r g(\xi)}{g(\zeta)}\in(0,1).
$$
Indeed any subsequential limit is supported on the two zeros of $C_{w_s}\ge0$. The other moment equation fixes the weights. In particular a positive fraction must escape, even though the bare transmission itself is weighted by the exponentially small factor $g(x)$ here.

Such sequences exist with just two lines. Fix $w\in(w_0,w_s)$ and choose $x_2>x_b$ very large. For $x_1\in[x_m,x_b]$ form the unique probability mixture at $x_1,x_2$ with mean $B_w$ equal to $r$. Its weights are continuous in $x_1$. At $x_1=x_m$ the mean $C_w$ is strictly negative for sufficiently large $x_2$, since $C_w(x_m)<0$, the weight on $x_m$ tends to $r/B_w(x_m)>0$, and $C_w(x_2)\to0$. At $x_1=x_b$ the mean is positive. Thus a choice in between gives stationarity. Take hot potential zero, cold potential $(1-r)w$, and lines of masses given by the mixture weights divided by $g(x_i)$. This realizes the two moments and positive power. Now let $w\uparrow w_s$.

## 5. Strict local maxima and the global obstruction

For every stationary sequence above, the Hessian in coordinates $(-h,-v/r)$, divided by $G_H$, has the form
$$
 \begin{pmatrix}
        V\overline A-2&2r\\
        2r&-r(2r+V\overline B)
 \end{pmatrix},
 \qquad
 \overline A=\int A(x)\,d\mu,\quad
 \overline B=\frac1r\int A(y)B_w(x)\,d\mu .
$$
This follows by two differentiations using (1). Hence $\overline B\to b_s=A(\zeta)$ and $\overline A\to1-\theta[1-A(\xi)]$. The latter equals $d_{w_s} b_s$ because
$$
 0=\partial_x D^*_{w_s}(\xi)
   =g(\xi)[1-A(\xi)]-\frac{g(\zeta)}r[1-d_{w_s} b_s].
$$


Since $1-rd_{w_s}=V_s=(1-r)w_s$, the limiting determinant is
$$
                       rV_s^2 b_s(2-d_{w_s} b_s)>0.
$$
The lower diagonal entry stays strictly negative. Thus every stationary sequence approaching $w_s$ eventually consists of nondegenerate strict local maxima. For each of the two-line examples at this stage use the finite-interval approximation of Section 4 of the first paper, taking widths proportional to the respective line masses. After dividing by the common width scale there is $C^2$ convergence near this strict maximum, so a nearby strict maximum survives. Taking the width scale sufficiently small separately for each example gives the same supremum with full transmission on just two disjoint intervals.

Now shift both potentials by a fixed $L>0$ in the reflected coordinates, keeping $V$ unchanged. The new power divided by $V G_H$ equals
$$
      \int\frac{F(x-L)-F(y-L/r)}{g(x)}\,d\mu .
$$
The integrand extends continuously to the compactification jointly with $w$ near $w_s$, with value $e^L$ at positive infinity and $-e^{-L}$ at negative infinity. Hence the ratio of shifted power to original power tends to
$$
  \frac{1}{V_s}\left[
      \theta\frac{F(\xi-L)-F(\zeta-L/r)}{g(\xi)}
             +(1-\theta)e^L\right] .
$$
The original current is $VG_H$ by stationarity. As $L$ grows the expression diverges to positive infinity. Taking this limit **after** the stationary sequence limit gives a stronger obstruction than the failure of global optimality. Along any such sequence the stationary power as a fraction of the best power of the same device even at fixed voltage tends to zero. In particular no sequence of global maxima can approach $w_s$. The strict lower bound on $W_{\rm global}$ was proved by the two-interval construction in the first paper.
