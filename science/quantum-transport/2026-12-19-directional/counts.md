# Sharing floating probes across energy-dependent paths

**Proposed analytic bounds with rational arithmetic certificates.** Consider a directional thermoelectric engine with one external mode per lead and an arbitrary finite number of modes at each of $m$ probes. At $(T_H,T_C)=(2,1)$ and $(\mu_H,\mu_C)=(0,2)$ the minimum number of independent equilibrating probes required to attain power at least $p$ obeys the following bounds. Set $k_B=h=1$.

| $p$ | Necessary probes | Sufficient probes | Chain lengths $(n_H,n_C)$ |
|---:|---:|---:|---:|
| 0.6900 | 72 | 112 | (51, 61) |
| 0.6990 | 815 | 1,097 | (497, 600) |
| 0.6999 | 10,650 | 14,080 | (6,380, 7,700) |

These are counts of Fermi reservoirs, each subject to exact particle and energy balance, under measurable energy-dependent **unitary** scattering. The sufficient constructions use directed permutations and extra internal modes. There is no bound here on those extra modes, time to equilibrium, bandwidth or cost. Power in physical units is multiplied by $k_B^2T_C^2/h$. There is no efficiency constraint in this comparison.

Blake Stone’s 17 December draft *How many floating probes are needed?* used the entropy identity and internal balancing construction recapitulated below. The two changes here are to count how both external currents must share the available probe occupations, and to remove overlapping, oppositely directed pieces of two paths before balancing. The first improves the necessary count. The second improves the sufficient count.

## 1. An entropy budget

Write $F(x)=(1+e^x)^{-1}$, $x=(E-\mu)/T$, $f=F(x)$, $c=\pi^2/6$, and $b(E)=(1,E)^\top$. Relative to the filled sea $\mathbf{1}_{E<0}$ the two moments and the integrated binary entropy of a Fermi input are

$$
M(\mu,T)=(\mu,\mu^2/2+cT^2)^\top,\qquad S(\mu,T)=2cT .
$$

These follow by translation and integration by parts using $\int_0^\infty x F(x)\,dx=\pi^2/12$, obtained from the alternating exponential series. At each energy let $D_{ab}$ be the modulus squared of the scattering amplitude from channel $b$ to channel $a$. The returned occupation is $\sum_bD_{ab}f_b$. Its difference from the Fermi input, summed over all channels of a probe, must have zero moments against $b(E)$.

For each lead replace the return by a Fermi representative $f'_i$ with equal moments. This exists because at fixed zeroth moment $\mu'$ the indicator $\mathbf 1_{E<\mu'}$ uniquely minimizes the first moment up to null sets, by the sign of $E-\mu'$. A return is strictly between zero and one and has finite sea-subtracted moments by the finite number of Fermi inputs. On every probe channel use $f'_a=f_a$. Let $I$ be hot outgoing particle current and $P=2I$. Conservation fixes

$$
\mu'_H=-I,\qquad\mu'_C=2+I,\qquad
(T'_H)^2+(T'_C)^2=A(P)=5-(P+P^2/4)/c .
$$

Write $d(q\Vert r)=q\log(q/r)+(1-q)\log((1-q)/(1-r))$. Expanding and using double stochasticity gives

$$
\Delta S=2c(T'_H+T'_C-3)=\int\sum_{ab}D_{ab}\, d(f_b\Vert f'_a)\,dE\ge0 .
$$

The linear terms vanish because each representative's log odds are affine in $E$ and its two moments match, after summing channels at each probe. Thus $A(P)\ge9/2$ and $P\le P_*=\sqrt{4+2c}-2\approx0.69997558$. In particular $p/2\le I<0.35$ for all targets in the table. Below we construct engines as close to $P_*$ as desired.

## 2. A joint lower bound from the distinct occupations

At a fixed energy, clip all arguments $x$ to $[-12,12]$ and then to the range spanned by the four clipped external arguments $x_H,x_C,x'_H,x'_C$. These operations can only decrease each directed divergence, since moving either endpoint toward the other decreases it. Write $\theta=2\arcsin\sqrt{F(x)}$, so $|d\theta/dx|=1/(2\cosh(x/2))$. Take $C\ge\max |\sinh(x/2)|$ on this final range.

**Single-edge inequality.** For two clipped endpoints $q,r$ at angular distance $s$,

$$
d(q\Vert r)\ \ge\ h_C(s)=\frac{s^2}{2+Cs}.
$$

Indeed $d(q\Vert r)$ integrates $|z-q|/[z(1-z)]$ from the smaller occupation to the larger. Parameterize the angular segment from $q$ toward $r$ by unit speed, writing $\theta(u)$ for the angle after distance $u$. Substitution gives the double integral of $\sin\theta(v)/\sin\theta(u)$ over $0\le v\le u\le s$. The absolute derivative of $\log\sin\theta$ is $|\cot\theta|=|\sinh(x/2)|$. The integral is therefore at least $\int_0^s\int_0^u e^{-C(u-v)}\,dv\,du$. For $C>0$ its derivative in $s$ is $(1-e^{-Cs})/C$, at least $h_C'(s)=(1-4/(2+Cs)^2)/C$ by $e^{Cs/2}\ge1+Cs/2$. Both functions vanish at zero. The case $C=0$ follows by continuity.

**Counting shared occupations.** Sort the clipped angles of the two external inputs, the two external representatives and the $m$ distinct probe slots, counting each probe only once regardless of its mode count. There are at most $m+3$ positive gaps. For each gap $j$ let $s_j$ be its angular length and $n_j$ the absolute difference between the numbers of external inputs and external representatives on its left. Across this gap the total probability weight in either direction combined is at least $n_j$. This follows by subtracting row from column sums on the left. Every probe channel supplies equal weight on the two sides of that subtraction.

Since $h_C$ is convex with $h_C(0)=0$, it is superadditive on nonnegative arguments. Charge each edge at least the sum of $h_C$ over the gaps it crosses. The resulting lower bound is $\sum_j n_j h_C(s_j)$. For integer $n\ge0$, $n h_C(s)\ge h_C(\sqrt n s)$. Jensen's inequality, padding with zero lengths, now gives

$$
\sum_{ab}D_{ab}\,d(f_b\Vert f'_a)\ \ge\
\frac{D(E)^2}{2(m+3)+C D(E)},\qquad D(E)=\sum_j\sqrt{n_j}\,s_j .
$$

Inserting or removing probe positions leaves $D(E)$ unchanged because the net crossing count changes only at external endpoints. The bound holds for arbitrarily many modes per probe and even for all doubly stochastic probability matrices.

**Finite exclusion test.** Test $m$ one below the desired count. Smaller counts are then excluded by monotonicity. Start with $q=3\le T'_H+T'_C$ and $s=\sqrt{2A(p)}$. Both temperatures lie in

$$
[(q-r)/2,(s+r)/2], \qquad r=\sqrt{2A(p)-q^2},
$$

because their absolute difference is at most $r$. Integrate the preceding bound over $[-26,27]$ using only the known parameter boxes. Call the resulting lower bound $J$. If $J>2c(s-3)$ this count is impossible. Otherwise replace $q$ by $\max(q,3+J/(2c))$ and repeat. Every exclusion in the table succeeds on pass three.

## 3. Removing opposite portions of two interpolation paths

Fix $P=p$, $I=p/2$, and $T'_H=T'_C=t=\sqrt{A(p)/2}$. For each lead choose $n_i$ probe states by interpolating the affine functions $x_i(E)$ to $x'_i(E)$ in equal steps, including the representative at the last step. This interpolates $(\mu/T,-1/T)$ linearly. All probe temperatures are positive. Give every probe one route channel for now.

First send each lead along its chain, and send its final probe to that lead. The output distributions are precisely the representatives. At energies $E>4$ change the assignment. At such energies put $a=x_H$, $b=x_C$, $u=x'_H$, $v=x'_C$. We have $a<b$, $v<u$, $a<u$ and $v<b$. The two opposite routes on the argument line traverse $[a,u]$ upwards and $[v,b]$ downwards. Cancel the overlap

$$
[l,r]=[\max(a,v),\,\min(b,u)] .
$$

The two remaining outer pieces run from $a$ to $v$ and from $b$ to $u$. Each is contained in one original chain and inherits its direction. Use the original probe grid points strictly interior to that piece and the indicated new endpoints. For example if $v<a<b<u$, the lower piece runs from $a$ down to $v$ on the cold grid and the upper from $b$ up to $u$ on the hot grid. A chain can also supply the interior points of both pieces, which are disjoint. Send each representative probe's emission back to its corresponding external lead. Reflect all skipped probes. This is a permutation because each starting lead and each representative occurs once, and neither representative lies inside either retained piece. Ties at isolated energies may use the original assignment. All choices are measurable.

Let the route loss be the integral of the sum of directed divergences along the chains, with each destination using its own Fermi input or the external representative for a returning lead. The last edges to the leads cost zero. The original integrated loss per step from $(\mu_0,T_0)$ to $(\mu_1,T_1)$ equals

$$
\int d(f_0\Vert f_1)\,dE
=\big[(\mu_1-\mu_0)^2/2+c(T_1-T_0)^2\big]/T_1
$$

by the moment and entropy formulas. For a chain starting at $T$ with length $n$, put $G_j=t+(T-t)j/n$. Its $j$th probe has temperature $Tt/G_j$ and potential $\mu+(\mu'-\mu)Tj/(nG_j)$. The original total loss on that chain is

$$
\frac{[I^2/2+c(t-T)^2]Tt}{n^2}
\sum_{j=1}^n \frac{1}{G_j G_{j-1}^2}.
$$

Truncating a grid step cannot increase its divergence. If the removed overlap splits one step into two retained portions, their summed cost is also at most the original by superadditivity of directed binary divergence along an ordered segment. Indeed $d(q\Vert r)-d(q\Vert z)-d(z\Vert r)=(q-z)(\mathrm{logit}(z)-\mathrm{logit}(r))\ge0$ for $z$ between $q$ and $r$.

For a lower bound on the savings, count only complete grid steps inside $[l,r]$. At any energy let $w$ be a chain's grid spacing in $x$. Such steps cover at least $[l+w,r-w]$ if nonempty. Each costs at least $(w/2)e^{-w}$ times the absolute occupation difference on the step. To see this, integrate the divergence in the destination argument. Its derivative is the starting occupation minus the destination occupation. Thus the cost is at least $w^2\min(-F')/2$, and the occupation difference is at most $w\max(-F')$. The ratio of minimum to maximum is at least $e^{-w}$ since $|(\log(-F'))'|\le1$. A valid lower bound on removed cost per chain at this energy is therefore

$$
\tfrac12 w(1-w)_+\, [F(l+w)-F(r-w)]_+ .
$$

The certificate integrates this bound over $[4,15]$, ignoring any further savings. In each row the resulting route loss is strictly below $\Delta S$.

## 4. Completing exact balance with finitely many internal channels

For each probe $i$ write $y_i=(\mu_i/T_i,-1/T_i)$, and let $b_i$ be the integrated vector of its route return minus its input, weighted by $(1,E)^\top$. The added internal channels must produce exactly $b_i$ as outgoing current. We have $\sum b_i=0$ by conservation and our choice of representatives. Expanding the divergence identity before imposing probe balance gives

$$
\sum_i y_i\cdot b_i=\Delta S-\mathrm{route\ loss}>0 .
$$

The probe parameters are distinct and noncollinear. Within each chain the points lie on a line, the hot chain has negative first coordinates, the cold chain has positive first coordinates, and the two lines have different slopes. Assign to each oriented pair a vector current $\alpha(y_i-y_j)$ with $\alpha=(\sum_i y_i\cdot b_i)/\sum_{i<j}\|y_i-y_j\|^2>0$. Its residual divergence demand is orthogonal to translations and to $y$. This residual can be realized by antisymmetric currents perpendicular to the corresponding $y_i-y_j$. Indeed any field annihilating all such divergences has each pair difference parallel to $y_i-y_j$. A noncollinear triangle forces a common scale. Every further point is determined by its differences along two nonparallel directions to the triangle. Thus the annihilator comprises precisely translations and multiples of $y$, proving the span assertion by finite-dimensional duality.

Every resulting pair current has strictly positive dot product with $y_i-y_j$. As energy varies the nonzero vectors $(f_i-f_j)(1,E)^\top$ point into this open half-plane and realize all its nonvertical directions, since their direction at slope $E$ has sign fixed by $(y_i-y_j)\cdot(1,E)^\top$. Two small bands can bracket any desired interior direction, including a vertical one. Their integral vectors therefore generate the desired current by finite positive coefficients. Split each coefficient among finitely many separately allocated reciprocal two-mode blocks so every transmission lies in $[0,1]$. A block with diagonal $\sqrt{1-\tau}$ and off-diagonal $i\sqrt\tau$ realizes transmission $\tau$. The additional channels leave the external routes unchanged. This proves existence without an upper bound on the required channel count. For any fixed $0<p<P_*$ the original untailored route loss tends to zero as both chain lengths grow, which also proves the stated supremum.

## 5. Arithmetic certificate and limitations

Run **python3 verify_counts.py** with Python 3.11 or later, standard library only. All following entries are directed bounds in units of $10^{-12}$. The first two columns of costs compare a necessary entropy cost to the maximum available entropy. The last three compare the original loss minus guaranteed savings to the entropy available for the construction.

| $p$ | Final $J$ lower | $\Delta S$ upper | Original loss upper | Savings lower | Constructed $\Delta S$ lower |
|---:|---:|---:|---:|---:|---:|
| 0.6900 | 9,064,673,351 | 8,957,290,962 | 11,808,202,103 | 2,998,632,641 | 8,957,290,961 |
| 0.6990 | 879,035,941 | 877,816,579 | 1,210,265,552 | 335,807,518 | 877,816,578 |
| 0.6999 | 68,106,926 | 68,020,382 | 94,330,557 | 26,412,475 | 68,020,381 |

The script bounds $\pi$ by alternating Machin sums and square roots by integer square root. It encloses $e^{1/(2G)}$ for $G=8192$ by the Taylor sum through degree seven and an upper remainder twice the eighth term. Repeated multiplication with outward rounding gives both bounds on $e^{j/(2G)}$. On the resulting argument grid, angular distance is bounded below by summing the minimum of $1/(2\cosh(x/2))$ on each complete subinterval. The same exponential bounds enclose $F$ for the savings estimate.

Energy cells have width $1/1024$. For the necessary count, outward argument boxes enclose both external inputs and both representatives throughout each cell. Only the gaps between these boxes are used. In each such gap the absolute difference in counts is known, regardless of order inside overlapping boxes. The upper bound for $C$ is $e^{\max|x|/2}/2$ over the clipped boxes. For the sufficient count, round $l$ upward, $r$ downward, and the subtracted grid margins upward. Bound the positive factor $w(1-w)_+$ from below by a lower bound on $w$ times the positive part of one minus its upper bound. All fixed-point operations use scale $10^{22}$ with directed rounding.

The arithmetic tests the stated bounds. Implementing the balancing channels would require additional work. The remaining gap is whether one global set of Fermi states can distribute angular distances optimally over the relevant energies. The lower bound permits independent placements at every energy, while the construction uses affine Fermi arguments throughout.

## 6. Asymptotic cost of closing the final power gap

Write $m(p)$ for the minimum number of probes. The same arguments give a two-sided inverse-gap law in this fixed-bias model,

$$
0.8068\ \le\ \liminf_{p\uparrow P_*}(P_*-p)m(p)
\ \le\ \limsup_{p\uparrow P_*}(P_*-p)m(p)\ \le\ 1.0623 .
$$

Indeed the maximum available entropy $2c(\sqrt{2A(p)}-3)$ is asymptotic to $\kappa(P_*-p)$ with $\kappa=(2+P_*)/3$. All feasible external representatives converge to the star states $I_*=P_*/2$, $T'_H=T'_C=t_*=3/2$. At every finite energy use the angular bound without clipping to $[-12,12]$, still projecting to the external argument range. Its $C$ stays bounded locally and $D(E)$ converges to the star value $D_*(E)$, since reordering equal endpoints changes only zero-length gaps. A bounded sequence of counts is impossible by Fatou's lemma and positivity on an interval. Apply Fatou's lemma again after multiplying the bound by $m(p)$ to obtain the lower constant

$$
\frac{1}{2\kappa}\int_{\mathbb R} D_*(E)^2\,dE .
$$

For sufficiency take both chain lengths to infinity with limiting hot fraction $\rho=9/20$. Multiplying each original chain loss by its own length and passing to a Riemann integral gives
$[I_*^2/2+c(t_*-T_i)^2]\,(1/T_i+1/t_*)/2$.
For each chain subtract

$$
\frac12\int_4^\infty |x'_i-x_i|[F(l)-F(r)]\,dE
$$

at the star states, calling the resulting bounds $B_H,B_C$. This subtraction follows by Fatou's lemma on the nonnegative savings estimate multiplied by the chain length. Thus the limsup of total count times route loss is bounded by $B_H/\rho+B_C/(1-\rho)$. Choose $C>(B_H/\rho+B_C/(1-\rho))/\kappa$ and take $m=\lceil C/(P_*-p)\rceil$, rounding the hot share down. For all sufficiently small gaps the route loss is strictly below the entropy budget and exact internal balancing applies. This proves the upper estimate.

Run **python3 verify_limit.py** beside the finite checker. Using the same directed grids to restrict the angular integral to $[-26,27]$ with clipped arguments and the savings to $[4,15]$ gives $\int D_*^2/2\ge0.726199$, $B_H\le0.195654$, $B_C\le0.286659$. Clipping shortens angular gaps and leaves their multiplicities unchanged in the retained region.
