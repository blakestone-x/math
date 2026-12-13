# A fixed sample versus a Poisson clock in online increasing-subsequence selection

## 1. Result and question

Observe $n$ independent uniform marks on $(0,1)$ one at a time. An online policy must decide immediately and irrevocably whether to retain each mark, using no future information. Retained marks must be increasing. The objective is to maximize the expected length, not to find the offline longest subsequence. Let $V_n(x)$ denote the optimal expected number still to be selected when the previous mark is $1-x$ and there are $n$ observations left, $0\le x\le1$. The initial value is $V_n(1)$.

Let $v(t)$ be the optimal initial value when the marks arrive at rate one in a Poisson process with known remaining time $t$, the arrival times observed but the total count **not** given in advance. Thus $v(t)$ is not defined by averaging $V_N(1)$ over $N$.

**Theorem.** Uniformly for $0<x\le1$ as $nx\to\infty$,
$$
 V_n(x)-v(nx)
   =\sqrt{\frac{x}{n}}\left(\frac{\sqrt2}{16}\log(nx)+O(1)\right).
                                                                    \tag{1}
$$
In particular, with natural logarithms,
$$
 V_n(1)=\sqrt{2n}-\frac1{12}\log n+c_*
             +\frac{\sqrt2}{16}\frac{\log n}{\sqrt n}
             +O(n^{-1/2}),                                         \tag{2}
$$
where $c_*=\lim_{t\to\infty}(v(t)-\sqrt{2t}+\tfrac1{12}\log t)$ is the **same** constant as in the Poisson problem. The difference in (1) is nonnegative even before taking limits.

[Seksenbayev, *Acta Applicandae Mathematicae* 174, article 6 (2021), §4, p. 24](https://link.springer.com/content/pdf/10.1007/s10440-021-00424-3.pdf#page=24) asks about convergence of the bounded remainder in the fixed-sample expansion (4) and a direct connection between the classical and Poisson problems. Equations (1)–(2) answer the mean question and provide a quantitative connection for the value functions. They make no assertion about variance, convergence of the optimizing policies, or a pathwise coupling of their outputs.

The Poisson expansion, its constant and the square-root time variable are due to [Gnedin and Seksenbayev, *Bernoulli* 27 (2021), 1851–1869](https://doi.org/10.3150/20-BEJ1294); see also [arXiv:1904.11213v2, Theorem 5, (22)–(23)](https://arxiv.org/pdf/1904.11213v2#page=11). We give a short independent derivation of the Poisson estimates used below. The point here is to transfer the constant **and** isolate the leading difference between the two optimal means.

## 2. Bellman equations and the small-state comparison

The same discrete problem is optimal online selection of as many uniform costs as possible subject to their sum not exceeding $x$. Indeed the eligible next mark minus the previous mark ranges with unit density over $(0,x)$; the remaining budget after a choice has exactly the same update. See [Coffman, Flatto and Weber (1987), §2](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=5). We use the cost model to extend $V_n$ to budgets $x>1$ for a slope estimate only. In that model
$$
 V_0=0,\qquad V_{n+1}(x)=V_n(x)+
 \int_0^{\min(x,1)}(1+V_n(x-t)-V_n(x))_+\,dt .                 \tag{3}
$$
The Bellman rule takes an affordable cost with positive gain. The usual first-step comparison with arbitrary continuations proves (3) by induction, with either decision valid at a tie.

For Poisson input the state with remaining rank length $x$ and time $t$ has value $v(tx)$ by thinning and rescaling marks. Conditioning on the first arrival and writing $s$ for the time then left gives
$$
 v(t)=\int_0^t e^{-(t-s)}
       \left[v(s)+\int_0^1 (1+v(sy)-v(s))_+\,dy\right]ds.
$$
For example, first truncate the number of arrivals that may be used or inspected at $j$. The same equation has the $j$-arrival value on the left and the $(j-1)$-arrival value in the integrand. The error is at most the expected excess of the Poisson count over $j$, uniformly small on compact time intervals. Thus the value is continuous and the equation is valid. Differentiation yields
$$
 v(0)=0,\qquad v'(t)=\int_0^1(1+v(ty)-v(t))_+\,dy .            \tag{4}
$$
The value is nondecreasing by allowing extra time, and $0<v'(t)\le1$ by continuity at $y=1$.

Two basic facts will control both the small-state boundary and the long-time comparison.

**Concavity.** The discrete values are nondecreasing and concave on $[0,\infty)$. Monotonicity is immediate from feasibility. Induct from a nondecreasing concave Lipschitz $f=V_n$ with $f(0)=0$. Write $d(x)$ for the length of the interval of affordable costs in (3) with positive gain. This length is nondecreasing in $x$: at a fixed cost $t$ the increment $f(x)-f(x-t)$ is nonincreasing by concavity. A tie at level 1 in that increment occurs at at most one $t$, since a flat part of $f$ cannot be followed by a strict increase. The next value is Lipschitz, and differentiating (3) almost everywhere gives
$$
 V_{n+1}'(x)=(1-d(x))f'(x)+
   \begin{cases}
     1,&0<x<1,\\
     \min(1,f(x)-f(x-1)),&x>1.
   \end{cases}                                                \tag{5}
$$
Indeed integrating $f'(x-t)$ over the acceptance interval gives $f(x)-f(x-d(x))$; if $d(x)=x<1$ the upper endpoint also contributes $(1-f(x))_+$. Both terms on the right of (5) have nonincreasing versions, proving concavity.

**Compact-state Euler estimate.** For any fixed $T>0$ and $N\ge T$, the functions $s\mapsto V_j(s/N)$ on $[0,T]$ are forward Euler iterates with step $1/N$ for the equation
$$
 \partial_a w=\mathcal L w,\qquad
 (\mathcal L f)(s)=\int_0^s(1+f(y)-f(s))_+\,dy ,
$$
whose solution from zero is $w(a,s)=v(as)$ by (4). The operator is $2T$-Lipschitz in the uniform norm, and $w$ is $T$-Lipschitz in $a$. Integrating over one step shows that the sup errors obey
$e_{j+1}\le(1+2T/N)e_j+T^2/N^2$. Hence
$$
 \sup_{0\le s\le T,\ 0\le j\le N}
 |V_j(s/N)-v(js/N)|=O_T(N^{-1}).                              \tag{6}
$$
Taking $j=N$ transfers concavity to $v$. In particular $V_n(x)\ge v(nx)$ on $[0,1]$: by (4) and concavity a unit forward step for $v(nx)$ in $n$ dominates its exact increment, and the Bellman update on $[0,1]$ preserves pointwise order (it averages the better of acceptance and rejection). Induct from zero.

## 3. Localizing the acceptance intervals

Set $r=\sqrt x$, $z=\sqrt n\,r$. Uniformly for $0<x\le2$ and large $z$,
$$
 V_n(x)=\sqrt2 z+O(z^{3/4}).                                  \tag{7}
$$
For any $c>0$ the selected count is at most $x/c+\sum_{i=1}^n(1-X_i/c)_+$, where $X_i$ are the uniform costs. Taking expectations gives at most $x/c+nc/2$, hence the upper bound $\sqrt2 z$. For the lower bound offer to take all costs up to $c=(1-z^{-1/4})\sqrt{2x/n}$, subject to the remaining budget. Here $c<1$ for large $z$. The total of all eligible costs has mean $(1-z^{-1/4})^2x$ and variance at most $nc^3/3=O(x^2/z)$. The chance it exceeds $x$ is $O(z^{-1/2})$. The eligible count has mean $nc$ and second moment $O(z^2)$; Cauchy–Schwarz bounds its expected loss on overflow by $O(z^{3/4})$. This proves (7). Taking $x=s/N$, $n=N$ and then $N\to\infty$ in (6) gives $v(s)=\sqrt{2s}+O(s^{3/8})$ with the same uniform estimate for large $s$.

Define the radial values
$$
 F_n(r)=V_n(r^2),\qquad u(z)=v(z^2),\qquad W_n(r)=u(\sqrt n\,r).
$$
For $0<r\le1$ the slope estimates are
$$
 F_n'(r)=\sqrt{2n}\big(1+O(z^{-1/8})\big),\qquad
 u'(z)=\sqrt2\big(1+O(z^{-1/8})\big).                          \tag{8}
$$
One-sided derivatives suffice. For the first, bound the slopes of $V_n$ at $x$ between its secants to $x(1\pm z^{-1/8})$ by concavity. The leading square-root secants have relative error $O(z^{-1/8})$, and dividing the remainder in (7) by the secant length costs relative $O(z^{3/4}/(z z^{-1/8}))$. Multiply by $2r$. The second assertion follows identically from concavity of $v$ and its coarse estimate.

The optimal width in the $r$ coordinate for the step with continuation value $F_n$ is $h$ such that $F_n(r)-F_n(r-h)=1$, capped at $r$ if the full interval is acceptable. Use $\ell$ for the width from $W_n$. In the Poisson variable put $H(z)=\sqrt n\,\ell$, so $u(z)-u(z-H(z))=1$ in the interior case. For large $z$ both widths are interior and
$$
 h,\ \ell =\frac1{\sqrt{2n}}\big(1+O(z^{-1/8})\big),\qquad
 H(z)=\frac1{\sqrt2}\big(1+O(z^{-1/8})\big).                   \tag{9}
$$
Indeed (8) holds uniformly on $[r-2/\sqrt n,r]$ with the indicated error order, so the value drops by more than one there and the widths follow by integration. This localization only concerns the individual acceptance intervals, not their difference.

## 4. The Poisson reference estimates

We recover the needed part of the Gnedin–Seksenbayev expansion here to make the regularity requirements explicit. In (4) change to square-root coordinates:
$$
 u'(z)=4\int_0^z(1+u(z-y)-u(z))_+(1-y/z)\,dy .                \tag{10}
$$

We will use an elementary delay estimate. Suppose that, for all sufficiently large $z$, a continuously differentiable function $w$ satisfies
$$
 w'(z)=\int_0^K k(z,y)(w(z-y)-w(z))\,dy+e(z),\qquad
 0\le k\le C,\qquad |e(z)|=O(z^{-p}),\quad p>1,               \tag{11}
$$
for a fixed $K>0$ and measurable kernel. Then the oscillation of $w$ on $[z-K,z]$ and $w'(z)$ are $O(z^{-p})$, and $w(z)=c+O(z^{1-p})$.

To prove this, let $m,M$ be the minimum and maximum on $[a-K,a]$, and let $\epsilon$ bound $|e|$ on $[a,a+K]$. Throughout this latter interval $m-K\epsilon\le w\le M+K\epsilon$: the lines of slopes $\pm\epsilon$ from the two bounds, continued constantly to the left of $a$, are barriers by a first-contact argument (first increase their initial gaps and absolute slopes slightly). Write $b(z)=\int_0^K k(z,y)dy\le CK$ and solve $w'+bw=\int k(z,y)w(z-y)dy+e$ by the integrating factor from $a$. The coefficient of $w(a)$ at any point of the new block is at least $\alpha=e^{-CK^2}$, the other history weights are nonnegative and together with that coefficient sum to 1, and the integrated error is at most $K\epsilon$. Since $w(a)\in[m,M]$, the whole new block lies between
$\alpha w(a)+(1-\alpha)m-2K\epsilon$ and $\alpha w(a)+(1-\alpha)M+2K\epsilon$.
Its oscillation is thus at most $(1-\alpha)(M-m)+4K\epsilon$. Iteration on consecutive blocks gives $O(a^{-p})$ by summing the geometric convolution (split at half the block index); two adjacent blocks share their endpoint. Equation (11) now gives the derivative bound and integration gives the limit.

For large $z$ use the trial
$$
 A(z)=\sqrt2 z-\frac16\log z+\frac{\sqrt2}{144z}.
$$
Extend it boundedly near zero. Its gain is positive only on a bounded interval of $y$ at large $z$, by eventual strict increase and the asymptotic slope. For bounded $y$ the gain expands as
$$
 1-\sqrt2 y+\frac{y}{6z}+
      \frac{y^2/12+\sqrt2 y/144}{z^2}+O(z^{-3}).               \tag{12}
$$
Its zero is $1/\sqrt2+1/(12z)+O(z^{-2})$, by substitution and the slope bounded away from zero. Using just the first two terms of the zero as the upper endpoint in the integral of the signed gain costs $O(z^{-4})$, because the integrand vanishes at the true endpoint and has bounded slope there. Multiplying (12) by $4(1-y/z)$ and integrating to $1/\sqrt2+1/(12z)$ gives
$$
 \sqrt2-\frac1{6z}-\frac{\sqrt2}{144 z^2}+O(z^{-3})
       =A'(z)+O(z^{-3}).
$$
Subtract the trial equation from (10). By (9) and the corresponding trial localization, the two positive parts vanish beyond a fixed $K$. On $[0,K]$ their difference is a multiple in $[0,1]$ of the difference of the gains. Thus (11) applies to $w=u-A$ with $p=3$, proving
$$
 u(z)=A(z)+c_*+O(z^{-2}),\qquad u'(z)=A'(z)+O(z^{-3}).         \tag{13}
$$
This identifies the same constant $c_*$ as in §1. For later regularity note that the interior endpoint $H$ is differentiable at large $z$ by (8). Differentiating (10) with the zero endpoint contribution gives
$$
 u''(z)=4\int_0^{H(z)}
 \left[(u'(z-y)-u'(z))(1-y/z)
          +(1+u(z-y)-u(z))\,y/z^2\right]dy
       =\frac1{6z^2}+O(z^{-3}).                               \tag{14}
$$
Indeed the derivative difference is $-y/(6z^2)+O(z^{-3})$ by (13), and $H=1/\sqrt2+O(1/z)$ by integrating (13). The order-$z^{-2}$ coefficient is $4\int_0^{1/\sqrt2}y(5/6-\sqrt2 y)\,dy$. In particular (14) does not follow just by formally differentiating the error in the mean.

## 5. Discrete correction by two comparison functions

Write $\mathcal B$ for the one-observation Bellman update in $r$ coordinates on $[0,1]$. For any prescribed width $0\le d\le r$ the acceptance probability is $p_d=2rd-d^2$. The update using that width is the affine operator $p_d+K_d f$, with positive averaging part
$$
 K_d f(r)=(1-p_d)f(r)+\int_{r-d}^r 2s f(s)\,ds .
$$
Here $d$ may depend on $n,r$. The maximizing widths for $F_n,W_n$ are respectively $h,\ell$ of (9). The term $p_d$ cancels when the same decision is used on two continuation values. Consequently, for $E_n=F_n-W_n$,
$$
 K_\ell E_n+R_n\le E_{n+1}\le K_h E_n+R_n,\qquad
 R_n=\mathcal B W_n-W_{n+1}.                                  \tag{15}
$$
For the upper bound use the decision optimal for $F_n$ also on $W_n$; for the lower bound reverse roles. We need neither a common optimal policy nor a small bound on $h-\ell$.

For continuous $a>0$ write $W_a(r)=u(\sqrt a\,r)$. By (4),
$\mathcal B W_n-W_n=\partial_a W_a|_{a=n}$.
Writing $z_a=\sqrt a\,r$, (13)–(14) give
$$
 \partial_a^2 W_a(r)
  =\frac{z_a^2u''(z_a)-z_a u'(z_a)}{4a^2}
  =\frac{-\sqrt2 z_a+O(1)}{4a^2}.
$$
Thus the forward-step residual, uniformly as $z\to\infty$, is
$$
 R_n=\frac{z}{n^2}\left(\kappa+O(1/z)\right),
 \qquad\kappa=\frac{\sqrt2}{8}.                               \tag{16}
$$
In fact integrate $-\partial_a^2 W_a$ with weight $n+1-a$ on $[n,n+1]$; replacing the leading $z_a/a^2$ by $z/n^2$ costs $O(z/n^3)$, with $z\le\sqrt n$.

For either $d=h$ or $d=\ell$ consider
$$
 L_n^f(r)=\frac r{\sqrt n} f(z)=\frac zn f(z),\qquad
 f(z)=\kappa\log z\quad\text{or}\quad f(z)=1-z^{-1/16}.
$$
We claim
$$
 L_{n+1}^f-K_d L_n^f
   =\frac{z}{n^2}\Big[z f'(z)+O((1+\log z)z^{-1/8})\Big].     \tag{17}
$$
All estimates here concern large $z$ only. Both tests satisfy
$|f|+|zf'|+|z^2 f''|=O(1+\log z)$.
Varying $n$ with $r$ fixed gives
$$
 L_{n+1}^f-L_n^f
  =\frac{z}{2n^2}(zf'-f)+O\left(\frac{z(1+\log z)}{n^3}\right).
$$
Varying $r$ at fixed $n$ gives first derivative $(f+zf')/\sqrt n$ and second derivative $2f'+zf''$, the latter $O((1+\log z)/z)$ throughout $[r-d,r]$ since $\sqrt n d=O(1)$. Hence
$$
 \begin{aligned}
 K_d L_n^f-L_n^f
 &= -\frac{f+zf'}{\sqrt n}\big(rd^2-2d^3/3\big)
            +O\left(\frac{rd^3(1+\log z)}z\right)\\
 &= -\frac z{2n^2}(f+zf')
       +O\left(\frac{z}{n^2}(1+\log z)z^{-1/8}\right).
 \end{aligned}
$$
The integral of $2s(r-s)$ over the width is $rd^2-2d^3/3$, and $d^2=(1+O(z^{-1/8}))/(2n)$ by (9). Subtraction proves (17). In particular the terms in $f$ cancel: a constant multiple of $r/\sqrt n$ has no leading drift, whereas a logarithm has exactly the order needed in (16).

Use $P_n=L_n^{\kappa\log z}$ and $Q_n=L_n^{1-z^{-1/16}}$ for the two tests. Since $z(1-z^{-1/16})'=z^{-1/16}/16$, equations (16)–(17) imply that for $z$ sufficiently large and both widths,
$$
 Q_{n+1}-K_dQ_n\ge \frac{z}{32 n^2}z^{-1/16},\qquad
 |R_n-(P_{n+1}-K_dP_n)|\le C(Q_{n+1}-K_dQ_n) .                 \tag{18}
$$
The error is dominated because $(1+\log z)z^{-1/8}=o(z^{-1/16})$.

Choose a large fixed $Z>1$ so these estimates hold for $z\ge Z$ and $\sqrt n\,d\le2$. Increase $C$ if necessary so that
$$
 |E_n-P_n|\le C Q_n                                             \tag{19}
$$
whenever $Z\le\sqrt n r\le2Z$. This is possible by (6) with $s=nr^2\le4Z^2$, since $P_n=O_Z(1/n)$ and $Q_n$ is bounded below there by a positive constant times $1/n$. The finitely many $n<4Z^2$ are covered by continuity on their compact bands.

Induct in $n$ to prove (19) for all $\sqrt n r\ge Z$. It is vacuous at $n=1$. If $\sqrt{n+1}\,r>2Z$, then $\sqrt n r\ge 2Z-1$ and the two averaging intervals stay within the region $\sqrt n\,s\ge Z$, as $Z$ may be chosen larger than 3. Apply the inductive upper bound in the positive kernel $K_h$ and the lower bound in $K_\ell$ in (15); (18) proves the two new inequalities. This supplies the needed uniform estimate even at states reached after a choice. We have proved
$$
 E_n(r)=\frac r{\sqrt n}\left(\kappa\log(\sqrt n\,r)+O(1)\right),
$$
which is (1). Equation (13) now gives (2).

## 6. Reproduction and scope

Run **python3 -IB verify.py** using Python 3.10 or later and compare **replay.txt**. The first check integrates the trial expansion in $\mathbb Q(\sqrt2)[z^{-1}]$ through second order. The remaining checks give finite rigorous intervals for the two optimal values by a different comparison:

* For a known horizon of $N$ ticks, each with an independent probability $p$ of a uniform offer, the initial optimum equals $V_N(p)$, by restricting the original unit marks to the interval of length $p$. In unit residual coordinates the Bellman update adds $p$ times the gain integral in (3).
* For $n\le N$ and $a=n/N$, the Poisson value $v(n)$ is between $V_N(a-a^2/2)$ and $V_N(a)$. For the lower bound split the time into $N$ equal intervals and retain only the first offer of each, independently thinning the availability $1-e^{-a}\ge a-a^2/2$. The upper bound was proved after (6).
* In each update take left and right rectangle sums in remaining budget on a grid of mesh $1/2048$; the exact gain is nondecreasing in this variable. The discrete operators are order-preserving because $p$ times the integration length is at most 1. Rounding outwards at scale $2^{46}$ preserves the enclosure at every step. The output uses outward endpoints in millionths, with $N=1024$ for the Poisson brackets. A direct sum checks the fast partial-sum implementation on smaller grids.

These finite enclosures are diagnostics, not a proof of the limiting coefficient. The literature check on 13 December 2026 covered the published question and related work on online increasing subsequences, Poisson arrivals, stochastic sum constraints, and de-Poissonization. No priority or external-review claim is made.
