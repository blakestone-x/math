# Strip estimates for bounded centered increments

The estimates are uniform over increment laws, including lattice laws. No density or aperiodicity assumption is used. The final interval in the lower bound may have to be wider than one lattice spacing.

Let the walk have independent identically distributed increments $Y$ with $\mathbb E Y=0$, $|Y|\le B$, and $\sigma^2=\mathbb E Y^2\ge \sigma_0^2>0$. The law may depend on the width $w$. Fix constants $B,\sigma_0,B_0,c_0,C_0>0$ and assume
$$
             \left|\gamma-\frac{\pi^2\sigma^2}{2w^2}\right|\le B_0 w^{-3}.
$$
Write $P$ for the transition kernel killed on leaving $[0,w]$, $K_h=e^{\gamma h}P^h$, $D(x)=1+\min(x,w-x)$ and $f_h=(1+\min(h,w^2))^{-3/2}$. For large $w$, uniformly over integers $0\le h\le C_0 w^3$ and $x,y\in[0,w]$,
$$
  K_h(x,[0,w])\le C,\qquad
  K_h(x,[y-1,y+1])\le C D(x)D(y) f_h.                           \tag{1}
$$
If $|x-y|\ge\delta w$ for any fixed $\delta>0$, then
$$
                   K_h(x,[y-1,y+1])\le C_\delta D(x)D(y)w^{-3}.    \tag{2}
$$
There exist fixed $A_*,c_*>0$ such that for $c_0w^2\le h\le C_0w^3$,
$$
                         K_h(0,[0,A_*])\ge c_* w^{-3}.             \tag{3}
$$
In particular the sum of the unit-bin bounds in (1) is at most $C' D(x)D(y)$, since $\sum_{0\le h\le C_0w^3} f_h=O(1)$. Constants may depend on the fixed parameters.

## 1. Sine comparison

For $d=0,B$ let $r=\pi/(w+2d)$. Choose $u=O(r^2)$ such that
$$
           \mathbb E[e^{uY}\sin(rY)]=0 .
$$
At $u=0$ the expression is $O(r^3)$ by centering. Its derivative in $u$ is at least $r\sigma_0^2/2$ uniformly for $|u|\le C_1 r^2$, for sufficiently large fixed $C_1$ and then small $r$. This proves existence. Write
$$
 g_d(x)=e^{ux}\sin(r(x+d)),\qquad
 \lambda_d=\mathbb E[e^{uY}\cos(rY)]=1-\tfrac12 r^2\sigma^2+O(r^4).
$$
The unrestricted step maps $g_d$ to $\lambda_d g_d$. Values removed by killing are nonpositive when $d=0$ and nonnegative when $d=B$ since overshoots are bounded by $B$. Thus
$$
          Pg_0\ge\lambda_0 g_0,\qquad Pg_B\le\lambda_B g_B .
$$
Both $e^{\gamma h}\lambda_d^h$ stay between positive constants in the stated range. Uniformly on the strip $g_B\asymp D/w$, while $g_0\asymp(D-1)/w$.

The probability of staying below a level $a\ge0$ for $m\ge1$ steps from zero is at most $C(1+a)/\sqrt m$ for either sign of the walk. Indeed put $b=\sqrt m$ and stop at the first exit of $[-b,a]$ or time $m$. The lower exit probability is at most $(a+B)/(a+b+B)$ by the stopped mean. The martingale $(b+S_i)(a-S_i)+\sigma^2 i$ gives an expected stopped time at most $(ab+B(a+b+B))/\sigma_0^2$. Dividing by $m$ bounds the probability of no exit. Apply this at the nearer wall over $\lfloor\eta w^2\rfloor$ steps, then iterate the supersolution on any preceding steps. This gives
$$
               K_h(x,[0,w])\le C_\eta D(x)/w
                     \quad(\eta w^2\le h\le C_0 w^3).             \tag{4}
$$
Smaller times have bounded discount. These arguments apply also to the reflected increment law $-Y$ and, by translation and a bounded change to $B_0$, to strips obtained by moving each endpoint a fixed distance.

## 2. Bins and crossings

The classical Berry–Esseen inequality for sums of centered independent identically distributed variables gives uniform distribution-function error at most $C B^3/(\sigma_0^3\sqrt m)$ from the corresponding normal law after $m$ steps. In particular any interval of length $D_0$ has probability at most $C(1+D_0)/\sqrt m$. All such bounds concern unrestricted increments.

For the bin estimate (1) reserve $k=\lfloor\min(h,w^2)/4\rfloor$ steps at each end and another $k$ free steps just before the end reserve. When $k=0$ increase the constant. The first reserve costs at most $C D(x)/\sqrt k$ in survival, the part after it through step $h-2k$ costs at most $C e^{-\gamma(h-3k)}$ by (4) and the bounded-discount case. For an endpoint in the target bin the reversed last $k$ increments with sign changed, started at $y$, must stay in $[-1,w+1]$. This costs $C D(y)/\sqrt k$. Conditional on everything outside the free reserve, hitting the bin costs $C/\sqrt k$. Multiplication gives (1).

For (2) only $h<w^2$ needs proof. Reflect if necessary so $x<y$. In the first part go forward to the first crossing of $x+(y-x)/3$ from below. Go backwards from $y$ with sign-changed increments to the first crossing of $y-(y-x)/3$ from above. Use the original strip in the forward part and $[-1,w+1]$ in the reversed part. The two portions must be disjoint on the event of interest since jumps are bounded, the actual endpoint differs from $y$ by at most one and the two levels are separated by at least $\delta w/3$. Both crossings occur and leave a positive number of middle steps requiring displacement at least $\delta w/4$ for large $w$. The forward probability of reaching its level before a lower exit is at most $C_\delta D(x)/w$, by the stopped mean and the bounded overshoot, stopping by time $h$. The reversed probability is at most $C_\delta D(y)/w$ by the same argument from the upper wall. These bounds use $x\le(1-\delta)w$ and $y\ge\delta w$.

For any possible middle length $m$, the probability of the required interval of length two is at most $C_\delta/w$. Indeed split in halves. One half must have displacement at least $\delta w/8$, costing at most $C_\delta m/w^2$ by Chebyshev. Conditional on that half, the other costs at most $C/\sqrt m$ by the interval estimate. Here $m\le w^2$, and bounded jumps rule out $m<2$. Sum over the two choices of half and then over the two crossing times. For fixed times the three pieces use disjoint increments. Summing the outer factors costs at most the product of the two crossing probabilities. This gives (2).

## 3. A central connection with a fixed terminal tolerance

There exists a constant $A>1$ depending only on $B,\sigma_0$ with this property. For each fixed $\varepsilon\in(0,1/4)$ and small enough fixed $\tau>0$, put $m=\lfloor\tau w^2\rfloor$, $k=\lceil 2/\sqrt\tau\rceil$. Starting at any $x\in[\varepsilon w,(1-\varepsilon)w]$, the probability of staying in the strip for $km$ steps and ending in $[z,z+A]$ is at least $c_{\varepsilon,\tau}/w$ for every $z$ in that same central interval.

To prove this divide the straight segment from $x$ to $z$ into $k$ equal parts, each of length at most $\sqrt m$ for large $w$. In the first $k-1$ blocks of $m$ steps require the endpoint to be within $\sqrt m$ of the next division point. At each step of this construction the new target center is within $2\sqrt m$ of the actual starting point. The normal approximation gives a positive lower probability independent of $\tau$ for large $w$. The chance of leaving the strip in such a block is at most $C\tau/\varepsilon^2$ by the maximal inequality for centered partial sums. Choose $\tau$ small to preserve a positive lower bound.

For the final block the distance to $z$ is again at most $2\sqrt m$. The normal interval probability is at least $cA/\sqrt m$ for fixed $A$ and large enough $w$, where $c>0$ depends only on the increment bounds. Choose $A$ large enough to absorb the two Berry–Esseen errors with a strict margin. To subtract paths that leave the strip, split the final block into halves. An exit implies that the maximum absolute partial displacement within at least one half, measured from the start of that half, exceeds $\varepsilon w/4$. This costs $C\tau/\varepsilon^2$ by the maximal inequality. Conditional on that half the other must hit an interval of length $A$, costing $C(1+A)/\sqrt m$. For sufficiently small $\tau$ the remaining probability is at least $c'A/\sqrt m$. All choices are fixed before $w\to\infty$, so multiplication proves the claimed connection estimate. The tolerance covers possible lattice gaps.

## 4. Lower bound from the two walls

For an initial distance between two fixed positive constants from a wall and $\eta w^2\le l\le C_0w^3$, the discounted mass ending inside $[\varepsilon w,(1-\varepsilon)w]$ is at least $c_\eta/w$ for sufficiently small fixed $\varepsilon$. Indeed the integral of $g_0$ is at least of this order by the subsolution. The integral over the omitted boundary regions is at most $C_\eta\varepsilon/w$ by (4). Use boundedness of $g_0$ on the remainder. The same conclusion holds on a strip narrowed by fixed amounts, decreasing $\varepsilon$ if needed.

From zero require a first step at least $\sigma_0^2/(4B)$, of uniformly positive probability since $\mathbb E Y_+=\mathbb E|Y|/2\ge\sigma_0^2/(2B)$. At the other end reserve a reversed walk with sign-changed increments starting from $y=A+1$ in the narrowed strip $[A,w-A]$. Choose $\varepsilon$ for both outer mass bounds at $\eta=c_0/4$, then choose $\tau$ as in Section 3 so $km\le c_0 w^2/4$. Split the $h-1-km$ remaining steps as equally as possible between the first and reversed walks. Both give discounted central mass at least $c/w$. Given their realized central points $x,z$, use Section 3 to connect from $x$ to $[z,z+A]$. The final piece then follows exactly the reversed trajectory read forward, translated by some amount in $[0,A]$. It stays inside $[0,w]$ and ends in $[A+1,2A+1]$. The three parts involve disjoint independent increments. The middle discount is bounded below, so their product proves (3) with $A_*=2A+1$.
