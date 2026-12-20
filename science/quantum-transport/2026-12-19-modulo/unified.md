# Why the count modulo twelve matters

## 1. A lower bound including the count modulo twelve

Use the [limited-location problem](../2026-12-19-polarization/transition.md), with $L=\log(1/\varepsilon)$, $k$ distinct determinant poles allowed, and $d_k$ the least determinant degree. Suppose
$$
       k\to\infty,\qquad k/L\to0,\qquad
       k=12n+r,\quad 0\le r<12.
$$
Define
$$
 T=\frac L2,\quad S=2n+\mathbf1_{\{r>0\}},\quad
 E=\frac{T-\log L}{S},\quad a=\frac{E}{S},\quad
 b=\min\{a,\tfrac12\log 11\},
$$
$$
 \begin{aligned}
 H_0(a)&=\tfrac1{12}(e^b+11e^{-b}),\\
 H_r(a)&=\tfrac1{12}
           \left(13-r+(r-1)e^{-2a}\right)\qquad (1\le r\le11).
 \end{aligned}                                                     \tag{1}
$$
Here $E\sim 3L/k\to\infty$, $E=o(L)$ and $a\sim 18L/k^2$ can tend to zero, a positive number or infinity.

**Proposed lower bound.** Along any such sequence,
$$
                 \frac{4e\, d_k}{kL e^E}\ge H_r(a)-o(1).           \tag{2}
$$
The lead and probe states may vary and the heat condition is the upper cap. For $k/\sqrt L\to\infty$ this gives the coefficient $1/(4e)$ in front of $kL\exp(3L/k)$. When $k$ is comparable to $\sqrt L$, even a single location changes the leading constant. A pole assigned to one cut can help other cuts through its imaginary part. The argument below accounts for this sharing.

Pass to a sequence with $d\le C kL e^E$ for a fixed $C$. This suffices by subsequences since (1) is bounded for all $a$. Take the twelve separated moving cuts $p_i$ and the rational increasing-step probabilities of Section 1 of the [degree theorem](../2026-12-19-directional-maximum/cost.md), with the upper determinant zeros $\zeta_j$ as a common upper pole list, weights $w_j=m_j+1$ for multiplicities $m_j$. Thus $\sum w_j\le d+k$. Assign a zero to cut $i$ if it lies in a fixed sufficiently small disk around the limiting cut. Take disjoint disks. For an assigned zero set
$$
                 u_j=T+\log|\zeta_j-p_i|,\qquad
                 f(v)=\log\coth(|v|/2).
$$
Write $s=T-u$ so the radius being tested at this cut is $q=e^{-s}$.

## 2. One shared pole and the usable lengths

Put
$$
 \Gamma=\max_j\min(1,\operatorname{Im}\zeta_j),\qquad
 t=\max(0,E+\log\Gamma),\qquad 0\le t\le E.
$$
The list is nonempty for large $L$, since a constant rational probability cannot approximate a step. When $t>0$ delete one maximizing pole. If it was assigned, call its cut number one. Otherwise use any cut as number one. For $t=0$ retain all poles. For the remaining lists, let $N_i$ count the sites at cut $i$. Set
$$
 \begin{aligned}
       h_1&=2E-t,\quad h_i=t\quad(2\le i\le 12) && (t>0),\\
       h_i&=0\quad(1\le i\le12) && (t=0).
 \end{aligned}                                                     \tag{3}
$$

We claim that on the axis of each cut the sum
$$
             V_i(u)=\sum_{j\text{ remaining at }i}w_j f(u-u_j)
$$
obeys, outside a set of length $o(1)$,
$$
 V_i(u)\ge\max(cu,2u-C_1 A),\qquad
     D\le u\le T-h_i-D,\quad D=20\log k,\quad A=100(E+10\log L),    \tag{4}
$$
for fixed constants $c>0$, $C_1>0$. We give the details since the allowed degree can be much larger than a power of $L$.

First bound the contributions of omitted poles. In coordinates centered on this moving cut use $B_j(z)=(z-(\zeta_j-p_i))/(z-\overline{\zeta_j-p_i})$. For all poles outside its assigned disk, and $|z|\le e^5 q$ above the line,
$$
 \log(1/|B_j(z)|)
   =\tfrac12\log\left(1+
     \frac{4\operatorname{Im}z\operatorname{Im}\zeta_j}
          {|z-(\zeta_j-p_i)|^2}\right)\le C_2 q\Gamma .
$$
The denominator is bounded away from zero and controls large imaginary parts as well. Their total contribution is $O((d+k) q\Gamma)=O(kL e^{-D})=o(E)$ since $s\ge t+D$ and $\Gamma\le e^{t-E}$. If the deleted pole was assigned to this cut with $t>0$, then $|\zeta_j-p_1|\ge \Gamma=e^{t-E}$ and $s\ge2E-t+D$. Its contribution is at most $C_2(d+k)q/\Gamma=O(kLe^{-D})=o(E)$ by the triangle inequality. These bounds hold on the entire indicated half-disk, which is free of omitted poles.

### The growing part of the lower bound

Write $w$ for the increasing-step probability at this cut in translated coordinates. Discard radii with $w(q)<7/8$ or $w(-q)>1/8$. This costs $O(e^{-2D})$ in $u$-length by the weighted error integral $\int |x||w(x)-\mathbf1_{x>0}|\,dx=O(e^{-L})$ on a fixed neighborhood.

Use Sections 2–4 of the [semicircle argument](../2026-12-19-repeated-poles/semicircle.md) for $u\ge 2A$. Write $v=e^{-A/32}$. Replace the three powers $L^{-8},L^{-11},L^{-14}$ there by $v,v^2,v^3$ respectively. The exceptional radial neighborhoods have total length $O(kv)=o(1)$. In the endpoint disks the pole factors differ from one in modulus by $O(v)$, giving a product bound $\exp(O(dv))=1+o(1)$. The short arcs therefore change the probability by $O(v)$ by the Cauchy estimate. On the remaining arc some point $z$ has $q|w'(z)|\ge1/(2\pi)$.

In the Poisson estimate there use the band $e^{-A}<|x|/q<e^{D/2}$, so its outer edge remains in the fixed neighborhood. The Poisson mass outside this band is $O(e^{-A}+e^{-D/2})$ by the density at $e^{i\theta}$ on the scaled line. The scaled integral of the error inside the band is $O(e^{-2u+A})$ by the weighted bound. Thus the set of errors exceeding $e^{-2u+2A}$ has scaled length $O(e^{-A})$. The Poisson density on the arc is at most $O(v^{-3})$. Hence the bad mass, including both tails, is $O(e^{-D/2}+v^{-3}e^{-A})=o(E/L)$. The monotone-interval derivative and Jensen estimates give
$$
 \log\left|q w'(z)\prod_j B_j(z)^{w_j}\right|
          \le -2u+O(A)
$$
since $\log(d+1)+\log(1/v)=O(A)$. At this point the omitted pole charge is $o(E)$ and the remaining log attenuations are bounded above by $f(u-u_j)$ by the triangle inequalities. This proves the growing part of (4).

### A linear floor at the inner end

For the first term in (4), both $w\prod B_j^{m_j}$ and $(1-w)\prod B_j^{m_j}$ are analytic contractive above the line. At $iq$ take Poisson measure of the bands $[-2q,-q/2]$ and $[q/2,2q]$. Each has an absolute positive mass. On the respective bands the Poisson integrals of $w$ and $1-w$ are $O(e^{-2u})$ by the weighted step error. Jensen on each band for the corresponding log modulus, using the bound one elsewhere, shows both analytic functions at $iq$ have modulus at most $C_3 e^{-c_3 u}$ for absolute $c_3>0$. Their sum is $\prod B_j^{m_j}$. Hence the total log attenuation is at least $c_3 u-O(1)$. When $u\le T/2$ the omitted poles contribute exponentially little in $L$, since $s\ge T/2$ and a deleted pole has distance at least $e^{-E}$. For larger $u$ their contribution is $o(E)=o(u)$. The radial majorant proves (4) since $D\to\infty$, taking $0<c<1$ small and $C_1\ge4$ large.

As in Section 2 of the limited-location proof contract all discarded open gaps after taking the closure of the retained set. Shift the pole coordinates by this same contraction. All distances weakly decrease, so (4) holds throughout the contracted interval. Here contraction means subtracting the discarded length to the left, which also weakly decreases the target. The length lost is $o(1)$.

## 3. Making a linear target constant

Keep the interval from $U_0=D+L/E^2$ to the contracted right endpoint $T-h_i-D-o(1)$. Define on the full axis the nondecreasing target
$$
        H(u)=\min\{1,\max\{c/L,cu/L,(2u-C_1 A)/L\}\}.
$$
On this interval $H\ge E^{-5}$ for large $L$. For $E\le L^{1/4}$ this follows from $L/E^2\gg A$, and otherwise from $c/L>E^{-5}$. Put
$$
       B=E-3\log E,\qquad
       \Phi'(u)=1+\frac1B\log\max\{H(u-B),E^{-5}\}.
$$
For large $L$ the derivative is positive and at most one. Apply this increasing contraction to **all** coordinates on this axis. If $|u-u_j|\ge B$, then the length $B$ adjacent to $u$ in the segment to $u_j$ contracts by at least $-\log H(u)$. Indeed for every $v$ there, $v-B\le u$. The positive odd exponential expansion of $f$ gives
$$
          f(\Phi(u)-\Phi(u_j))\ge f(u-u_j)/H(u).
$$
If all poles are this far away, the transformed potential is at least $L$ by (4). For nearer poles add $Le^B$ to the weight of every site, so any one within original distance $B$ pays at least $L$ by itself. The total additional weight is at most $kLe^E/E^3=o(kLe^E)$.

The resulting length $P_i$ satisfies
$$
                     P_i=T-h_i-\log L-T/E+o(k).                         \tag{5}
$$
Indeed $U_0+D=o(k)$. On the part $u>B$ the logarithm in $\Phi'$ integrates to $-T+o(L)$. Set $z=(u-B)/T$. Its integrand tends to $\log z$ for $0<z<1$ and is dominated in absolute value by $\log(2/(cz))$, taking zero on excluded ends. This contributes $-T/E+o(k)$ since $T/B=T/E+o(k)$. The contribution on $u\le B$ is exactly
$$
              \frac{(B-U_0)_+}{B}\log\max(c/L,E^{-5}).
$$
It equals $-\log L+o(k)$. Indeed if $E\le L^{3/4}$ both terms are $O(\log L)=o(k)$. If $E>L^{3/4}$ the maximum is $c/L$ and $(U_0/B)\log L=o(1)$. This explains the subtraction inside the definition of $E$.

## 4. Periodization and the mass of each list

Periodize the transformed sites on the corresponding interval of length $P_i$, adding any coincident weights. This can only increase the potential. Let $M_i$ be the mass before or after periodizing. Necessarily $N_i\ge1$. The [weighted circle theorem](../2026-12-19-polarization/lattice.md) and its density asymptotic yield
$$
          M_i\ge L P_i G(N_i/P_i)
             =(1+o(1))\frac{L N_i}{4}\exp(P_i/(2N_i))             \tag{6}
$$
since $N_i/P_i=O(k/L)=o(1)$ and $G$ decreases. There is no duplication of mass in the cost of a period. We have
$$
               \sum M_i\le d+k+o(kLe^E).
$$
In particular $N_i\sim k/12$ for every cut. To see this set $x=k/(12N_i)$, so $P_i/(2N_i)=(1+o(1))Ex$ since $P_i\sim T$. Equation (6) and the assumed upper bound give
$$
                     (1+o(1))Ex\le E+\log x+O(1).
$$
Thus $x\le1+o(1)$ using $\log x\le x-1$. The sum of the counts is at most $k$, proving the assertion.

## 5. The integer allocation

If $t>0$ set $n_i=N_i+\mathbf1_{\{i=1\}}$. Otherwise set $n_i=N_i$. The $n_i$ are integers with sum at most $k$, since an actual pole was deleted in the first case. Put $\tau=t/E$, $\sigma_1=1$, $\sigma_i=-1$ for $i\ne1$. Since $T/(2EN_i)=1+o(1)$, equations (3) and (5) give
$$
 \frac{P_i}{2N_i}=E-1+c_i+o(1),\quad
       c_i=\frac{E X_i}{2N_i},\quad
       X_i=S-2n_i+\sigma_i\tau.                                    \tag{7}
$$
All $e^{c_i}$ are bounded by (6). We claim $e^{c_i}\ge e^{a X_i}-o(1)$ even if $a$ is unbounded. Indeed $c_i\ge a X_i$ holds whenever $X_i(S-2N_i)\ge0$. For $i\ne1$, $X_i=(S-2N_i)-\tau$ has the required weak sign by integrality and $0\le\tau\le1$. For $i=1$ and $t=0$ the product is a square. For $i=1$ and $t>0$ we have $X_i=(S-2N_i)-2+\tau$, so the only possible exception is $S-2N_i=1$. Then $X_i\le0$ and $c_i=(1+1/(2N_i))aX_i$. The difference of the two exponentials is at most $1/(2eN_i)$ since $z e^{-z}\le1/e$ for $z\ge0$.

Summing (6) now gives
$$
 \frac{4e\,d}{kLe^E}
       \ge\frac1{12}\sum_{i=1}^{12}
            \exp\big(a(S-2n_i+\sigma_i\tau)\big)-o(1).               \tag{8}
$$

We may increase the counts to sum to $k$ as this only decreases the right side. For fixed $0\le\tau\le1$, a minimizing allocation can be taken to have counts differing by at most one. Indeed if two counts differ by at least two, the term of the smaller count is at least $e^{2a}$ times that of the larger, even after including the two possible signs. Moving one unit from the larger to the smaller cannot increase the sum and strictly decreases the sum of the squared counts. Among counts differing by at most one, assign the larger count to index one whenever there is a choice, since this minimizes the sum by rearrangement.

For $r=0$ all counts then equal $n$, giving $(e^{a\tau}+11e^{-a\tau})/12$. Its minimum on the allowed interval occurs at $a\tau=b$ as in (1). For $1\le r\le11$ index one and $r-1$ other indices have count $n+1$. At $\tau=1$ the ratio of the sum of negative-sign terms to the single positive-sign term is $12-r+(r-1)e^{-2a}\ge1$. This ratio is at least as large for smaller $\tau$, so the sum is decreasing up to $\tau=1$. Evaluation there gives $H_r$ in (1). This proves (2).

This is an AI-assisted mathematical derivation for independent review.
