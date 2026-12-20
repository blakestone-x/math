# Strict separation from the cut at every fixed efficiency

Use the notation of the [full comparison](folded.md). Fix lead temperatures, a finite list of positive mode counts and at least one probe.

**Proposed theorem.** For each fixed $0<\delta<1$ the supremum of sustained power over the whole class in [the model](cut.md) satisfies
$$
                  \sup P<C D(\delta).
$$
This includes changing the scatterer, lead potentials, storage densities and trajectories. For three or more probes the ratio to $D(\delta)$ tends to $C$ as $\delta$ goes to zero. Hence the best constant on the whole deficit interval is sharp only as a limit. The proof gives a strict gap at each fixed target, without a useful numerical estimate of its size.

## 1. Why the entropy price can be improved

Fix $q\ge0$. Write $M=\max_X A_q(X)>0$, let $p_i$ be the folded prices and write $\ell_i=\beta_i(E-\mu_i)$ for the logits. For any positive price vector $r$ define the pair score
$$
 B_{ij}(r)=\int\big[(r_i\ell_i-r_j\ell_j)
                             (F(\ell_i)-F(\ell_j))\big]_+\,dE,
 \quad B(r)=\sum_{i<j}m_{ij}B_{ij}(r),
$$
where $m_{ij}$ is the smaller mode count. Let $b$ be a continuous function of $s=\beta/g$ supported on a compact subinterval of $(0,\infty)$, bounded by one in absolute value, with $b(h)=-1$, $b(h+1)=1$. Use $r_i=p_i+\varepsilon b(s_i)$ on probes, leaving both lead prices unchanged. This is still an admissible entropy primitive because the prices depend only on the individual temperatures. Each probe can have its own primitive. Take $0<\varepsilon<(q+h)/2$.

We show that for sufficiently small fixed positive $\varepsilon$,
$$
              \sup_{\text{instantaneous states}} B(r)<CM.       \tag{1}
$$
The average argument then applies unchanged. When the unperturbed cut is nearly saturated, a probe near the hot temperature would have to keep emitting heat, or one near the cold temperature keep absorbing it. Decreasing the first price and increasing the second exploits both obstructions at once.

## 2. Uniform control near equal prices

Consider prices in a fixed compact subinterval of $(0,\infty)$ containing all prices in use. On the positive set in the definition of $B_{ij}$ the two logits have the same sign. Their magnitudes are within a bounded factor of each other and
$$
       |\ell_i-\ell_j|\le K |r_i-r_j|\,|\ell_i|.
$$
Indeed the larger magnitude must be multiplied by the smaller price, and the product must be smaller. By $|F'(z)|\le e^{-|z|}$ and the same comparison for the priced difference, the positive part is bounded by
$$
                 K|r_i-r_j|^2 |\ell_i|^2 e^{-c|\ell_i|}
$$
for constants $K,c>0$. Thus if one endpoint has temperature in a fixed compact interval, change variables to its logit to get $B_{ij}(r)\le K'|r_i-r_j|^2$. This covers all changed pairs since the perturbation has compact support in inverse temperature.

For each fixed state the score is convex in $\varepsilon$ as a positive part of an affine function under integration. For fixed small $\alpha>0$ and $0<\varepsilon\le\alpha$, on changed pairs,
$$
 \frac{B_{ij}(r)-B_{ij}(p)}{\varepsilon}
 \le \frac{B_{ij}(p+\alpha b)-B_{ij}(p)}{\alpha}
 \le K'\frac{(|p_i-p_j|+2\alpha)^2}{\alpha},
$$
where $b$ is set to zero on the leads. This gives a uniform upper bound on the difference quotient. Along any sequence with $|p_i-p_j|\to0$, $\varepsilon\to0$, its limsup is at most zero by then letting $\alpha\downarrow0$. Unchanged pairs give zero directly.

## 3. Necessary conditions for saturating a pair

Let $k=|p_i-p_j|$. Suppose along a sequence $k\to k_*>0$ and $B_{ij}(p)-k M\to0$. We claim the actual slopes $x\le y$ from the folded proof tend to $h,h+1$, and the absolute crossing logit tends to the unique direct optimizer $X(q)$.

Reversed prices are impossible by the strict factor $35/72$ there. The two exterior moves take the ordered pair to the lead interval, increasing its optimized score **per unit price difference**. In the interior the occupation difference on $t>0$ is strictly smaller than that of the direct pair unless both endpoints coincide with the leads. The clipped pair therefore tends to the lead slopes. Indeed the optimized value is continuous on this compact set, including equal slopes where it is zero, by the uniform $X e^{-X}/h$ bound before division by $g$.

If $x\le h-\eta$ for a fixed $0<\eta<h$, first clip the cold side and then move $x$ to $h-\eta/2$. The resulting pair has a limiting cold slope $h+1$ and a positive price gap. Its limiting optimized value per unit gap is strictly smaller than $M$ by strict improvement on the remaining hot move. This is a contradiction. Thus $x\to h$. If $y\ge h+1+\eta$, first move it only to $h+1+\eta/2$ and use the same strictness at the limiting pair. These arguments allow escape in the original states. Finally continuity on the resulting compact slope neighborhood and the same exponential tail bound in the absolute crossing logit give the claim by uniqueness. In particular $k_*=1$.

## 4. A uniform improvement, even for arbitrarily many probes

Take a pair with at least one probe endpoint. On any saturating sequence from Section 3, consider $\varepsilon\downarrow0$. Reflect the energy coordinate as necessary to keep the crossing value positive and translate the crossing to zero. The price difference quotient of the score tends to
$$
 -\frac1g\int_0^{X/q}
    [e_i(X+ht)+e_j(X+(h+1)t)]
    [F(X+ht)-F(X+(h+1)t)]\,dt ,
$$
where $X=X(q)$, $i$ denotes the hotter endpoint and $e_i,e_j$ are the indicators that the respective endpoints are probes. Take a subsequence fixing the indicators. This is the derivative under the integral on the positive set of the limiting score. The zero set of its integrand before taking positive parts has measure zero. At $q=0$ the upper endpoint is infinity. In these coordinates the slopes are bounded above and bounded away from zero and the crossing values are bounded. The difference quotients are bounded in absolute value by $K(1+|t|)e^{-c|t|}$ by the Lipschitz property of the positive part and the Fermi tails. Dominated convergence applies.

Each of the three possible limits is strictly negative. Choose $\gamma>0$ such that each is below $-2\gamma M$. Uniformly over all pairs involving probes and all states,
$$
          B_{ij}(r)\le M[(1-\gamma\varepsilon)k
                                      +\gamma\varepsilon/4]       \tag{2}
$$
for sufficiently small $\varepsilon>0$. Otherwise take a violating sequence with $k$ convergent. If its limit is zero Section 2 gives a contradiction. If positive, the uniform upper bound on the difference quotient and $B_{ij}(p)\le kM$ force saturation, contradicting the strictly negative derivative just obtained.

Let $m=\min(n_H,n_C)$. Assign the probes independently to the sides of a random cut by fair coins. This shows
$\sum_{ij\ne HC}m_{ij}\le2(C-m)$, counting each unordered pair once. Thresholding the original prices instead gives $\sum_{ij\ne HC}m_{ij} k_{ij}\le C-m$. The direct pair costs at most $mM$. Summing (2) proves (1), in fact
$$
 B(r)\le [m+(1-\gamma\varepsilon/2)(C-m)]M .
$$
Taking the average and choosing the support parameter as in the folded proof gives
$$
 \boxed{\displaystyle P\le[m+(1-\theta)(C-m)]D(\delta)}
$$
for a $\theta>0$ depending only on the temperature ratio and the deficit. Indeed normalizing slopes by $g$ makes all scores proportional to $1/g$ and the choice of the perturbation can be made on that scale. No bound on the number of probes or modes is needed. Since $C>m$ with any positive-capacity probe, this proves strictness.
