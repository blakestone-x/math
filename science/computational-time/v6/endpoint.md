# Discounting reachable endpoints

This appendix restates the estimate from [the earlier sparse-speed paper](../v5/weaklimit.md) needed for (2) of [the finite-length proof](stone-iii.md). Use its normalized cone, minimizing form $\ell$, probability density $f(x)=a^{-1}e^{-D\ell(x)}\mathbf1_K(x)$ and $\lambda_0=e^{-D}/a$. Here $D$ is fixed and $T$ is an auxiliary block parameter.


Let $L=\log(1/p)$, $W=(1+\varepsilon)L/D$, $m=\lfloor TDW^2\rfloor$ and $\beta=D-u/W$ with $\varepsilon,T,u>0$ fixed. Put $\lambda=\lambda_0/p$. For two inserted points zero and $x$ let $q_m(x)$ denote the probability of a path of exactly $m$ retained edges between them through $m-1$ Poisson points. Define
$$
 M_m=\lambda\int_K e^{-\beta(\ell(x)-m)}q_m(x)\,dx.
$$
For independent increments of density $f$ write $U_j$ for cumulative level minus $j$, with $U_0=0$. Counting all retained paths from the inserted origin, the intensity per increment is $\lambda p=\lambda_0$, so the discounted factorial measure on $h$ increments is the independent product law times $e^{uU_h/W}$. Uniformly in $0\le h\le m$,
$$
 \mathbb E e^{uU_h/W}=e^{-uh/W}(1-u/(DW))^{-Dh}\le C_{u,T}
$$
for sufficiently large $L$, by the gamma law.

First charge every endpoint with a witness having $U_j-U_i>W$ for some $0\le i<j\le m$. Count all retained prefixes and suffixes, but for the intervening segment of $h=j-i$ steps count its endpoint alone, ignoring its $h-1$ internal vertices and all its bonds. Its discounted contribution is bounded by
$$
 \lambda \int_{\ell(x)> h+W,\ x\in K}
               e^{-\beta(\ell(x)-h)}dx
 \le 2D^D p^{-1}(1+m+W)^{D-1} e^{-\beta W}.
$$
Indeed the level slice measure is $[aD^D/(D-1)!]s^{D-1}ds$ and for $y=h+W$, $(y+t)^{D-1}\le y^{D-1}e^{(D-1)t/y}$ at $t\ge0$, with $\beta-(D-1)/y\ge D/2$ eventually. This bound includes $j=m$ because the terminal inserted point is integrated with intensity $\lambda$ in $M_m$. Prefix and suffix integrals each cost at most $C_{u,T}$, also for empty segments. Summing over at most $m^2$ pairs gives $o(1)$ since $p^{-1}e^{-\beta W}=\exp(-\varepsilon L+u)$ and $D\log L=o(L)$.

For other endpoints count all witnesses with $\max_{i\le j}(U_j-U_i)\le W$. The centered level increments have variance $1/D$. By Donsker's theorem the polygonal interpolation of $U_j/W$ converges on $[0,T]$ to standard Brownian motion $B$, with the grid scaled so step $m$ occurs at $T$. This works also with varying $D$ since $DU_j$ is a centered sum of $jD$ independent mean-one exponentials. Use the invariance principle at scale $(DW)^2$ and interpolate at the coarser grid of mesh $1/(DW^2)\to0$, using tightness. The constrained integrand is bounded by $e^u$ and upper semicontinuous, giving
$$
 \limsup_{p\downarrow0}M_m
 \le \mathbb E\!\left[e^{uB_T}
   \mathbf1_{\{\max_{t\le T}(B_t-\min_{s\le t}B_s)\le1\}}\right]
 \le C_{u,\eta} e^{-r_0^2 T/2}.                               \tag{U2}
$$
For the last estimate take $\eta>0$ and choose $r_0$ such that $\pi/2<r_0(1+\eta)<\pi$ and $-r_0\cot(r_0(1+\eta))=u$. Set $A_t=-\min_{s\le t}B_s$, $Y_t=B_t+A_t$, $g(y)=\sin(r_0(1+\eta-y))$. Stopped upon $Y$ reaching $1+\eta$, the process $e^{r_0^2t/2-uA_t}g(Y_t)$ is a nonnegative martingale on every finite horizon by Itô's formula, since $g'(0)=ug(0)$ and $A$ increases only at $Y=0$. On the event in (U2) use $g(Y_T)\ge\min_{[0,1]}g>0$ and $e^{uB_T}\le e^u e^{-uA_T}$.

As $u\to\infty$ and then $\eta\downarrow0$, $r_0\to\pi$. Also $\beta m/L^2\to T(1+\varepsilon)^2$. For (2) first fix $\varepsilon,\eta$ small, then $u$ large enough that $r_0^2/2>(\kappa-\delta)(1+\varepsilon)^2$. Take $T$ large to absorb the fixed prefactor, leaving a strict margin. Finally take $L$ large.
