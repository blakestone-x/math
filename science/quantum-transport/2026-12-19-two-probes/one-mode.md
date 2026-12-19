# Opposite-end bound at small relative logit offsets

This is a separate analytic alternative to [the compact certificate](compact.md) for one mode. Here $s,r$ are $a,1-b$ of [the outer proof](outer.md), the offsets $\alpha,\beta$ are $cu,cw$ there, and $L$ here is $c$ times the outer $L$. The weights are the outer prices subtracted from $1-t$.

**Scope.** One mode per terminal. Assume fixed external temperatures, variable bias, and write
$v=V/(T_H-T_C),\ g=1/T_C-1/T_H,\ x=g(E-T_H v),\ m=1/(T_H g)$.
Use logits $u_i=(E-\mu_i)/T_i$ with
$$
u_H=v+mx,\quad u_C=u_H+x,\quad
u_A=u_H+\alpha+sx,\quad u_B=u_C-\beta-rx.
$$
If $|s|+|r|\le1/8$ and $(|\alpha|+|\beta|)/v\to0$ along any sequence $\delta\to0$, then
$$
\limsup P/(K_*\delta^2)< 3 .
$$
In fact the right hand side can be replaced by 2.93 with a non-strict comparison. The shifts may be arbitrarily large compared with the Carnot window. The argument needs no compactness of $v$.

**Dual.** Put $h=V\delta/[T_C(1-\delta)]$, $L=3h/2$, $t=x/L$, $a=\alpha/L$, $b=\beta/L$.
Define $z_i=(u_i-u_H)/L$, so
$$
z_H=0,\quad z_C=t,\quad z_A=a+st,\quad z_B=t-b-rt .
$$
Write $I=\int j_H$. Entropy balance and efficiency give $\int x j_H\le h I$. Any pair of affine probe weights and $w_H=1-t,w_C=0$ therefore satisfy
$$
I\le 3\int\sum_{i<j} T_{ij}(w_i-w_j)(f_i-f_j)\,dE .
$$
Choose $w_A=1-t+c_A(a+st),\ w_B=-c_B(b+rt)$ with $c_A,c_B\ge0$.
The HA and BC products are nonpositive. The four other edges form a bipartite graph between HA and CB. Nonnegative capacities have row and column sums at most one, so the sum is bounded by a maximum over partial matchings. This uses only the two-by-two doubly substochastic matching property.

Let $F(u)=e^{-u}/(1+e^{-u})^2$. Everywhere a remaining edge product is positive, the bounds below confine its support to $|t|\le C(1+|a|+|b|)$ with an absolute constant $C$. Then all logits there are at least $(1-o(1))v$. The mean value theorem gives
$$
I\le 3L^2 g^{-1} F((1-o(1))v)\int M(t)\,dt,\quad
M=\max_{\text{partial matchings}}\sum_{ij}(w_i-w_j)(z_j-z_i).
$$
The maximum includes the empty matching. Since $K_*=(9/8)(T_H/T_C)(T_H-T_C)^2\max_{v>0}v^3F(v)$, this implies
$$
P/(K_*\delta^2)\le(1+o(1))6\int M(t)\,dt .
$$

**Small shifts.** In this section only, the letter $N$ is a displacement, and all terminals have one mode. Suppose $N=\max(0,-a)+\max(0,-b)\le.21$ and $\max(a,b)<.42$.
Take $c_A=c_B=0$. Each crossing edge contributes $(1-t)$ times one of $t,t-a-st,t-b-rt,t-a-b-(s+r)t$.
A matching uses each correction at most once. For $0\le t\le1$ this gives $M\le (1-t)((2+1/8)t+N)$, for $t<0$ it gives $M\le (1-t)[(7/8)t+N]_+$, and for $t>1$ each term is nonpositive. Hence
$$
6\int M\le 2+1/8+3N+3N^2/(7/8)+N^3/(7/8)^2<2.93 .
$$

**Remaining shifts.** Interchanging the letters $(a,s)$ and $(b,r)$ is harmless. Algebraically this reverses both differences by replacing $z$ by $t-z$, $w$ by $1-t-w$, then exchanging H with C and A with B. Set $c_B=1,c_A=1-q/a$ with the choice of nonzero $a$ and $q$ below.
Use the sum of four separate positive parts as an upper bound. For slopes $d,f>0$,
$$
6\int[(dt-k)(l-ft)]_+\,dt=|dl-fk|^3/(d^2 f^2),
$$
where the positive support is between the roots, in either order. Thus with $D=1-s-r$, the contributions are
$$
1,\quad (1-r)^{-1},\quad
\frac{|1-s-q|^3}{(1-s)^2(1-c_A s)^2},\quad
\frac{|D-q(1-r+s b/a)|^3}{D^2(1-c_A s-r)^2}
$$
for HC, HB, AC, AB respectively.

* If a positive shift dominates in absolute value and is at least .42, select it as $a$ and set $q=.42$. Then $0\le c_A\le1$. If $s\ge0$, the AC and AB numerators before cubing are nonnegative and no greater than $.58(1-s)$ and $.58D$, respectively. Each contribution is at most $.58^3/(7/8)$. If $s<0$, the AC contribution is bounded by $(9/8-.42)^3/(9/8)^2$, using $1-c_A s\ge1$. The AB contribution is at most $(9/8-.42\cdot7/8)^3/((9/8)^2(7/8)^2)$, since $1-r+s b/a\ge7/8$, $1-c_A s-r\ge7/8$ and $(y-k)^3/y^2$ increases for $y\ge k>0$. The four contributions sum to less than 2.88.
* Otherwise $N>.21$. Among the negative shifts take as $a$ the one maximizing $|a|/|s|$, counting zero slope as infinite. Put $q=.8$. Then $|s/a|\le(1/8)/.21$ by the weighted average, and $c_A\ge1$. If $b<0$ we have $|s b/a|\le|r|$. If $b\ge0$ then $b/|a|\le2$, as either $b<.42$ or $b\le|a|$. In either case
$$
|1-s-q|\le .325,\quad
|D-q(1-r+s b/a)|=|.2-.2r-s-.8s b/a|\le.325 .
$$
For $b\ge0$ use $|1+.8 b/a|\le1$. Both weight slopes in the denominators are at least $7/8-.8(1/8)/.21>0$. The total is at most
$$
1+8/7+2(.325)^3/[(7/8)^2(7/8-.8(1/8)/.21)^2]<2.72 .
$$
All slopes determining support have been bounded away from zero, while their intercepts are $O(1+|a|+|b|)$, including when $c_A$ is unbounded since $c_A a=a-q$. This proves the support assertion and the result.
