---
title: "Global return under fabrication and heat-leak tolerances"
date: "19 December 2026"
geometry: margin=0.85in
fontsize: 11pt
---

**Proposed computer-assisted result.** Each of seven low-degree reciprocal designs has just one equilibrium over **all** positive probe temperatures and real probe potentials for each fixed admissible set of errors. This extends the local enclosures for [all six rows of the three- to eight-pole study](../2026-12-19-three-poles/paper.md) and the [two-pole pair](../2026-12-19-two-poles/paper.md). The same equilibrium attracts every positive-temperature initial state exponentially under the instantaneous inventory law of [the ideal-device proof](steady.md). Each design retains its own bias, stationary averaged probabilities, full pole, phase, noise and residual error allowances, and three independent heat conductances in $[0,0.05]$. The previous power, heat and efficiency bounds remain equilibrium statements. There is no transient performance claim.

The proof handles two sources of potentially negative dissipation. For the electronic current we allocate part of the smaller perturbation's external coupling to bound the loss from the internal link. For the heat current we use an asymmetry. When both probes cool below their reference temperatures the loss can be bounded using the colder reference alone. When both warm above reference the hotter reference suffices. No relation among the three conductances is needed.

# 1. Fixed operating law

We use the notation of [the ideal-device proof](steady.md), Sections 1 and 4. Put $x=E-2v$, $u=(1,x)^\top$, $F(z)=(1+e^z)^{-1}$, $g=-F'$, $z_i=(x-\nu_i)/T_i$, $\nu_i=\mu_i-2v$, $b_i=1/T_i$, $f_i=F(z_i)$. The fixed lead values are $\mu_H=0,\mu_C=v,T_H=2,T_C=1$. For each probe use the outgoing current
$$
 \mathcal F_i=\sum_j\int u\, t_{ij}(f_i-f_j)\,dx+
                 (0,\sum_j K_{ij}(T_i-T_j))^\top.
$$
The probabilities are reciprocal with incident sums at most one. Heat links are reciprocal on $AC,AB,HB$, zero elsewhere. Stars denote the exact equilibrium given by the prior local certificate for the chosen errors. Its negative logit coefficients are enclosed by the input fields `center` and `radius`. Write
$$
 p_i=z_i-z_i^*=d_i^\top u,\quad h_i=f_i^*-f_i,\quad
 \tau_i=\|d_i\|_\infty,\qquad L(\tau)=\min(\tau^2,4\tau).
$$
We prove
$$
 D=-\sum_{i=A,B}d_i^\top\mathcal F_i
 \ \ge\ 10^{-3}\sum_i L(\tau_i)
     +0.02\sum_i\int_{|x|\ge64}p_i h_i\,dx.                    \tag{1}
$$
Each $p_i h_i\ge0$. This proves uniqueness immediately. Subtracting zero reference currents gives
$$
 D=\sum_i\int E_i p_i h_i\,dx
      +\int t_{AB}(p_A-p_B)(h_A-h_B)\,dx +D_T,                \tag{2}
$$
where $E_i=t_{iH}+t_{iC}$ and $D_T$ contains the heat links.

## Spectral enclosures

Write $s,w$ for the two gate powers after static offsets and before noise. A missing second gate means $w=1$. From the [fabrication model](../2026-12-19-three-poles/paper.md), each nonconstant gate with $n$ factors and relative tolerance $\rho$ has an absolute power error from its nominal value bounded by
$$
                      (1+1.22 n)\rho <0.06 .
$$
Indeed its power is a squared sine of an angle, with derivative bounded by one. The branch phase offsets change the angle by at most $\rho$. The half-phase change per factor is bounded by
$1.208\rho+\rho^2/(1-1.415\rho)$ by the linear term and logarithm series there, with $\rho\le0.01$.

The half-difference noises are centered and have root mean square at most $0.01$ by the triangle inequality. For $sw$ or $(1-s)w$, the unmixed second derivatives in the two angles are bounded by two and the mixed derivative by one. Taylor's theorem and Cauchy–Schwarz therefore bound the change upon averaging by $3\cdot10^{-4}$. This also covers $s$ alone. Including the additional $10^{-5}$ residual per pair, we can use
$$
 E_A\ge sw-.001,\qquad E_B\ge s-.001,\qquad
 t_{AB}\le (1-s)w+.001.                                          \tag{3}
$$
These bounds use just $AC,HB$ for the external terms. On cells we clip to $[0,1]$ and denote the resulting lower external and upper internal bounds by $l_A,l_B,W$.

The [rational preprocessing](radial.py) checks that for $|x|\ge64$ the nominal $s,w$ exceed $.89,.46$ respectively. For nominal power $A^2/(A^2+B^2)$, $A=g_0\prod(x-z_j), B=\prod(x-p_j)$, use
$$
 |B/A|\le\frac{\prod(64+|p_j|)}{g_0\prod(64-|z_j|)}.
$$
Thus on both tails we have $E_A\ge.33$, $E_B\ge.82$, $W=.18$ suffices.

# 2. Thermal loss assigned by the direction of temperature change

Let $x_i=T_i-T_i^*$ and $y_i=b_i^*-b_i$, so $x_i=T_iT_i^*y_i$. Here
$$
 D_T=K_{AC}x_Ay_A+K_{HB}x_By_B+
              K_{AB}(x_A-x_B)(y_A-y_B).
$$
Only the last term can be negative. The reference boxes give
$$
 .84<b_A^*<.90,\quad .524<b_B^*<.54,\quad
 (T_B^*/T_A^*)^2<3,\quad T_B^*-T_A^*<.8.
$$
Write $X_i=|x_i|,Y_i=|y_i|$. A negative contribution requires temperatures to move in the same direction from reference, and then requires
$$
                       X_B>X_A,\qquad Y_A>Y_B.
$$
Indeed $Y_i=X_i/[T_i^*(T_i^*\pm X_i)]$ increases with $X_i$ and decreases with $T_i^*$, with plus for heating and minus for cooling. If $X_A\ge X_B$ this forces $Y_A\ge Y_B$.

For cooling, evaluate $X_i=T_i^{*2}Y_i/(1+T_i^*Y_i)$ at the common larger argument $Y_A$. This increases $X_B$ and gives
$$
 X_B-X_A\le \min(2X_A,.8).
$$
The ratio bound uses $(T_B^*/T_A^*)^2<3$. The difference bound uses $X_i=T_i^*-1/(b_i^*+Y_A)$ at that argument. Thus the adverse part of $D_T$ is at most
$$
                  \min(.15Y_A^2,.04Y_A),                       \tag{4}
$$
since $X_A\le T_A^{*2}Y_A<1.5Y_A$ for a nonzero change.

For heating, evaluate $Y_i$ at the common larger argument $X_B$. This increases $Y_A$ and gives
$$
 Y_A-Y_B\le\min(2Y_B,.4),
$$
using the same squared ratio and $Y_i=b_i^*-1/(T_i^*+X_B)$. Thus the loss is bounded by
$$
          \min(.2 T_B Y_B^2,.04 T_B Y_B,.02 T_B),               \tag{5}
$$
since $X_B=T_B T_B^*Y_B$ and $X_B<T_B$.

For $T_B\ge32$ we pay the last bound from the external term of $B$, setting aside coefficient $0.1$ on $|x|\ge16$ for this purpose in all cases. The cell and tail checks give $E_B\ge.1$ there. For binary relative entropy $\mathcal K$ we have
$$
 p_i h_i=\mathcal K(f_i,f_i^*)+\mathcal K(f_i^*,f_i).
$$
By the unit-density formula of [Section 4 of the ideal-device proof](steady.md), and since $\mathcal K(f_B,f_B^*)\le\log(1+e^{|z_B^*|})\le12$ on $|x|\le16$,
$$
 .1\int_{|x|\ge16}p_B h_B\,dx
 \ge .1\big[.75(T_B-2)^2-32\cdot12\big]>.02T_B
 \qquad(T_B\ge32).
$$

# 3. Bounding the internal electronic term

On each energy cell assign part $e_j$ of the lower external coefficient of probe $j$ to reducing the charge to the **other** probe. Use the following disjoint allocations, with endpoints irrelevant.

| Range of $\lvert x\rvert$ | Coefficient $e_j$ | For the separate lower bound on probe $j$ |
|:--|:--|:--|
| below 7 | $0$ | $l_j$ |
| 7 to 16 | $l_j$ | $0$ |
| 16 to 64 | $l_j-0.1\,\mathbf1_{j=B}$ | $0$ |
| 64 and higher | $.30$ | $.02$ |

On the last row there is also $.1$ available for the thermal estimate of $B$ as above. We may discard unallocated nonnegative terms.

The internal integrand in (2) is nonnegative when the perturbations have opposite signs. Otherwise, apart from ties giving zero, suppose $p_i=\epsilon s$, $p_j=\epsilon t$ for $s>t\ge0$ and $\epsilon=\pm1$. In this section $s$ is the perturbation magnitude. Put
$$
 A=\epsilon z_i^*,\quad B=\epsilon z_j^*,\quad
 H(z,s)=F(z)-F(z+s),\quad e=e_j .
$$
Using $F(-z)=1-F(z)$, the loss remaining after the allocation from $j$ is bounded by the charge to $i$
$$
 N=\left[W(s-t)\{H(B,t)-H(A,s)\}-e t H(B,t)\right]_+.           \tag{6}
$$
For fixed $i,p_i$ we bound this uniformly over $t$. This allows us to add the integrated upper bounds for both probes even though only one is charged per energy.

A positive value requires $t/s<W/(W+e)$ and $H(B,s)>H(A,s)$. The integral $H(z,s)$ of the even unimodal density $g$ decreases with the absolute center $|z+s/2|$, so
$$
                        (A-B)(A+B+s)>0 .
$$
Put $\bar g(z)=g(\max(0,z))$.

* If $A\ge B$, a charge is needed only when $s>-A-B$. With $R=|F(B)-F(A)|$ we have
$$
                N\le W\min(Rs,\bar g(B)s^2/4).
$$
Indeed $F(B+t)\ge F(A+s)$ and $H(B,t)\le t\bar g(B)$. For a positive barrier $-A-B$ the first bound implies $N\le WRs^2/(-A-B)$.

* If $A<B$, put $r=B-A$. A charge requires $s<-A-B$ and $s-t<r$. Indeed $H(B,t)-H(A,s)\le F(A+s)-F(B+t)$, which must be positive. Bounding this difference by $(r-s+t)/4$ yields $N\le Wr^2/16$. If $e>0$ we also have $t<rW/e$ and $s<r(W+e)/e$. For any valid upper bound $t_+$ put $g_+=\bar g(-B-t_+)$. Then $H(B,t)\le t g_+$ and
$$
         N\le\frac{W^2g_+s^2}{4(W+e)},\qquad
         N\le\frac{W^2g_+sr}{e}\quad(e>0).
$$
The first uses the maximum of $[Ws-(W+e)t]t$, the second uses $t<rW/e$.

## Tails

The reference boxes give $z_i^*$ of sign $x$, with $.49|x|\le |z_i^*|\le |x|$ and $|z_A^*-z_B^*|\le .38|x|$ on $|x|\ge64$. Thus in the second case $B<0$ if the charge is active, and $t_+=rW/e\le .228|x|$ gives $g_+\le \exp(-.26|x|)$. In the first case $R\le \exp(-.49|x|)$ and either $B>0$ with $g(B)\le \exp(-.49|x|)$, or $-A-B\ge.98|x|$.

Since $s\le\tau_i(1+|x|)$, the preceding quadratic bounds for $\tau_i\le4$ and linear bounds for $\tau_i\ge4$ give
$$
 N/L(\tau_i)\le .18(1+|x|)^2\exp(-.26|x|).
$$
The integral over both tails is less than $.0005$, verified by integrating the polynomial times exponential and using a positive Taylor lower sum for $\exp(.26\cdot64)$. A zero perturbation incurs no charge.

# 4. Finite verification

The remaining claims concern $|x|\le64$. For each probe separately take $p_i=\tau(P+Qx)$ with $\max(|P|,|Q|)=1$ and $\tau=\tau_i>0$. Divide by $L(\tau)$. We certify a lower bound of $.002$ for

1. the integrated separate external contribution on $|x|<7$,
2. less the integrated charge bound on $|x|\le64$,
3. less (4) for cooling $A$ or the first two bounds of (5) for heating $B$ up to $T_B=32$, as applicable.

Each item uses the same normalization. These comparisons, the separate large-temperature estimate and the tail estimate imply (1).

## External terms and charge bounds

Use rectangles on each face of the unit square in $(P,Q)$ and radii $u\le\tau\le v_1\le4$. Here $u$ is a radial lower endpoint. On a cell enclose each possible sign of $P+Qx$ with $k\le |P+Qx|\le m$, using $k=0$ for uncertain sign. Set $s_-=ku$, $s_+=mv_1$. Use interval endpoints of the signed logits $A,B$ from Section 3.

A lower bound $g_-$ on $H(A,s)/s$ is obtained at the four corners in $A,s$, with value $g(A)$ at $s=0$. At fixed $s$ use the absolute-center property. At fixed $A$ the sign of the derivative of the average is that of $s g(A+s)-H(A,s)$, zero initially and with derivative $s g'(A+s)$. This derivative is first nonnegative and then nonpositive, allowing either part to be empty. The average has no strict interior minimum. Thus the normalized external integrand is at least $l_i k^2g_-$ on $|x|<7$.

Use all applicable upper bounds in Section 3, taking their minimum within a case and the maximum across possible cases and signs. After dividing by $\tau^2$, a factor $s^2$ contributes at most $m^2$, a factor $s$ at most $m/u$, and a constant at most $1/u^2$. Omit divisions by zero. In the second case take $t_+=\min(s_+,rW/e)$, omitting the second bound for $e=0$.

For the second case the checker also uses ten bins $q_0\le t/s\le q_1$ of length $1/10$ on $[0,1]$. Tighten $t_+$ by $q_1s_+$. Then
$$
  H(B,t)/s\le h=\min\left(q_1\bar g(-B-t_+),
                  \frac{\max_B H(B,t_+)}{s_-}\right).
$$
Omit the second term when $s_-=0$. The maximum over the possible $B$ is at the point closest to $-t_+/2$. Enclose this point by rounding down $-t_+/2$, clipping to the logit interval and allowing one more grid unit up to the upper endpoint. Bound the two occupations in $H$ separately. For a positive charge the exact bracket divided by $s^2$ in (6) decreases as an expression in $t/s$ holding $H(A,s)/s$ and $H(B,t)/s$ fixed, since the latter exceeds the former. Substitution gives
$$
 \frac{N}{\tau^2}\le m^2
   \left[(W-(W+e)q_0)h-W(1-q_0)g_-\right]_+.
$$
Bins with first coefficient nonpositive give zero. Take the maximum over bins.

For the unbounded range $\tau\ge4$ use the external lower bound at $\tau=4$, since $H(A,s)$ increases with $s$. For the first charge case use $WRm/4$. For the second, use $Wr^2/256$ and, if $e>0$, also $W^2g_+mr/(4e)$ with $t_+=rW/e$. Discard that second case if $4k$ already meets an upper exclusion threshold for $s$ in Section 3.

## Thermal terms

For $A$ use $q=\max(0,Q_{\max})$. Then (4) divided by $L(\tau)$ is bounded for small radii by
$\min(.15q^2,.04q/u)$, and for $\tau\ge4$ by $.01q$. For $B$ instead use $q=\max(0,-Q_{\min})$. Since the thermal cost here is required only up to $T_B=32$, use a positive lower bound $k_0$ on $b_B$, given by
$$
 k_0=\max(1/32,.524-v_1q)
$$
rounded down, or $1/32$ on the unbounded range. Use $\min(.2q^2,.04q/u)/k_0$ for small radii and $.01q/k_0$ for large radii by (5). Again omit divisions by zero.

## Integer replay

Run `python3 radial.py` from this directory with Python 3 and GNU C++17 supporting signed 128-bit integers and undefined behavior checks. Keep assertions enabled. By default the two input studies are siblings. Set `TRANSPORT_ROOT` to the directory containing both if running elsewhere.

The [preprocessor](radial.py) uses exact fractions and integers. Each energy cell has width $1/X$ for $X=50$. For each gate it bounds the absolute factors in $A,B$ separately by distances to roots, then bounds the ratio using monotonicity in the squared products. It adds the static errors and uses (3). The coefficient boxes give the signed logit bounds by endpoint products, rounded outward to multiples of $1/Z$, $Z=4096$.

Occupations and probability bounds have scale $G=10^9$. Alternating Taylor sums of orders seven and six enclose $\exp(-1/Z)$ at scale $10^{22}$. Round its powers outward, then apply $t/(1+t)$ at each grid point up through logit 40, explicitly checking two units of error at scale $G$ for the lower bound on $F$. The last such lower value is zero, so monotonicity suffices beyond 40. Reflect for negative logits. For a nonnegative argument form $g$ from the lower $F$ with a floor, using monotonicity of $p(1-p)$ on $[0,1/2]$. Four more units give an upper bound by its Lipschitz constant one. Use symmetry for $g$.

The [integer checker](radial.cpp) uses scale $Z$ for direction, radius and logit arguments. It encloses $P+Qx$ by separately bounding $P$, $Q$ times the left cell endpoint and $Q$ times the cell offset. All intervals use outward floors and ceilings. Each integrated comparison uses scale $X G^2 Z^2$, with the extra $X$ accounting for the cell width. For example $k^2 l_i g_-$ is represented exactly on the cell by multiplying the square of the integer for $k$ by those for the two probability factors. Charges and thermal bounds are rounded up. The largest products use signed 128-bit arithmetic. In particular the charge numerators with three factors on scale $G$ have the remaining factors bounded by $(65 Z)^2$, so they are below $8\cdot10^{37}$. The compiled replay checks signed overflow.

If the comparison fails on a box, bisect the longer coordinate and require success for both closed children. For the unbounded radius range only the direction is bisected. A box that cannot be bisected causes failure. The [replay](radial.log) covers each device in input order, with the pair last. Its final column gives the lowest accepted normalized bound in millionths rounded down.

# 5. Global attraction for instantaneous reservoirs

Assume the fixed inventory densities of [the ideal-device proof](steady.md), Sections 4–5, with $0<m\le\rho_i(x)\le M<\infty$ almost everywhere, and
$$
 n_i=\int \rho_i u(f_i-\mathbf1_{x<0})\,dx,\qquad
 \dot n_i=-\mathcal F_i .
$$
Its binary relative entropy storage $\mathcal B=\sum_i\int\rho_i\mathcal K(f_i,f_i^*)$ still satisfies $\dot{\mathcal B}=-D$, since the electronic and passive heat currents both enter $\dot n_i$. Write
$$
 \mathcal B_0=\sum_i\int\mathcal K(f_i,f_i^*)\,dx
 =\sum_i b_i^*\big[(\nu_i-\nu_i^*)^2/2+\pi^2(T_i-T_i^*)^2/6\big].
$$
On $|x|\le64$ each divergence integrand is at most $80$ by the reference logits. Thus (1) gives $D\ge.02(\mathcal B_0-20480)$. If $\mathcal B_0\ge42000$, then $D\ge.01\mathcal B_0$. If $\mathcal B_0\le42000$ and some $\tau_i\ge1/4$, then $D\ge10^{-3}/16$. Otherwise $T_i<4$ and $|\nu_i^*|<4$, so $\mathcal B_0\le400\sum_i\tau_i^2$ as in the ideal proof. Consequently
$$
 D\ge10^{-9}\mathcal B_0,\qquad
 \mathcal B(t)\le\mathcal B(0)\exp(-10^{-9}t/M).
$$

The continuation proof there applies with the following modifications. The external probabilities need only have a uniform positive sum on the two tails. With the probe replaced by the step at $\nu_i$, every incident electronic edge has nonnegative heat inflow, and the external inflow is strictly positive, continuously in $\nu_i$, by (3) and the leads' positive temperatures. The lower bound is uniform on the compact potential interval supplied by storage. Restoring the Fermi occupation costs at most $\pi^2 T_i^2/6$ by the incident probability bound. The heat links cost at most $.1T_i$ in inflow and give no particle current. Thus heat inflow remains bounded below by a positive constant near zero temperature. As in the ideal proof the inventory derivative then forces $\dot T_i>0$ for sufficiently small $T_i$. All currents are smooth on compact positive-temperature state sets by exponential domination and the linear heat law. The solution extends uniquely for all future times.

For Euclidean distance $R(t)$ in the four temperatures and potentials we have
$$
 R(t)\le \sqrt{8M/m}\ \exp(-10^{-9}t/(2M)) R(0).
$$
This conservative rate proves global exponential stability in the given units. The result depends on fixed state-independent spectra, the instantaneous current law and the stated storage model. It does not establish robustness to delayed response, transient phase dynamics or storage densities that vanish in the tails.
