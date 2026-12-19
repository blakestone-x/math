# A strict gain from returning to the contact pairing

**Computer-assisted bounds at fixed Fermi states.** Under the one-mode assumptions of the matched-heat model, a second switch between pairings gives a strictly higher power than every design using a single cut between those same pairings at the states below. The gain is small. A separate bound limits how much further rearranging all six pairs can help.

| Routing at the specified states | Power at heat budget $Q_*$ |
|---|---:|
| Any single cut from $HB,AC$ to $HC,BA$, with arbitrary transmission on each side | $<0.37036542$ |
| Explicit two-cut construction | $>0.37038071$ |
| Any measurable reciprocal unitary | $<0.37038140$ |

The unrestricted supremum at these states is between **17.080628% and 17.080845%** above the maximum elastic output. Across independent relative perturbations of up to 1% in all five specified parameters, the upper bound is **19.341%**. The 20% target remains open outside that box. None of these upper bounds optimizes globally over probe temperatures, chemical potentials and bias.

## Model and construction

Use $h=k_B=1$, $T_H=2$, $T_C=1$, $\mu_H=0$, $\mu_C=v$ and one mode per terminal. There are no heat leaks. Put $x=E-2v$, $F(y)=(1+e^y)^{-1}$ and

$$
(f_H,f_A,f_B,f_C)=(F(v+x/2),F(a+bx),F(d+ex),F(v+x)).
$$

The five rational parameters $(v,a,b,d,e)$ are $(1.51406771,1.19472883,0.87075601,1.65638981,0.52779851)$. Each probe must have zero net particle and energy currents. Write $I,Q$ for the outgoing hot particle and energy currents and $P=vI$. Use the elastic maximum $P_*\approx0.316346711370$ and its heat budget $Q_*\approx1.520925068455$, enclosed as in the matched-heat computation.

Define each interval vector as $\int(1,x)^\top (f_i-f_j)\,dx$. The $BA$ vector $(m,n)$ comes from transmission $0.999999$ on $[1.34612,5.14032054]$. Set $z=0.18118577$ and $s=16.835$. Use two contact weights per row, one on each column.

| Pair | Lower band | Upper bands, common weight |
|---|---|---|
| $HB$ | $[-42,-5.22332418]$ | $[-5.12224148,z]$ and $[s,42]$ |
| $AC$ | $[-42,-2.69484831]$ | $[-2.47083078,z]$ and $[s,42]$ |

In each row solve the two-column linear system to give exactly $(m,n)$. All coefficients are strictly between zero and one. This conserves both moments at both probes. Transmit $HC$ fully on $[z,16.83]$, with vector $(i,j)$, and with coefficient $\theta$ on $[16.83,s]$, using the unit-transmission vector $(u,w)$. Choose

$$
\theta=\frac{Q_*-2v(m+i)-n-j}{2vu+w}.
$$

The certificate gives $0<\theta<1$, $Q=Q_*$ and $P=v(m+i+\theta u)$ in the displayed range. Use half-open bands, reflect unused modes and use the symmetric unitary block with diagonal $\sqrt{1-t}$ and off-diagonal $i\sqrt t$ for transmission $t$.

## A dual bound over all ten patterns

At any fixed states use the prices

$$
p_H=v-\lambda(2v+x),\quad p_C=0,\quad
p_A=0.23701319+0.08795121x,\quad p_B=1.16290594-0.09217188x,\qquad
\lambda=0.05937004 .
$$

By balance the integrated priced current is $P-\lambda Q$. Each edge with unit transmission contributes $g_{ij}=(p_i-p_j)(f_i-f_j)$. At a given $x$ form the three sums

$$
S=[g_{HB}]_++[g_{AC}]_+,\quad D=[g_{HC}]_++[g_{BA}]_+,\quad
O=[g_{HA}]_++[g_{BC}]_+ .
$$

Their maximum $G$ gives the best reward among reflection, six single swaps and three double swaps. This bounds even fractional reciprocal transmissions with row capacities one. Indeed orient each current down the strict occupation order and decompose this acyclic flow into paths from positive to negative net terminals. Replace a path of flow $q$ by a direct transmission equal to $q$ divided by its endpoint occupation gap. This retains every net current and uses no more capacity at either endpoint because the endpoint gap dominates every individual gap. The remaining transmissions form a fractional bipartite matching between the positive and negative terminals. The bipartite matching polytope is integral. Thus

$$
P\le\lambda Q_*+\int_{\mathbb R}G\,dx.
$$

For a single cut with $HB,AC$ allowed below and $HC,BA$ above, place the unknown cut either at or below 8 or at or above 8. In the first case replace $G$ by $D$ for $x>8$. In the second replace $G$ by $S$ for $x<8$. The larger integral is a valid upper bound for the whole single-cut class, including arbitrary omissions and fractional probabilities. This class fixes the order and identity of the pairings.

## Certified integration

The following bounds also apply when each parameter varies by at most 1% independently. On $|x|\ge48$ all four arguments have the same sign and absolute value at least $|x|/2-1.7$. Every price difference is bounded by $1.5+|x|/5$. Thus the total contribution of both tails is bounded by $4\cdot23e^{-22.3}<3\cdot10^{-8}$.

On $[-48,48]$ each price difference has absolute value at most 11.1 and slope at most 0.2. An occupation difference has first derivative at most $1/4$ in absolute value since both individual derivatives lie in $[-1/4,0]$. Its second derivative is bounded by $0.2$ since $|F''|\le1/(6\sqrt3)$ and both argument slopes are at most one. Hence every smooth pattern reward has second derivative bounded by 5. Its secant on a cell $[l,r]$ dominates the function up to $5(x-l)(r-x)/2$. Interpolating the maximum of the endpoint values dominates every such secant, even when the winning pattern changes inside the cell. The integrated upper correction at grid spacing $1/N$ is at most $5\cdot96/(12N^2)$. Use $N=8192$ for the nominal result and $N=256$ for the parameter vertices. At the boundary 8 the split bounds integrate the two pieces separately.

Endpoint values are enclosed by rational arithmetic. Compute initial exponentials and per-step multipliers by scaling the nonnegative exponent by $1/64$, Taylor expansion through degree 39 with remainder bounded by $2/40!$, then six outward-rounded squarings. Use reciprocation for negative arguments. Advance the intervals by multiplication with directed rounding at scale $10^{45}$. All exact feasibility tests use closed-form Fermi moment enclosures as in the matched-heat paper.

## Extending the dual to a box of states

Put $\rho=1/100$ and apply linear interpolation in each parameter between the two endpoints of its relative interval. For a smooth pattern, each coordinate contributes at most half the squared half-width times a uniform bound on its pure second derivative. Successive interpolation averages errors with positive weights. Bounding the endpoint patterns by their maxima and integrating therefore bounds the entire box by the largest of the 32 vertex bounds plus a total interpolation correction.

For clarity, let $(\alpha,\beta)$ be a nominal intercept and slope for any terminal, and write $g=-F'$. Every perturbed argument $u$ satisfies

$$
g(u)\le e^{2\rho\alpha}g((1-\rho)(\alpha+\beta x))
\le (26/25)g((1-\rho)(\alpha+\beta x)).
$$

Indeed its displacement from $\alpha+\beta x$ is at most $\rho|\alpha+\beta x|+2\rho\alpha$. Use evenness, monotonicity in absolute argument and $|(\log g)'|\le1$. Also $|F''|\le g$. Each terminal belongs to at most one swap. For an internal terminal the sum of the weighted pure second derivative bounds has integrand

$$
\frac{\rho^2}{2}\frac{26}{25}\,g((1-\rho)(\alpha+\beta x))\,
(\alpha^2+\beta^2x^2)(1.5+|x|/5).
$$

For an external terminal omit $\beta^2x^2$ and use $3.5+|x|/5$ to cover the product-rule term from $p_H$. Both external terms vary with $v$ and are added, including when they share an edge. There is no second derivative of the price.

Integrate each positive bound on the full line by substituting $Y=(1-\rho)(\alpha+\beta x)$. The density $g(Y)$ is even with absolute first moment $\log 4<1.4$, second moment $\pi^2/3<3.3$ and absolute third moment at most 12, by integration by parts or $g(Y)\le e^{-|Y|}$ for the last bound. Use the exact cancellation of the odd term in the second moment of $x$ and the triangle inequality for the other moments. The correction is less than 0.006025. Together with the vertex cap below 0.371507 this gives $P<0.377532<1.19341 P_*$.

## Reproduction and scope

Run **python3 dual_check.py** under Python 3.11 or later, standard library only. It calls the feasible construction in **topology_check.py** first. A pointwise support calculation discovered the high-energy contact tail. The bounds use only the stated rational prices and explicit state values. The small improvement relies on contact transmissions within about one part per million of unity and a high-energy return to the first pairing. Suppressing that tail tests the mathematical mechanism. There is no demonstrated practical advantage to implementing it.
