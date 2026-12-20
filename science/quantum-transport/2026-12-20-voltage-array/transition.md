# The unique transition from one band to multiple bands

## 1. Result

Consider the [minimum-voltage design problem](../2026-12-20-optimal-bias/frontier.md) at a temperature ratio $r=T_C/T_H$ strictly above [the threshold](../2026-12-20-optimal-bias/voltage.md) $r_c=0.860005510\ldots$. Write $w_d$ and $w_0(r)$ for the step and single-line voltages at maximum power.

**Theorem.** There is exactly one transition voltage
$$
                   w_d<w_\dagger(r)<w_0(r).
$$
It is real analytic in $r$. For a requirement of normalized voltage at least $W$ at global maximum power,

* a full interval is optimal for $w_d<W\le w_\dagger$, uniquely up to translation, reflection and null sets,
* two full intervals can beat **every** single interval for $w_\dagger<W<w_0$.

For $W\le w_d$ a step remains optimal. For $W\ge w_0$ no finite full interval qualifies, even though two full intervals can reach strictly above $w_0$. In the regime where two bands beat one this theorem leaves open the best possible power over arbitrary spectra.

## 2. Critical endpoints

Use $F(x)=(1+e^x)^{-1}$, $g(x)=F(x)(1-F(x))$, $V=(1-r)w$, $y=(x-V)/r$, and $\phi=F(x)-F(y)$. For a full interval of width $\ell$ use the positive maximizing voltage $w(\ell,r)$ and maximizing offset $x_1$. Put $x_2=x_1+\ell$, $y_i=(x_i-V)/r$, $p_i=F(x_i)$, $q_i=F(y_i)$. Define
$$
  \eta=\phi(x_1),\qquad Z=(1+p_1+p_2)\eta-2p_1p_2 .
$$
By the [interval test](band-test.md), $w$ decreases strictly from $w_0$ to $w_d$ as width increases. The maximizing controls are real analytic by nondegeneracy. $Z$ starts strictly negative for small widths and is strictly positive for sufficiently large widths. The theorem follows from the test if we show that at every zero,
$$
                      \frac{dZ}{d\ell}>0.                         \tag{1}
$$
There will then be a unique critical width $\ell_\dagger(r)$ and $w_\dagger=w(\ell_\dagger,r)$.

At such a zero write $p_i=s\pm h$, $u=(h/s)^2$, $v=h^2=s^2u$. Here $h$ denotes a half-difference of occupations. We have $0<u<1$ and $s+h<1/4$ since $x_1>w>w_d>\log 3$. Also $s>.04$. Indeed $x_1$ is to the left of the maximizer of $\phi$ on $x>w$, given by $g(y)=r g(x)$. This maximizer increases with $w$ by the monotonicity of $(x-r y)/(1-r)$ along that equation as in Section 2 of the threshold proof. Thus $x_1<x_*$, the single-line offset at $w_0$. With $a=\tanh(x_*/2)$ we have
$$
       x_*=w_0+\frac{r(y_*-x_*)}{1-r}<2/a
$$
by $w_0<1/a$, $y_*-x_*\le -(\log r)/a$ and $-r\log r<1-r$. Hence $x_*<2.4$ by $e^{2.4}>11$, so $p_1>F(2.4)>.08$ by $e^{2.4}<11.5$.


At equal endpoint values of $\phi$ and $Z=0$ we have $q_i=q\pm h$ with $q=(s+2v)/(1+2s)$. Recall Section 5 of the [finite frontier proof](../2026-12-20-optimal-bias/frontier.md). Define
$$
  A(z)=\sum_{j=0}^\infty\frac{z^j}{2j+1},\quad
  B(d)=\frac{A(v/(1-d)^2)}{1-d},\quad
$$
$$
  T(d)=\frac{A(v/d^2)}d+B(d),\quad
  U(d)=\frac12\log\frac{(1-d)^2-v}{d^2-v}-B(d).
$$
Use $L=T(s)$ and
$$
 \begin{aligned}
  H&=T(q)-T(s)=2A(4v)+B(q)-B(s),\\
  \Delta&=U(q)-U(s)
   =\frac12\log\frac{(1+2s)^2((1-q)^2-v)}{((1-s)^2-v)(1-4v)}
        +B(s)-B(q),\\
  t&=H/L,\qquad J=tU(s)-\Delta .
 \end{aligned}
$$
Here $H>0$ since $h<q<s<1/4$ and $T$ decreases there, by differentiating the two atanh terms. The critical equations are
$$
            t=\bar t:=1/r-1,\quad J=0,\qquad \ell=2h L .
$$

## 3. Orientation

The condition (1) is equivalent at a critical point to
$$
                           t_u J_s-t_s J_u>0 .                       \tag{2}
$$
To see this, at fixed $r$ take as functions of $(x_1,w,\ell)$
$$
  F_1=\phi(x_2)-\phi(x_1),\qquad
  F_2=\int_{x_1}^{x_2}(\phi-Vg(x))\,dx,\qquad F_3=Z .
$$
The upper left $2\times2$ Jacobian block has positive determinant at an optimum. Indeed $\partial_{x_1} F_1<0$ by the endpoint slopes, and along $F_1=0$ the derivative of $F_2$ in $w$ is the second voltage-parameter derivative of the placement-optimized power divided by $1-r$, strictly negative by [nondegeneracy](band-test.md). Hence the full determinant has the sign of $dZ/d\ell$, by elimination.

Change variables to $(s,u,\eta)$ using $p_i=s\pm s\sqrt u$, $x_i=\lambda(p_i)$ and $w=(x_1-r\lambda(p_1-\eta))/(1-r)$, where $\lambda(p)=\log((1-p)/p)$. This reverses orientation. The determinant for $(x_1,x_2)$ in $(s,u)$ is negative, $w_\eta<0$, and moving the voltage row to second place adds a minus sign. Eliminate $F_3=0$ with positive pivot $1+2s$.


On this surface put $y_i^*=\lambda(q\pm h)$. Then $y_1=y_1^*$ and
$$
        y_2-y_2^*=2hL(\bar t-t),\qquad F_1=F(y_2^*)-F(y_2).
$$
At a zero, $dF_1=-2hL g(y_2)dt$. In the cold integral in $F_2$ replace its upper limit in the cold coordinate by $y_2^*$, and replace $V$ by the mean of $x_i-r y_i^*$. Both changes are smooth multiples of $\bar t-t$. The result is
$$
     2h\left[B(s)-r B(q)-\tfrac12\sum_{i=1}^2(x_i-r y_i^*)\right]
             =-2hr\,[\bar t U(s)-\Delta].
$$
Thus $dF_2=-2hr\,dJ$ modulo $dt$ at a zero. The reduced determinant has the sign of $t_s J_u-t_u J_s$. Accounting for the orientation reversal gives (2).

## 4. Verifying the sign

The [interval checker](transition.py) proves (2) on all zeros of $J$ in
$$
     .04\le s\le .25,\qquad 0\le u<1,\qquad s+s\sqrt u\le .25.
$$
It includes $u=0$ by continuity. To keep all singular terms explicit define
$$
 \begin{aligned}
   z&=1-u,\quad M=A(u),\quad L=M/s+B(s),\\
   R_0&=\tfrac12\log(((1-s)^2-v)/s^2)-(1+s)B(s),\\
   R&=U(s)-sL=R_0-\tfrac12\log z-M,\qquad E=sH-\Delta .
 \end{aligned}
$$
Then $J=tR+E$. The code names $L$ by W.

For $z\ge10^{-8}$ use eight closed strips $10^{-j-1}\le z\le10^{-j}$, $0\le j<8$, and recursively bisect either coordinate. A box passes if $s+s\sqrt u>.25$, if $J$ excludes zero, or if (2) holds on the entire box.


For $0<z\le10^{-8}$ use $Y=1/t=L/H$. By cancellation of the $R$ terms,
$$
 \frac{z L}{t^2}(t_u J_s-t_s J_u)=
    (zY H_u-z L_u)(R_s+Y E_s)
        -(Y H_s-L_s)(zR_u+zY E_u).                                  \tag{3}
$$
Here $R_s=R_{0s}$, $R_u=R_{0u}+(M-1)/(2u)$ and $zM'=(1-zM)/(2u)$. The regular formulas for $H,\Delta$ give $E(s,1)=0$ identically, since $q=s$, $sH=\operatorname{atanh}(2s)=\Delta$ there. Thus $E_s/z$ lies in the interval for $-E_{su}$ on the strip up to $u=1$ at fixed $s$.

Use $1\le M\le\log(4/z)$ on this strip from $M=\operatorname{atanh}(\sqrt u)/\sqrt u$. Hence $0<zM\le2\cdot10^{-7}$ and $0<zM^2\le4\cdot10^{-6}$ by monotonicity of $z\log^2(4/z)$ and $\log(4\cdot10^8)<20$. The first product in (3) uses $zY=(zM/s+zB(s))/H$ and the stated bounds on $zM'$ and $E_s/z$. For the second product, put $f=1/M\in[0,1]$ and use
$$
 zM^2\left[\frac{Y}{M}H_s-\frac{L_s}M\right]
     \left[fR_{0u}+\frac{1-f}{2u}+\frac{Y}{M}E_u\right],
 \qquad \frac{Y}{M}=\frac{1/s+fB(s)}H,\quad
         \frac{L_s}M=-\frac1{s^2}+f\partial_s B(s).
$$
The derivative here includes $v=s^2u$. This strip splits only in $s$. The checker proves positivity directly on every surviving box, completing the proof.


## 5. Arithmetic and replay

Run from this folder with Python 3 and assertions enabled.

~~~sh
python3 -B transition.py
~~~

The [transcript](transition.txt) records 15,271 box tests and 3,891 boxes certified by a positive determinant. The script reuses [frontier.py](../2026-12-20-optimal-bias/frontier.py) for $10^{-20}$ outward integer intervals, logarithms and the small-argument series. It propagates value, $\partial_s,\partial_u,\partial_{su}$ by the product, quotient and chain rules. For the function $A$ and its first two derivatives, monotonicity by the positive series allows endpoint evaluation. At arguments less than $1/4$, the 40 terms used for each derivative leave less than
$$
        4^{-40}\sum_{j=0}^\infty (42+j)4^{-j}<10^{-20}.
$$
At larger arguments $b$, integer square root encloses $\sqrt b$, then use the logarithm formula for atanh and
$$
    2b A'(b)=1/(1-b)-A(b),\qquad
    2b A''(b)=1/(1-b)^2-3A'(b).
$$
