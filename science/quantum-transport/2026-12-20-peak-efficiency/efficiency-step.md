# Efficiency at high peak power and a logarithmic law

## 1. The other end of the frontier

Use the [efficiency problem](efficiency-power.md) with one fully transmitting channel as the cap, $T_H=1$, a unit common Landauer prefactor, $r=T_C/T_H\in(0,1)$ fixed and $s=1-r$. Each device has a fixed measurable transmission. The two lead potentials are optimized independently for maximum power, with no heat constraint. The comparison among devices asks how high the efficiency can be at a prescribed **peak** power.

The absolute greatest peak power is $P_d$, attained by a perfect step at its crossing energy. Denote the hot heat and efficiency of this solution by $Q_d,\eta_d=P_d/Q_d$ and the normalized voltage by $w_d$. The formulas are given in Section 2 below.

**Theorem.** For $P<P_d$ sufficiently close to $P_d$, the greatest efficiency at peak power $P$ is attained by a single full finite interval with uniquely determined width. Equality requires this interval up to translation, reflection and changes on null sets. As in the [small-power theorem](efficiency-power.md), the comparison also holds against all positive stationary points. Putting $\delta=P_d-P$, we have
$$
        \eta_{\rm opt}(P)
          =\eta_d+A_d\,\delta\log(1/\delta)+O(\delta),
                 \qquad A_d=\frac{P_d}{s w_d Q_d^2}>0.
$$
Conversely, at efficiency at the power maximum required to be at least $\eta_d+\epsilon$, for sufficiently small $\epsilon>0$ the best peak power is on this same branch, with
$$
              P_d-P\sim\frac{\epsilon}{A_d\log(1/\epsilon)}.
$$

The logarithm comes from the energy of carriers in the removed upper tail. The theorem does not assume the optimal interval structure between the small- and large-power ranges.


## 2. Steps and intervals

As in [the efficiency theorem](efficiency.md), choose positive voltage by reflection and put $w=(\mu_C-\mu_H)/s$, $x=E-\mu_H$, $y=(x-sw)/r$. With $F(x)=(1+e^x)^{-1}$ and $\phi=F(x)-F(y)$, put
$$
                  p(x,w)=sw\phi,\qquad q(x,w)=x\phi .
$$
Integrating these kernels against a transmission $0\le f\le1$ gives power $P$ and hot heat $Q$ respectively. At a stationary setting the integrals of $p_x,p_w$ both vanish by the independent controls.

For fixed $w>0$, $p$ is positive exactly for $x>w$. Thus the optimal step gives
$$
 \begin{aligned}
 S(w)&=\int_w^\infty p(x,w)\,dx=s^2 w\log(1+e^{-w}),\\
             P_d&=S(w_d),\qquad Q_d=\int_{w_d}^\infty q(x,w_d)\,dx .
 \end{aligned}
$$
Here $\log(1+e^{-w_d})=w_d F(w_d)$ gives the unique maximum of $S$. Indeed $S'(w)/(s^2F(w))=\log(1+e^{-w})/F(w)-w$ has strictly negative derivative, starts positive and ends negative. In particular $S''(w_d)<0$.

For large finite $\ell$, optimize the interval $[a,a+\ell]$ in $a,w$ and write $W$ for its optimal voltage, $b=a+\ell$, and $P_\ell,Q_\ell$ for its optimal power and associated heat. These maxima exist, by comparison with $S$ and decay under translations to infinity at bounded positive $w$. At any such maximum,
$$
          p(a,W)=p(b,W)>0,\qquad \int_a^b p_w(x,W)\,dx=0.         \tag{1}
$$
The endpoint sign follows since the interval gives positive power and the endpoint kernels agree.

Testing $a=w=w_d$ gives $P_\ell\to P_d$, hence $W\to w_d$. Also $a\to w_d$ since $a>W$ and the omitted power between $W$ and $a$ tends to zero.

The objectives in $a,w$ converge locally in $C^2$ to $\int_a^\infty p(x,w)\,dx$. At $(w_d,w_d)$ the latter has negative definite Hessian. Indeed the $aa$ derivative there is $-p_x(w_d,w_d)<0$, and after maximizing in $a$ the second derivative is $S''(w_d)<0$. Thus for large $\ell$ the positive-voltage optimizer is unique and depends smoothly on $\ell$. The opposite polarity is tied by reflection about the interval center. Moreover $P_\ell$ increases strictly since extending the upper end adds positive power at the old setting. It covers a full neighborhood below $P_d$.

## 3. Strict supporting lines

Take $\nabla=(\partial_x,\partial_w)$ and choose $c\in\mathbb R^2$ by
$$
           \left[\int_a^b\nabla^2 p(x,W)\,dx\right] c
                             =-\int_a^b\nabla q(x,W)\,dx.
$$
The matrix is the Hessian in the previous paragraph, so $c$ exists and stays bounded as $\ell\to\infty$. Define
$$
 \lambda=\frac{q(b,W)+c\cdot\nabla p(b,W)}{p(b,W)},\qquad
                 L=q-\lambda p+c\cdot\nabla p.
$$
Then
$$
     \int_a^b \nabla L(x,W)\,dx=0,\qquad L(a,W)=L(b,W)=0 .        \tag{2}
$$
Indeed the gradient integral vanishes by (1) and the choice of $c$, so the two endpoint values agree and the choice of $\lambda$ makes them zero.

In a fixed compact positive voltage interval about $w_d$,
$$
    \phi(x,w)=e^{-x}\big[1+O(e^{-\alpha x})\big],\qquad
           \alpha=\min(1,1/r-1)>0\qquad(x\to+\infty).
$$
The relative error and its derivatives to any fixed order have the same exponential bound by the Fermi formula. Thus $\nabla p/p$ is bounded at the right end and $\lambda=b/(s W)+O(1)\to+\infty$.

For all large $\ell$ and all $w$ in that neighborhood, the negative region of $L$ is exactly one interval $(z_1(w),z_2(w))$. Both endpoints are smooth. To see this, on bounded ranges $L/\lambda\to-p$ in $C^2$, giving a single transverse zero $z_1=w+O(1/\lambda)$ near the crossing and no other bounded zeros. On the left tail $\phi=-e^x[1+O(e^{\alpha x})]$ with the same derivative convention. There $L/\phi=x-\lambda sw+O(1)$ is negative and hence $L>0$. On the right tail the ratio has the same formula and its $x$ derivative is $1+O(e^{-\alpha x})$. This gives a single further zero $z_2=\lambda sw+O(1)$ with $z_2'=O(\lambda)$, beyond which $L>0$. All bounds are uniform on the stated compact set.

Consequently
$$
       \Psi_\ell(w)=\int\min(0,L(x,w)/\lambda)\,dx
                    =\int_{z_1(w)}^{z_2(w)} L(x,w)/\lambda\,dx
                        \ \longrightarrow\ -S(w)
$$
in $C^2$ on that neighborhood. Indeed in the first derivative the boundary terms vanish. In the second derivative the lower endpoint term converges to its limiting counterpart since $z_1\to w$ in $C^1$. The upper term vanishes by exponential decay and the bound on $z_2'$. The bulk integrals of the derivatives converge uniformly by the same decay.

Choose the neighborhood small enough that $S''<0$. Then $\Psi_\ell$ is strictly convex for large $\ell$. By (2) its derivative vanishes at $W$, since there the two endpoints are $a,b$. Thus every stationary competitor in this neighborhood has
$$
     Q-\lambda P=\int L f\,dx
          \ \ge\ \lambda\Psi_\ell(w)
          \ \ge\ Q_\ell-\lambda P_\ell.                            \tag{3}
$$
Equality requires $w=W$ and $f$ equal to the full interval almost everywhere. Outside the neighborhood, $P\le S(w)$ has a fixed gap below $P_d$ and $Q\ge0$ at a positive-power setting by $(x-w)\phi\ge0$. As $Q_\ell$ is bounded and $\lambda\to\infty$, (3) holds strictly there too.

This proves the efficiency optimum at $P=P_\ell$. Furthermore $\lambda>Q_\ell/P_\ell$ for large $\ell$, so for every $P>P_\ell$ inequality (3) forces $Q/P>Q_\ell/P_\ell$. Thus the same intervals give the inverse frontier.

Both (3) and the small-power supporting inequalities persist under arbitrary time sharing of stationary devices, with heat and power averaged separately whenever the averages exist. Hence the two endpoint frontiers also hold in this enlarged comparison.


## 4. Tail calculation

By (1) and the simple crossing, $a-W=O(e^{-b})$. The omitted $p_w$ integrals from $W$ to $a$ and from $b$ to infinity are also $O(e^{-b})$, so $S'(W)=O(e^{-b})$ and $W-w_d=O(e^{-b})$. Thus $S(W)=P_d+O(e^{-2b})$. The lower omitted power is $O(e^{-2b})$ by the crossing. For the heat, changing $W$ to $w_d$ in the full step costs $O(e^{-b})$ by smoothness. Using the right-tail expansion in the upper omitted integrals gives
$$
       P_d-P_\ell=s w_d e^{-b}+O(e^{-(1+\alpha)b}),\qquad
       Q_d-Q_\ell=b e^{-b}+O(e^{-b}).
$$
With $\delta=P_d-P_\ell$ we have $b=\log(1/\delta)+O(1)$. Substitution into $P_\ell/Q_\ell$ gives the claimed logarithmic gain. The strict comparison following (3) and continuity give the inverse branch, whose asymptotic follows since $\epsilon\sim A_d\delta\log(1/\delta)$ implies $\log(1/\epsilon)\sim\log(1/\delta)$.
