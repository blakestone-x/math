# A sharp local-CDF equivalent for the price of knapsack reoptimization

**Abstract.** In a stochastic knapsack with fixed capacity, reoptimizing a fluid cutoff can lose an unbounded amount relative to the optimal online policy even under a regularly varying lower-tail density. We identify the leading term of **every divergent such gap**, with no rate in the regular-variation hypothesis. The statistic uses one fixed convolution kernel on the normalized distribution function near the horizon's fluid threshold. The same comparison, with additive slack, characterizes bounded gaps on arbitrary subsequences. The proof sharpens both the signed Bellman comparison and the nonlinear change from inverse load to the original distribution function. A separate consequence identifies the leading logarithmic loss against clairvoyance, even though the **online** gap is always sublogarithmic in this class.

## 1. Model and result

With $n$ iid periods and unit capacity, a period offers nothing or reveals reward $0<R\le M$ and size $W>0$. Accept or reject immediately, keeping the accepted total size at most one. The joint law is **fixed**, not changed with $n$. For $T=W/R$ write
$$
 F(t)=\mathbb E[R\,1_{T\le t}],\quad m(t)=\mathbb E[W\,1_{T\le t}]=\int_0^t u\,dF(u),
 \quad Q_2(t)=\mathbb E[W^2\,1_{T\le t}],
$$
where empty periods contribute zero. For unit rewards and no empty periods $F$ is just the size CDF. Denote by $V_n$ the optimal expected online reward, by $P_n$ the expected optimum with full foresight, and by $D_n$ the expected reward of reoptimization: with $k$ periods left including the current one and unspent capacity $x>0$, take the offer iff $W\le x$ and $T\le m^{-1}(x/k)$. At zero capacity take nothing. Only sufficiently small positive loads $x/k$ require this inverse; use any fixed feasible continuation otherwise, which affects at most boundedly many final periods. Any fixed positive initial capacity reduces to this model by rescaling sizes.

Assume $F$ is absolutely continuous near zero and has there a density representative
$$
 f(t)=t^{d-1}\Lambda(t),\quad d>0,\quad 0<\Lambda(t)<\infty,\qquad
 \sup_{1/2\le r\le 2}\left|\frac{\Lambda(rt)}{\Lambda(t)}-1\right|\longrightarrow 0
 \quad(t\downarrow0).                                                    \tag{1}
$$
This is the precise local uniform slow variation used below. No continuity of $f$, limit of $\Lambda$, or speed in (1) is imposed. Assume also
$$
                       Q_2(t)\ge b\,t\,m(t)                                \tag{2}
$$
for some $b>0$ and **all** sufficiently small $t$. The reverse bound with $M$ holds automatically. Condition (2) is automatic for unit rewards, or rewards uniformly bounded below on nonempty periods, by restricting to $t/2\le T\le t$.

For sufficiently large $n$ put
$$
 s=m^{-1}(1/n),\qquad \sigma_n^2=\frac{Q_2(s)}{s m(s)},\qquad
 F_s(v)=\frac{F(s(1+v))}{F(s)}\quad(-1/2\le v\le1/2).
$$
**Extend $F_s$ constantly at each end** to the whole real line, including $v<-1$. For $\sigma>0$ let $\pi_\sigma$ denote both the $N(0,\sigma^2)$ law and its density, and set
$$
 K_\sigma(u)=\int_0^\infty \pi_{\sigma\sqrt r}(u)\frac{dr}{(1+r)^2},\qquad
 M_\sigma(G,h)=\int_\mathbb R\pi_\sigma(y)
 \left(\int_\mathbb R K_\sigma(t-y)\frac{G(ht)-G(hy)}{h}\,dt\right)^2dy.
$$
The kernel has moments of every nonnegative order $<2$, by conditioning on $r$. Thus $M_\sigma$ is well-defined on Lipschitz functions, unchanged by affine additions and uniformly bounded for fixed Lipschitz bound and bounded $\sigma$. Define the dimensionless statistic
$$
                    J_n=\int_{\sqrt s}^{1/2} M_1(F_s,h)\frac{dh}{h}.           \tag{3}
$$

**Theorem.** For every fixed $\epsilon>0$ there is $C_\epsilon<\infty$ such that, uniformly over all sufficiently large integer horizons,
$$
 \boxed{\quad \left|V_n-D_n-\frac{\sigma_n^2}{d^2(d+1)}J_n\right|
                  \le \epsilon J_n+C_\epsilon .\quad}                      \tag{4}
$$
All constants may depend on the fixed model. In particular along **any** subsequence where $J_n\to\infty$,
$$
             V_n-D_n\sim \frac{\sigma_n^2}{d^2(d+1)}J_n .
$$
The factor may vary with $n$ but is bounded above and **away from zero** by (2). For unit rewards $\sigma_n^2\to (d+1)/(d+2)$ and the multiplier simplifies to $1/[d^2(d+2)]$.

Write $\beta_G(h)^2=h^{-3}\inf_{a_0,a_1}\int_{-h}^h|G(v)-a_0-a_1v|^2\,dv$. Uniformly bounded gaps over all horizons or any chosen subsequence are equivalent to bounded $J_n$ there, and also to bounded
$\int_{\sqrt s}^{1/2}\beta_{F_s}(h)^2dh/h$ there. Furthermore $J_n=o(\log n)$ and, with the fluid bound $H_n=nF(s)$,
$$
 0\le H_n-P_n=O(1),\qquad
 P_n-D_n=\frac{\sigma_n^2}{2(d+1)^2}\log n+o(\log n),\qquad
 P_n-V_n=\frac{\sigma_n^2}{2(d+1)^2}\log n+o(\log n).                    \tag{5}
$$
In particular the sublogarithmic gap in (4) is between **two online** policies. Equation (4) is not a bounded-error claim at its sharp leading coefficient.

**Dependency.** We use the estimates in [the local CDF criterion, 1786](https://github.com/blakestone-x/math/blob/ad09b65294d557aa9681069308d357af08d70e7e/Online-Subsequence-Selection/fixed-budget-knapsack-cdf-energy-criterion-1786/theorem.md), hereafter **C**, especially C §§3–8. We indicate precisely why they extend to (1), which need not give two fixed power bounds. The equivalence up to unspecified constants in C is not by itself enough for (4).

## 2. Scale and rough boundary estimates

For each $\zeta>0$ the dyadic comparison in (1), iterated with ratios in $[2^{-\zeta},2^\zeta]$, gives $\Lambda(tu)/\Lambda(t)\lesssim_\zeta u^{-\zeta}$ for all $0<u\le1$ and all small $t$. Starting from a fixed small reference point gives $t^\zeta\lesssim_\zeta\Lambda(t)\lesssim_\zeta t^{-\zeta}$. The same iteration for a fixed $u>0$ gives ratio limit one. Integrate by dominated convergence, choosing $\zeta<d$:
$$
 F(s)\sim s^d\Lambda(s)/d,\qquad m(s)\sim s^{d+1}\Lambda(s)/(d+1),\qquad
 \ell_*=\log(1/s)\sim(\log n)/(d+1).                                     \tag{6}
$$
For unit rewards integrate $t^2 f(t)$ the same way to get the claimed $\sigma_n^2$. On every fixed compact interval of positive $r$, $f(sr)\asymp F(s)/s$ uniformly for small $s$. Thus $F_s$ are uniformly Lipschitz. Put $q=m(s)$ and $a=q/s\asymp F(s)$, so $a\lesssim s^{d/2}$.

We give details on rough bounds to avoid assuming a bounded slowly varying factor. For $u>0$ small write $y=m^{-1}(u)$ and $H(k,x)=k h(x/k)$ with $h(u)=F(y)$, $h(0)=0$. By (6), local bi-Lipschitz inversion and differentiation,
$$
 h(u)\asymp u/y,\quad h'(u)=1/y,\quad -h''(u)=1/(y^3 f(y))\asymp h(u)/u^2
 \quad\text{a.e.}
$$
The derivative is locally absolutely continuous at positive arguments. The fluid bound follows from the dual price $1/y$ for all policies. For small $u=x/k$ and $0<x\le1$,
$$
                    0\le H(k,x)-D(k,x)\lesssim 1+\log^+(k h(u)).          \tag{7}
$$
Indeed, at current horizon $i$ and load $v$, let $Y$ be the size used and $v'=(iv-Y)/(i-1)$. As in C §2, one-step fluid loss is net reward lost at price $1/m^{-1}(v)$ by infeasibility plus
$(i-1)\mathbb E[h(v)+h'(v)(v'-v)-h(v')]$ for $v>0$, and zero at zero. The first term vanishes unless $iv<M m^{-1}(v)$; in this case it is at most $h(v)\le C_0/i$. The bracket is bounded by a constant times $h(v)(v'-v)^2/v^2$ for $0\le v'\le2v$, by curvature on $[v/2,2v]$ and size otherwise. Since $\mathbb E Y^2\le M m^{-1}(v)v\lesssim v^2/h(v)$, the total is $O(1/i)$.

Stop at $i_*=\lceil 2C_0/h(u)\rceil$ periods left, or immediately if $k\le i_*$. All pre-stop loads are small for small $u$ since $v\le1/i$. In the clipping case $h(v)\le C_0/i<h(u)$ implies $v\le u$, and concavity then gives $v\le u h(v)/h(u)$. Thus the conditional mean increase of load is zero without clipping and at most $C_0 u/[i(i-1)h(u)]$ otherwise. The terminal load has expectation $O(u)$, so the residual expected fluid bound is $O(1)$ by Jensen and concavity. Summing the step bounds proves (7).

The offline argument C §2 carries over directly: for its sample size sum $S(v)=\sum_i W_i1_{T_i\le s/v}$ on $[1/2,2]$, its mean differs from one by at least a constant times $|1-v|$ on the correct side by the local density bounds above. Each summand is at most $2Ms$, total variance $O(s)$, and $\mathbb E(\sum_i R_i1_{T_i\le s/2})^2=O(s^{-2})$ by (6). Those are precisely the inputs to the integrated sample-dual bound there; one final fractional offer costs at most $M$. This proves the first estimate in (5).

## 3. A near-quadratic signed comparison

In the rest of the proof write $\sigma=\sigma_n$, $c=1/(d+1)$. Implicit constants without subscripts are independent of a small auxiliary $\eta>0$. Choose $\eta<\min(c/2,1/2)$ first, then a fixed small interval $|v|\le v_0(\eta)$ and a sufficiently large horizon. As in C §3 set
$$
 t(v)=m^{-1}(q(1+v))/s,\quad \phi(v)=1-1/t(v),\qquad
 \phi'(v)=\frac{a}{s\, t(v)^3 f(st(v))}\quad\text{a.e.}
$$
For small $v$, $|t(v)-1|\lesssim |v|$ by the local density bounds. Hence (1) and (6) allow the choices just described so that $|\phi'-c|\le\eta$ a.e. Extend $\phi$ linearly with slope **$c$** at both endpoints to the whole line. Put
$$
 g(v)=\int_0^v\phi(w)\,dw,\qquad
 G_\ell(z)=e^\ell g(e^{-\ell/2}z),\qquad
 c-\eta\le G_\ell''\le c+\eta\quad\text{a.e.}                             \tag{8}
$$
Write $G_\ell^*$ for the convex conjugate.

Let $X_r=e^{-r/2}(z+\sigma B_{e^r-1})$ for standard Brownian motion $B$, and $P_r f(z)=\mathbb E_z f(X_r)$, an Ornstein–Uhlenbeck semigroup with invariant law $\pi_\sigma$. For $\ell\ge0$ define
$$
 A_\ell=P_\ell g+\int_0^\ell P_r G_{\ell-r}\,dr,\qquad
 b_\ell=A_\ell'-G_\ell',\quad Q_\ell=b_\ell^2,\qquad
 \mu_\ell=\int Q_\ell\,d\pi_\sigma .
$$
Here and below primes on space-time functions are spatial derivatives. Importantly,
$$
                    M_0:=\sup_{\ell,z} Q_\ell(z)\ \lesssim\ \eta^2 .           \tag{9}
$$
Indeed the mapping $g\mapsto b_\ell$ is linear and annihilates $c z^2/2$, since $e^{-\ell}+\int_0^\ell e^{-r}dr=1$. For the remainder the derivative Lipschitz bound is $\eta$. The Gaussian error in replacing $(P_r G_{\ell-r})'$ by $e^{-r}G_\ell'$ for that remainder is at most $C\eta e^{-r/2}$ by averaging the displacement; the endpoint term has the same bound at $r=\ell$. This proves (9).

For a pair $\theta>0,\kappa\ne0$ put
$$
 B_\ell^\circ(z)=\mathbb E_z\exp\left(\kappa\theta\int_0^\ell Q_{\ell-r}(X_r)\,dr\right),
 \qquad S_\ell=\kappa^{-1}\log B_\ell^\circ .
$$
Take
$$
 \theta_+=\frac{1+\eta}{2(c-\eta)},\qquad
 \theta_-=\frac{1-\eta}{2(c+\eta)},\qquad
 \kappa_\pm=\pm D_0/\eta,                                                  \tag{10}
$$
where $D_0$ is a sufficiently large **fixed** constant depending on $c$ and the lower bound in (2). Use superscripts $+,-$ for the respective choices. We claim
$$
 \begin{split}
 H_n-D_n &=A_{\ell_*}(0)+O_\eta(1),\\
 S^-_{\ell_*}(0)-O_\eta(1)&\le V_n-D_n\le S^+_{\ell_*}(0)+O_\eta(1).
 \end{split}                                                                \tag{11}
$$

### Why the Bellman estimates apply and why these signs suffice

For clarity we specify the changes to C §§3–7. Write $L=ka,\ell=\log L,z=(x/s-L)/\sqrt L$, and $\mathcal H=x/s+k\mathbb E[R(1-T/s)_+]$. At the initial state $z=0,\ell=\ell_*$ and $\mathcal H=H_n$. In a doubled band $|z|\le2\epsilon_0\sqrt L$ with $\epsilon_0$ sufficiently small depending on $\eta$, the identity $G_\ell(z)=\mathcal H-H(k,x)$ follows by differentiating in $z$ and matching the value at zero. The exact loss, state change and scalar action minimum in C (8)–(11) are algebraic; the action threshold for slope $p$ is $T/s\le(1-p/\sqrt L)^{-1}$. We take $\epsilon_0$ small so all needed thresholds belong to the physical interval on which (8) was defined before extension, and $L$ sufficiently large for feasibility. The gain in the exact action minimum satisfies the sharpened global bounds
$$
 \frac{|p-G_\ell'(z)|^2}{2(c+\eta)}
 \ \le\ \mathcal C_\ell(z,p):=G_\ell(z)+G_\ell^*(p)-zp
 \ \le\ \frac{|p-G_\ell'(z)|^2}{2(c-\eta)},                               \tag{12}
$$
by integrating the inverse slope of $G_\ell$.

The regularity and short-time estimates C (12)–(14) use only the uniform curvature bounds (8), compact positive range of $\sigma$, and fixed $\kappa,\theta$ for each chosen $\eta$, not any other density regularity. In particular the derivatives of $A-S$ are bounded in magnitude by $C_\eta(1+|z|)$, its second derivatives bounded and $1/2$-Hölder for $\ell\ge1$, and $S'$ bounded. In C §6 put $\gamma=\min(d/2,1/4)$, so $a\lesssim L^{-\gamma}$ by (6) and $L\le1/s$. Writing $B_0=1+|z|$, the reward-weighted mass of a strip $|T/s-1|\le C_\eta B_0/\sqrt L$ is $O_\eta(a B_0/\sqrt L)$ by (1) and (6) in the band. This and bounded rewards give all the moment hypotheses of C (18): for instance the normalized second moment of size expenditure $Y=(W/s)I$ under acceptance indicator $I$ matching $1_{T\le s}$ outside that strip is $\mathbb E Y^2/a=\sigma^2+O_\eta(B_0/\sqrt L)$ and $\mathbb E |Y|^{2+2\gamma}=O_\eta(a)$. The localization argument there uses only these slope bounds and the exact successor
$z'=(\sqrt L z+a-Y)/\sqrt{L-a}$: the restricted minimizer, among successors in the doubled band, rejects $T/s>2$ and agrees with the base cutoff outside the strip. The scalar action minimizer also localizes, and reoptimization stays in the doubled band.

Consequently for the unperturbed regret trial $A-S$ the scaled restricted minimum residual (expected static-dual loss plus successor trial minus current trial, multiplied by $k$) is C (19):
$$
 \theta b_\ell^2+\frac{\kappa\sigma^2}2 w^2-\mathcal C_\ell(z,p)
                    +O_\eta(L^{-\gamma}B_0^{2+2\gamma}),\qquad
 w=S'_{\ell-\tau}(z),\quad p=A'_{\ell-\tau}(z)-w,\quad
 \tau=-\log(1-1/k).
$$
Here $p-G_\ell'(z)=b_\ell(z)-w+O_\eta(\sqrt\tau+B_0\tau)$, so in (12) the square may be replaced by $(b_\ell-w)^2$ within the stated error. Use
$$
 (1-\eta)b_\ell^2-\eta^{-1}w^2
 \le(b_\ell-w)^2\le(1+\eta)b_\ell^2+(1+\eta^{-1})w^2 .
$$
It follows from (10)–(12) and $\sigma^2\ge b$ that the main residual for $A-S^+$ is nonnegative and that for $A-S^-$ nonpositive, up to the stated error. Under reoptimization $A$ alone has residual bounded by this error in absolute value.

To recall the boundary details, C (17) adds to these trials respectively minus or plus
$K L^{-\gamma}[(1+z^2)^{1+\gamma}-C_3]$. For $P=(1+z^2)^{1+\gamma}$ the signed bracket in the residual before this choice of sign is
$\gamma(P-C_3)+(-z/2+O_\eta(1))P'+\sigma^2 P''/2$, because $p-G_\ell'(z)$ is bounded. It is $\le-c_3 B_0^{2+2\gamma}$ for large fixed $C_3$. Choose $K$ large next, then $\epsilon_0$ small enough and $L$ large to absorb the dual quadratic error, of relative size $O_\eta(K(B_0/\sqrt L)^{2\gamma})$, and ensure scalar localization as above. The other errors tend uniformly to zero relative to this barrier by the Taylor estimates C §6, which use (18), $2\gamma\le1/2$, and the pointwise localized $O(L^{-1/2})$ jump. The resulting lower trials have nonnegative residual and upper trials nonpositive.

In the outer half of the doubled band the actual regrets differ from $G_\ell$ by $O(1+\ell)$ by (7) and $k h(q(1+z/\sqrt L))\asymp L$ from (6). The unperturbed trials differ by $O_\eta(1+\ell)$ by C (12) and bounded $Q_\ell$. There the barriers dominate linearly in $L$. At bounded starting $L$ one can add constants to lower and upper trials since $\mathcal H=O(L)$ there. In the interior, an accepted offer leaving the doubled band would use $Y\ge\epsilon_0 L/2$, so its loss alone is at least $\epsilon_0 L/2-M$, whereas the rejection loss plus successor lower trial is at most $C\epsilon_0^2 L+O_\eta(1+\ell)$ by (8), C (12), $S\ge0$ and the lower barrier sign. Thus after the choices above the lower comparisons cover even unrestricted actions. Induction as in C §7 proves (11), since the barrier itself is bounded at $z=0$. All choices so far are uniform over sufficiently large horizons for each fixed $\eta$; no joint limit of the barrier parameters is required.

## 4. A relative bound on the exponential test

The coarse spectral estimates C (15) do not give a leading coefficient. Instead let $B=B_\ell^\circ$, $\bar B=\int B\,d\pi_\sigma$, $w=B-\bar B$ and use norms in $L^2(\pi_\sigma)$. We have $\|w\|\le\sigma\|B'\|$, since subtracting the mean costs at most subtracting $B(0)$ and the anchored estimate follows by Cauchy–Schwarz on $[0,z]$ or $[z,0]$ and Gaussian integration, as in C (16). Expanding the square and using $0\le Q_\ell\le M_0$ gives
$$
 \left|\int Q_\ell B^2\,d\pi_\sigma-\mu_\ell\|B\|^2\right|
 \le 2\sigma\sqrt{\mu_\ell M_0}\|B\|\|B'\|+2M_0\sigma^2\|B'\|^2.           \tag{13}
$$
In particular the cross term retains $\sqrt{\mu_\ell}$, not just a uniform bound. For $\ell\ge1$ the Gaussian integration by parts identity of C §5 gives
$$
 \tfrac12\partial_\ell^+\|B\|^2
   =-\tfrac{\sigma^2}{2}\|B'\|^2+\kappa\theta\int Q_\ell B^2\,d\pi_\sigma .
$$
Indeed peeling off the initial time increment gives the generator
$(\sigma^2\partial_{zz}-z\partial_z)/2$ and potential $\kappa\theta Q_\ell$; C §4 gives bounded spatial derivatives on every finite duration interval above one. By (9)–(10), $|\kappa|\theta M_0=O(\eta)$, so for small enough $\eta$ the last term in (13) can be absorbed into the derivative penalty. Completing the square on the cross term now gives
$$
 \partial_\ell^+\log\|B_\ell^\circ\|\ \le\
           \kappa\theta\mu_\ell+C\kappa^2 M_0\mu_\ell
$$
for either sign, with $C$ independent of $\eta$. Integrate by right-derivative comparison of continuous functions. The interval $[0,1]$ costs $O_\eta(1)$. The log-Lipschitz estimate in C §4 implies $B_{\ell_*}^\circ(0)\le C_\eta\|B_{\ell_*}^\circ\|$ by integrating over $[-1,1]$. Divide by $\kappa$, reversing the inequality when it is negative. Since $|\kappa|M_0=O(\eta)$ and $\theta_\pm=1/(2c)+O(\eta)$, (11) yields
$$
 \left|V_n-D_n-\frac1{2c}\int_0^{\ell_*}\mu_\ell\,d\ell\right|
               \le C\eta\int_0^{\ell_*}\mu_\ell\,d\ell+O_\eta(1).           \tag{14}
$$

## 5. Inversion without losing a leading coefficient

With $h=e^{-\ell/2}$ the kernel computation preceding C (22) gives, uniformly in $z$,
$$
 b_\ell(z)=\int K_\sigma(t-z)\frac{\phi(ht)-\phi(hz)}{h}\,dt+O(h).
$$
Indeed differentiation of the semigroup expression gives weight $e^{-r}dr$ at Gaussian displacement $\sigma\sqrt{e^r-1}$ in the scaled coordinate, with all the mass beyond $r=\ell$ placed at the endpoint displacement. Restoring that tail costs $O(\int_\ell^\infty e^{-r}\sqrt{e^r-1}\,dr)=O(h)$ by the Lipschitz bound, and $u=e^r-1$ gives the mixing law. Both terms being uniformly bounded, we have the additive identity
$$
              \int_0^{\ell_*}\mu_\ell\,d\ell
                =2\int_{\sqrt s}^1 M_\sigma(\phi,h)\,\frac{dh}{h}+O(1).       \tag{15}
$$

Put $\psi=\phi^{-1}$ globally. Replacing an inverse by a pointwise linearization could cost too much on scales where the best fitting slope varies slowly but the error about a line is very small. We prove instead that for all $h>0$
$$
 \left|M_\sigma(\phi,h)-c^4 M_\sigma(\psi,ch)\right|
       \le C\eta\sum_{j\ge0}2^{-j}\beta_\psi(2^j ch)^2.                    \tag{16}
$$
Here and below constants are uniform for $\sigma$ in the compact positive interval from (2).

Set $h'=ch$, $D(y)=\psi(h'y)/h$. Then $D(0)=0$, $D'=1+O(\eta)$ a.e. by (8), and $D$ is globally bi-Lipschitz. Take the best affine fit $\alpha+\lambda v$ to $\psi$ on $[-h',h']$, and put $e(v)=\psi(v)-\alpha-\lambda v$. The fitted slope is an average of secant slopes with nonnegative weights proportional to squared input differences (write covariance and variance via two iid uniform inputs). Thus $\lambda=c^{-1}(1+O(\eta))$. In the expression for $M_\sigma(\phi,h)$ change the two spatial variables to $D(y),D(t)$. The new inner difference is $c(t-y)$. Since
$$
 D(t)-D(y)=c\lambda(t-y)+\frac{e(h't)-e(h'y)}{h},
 \qquad
 \int K_\sigma(D(t)-D(y))D'(t)(D(t)-D(y))\,dt=0,
$$
the inner integral becomes exactly
$$
 -\frac c\lambda\int K_\sigma(D(t)-D(y))D'(t)\,[R(t)-R(y)]\,dt,
 \qquad R(t)=e(h't)/h'.                                                     \tag{17}
$$
For $M_\sigma(\psi,h')$ the same expression occurs without the prefactor and with $D$ the identity, since the kernel reproduces lines.

For a fixed $c_1>0$ sufficiently small, the density errors a.e. are
$$
 \begin{split}
 |K_\sigma(D(t)-D(y))D'(t)-K_\sigma(t-y)|&\lesssim \eta(1+|t-y|)^{-3},\\
 |\pi_\sigma(D(y))D'(y)-\pi_\sigma(y)|&\lesssim \eta(1+y^2)e^{-c_1 y^2}.
 \end{split}
$$
In fact $K_\sigma(u)+|uK_\sigma'(u)|\lesssim(1+|u|)^{-3}$ for $u\ne0$: the differentiated normal density times its argument is bounded in absolute value by a constant times the centered density of double variance. The mixture is bounded at zero by integration against $r^{-1/2}$, and substitution $r=u^2 v$ yields the cubic tail. Now use the relative displacement bound $D(t)-D(y)=(1+O(\eta))(t-y)$, and similarly the centered Gaussian bound for $D(y)$. Both the original and transformed kernels are bounded by a constant times the respective envelopes without the factor $\eta$.

For completeness, if $\beta_j=\beta_\psi(2^j h')$ and $E_j=\sum_{i\le j,\,i\ge0}\beta_i$, the estimate behind C (24) gives
$$
 \int e^{-c_1 y^2/2}\left(\int(1+|t-y|)^{-3}|R(t)-R(y)|\,dt\right)^2dy
                    \lesssim \sum_{j\ge0}2^{-j}\beta_j^2 .                  \tag{18}
$$
To see it, $\|R\|_{L^2([-2^j,2^j])}\lesssim 2^{3j/2}E_j$: telescope the affine fits at successive scales, using the exact affine squared norm $2u\,a^2+2u^3 b^2/3$ for $a+bv$ on $[-u,u]$. On the smaller of adjacent intervals the norm of the fit difference is at most $C u^{3/2}(\beta_i+\beta_{i+1})$, bounding the intercept and slope and hence the norm on every larger interval. For the integral containing $|R(t)|$ use $(1+|t-y|)^{-3}\le(1+|y|)^3(1+|t|)^{-3}$ and the dyadic annuli to obtain $C(1+|y|)^3\sum 2^{-j}E_j$ by Cauchy–Schwarz. The direct $R(y)$ term costs at most $C\sum 2^{-j}E_j^2$ after squaring and integrating, by Gaussian decay. This last sum is bounded by $C\sum 2^{-j}\beta_j^2$ since $2^{-j/2}E_j$ is geometric convolution of $2^{-j/2}\beta_j$.

The preceding kernel errors and (18) bound the difference of the two squares in (17), with their outer densities, by the right side of (16) after integration: use $|a^2-b^2|\le|a-b|(|a|+|b|)$ and absorb $1+y^2$ into the weaker Gaussian in (18). Also $(c/\lambda)^2=c^4+O(\eta)$. This proves (16).

For any uniformly Lipschitz $G$, C (24)–(25) imply, with uniform constants,
$$
 \int_{\sqrt s}^1 \beta_G(h)^2\frac{dh}{h}
     \ \lesssim\ 1+\int_{\sqrt s}^1 M_\sigma(G,h)\frac{dh}{h},
 \qquad
 \int_{\sqrt s}^1 M_\sigma(G,h)\frac{dh}{h}
     \ \lesssim\ 1+\int_{\sqrt s}^1 \beta_G(h)^2\frac{dh}{h}.                \tag{19}
$$
These are pure convolution estimates, not monotonicity requirements: the first uses the distributional second derivative of $K_\sigma$ and a tangent fit on a smaller interval to absorb the dyadic tail; the second follows also from (18). The integral of a bounded scale function shifts by at most $O(1+j)$ on replacing $h$ by $2^j c h$. Integrating (16), summing these errors and applying (19) to $\psi$ therefore gives, with $I(G)=\int_{\sqrt s}^1 M_\sigma(G,h)dh/h$,
$$
                    |I(\phi)-c^4 I(\psi)|\le C\eta I(\psi)+O(1).            \tag{20}
$$
All the global Lipschitz bounds for $\phi,\psi$ here are independent of $\eta$.

## 6. The original CDF and completion of the proof

On a fixed neighborhood of zero depending on $\eta$,
$$
 \psi(w)=\frac{m(s/(1-w))}{m(s)}-1
        =\lambda_s(F_s(w)-1)+O(w^2),\qquad
 \lambda_s=\frac{s F(s)}{m(s)}\longrightarrow\frac{d+1}{d}.
$$
Replacing $1/(1-w)$ by $1+w$ costs $O(w^2)$ by the local density bounds. Replacing $t$ by $s$ under $\int_s^{s(1+w)} t\,dF(t)/m(s)$ costs the same. By global Lipschitz bounds the remainder is at most $C_\eta |w|^{3/2}$ **everywhere**. Its $M_\sigma$ square root is $O_\eta(\sqrt h)$ by the finite $3/2$ moment of the kernel and Gaussian moments in the outside integral. All the other square roots are bounded, so taking differences of squares gives an additive $O_\eta(1)$ after integration in $dh/h$. Rescaling both Gaussian variables gives $M_\sigma(F_s,h)=\sigma^2 M_1(F_s,\sigma h)$. Shifts of the endpoints cost $O(1)$ since $\sigma$ stays in a compact positive interval. Consequently
$$
                      I(\psi)=\lambda_s^2\sigma^2 J_n+O_\eta(1).             \tag{21}
$$
Equations (14), (15), (20) and (21) give
$$
            |V_n-D_n-c^3\lambda_s^2\sigma^2 J_n|
                      \le C\eta J_n+O_\eta(1).
$$
The coefficient tends to the one in (4) in the sense that their difference is $o(1)$ even for varying $\sigma$. Choose $\eta$ sufficiently small, then $n$ sufficiently large for the stated $\epsilon$. This proves (4); the boundedness and divergence implications follow from (2) and (19).

On $|v|\le v_1(\eta)$, $|F_s'(v)-d|\le\eta$ a.e. for all sufficiently small $s$, by (1) and (6). Therefore the integral of $\beta_{F_s}^2$ is at most $C\eta^2\log(1/s)+O_\eta(1)$ by fitting the line $1+dv$ on the smaller scales. Now (19) gives $J_n=o(\log n)$. Finally, in (11), (8) bounds $G_\ell$ above and below by $(c\pm\eta)z^2/2$. At $z=0$ the integrated Gaussian quadratic for $A_{\ell_*}$ is exactly $\sigma^2\ell_*/2$ when the test is $z^2/2$, since $1-e^{-\ell_*}+\int_0^{\ell_*}(1-e^{-r})dr=\ell_*$. Hence $H_n-D_n=c\sigma^2\ell_*/2+O(\eta\ell_*)+O_\eta(1)$. Use (6), let $\eta$ decrease, and combine with $H_n-P_n=O(1)$ and (4) to obtain (5).

## 7. A hinge calibration

An elementary check recovers the exact constant for a thin transition. Write $G_+(v)=\max(v,0)$. Then
$$
                        M_1(G_+,h)=\frac{\log 2}{4}                        \tag{22}
$$
at every scale. By homogeneity take $h=1$. The discrepancy $H(z)=(K_1*G_+)(z)-G_+(z)$ is even since affine terms vanish. For $z>0$ and $Z$ standard normal,
$$
 H'(z)=-\mathbb E\left[1_{Z>0}\frac{Z^2}{Z^2+z^2}\right]
       =\frac{z I_0(z)-1}{2},\qquad I_0(z)=\int_0^\infty e^{-zt-t^2/2}\,dt .
$$
The first equality uses the mixing variable's survival $1/(1+r)$; the second uses $z^2/(Z^2+z^2)=z\int_0^\infty e^{-zt}\cos(tZ)\,dt$. Since $I_0'=zI_0-1$ by integration by parts and both $H,I_0$ vanish at positive infinity, $H(z)=I_0(|z|)/2$. Expand $\mathbb E I_0(|Z|)^2$ and substitute integration variables $x(a-1),x(b-1)$ at $|Z|=x$. Integrating $x^2$ against the resulting unnormalized Gaussian gives
$$
 \mathbb E I_0(|Z|)^2=\int_1^\infty\int_1^\infty(a^2+b^2-1)^{-3/2}\,da\,db
                    =\int_1^\infty\frac{db}{b(b+1)}=\log 2 .
$$

For instance choose unit rewards and the dyadic family of C §9, $d\ge2$, $s_j=2^{-j}$, with density on $[s_j,2s_j)$
$$
 A t^{d-1}\left[1+\delta_j\theta((t-s_j)/s_j^2)\theta(4(7/4-t/s_j))\right]
$$
where $\theta$ is a fixed smooth nondecreasing step from zero to one on $[0,1]$, $\delta_j\ge0$ tend to zero, and $A$ normalizes the density (zero above one suffices here). Then (1) holds. For $n_j=\lfloor1/m(s_j)\rfloor$ we have $s/s_j=1+O(s_j^{d+1})$. On $|v|\le1/16$ the preceding bump has ended and the only nonconstant part of the rising step has width $O(s)$ in $v$, so
$$
      F_s(v)=1+\frac{A s^d}{F(s)}(v+\delta_j v_+)+O(v^2+\delta_j s).
$$
Globally the remainder is $O(|v|^{3/2}+\delta_j s)$, giving a square root of $M_1$ $O(\sqrt h+\delta_j s/h)$ and therefore only $O(1)$ integrated error for $h\ge\sqrt s$. Thus (22) gives
$$
 J_{n_j}=\left(\frac{A s^d}{F(s)}\right)^2\delta_j^2
          \frac{\log 2}{4}\left(\tfrac12\log(1/s)-\log2\right)+O(1).
$$
Along any subsequence with $j\delta_j^2\to\infty$,
$$
                 V_{n_j}-D_{n_j}\sim\frac{(\log 2)^2}{8(d+2)}j\delta_j^2 .
$$
The horizons here are aligned to the transitions. This agrees with the small-transition mechanism in [the thin-transition packet, 1780](https://github.com/blakestone-x/math/blob/8b9ddefb2628ac2ecd43e1bd8cd50c159eb74a2d/Online-Subsequence-Selection/fixed-budget-knapsack-typical-law-counterexamples-1780/theorem.md). It is an application, not the general theorem's hypothesis.

## 8. Context and reproducibility

The online gap is the expected comparison asked about in [Arlotto–Xie, 2020, §9 (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) in the unit-reward setting. We do not assign a meaning to “most” distributions. [Arlotto–Kuo–Xie, 2026, §4](https://arxiv.org/pdf/2611.37827#page=9) address fluctuations with conditions on inverse elasticity. [Chen–Chen–Wang–Zhang, 2026, Theorem 4.1](https://cc8029.github.io/papers/chen_chen_wang_zhang_resource_allocation_26.pdf#page=15) use compact interior loads; a fixed capacity makes the load tend to zero here. The earlier [regular boundary expansion, 1774](https://github.com/blakestone-x/math/blob/67b946e367d990eb3e4ad7edbc4bce047acf1213/Online-Subsequence-Selection/fixed-budget-knapsack-logarithmic-boundary-1774/theorem.md) and the 1780 examples are context, not proof dependencies. C gives two-sided bounds up to constants under fixed two-sided density power bounds, allowing nonvanishing oscillations. Our assumptions restrict relative oscillations but also allow unbounded or vanishing slowly varying factors. The new issue here is a leading coefficient in the actual CDF statistic on every divergent subsequence, not a limiting constant for bounded gaps.

Literature comparison checked 13 December 2026. No claim of external priority, peer review, or formal verification. The proof is analytic. Run **python3 -IB verify.py** and compare **replay.txt** for independent finite-arithmetic diagnostics of the signs, affine cancellation and constants; those checks do not establish the asymptotic statement.
