# A 43-test example by isolating the single-null contribution

For either covariance below, ordinary BH at level $q=2\bar\Phi(10^6)$ on the two-sided Gaussian p-values $2\bar\Phi(|Z_i|)$ has $\mathrm{FDR}/q>1.00018$. This is a computer-assisted bound. The example is an upper bound on the smallest possible dimension with one alternative and unrestricted level. It says nothing directly about 5% FDR.

Let $n=42,K=43,s=5.288,a=-6.2,u=10^6$, and choose $d=1$ or $d=0.99$. Put $D=s^2(1-d/n), \rho=\sqrt{1-D/u^2}$. Take independent $Y\sim N(0,1)$ and $W\sim N(0,s^2(I-d\mathbf1\mathbf1^T/n))$. Set
$$
 Z_i=\rho Y+W_i/u\quad(1\le i\le n),\qquad Z_K=Y+2u+a/u .
$$
All variances are one. The correlations are $1-s^2/u^2$ among nulls and $\rho$ against the alternative. The residual covariance has eigenvalue $(1-d)s^2$ along constants and $s^2$ on their orthogonal complement. Thus the first choice gives regular-simplex residuals with correlation $-1/41$, and the second gives a strictly positive-definite joint law by the invertible triangular construction.

## An auxiliary integral

Write $L_j=\log(K/j)$. For each real $v$, give null i a pass at BH index j when
$$
 v+W_i-D/2\ge L_j.
$$
Use two branches equally weighted. On the plus branch the alternative passes every index. On the minus branch it passes when $v\le a-L_j$. For each branch choose the largest index at which at least that many tests pass, or zero if none. The FDP is zero at zero, otherwise the number of passing nulls at the selected index divided by the index. Let M be the integral of the expected branch average against $e^{-v}dv$ over the whole real line. Finiteness follows from the union bound on a null passing at K and the integral formula below. We compare directly with finite u, avoiding a limit exchange.

### Baselines

First replace the minus alternative by one that never passes. For the two constant-status branches, labeled $h=0,1$, the corresponding integrals are unchanged upon replacing W by independent $N(0,s^2)$ entries and D by $s^2$. Indeed, add a common independent Gaussian G of variance $s^2-D$ to W. The new entries are independent. In the integral this shifts v to $v+G-(s^2-D)/2$, with exponential weight multiplier of expectation one. Nonnegative integrands allow Tonelli. The actual switching branch does not enjoy this invariance.

With independent entries let $p_j=\Phi((v-s^2/2-L_j)/s)$. For $n-t$ fresh nulls let $B_t$ be the probability that no r from 1 to $n-t$ has at least r passes at index $t+h+r$. Then
$$
 B_n=1,\qquad B_t=1-\sum_{r=1}^{n-t}\binom{n-t}r p_{t+h+r}^r B_{t+r}.
$$
In the complementary event split by the largest successful r. Exactly r nulls pass there, since further passes would imply a later success. For a specified set of r passes, absence of a later success is precisely the remaining-sample event in $B_{t+r}$, which also excludes extra passes at the selected threshold. Independence proves the recursion. The expected FDP for h=0 is $1-B_0$, and for h=1 it is
$$
 \sum_{t=1}^n\binom nt p_{t+1}^t B_t\, t/(t+1).
$$

For a lower bound keep only $[-32,14]$ in each baseline. Use 23-node Gauss–Legendre on each interval of radius 1 with odd center c. The expected FDP extends to complex z as a convolution of a fixed measurable payoff in [0,1] with the joint independent normal density of mean $z-s^2/2$ per entry. On compact z sets a real integrable Gaussian envelope exists, giving analyticity. Taking absolute values of the Gaussian factors at complex z bounds the weighted integrand on $|z-c|=5$ by
$$
 M_c=\exp(-c+5+25n/(2s^2)).
$$
By Cauchy's estimate, dropping Taylor terms of degree 46 and higher costs at most $M_c 5^{-46}/(1-1/5)$ uniformly on the real panel. The rule integrates the remaining polynomial exactly, with positive weights summing to 2. Hence the integrated error is bounded by four times this quantity per panel. Summed error per baseline is below $2.50\cdot10^{-8}$. The two quadrature values exceed 0.97436337814 and 0.97534646830.

### Switch correction

Return to the actual residual covariance. Let $N_j$ count null passes and $R=\max(\{r\ge1:N_{r+1}\ge r\}\cup\{0\})$, restricting to $r\le n$. Let $\Delta$ be the minus FDP minus its never-pass baseline. For $v>a$ it is zero. For $R\le1$ it equals
$$
 S=\mathbf1_{v\le a-L_2}(N_2/2-N_1).
$$
Indeed no index above two can succeed, and two nulls cannot pass at two. If the alternative passes at two, a single passing null there gives FDP one-half, while the baseline FDP is $N_1$. Otherwise the alternative cannot affect the FDP. For $R=r\ge2$, $N_2\le r$ by maximality and nesting, so $|S|\le r/2$, while $\Delta\ge-1$.

Put
$$
 F_j(v)=\Phi((v-D/2-L_j)/\sqrt D),\qquad
 I_j(b)=\int_{-\infty}^b e^{-v}F_j(v)dv
 =\frac jK\Phi((b+D/2-L_j)/\sqrt D)-e^{-b}F_j(b).
$$
The formula follows by integration by parts. The weighted contribution of S, including branch probability, is $n[I_2(b)/2-I_1(b)]/2$ for $b=a-L_2$.

For fixed r, the probability that any specified r nulls pass at $r+1$ is at most $F_{r+1}^r$. To see this, condition on the first coordinate. Each remaining conditional mean is nonincreasing in that coordinate by nonpositive covariance, with a fixed joint residual law even in the singular case. Their joint pass probability is nonincreasing and has nonpositive covariance with the increasing first-pass indicator (use an independent copy). Iterate on the remaining marginal.

For $v\le a$, translating a normal upper-tail integral to the right by $(a-v)/\sqrt D$ bounds
$$
 F_j(v)\le F_j(a)\exp((v-a)(D/2+L_j-a)/D).
$$
Consequently the cost of replacing $\Delta$ by S is at most
$$
 \frac{e^{-a}}2\sum_{r=2}^n(1+r/2)\binom nr
 \frac{F_{r+1}(a)^r}{r(D/2+L_{r+1}-a)/D-1}.
$$
All denominators are positive. This costs less than 0.00004409. The gain from S exceeds 0.02538741 in both cases. With the baseline average, the script verifies $M>1.000198$.

## Explicit finite-level transfer

Condition on $Y=\pm(u+v/u)$ for $-70\le v\le30$, discarding the remaining nonnegative contribution. After normalizing by q, the density per sign is
$$
 \frac12\frac{\phi(u)}{u\bar\Phi(u)}e^{-v-v^2/(2u^2)}
 \ge \tfrac12(1-2450/u^2)e^{-v}.
$$
Discarded auxiliary-integral tails cost at most $nI_K(-70)+e^{-30}$.

Let $u+t_j/u$ be the exact two-sided critical magnitude at index j. The normal hazard at x>0 lies between x and $x+1/x$ by integration by parts in the Gaussian tail. Integrating it from u to $u+t_j/u$ gives $0\le t_j\le L_j<4$ and $L_j-t_j\le (t_j^2/2+t_j)/u^2\le12/u^2$.

Reflect W on the negative branch, preserving its law. The null score in the direction of Y, centered at u and multiplied by u, is $\rho v+W_i+u^2(\rho-1)$. Its discrepancy from $v+W_i-D/2$, including the critical-value discrepancy, is bounded by
$$
 \delta=(70\cdot28+28^2/2+12)/u^2 < 3000/u^2
$$
using $1-\rho=D/[u^2(1+\rho)]$. A changed pass thus requires v within $3000/u^2$ of $L_j+D/2-W_i$. Integration of this interval against $e^{-v}$ and expectation cost at most $3(3000/u^2)j/K$, since $2\sinh x\le3x$ here. Sum over all nulls and indices using $\sum_j j/K=22$. Opposite-direction null passes require $W_i\le-u^2$, with probability at most $e^{-u^2/2}$ since $D<u^2$. Their total weighted cost is below $ne^{70-500}$.

The alternative always passes on the plus branch, and on the minus branch is positive and passes for $v\le a-t_j$. Its total mismatch cost is at most $3(12/u^2)e^{-a} K\sum_{j=1}^K1/j$, using the same interval bound and ignoring the half factor. The harmonic sum is below 5. If no comparison changes, FDP is identical. Otherwise the loss is at most one. Subtract all costs from the lower bound on M and multiply by $1-2450/u^2$. This gives lower bounds 1.00018909 for the simplex and 1.00018613 for its positive-definite perturbation.

## Reproduction and context

Run `python prove.py` with python-flint 0.9.0 installed and assertions enabled. The script uses Arb ball arithmetic at 220 bits, including Legendre nodes and weights. The recorded output is in `certificate.txt`. No complex-contour evaluation or stochastic sampling enters this certificate.

[Dobriban](https://arxiv.org/abs/2607.12208) proves failure at 1% for sufficiently many tests. [Meng, Hexagon v1](https://hexagonmath.org/pdf/2612.00070v1), Theorem 1 and §4, reports K=44 for unrestricted level and studies a one-factor half-window bound. The 43-test construction changes conditional dependence given the alternative. It does not contradict an upper bound requiring conditional independence. I found no earlier matching 43-test result in the searches performed, but the literature check cannot establish priority. The effects at practical levels and the smallest possible dimension remain unresolved here.
