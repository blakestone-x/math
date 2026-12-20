# Two distinct onset laws for excess voltage at maximum power

## 1. The result

Consider the direct two-terminal problem with independent lead potentials and fixed transmission spectra in the [threshold theorem](voltage.md). Let $r=T_C/T_H$ and $w=|\mu_C-\mu_H|/(T_H-T_C)$. Use the [local and global voltage ceilings](stationary.md) $W_{\rm local},W_{\rm global}$ and the single-line benchmark $w_0(r)$. These ceilings agree with $w_0$ through $r=r_c=0.860005510\ldots$. For $r>r_c$ both rise above $w_0$. How fast do they separate?

**Theorem.** As $r\downarrow r_c$ from above there are finite positive constants $K_l,K_g$ such that
$$
 \begin{aligned}
   W_{\rm local}-w_0(r)&\sim K_l (r-r_c)^2,\\
   W_{\rm global}-w_0(r)&\sim K_g (r-r_c)^{1/(1-r_c)} .
 \end{aligned}
$$
The global exponent is approximately $7.14314$. The same laws and constants hold for all the spectrum classes in the preceding paper, including one channel with two disjoint full-transmission intervals. We give the leading coefficients below. In the global construction the second interval is logarithmically far from the first in units of the hot temperature.

Keep $x_*,y_*,a,b,c,d$ from (2) and (3) of the threshold proof, so
$$
 g=F(1-F),\qquad F(x)=\frac{1}{1+e^x},\qquad
 c=\frac{2b}{1+ab},\quad d=\frac{2a}{1+ab}.
$$
All of these single-line parameters depend on $r$. A subscript $c$ indicates evaluation at $r_c$, e.g. $w_c=w_0(r_c)$, $x_c=x_*(r_c)$ and $y_c=y_*(r_c)$. Write
$$
 \epsilon=1-c(r),\quad t=\frac{1-r}r,\quad
 C_r=(1-d)e^{t w_0},\quad
 L=\frac1t\log\frac{C_r}{r\epsilon},\qquad
 \tau=e^{-L}.
$$
Here $C_c$ will denote $C_r$ at $r_c$. The sharper forms we prove are
$$
  W_{\rm local}-w_0\sim k_l\epsilon^2,\qquad
  W_{\rm global}-w_0\sim
       \frac{\epsilon\tau}{g(x_c)(2-d_c b_c)} .                        \tag{1}
$$
The coefficient $k_l$ is in Section 2. Since $\epsilon\sim\lambda(r-r_c)$ with $\lambda=-c'(r_c)>0$ as shown there, this gives
$$
 K_l=k_l\lambda^2,\qquad
 K_g=\frac{\lambda(r_c\lambda/C_c)^{1/t_c}}{g(x_c)(2-d_c b_c)} .
$$
Indeed $(t^{-1}-t_c^{-1})\log\epsilon\to0$ and $1+1/t_c=1/(1-r_c)$.


## 2. A transverse threshold and a quadratic local law

For the transversality assertion write $p=e^{-x_*}$. With $a=(1-p)/(1+p)$ and $b=\sqrt{1-r(1-a^2)}$ the defining equation for $p=p(r)$ is
$$
 H(p,r)=\frac{-\log p-2r\operatorname{atanh} b}{1-r}-\frac2{a+b}=0 .
$$
We have $H_p<0$. On the curve $r=R(p)$ of (4) in the threshold proof, $c(p,R(p))=1$ and $H(p,R(p))=Z(p)$ with $Z'<0$. Consequently
$$
 1-R'(p)p'(r)=\frac{Z'(p)}{H_p(p,r)}>0
$$
at the intersection. Since $\partial_r c$ at fixed $p$ is negative, the full derivative there is $c'(r_c)=\partial_r c\,(1-R'p')<0$.

Use $x=E-h$, $y=x+t(x-w)$ in hot temperature units, with positive voltage after reflection. Define
$$
 \begin{aligned}
 D_w(x)&= c g(x)-d g(y)-F(x)+F(y),\\
 D_w^*(x)&=g(x)-[1-t(w-1)]g(y)-F(x)+F(y),\\
 J(x,w,r)&=\frac{D_w^*(x)}{g(y)}
        =t(w-1)-\frac{F(x)^2-F(y)^2}{g(y)}.
 \end{aligned}
$$
The local ceiling solves $\min_x J(x,w,r)=0$. Near $(w_c,r_c)$ this minimum is analytic with a unique nondegenerate minimizing point by the strict logarithmic curvature at the maximum in Section 2 of the [stationary analysis](stationary.md). That argument applies also at $r_c$, where $D_{w_c}^*=D_{w_c}\ge0$ and the minimum is at $x_c$.

Along $w=w_0(r)$ we have
$$
 J(x_*,w_0,r)=0,\qquad
 J_x(x_*,w_0,r)=\epsilon\,\frac{b/r-a}{r}.
$$
Let $\kappa=J_{xx}(x_c,w_c,r_c)>0$, $\gamma=J_w(x_c,w_c,r_c)>0$. The second sign follows from strict decrease of $(F(x)^2-F(y)^2)/g(y)$ in $w$ at this point. Taylor expansion about $x_*$ gives a minimizing displacement $-\epsilon(b_c/r_c-a_c)/(r_c\kappa)+o(\epsilon)$ and minimum
$$
       -\frac{\epsilon^2(b_c/r_c-a_c)^2}{2r_c^2\kappa}+o(\epsilon^2).
$$
Since the minimized function has derivative $\gamma$ in $w$ at the threshold, this proves the first law in (1), with
$$
                   k_l=\frac{(b_c/r_c-a_c)^2}{2r_c^2\kappa\gamma}.
$$


## 3. A comparison of the full Fermi profile with two exponentials

The next pointwise inequality determines the leading global coefficient. For this section alone set $r=r_c$. Write
$$
     \Phi(z)=F(x_c+z)-F(y_c+z/r),
       \qquad N(z)=e^{-z}-r e^{-z/r}.
$$
Both functions are positive at zero and stationary there. We claim
$$
                   \frac{\Phi(z)}{\Phi(0)}
                   \ge\frac{N(z)}{1-r}                              \tag{2}
$$
on the entire real line, with equality only at zero. The ratio of the two sides as $z\to+\infty$ is strictly greater than one.

Put
$$
 A=e^{-x_c},\quad B=e^{-y_c},\quad q=B/A,\quad
 n=1/t_c,\quad m=\frac{w_c}{(1+A)^2},\quad s=e^{-t_c z}.
$$
The [rational brackets](voltage.py) and the boundary formulas $B=A/(1+2A)$, $w_c=(1+A)(1+3A)/(1+2A-A^2)$ give
$$
 .099<A<.1,\quad .082<B<.09,\quad
 .83<q<.84<r,\quad 6<n<7,\quad .99<m<1.
$$
Since $\Phi(0)=(1-r)w_c g(x_c)$, inequality (2) is equivalent to
$$
         1-qs\ \ge\ m(1-rs)(1+A s^n)(1+B s^{n+1}).                 \tag{3}
$$
The limit ratio at $s=0$ is $1/m>1$. For $1/r\le s\le1/q$ the signs give strict inequality. For $s>1/q$, $(qs-1)/(rs-1)<1$ while $m(1+A s^n)(1+B s^{n+1})>1$.

For $0<s<1/r$ take the logarithm of the ratio in (3). Its derivative has the sign of $1-U(s)$ with
$$
 U(s)=\frac{(1-rs)(1-qs)}{r-q}
 \left(\frac{n A s^{n-1}}{1+A s^n}
 +\frac{(n+1)B s^n}{1+B s^{n+1}}\right).
$$
Stationarity gives $U(1)=1$. At $s=1$ the logarithmic derivative of the parenthesized sum is at most $n$, whereas the prefactor contributes $-r/(1-r)-q/(1-q)<-n$. Thus $U'(1)<0$.


In fact $\log U$ is strictly concave in $s$. To see this, $1/r<1.17$ gives $A s^n<.32$, $B s^{n+1}<.32$. Each summand inside the parentheses has logarithmic second derivative at most $-(n-1)/s^2$, since $\log(1+C s^j)$ is convex for $C s^j\le j-1$. The two logarithmic first derivatives multiplied by $s$ are
$$
       n-1-n\frac{A s^n}{1+A s^n},\qquad
       n-(n+1)\frac{B s^{n+1}}{1+B s^{n+1}} .
$$
Their difference has modulus below three since each fraction is below $1/4$. In the second derivative of the log of the sum, the weighted mean of the two logarithmic second derivatives therefore receives a variance correction at most $9/(4s^2)$. The result is negative, and the prefactor is itself log concave.

Since $U(0+)=0$, the set $\{U>1\}$ is an interval ending at one. The log ratio in (3) first rises from a positive limit, falls to zero at $s=1$, and rises thereafter. This proves (2).

## 4. The tail at the single-line optimum

Return to $r>r_c$ approaching the threshold. With $u=e^{-x}$ and $q=F(y)$ evaluated at $w=w_0(r)$ we have the exact identity
$$
 \frac{D_{w_0}(x)}{g(x)}=-\epsilon-u+
             \frac{q(1-d+dq)}{g(x)}.
$$
Hence for all sufficiently large $x$,
$$
 \frac{D_{w_0}(x)}{g(x)}=-\epsilon+C_r e^{-tx}+O(e^{-x}),            \tag{4}
$$
uniformly near $r_c$. At $x=L+z$, on every region $z\ge-R$ for fixed $R$, this gives
$$
 \frac{D_{w_0}(L+z)}{\epsilon\tau e^{-z}}
       =-(1-r e^{-tz})+o(1)                                       \tag{5}
$$
uniformly, since $\tau=o(\epsilon)$ and $C_r e^{-tL}=r\epsilon$.

On the other hand for each fixed large $A$ one has $D_{w_0}(x)\ge0$ for $x\le A$ sufficiently near $r_c$. Indeed the strict inequality for $x\le w_0$ follows directly from $d<c$ and $d<1$. On the remaining compact set the threshold proof gives strict positivity off $x_c$, and the zero at $x_*(r)$ persists with vanishing first derivative. Its second derivative is positive at the threshold by Section 2, because there $D^*=D$.


## 5. An upper bound from one translated operating point

Consider any sequence of positive global power maxima with $w>w_0(r)$. Let $V=(1-r)w$. The local bound gives $w\to w_c$. At the same voltage, shift both potentials upward by $L-x_*$. The shifted current integrand as a function of $z=x-L$ becomes
$$
     \Phi_r(z)=F(x_*+z)-F\left(\frac{x_*+z-V}{r}\right).
$$
Write $B_0=(1-r_c)/\Phi(0)>0$. For each sufficiently small fixed $\eta>0$ we claim the following uniform inequality for all $x$ along the sequence:
$$
 D_{w_0}(x)+(1+\eta)B_0\epsilon\tau\,\Phi_r(x-L)
                  \ \ge\ -O(\epsilon\tau^2)g(x).                  \tag{6}
$$

First, on $z\ge-R$, divide the left side by $\epsilon\tau e^{-z}$. By (5) it converges uniformly to
$$
              e^z\big[(1+\eta)B_0\Phi(z)-N(z)\big].
$$
Indeed $e^z\Phi_r(z)$ and $r e^{-tz}$ extend continuously to $+\infty$ jointly with the parameters near their limits. The displayed limit is strictly positive for all sufficiently small $\eta>0$, including at infinity. This follows from (2), with its only equality at $z=0$ where $\Phi$ is positive, by compactness on $[-R,+\infty]$.

For $x\ge A$ and $z<-R$, choose $A$ large enough in (4) that
$$
       D_{w_0}(x)/g(x)\ge \epsilon[-1+(r/2)e^{-tz}] .
$$
The absolute size of the added term in (6) divided by $g(x)$ is at most $8B_0\epsilon e^z$, using $g(x)\ge e^{-x}/4$ and $\eta<1$. Thus a single sufficiently large $R$ works, chosen before $\eta$. Finally on $x\le A$ the first term is nonnegative and $|\Phi_r(x-L)|=O(\tau e^x)=O(\tau g(x))$, by the left tails of the Fermi functions. This proves (6).


For the integration step put $G_H=\int g(x)\,d\sigma$ and $d\mu=g(x)\,d\sigma/G_H$ in the offset variable. These probability measures converge weakly to $\delta_{x_c}$ on the compactified line. Indeed
$$
      \int\frac{D_w(x)}{g(x)}\,d\mu=-(1-r)(w-w_0)\to0.
$$
The integrands extend continuously in all variables through both infinities with limits $c+1,c-1$ at the negative and positive ends, respectively. At threshold they are nonnegative and vanish only at $x_c$ and $+\infty$. Every weak limit therefore lies on those two points. Since $\int g(y)/g(x)\,d\mu=r$ and the limiting integrand has values $r_c,0$ respectively there, the limiting mass is entirely at $x_c$.

Write
$$
      A_r(x)=\frac{D_w(x)-D_{w_0}(x)}{(w-w_0)g(x)} .
$$
The derivative in the voltage parameter at any intermediate value $\widetilde w$ is
$$
       \frac{\partial_{\widetilde w} D_{\widetilde w}(x)}{g(x)}
           = t\,\frac{g(\widetilde y)}{g(x)}[1-d\tanh(\widetilde y/2)],
       \qquad \widetilde y=x+t(x-\widetilde w).
$$
It is jointly continuous through the compactification with zero endpoint values. Thus
$$
            \int A_r\,d\mu\longrightarrow (1-r_c)(1-d_c b_c).
$$
The translated point in (6) cannot have larger power, so $\int\Phi_r(x-L)\,d\sigma\le V G_H$ by the stationary equations. Integrating (6) and dividing by $G_H$ gives
$$
 (w-w_0)\left[(1-r)+\int A_r\,d\mu\right]
        \le(1+\eta)B_0\epsilon\tau V+O(\epsilon\tau^2).
$$
Since $\Phi(0)=(1-r_c)w_c g(x_c)$, letting $\eta\downarrow0$ proves the global upper coefficient in (1). The reasoning holds for every such sequence and hence for the supremum.


## 6. Matching the coefficient with two bands

Take a unit line at energy zero and a second line of mass $\alpha$ at $E_2=L-x_*$, with $0<\alpha<1$ fixed. Use the positive-polarity maximum near $h=-x_*$ and $V=(1-r)w_0$. Its displacement from this single-line optimum is $O(\tau)$. Indeed the second line contributes $O(\tau)$ to power and its first two derivatives on a fixed neighborhood, while the first line has a uniformly negative definite Hessian there. The perturbed maximum exists and is interior by uniform convergence and strict separation from the neighborhood boundary. The gradient equation gives the stated displacement estimate.

This is the global maximum for all sufficiently small $\epsilon$. If a competing sequence has unbounded potentials, pass to a subsequence escaping every compact set. The first line then contributes at most $o(1)$ by the single-line tail bound, while the second line gives at most $\alpha$ times the best single-line power. This cannot compete since the best single-line power tends to a strictly positive value. On bounded sets the second contribution vanishes uniformly, leaving only neighborhoods of the two first-line optima. Near the reflected optimum the second line contributes strictly negative power, while at the original positive optimum it contributes strictly positive power. Thus only the stated maximum survives.

Put $x_1=-h$, $x_2=E_2-h$, so $x_1=x_*+O(\tau)$ and $x_2=L+O(\tau)$. At this maximum
$$
  D_w(x_1)+\alpha D_w(x_2)
         +(1-r)(w-w_0)[g(x_1)+\alpha g(x_2)]=0 .
$$
At the first line $D_{w_0}(x_*)=\partial_x D_{w_0}(x_*)=0$, so
$$
 D_w(x_1)=(1-r)g(x_*)(1-db)(w-w_0)+O(\tau^2).
$$
At the second line the derivatives of $D$ in $w,x$ are $O(\tau)$ locally, giving
$$
 D_w(x_2)=D_{w_0}(L)+O(\tau^2)
       =-\epsilon\tau(1-r_c)+o(\epsilon\tau)
$$
by (5). Substitution yields
$$
     w-w_0\sim\frac{\alpha\epsilon\tau}{g(x_c)(2-d_c b_c)} .
$$

For each such $r$ the unique global maximum is nondegenerate. The same finite-interval approximation and compactness argument as in Section 4 of the [threshold theorem](voltage.md) preserve it nearby. Choose widths proportional to the line masses and sufficiently small for a voltage error $o(\epsilon\tau)$ as $r\downarrow r_c$. This proves the lower coefficient with any fixed $\alpha<1$. Taking $\alpha\uparrow1$ completes the proof.
