# All horizons for the normalized uniform online selection threshold

## 1. Result and indexing

Observe independent uniform costs on $(0,1)$ in sequence. With a known number of observations left and remaining budget $x\in[0,1]$, maximize the expected number accepted. Each decision is immediate and irrevocable; the sum of accepted costs may not exceed the budget. Let $V_n(x)$ be the optimum with $n$ observations left, and $d_n(x)$ the optimal acceptance threshold at an offer with $n$ **further** observations after it. Thus the total horizon of the decision is $n+1$. The same threshold is the maximum accepted increment in the online increasing-subsequence problem with previous mark $1-x$.

[Coffman, Flatto and Weber (1987), p. 458, equation (2)](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=5) call $d_n(x)$ by the name $z_{n+1}(x)$. Their [p. 472, Figure 4 and discussion](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=19) raise the monotonicity question for the normalized threshold at unit budget. There is a small but real indexing issue, so we prove the complete answer for both conventions.

**Theorem.** Write
$$
 A_n(x)=\sqrt{\frac n{2x}}\,d_n(x),\qquad
 B_n(x)=\sqrt{\frac{n+1}{2x}}\,d_n(x),\qquad x>0 .
$$
At $x=1$:

* $A_n(1)$ increases strictly to one for every $n\ge1$, from below.
* $B_0(1)=1/\sqrt2$, $B_1(1)=1$, $B_2(1)=\sqrt{3/2}(\sqrt3-1)<1$, and $B_n(1)$ increases strictly to one from below starting at $n=2$.

Equivalently, under the printed total-horizon convention $z_N(1)\sqrt{N/2}$, the step $N=2$ to $N=3$ is the **only** decrease. Under the continuation convention $z_{n+1}(1)\sqrt{n/2}$ there is no decrease. We do not assume which numerical convention generated the plot.

More generally, for every $0<x\le1$ both increases $A_{n+1}(x)>A_n(x)$ and $B_{n+1}(x)>B_n(x)$ hold whenever $nx\ge338$, and both normalizations tend to one as $nx\to\infty$.

This is a computer-assisted proof. The only finite computations are three specified integer comparisons in **verify.cpp**. The proof below is independent of any earlier asymptotic threshold or variance expansion. The main issue is not just checking a long numerical prefix: we need a certified entrance to an invariant region for all sample sizes, including arbitrarily small budgets reached after a choice.

## 2. Two derivative identities

The one-offer Bellman equation and its width are
$$
 \begin{aligned}
 &V_0=0,\qquad V_{j+1}(x)=V_j(x)+\int_0^x
          (1+V_j(y)-V_j(x))_+\,dy,\\
 &d_j(x)=x\quad\text{if } V_j(x)\le1,\quad
 V_j(x)-V_j(x-d_j(x))=1\quad\text{otherwise}.
 \end{aligned}                                                     \tag{1}
$$
Indeed the new cost is $x-y$ and its density on the affordable interval is one. Comparing rejection and acceptance with optimal continuation proves (1) by induction, including optimality against randomized strategies using the history. For increasing subsequences the eligible part of the next mark has the same unit density in the remaining interval. Here $d_0=d_1=x$ and $V_2(x)=2x-x^2/2$, giving the three initial values of $B$.

Write $P_j=V_j'$ on $[0,1]$, with one-sided derivatives at the endpoints. We have
$$
 P_0=0,\qquad P_{j+1}=1+(1-d_j)P_j,\qquad
 d_j'=\begin{cases}
 1,&V_j<1,\\
 1-P_j(x)/P_j(x-d_j),& V_j>1.
 \end{cases}                                                      \tag{2}
$$
In particular $P_j$ is continuous, positive for $j\ge1$, nonincreasing in $x$, at most $j$, and Lipschitz with constant $j(j-1)/2$. To see these assertions inductively, the previous positive nonincreasing derivative gives the width derivative in (2) between zero and one, and the width is continuous at the switch. Differentiating the gain integral gives the first recurrence in either regime: in the interior the moving endpoint contributes zero and at the full width the gain at the right endpoint in (1) is one. The derivatives agree at the switch. Thus $P_{j+1}$ has the asserted monotonicity and bounds; the Lipschitz constant increases by at most $j$. The step from zero is direct. Also $x-d_j(x)$ is nondecreasing. For second derivatives we may discard the countable union of the derivative exceptional sets and switching points.

In the radial variable $r=\sqrt x$ put
$$
 D_j(r)=2rP_j(x),\qquad Q_j(r)=D_j'(r),\qquad
 R_j(x)=xQ_j(r)/2=xP_j(x)+2x^2P_j'(x).
$$
Then
$$
 \begin{aligned}
 R_{j+1}(x)&=(1-d_j(x))R_j(x)+x\,G_j(x),\\
 G_j(x)&=1-2xP_j(x)d_j'(x).
 \end{aligned}                                                     \tag{3}
$$
The other identity is for a radial width $h=r-\sqrt{x-d_j(x)}$. Thus $d_j=2rh-h^2$. In the interior, $\int_{r-h}^r D_j(s)\,ds=1$. From (2),
$$
 \begin{aligned}
 D_{j+1}(r)&=2r+(1-d_j)D_j(r),\\
 Q_{j+1}(r)&=(1-d_j)Q_j(r)
 +2\int_{r-h}^r\big[(r-h)q-(s-r+h)\big]Q_j(s)\,ds,\qquad
 q=\frac{D_j(r)}{D_j(r-h)}.                                     \tag{4}
 \end{aligned}
$$
The second formula applies in the interior. Indeed $(r-h)'=q$ and $hD_j(r)-1=\int_{r-h}^r (s-r+h)Q_j(s)\,ds$ by integration by parts. The integral kernel is nonnegative if $(r-h)q\ge h$.

Here and throughout, finite decimals denote exact rationals. We will use the elementary upper bound
$$
 D_j(r)\le M_j,\qquad M_1=2,\quad M_{j+1}=M_j+1/M_j,\qquad
 2j+2\le M_j^2\le2j+2+\tfrac12\log j .                          \tag{5}
$$
If the acceptance interval is capped, $D_{j+1}\le2r+(1-r^2)M_j\le M_j+1/M_j$. Otherwise $h\ge1/M_j$, and $2r+(1-2rh+h^2)M_j$ is nonincreasing in $h$ up to $r$, giving the same bound at $1/M_j$. Square the recursion and use $\sum_{i=1}^{j-1}1/(2i+2)\le(\log j)/2$.

## 3. The three finite inputs

The certificate, justified in §§6–8, proves:

1. **Base.** At $j=64$ for $2\le jx\le64$,
   $D_j(r)\ge\sqrt{2j}-.19/r$ and $R_j(x)\ge0$.
2. **Compact band.** For every integer $j\ge64$ and $2\le jx\le11/2$,
   $D_j(r)\ge\sqrt{2j}-.19/r$ and $G_j(x)\ge0$.
3. **Finite sequence.** At $x=1$, $A_{n+1}>A_n$ for $1\le n<338$ and $B_{n+1}>B_n$ for $2\le n<338$, with $B_2<B_1$.

The derivative assertions for $R,G$ are almost everywhere. The compact band includes the infinite range $j\ge8192$ via an analytic error bound proved below. We first show how these inputs force every remaining comparison.

## 4. An invariant region

We prove by induction for $j\ge64$ and $jx\ge2$ that
$$
 D_j(r)\ge\sqrt{2j}-.19/r,\qquad R_j(x)\ge0 .                    \tag{6}
$$
When $(j+1)x\ge2$ but $jx<2$, the slope follows from the compact band. For the curvature we need an entrance estimate since the old state is outside (6).

**Entrance at two.** Here $x\le1/32$. Let $\tau$ be the first index with $V_\tau(x)>1$. Until and including that index, the previous widths are full throughout $[0,x]$, so
$$
 P_i(x)=\frac{1-(1-x)^i}{x},\qquad
 V_i(x)=\int_0^x \frac{1-(1-y)^i}{y}\,dy \quad (1\le i\le\tau).
$$
The latter integral is at least $\int_0^{ix}(1-e^{-t})\,dt/t$. At $ix=27/20$ the alternating-series lower bound through degree six is $10265964597/10240000000>1$. Thus $\tau\le\lceil27/(20x)\rceil$, in particular $1< t=\tau x<7/5$, where the lower bound is from $V_\tau(x)\le\tau x$. These facts also ensure existence of $\tau$.

At $\tau$ formula (3)'s state variable is
$$
 R_\tau(x)=\left(1+\frac{2t}{1-x}\right)(1-x)^{t/x}-1
       \ \ge\ (1+2t)e^{-t}-1\ >-.065.
$$
Indeed for fixed $t$ the logarithmic derivative of the product in $x$ is at least
$2t/((1-x)(1-x+2t))-t/(2(1-x)^2)\ge0$ since $3(1-x)\ge2t$. Here use $x/(1-x)+\log(1-x)\le x^2/(2(1-x)^2)$ by the series. The last bound follows at $t=7/5$ by truncating $e^{-7/5}$ through degree seven, since $(1+2t)e^{-t}$ decreases for $t>1/2$.

Now $V_i(x)>1$ for $i\ge\tau$ by (1). For $\tau\le i\le j$ the interior formula in (2) and $P_i(x-d_i)\le i$ give $G_i(x)\ge 1-ix/2$ since $p(1-p/i)\le i/4$. These sources are nonnegative. While $R_i<0$, its gain in (3) is at least $x(1-ix/2)$, and once nonnegative it remains so up to $j+1$. The sum of these left-endpoint gains is at least
$\int_{7/5}^2(1-t/2)\,dt=.09$, sufficient to prove entrance. In the last step the interval can be shortened at 2.

**Continuation in the compact band.** If $jx\ge2$ and $(j+1)x\le11/2$, the next slope follows from the band and the next curvature from the old $R_j\ge0$ and band source $G_j\ge0$ in (3).

**Large states.** Suppose $(j+1)x>11/2$. Set $U=\sqrt{2j}$, $y=Ur$, $c=.19$. Since $j\ge64$, $y>\sqrt{11\cdot64/65}>3.28$. The trial slope $g(s)=U-c/s$ on $[r-1.1/U,r]$ is positive and at most $D_j(s)$ by (6), as $Us\ge y-1.1>2$. Its integral there exceeds one by $1.1(1-.19/(3.28-1.1))>1$. Thus the true radial width $h$ is interior and bounded by the trial width $h_g\le1.1/U$ with unit integral of $g$. The first equation in (4) implies
$$
 D_{j+1}(r)\ge 2r+(1-2rh_g+h_g^2)g(r).
$$
It suffices that the increase over $g(r)$ is at least $1/U$, since $\sqrt{U^2+2}-U<1/U$.

Put $v=h_g/r\le .34$, $l=-\log(1-v)$, and $w=Uh_g=1+cl$ by the unit integral. The proposed increase times $U$, less one, equals
$$
 \begin{aligned}
 2y-(2yw-w^2)(1-c/y)-1
   &=c\left[2-v-\frac{2(1-v)}v l\right]
      -c^2(2-v)l(l/v-1).
 \end{aligned}
$$
The first bracket is $\sum_{m\ge2}2v^m/(m(m+1))\ge v^2/3$. Also
$$
 c(2-v)l(l/v-1)\le v^2\,c\frac{2-v}{1-v}
                   \left(\frac12+\frac{v}{3(1-v)}\right)< v^2/3 .
$$
Use $l\le v/(1-v)$ and the series for $l/v-1$; the displayed coefficient increases up to $209741/653400<1/3$ at $.34$. This proves the new slope bound.

For curvature, $h/r\le .34$ and by (5) $M_j\le1.02U$ at $j\ge64$. Therefore
$q\ge(1-.19/3.28)/1.02>.9$ in (4), so $(r-h)q>h$. All predecessor radii satisfy $Us>2$ and have nonnegative $Q_j$ almost everywhere. Equation (4) gives $Q_{j+1}\ge0$, completing the induction. All evaluations of an old second derivative outside an integral are at the same $r$ as the new one, so null exceptional sets cause no issue.

## 5. From curvature to monotonicity

Let $n x\ge338$, $U=\sqrt{2n}$ and $y=Ur\ge26$. Write $h,h_+$ for the radial widths at $n,n+1$ at radius $r$. On $s\in[r-1.1/U,r]$ the preceding large-state proof gives a width $h_n(s)\le1.1/U$, with $D_n$ nondecreasing on its entire interval by (6) and absolute continuity. Also
$$
 D_n(s)\ge U-\frac{.19}{r-1.1/U}\ge U-\frac{.2}r,\qquad
 .99/U\le h\le1.1/U .
$$
For the lower bound on $h$ use $h\ge1/M_n$ and (5), which gives $M_n\le U/.99$ for $n\ge338$.

The unit integral and monotonicity give $h_n(s)D_n(s)\ge1$. Since $2s v-v^2$ increases for $0\le v\le s$, (4) at $s$ now yields
$$
 D_{n+1}(s)-D_n(s)\le
 2s-\left(\frac{2s}{D_n(s)}-\frac1{D_n(s)^2}\right)D_n(s)
 =\frac1{D_n(s)} .
$$
If $h_+\ge h$, both normalized increases are immediate. Otherwise
$$
 (h-h_+)(U-.2/r)\le\int_{r-h}^{r-h_+}D_n(s)\,ds
     =\int_{r-h_+}^r(D_{n+1}(s)-D_n(s))\,ds\le\frac{h_+}{U-.2/r}.
$$
Use $d_n=2rh-h^2$ to obtain
$$
 \begin{aligned}
 \frac{d_n}{d_{n+1}}-1
 &=\frac{h-h_+}{h_+}\left(1-\frac h{2r-h_+}\right)
 \le r^2\frac{1-.495/y}{(y-.2)^2}\\
 &<\frac{r^2}{y^2+2.5}\le \frac1{U^2+2.5}
 \le \sqrt{1+1/(n+1)}-1 .
 \end{aligned}                                                     \tag{7}
$$
Indeed $(y-.2)^2-(1-.495/y)(y^2+2.5)=.095y-2.46+1.2375/y>0$ for $y\ge26$. The final inequality follows by rationalizing and using $\sqrt{1+t}\le1+t/2$. Equation (7) proves both requested increases. Finally $1/M_n\le h\le1/(U-.2/r)$ shows $Uh\to1$ when $nx\to\infty$, and $h/r\to0$, so both normalized thresholds tend to one. The finite sequence input of §3 overlaps exactly with (7) at $n=338$ for $x=1$. Strict increase to the limit also gives the respective strict inequalities below one.

## 6. Covering infinitely many horizons with one compact computation

The following estimate supplies the infinite part of the compact band:
$$
 \left|\frac{P_j(t/j)}{j}-v'(t)\right|\le \frac{t}{2j}
 \qquad (0\le t\le j),                                          \tag{8}
$$
where $v$ is the solution of
$$
 v(0)=0,\qquad v'(t)=\int_0^1(1+v(tq)-v(t))_+\,dq.               \tag{9}
$$
This is the usual Poisson value equation, but we need only its analytic properties. The integral equation obtained by integrating (9) has a unique continuous solution on each compact interval by Picard iteration (the integrand functional is 2-Lipschitz in the past sup norm, so successive differences have a factorial majorant). Then $v$ is continuously differentiable with $0<v'\le1$: positivity follows from the integrand at $q=1$ and continuity, and monotonicity then gives the upper bound. Differentiating (9) once gives continuous $v''$ by dominated convergence, since any switching level in $q$ is a null set.

For clarity, $v$ is concave. For fixed $T$ and $N\ge T$, $V_j(s/N)$ on $0\le s\le T$ is the forward Euler iteration of step $1/N$ from zero for
$$
 \partial_a f(a,s)=\int_0^s (1+f(a,y)-f(a,s))_+\,dy.
$$
The function $v(as)$ solves this equation by (9); the right hand side is $2T$-Lipschitz in sup norm and the solution is $T$-Lipschitz in $a$. Thus each local error is at most $T^2/N^2$ and the amplification over $N$ steps at most $(1+2T/N)^N$. Consequently $V_N(s/N)\to v(s)$ uniformly on the compact interval. The concavity from (2) passes to the limit.

Write $p=v'$ and $\delta(t)$ for the width defined from $v$ as in (1), using the full interval $[0,t]$ of length $t$ when capped. For $w(t)=t p(t)$ we have
$$
 w'(t)=1-\delta(t)p(t),\qquad
 |w''(t)|\le1\quad\text{almost everywhere}.
$$
The first identity follows by differentiating $t v'(t)=\int_0^t (1+v(y)-v(t))_+dy$. As in (2), $\delta$ is nondecreasing and 1-Lipschitz, and $\delta p\le1$ by concavity and the unit-drop constraint. Hence $w'$ is locally absolutely continuous and
$w''=-\delta' p-\delta p'\ge-1$. Also
$w''\le-\delta p'=(\delta/t)((1+\delta)p-1)\le1$ for $t>0$.

For a continuous nonnegative nonincreasing slope profile $P$, let $d_P(x)$ be the full width $x$ or the width integrating $P$ to one from $x-d_P(x)$ to $x$, as in (1). We only use positive profiles and the zero profile. The update
$$
 \mathcal T P(x)=1+(1-d_P(x))P(x)
$$
is monotone and nonexpansive in the sup norm on every $[0,x_0]\subseteq[0,1]$. Monotonicity follows because larger slopes shorten the width. For nonexpansion compare two profiles $P,L$ at $x$, with widths $d,e$. If $d<e$, the first integral equals one and the second is at most one, so $(e-d)L(x)\le d\|P-L\|_\infty$. If $d>e$, the second integral equals one and $\int_{x-d}^x P\le1$, whence $(d-e)L(x)\le d\|P-L\|_\infty$ by integrating $L-P$ over the longer interval. Thus
$|(\mathcal T P)(x)-(\mathcal T L)(x)|\le (1-d)\|P-L\|_\infty+|e-d|L(x)\le\|P-L\|_\infty$.

Now $L_a(x)=a p(ax)$ has width $\delta(ax)/a$ for $a>0$, and $L_a+\partial_a L_a=\mathcal T L_a$. The same holds at zero by continuity. Since $\partial_a L_a=w'(ax)$ has Lipschitz constant at most $x$ in time, the one-step error is at most $x/2$. By nonexpansion, starting from zero the error after $j$ updates is at most $jx_0/2$ on $[0,x_0]$. At $x_0=t/j$ this proves (8).

Set $J=8192$. For every $j\ge J$, write $X=jx/J$ and
$$
 \widehat P(X)=\frac Jj P_j(JX/j),\qquad 0\le JX\le6 .
$$
Equation (8) twice gives
$$
 |\widehat P(X)-P_J(X)|\le JX\le6.                              \tag{10}
$$
Indeed the two errors after multiplication by $J$ are bounded by $(JX)J/(2j)$ and $(JX)/2$. The primitive of $\widehat P$ starting at zero equals $V_j(JX/j)$, so its width $\widehat d(X)=(j/J)d_j(JX/j)$ has the same derivative as $d_j$ at corresponding states. Both $2xP_j(x)$ and $G_j(x)$ take exactly the same form in $(X,\widehat P,\widehat d)$, while $\sqrt{2jx}=\sqrt{2JX}$. Thus checking the slope and source inequalities with an absolute slope tolerance of 6 on the last grid suffices for the whole tail.

## 7. The slope and curvature certificate

Here is the algorithm in **slope::certify**. It is included to identify every continuous region covered by the integer checks.

### 7.1. One-sided profiles and error

Use nodes $x_i=X_i/B$ from 0 to 1 with nondecreasing positive mesh lengths $\Delta_i=x_i-x_{i-1}$, and $S=2^{24}$. At time $j$ the stored values $p_i$ represent lower bounds $p_i/S\le P_j(x_i)$. Initially $j=1$, $p_i=S$. In an update, for each $i>0$ choose the **largest** $l=l_i<i$ satisfying
$$
 \sum_{k=l+1}^i (p_k/S)\Delta_k\ge1
$$
and use $l=0$ if there is none. Write $l_0=0$ and $\overline d_i=x_i-x_l$. Set the next node to
$\lfloor S+(1-\overline d_i)p_i\rfloor$ and the next node at zero to $(j+1)S$. The indices $l_i$ are nondecreasing by positivity of the entries, so a running sum suffices. Only prefixes needed in subsequent steps are retained. In particular every retained node has been computed at every earlier time.

The right-endpoint profile is a lower bound on entire cells since $P_j$ decreases weakly. Hence $d_j(x_i)\le\overline d_i$, proving the new lower bound. For the error, uniformly over nodes through $i$,
$$
 0\le P_j(x_k)-p_k/S\le E_{j,i}:=j/S+j(j-1)\Delta_i\qquad(k\le i).
                                                                    \tag{11}
$$
To see this, let $E$ be the old maximum error on that prefix. The right-endpoint integration error of the true monotone slope over node intervals there is at most $j\Delta_i$ by telescoping. The represented lower integral over width $\overline d_k$ is less than or equal to $1+j\Delta_i$, by the last cell needed to cross one (or the cap). Therefore
$$
 (\overline d_k-d_j(x_k))P_j(x_k)\le \overline d_k E+2j\Delta_i.
$$
Indeed when the true width is interior, subtract its integral of one from the upper bound on the true longer integral; when capped the left hand side vanishes. In (2) the old node error is multiplied by $1-\overline d_k$. Thus the next maximum error is at most $E+2j\Delta_i+1/S$, proving (11) by summation. At zero the error is zero.

### 7.2. Cell tests

Write $m_i=p_i/S$ and $u_i=\min(j,m_i+E_{j,i})$, with $u_0=j$. At the last step of the compact run, $j=J$, use instead $m_i=p_i/S-6$, $u_i=\min(J,p_i/S+E_{J,i}+6)$, still with $u_0=J$, by (10). Compute the $l_i$ at that last step from these **lowered** slopes, so that the width bound holds for every tail profile. All its used nodes have $Jx_i<6$. Below, $P,d,j$ may denote either the exact profiles at $j$ or their rescaled tail versions at $J$.

For $x\in[x_{i-1},x_i]$ we have $P(x)\ge m_i$ and $P(x)\le u_{i-1}$. Thus
$$
 (2x_{i-1}m_i+.19)^2\ge2j x_i                                   \tag{12}
$$
suffices for $2xP(x)\ge\sqrt{2jx}-.19$, which is exactly the required slope bound after multiplication by $r$. Since $x-d(x)$ is nondecreasing and is at least $x_{l_{i-1}}$ at the left endpoint, $P(x-d(x))\le v_i:=u_{l_{i-1}}$. When $l_{i-1}>0$ the entire cell is interior. To test the source there, maximize $p(1-p/v_i)$ over $p\ge m_i$:
$$
 \begin{cases}
 x_i v_i\le2,&2m_i\le v_i,\\
 2x_i m_i(v_i-m_i)\le v_i,&2m_i>v_i.
 \end{cases}                                                      \tag{13}
$$
Either indicated test implies $G\ge0$ by (2)–(3). The compact run requires $l_{i-1}>0$ on all tested cells.

The base run also needs curvature. Start its lower bound on all of cell $i$ at $R_1(x_{i-1})=x_{i-1}$. For each step a lower bound on the source is
$$
 g_i=\begin{cases}
 1-2x_i u_{i-1},& l_{i-1}=0,\\
 1-2x_i u_{i-1}(1-m_i/v_i),& l_{i-1}>0.
 \end{cases}
$$
The first case merely uses $d'\le1$. Round $g_i$ down to a multiple of $1/S$. In (3) multiply this lower bound by $x_{i-1}$ if nonnegative and by $x_i$ otherwise. For a nonnegative previous lower bound on $R_j$, multiply it by $1-\overline d_i$. For a negative lower bound use $1-\min(x_{i-1},\lfloor B/j\rfloor/B)$, an upper bound on the retention since $d_j(x)\ge\min(x,1/j)$. This last inequality uses $P_j\le j$. Round the sum down to a multiple of $1/S$ (signed floor). This gives valid lower bounds on whole cells almost everywhere, with no numerical differentiation.

### 7.3. Meshes and coverage

* **Base:** $B=2^{20}$ and $X_i=i$, $0\le i\le B$. Iterate to $j=64$. Require (12) and nonnegative lower curvature on every cell with $64x_i\ge2$.
* **Compact:** $K=4096$, $B=2048K$. Use integer nodes $0,\dots,K$, followed for each $u=1,2,4,\ldots,1024$ by $(K+1)u,\ldots,2Ku$. At every $j=1,\dots,J$ retain the prefix with $jx_{i-1}\le11/2$. From $j=64$ onward require (12), the strict interior test and (13) on every retained cell with $jx_i\ge2$. The step at $J$ is the widened test above; no subsequent discrete advance is needed. The tested cells cover all $2\le jx\le11/2$.

The base test covers 1,015,809 cells at $j=64$, and the compact run 43,370,921 cell tests across its range. Both pass.

## 8. The finite sequence certificate and reproduction

Use **affine::certify**, a separate computation on the values, not the slopes. Let $M=2^{19}$ be the number of equal cells and $S=2^{36}$ the binary scale. Start with the zero function. Given a piecewise affine approximation, apply the Bellman operator (1) exactly at every node, round down to multiples of $1/S$, and interpolate linearly between nodes. For nondecreasing nodes the positive gain integrates as a sum of trapezoids and at most one partial triangle. In units of $1/(2MS)$ the latter contributes the square of its positive endpoint gain in integer units divided by the adjacent node difference in integer units. Flooring this quotient before the final integer division leaves the rounded result unchanged. The checker tests strict node increase at every positive stage.

The true Bellman operator is monotone and commutes with addition of constants (average the larger of rejection and acceptance values), hence is nonexpansive. By (2) the true value at stage $j$ is concave with derivative Lipschitz constant at most $j(j-1)/2$. Its interpolation by chords is therefore below it with error at most $j(j-1)/(16M^2)$, by the quadratic chord bound. Nonexpansion, rounding and interpolation imply that the computed function at time $n$ lies below $V_n$ and differs from it by at most
$$
 n/S+\sum_{j=1}^n j(j-1)/(16M^2)
      =n/S+n(n^2-1)/(48M^2).
$$
Round this error **up** to $e_n$, a multiple of $1/S$. The computed drop from 1 to $1-t$ differs from the true drop by at most $e_n$, using the one-sided error. Invert the computed drop at $1-e_n$ and $1+e_n$, capped at $t=1$. Outward rounding to multiples of $1/(M\,2^{20})$ then encloses $d_n(1)$. Comparing squared endpoints with the respective integer horizon factors proves the finite sequence tests of §3. The final bracket at $n=338$ has numerators $41668800927,41669040456$ over $549755813888$.

Compile and run in a fresh directory with a C++17 compiler supporting signed 128-bit integers, for example:

    g++ -std=c++17 -O3 -Wall -Wextra verify.cpp -o verify
    ./verify > actual.txt
    cmp replay.txt actual.txt

There are no external data files or floating-point comparisons. Signed 64-bit grid sums suffice in the slope routine since $jBS\le 2^{60}$; the base curvature bound in integer units is at most $S\sum_{j\le64}(2j+2)$ in absolute value. In (12) even the base run uses $jx\le64$ and $BS=2^{44}$, while the compact run uses $jx<6$ and $BS=2^{47}$; the squared cross products fit signed 128 bits. In the affine routine the tested node bound $32S$ keeps twice the sum of $M+1$ entries below $2^{62}$; wider products use 128 bits. A separate build with **-fsanitize=undefined -fno-sanitize-recover=undefined** reproduced the same output.

The theorem concerns the uniform online model. It does not assert monotonicity at every horizon for all smaller budgets, a formula for general cost laws, or that a specific numerical figure used one convention rather than the other. A 13 December 2026 literature search covered the original stochastic-interval problem, normalized online thresholds, Poisson acceptance windows, fixed-sample increasing subsequences and related selection policies. No historical priority claim is made.

