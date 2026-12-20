# One full interval solves the nonlinear problem at all powers near equal temperatures

## 1. Result and plan

There exists $r_1<1$ such that for every $r_1<r=T_C/T_H<1$ the following statement holds **simultaneously for all peak powers** in the [two-terminal problem](efficiency-power.md). A single full interval uniquely maximizes efficiency at each positive prescribed peak power up to the largest possible one, where the interval becomes a step. Uniqueness is up to translation, reflection and null sets. Competitors may even use arbitrary positive stationary settings. This is an existence theorem for a neighborhood of equal temperatures. No explicit size is asserted.

We use the [linear-response solution](linear.md) and the strict margins on either side of its optimizing voltage, then justify uniformity of the two endpoint results as $r\uparrow1$. Throughout take $T_H=1$, $s=1-r$, $w=(\mu_C-\mu_H)/s>0$ by reflection, $x=E-\mu_H$, $y=(x-sw)/r$. Use **scaled power and heat**, i.e. physical power divided by $s^2$ and physical heat divided by $s$. The efficiency divided by Carnot efficiency is their ratio.

Define
$$
    \Phi=\frac{F(x)-F(y)}s,\qquad
    \Gamma=1-F(x)-F(y),\qquad J=\Phi/g(x),\qquad T=J\Gamma-1 .
$$
Here $F,g$ are as in the linear-response proof. At $r=1$ use $\Phi=(x-w)g(x)$ by continuity. The functions extend analytically on bounded sets through $r=1$. The scaled power and heat densities are respectively $p=w\Phi$ and $q=x\Phi$.

For any stationary setting with scaled power $P$ the constraints are
$$
   \int g f\,dx=P/w^2,\qquad
   \int Jg f\,dx=P/w,\qquad \int T g f\,dx=0.                     \tag{1}
$$
Indeed $g(x)-g(y)=(F(x)-F(y))\Gamma$ gives the last equality from the two gradient conditions. These equations persist at $r=1$, where $T=(x-w)A(x)-1$ in the notation of the linear proof. For $r$ near one they give $w<1.3$. In fact with $\langle\cdot\rangle$ denoting expectation against normalized $g f\,dx$,
$$
              w-1=\langle J(1-\Gamma)\rangle \le 2e^{-w-1}/r.
$$
The integrand is nonpositive below the crossing and above it $J\le(x-w)/r$ by decrease of $g$, while $1-\Gamma\le2e^{-x}$.

The scaled step bound remains $w\log(1+e^{-w})$ with unique maximum $P_d$ at $w_d$. At each scaled $P\in(0,P_d)$ a unique full interval has peak power $P$, by the interval proof in [the voltage frontier](../2026-12-20-optimal-bias/frontier.md) or its linear version. These winners among intervals depend continuously on $(P,r)$, including at $r=1$. Indeed at fixed width the translation tails and the step bound confine the optimizing controls locally to compact sets, and the interval power is strictly increasing and continuous in the width. The tail bound follows from the identity
$$
       \Phi=(x-w)\int_0^1 g(x+\theta (s/r)(x-w))\,d\theta/r .
$$
At bounded $w$, it gives exponential tails times fixed polynomials uniformly in $r$ near one, also for all needed derivatives of the densities.


## 2. Compact interior ranges of power

Fix any $P_0\in(0,P_d)$ at $r=1$ and its reference voltage $W_0$ and finite interval. For $(P,r,w)$ close to $(P_0,1,W_0)$ match the first two moments of (1) by a full interval $[a,b]$ near the reference. Its endpoints exist uniquely there and depend analytically on the data by the implicit function theorem. Indeed the determinant in the endpoints is, up to sign, $g(a)g(b)(J(b)-J(a))$, nonzero at $r=1$.

For $\nu=0,5$ put $U_\nu=x J+\nu T$. Subtract $\alpha+\beta J$ from $U_\nu$, choosing $\alpha,\beta$ to give zeros at $a,b$. The remainder is strictly negative between these two roots and strictly positive outside them, for all data close enough to the reference. At the reference this follows from strict convexity in [Section 5 of the linear proof](linear.md), since $J=x-w$. Both roots are simple. Hence the sign persists on compact intervals by continuity. On the tails the remainder is
$$
                    (x+\nu\Gamma-\beta)J-\alpha-\nu.
$$
Here $\alpha,\beta$ are bounded, $|\Gamma|\le1$, and $J$ has the sign of $x$ and magnitude bounded away from zero uniformly for large $|x|$. The latter follows from the integral representation by restricting $\theta$ to $[0,1/|x-w|]$ and using $|g'/g|\le1$. This proves both tail signs.

Consequently any stationary filter at these $P,r,w$ has scaled heat
$$
       Q\ge B_\nu(P,r,w):=\int_a^b U_\nu(x)g(x)\,dx,
$$
with equality requiring the matching interval. Indeed the moments in (1) allow the added and subtracted terms, and the negative region of the remainder must be filled for equality.

At the reference $\partial_w B_0<0$ and $\partial_w B_5>0$. Indeed in the linear proof $B_\nu=B+\nu T_{\rm int}-2P$, where $T_{\rm int}$ denotes the integrated stationarity error there. Its lower-side derivative sign is strict even at the reference by the harmonic-mean lemma with $T_{\rm int}=0$. The upper-side estimate is strict there too. Thus both derivative signs persist on a common open neighborhood. At the voltage $W(P,r)$ of the true reference interval both bounds agree with its heat. For $w$ below that voltage use $B_0$ and for $w$ above use $B_5$. This proves local strict optimality.

To exclude remote competitors suppose $r\to1$, $P\to P_0$ and stationary devices achieve heat at most that of their reference interval. The step bound confines $w$ to a compact subset of $(0,\infty)$. Taking a subsequence, assume $w$ converges and the transmissions translated to the chosen settings converge weakly against all integrable test functions to another transmission between zero and one. This follows from weak-star compactness of the unit ball in $L^\infty$ and separability of $L^1$. The integrands in (1) and the heat density converge in $L^1$ by the tail bounds above. Thus the limit is stationary for the linear problem and has heat no greater than optimal. Linear uniqueness forces $w\to W_0$, so the local proof applies to the original sequence eventually. This shows the result for $r$ near one uniformly on every compact subinterval of $(0,P_d)$ by compactness.


## 3. Uniformity near zero power

We adapt [the small-power supporting proof](efficiency-power.md), since its two original constraints become dependent at $r=1$. With $u=x/w-1$ put
$$
         D=w^2\Phi,\quad H=\frac{w g(x)}{\Phi},\quad
         S=w\Gamma,\qquad M=Q-P .
$$
The four moment equations in that proof now use $H,S$ in place of its $H,C$,
$$
  P=\int D f\,du,\quad M=\int uD f\,du,\quad
       \int (H-1)Df\,du=\int(S-1)Df\,du=0.
$$

First, if $r\to1$ and $M/P\le1+o(1)$, then $w$ tends to the linear single-line optimum $w_*$ satisfying $w_*\tanh w_*=1$. Indeed $H\ge r/u$ on $u>0$ by the bound on $J$. Put $R=H+u-2\sqrt r$. This is nonnegative on $u>0$, and bounded below away from zero there outside any fixed neighborhood of $u=1$ for $r$ sufficiently close to one, by $r/u+u-2\sqrt r$. On $u<0$ it is at most $-2\sqrt r$. Since
$$
      0\le\int R D f\,du/P=1+M/P-2\sqrt r=o(1),
$$
the negative mass of $D f\,du/P$ vanishes and its positive mass concentrates at $u=1$. As $w$ is bounded, $|S|\le w$ and its mean is one. At any limiting voltage $w'$ this gives $w'\tanh w'=1$, proving the claim.

At $r=1$ we have $H=1/u$, $S=w\tanh(w(1+u)/2)$. At $u=1,w=w_*$ both equal one, with $H_u=-1,H_w=0,S_w>0$. Thus the gradient matrix is nonsingular. Use precisely the analytic equations of Sections 3 and 4 of the small-power proof with the additional parameter $r$, replacing $C$ by $S$. At $d=0,r=1$ their solution has
$$
                 b=1,\quad \beta_*=1,\quad\gamma_*=0,\qquad
                 L=u-1+\beta_*(H-1)+\gamma_*(S-1)=u+1/u-2 .
$$
Here $d$ denotes width in $u$. The central curvature $L_{uu}=2$ at one is strictly positive, and all equations for the center, voltage, multipliers and their adjustment remain nonsingular. Thus the analytic construction and positive Hessian hold on a common neighborhood. In the sign argument no positive lower bound on $\gamma$ is needed. Indeed $S$ remains bounded, $\beta$ stays near one, $H\ge r/u$ for $u>0$ and $H<0$ for $u<0$. These facts give all signs off the positive central compact set, where continuity applies.

The analytic negative-integral argument therefore gives the same strict support for $w$ near $w_*$. For any fixed such neighborhood the rigidity just proved gives $M/P$ uniformly above one by a fixed positive amount outside it, for all $r$ sufficiently close to one. This excludes remote competitors since $b\to1$. Finally the interval power divided by $d$ has a strictly positive limit at $r=1,d=0$ and is analytic there. Thus this construction covers a common interval of positive scaled powers above zero.


## 4. Uniformity near greatest power

Use the scaled kernels $p,q$ in [the step proof](efficiency-step.md). Its endpoint conclusions in Sections 2 and 3 extend uniformly as $r\to1$. We give details because the two Fermi tails have coincident exponential rates in the limit.

The step comparison, derivative integrals and limiting fixed-step Hessian are uniform by the exponential bounds of Section 1 and the same strictly negative $S''(w_d)$ for the step power function $S(w)=w\log(1+e^{-w})$. The lower endpoint derivative $p_x(w_d,w_d)=w_d g(w_d)/r$ stays positive. Thus for intervals of growing width the optimizing controls converge uniformly to the step controls and the multipliers $c$ in the step proof remain bounded.

Put $t=s/r$, $z=|x-w|$. Uniformly for $w$ near $w_d$ in either tail,
$$
    |\Phi|= e^{-|x|}\,\frac{1-e^{-tz}}{rt}\,(1+O(e^{-|x|})).
$$
Use $z/r$ as the middle factor at $t=0$. This identity follows by subtracting the Fermi fractions written in terms of $e^{-|x|}$ and $e^{-|x|}e^{-tz}$. The error has the same bound through two derivatives in $x,w$. The first logarithmic derivative of the middle factor in $z$ is between zero and $1/z$, and the second has absolute value at most $1/z^2$ since $2\sinh(tz/2)\ge tz$.

Thus $\nabla p/p$ stays bounded and its $x$ derivative tends uniformly to zero. As in that proof, writing $b$ for the upper interval endpoint, $W$ for the optimizing voltage and $L=q-\lambda p+c\cdot\nabla p$, we have
$$
          \lambda=b/W+O(1),\qquad L/\Phi=x-\lambda w+O(1)
$$
in the tails, with the $x$ derivative of the latter ratio tending to one uniformly. This gives precisely the two moving zeros of the step argument, with the upper zero growing linearly in $\lambda$ and its $w$ derivative $O(\lambda)$. The negative integral of $L/\lambda$ still converges in $C^2$ to minus the step power, since every polynomial from differentiation is dominated by exponential decay. Therefore strict convexity and the global supporting comparison of that proof hold uniformly. For a sufficiently large fixed lower bound on interval width its scaled peak power at $r=1$ is strictly below $P_d$. Continuity in $r$ and strict increase in width hence give a common neighborhood of $P_d$ covered by the argument.

The two common endpoint neighborhoods leave only a compact interior range, handled by Section 2. This proves the simultaneous statement. The strict decrease of best efficiency with prescribed peak power follows again by scaling down any higher-power optimizer, as in the linear proof.
