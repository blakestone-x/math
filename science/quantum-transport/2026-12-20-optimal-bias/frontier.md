# The whole power frontier at a minimum optimal voltage

## 1. The problem and solution

Use the fixed two-terminal model of the [threshold theorem](voltage.md). A designer may choose any measurable transmission $0\le f(E)\le1$ on the energy line. After this choice both lead potentials may vary independently. There is **no heat constraint**. Require the device to reach maximum power at a normalized voltage
$$
                w=\frac{|\mu_C-\mu_H|}{T_H-T_C}\ge W .
$$
All voltages, including those below $W$, still compete in defining the maximum.

Write $r=T_C/T_H$, $s=1-r$. Use $T_H$ as energy unit and take the common Landauer prefactor as one. Let $w_0=w_0(r)$ be the normalized voltage at maximum power of a line. The step value $w_d=1.14455\ldots$ solves
$$
       \log(1+e^{-w_d})=w_d F(w_d),\qquad F(x)=\frac1{1+e^x}.
$$

**Theorem.** For every $0<r\le r_c=0.860005510\ldots$ the following gives the largest attainable power.

* For $W\le w_d$ a step at the crossing energy attains $s^2 w_d\log(1+e^{-w_d})$.
* For $w_d<W<w_0$ there is a unique width $\ell>0$ whose full interval reaches its global maximum at $w=W$. This interval gives the largest possible power.
* For $W\ge w_0$ no positive power is possible at a qualifying global maximum.

In the first two cases the transmission is unique up to translation, simultaneous reflection and changes on null sets. The answer is unchanged if the comparison is enlarged to **all positive stationary points** in the two potentials, whether or not they maximize power on their own device. The width decreases continuously from infinity to zero as the target rises from $w_d$ to $w_0$. The proof is analytic for $r\le1/2$ and uses a small integer-interval check to reach $r_c$.

The temperature restriction matters. Above $r_c$ there are two-interval examples exceeding $w_0$ even at global maximum power. The [onset cost law](cost.md) describes the limiting power frontier there near the transition.


## 2. Maximizing power on one interval

Choose positive voltage $V=v-h=sw$ by reflection. Put $x=E-h$, $y=(x-V)/r$, $g(x)=F(x)(1-F(x))$, $\phi=F(x)-F(y)$. Then $P=V\int\phi f\,dE$. As $\phi>0$ precisely for $x>w$, at each $w>0$ the step $x>w$ is uniquely optimal among all transmissions. Its power is $s^2 w\log(1+e^{-w})$. The sole positive maximizer is $w_d$ since $\log(1+e^{-w})/F(w)$ has derivative $e^w\log(1+e^{-w})-1<0$. In particular $w_d>\log 3$, as $(4/3)^4>3$. The corresponding fixed step is stationary in both potentials, so by the threshold theorem $w_d<w_0$ for $r\le r_c$.

For a given finite width $\ell>0$ optimize $sw\int_{x_1}^{x_1+\ell}\phi\,dx$ over $x_1,w$. A positive maximum exists. The step bound confines $w$ to a compact subinterval of $(0,\infty)$ near the maximum. On that subinterval power tends uniformly to zero as $|x_1|\to\infty$. An optimum has $w<x_1<x_2=x_1+\ell$, since shifting right strictly improves a positive interval integral with $x_1\le w$. At the ends,
$$
           \phi(x_1)=\phi(x_2)=\eta>0.                              \tag{1}
$$

There is only one such optimum. On the wedge $x>w>0$ use
$$
 \phi=\frac{\sinh((y-x)/2)}
               {2\cosh(x/2)\cosh(y/2)} .
$$
The logarithm of $sw\phi$ is strictly concave in $(x,w)$ because the two negative log coshes have independent affine arguments, and both remaining log terms are concave. The interval integral is strictly log concave in $(x_1,w)$ on $x_1>w>0$. For detail, take two points in that wedge and let $x_i(u)$, $0<u<1$, be quantiles of the normalized positive densities on their respective intervals. At a fraction $\theta\in(0,1)$ the interpolated quantile sweeps the interpolated interval. The integrand at the interpolated point dominates the weighted geometric mean of its endpoint values, and the interpolated quantile derivative dominates the weighted geometric mean of the two derivatives. Multiplying and integrating yields log concavity, since each endpoint density times its quantile derivative equals its mass. The argument is strict for distinct controls since the quantile points differ on a set of positive measure if the voltages coincide but the intervals differ.


The maximizing normalized voltage $w(\ell,r)$ depends continuously on $(\ell,r)$. Indeed the compactness bounds are locally uniform, and the optimizer is unique. The maximum power increases strictly with $\ell$, since extending the interval to the right adds positive current at the previously optimal controls. As $\ell\downarrow0$, dividing by $\ell$ and using uniform convergence on compact control sets gives $w(\ell,r)\to w_0$. The bound $|x|F(|x|)$ on positive power density excludes escape in this limit. As $\ell\to\infty$, comparison with intervals starting at $w_d$ and the upper step bound give $w(\ell,r)\to w_d$.

For a target $w=W$ on the interior branch the two equations to evaluate the result are (1) and
$$
             \int_{x_1}^{x_2}\phi\,dx
                    =s w[F(x_1)-F(x_2)] .                          \tag{2}
$$
Equation (2) follows from stationarity in $h$ at fixed $v$. Together they imply stationarity in both potentials. A solution with $x_2>x_1>w$ is a maximum for its width by strict log concavity, and the resulting power is $s^2 w^2 [F(x_1)-F(x_2)]$.

## 3. A supporting inequality for arbitrary filters

At a maximizing interval put $p_i=F(x_i)$, $q_i=F(y_i)=p_i-\eta$ and
$$
 \begin{aligned}
   U&=1-p_1-p_2,\quad N=U(1+\eta)+2p_1p_2,\\
   C&=(U+2\eta)/N,\qquad D=U/N .
 \end{aligned}
$$
We have $0<D<1$ and $C>D$. Define the signed density
$$
       B(x)= Cg(x)-Dg(y)-\phi .
$$
The coefficients make $B(x_1)=B(x_2)=0$, by substitution of $q_i=p_i-\eta$.


**If $C\ge1$, $B$ is negative on the open interval and strictly positive outside its closure.** For $x\le w$ positivity follows from $C>D$ and strict decrease of $F(y)-Dg(y)$. For $x>w$ the derivative can vanish at most twice, by the shape argument in Section 3 of the [threshold proof](voltage.md). More explicitly put $A=\tanh(x/2)$, $B_1=\tanh(y/2)$. The derivative is negative for $A\ge1/C$. Before then its sign is that of
$$
        \frac{r g(x)(1-CA)}{g(y)(1-D B_1)}-1 .
$$
The ratio starts below one at $x=w$ whenever this range is nonempty. The set where its logarithmic derivative is positive is an interval by the concavity and monotonicity argument there for $r^{-1}L_D(B_1)-L_C(A)$. That step uses only $C\ge1$ and $0<D<1$. Thus the ratio can cross or touch one at most twice, using analyticity to exclude constant subintervals. Rolle's theorem gives a derivative zero strictly between $x_1,x_2$ and another strictly after $x_2$ since $B$ tends to zero at infinity and is analytic and nonconstant. Hence both endpoint zeros are simple and there can be no other zeros. The sign claim follows.

For an arbitrary stationary spectrum at this same voltage magnitude, the equations in the threshold proof give
$$
           \int B f\,dE=(C-rD-sw)\int g(x) f\,dE .
$$
The coefficient is negative by applying this identity to the interval. Among all $0\le f\le1$ the integral on the left is minimized uniquely by this full interval. Thus it maximizes the integral on the right of $g(x)f$, and therefore maximizes stationary power at this $w$.

The condition on $C$ is
$$
                \eta(1+p_1+p_2)\ \ge\ 2p_1p_2 .                    \tag{3}
$$
For $r\le1/2$ this holds strictly. Indeed
$$
 \frac{q_1}{q_2}
   =\left(\frac{p_1}{p_2}\frac{1-p_2}{1-p_1}\right)^{1/r}
                \frac{1-q_1}{1-q_2}
   >\left(\frac{p_1}{p_2}\right)^2 .
$$
This uses $(1-q_1)/(1-q_2)>(1-p_1)/(1-p_2)$. Substitution gives $\eta>p_1p_2/(p_1+p_2)$, which implies (3) since $p_1+p_2<1$.


## 4. Continuing the optimal interval

We show that for all $r\le r_c$ the maximizing interval of every finite width has $C>1$ and $w>w_d$. This holds for $r\le1/2$ by Section 3 and injectivity of $\ell\mapsto w(\ell,r)$. Indeed the supporting inequality gives a unique stationary optimizer at each such voltage, so two different widths cannot share it. By continuity and the two limits in Section 2 the map is then strictly decreasing from $w_0$ to $w_d$.

Now fix a width and increase $r$ from $1/2$. At a first failure of either strict inequality we would have $w=w_d$ with $C\ge1$, or $C=1$ with $w\ge w_d$. The former is impossible since the step at $w_d$ is stationary and has strictly higher power than a finite interval at that voltage. The latter is excluded by Section 5 below. Hence the two inequalities persist to $r_c$.

The same injectivity and continuity argument now applies for every $r\le r_c$. For a target $w_d<W<w_0$ each qualifying positive stationary point has $W\le w<w_0$ by the threshold theorem. Its power is bounded by that of the unique maximizing interval with this $w$. That width is at most the one for $W$, with equality only at $W$. Strict increase of optimal interval power with width proves the theorem.

## 5. Excluding the critical endpoint equations

Suppose (1)–(3) hold with equality in (3), $r\le r_c$ and $w\ge w_d$. Put
$$
 z=(p_1+p_2)/2,\qquad h=(p_1-p_2)/2,\qquad u=(h/z)^2 .
$$
Here $h$ denotes a half-difference of occupations. Since $p_1<F(\log 3)=1/4$ we have $z+h<1/4$, $0<h<1/8$ and $0<u<1$. In particular $h$ is positive. The cold endpoint occupations are $q_i=q\pm h$ with
$$
           q=z-\eta=\frac{z+2h^2}{1+2z} .
$$
For $0\le v<1$ define
$$
 A(v)=\sum_{j=0}^\infty\frac{v^j}{2j+1}
     =\frac{\operatorname{atanh}\sqrt v}{\sqrt v},\qquad A(0)=1.
$$
Use
$$
  B(d)=\frac{A(h^2/(1-d)^2)}{1-d},\quad
  T(d)=\frac{A(h^2/d^2)}d+B(d),\quad
  U(d)=\frac12\log\frac{(1-d)^2-h^2}{d^2-h^2}-B(d).
$$


Inverting the occupations gives $2hT(z)=x_2-x_1$ and $2hT(q)=y_2-y_1$. Also $U(z)=(x_1+x_2)/2-\log((1-p_2)/(1-p_1))/(2h)$, and likewise at $q$. The two logarithms are the hot and cold occupation integrals in their respective logit coordinates. Thus (2) and the common voltage offset give
$$
   t=\frac1r-1=\frac{T(q)-T(z)}{T(z)},\qquad
      J=(1+t)U(z)-U(q)=0.
$$
Use $q_1=p_1(1+2h)/(1+2z)$ and $q_2=p_2(1-2h)/(1+2z)$ to simplify
$$
 \begin{aligned}
  T(q)-T(z)&=2A(4h^2)+B(q)-B(z),\\
  U(q)-U(z)&=\frac12\log\frac{(1+2z)^2((1-q)^2-h^2)}
                          {((1-z)^2-h^2)(1-4h^2)}
                    +B(z)-B(q).
 \end{aligned}                                                      \tag{4}
$$

We have $t\ge t_c=1/r_c-1>.16278$. Since $B(q)<B(z)$,
$$
          t<2z A(4h^2),\qquad t<\frac{2h A(4h^2)}{\sqrt u\,A(u)} .
$$
These exclude $z\le.07$ and $u\ge.9$ respectively, using $h<1/8$. On the remaining rectangle $[.07,.25]\times[0,.9]$ in $(z,u)$ the [checker](frontier.py) discards boxes with $z+h>.25$, $t<.16278$ or $0\notin J$. It leaves only
$$
                   .089\le z\le.092,\qquad 0\le u\le.02 .
$$


At $u=0$, take $z_c=F(x_c)$ from the [single-line threshold](voltage.md). There $q=F(y_c)$ since the critical single-line coefficient is one. We have $T(z_c)=1/g(x_c)$, $T(q)=1/g(y_c)$, $t=t_c$ and $J=0$. The last identity follows from
$$
        x_c-r_c y_c=\frac{z_c-q}{g(x_c)}
                    =\frac1{1-z_c}-\frac{r_c}{1-q}.
$$
The bracket for $e^{-x_c}$ there places $.090<z_c<.091$. On the small rectangle the checker verifies
$$
          t_z>0,\quad J_z<0,\quad
          t_u+.022t_z<0,\quad J_u+.022 J_z<0 .
$$
On the segment $z=z_c+.022u$ both quantities therefore decrease strictly with $u$. This segment stays in the rectangle. For $u>0$, points to its left or on it have $t<t_c$ and points to its right have $J<0$. This excludes the remaining boxes.

## 6. Replay

~~~sh
python3 -B frontier.py
~~~

The [transcript](frontier.txt) records 16 derivative boxes and 993 outer subdivision tests. The checker uses integer endpoints on the $10^{-20}$ grid and calls the variable $z$ by the name $s$. It sets $h^2=z^2u$ and uses (4), so no square roots or singular evaluations at $u=0$ enter. Every operation rounds outward. In $A(v)$ the omitted terms starting at $n$ sum to at most $v^n/((2n+1)(1-v))$. For the derivative on $[0,.05]$ the terms through $j=18$ leave at most $.05^{18}/(2(1-.05))<10^{-20}$. Logarithms scale the argument by powers of two into $[1,2]$ and use $\log x=2y A(y^2)$ with $y=(x-1)/(x+1)$. The small-rectangle test differentiates the interval expressions in both variables. Use Python 3 with assertions enabled.
