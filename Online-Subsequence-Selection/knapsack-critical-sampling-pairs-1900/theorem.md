# Which sampling pairs survive a critical CDF remainder?

For a fixed regularly varying scale the worst amplification from sampled to full offline packing deficits is attained. Tightening the relative CDF error to order $\sqrt t$ changes this at exactly one edge of the asymptotic-lattice region: **the upper line is lost, with every other point retained**. This includes the smallest sampled limsup and the entire lower frontier. We also give an upward-completion result for arbitrary infinite sampling sets.

## 1. Conventions and statements

For $n$ independent copies of one fixed positive size $W$, with unit rewards and capacity one, let $P_n$ be the maximum number that fit offline, and $P_{f,n}$ the fractional optimum (proportional size and reward). Write
$$
 H_n=\sup_{0\le b\le1}\{n\mathbb E b(W):n\mathbb E[W b(W)]\le1\},
 \qquad D_n=H_n-\mathbb E P_{f,n}.
$$
The selection probability $b$ is measurable and may split atoms. Absence at infinity, if allowed, contributes zero. Throughout fix $d>0$ and consider CDFs satisfying
$$
                       F(t)=t^d(1+O(\sqrt t))\quad(t\downarrow0).       \tag{1}
$$
There is no common bound prescribed for the implicit constant. Set
$$
 a_0=\frac d{d+1},\quad \gamma=\frac1{d+1},\quad c=\frac{d+1}{d+2},
 \quad C=\frac{c\gamma}{2},\qquad t_n=\frac{2(a_0 n)^{\gamma/2}}{\gamma}.
$$
For an infinite set $E$ of positive integers enumerate $\{t_n:n\in E\}$ increasingly as $e_i$ and set
$$
 R=\tfrac12\limsup_i(e_{i+1}-e_i),\qquad
 L=\limsup_{\substack{n\to\infty\\n\in E}}D_n,\qquad U=\limsup_{n\to\infty}D_n.
$$
For a standard normal $Z$ use $K(x)=\mathbb E(\sqrt c Z-|x|)_+$ and $A(R)=K(0)/K(R)$ for finite $R$.

**Theorem 1 (asymptotic lattice).** If $e_{i+1}-e_i\to p\in(0,\infty)$, the exact set of pairs is
$$
 \boxed{\quad L\ge\ell,\qquad \max\{L,H(L)\}\le U<A(p/2)L .\quad}      \tag{2}
$$
All coordinates are finite. There is no restriction on the drift $e_i-ip$. Here $\ell,H$ are exactly the [frontier in 1886](https://github.com/blakestone-x/math/blob/32275310f880f8aedf8e71d7c0ef93e103b3dba3/Online-Subsequence-Selection/knapsack-asymptotic-lattice-sampling-frontier-1886/theorem.md). To recall the normalization: on the circle of circumference $p$ put $K_p(x)=\sum_{j\in\mathbb Z}K(x+jp)$. For positive Borel measures $\rho$ of mass $\gamma p$ on the circle write $u_\rho=K_p*\rho$. Then
$$
          \ell=\gamma p K_p(p/2),\qquad
          H(q)=\min_{\rho:\ u_\rho(0)\le q}\max u_\rho
                         \qquad(q\ge\ell).                            \tag{3}
$$
In particular $H(\ell)=\gamma p K_p(0)$ and $H(q)=C$ for $q\ge C$. The positive-time stopped Gaussian walk of 1886 computes (3). The upper factor in (2) uses the **line** kernel, not its periodization.

**Theorem 2 (arbitrary samples).** All pairs from (1) are finite, with $L>0$ and $U\ge\max(C,L)$. At $R=0$ the exact answer is $L=U\ge C$. At $0<R<\infty$ the inequality $U<A(R)L$ is always strict. Moreover, given **any** attainable pair $(L_0,U_0)$, all finite pairs satisfying
$$
       L\ge L_0,\qquad U\ge\max\{L,U_0\},
       \qquad U<A(R)L\ \text{if }R<\infty                            \tag{4}
$$
are attainable when $R>0$. In particular for each $L\ge C$ this gives the whole range, using $(C,C)$. At infinite radius (4) imposes no upper bound but each fixed law still has bounded deficits. We do not claim that the least possible $L$ for arbitrary grids is given by (3).

Each attainable pair is realized separately by a single fixed law of each kind: strictly positive smooth density on $(0,\infty)$, purely atomic, or atomless singular with full support on $(0,\infty)$. For integral deficits $H_n-\mathbb E P_n$ add $1/2$ to **both** coordinates. These are statements about expected values, not individual random counts.

## 2. Bounded discrepancy removes the upper line

The [critical representation, 1864](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md), gives exactly
$$
 D_n=P_\mu(t_n)+o(1),\quad P_\mu=K*\mu,\quad
 \sup_{u<v}|\mu((u,v])-\gamma(v-u)|<\infty                             \tag{5}
$$
for positive locally finite Borel measures on the whole real line. Conversely every such measure gives all three kinds of laws and the stated integral shift. We call these measures admissible. Their unit-interval masses are uniformly bounded, so Gaussian tails give bounded uniformly Lipschitz potentials. Since $t_{n+1}-t_n\to0$, the full limsup is $\limsup_{x\to\infty}P_\mu(x)$. It is at least $C$ by the interval mean in 1864 or by integration of (5), using $\int K=c/2$. Every interval longer than some fixed length carries mass at least one by (5), so $P_\mu$ has a strictly positive lower bound. This bound depends on the law.

For $R=0$ the late sample gaps vanish, giving $L=U$. For $0<R<\infty$, the positive-kernel inequality and rigidity of [1885 §4](https://github.com/blakestone-x/math/blob/6a7b3af86710682b2afb44654a6e7cc71529624d/Online-Subsequence-Selection/knapsack-sharp-sampling-amplification-1885/theorem.md) apply directly. Indeed (5) gives uniform local mass bounds, and ignoring the negative half-line changes the potential by $o(1)$ at $+\infty$. If $U=A(R)L$, translations of $\mu$ along a sequence reaching $U$ would have a vague limit supported on the single point zero. This is impossible: a continuous nonnegative compactly supported test away from zero, equal to one on a sufficiently long interval, has integral at least one against every translate. This proves strictness.

## 3. Surgery with a fixed window

Let $\mu_0$ represent the baseline pair in Theorem 2. First suppose $R>0$ and fix a target as in (4). Select sparse centers $x_j\to\infty$, alternating between sample sites and midpoints of consecutive sample gaps whose half-lengths tend to $R$ (diverge when $R=\infty$). Take the distances between successive centers tending to infinity. Passing to subsequences of both types and interlacing them again, the translated measures $\mu_0(x_j+\cdot)$ converge vaguely for each type separately, say to $\lambda_1,\lambda_2$. Existence follows by uniform bounds on compact intervals and diagonal extraction. Both limits have uniformly bounded unit masses and bounded interval discrepancy: first take endpoints which are not atoms, then approximate any half-open interval from that dense set. Their potentials are bounded by $U_0$, by local uniform convergence of potentials. This convergence follows by uniform tail summation and equicontinuity on compact sets.

Set $V_1=L$, $V_2=U$. The ideal patch at the origin for type $i$ is
$$
 \nu_i=1_{\{|t|>J\}}\lambda_i+h_i\delta_0,\qquad
 f_i(x)=\int_{|t|>J}K(x-t)\,d\lambda_i(t),\qquad
 h_i=\frac{V_i-f_i(0)}{K(0)} .                                      \tag{6}
$$
Here $J$ is large but **fixed** and $\pm J$ are non-atoms of both limits. We specify the choices ensuring there is no leakage above the caps, even at baseline equality.

* Take $x_0$ large, greater than $R$ if finite, so that each of $[0,x_0]$ and $[-x_0,0]$ has $\lambda_i$-mass at least $1+U/K(0)$. Take $J>x_0$ sufficiently large. Then $V_i/(2K(0))\le h_i\le U/K(0)$.
* For $|x|\ge x_0$ the new atom costs no more than deleted mass: use the interval from the preceding step on the same side as $x$, where $K(x-t)\ge K(x)$. Hence $P_{\nu_i}(x)\le P_{\lambda_i}(x)$ there.
* On $[-x_0,x_0]$ both $f_i$ and $f_i'$ tend uniformly to zero as $J$ grows by Gaussian tails. On $(0,x_0]$ the negative derivative of $K$ has magnitude bounded below by the positive Gaussian upper tail at $x_0/\sqrt c$; the same holds with opposite sign on the negative side. Thus for large $J$ the potential increases strictly up to zero and decreases strictly thereafter on this interval, with maximum exactly $V_i$.
* At a midpoint and finite $R$, sampled locations in limiting coordinates have $|x|\ge R$. At $x=\pm R$,
$$
                P_{\nu_2}(x)\le U/A(R)+f_2(x)<L
$$
for large $J$ by (4). Monotonicity gives the same sampled upper bound out to $x_0$. At infinite radius no sampled location remains in a fixed window about the midpoint. At a sample center the entire inner interval has height at most $L$ by construction.

Now on the original line delete all mass in each $[x_j-J,x_j+J]$ and add $h_i\delta_{x_j}$ of the matching type. Start late enough that all windows are disjoint. By the choice of $J$ and convergence, the removed mass minus $h_i$ is positive and uniformly bounded. Restore that exact difference by constant density on a long subinterval between this window and the next, using lengths tending to infinity. The compensations have densities tending uniformly to zero on the tail, and so change the potential there by $o(1)$. The corrected measure is positive and admissible: the cumulative mass change resets to zero in each block and is bounded throughout it.

For clarity, along any sequence of arguments escaping all centers in distance the difference from the baseline potential tends to zero by the uniform mass bounds and Gaussian tails. Along sequences at bounded distance from centers, extract a common type and a limiting offset. The recentered measures tend vaguely to (6), since both window endpoints avoid atoms; the compensations vanish locally. Thus for bounded offsets the limiting potentials satisfy the asserted caps: at $|x|\ge x_0$ compare to the baseline **at the same limiting offset**, whose value is at most $L_0$ on any sequence of sample arguments and at most $U_0$ in general. At smaller offsets use the two inner-interval bounds. These alternatives, by subsequences, prove both global limsup upper bounds. Conversely the sample centers attain $L$ in the limit and the midpoint centers attain $U$ using the vanishing mesh of all horizons. For $R=0$ use just the sample-center patches starting from $\gamma\,dt$, with any target $L=U\ge C$. This proves Theorem 2.

## 4. A baseline without bounded phase drift

For Theorem 1 the lower bounds follow from 1886: (1) gives $s_n\sim(a_0n)^{-\gamma}$ for the inverse truncated first moment $s_n$ of 1886 by [1864 §2](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md). Conversely fix any $L\ge\ell$ and take a minimizer $\rho$ in (3), existing by compactness and continuity of the periodic kernel. The unrestricted construction of 1886 straightens the sample points. Pulling back a periodic measure without a weight correction would not in general preserve bounded interval discrepancy when $e_i-ip$ drifts.

Instead, set $h_i=e_{i+1}-e_i$. On each sufficiently late half-open cell $[e_i,e_{i+1})$ place the pushforward of $\rho$ represented on $[0,p)$ by $t\mapsto e_i+(h_i/p)t$, **multiplied by $h_i/p$**. Each complete cell then has mass exactly $\gamma h_i$. Extend on the remaining left half-line by $\gamma\,dt$. Bounded cell lengths and masses imply (5) by charging at most two partial cells, with an immaterial bounded endpoint correction for any atoms.

Let $\Phi$ be the affine interpolation taking $e_i$ to $ip$. The resulting measure has
$$
                  P_{\mu_0}(x)=u_\rho(\Phi(x))+o(1)
                         \qquad(x\to\infty).
$$
Indeed on a fixed window about $x$ the factors $h_i/p$ converge uniformly to one and displacements under $\Phi$ change by $o(1)$, since its slopes tend to one. Truncating to whole cells meeting the window and summing the Gaussian tails gives the formula also at cell boundaries. Thus the pair is $(u_\rho(0),H(L))$ with $u_\rho(0)\le L$. Theorem 2 supplies all of (2); the upper bound is strictly above the lower frontier since this baseline itself obeys strictness and $A(p/2)>1$.

The attainment results use fixed probability laws and a fixed sampling set; no moving array of distributions is involved. The finite checks in **verify.py** (compare **replay.txt** using Python 3 with assertions enabled) illustrate the cell-mass correction and the window surgery with rational positive-part kernels. The proofs are analytic; the earlier [context and comparison](https://github.com/blakestone-x/math/blob/ef82da05378a66ffd5c9bcfe0433c8de24cc21c9/Online-Subsequence-Selection/knapsack-critical-gaussian-representation-1864/theorem.md) apply. No priority or external validation is asserted.
