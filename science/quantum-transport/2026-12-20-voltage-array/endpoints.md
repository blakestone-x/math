# The two ends of the interval transition

Let $\ell_\dagger,w_\dagger$ be the unique critical width and normalized voltage of [the transition theorem](transition.md), and $P_\dagger$ the maximum power of that full interval. A voltage requirement slightly above $w_\dagger$ allows multiple bands to beat every qualifying interval. Here we compute where the change occurs in two limits. All quantities use hot-temperature units and a unit Landauer prefactor.

## 1. Approaching the threshold

As $r\downarrow r_c$ let $\delta=r-r_c$. Use $s,u,t,J$ from the transition proof. Evaluate the following constant at $s=F(x_c),\ u=0$.
$$
      U_*=\frac{-J_s}{r_c^2(t_u J_s-t_s J_u)}>0 .
$$
Here $x_c$ is the single-line optimum at threshold. With $g_c=g(x_c)$ and $V_c,K,\chi$ of the [power cost law](../2026-12-20-optimal-bias/cost.md), we have
$$
   \boxed{\quad
   \ell_\dagger\sim\frac{2F(x_c)}{g_c}\sqrt{U_*\delta},
       \quad w_0(r)-w_\dagger\sim K\chi\,\ell_\dagger^2,\quad
       P_\dagger\sim V_c^2 g_c\,\ell_\dagger .
   \quad}                                                        \tag{1}
$$
Thus the voltage range where one band loses optimality extends below $w_0$ by order $\delta$, whereas the [excess above](../2026-12-20-optimal-bias/onset.md) that benchmark is of much smaller order $\delta^{1/(1-r_c)}$.

Indeed $t=1/r_c-1$, $J=0$ and $J_s<0$ at that point by Section 5 of the [finite frontier proof](../2026-12-20-optimal-bias/frontier.md). The positive determinant from the transition proof includes $u=0$. Both equations are analytic near that point via the series for $A$. Consequently $s,u$ are analytic in $r$ there and implicit differentiation gives $u'(r_c)=U_*$. For $\delta>0$ small this branch has $u>0$ and gives physical endpoints. The upper and lower hot offsets tend to $x_c$, the cold ones to $y_c$, and the voltage to $w_c$ in normalized units. Hence the endpoints meet $x_2>x_1>w>0$, and the two stationarity equations suffice for optimality at this width. The unique transition is therefore this branch. Its width $2s\sqrt u\,T(s)$ has the stated expansion since $T(s)\to1/g_c$. The power follows from stationarity $P=V^2(p_1-p_2)$.


To obtain the voltage coefficient, take midpoint and voltage as controls of the interval divided by its width. This averaged power is even analytic in width near zero, with a nondegenerate optimizer at width zero by the [single-line proof](../2026-12-20-optimal-bias/voltage.md). Thus the midpoint and normalized voltage displacements from $x_*(r),w_0(r)$ are $O(\ell_\dagger^2)$ uniformly near $r_c$. Average the stationary identity
$$
             D_w(x)+(1-r)(w-w_0)g(x)
$$
of the single-line proof over the interval. The average vanishes. At $w=w_0$ this function has a double zero in $x$ at $x_*$, and its $w$ derivative there is $(1-r)g(x_*)(2-db)$ in that notation. The average of $(x-x_*)^2$ is $\ell_\dagger^2/12+O(\ell_\dagger^4)$. Taylor expansion gives
$$
   w_0-w_\dagger\sim
      \frac{D_{w_c}''(x_c)}{24(1-r_c)g_c(2-d_c b_c)}\,\ell_\dagger^2,
$$
as claimed.

## 2. Approaching equal temperatures

Put $t=1/r-1$, $p_d=F(w_d)$, $g_d=g(w_d)$ and
$$
        C=2\operatorname{atanh}p_d,\qquad B=(1-e^{-C})e^{-w_d},
       \qquad P_d=(1-r)^2 w_d\log(1+e^{-w_d}).
$$
As $t\downarrow0$,
$$
 \boxed{\quad
    \ell_\dagger=C/t+o(1),\qquad
    w_\dagger-w_d\sim \frac{(w_d-1)B}{2p_d-w_d g_d}\frac{e^{-C/t}}t,
    \qquad P_d-P_\dagger\sim t w_d B e^{-C/t}.
 \quad}                                                          \tag{2}
$$
In particular the region above the step voltage where a single full interval is optimal becomes exponentially narrow.


**Proof.** Abbreviate $w=w_\dagger$ and $\ell=\ell_\dagger$. The critical equations give $t=H/T(s)$ and $t\ell=2hH$. In the entire region of Section 2 of the transition proof $H=2A(4v)+B(q)-B(s)$ is bounded above and bounded away from zero. Here $B(d)$ is the function there, with $B(s)\le1/(1-s-h)\le4/3$. Thus $u\to1$ since $s\ge.04$. Hence $h$ is bounded below and $\ell\ge c/t$ for some constant $c>0$. We have $x_1$ in a bounded range, so
$$
     p_2\asymp e^{-\ell},\qquad
     \frac{q_2}{p_2}=\frac{1-2h}{1+2s},\qquad
     \eta=p_2-q_2\asymp p_2 .
$$
The other endpoint equation $\eta=F(x_1)-F(x_1+t(x_1-w))$ now gives
$$
              x_1-w=(1+o(1))\,\eta/(t g(w)).
$$

Write $L_0(x)=\log(1+e^{-x})$ and
$$
     S(x)=L_0(x)-r L_0(x+t(x-w))-(1-r)wF(x).
$$
This is the integral of $\phi-Vg(x)$ from $x$ to infinity. At the interval maximum $S(x_1)=S(x_2)$, while $S(w)=(1-r)[L_0(w)-wF(w)]$. On the lower omitted segment $\phi$ is $O(\eta)$, and $g(x)=g(w)+o(1)$. Therefore
$$
     S(x_1)=S(w)+r w\eta+o(\eta),\qquad
     S(x_2)=p_2-r q_2+O(t p_2+p_2^2)=\eta+o(\eta).
$$
The unique positive root of $L_0(w)-w F(w)$ is $w_d$. Since $w$ lies in a compact positive range, it tends to $w_d$. The derivative there is $-2p_d+w_d g_d<0$ as $w_d<2$. This shows
$$
             w-w_d\sim \frac{w_d-1}{2p_d-w_d g_d}\,\frac{\eta}{t}.
$$


Consequently $s,h=p_d/2+O(\eta/t)$ individually and $q=s-\eta$. The regular formula for $H$ yields $t\ell=2hH=C+O(\eta/t)$ since the leading term is $4h A(4h^2)=2\operatorname{atanh}(2h)$. As $\eta$ is exponentially small in $1/t$ this gives $\ell=C/t+o(1)$. Now $x_1\to w_d$ and $q_2/p_2\to(1-p_d)/(1+p_d)=e^{-C}$, so $\eta\sim B e^{-C/t}$.

Finally, using the step at $w$ instead of $w_d$ costs $O(t^2(w-w_d)^2)=O(\eta^2)$ power by stationarity of the step optimum. At $w$, replacing the step by the interval drops current $O(\eta^2/t)=o(\eta)$ below $x_1$ and $(1+o(1))\eta$ above $x_2$ by the same integral estimates. Multiplying by $V=(1-r)w\sim t w_d$ gives the last relation in (2).
