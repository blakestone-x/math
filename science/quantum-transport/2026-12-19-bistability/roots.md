# Bistability of two floating Fermi probes with fixed reciprocal routing

Two fixed reservoirs and two floating probes suffice for multiple locally attracting steady states. Every terminal has **one mode**. The routing consists solely of deterministic swaps on disjoint finite energy intervals and reflection elsewhere. No probabilities, routing choices or lead parameters depend on the probe states.

**Theorem.** Each of the three devices below has at least three distinct positive-temperature solutions of both probe particle and energy balances. Two are locally asymptotically stable and a third has one unstable direction, under both dynamics specified below. Each solution is regular. In the mixed device, every displayed probe temperature and chemical potential is strictly between the corresponding lead values. One direct band makes both stable states heat engines with powers differing by a factor greater than four. A different fixed band makes the two stable powers have opposite signs.

The result extends to $2k$ or $2k+1$ probes with at least $3^k$ regular solutions and $2^k$ sinks, including with a connected internal graph. One active probe alone has at most one solution.

## 1. Model and meaning of stability

Use units $k_B=h_{\rm Planck}=1$. The four terminals are $A,B,H,C$. Write
$$
 F(x)=1/(1+e^x),\qquad f_i(E)=F(a_i+b_i E),\qquad
 b_i=1/T_i>0,\quad a_i=-\mu_i/T_i,\quad v(E)=(1,E)^\top .
$$
Let $t_{ij}=t_{ji}$ be the swap indicator. The outgoing particle and energy currents are
$$
 J_i=(I_i,W_i)^\top=\sum_j\int t_{ij}(E)v(E)(f_i-f_j)\,dE .
$$
Let $z=(a_A,b_A,a_B,b_B)$, $R(z)=(J_A,J_B)$ in block notation. The equations are $R=0$. Hot heat and output power at balance are $Q_H=W_H-\mu_H I_H$ and $P=(\mu_C-\mu_H)I_H$.

Stability requires a choice of dynamics. We check two.

* In the affine parameters, take $\dot z=R(z)$.
* For a flat density of states of one per unit energy on the full line, the particle and energy contents relative to the zero-temperature sea at zero chemical potential are $\mu$ and $\mu^2/2+\pi^2 T^2/6$. Their rates are minus the outgoing currents. Thus $G(z)\dot z=R(z)$, where $G$ has two positive definite blocks
$$
       G_i=\frac1{b_i}\begin{pmatrix}
              1 & \mu_i\\ \mu_i & \mu_i^2+\pi^2/(3b_i^2)
             \end{pmatrix}.
$$
Indeed each block is the negative derivative of those contents with respect to $(a_i,b_i)$. The formulas follow by integrating the Fermi occupation after subtracting the filled sea, or by integrating its derivatives using the logistic density of variance $\pi^2/3$.

At a root write $L=-R'(z)/\tau$ for the bandwidth scale $\tau$ below. The dynamical eigenvalues equal $-\tau$ times the roots of $\det(L-\lambda G)=0$, taking $G=I$ for the first rule. Our stability claims are local and use these dynamics only.

For one probe, if two solutions existed, subtract their balances and test by the difference in logit coefficients. The integrand is nonpositive by strict decrease of $F$, strictly negative except at the logit crossing wherever the coupling is positive. Positive coupling measure therefore forces identical solutions.

## 2. Explicit devices

| Device | $(T_H,\mu_H)$ | $(T_C,\mu_C)$ | $h$ | $\tau$ |
|---|---|---|---|---|
| Mixed | $(2,3)$ | $(1,11)$ | $0.04$ | $10^{-8}$ |
| Thermal gradient | $(2,5.7)$ | $(1,5.7)$ | $0.001$ | $10^{-14}$ |
| Pure bias | $(1.5,-1)$ | $(1.5,12)$ | $0.04$ | $10^{-8}$ |

Swap $A,B$ on intervals centered at 4 and 8 of respective widths $12.243\tau$ and $1.910\tau$. For each table entry $(p,q)$ below, use the row's indicated probe and energy center $x$. Swap that probe with $H$ on $|E-x|<p\tau/2$, and with $C$ on $p\tau/2<|E-x|<(p+q)\tau/2$. All decimals are exact.

| Probe and center | Mixed | Thermal gradient | Pure bias |
|---|---|---|---|
| $A,-h$ | $(4932,161101)$ | $(2087842.19,270180655.40)$ | $(1273.59,164759.24)$ |
| $A,h$ | $(1935,172175)$ | $(1620229.69,270971088.41)$ | $(452.82,173657.02)$ |
| $B,1-h$ | $(211,3300)$ | $(4392559.54,356286.03)$ | $(68.32,3442.51)$ |
| $B,1+h$ | $(1614,809)$ | $(4590078.14,115305.03)$ | $(552.12,1871.78)$ |

The mixed device can additionally swap $H,C$ on $|E-20|<D\tau/2$. This has no effect on any probe equation. All unspecified modes reflect.

## 3. Where the construction comes from

Here is a method to prescribe two equilibria simultaneously before rounding the gate weights. Consider point masses for the contacts, used only in this derivation. Put $r_A=0$, $r_B=1$, and choose reference logits
$$
 x_i^\pm(E)=c_i+b_i^\pm(E-r_i),\qquad c=(-5.6,-2.4),
 \quad b^-=(.52,.54),\quad b^+=(.98,.97).
$$
Then $d_i=F(x_i^-)-F(x_i^+)$ changes sign at $r_i$. Although $d_A,d_B$ are both positive at 4 and 8, $d_A-d_B$ is negative at 4 and positive at 8. Give the two internal contacts weights
$$
 w_4=\frac{-2.23}{d_A(4)-d_B(4)},\qquad
 w_8=\frac1{d_A(8)-d_B(8)} .
$$
The desired external difference vector for $A$ is now $2.23v(4)-v(8)=(1.23,.92)^\top$, and the one for $B$ is its negative.

For a given probe let $(u,w)$ denote this required difference vector. It satisfies $w-r_i u>0$, with values $.92$ and $.31$ respectively. At $r_i+s h$, $s=\pm1$, assign total external weights
$$
             M_s=\frac{u+s(w-r_i u)/h}{2d_i(r_i+s h)} .
$$
These are positive of order $h^{-2}$ for small $h$. They solve the two difference equations. If $(U,W)$ is the required external current vector at the minus state, the actual current required at each center is $j_s=[U+s(W-r_i U)/h]/2$. It is only $O(h^{-1})$. The effective external occupation $F(x_i^-(r_i+s h))-j_s/M_s$ therefore tends to $F(c_i)$, strictly bracketed by the lead occupations at $r_i$ in all three examples. Splitting $M_s$ between the leads realizes both sets of equations at once.

Symmetric placement cancels the first-order displacement errors in each gate. The proof below verifies the rounded, finite-width devices directly. It also locates the intermediate saddle, which was not prescribed.

## 4. Certified solutions and powers

The following values are rounded for display. The [full intervals](roots.txt) include the logit coefficients and the four disjoint eigenvalue brackets for each dynamics at each solution.

| Device | First sink $(b_A,b_B)$ | Saddle $(b_A,b_B)$ | Second sink $(b_A,b_B)$ |
|---|---|---|---|
| Mixed | $(.516125,.537874)$ | $(.706123,.685717)$ | $(.977238,.966947)$ |
| Thermal gradient | $(.520105,.540094)$ | $(.700497,.680230)$ | $(.980003,.970027)$ |
| Pure bias | $(.520240,.540169)$ | $(.701094,.680852)$ | $(.979991,.970019)$ |

In the thermal example both probe temperatures are between the temperatures of the leads. In the bias example both chemical potentials are between the lead potentials. These claims hold at all three indicated roots. In the mixed case the direct band sets the following strict alternatives.

| $D$ | $I_H/\tau$ at first sink | $I_H/\tau$ at second sink |
|---|---|---|
| $19523000$ | $(-.83730,-.83729)$ | $(.86956,.86957)$ |
| $19540000$ | $(.51736,.51737)$ | $(2.22422,2.22423)$ |

In both rows $30870<Q_H/\tau<30900$ at both sinks. In the last row $P=8 I_H$ is positive and the ratio exceeds four. The absolute powers are small. These cases demonstrate state selection, with no efficiency or maximum-power claim.

## 5. Replay and verification

Run `python3 roots.py` with assertions enabled. The [checker](roots.py) uses standard Python only. Its arithmetic encloses operations with integer endpoints in units of $10^{-65}$. The numerical search supplies initial guesses only. These are the verification steps.

1. Every integral is evaluated over an actual interval. At midpoint $m$, put $F(a+b(m+t))=\sum f_jt^j$ and $F(1-F)=\sum g_jt^j$, where the latter denotes the product of occupation and vacancy. Compute $g_j=f_j-\sum_{k=0}^j f_k f_{j-k}$ and $f_{j+1}=-b g_j/(j+1)$. Integrate against $1,E,E^2$ by the exact monomial averages over $[-\Delta,\Delta]$, with $\Delta$ the half-width. For $|b|\le1$, throughout $|t|\le1$ the exponential in $F$ has positive real part, so both the occupation and the vacancy have modulus at most one. Cauchy's estimate bounds each coefficient by one. After order $n$ the average error against $E^r$ is at most $21^r\Delta^{n+1}/(1-\Delta)$ here. The script uses $n=18$ for $\Delta\le10^{-3}$ and 47 otherwise.
2. The midpoint exponential is evaluated after division by 32 with a degree-55 Taylor polynomial and absolute remainder at most $e/56!<10^{-70}$, followed by five squarings. For $\pi$, Machin's arctangent identity with alternating sums encloses each omitted tail by the next term.
3. For the probe block, put $Y=R/\tau$, so $L=-Y'$. Each active edge contributes $v v^\top f_i(1-f_i)$ integrated and divided by $\tau$ to the block in row $i$, column $i$, and its negative to row $j$, column $i$ when $j$ is also a probe. The total scaled width of the probe gates is below $10^9$. Since $|E|<21$ and the first two derivatives of the occupation in its logit have modulus at most one, on a maximum-norm box of radius $r=10^{-34}$ every entry of $L$ varies by at most $10^{14}r$. The same bound covers each scaled outgoing lead current component. For example $2\cdot21^3\cdot10^9<10^{14}$ bounds the Jacobian variation constant column by column.
4. At each candidate center $z_0$, choose a point inverse approximation $M$ by taking midpoints after interval elimination. Check $\|MY(z_0)\|_\infty<r/4$ and $\|I-ML\|_\infty<1/2$ over the box, using the maximum row sum for matrices. Thus $z\mapsto z+MY(z)$ contracts the closed box into itself. Both $M$ and $L$ are nonsingular. The fixed point is an exact regular zero. The boxes are disjoint and the printed decimal intervals round them outward.
5. Evaluate $\det(L-\lambda G)$ by all 24 signed terms at rational endpoints with interval $L,G$ over the entire root box. Four disjoint open intervals have opposite endpoint signs. The polynomial has degree four, so these are four simple real roots, positive at the two sinks, with one negative at the saddle. The linearization theorem yields the stated local stability. The direct lead band uses the same integral bounds for the current comparisons.

## 6. More probes with unit leads

For fixed $k$, take $k$ copies of the mixed probe pair sharing the two external leads. For every probe gate, partition the band into many equal cells and divide each cell into $k$ equal subintervals, one devoted to each copy. Apply this also to the internal gates. The fixed routing uses each mode at most once. As the cell size vanishes the balance map and its first derivatives converge uniformly on compact neighborhoods of the roots to independent blocks scaled by $1/k$. This follows from uniform continuity of the occupation integrands and their derivatives on finite bands. The limiting product has $3^k$ regular zeros, including $2^k$ sinks. Each persists on a sufficiently fine finite partition, by the same local contraction argument and continuity of eigenvalues. There are only finitely many boxes to preserve.

For an odd extra probe take the midpoint of the two lead logits as its target logit. Its temperature and chemical potential are strictly interior. On a spare finite interval away from the lead crossing, its occupation is strictly between those of the leads. Split the lead contacts pointwise in the proportions giving that occupation as their average. The probe then balances pointwise and its negative Jacobian is positive definite by integration of $v v^\top f(1-f)$. Both dynamics are stable. Approximating these fractions on fine cells by deterministic subintervals preserves the regular sink. Finally the internal graph can be connected by adding swaps on arbitrarily short, unused intervals between successive components. This is another arbitrarily small perturbation in the map and its derivatives. It preserves the indicated numbers of regular solutions and sinks.
