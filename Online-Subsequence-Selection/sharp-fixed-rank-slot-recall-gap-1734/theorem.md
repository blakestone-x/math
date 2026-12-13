# The sharp price of fixed rank slots in quickest convex selection

## 1. Model and results

Observe independent uniform ranks in $(0,1)$, smaller being better. We want $n$ of them forming a vector in a given nonempty set $\mathcal A\subset (0,1)^n$. Assume that $\mathcal A$ is measurable, convex, invariant under all permutations, and downward closed within the open cube (coordinatewise decreases preserve membership). Thus some positive-side cube at the origin is acceptable. The set may vary with $n$.

* $M$ is the expected first prefix length containing an acceptable $n$-set. This benchmark allows recall.
* $V$ is the infimum mean number of observations for an online policy with irrevocable decisions at observation and no recall. It may use past observations and independent randomness, must finish acceptably almost surely, and pays infinity for noncompletion.
* $B$ is the infimum under **fixed rank slots**. Before observations choose deterministic thresholds $0<q_1\le\cdots\le q_n\le1$. Each slot $j$ must be filled once by an offer of rank less than $q_j$, at most one slot per offer. The profile itself must guarantee acceptability: every vector $u$ with $0<u_j<q_j$ lies in $\mathcal A$. Assignments are irrevocable at observation and may depend on the past and independent randomness, not the future; the thresholds may not be changed. Independent randomization over admissible profiles cannot improve the infimum.

The optimal assignment for any fixed profile is simple: fill the tightest available slot an offer fits, breaking ties arbitrarily; reject only when none fits. Each threshold is positive, so completion has finite mean. Always $M\le V\le B$. It is $B/M$, **not** $V/M$, whose worst case we determine.

Let $E_i$ be independent mean-one exponential variables, $S_j=E_1+\cdots+E_j$, and define on positive vectors
$$
 f_n(x)=\mathbb E\max_{1\le j\le n}\frac{S_j}{x_j},
 \qquad T_k=\frac{k(k+1)}2 .
$$

**Theorem 1 (sharp bound and equality).** For every $n$ and every such set,
$$
 \frac BM\ \le\ C_*:=
 \min_{\substack{0<x_1\le\cdots\le x_6\\\sum x_j=21}} f_6(x),
 \qquad
 1.3037406288<C_*<1.3037406289.                               \tag{1}
$$
The minimum is unique. An exact rational expression for the function minimized in (1) is given in (4)–(5) below. Its unique stationary point on the strictly ordered positive sum-21 chamber is the minimizer, giving an equivalent finite equation specification of the constant. For every $n\ne6$ the ratio is strictly less than $1.303$.

Equality in (1) holds exactly for $n=6$ and a simplex: for some $0<b\le1$, within the open cube,
$$
 \{\textstyle\sum_i u_i<b\}\ \subseteq\ \mathcal A
       \subseteq\ \{\textstyle\sum_i u_i\le b\}.
$$
Thus a uniform cost law and a unit sum budget already attain the bound. The theorem applies in particular to nonnegative iid costs with a finite, nondecreasing convex quantile $Q$ on $(0,1)$, with acceptability $\sum_i Q(u_i)\le h$ for a fixed finite budget $h$, assuming feasible tuples exist. For this model equality requires and suffices that $n=6$ and $Q(u)=\alpha+\beta u$ on $(0,b)$ with $\beta>0$, $0<b\le1$, $6\alpha+\beta b=h$. No condition apart from the stated quantile hypotheses is needed above $b$. Recover a uniform rank from an observed cost by independent uniform randomization between the left limit and the value of the distribution function there (using that common value if equal). This couples the cost to $Q(U)$ almost surely and implements the rank policies from costs.

**Theorem 2 (large targets).** Let $D_n$ be the supremum of $B/M$ at fixed $n$ over the rank sets above. Then
$$
 1+\frac1{353\sqrt n}\ \le\ D_n
 \ \le\ 1+\sqrt{2/n}+O(1/n)                                  \tag{2}
$$
with the lower bound for $n\ge4$. Both the uniformity of the upper bound and the lower-bound example apply also within the convex-quantile sum model. Thus the worst excess for this policy class is of order $n^{-1/2}$. We do not claim that either asymptotic constant in (2) is optimal. The proof in §5 does not use the finite minimization certificate for (1).

### Context

[Chen, Nair, Odlyzko, Shepp and Vardi (1984)](https://faculty.wharton.upenn.edu/wp-content/uploads/2012/04/Optimal-sequential-selection-of-n-random-variables.pdf) treated the adaptive fastest selection problem under a sum budget, deriving its Bellman characterization and solving special distributions. [Coffman, Flatto and Weber (1987), §6, Theorem 9](https://www.statslab.cam.ac.uk/~rrw1/publications/Coffman%20-%20Flatto-%20Weber%201987%20Optimal%20selection%20of%20stochastic%20intervals%20under%20a%20sum%20constraint.pdf#page=14) compare adaptive online and recall asymptotics under power behavior at zero. Neither of these objectives should be confused with maximizing a selection count at a fixed horizon. Here we require a feasible **precommitted** profile, allow symmetric convex rank constraints beyond additive budgets, and compare mean completion times at all target sizes.

## 2. Two mean-time identities

For positive vectors put
$$
 g(x)=\inf\{t>0:x/t\in\mathcal A\}.
$$
The admissible times on a ray are an upper interval, possibly missing the endpoint. The gauge $g$ is symmetric, nondecreasing, positively homogeneous and convex. Indeed if $x/t,y/s$ belong to $\mathcal A$ then so does $(x+y)/(t+s)$, which gives subadditivity by approximation. Also $\max_i x_i\le g(x)\le r^{-1}\max_i x_i$ for some $r>0$ by the small cube property. In particular $g$ is finite and continuous in the positive orthant. The profile criterion is precisely $g(q)\le1$: use $q/t$ for $t>1$ approaching 1 and downward closure. This also accounts for thresholds of 1 and open boundaries.

For a fixed profile, a prefix fills all slots if and only if it has at least $j$ ranks below $q_j$ for each $j$: the sorted $n$ smallest ranks then work. Greedy assignment achieves this on every such prefix. To see it, maintain a matching filling the whole prefix demand and agreeing with all greedy decisions so far. If the next offer fits no remaining slot it cannot be used; otherwise assign it to the tightest fitting remaining slot. If it had a different slot, the displaced item fits that looser slot. If the offer was not used, drop the displaced item. All changed assignments other than the current one concern later offers. This proves the claim for each feasible prefix. Finiteness follows by waiting at worst for $n$ offers below $q_1$.

Put observations on an independent rate-one Poisson clock. The expected clock time at either first feasible prefix equals its expected length by conditioning on the ranks. At time $t>0$ the ranks form a Poisson process of intensity $t$ on $(0,1)$. Extend it independently to $(0,\infty)$: the first $n$ ordered points have law $S/t$ for $S=(S_1,\ldots,S_n)$. If fewer than $n$ actual ranks appeared, the extension cannot create a feasible tuple as a point is then beyond 1. By downward closure and symmetry, recall is feasible precisely when the $n$ smallest ranks are acceptable. Consequently, integrating the failure probabilities in $t$, with a possible single endpoint on each ray irrelevant by Tonelli,
$$
 M=\mathbb E g(S),\qquad
 B=\min_{0<x_1\le\cdots\le x_n} f_n(x)g(x).                  \tag{3}
$$
Indeed for the fixed profile this same argument gives mean $f_n(q)$ using its sorted rank tests. Every ordered positive $x$ yields the admissible $q=x/g(x)$ of cost $f_n(x)g(x)$, and scaling out to this boundary never hurts an admissible profile. A minimum exists: normalize $\sum x_i=T_n$ by homogeneity; $g(x)\ge T_n/n$ and $f_n(x)\ge1/x_1$ exclude the zero boundary.

## 3. Order volumes and feasible comparison profiles

For ordered positive $x$ let $P_i$ be $i!$ times the volume of
$0<t_1<\cdots<t_i,\ t_j<x_j$ for $1\le j\le i$, and $P_0=1$. Splitting $i$ ordered points in $(0,x_i)$ by their first failed test $h+1$ gives
$$
 P_i=x_i^i-\sum_{h=0}^{i-1}\binom ih P_h(x_i-x_{h+1})^{i-h}. \tag{4}
$$
The first $h$ points pass and the remaining points are all above $x_{h+1}$. Likewise the first failure at $j$ for the rank process of intensity $t$ requires exactly $j-1$ points below $x_j$, passing all earlier tests. Its probability is
$e^{-tx_j}t^{j-1}P_{j-1}/(j-1)!$. Integrating gives
$$
 f_n(x)=\sum_{j=1}^n\frac{P_{j-1}}{x_j^j}.                    \tag{5}
$$

For $a>-1$ and $x_j=j+a$ the specialization is
$$
 P_i=(1+a)(i+1+a)^{i-1}\quad(i\ge1),\qquad
 f_n(x)=(1+a)\sum_{j=1}^n(j+a)^{-2}.                          \tag{6}
$$
The volume formula is [Pitman and Stanley, equation (7)](https://arxiv.org/pdf/math/9908029#page=5) in spacing variables. Here is a proof. Translate all $t_j$ by $-a$, so the only moving bound is the lower limit $-a$ on the first point. Differentiating the ordered volume in $a$ puts that point at $-a$; shifting the remaining points down by one gives $P_i'(a)=iP_{i-1}(a+1)$. Together with $P_i(-1)=0$ this verifies (6) by induction, starting with $P_1=1+a$. For $a=0$ the associated exponential sample-mean maximum is studied by [Cheliotis and Papadatos](https://arxiv.org/abs/1906.09377); no novelty is claimed for that law.

Write $e=(1,\ldots,n)$ and take an increasing positive comparison profile $x$ with
$$
 \sum_{j=1}^n x_j=T_n,\qquad
 X_k:=\sum_{j=1}^k x_j\ge T_k\quad(1\le k<n).                 \tag{7}
$$
We have $g(x)\le g(e)\le M$. The second inequality is Jensen's applied to (3). For the first take a supporting linear functional $w$ of the finite convex gauge at $x$ (the ordinary finite-dimensional supporting hyperplane theorem). Homogeneity gives $g(x)=w\cdot x$ and $g(z)\ge w\cdot z$ for all positive $z$. By swapping coordinates of $x$ and using symmetry, $w_i\le w_j$ if $x_i<x_j$; average within ties if needed. Hence
$$
 g(e)-g(x)\ \ge\ w\cdot(e-x)
      =\sum_{k=1}^{n-1}(w_{k+1}-w_k)(X_k-T_k)\ge0.             \tag{8}
$$
It follows that $B/M\le f_n(x)$ for every such profile.

Conversely for the simplex $\sum u_i\le b$ with $0<b\le1$, the gauge is $\sum x_i/b$, so
$$
 M=T_n/b,\qquad
 B/M=\min_{\substack{0<x_1\le\cdots\le x_n\\ \sum x_j=T_n}}f_n(x).      \tag{9}
$$
The same holds with any permitted boundary convention. The prefix constraints in (7) are **not** imposed in the minimum in (9).

## 4. The exceptional size six

### The fixed-sum minimizer

For each $n$ the minimum in (9) exists by $f_n(x)\ge1/x_1$. It is unique. Indeed $f_n$ is convex as an expectation of maxima of convex functions, and is strictly convex on the ordered chamber including ties. Take two distinct ordered positive profiles and any strict convex combination $z$ of them. Let $j$ be the last index at which the profiles differ. If $j<n$, then $z_j<z_{j+1}$, since a tie would require both profiles to tie there. There is positive probability that $S_j/z_j$ wins strictly: the earlier $S_i$ can be small, $S_j$ near 1, and the later increments tiny. On that event strict convexity of the reciprocal in coordinate $j$ gives a strict inequality for the maximum at $z$ against the combination of maxima. This proves strict convexity.

At any fixed positive $y$ the maximizing index $I$ is almost surely unique by absolute continuity. On a compact positive neighborhood the difference quotients of the maximum are bounded by a constant times $S_n$, so
$$
 d_j(y):=-\partial_j f_n(y)
       =\frac{\mathbb E[S_j\mathbf1_{\{I=j\}}]}{y_j^2}.        \tag{10}
$$
The minimizer has no ties: in a maximal tied block of length at least two, its first member can never win, but the last wins with positive probability as above. Decreasing the first member and increasing the last by the same small amount strictly decreases the objective by (10). Thus the minimizer is strictly ordered and satisfies $d_1=\cdots=d_n$; conversely any such stationary point in the chamber is the unique minimizer by convexity.

### Rational certificate at six

Use the following ordered rational probe of sum 21:
$$
 y=10^{-12}(1818748209875,2479091041953,3116443352617,
             3773853974301,4486509022774,5325354398480).
$$
Write $c=\min_j d_j(y)$, and $H=f_6(y)$. Holding the winning index at $y$ fixed in the expectation and applying Cauchy–Schwarz gives, for any positive $x$ of sum 21,
$$
 f_6(x)\ge\sum_j d_j(y)\frac{y_j^2}{x_j}
         \ge c\sum_j\frac{y_j^2}{x_j}\ge21c.                 \tag{11}
$$
If $X_k\le T_k$ for some $k<6$, writing $Y_k=\sum_{j\le k}y_j>T_k$, we get the stronger bound
$$
 f_6(x)\ge c\left(\frac{Y_k^2}{X_k}
                  +\frac{(21-Y_k)^2}{21-X_k}\right)
    \ge c\left(\frac{Y_k^2}{T_k}
                  +\frac{(21-Y_k)^2}{21-T_k}\right)=:L_k.    \tag{12}
$$
Indeed the function inside parentheses decreases for $0<X_k<Y_k$.

Here are exact floor certificates from (4), (5) and their derivatives:

| quantity | floor after multiplication by $10^{14}$ |
|---|---:|
| $21c$ | 130374062883455 |
| $H$ | 130374062883633 |
| $L_1$ | 134743866613178 |
| $L_2$ | 134440735857914 |
| $L_3$ | 133271547171194 |
| $L_4$ | 132047198898626 |
| $L_5$ | 131033388693198 |

For reproducibility, compute the $j$th partial of (4) by starting with $\dot P_0=0$, $\dot x_i=\mathbf1_{\{i=j\}}$ and replacing each summand $P_h u^{i-h}$, $u=x_i-x_{h+1}$, by
$$
 \dot P_h u^{i-h}+P_h(i-h)u^{i-h-1}(\dot x_i-\dot x_{h+1}).
$$
Differentiate $x_i^i$ as usual, and in (5) use
$\dot P_{i-1}/x_i^i-iP_{i-1}\dot x_i/x_i^{i+1}$.
All entries involve rational arithmetic only. No numerical optimizer or assertion that $y$ itself minimizes is needed.

It follows that $21c\le C_*\le H$ gives (1), and since every $L_k>H$, the true minimizer $x^*$ satisfies **all** the prefix inequalities in (7) strictly. Applying (8) to $x^*$ yields the universal six-slot bound, with attainment by (9).

### Every other size

For $n\le4$ use the profile below with $a=1$; for every $n\ge7$ use $a=7/4$:
$$
 x_j=\frac{j+a}{1+2a/(n+1)},\qquad
 R_n(a):=f_n(x)=\left(1+\frac{2a}{n+1}\right)(1+a)
                           \sum_{j=1}^n(j+a)^{-2}.             \tag{13}
$$
The prefixes in (7) differ from $T_k$ by $ak(n-k)/(n+1+2a)$. At $n=5$ use instead $10^{-4}(16821,23194,29500,36261,44224)$, whose sum is 15 and whose proper prefixes all satisfy (7) strictly. The exact values from (4)–(6), recorded as floors of $10^{14} f_n(x)$, are

| $n$ | floor |
|---:|---:|
| 1 | 100000000000000 |
| 2 | 120370370370370 |
| 3 | 127083333333333 |
| 4 | 129811111111111 |
| 5 | 130282315097927 |
| 7 | 130282355657830 |

For $a=7/4$, $R_{n+1}(a)<R_n(a)$ is equivalent after cancellation to
$$
 2a\sum_{j=1}^n(j+a)^{-2}>
 \frac{(n+1)(n+2+2a)}{(n+1+a)^2}.
$$
For $n\ge7$ the right side is $1+(n+1-a^2)/(n+1+a)^2\le9/8$; the increasing left side at $n=7$ has floor $115348805009304$ after multiplication by $10^{14}$, hence exceeds $9/8$. This proves the strict $1.303$ comparison at every other size.

### Rigidity

Equality forces $n=6$ and equality in
$$
 B\le f_6(x^*)g(x^*)\le C_*g(e)\le C_* M .
$$
Since every proper prefix of $x^*$ is strict in (7), equation (8) forces the supporting vector at $x^*$ to be constant, say $w=\lambda(1,\ldots,1)$. Now $g(S)-w\cdot S$ is nonnegative with mean zero. Since $S$ has positive density everywhere in the strictly ordered positive cone and $g$ is continuous and symmetric, $g(x)=\lambda\sum_j x_j$ throughout the positive orthant. The bound $g(x)\ge\max x_j$ implies $\lambda\ge1$ by taking one coordinate fixed and the others tending to zero. The ray criterion gives precisely the simplex in the statement with $b=1/\lambda$. Conversely (9) proves attainment. The optimal six slots in this case are uniquely $q=bx^*/21$ because any slack permits a strict improvement by scaling.

For the convex quantile model, $Q$ is continuous in $(0,1)$. On every strictly positive six-tuple summing to $b\le1$ we must have $\sum Q(u_i)=h$ by approaching from either side. Fix $0<u<v$ with $u+v<b$, and fill the other four coordinates to bring the sum to $b$. Comparing with $(u+v)/2$ in the first two slots gives equality at a midpoint in the convexity inequality for $Q$, so $Q$ is affine on $[u,v]$. Taking $u\downarrow0$ and $v\uparrow b$ with $u+v<b$ yields a single affine function throughout $(0,b)$. Its slope cannot be zero: otherwise six values below $b$ with sum greater than $b$ would still be acceptable. Conversely the stated positive slope and intercept relation suffice since convexity bounds $Q$ below by that same affine function on the rest of its domain. This concludes Theorem 1.

## 5. Asymptotic order independently of the six-slot calculation

Take $a=\sqrt{n/2}$ in the feasible comparison (13). For the function $t\mapsto(a+t)^{-2}$, summing the unit-interval trapezoid errors costs $O(\sum_{j\ge0}(a+j)^{-4})=O(a^{-3})$, by the second-derivative bound on each interval. Hence
$$
 \sum_{j=1}^n (a+j)^{-2}
  =\frac1a-\frac1{a+n}-\frac1{2a^2}+\frac1{2(a+n)^2}+O(a^{-3}).
$$
Substituting in (13) gives $1+1/(2a)+a/n+O(1/n)=1+\sqrt{2/n}+O(1/n)$.

For the lower bound take the uniform unit-budget simplex (9). For any ordered positive $x$ of total $T=T_n$, put $r=\lfloor n/2\rfloor$, $p=X_r/T$, and
$$
 A=\sum_{j\le r}S_j,\qquad D=\sum_{j>r}S_j,\qquad
 Y=(1-p)A-pD .
$$
The maximum defining $f_n$ dominates each block's weighted average, so pointwise
$$
 T\max_j S_j/x_j\ge\max\{A/p,D/(1-p)\}
   = A+D+\max\{Y/p,-Y/(1-p)\}\ge A+D+|Y|.
$$
The first $r$ independent exponentials in $Y$ have coefficients $(1-p)(r-i+1)-p(n-r)$, the others $-p(n-i+1)$. For $p\le1/2$ the squared deviations of the first $r$ coefficients from their average sum to $(1-p)^2r(r^2-1)/12\ge r^3/64$ since $r\ge2$. For $p\ge1/2$ the last $n-r$ squared coefficients sum to at least $(n-r)^3/12$. Thus $\sigma^2=\operatorname{Var}Y\ge n^3/1728$ since $r\ge n/3$.

Centered mean-one exponentials have variance 1 and fourth moment 9. Expanding the independent centered sum shows $\mathbb E(Y-\mathbb EY)^4\le9\sigma^4$ (the mixed pair coefficients are 6). Therefore $\mathbb EY^4\le8((\mathbb EY)^4+9\sigma^4)\le72(\mathbb EY^2)^2$. Hölder yields
$$
 \mathbb E|Y|\ge
 \frac{(\mathbb EY^2)^{3/2}}{(\mathbb EY^4)^{1/2}}
 \ge \frac{n^{3/2}}{\sqrt{1728\cdot72}}>\frac{n^{3/2}}{353}.
$$
Since $\mathbb E(A+D)=T\le n^2$, (9) proves the lower bound in (2) for every $n\ge4$.

## 6. Checks and limits

Run **python3 -IB verify.py** with Python 3.10 or later and compare **replay.txt**. The rational certificate evaluates both tables and the tail inequality. A separate slot-removal mean recurrence checks 6,441 rational profiles including ties and all finite comparison profiles after rescaling into the cube. It conditions on the next rank interval and solves for the self-transition above the loosest slot. There are also 145 progression-volume checks. These finite checks do not prove the asymptotics.

The comparison is between means of completion times, not a pathwise time guarantee. Convexity of the rank set is essential to (8); we do not extend (1) to arbitrary monotone sets or to arbitrary cost distributions. The prior-work checks on 13 December 2026 included fastest sum-constrained sampling, prophet and order-statistic selection, and exponential boundary crossings. No priority, external review, or formal-proof claim is made.
