# The sharp determinant degree for existence of floating Fermi states

## 1. Result

Take a finite number of fixed positive-temperature Fermi leads and finitely many floating Fermi probes. The scattering matrix $S(E)$ is square rational inner in the upper half-plane. Each reservoir has any finite positive number of channels. Assume every probe is connected to a lead, ignoring direction and grouping all channels of each reservoir. We impose **no condition on the static background** $S(\infty)$. Let $d$ be the number of poles of $\det S$ with multiplicity.

**Proposed theorem.** If $d\le2$, the particle and energy balances have a positive-temperature solution. The set of all solutions is compact inside the positive-temperature domain. Its total Brouwer degree in inventory coordinates is $+1$. In particular, if every solution is regular there are finitely many, their number is odd, and $n$ linearly attracting solutions require at least $n-1$ linearly unstable solutions. For constant positive probe densities of states all trajectories from finite positive-temperature initial data exist globally and enter a common compact subset of that domain in finite time.

The conclusion holds also for any higher degree if across every nonempty set of probes some transmission probability out of that set is bounded below by $c/E^2$ on both tails for some $c>0$. Neither claim requires reciprocity. No convergence of all trajectories to equilibria is asserted.

The degree threshold is sharp. For **any two distinct lead states**, there is a reciprocal degree-three example with just one single-channel probe and two single-channel leads having no solution. Its probe energy relative to a fixed Fermi sea grows asymptotically linearly from every initial state. In contrast, the [degree-two examples](../2026-12-20-equal/binary.md) show that existence can coexist with multiple equilibria.

## 2. Coordinates and cuts

Let $n_i$ be the channel count at reservoir $i$ and $P_{ij}$ the sum of squared moduli for transmission **from** $j$ **to** $i$. Both row and column sums are $n_i$ at $i$. Put
$$
 f_i(E)=\frac{1}{1+\exp((E-\mu_i)/T_i)},\qquad
 j_i(E)=\sum_j P_{ij}(f_i-f_j).
$$
Edges are nonzero off-diagonal $P_{ij}$, each positive almost everywhere. For every nonempty set of probes there are both incoming and outgoing edges, by connectivity and equality of the two total transmissions across the cut at each energy.

Choose a common reference energy $\tau$, specified below, write $x=E-\tau$, $b=\mathbf1_{x<0}$ and $c_0=\pi^2/3$. With constant positive density $a_i$ for each probe, its particle and centered energy inventories relative to this sea are
$$
 X_i=a_i(\mu_i-\tau),\quad
 Y_i=\frac{a_i}2 \left((\mu_i-\tau)^2+c_0 T_i^2\right),\qquad
 Z_i=Y_i-\frac{X_i^2}{2a_i}=\frac{a_i c_0}2 T_i^2 .
$$
These give smooth coordinates $(X_i,Y_i)$ in the open epigraph $Z_i>0$. In units absorbing the common flux constant the dynamics are
$$
      (\dot X_i,\dot Y_i)=-\int_{\mathbb R}(1,x)j_i\,dE .          \tag{1}
$$
The vector field is smooth by the local exponential tails of occupation differences and their derivatives. Its zeros are exactly the simultaneous balances. We also allow $T_i=0$ in moment estimates, replacing that occupation by its step. Integrals of polynomially weighted occupation differences extend continuously on bounded sets by dominated convergence.

For a nonempty subset $A$ of probes put $Y_A=\sum_{i\in A}Y_i$ and $H_i=x(f_i-b)\ge0$. Equal row and column sums imply
$$
 \dot Y_A=\sum_{i\in A,\,j\notin A}
        \int \big(P_{ij}H_j-P_{ji}H_i\big)\,dE.                    \tag{2}
$$
Indeed the terms internal to $A$ cancel after summation, and the common sea drops out. We prove the following property for all the devices in the positive statement.

**Cut estimate.** For each $R>0$ there are $B>R$ and $\delta>0$ such that if $Y_j\le R$ for all probes outside $A$ and $Y_i\ge B$ for all $i\in A$, then $\dot Y_A\le-\delta$. The constants may be chosen uniformly over all cuts and over lead states in any fixed compact subset of the positive-temperature domain.

### Edges with divergent first absolute moment

If some $P_{ji}\ge c/E^2$ on both tails with $i\in A,j\notin A$, the outward integral $\int P_{ji}H_i$ diverges as $Y_i\to\infty$. Indeed along any escaping sequence a subsequence of $f_i$ tends pointwise to a constant in $[0,1]$. Either $T_i\to\infty$ with $(\mu_i-\tau)/T_i$ converging in the extended line, or $T_i$ stays bounded and $\mu_i\to\pm\infty$. For a constant occupation at least one tail gives a divergent integral, so Fatou's lemma proves the assertion. The incoming integrals are bounded for the specified outside states. This proves the cut estimate in this case for any fixed $\tau$.

### The remaining cuts at degree at most two

Let $D$ be the monic polynomial of the lower half-plane determinant poles with multiplicity. All entries of $S$ have denominator dividing $D$. Indeed $S^{-1}=S(\bar z)^\dagger$ by rational reflection, so $S^{-1}$ is analytic below the real line and $S=(\det S)\operatorname{adj}(S^{-1})$ there. Thus each entry has numerator of degree at most $d$ over $D$, by boundedness at infinity.

For $d\le1$ every nonzero transmission satisfies the preceding tail bound. For $d=2$ take
$$
    w(E)=|D(E)|^{-2},\qquad
    \tau=\frac{\int E w(E)\,dE}{\int w(E)\,dE} .                   \tag{3}
$$
For other degrees one may take $\tau=0$ in the positive statement. In the remaining degree-two cut, every outgoing amplitude has constant numerator. The same holds on incoming edges since total transmissions agree and probabilities are nonnegative. Hence all probabilities in (2) have the same shape $w$, each times its own nonnegative coefficient. The sums of incoming and outgoing coefficients are equal and positive.

For any Fermi state $f$ define $K(f)=\int x w f\,dE$. It is strictly negative for every finite state, including the zero-temperature steps. This follows from strict negative covariance of the energy with a decreasing nonconstant function for the probability density proportional to $w$. Equivalently, integrate $(E-E')(f(E)-f(E'))$ against two copies of that density. For outside states $K$ is bounded away from zero by compactness. In contrast $K(f_i)\to0$ as $Y_i\to\infty$, since each subsequential constant limit has zero covariance and $|x|w$ is integrable. In (2) the common sea cancels, so the incoming sum is strictly negative with a uniform margin and the subtracted outgoing sum is arbitrarily small. This proves the remaining cut estimate.

## 3. Bounded inventories

Let $m$ be the number of probes. Choose positive continuous strictly increasing, unbounded, piecewise linear functions $b_j(r)$ of $r\ge0$, $1\le j\le m$, in order from $m$ down to 1. Start with $b_{m+1}=1$. At each integer $l\ge0$ choose $b_j(l)$ larger than $b_{j+1}(l+1)$ and sufficiently large to serve as the cut threshold $B$ with $R=b_{j+1}(l+1)$. We can also require successive chosen values to differ by at least one. Use linear interpolation. Consequently whenever $l\le r\le l+1$, a set $A$ of size $j$ with inside energies at least $b_j(r)$ and outside probe energies at most $b_{j+1}(r)$ has $\dot Y_A$ strictly negative with a margin depending only on $j,l$.

Put $B_j(r)=\sum_{k=1}^j b_k(r)$ and $B_0=0$. Use all the inequalities
$$
                        Y_A\le B_{|A|}(r).                       \tag{4}
$$
At equality for $A$ of size $j$, subtracting the constraint for $A$ with one index removed gives $Y_i\ge b_j(r)$ for every $i\in A$. Similarly adding one outside probe gives $Y_i\le b_{j+1}(r)$ for each outside probe. Thus (4) is forward invariant for each fixed $r$, since every active inequality has strictly inward derivative. Every initial state satisfies (4) for some $r$.

For temperature control, put $b_i^{\rm sea}=\mathbf1_{E<\mu_i}$. Direct differentiation gives
$$
 \dot Z_i=\sum_j\int (E-\mu_i)P_{ij}(f_j-b_i^{\rm sea})\,dE
                         - (n_i/a_i) Z_i.                         \tag{5}
$$
Every term in the sum is nonnegative. Thus $Z_i$ stays positive at finite times, and (4) yields global existence by continuation. Even without (4), finite-time blowup is impossible for any fixed finite device. Indeed (2) with $A$ all probes bounds the derivative of total $Y$ above by a fixed finite contribution from the leads alone.

Every trajectory eventually satisfies (4) with $r=0$. To see this let $r(t)$ be the smallest nonnegative parameter for which all the inequalities hold. This is a maximum of finitely many locally Lipschitz functions, namely the inverses $B_j^{-1}(Y_A)$ clipped to zero below $B_j(0)$. By invariance it is nonincreasing. Where $r(t)>0$, all active sums have strictly negative derivative with a common margin on the initial finite parameter range, since only finitely many integer segments are involved. The slopes of the $B_j$ are bounded above on that range. Therefore $r'(t)$ is bounded above by a strictly negative constant almost everywhere while $r(t)>0$, proving finite entry.

## 4. Lower temperature barriers and degree

Every probe can be reached by a directed path from some lead. Otherwise the set of unreachable probes has no incoming edge, contrary to the cut property. Order the probes by this distance and choose one immediate predecessor for each.

Inside (4) at $r=0$, choose small positive lower bounds $Z_i\ge z_i$ in this order. Once a predecessor has its lower bound, or is a lead, its contribution to the sum in (5) is bounded below by a strictly positive number. Indeed the predecessor has positive temperature, the edge is nonzero almost everywhere and the factor $(E-\mu_i)(f_j-b_i^{\rm sea})$ is strictly positive except at $\mu_i$. Compactness and continuity give the required uniform bound. Choose $z_i$ small enough that $\dot Z_i$ has a positive lower bound whenever $Z_i\le z_i$ and the predecessor bound holds. Starting at the leads and proceeding by distance shows that every trajectory satisfies all lower bounds after finite time and continues to do so.

The intersection $\mathcal K$ of (4) at $r=0$ with these last inequalities is compact and convex in the inventory coordinates. Indeed $Z_i$ is concave. We may require all $z_i$ so small that $\mathcal K$ has nonempty interior, by using $X_i=0$ and small positive $Y_i$ as a strict test point. The field in (1) points strictly inward on every active constraint of $\mathcal K$. Thus every zero lies in the interior, since every trajectory enters $\mathcal K$.

For a fixed interior point $z_0$ deform the field linearly to $z\mapsto z_0-z$. This last field also points strictly inward on every active constraint, by convexity of the defining inequalities, so the homotopy has no boundary zero. The Brouwer degree on the interior at zero equals $(-1)^{2m}=+1$, which proves existence. If all zeros are regular they are isolated and hence finite by compactness. Their local signs sum to one. Each linearly attracting state has sign $+1$, while sign $-1$ in even real dimension requires a strictly positive real eigenvalue. This proves the counting assertions.

## 5. A reciprocal counterexample of degree three

Take any two distinct Fermi leads. Choose an energy $\tau$ where their occupations differ and call the leads $-$ and $+$ in order of **increasing occupation at $\tau$**. Use port order $-,P,+$, with a single floating probe $P$. For a small fixed energy scale $h>0$ put $u=(E-\tau)/h$ and take
$$
 H=\begin{pmatrix}-1&1&0\\1&0&1\\0&1&1\end{pmatrix},
 \qquad S(E)=I-2i\big((u+i)I-H\big)^{-1}.
$$
This matrix is symmetric and rational inner. In the orthogonal eigenbasis of $H$ its entries on the diagonal are $(u-\lambda-i)/(u-\lambda+i)$ with $\lambda=0,\pm\sqrt3$. Thus the determinant degree is exactly three. Cofactors give
$$
 \begin{aligned}
 Q(u)&=|(u+i)((u+i)^2-3)|^2,\\
 p_-(u)=P_{P,-}(E)&=\frac{4((u-1)^2+1)}{Q(u)},\\
 p_+(u)=P_{P,+}(E)&=\frac{4((u+1)^2+1)}{Q(u)} .
 \end{aligned}
$$
In particular $p=p_-+p_+$ is even and $|u|p$ is integrable. The injected energy moment
$$
 A_h=h^2\int u\big(p_-(u) f_-(\tau+hu)+p_+(u) f_+(\tau+hu)\big)\,du
$$
is positive for all sufficiently small $h>0$. Indeed dominated convergence gives
$$
        \lim_{h\downarrow0} A_h/h^2
           =(f_+(\tau)-f_-(\tau))\int \frac{8u^2}{Q(u)}\,du>0 .
$$
Every positive-temperature probe gives $\int u p(u) f_P(\tau+hu)\,du<0$ by monotonicity and evenness. Hence its centered energy never balances. Equation (1) gives $\dot Y_P>A_h$. Solutions exist globally by (5) and the total energy bound above. As $Y_P\to\infty$, the probe integral tends to zero by the same subsequential constant-limit argument as in Section 2. Thus
$$
                       Y_P(t)/t\longrightarrow A_h>0.
$$
The weighted incoming occupations in this example force a positive first moment about the center of the sampling density. This is incompatible with any decreasing Fermi occupation, in agreement with the population-inversion criterion of Shastry and Stafford, [Theorem 3](https://arxiv.org/abs/1603.00096). The degree threshold here uses the rational inner realization and the compactness argument for coupled probes.

### An explicit width and growth rate

Write $\Delta=f_+(\tau)-f_-(\tau)>0$ and let $T_{\min}$ be the smaller lead temperature. The residue theorem gives
$$
     \int u^2/Q(u)\,du=\pi/14,\qquad
     \int u^4/Q(u)\,du=3\pi/7 .
$$
For example, with $Q(u)=(u^2+1)(u^4-4u^2+16)$, sum $2\pi i z^k/Q'(z)$ at $z=i,i\pm\sqrt3$ for $k=2,4$. Thus $\int u^2p(u)\,du=32\pi/7$. Applying $|f'_\pm|\le1/(4T_{\min})$ gives
$$
             A_h\ge\frac{4\pi h^2}7
                              \left(\Delta-\frac{2h}{T_{\min}}\right).
$$
For example, use leads $(\mu_-,T_-)=(0,2)$ and $(\mu_+,T_+)=(16,1)$, $\tau=8$ and $h=1/4$. Then $\Delta>0.98$ and $A_h>0.053$.

### The temperature diverges

Write $B=h\int p(u)\,du$, and let $m_0\in(0,1)$ be the incoming particle moment
$$
 h\int \big(p_-(u) f_-(\tau+hu)+p_+(u) f_+(\tau+hu)\big)\,du
$$
divided by $B$. Put
$$
 v=\frac{X_P}{\sqrt{2a_P Y_P}},\qquad
 g(v)=\left(1+\exp\left(-\frac{\sqrt{c_0}\, v}{\sqrt{1-v^2}}\right)\right)^{-1}.
$$
Then $g$ is strictly increasing, extends continuously to $[-1,1]$ with endpoint values 0 and 1, and $g(v)=f_P(\tau)$. As $Y_P\to\infty$, the probe's outgoing particle moment is $B g(v)+o(1)$. This follows by subsequences as before, since the pointwise limiting constant agrees with the limit of $f_P(\tau)$. Hence
$$
   \sqrt{2a_P Y_P}\,\dot v
      =\dot X_P-\frac{X_P}{2Y_P}\dot Y_P
      =B(m_0-g(v))+o(1).
$$
Since $\int^\infty dt/\sqrt{Y_P(t)}=\infty$, the strict inward signs outside any neighborhood of $v_*=g^{-1}(m_0)$ imply $v\to v_*$. Consequently
$$
      \frac{T_P(t)}{\sqrt t}\longrightarrow
         \sqrt{\frac{2A_h(1-v_*^2)}{a_P c_0}}>0 .
$$

This is an AI-assisted mathematical derivation for independent review.
