# A uniform cubic shortfall near Carnot

Use [the moving cut model](cut.md), [the folded price](folded.md) and [the small price perturbation](strict.md). Write $m$ for the smaller lead mode count, $C$ for the maximum separating cut capacity and $D(\delta)$ for the optimal one-mode direct power. Allow any finite list of positive mode counts, any positive densities and the moving probes and averages of that model.

**Proposed theorem.** There is a constant $c>0$ depending only on $T_H/T_C$ such that at every relative Carnot deficit requirement $0<\delta<1$,
$$
                       P\le [C-c\delta(C-m)]D(\delta).
$$
In particular, for fixed temperatures the shortfall below the cut comparison is at least a positive constant times $(C-m)\delta^3$ as $\delta\to0$. This holds uniformly even if the number of probes and all mode counts vary with the deficit. No matching upper bound on the shortfall is asserted here.

## 1. Reducing uniformity to a pair estimate

Use $q\ge0$ and $M=M(q)=\max_X A_q(X)$. In the notation of [the strict bound](strict.md), write $p_i$ for the folded prices, $k=|p_i-p_j|$ and $B_{ij}$ for the score per available mode on one pair. Put $r_i=p_i+\varepsilon b_i$ where $b_i$ is the compactly supported function $b(\beta_i/g)$ on probes, zero on the leads. Take $\varepsilon>0$ small and fix $b$ depending only on $h=T_C/(T_H-T_C)$.

For pairs involving at least one probe, we show that whenever $\varepsilon\to0$ and $(1+q)\varepsilon\to0$,
$$
  B_{ij}(r)/M\ \le\ k(1-c_0\varepsilon)+o(\varepsilon)             \tag{1}
$$
for a constant $c_0>0$ depending only on $h$. The remainder is uniform over both endpoints, their potentials and the choice of which are probes. A direct lead pair separately has score at most $M$ without perturbation.

The statement can be checked on arbitrary sequences after taking subsequences. We use $c_0=1/2$. The only reduced parameters are the slopes $\beta_i/g$, $h$, the common crossing logit when slopes differ, and dimensionless logit offsets when slopes agree. The energy integral and $M$ share a factor $1/g$, so no absolute temperature enters (1).

If $q$ stays bounded take a subsequence tending to $q_0\ge0$ and with $k$ convergent. Sections 2 and 3 of the strict bound apply without change along this sequence. Indeed the prices lie in a common compact positive interval, $M$ has a positive limit, the reversed-price estimate is uniform, and the strict optimized comparisons at the limiting finite slopes apply by continuity in $q$. Thus for $k\to0$ the upper difference quotient divided by $M$ has limsup at most zero. When $k$ stays positive only saturation $B_{ij}(p)/M-k\to0$ can threaten (1), by the uniform difference quotient bound. In this case the slopes tend to $h,h+1$, $k\to1$ and the absolute crossing logit tends to $X(q_0)$.

At the limiting parameters the derivative of $B_{ij}$ with respect to $\varepsilon$ at zero is at most $-M(q_0)$. Indeed on the optimal direct interval $0<t<X/q_0$, with infinite right endpoint for $q_0=0$, each perturbed endpoint contributes the negative of a logit $X+ht$ or $X+(h+1)t$ times the positive occupation difference, integrated in $dt/g$. Either logit dominates $X-q_0t$. Reflection gives the same result at negative crossing. The derivative along the sequence follows as well by dominated convergence on difference quotients, using exponential tails on the compact slope neighborhood and the fact that the limiting product vanishes only at isolated displacements. This proves (1) for bounded $q$.

## 2. Uniformity as $q$ tends to infinity

Set $w=-F'$, and let $L_*=\max_{X>0}X^3 w(X)$. The direct interval formula gives
$$
             gq^2M(q)\longrightarrow L_*/6 .
$$
Indeed with $z=qt/X$ the fixed-$X$ integrand after multiplying by $gq^2$ is
$$
     X^3 z(1-z)\int_0^1 w(X[1+(h+a)z/q])\,da,\qquad 0<z<1 .
$$
This converges uniformly on compact $X$ sets and is bounded by $X^3w(X)z(1-z)$.

If $k=O(\varepsilon)$ and the price perturbation changes the pair, one endpoint has temperature in a fixed compact interval in units of $1/g$. On the positive set the logits have comparable magnitudes of the same sign. The difference has magnitude at most $K\varepsilon |\ell_i|/q$ for either endpoint $i$, by comparing the positive prices $q+O(1)$. The priced difference is at most $K\varepsilon |\ell_i|$. Thus
$$
           g B_{ij}(r)=O(\varepsilon^2/q)
$$
by exponential decay and integration in the logit of the compact endpoint. After division by $gM$ this is $O(q\varepsilon^2)=o(\varepsilon)$. An unchanged pair with $k\to0$ satisfies (1) directly.

It remains, up to subsequences, to treat $k/\varepsilon\to\infty$. Order the slopes $x=\beta_i/g\le y=\beta_j/g$, and write $a=y-x$. We have $a>0$, $x\le h+1$ and $k\le K a$ since the folded price is uniformly Lipschitz for $q\ge1$ and constant beyond $h+1$. Put
$$
                 \kappa=r_i-r_j,\qquad
                 J=r_j-x\kappa/a=q+O(1).
$$
These estimates hold throughout the perturbation segment.

By reflection take the common logit $X\ge0$. In $d=\ell_j-\ell_i$ the priced difference is $\kappa X-Jd$. Thus the positive interval joins $d=0$ to $d=\kappa X/J$ in either order. Substitution gives
$$
 g B_{ij}(r)=\frac{|\kappa|^3 X^3}{a J^2}
    \int_0^1 z(1-z)\int_0^1
       w\left(X[1+(x/a+t)\kappa z/J]\right)dt\,dz .                \tag{2}
$$
The argument is $X(1+O(1/q))$ uniformly. Therefore $B_{ij}(r)/M=O(k^3/a)=O(k^2)$. This implies (1) if $k\to0$.

Suppose $k$ has positive limit, so $a$ is bounded below. Only a bounded $a$ and an $X$ bounded away from zero and infinity can threaten (1), by (2) and the uniform bound $w(X(1+O(1/q)))\le e^{-X/2}$. Pass to limits $a_*,X_*,x_*,y_*,k_*$. The limit of (2) after normalization by $gM$ is
$$
           \frac{k_*^3}{a_*}\frac{X_*^3w(X_*)}{L_*}.
$$
Here $k_*=|\xi(x_*)-\xi(y_*)|\le\min(a_*,1)$ by the folded price formula, extending the fold continuously to zero. Thus this limit is at most $k_*$, with equality requiring $k_*=a_*=1$ and $X_*^3 w(X_*)=L_*$. The two fold values must be $h,h+1$, so $x_*=h$ and $y_*=h+1$ since their actual distance is one.

In the equality case $\kappa\to1$ and its derivative along the perturbation segment tends to $-1$ or $-2$ according to the number of probe endpoints. Differentiating (2) on this segment, the factors $q^2/J^2$ and the integral have derivatives $O(1/q)$ because $a$ is bounded below and $x,X$ are bounded. Thus the derivative of $B_{ij}/M$ converges uniformly on the segment to $-3$ or $-6$. Since the unperturbed score is at most $kM$, this proves (1) also in this final case.

## 3. The number of modes need not be fixed

From (1) there is a sufficiently small constant $\tau>0$ depending only on $h$ such that $\varepsilon=\tau/(1+q)$ gives
$$
          B_{ij}(r)/M\le k(1-\varepsilon/2)+\varepsilon/8
$$
on every probe-involving pair at every $q\ge0$. Otherwise a sequence $\tau\to0$ violating this bound would contradict (1). Take $\tau$ small enough to keep prices positive.

Removing the direct lead pair, let $S$ be the sum of all remaining pair capacities $m_{ij}=\min(n_i,n_j)$. Then $S\le2(C-m)$, since independent fair assignments of the probes to the two sides give expected cut $m+S/2$. Also
$$
             \sum_{\text{remaining pairs}}m_{ij}k\le C-m
$$
by the common random threshold on the unperturbed prices. Summing the score bounds therefore gives
$$
          P/\Delta-q\Sigma\le
             \left[m+(1-\varepsilon/4)(C-m)\right] M(q)
$$
by the same entropy primitive and directional projection as before.

Use $q$ selected for deficit $\delta$ by Section 5 of the folded comparison. We have $q<h/\delta$ if $q>0$, by the strict bound on the mean displacement, and otherwise the same bound is automatic. Hence $\varepsilon\ge\tau\delta/(1+h)$. The direct equality argument now gives the asserted result with $c=\tau/(4(1+h))$. The cubic order of the lower bound follows from $D(\delta)\sim K_*\delta^2$.

This is an AI-assisted mathematical derivation for independent review.
