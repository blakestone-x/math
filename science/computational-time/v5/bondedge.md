# The logarithmic transition for a message between specified endpoints

**Supplement to bonds.md, Sections 3–5 and 10.** This refines the critical scale. Use the same cone, displacement $x$, covector $l$ with $l(x)=1$, Poisson intensity $1/p$ on $I(0,t x)$ and independent bond probability $p$. Add the two specified endpoints, including their own independent incident edges. Assume $p\to0$, $t\to\infty$ and $t/L$ bounded above and away from zero, with $L=\log(1/p)$. Define
$$
 \kappa=C(l)^{1/d},\qquad a=(d-1)/2,\qquad
       B=\kappa t-L-a\log t .
$$
The connection probability tends to zero if $B\to-\infty$, tends to one if $B\to+\infty$, and stays away from both zero and one on bounded sets of $B$. The shift comes from the cost of arriving near the correct final transverse position. No limiting distribution inside the bounded window is claimed.

## 1. The expected number of paths

Set $f(z)={\bf1}_K(z)\exp(-\kappa l(z))$, a probability density since $C(\kappa l)=1$. Its mean is $d x/\kappa$ and its covariance is nonsingular. Write $f_k$ for the density of the sum of $k$ independent draws. For a displacement $y$ denote the volume integral of $k$ successive increments in $K$ with sum below $y$ by $J_k(y)$, now using a vector argument. For $k\ge1$ we have
$$
 J_k(y)=e^{\kappa l(y)}\int_K e^{-\kappa l(w)} f_k(y-w)\,dw
 \ \le\ C_0 e^{\kappa l(y)}(1+k)^{-d/2}.
$$
Indeed the integral is exactly $f_{k+1}(y)$ by convolution. The bound also holds for $k=0$ with $J_0(y)={\bf1}_{\operatorname{int}K}(y)$ and a sufficiently large $C_0$. At $y=tx$, for every $|k-\kappa t/d|\le\sqrt t$, the reverse estimate holds up to a positive constant by restricting $w$ to a fixed bounded ball inside $K$.

Here are details behind these density estimates. The characteristic function $\phi$ of the centered law is square integrable by Plancherel, tends to zero at infinity, and satisfies $|\phi(u)|<1$ for every nonzero $u$ since the distribution has an interior density. Near zero its modulus is bounded above by $\exp(-c|u|^2)$ by positive covariance. Consequently the functions $\phi(u/\sqrt{k})^k$ converge in $L^1$ to the characteristic function of the centered Gaussian with that covariance. On $|u|<\epsilon\sqrt k$ use Gaussian domination and the second-order expansion. The integral over the complement is at most $k^{d/2}\|\phi\|_2^2 r^{k-2}$ with $r<1$. Fourier inversion gives uniform density convergence for the centered sums divided by $\sqrt k$. This yields the sup bound and a matching lower bound within any fixed number of standard deviations. The original density is bounded for $k=1$.

In fact
$$
 \sum_{k\ge0} J_k(tx)\asymp e^{\kappa t}t^{-a}.
$$
For the upper bound tilt at $\theta=dk/t$ for each $k\ge1$ as in Section 3 of bonds.md. The normalized density at this tilt scales from $f$ by dilation $\kappa/\theta$, so its $k$-fold sum density is bounded by $C_0(\theta/\kappa)^d k^{-d/2}$. Integrating the final deficit gives a cancelling factor $C(\theta l)=(\kappa/\theta)^d$. Thus
$$
 J_k(tx)\le C_0 k^{-d/2}\exp\!\left(dk\log\frac{\mathrm e\kappa t}{dk}\right).
$$
The exponent has maximum $\kappa t$ at $k_*=\kappa t/d$, and second derivative $-d/k$. On $[k_*/2,2k_*]$ a Gaussian sum costs $O(\sqrt t)$. The left remainder is exponentially smaller and the right tail decreases geometrically. The lower bound follows by summing the preceding matching estimates for $|k-k_*|\le\sqrt t$.

Let $Z$ be the number of linking paths. Now $\mathbb E Z=p\sum_k J_k(tx)\asymp e^B$. This proves the subcritical assertion by Markov's inequality. For bounded $B$, the failure probability is also bounded below. Reveal everything except the initial endpoint's outgoing bonds and count the sites that can reach the terminal, including the terminal itself. If the count is $R$, failure has conditional probability $(1-p)^R$. The number of paths after revealing the remaining edges has expectation at least $p\mathbb E R$, since every hit supplies at least one path. Jensen's inequality gives failure probability at least $(1-p)^{\mathbb E Z/p}$.

## 2. A path count with a narrow band of lengths

Consider a central block of width $T$ and $M$ possible initial vertices preceding it and $M$ possible final vertices following it. All bonds in this experiment are fresh. Count paths only through the block between these two frontiers, using $k$ internal vertices with $|k-\kappa T/d|\le\sqrt T$. Denote their number by $Z_0$. We claim
$$
 \mathbb E Z_0 \asymp M^2 p\,e^{\kappa T}T^{-a},
 \qquad
 \frac{\operatorname{Var}Z_0}{(\mathbb E Z_0)^2}
 \le (\mathbb E Z_0)^{-1}+O(M^{-1})+o(1)
$$
as $T\asymp L$. The first estimate follows above. For the second compare two lengths $k_1,k_2$ in the band. As in Section 10, let $m$ count common internal vertices, $r$ their common runs and $b$ shared frontier edges. With no common internal vertices the contribution gives exactly the product of the means. For other terms the weight factor relative to independent paths is at most $p^{r-b}M^{-b}$. This includes the restriction on choices of frontier labels. When $r<b$ the paths must be identical, giving the reciprocal term in the variance after summing over lengths.

For $r>b$, tilt each path at $\kappa$. Given the first list, integrating over new vertices in the second costs at most $e^{\kappa T}$, since $C(\kappa l)=1$. Relative to the second volume this loses $O(T^{d/2})$. There are at most $4(C_1 T)^{3r}$ specifications of runs and shared frontier edges. Since $b\le2$, summing these costs with $p^{r-b}$ gives $o(1)$ uniformly in the two lengths.

For $r=b\ge1$ the only shared runs are a prefix, a suffix, or both. Their lengths $u,v$ with $u+v=m$ determine the pattern. Integrate the prefix from the lower block corner and the suffix backwards from the upper block corner. If the sum of their $m$ increments is $z$, each remaining middle list has volume bounded by $J_{k_i-m}(Tx-z)$ for $i=1,2$. This also covers an empty middle. Dropping restrictions between the two middle lists can only enlarge the bound. Using Section 1 twice and integrating the shared increments gives the following volume ratio relative to the two independent path integrals:
$$
  C_2\left(\frac{k_1 k_2}{(1+k_1-m)(1+k_2-m)}\right)^{d/2}
                 2^{-dm},
$$
because $C(2\kappa l)=2^{-d}$. For $m\le\min(k_1,k_2)/2$ the polynomial factor is bounded. For larger $m$ the geometric decay dominates every power of $T$. There are at most $m+1$ choices of lengths of shared runs, so the sum is bounded uniformly. Including $M^{-b}$ gives $O(1/M)$. Summing over $k_1,k_2$ with the corresponding mean weights proves the variance claim.

For bounded $B$ use $T=t$ and $M=1$. The second moment inequality gives a positive lower bound on success. If $B\to+\infty$, reserve width $q=\sqrt B$ at each end. Use the frontier construction of Section 10 of bonds.md, growing $M=\lceil\exp(\gamma q)\rceil$ for sufficiently small fixed $\gamma>0$. Each reserve contains order $q$ fixed-width blocks and $M<1/p$ eventually. Both frontiers succeed with probability tending to one. For $T=t-2q$, $\kappa T-L-a\log T\to+\infty$. The conditional second moment estimate now forces success with probability tending to one. This proves the transition.

## 3. Four dimensions

For $n$ independent uniform internal sites in a full Lorentz interval put
$$
 z=(192 n p)^{1/4},\qquad B=z-\log(1/p)-\tfrac32\log z+O(1).
$$
To transfer the result, sandwich by Poisson intensities $(1\pm n^{-1/4})n/|W|$. Poisson concentration makes any count-bracketing failure negligible and for $z\asymp\log n$ the change in $z$ tends to zero. Substitution shows a bounded transition window at
$$
            (192 n p)^{1/4}=\log n-\tfrac52\log\log n+O(1).
$$
The sign of this second term in the $n$ parametrization includes the contribution from $\log(1/p)=\log n-4\log z+\log 192$. In particular choosing $p=(\log n)^4/(192n)$ gives connection probability tending to one, although changing $p$ by a relative amount tending to zero can move the experiment below the transition. This is an asymptotic threshold result for the independent-pair model.

