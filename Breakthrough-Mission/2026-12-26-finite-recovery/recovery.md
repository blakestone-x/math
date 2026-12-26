# What finite survival observations determine

**Session 5 · 26 December 2026 · Proof proposal**

## Local identification and optimal accuracy

Pool $m\ge2$ independent copies of $X_j$ to make $X_{j+1}=(\sum X_j^{(i)}-1)^+$. Put $a=m-1$ and assume $X_0$ is a nonconstant nonnegative integer variable with $a\mathbb E[X_0m^{X_0}]=\mathbb E[m^{X_0}]<\infty$. Consider any subsequential limit on positive times of
$$
 \sigma_N=a^2N\sum_{j\ge1}\Pr(X_j>0)\delta_{j/N}.
$$
Write $\sigma$ for the limit. We observe this limiting measure. No rate for passage from the discrete process to the limit is assumed or proved here.

The mathematical input is the [preceding classification, Theorem 1 and equation (7)](https://github.com/blakestone-x/math/blob/be100693232e5b0441565150e9d50934423bf2f3/Breakthrough-Mission/2026-12-26-survival-limits/classification.md). All results here are conditional on that analytical proof. Associated to $\sigma$ is a probability $\pi$ on $[0,\infty]$, the weak limit along the same scales of the probabilities proportional to
$$
 \sum_{k\ge1} (ak-1)m^k\Pr(X_0=k)
 \big[1-(1+k(1-e^{-1/N}))e^{-k/N}\big]\delta_{k/N}.
$$
Every $\pi$ occurs and the correspondence is a homeomorphism for weak and vague convergence respectively. For finite observations use the following coordinate on the same space of probabilities.
$$
 L(x)=1-(1+x)e^{-x},\quad W(x)=\min(x^2,1),\qquad
 \mu=\frac{(W/L)\pi}{\int(W/L)\,d\pi}.
$$
The positive continuous weight $W/L$ has endpoint values 2 and 1. Thus this change is invertible. Neither coordinate recovers the entire unscaled law.

Use $d(x,y)=|p(x)-p(y)|$ with $p(x)=x/(1+x)$ and $p(\infty)=1$. Write $D_1$ for Wasserstein distance with this cost, equivalently the supremum of discrepancies on real 1-Lipschitz tests. Put $C_T(x)=\min(x,T)$.

**Theorem 1.** For $T\ge1$, observing $\sigma$ on $(0,T)$ determines exactly the law $(C_T)_\#\mu$. Two observations agree if and only if the clipped laws agree. The induced bijection is a homeomorphism onto the observation space. The exact minimax error for estimating $\mu$ is
$$
 \inf_{\widehat\mu}\ \sup_\mu D_1\big(\widehat\mu(\sigma|_{(0,T)}),\mu\big)
 =\frac1{2(1+T)} .
 \tag{1}
$$
On each fiber the radius is its clipped mass at $T$ times this number. The observation excludes $T$ itself, which matters for atoms.

**Theorem 2.** Take rational $T\ge2$, $0<\delta\le1/2$, and uniform grid $t_i=\delta+ih$, $0\le i\le n$, $t_n=T$, with rational $h\le\delta/2$. Use rational bin readings and a known rational error budget $E$ including rounding. Suppose the sum of the absolute errors in the $n$ bin masses on $(t_i,t_{i+1}]$ is at most $E$. In the last bin omit $T$. There is a finite estimator with
$$
 D_1(\widehat\mu,\mu)\le\frac{1}{2(1+T)}
 + C\left(\delta+\frac{T^3 E+hT[1+\log(T/\delta)]}{\delta^4}\right)
 \tag{2}
$$
for an absolute constant $C$. Rational rounding of the observations can be included in $E$. The law clipped at $T$ is recovered with just the second term. The reconstruction uses $O(n^3)$ arithmetic operations and comparisons, with polynomial bit complexity on rational inputs.

For instance let $T$ be an integer tending to infinity, $\delta=T^{-2}$, $h=T^{-12}$, $E\le T^{-13}$. At most $T^{13}$ observations suffice for error $1/(2(1+T))+O(T^{-2})$. The lower bound in (1) holds even with zero noise. This proves the sharp leading constant in this sampling regime. We do not claim optimal sample or noise exponents.

## Identities and uniform bounds

Here are the inputs from the preceding proof. There is a weakly right-continuous family of finite measures $\nu_t$ on $(0,\infty)$ of mass $H(t)$ and first moment $M(t)\le1$. Write $e_t=1-M(t)$, $\lambda_t=x\nu_t+e_t\delta_\infty$, and $\Lambda_t=\tau_t\nu_t$, translating by $t$ to the right. Set $Q_v(F)$ equal to the image of $F\otimes F$ under $(r,w)\mapsto r+w-v$. For $0<u<t$,
$$
 \Lambda_t+\sigma|_{(u,t]}=\Lambda_u+\tfrac12\int_u^t Q_v(\Lambda_v)\,dv .
 \tag{3}
$$
Both inputs exceed $v$, so the output exceeds both inputs. This order property will work in both directions.

There is a positive nondecreasing locally absolutely continuous $B$, with $B(t)\gtrsim\min(1,t^2)$, such that
$$
 (\log B)'=H,\quad dH=\tfrac12H^2\,dt-d\sigma,\quad
 e^{-2st}A(s)\le J(t,s)/B(t)\le e^{st}A(s),
 \tag{4}
$$
$$
 A(s)=\int L(sx)/L(x)\,d\pi(x),\quad
 J(t,s)=\int L(sx)\,d\lambda_t(x).
$$
Use the continuous endpoint ratios $s^2,1$. In particular $L\lambda_t/J(t,1)\Rightarrow\pi$ at zero, by taking limits in its integrals against $L(sx)/L(x)$ and using the signature uniqueness in the preceding paper. Therefore
$$
 Z_t=\int W\,d\lambda_t,\qquad \mu_t=W\lambda_t/Z_t\ \Rightarrow\ \mu .
 \tag{5}
$$

We give loose numerical bounds so that reconstruction requires no input-dependent parameters. Put $R(t)=B(t)A(1/t)$. Then $R(t)\le e^2$ by (4). If $B(t)/B(t/2)\le16$, then $H(t)\le12/t$. Indeed
$$
 H(v)\ge H(t)/(1+(t-v)H(t)/2),\qquad 0<v\le t ,
$$
by scalar comparison with $y'=y^2/2$ since the remaining increments are nonpositive. Integrating gives $B(t)/B(t/2)\ge(1+tH(t)/4)^2$. In this case at least half of $\lambda_t$ lies above $t/24$, so $R(t)\ge L(1/24)/(2e)>1/20000$. Otherwise $R(t)>4R(t/2)$ since $L(2x)\le4L(x)$. The latter alternative cannot continue indefinitely since $B(u)\gtrsim u^2$ at zero whereas successive halvings would divide $B$ by more than 16. Thus for $0<u\le v$,
$$
 B(v)/B(u)\le 200000(v/u)^2,\quad H(u)\le4000/u,\quad
 \sigma((u,\infty))\le 10^7/u .
 \tag{6}
$$
Use $A(1/u)/A(1/v)\le(v/u)^2$, the same half-interval bound and integration of (4). Also $Z_t\ge J(t,1)\ge c t^2$ for $0<t\le1$ by $A(1/t)\le t^{-2}$.

## Proof of local identification

Suppose the observations agree. Restrict (3) with upper endpoint $T$ to $(t,T)$ to obtain a backward equation for $\mathcal F_t=\Lambda_t|_{(t,T)}$,
$$
 \mathcal F_t=\sigma|_{(t,T)}-\tfrac12\int_t^T Q_v(\mathcal F_v)|_{(t,T)}\,dv .
 \tag{7}
$$
The total variation norm of the difference of two solutions is bounded by its integral from $t$ to $T$ with coefficient $(H_1+H_2)/2$, by expanding the difference of products. Backward Gronwall on each $[\epsilon,T]$ gives equality. Thus $\lambda_t$ is known below $T-t$, and its total is one. To include $T=1$ use $U_t(x)=\min(W(x),(T-t)^2)$. The probability proportional to $U_t\lambda_t$ clipped at $T-t$ is known since the weight is constant beyond that point. As $(1-t)^2W\le U_t\le W$ for small $t$, its limit after clipping is $(C_T)_\#\mu$ by (5).

For the converse first assume $\mu$ has finite support away from zero, allowing infinity. Then
$$
 \lambda_0=\frac{\mu/W}{\int d\mu/W},\quad
 \nu_0(dx)=\lambda_0(dx)/x\quad(0<x<\infty).
$$
The preceding paper's proof of Theorem 2 gives $B(0+)>0$ and $\lambda_t\Rightarrow\lambda_0$. We justify using (3) at zero. By (4), $H/\sqrt B$ is nonincreasing, so $H(0+)$ exists, possibly infinite. For $s>0$ put $E(t,s)=\int(1-e^{-sx})\,d\nu_t$. The kernel after division by $x$ is continuous on the compactification, so $E(0+,s)\le\|\nu_0\|$. The transform equation from (3) gives
$$
 E'=-(s-E)H+sE-E^2/2,\qquad 0\le E\le s .
$$
If $H\ge K$ on $(0,d)$ then $E'\le(s+K)E-sK$. Integration backwards gives $E(0+,s)\ge sK(1-e^{-(s+K)d})/(s+K)$. Letting $s\to\infty$ proves $H(0+)\le\|\nu_0\|$. Thus the birth integral is finite at zero, and $\Lambda_u\to\nu_0$ vaguely away from zero by the limit of $\lambda_u$.

Restrict (3) to $(t,T)$ and send $u\downarrow0$, testing continuous functions compactly supported in this interval. This gives
$$
 \mathcal F_t=\nu_0|_{(t,T)}+\tfrac12\int_0^t Q_v(\mathcal F_v)|_{(t,T)}\,dv .
$$
Equal clipped laws give equal $\nu_0$ below $T$ because $W=1$ beyond $T$. Forward Gronwall and (7) prove equality of the observations. For general inputs approximate the two laws by the same finite quantization below $T$ moving zero to positive sites, quantizing each tail separately within $[T,\infty]$. This preserves equality after clipping. Pass to the limit by continuity of the preceding classification and vague restriction to the open interval. The resulting bijection is a homeomorphism since every clipped law is also an input supported on $[0,T]$, this section is continuous, and the clipped space is compact.

Finally send the atom at $T$ of the clipped law to the midpoint of $[p(T),1]$ in the $p$ coordinate. Its transport cost is at most half the length of that interval times the atom's mass. Placing all of this mass at $T$ or all at infinity gives indistinguishable laws at twice that distance, as seen by testing $p$ itself. This proves (1).

## A uniform estimate at the singular initial time

The key quantitative fact is
$$
 D_1(\mu_t,\mu)\le Ct .
 \tag{8}
$$
It holds even when $Z_t\to0$. For a globally Lipschitz $\phi$ vanishing at zero, write $I_t(\phi)=\int\phi\,d\nu_t$. Testing (3) in the translated coordinate $r$ against $\phi((r-t)^+)$ and differentiating gives
$$
 I_t'=-I_t(\phi')+\tfrac12\iint\phi(x+y)\,d\nu_t(x)d\nu_t(y).
$$
More explicitly, start from a fixed positive lower time and integrate arrivals from (3). The removed masses are annihilated by this test. Differentiate along the unit drift by absolute continuity and Fubini. On a compact time interval the initial and integrated arriving measures are finite with finite first moments by (6) and $M\le1$. They dominate $\Lambda_t$, so nondifferentiability of $\phi$ causes no contribution for almost every $t$. In particular $e_t'=H e_t$ by taking $\phi(x)=x$.

Suppress time and put $w=xW$. Subtract $H I(\phi)$ from the derivative to obtain
$$
 (\partial_t-H)I(\phi)=\tfrac12\iint R_\phi(x,y)\,d\nu(x)d\nu(y)-e_t I(\phi'),
$$
$$
 R_\phi(x,y)=\phi(x+y)-\phi(x)-\phi(y)-y\phi'(x)-x\phi'(y).
$$
Take $\phi=wf$ with $f$ 1-Lipschitz in $d$, $f(\infty)=0$, or $f=1$. Then $|\phi'|\le C\min(x^2,1)$. For $0<y\le x$,
$$
 |R_\phi(x,y)|\le C w(x)y .
$$
If $x\ge1/2$, use the global Lipschitz bound on the increment and $|\phi'(y)|\le Cy$. If $x<1/2$, subtract $f(0)z^3$, whose remainder $R$ is identically zero. The residual function has derivative $O(z^3)$ on $(0,1)$, giving $O(x^3y)$ term by term. Consequently $|(\partial_t-H)I(\phi)|\le C Z_t$, since $M\le1$. This also gives $|Z_t'-H Z_t|\le C Z_t$ using $Z_t=I(w)+e_t$. The quotient rule yields $|\partial_t\mu_t(f)|\le C$ for every test vanishing at infinity. Integrate from a positive time and pass to zero by (5). This proves (8).

## Backward reconstruction from bins

We prove Theorem 2 with an explicit algorithm. Constants below are absolute and can be large. If $TE>1$, (2) is trivial by diameter one, so return any probability in this case. Otherwise replace negative readings by zero. Denote the resulting readings on $(t_i,t_{i+1}]$ by $y_i$, omitting $T$ in the final cell, the true masses by $s_i$ and absolute errors by $\epsilon_i$. Thus $\sum\epsilon_i\le E$.

**Upper bounds on the unknown masses.** Define
$$
 b_n=4000/T,\quad b_i=\frac{b_{i+1}}{1+h b_{i+1}/2}+y_i,\quad K_i=b_i+E .
$$
Put $H_i=H(t_i)$ for $i<n$ and $H_n=H(T-)$, respecting the open endpoint. Then
$$
 H_i\le K_i\le H_i+4000/T+2E+Ch/t_i^2 .
 \tag{9}
$$
Indeed the backward flow without loss gives $z\mapsto z/(1+hz/2)$, increasing and 1-Lipschitz on nonnegative values. Starting with $H_{i+1}$, the extra contribution to $H_i$ from the losses is between $e^{-4000h/t_i}s_i$ and $s_i$. Subtract the no-loss trajectory from $H$ in (4) and integrate the linear difference equation backwards. Its coefficient is the average of the two trajectories, bounded by $4000/t_i$ since the no-loss trajectory stays below $H$. This argument includes atoms at the right endpoint of each ordinary cell. Iterating bounds the possible underestimate by $\sum\epsilon_i$, and the overestimate by $4000/T+\sum\epsilon_i+4000h\sum_{j\ge i}s_j/t_j$. Apply (6) to the last sum.

**Metric and correction.** For measures on $[\delta,T)$ use the norm
$$
 \|F\|_*=\int_\delta^T |F([\delta,r])|\,dr
 =\sup_{{\rm Lip}(f)\le1,\ f(T)=0}\left|\int f\,dF\right| ,
$$
where Lipschitz is Euclidean. The equality follows by integrating the cumulative function against $-f'$ and choosing its sign. Extend tests by zero beyond $T$ and discard any output there. For nonnegative $F,G$ supported on $[v,T)$,
$$
 \|Q_v(F)-Q_v(G)\|_*\le(\|F\|+\|G\|)\|F-G\|_* ,
 \tag{10}
$$
with undecorated norms denoting total mass. Indeed translation by the other variable minus $v$ moves right, preserving admissibility of tests.

Set $G_n=0$. For decreasing $i=n-1,\ldots,0$ compute the signed grid measure
$$
 P_i=G_{i+1}+y_i\delta_{t_{i+1}}-\tfrac h2 Q_{t_{i+1}}(G_{i+1})
 \quad\text{on }[t_i,T).
 \tag{11}
$$
Take its cumulative values on the cells $[t_j,t_{j+1})$, $i\le j<n$. Clip each to $[0,K_i]$, sort in nondecreasing order, then round **down** to multiples of $\rho=h^2/T^3$. These are the cumulative values of $G_i$, supported on the grid in $[t_i,T)$.

Write $F_i=\Lambda_{t_i}|_{[t_i,T)}$, so $F_n=0$. Its cumulative function is nondecreasing and in $[0,K_i]$. Clipping cannot increase distance to it. Sorting also cannot increase that distance, even for a target varying within each cell. For two out-of-order values interchange them and compare at matching offsets in the two cells using
$$
 |a-u|+|b-v|\le |a-v|+|b-u|\quad(a\le b,\ u\le v).
$$
Integrate and repeat. Rounding costs at most $T\rho$ in the norm. This correction enforces positivity without paying a multiplicative factor at every step.

**Consistency and stability.** Let $d_i=\|G_i-F_i\|_*$ and $c_j=(K_j+H_j)/2$. From (3), (10) and the correction,
$$
 d_i\le(1+hc_{i+1})d_{i+1}
 +C\left(T\epsilon_i+hs_i+\frac{h^2}{t_i^2}
 +\frac{Th}{t_i}\left(s_i+\frac h{t_i^2}\right)+T\rho\right).
 \tag{12}
$$
For detail, replacing the true cell losses by their right endpoint costs at most $hs_i$, including the last bin since tests vanish at $T$. Readout error costs at most $T\epsilon_i$. For $t_i<v<t_{i+1}$ use (3) on the common set $[\delta,T)$ to get
$$
 \|\mathcal F_v-F_{i+1}\|_{\rm TV}\le s_i+Ch/t_i^2 ,
$$
where $\mathcal F_v$ denotes the continuous-time restriction from (7). At the last endpoint any loss exactly at $T$ vanishes on this set. Applying (10) at shift $v$ and bounding the test norm by $T$ times total variation costs at most $CTh(s_i+h/t_i^2)/t_i$ in the birth integral. Changing the shift of the remaining product to $t_{i+1}$ costs at most $Ch^2/t_i^2$ by Lipschitz continuity. This proves (12).

Crucially, for every $k\le n$,
$$
 \prod_{j=1}^k(1+hc_j)\le C(t_k/\delta)^2 .
$$
The right sum of $H_j$ is at most $\log(B(t_k)/B(\delta))+Ch/\delta$, since the upward variation is bounded by $\int_\delta^T H^2/2$. By (9) the extra sum for the caps is $O(1+TE+h/\delta)=O(1)$. Use (6) and $1+x\le e^x$. Thus error amplification is polynomial even for singular observations.

Unroll (12), multiplying each inhomogeneous term by at most $C t_i^2/\delta^2$. The tail estimate (6) gives $\sum t_i s_i\le C(1+\log(T/\delta))$ by integration of the tail, and $\sum t_i^2s_i\le CT$ by the same argument. Also $\sum h/t_i\le C\log(T/\delta)$, and $\sum t_i^2 T\rho\le hT$. Consequently
$$
 d_0\le C\delta^{-2}\left(T^3E+hT[1+\log(T/\delta)]\right).
 \tag{13}
$$

## Returning a probability

Set $R=T-\delta\ge1$. In integrals over $G_0$ write $x=r-\delta$. Compute
$$
 Z^*=1-\int x(1-W(x))\,dG_0(r).
$$
If $Z^*\le0$ return any probability on $[0,R]$ for the clipped estimate. Otherwise form the measure on $[0,R)$ with weights $xW(x)dG_0(r)/Z^*$ at $x$. Cap its cumulative function at 1 and put any missing mass at $R$. Call the clipped estimate $\gamma$.

With $F_0$ instead of $G_0$, the normalizer equals $Z_\delta$ because $W=1$ above $R$. The resulting probability is $(C_R)_\#\mu_\delta$. Before the final cumulative cap, complete the approximate measure to total mass one by a possibly signed atom at $R$. For any 1-Lipschitz test $f$ in the compactified metric with $f(R)=0$, extended by zero, the two Euclidean kernels $x(1-W(x))$ and $xW(x)f(x)$ vanish at the upper endpoint and have uniformly bounded Lipschitz constants. For the second use $|f(x)|\le1/(1+x)$ and $|f'(x)|\le(1+x)^{-2}$ almost everywhere. Thus both the normalizer and each unnormalized test integral have error $O(d_0)$.

If $|Z^*-Z_\delta|\le Z_\delta/2$, the quotient error is $O(d_0/Z_\delta)$. Capping the cumulative function cannot increase distance to a probability by the same integral norm identity in the $p$ coordinate, applied to differences of equal total mass. In the other case the bound is automatic by diameter one. By (8), $Z_\delta\ge c\delta^2$ and $|p(T)-p(R)|\le\delta$ we obtain
$$
 D_1(\gamma,(C_T)_\#\mu)\le C(\delta+d_0/\delta^2).
$$
Finally shift every reconstructed $p$ coordinate up by $(1-p(T))/2$. This is an isometry on the clipped interval. Applied to the true clipped distribution it has distance at most $(1-p(T))/2$ from the original law by coupling to each original point. Equation (13) proves (2).

All convolutions in (11) land on the same grid. Direct multiplication costs $O(n^2)$ operations per step and comparison sorting costs $O(n\log n)$. Each cap update is a fractional linear transformation with rational coefficients. Multiplying its two-by-two matrices after clearing denominators at each input gives polynomial bit lengths, since logarithms of the matrix norms add up to a polynomial in the input size. Rounding the cumulative values resets their denominator at every step, and their magnitudes are bounded by (9). Thus intermediate rational products, sums and final normalization have polynomial bit length as well.

For an arithmetic model without unit-cost floor, (9) and $h\ge3/(2n)$, $T\le n/4+1/2$ imply $K_i=O(n)$ and $\rho^{-1}=O(n^5)$. Thus each clipped value can be rounded by doubling and binary search in $O(\log n)$ comparisons and arithmetic operations.

## How much information can a fixed number of readings carry?

**Theorem 3.** Fix $T\ge1$ and $n\ge1$. Even $n$ exact, predetermined interval masses with endpoints bounded away from zero and intervals contained in $(0,T)$ have worst-case error at least
$$
 \frac12\max\left\{\frac1{1+T},\frac1{n+1}\right\}.
 \tag{14}
$$
The same bound holds for any $n$ real summaries continuous on the space of observations with the vague topology. For this latter class the **infimum** of the minimax errors equals (14). These summaries may process the entire observation before reporting the numbers. Achievability for that class does not imply achievability with $n$ ordinary bins.

The first lower bound is (1). For the second, work in the $p$ coordinate. Put smooth probability densities on $n+2$ tiny, pairwise disjoint intervals inside $(0,1)$, with the $j$th within $\epsilon$ of $j/(n+1)$ for $0\le j\le n+1$. Use arbitrary mixtures of these densities for $\mu$. The vector of readings is continuous on the simplex of weights. For continuous summaries this follows from the classification. For interval masses, each corresponding $\pi$ has a density supported away from both endpoints. Theorem 2 of the preceding paper makes $\sigma$ absolutely continuous, so global vague convergence on $(0,\infty)$ implies convergence of these bin masses. The intervals are relatively compact in that larger space and the limit has no atom even at the excluded endpoint $T$.

By the [topological Radon theorem](https://www.renyi.hu/~barany/cikkek/5.pdf#page=1) two mixtures on disjoint faces have identical readings. Explicitly, on the unit sphere in the zero-sum subspace of $\mathbb R^{n+2}$ take the positive part of the vector and normalize it to have sum one. Apply Borsuk–Ulam to the readings of this mixture. The antipodal vector uses disjoint indices. Any transport between those two inputs moves every unit of mass by at least $1/(n+1)-2\epsilon$. Apply the triangle inequality and send $\epsilon$ to zero. In particular the obstruction persists for smooth inputs, with no need for bursts.

For the upper bound on continuous summaries, divide $[0,1]$ into $n+1$ cells. The last cell has length $l=\max\{1/(1+T),1/(n+1)\}$, and the others have equal lengths at most $l$. The last cell contains the entire hidden interval $[p(T),1]$. Replace the hard assignment to each cell by continuous nonnegative weights summing to one, interpolating linearly across a width $\epsilon$ immediately **left** of each interior boundary. Take $\epsilon$ smaller than every cell length. These weights are constant on the hidden interval, so their integrals against the input are continuous functions of the observed survival measure by Theorem 1. Report the first $n$ integrals and use the sum constraint for the last. Assign each reported mass to its cell center. Sending each point to these centers according to its weights costs at most $l/2+\epsilon$. Taking the infimum proves the claim.

Thus any sequence of fixed-bin schemes matching (1) to additive $O(T^{-2})$ needs $n\ge T-O(1)$. Theorem 2 gives a sufficient polynomial count, leaving a substantial gap for actual bins.


## Precedents and scope

The local structure has a precise inverse spectral antecedent. If $\nu_t(dx)=f(x,t)\,dx$ is regular with loss density $f(0,t)$, then $\mathcal A(\alpha,t)=f(\alpha,t)/2$ satisfies
$$
 \mathcal A_t=\mathcal A_\alpha+\mathcal A*\mathcal A,\qquad
 q(t)=\mathcal A(0,t).
$$
Here $q$ denotes the spectral potential. This is [Simon's equation (1.28), Theorems 1.4 and 1.5](https://emis.de/ft/50673#page=6). See also Theorem 6.3, (6.7) and Theorem 7.1 for the integral equation and uniqueness. We credit the two local directions in this regular setting. In the coalescence literature [Chen, Dagard, Derrida and Shi, Appendix A (A.2)](https://arxiv.org/pdf/2001.00853#page=22) give a triangular forward expansion. [Daudé, Macià, Meroño and Nicoleau, Algorithm 4.9 and Theorem 5.1](https://arxiv.org/pdf/2402.06321#page=23) study related local reconstruction and stability for the radial Calderón problem.

The claims here concern the normalized compactified entrance law for all the preceding critical limits, including singular measures and cases with infinite total loss near time zero. For example $4\,dt/t^2$ is allowed. The finite data in (2) are noisy masses on disjoint intervals. They need not approximate a density in an integral norm. The sharp horizon constant depends on the chosen coordinate and metric. No global priority, external peer review or formal certification is claimed.

