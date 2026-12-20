# A finite-heat cut bound for oscillating and directional heat engines

**Proposed analytic result for independent review.** Fix two leads at unequal positive temperatures. With one electronic mode per lead and at least two floating Fermi probes, an engine with any finite mode counts at the probes has a time-averaged power versus heat curve bounded by **$C$ copies of the optimal one-channel direct curve**. Here $C$ is a maximum cut of the terminal capacities. The result covers directional scattering, periodic or aperiodic probe motion, and even unlimited probe heating along a global positive-temperature trajectory. It has a finite-duration version charging the initial inventories.

The bound is strongest near Carnot. For three or more unit-mode probes its leading high-efficiency coefficient is sharp. At moderate efficiency it can be loose. In particular this theorem does not exclude an advantage over the best stationary network with the same number of modes.

## Model and statement

Use $k_B=h_{\rm Planck}=1$, $T_H>T_C>0$, $\Delta=T_H-T_C$, $\eta_C=\Delta/T_H$, $\mu_H=0$ and $\mu_C=V\ge0$. Write $\beta_i=1/T_i$, $g=\beta_C-\beta_H$, $h=\beta_H/g=T_C/\Delta$, $x_i=\beta_i(E-\mu_i)$, $f_i=f(x_i)$ and $f(x)=1/(1+e^x)$. For each real energy, terminal $i$ receives from $j$ with total weight $t_{ij}\ge0$, possibly including reflection. Row and column sums equal its mode count $n_i$. Write

$$
 j_i=n_i f_i-\sum_j t_{ij}f_j,\qquad
 I_i=\int j_i\,dE,\quad U_i^{\rm out}=\int E j_i\,dE,\quad
 Q_i=U_i^{\rm out}-\mu_i I_i.
$$

The instantaneous hot input is $Q=Q_H$ and delivered power is $P=-V I_C$. Charge stored in the probes makes this convention relevant on a finite interval. Static energy-preserving unitary scattering is covered. Only the instantaneous row and column laws are needed. The theorem excludes any extra particle, heat or work term in the probe equations.

A probe $i$ has constant density $d_i>0$ with inventory $(N_i,U_i)=d_i(\mu_i,(\mu_i^2+S T_i^2)/2)$ and entropy $S_i=d_i S T_i$, $S=\pi^2/3$. It obeys $\dot N_i=-I_i$, $\dot U_i=-U_i^{\rm out}$, hence $\dot S_i=-Q_i/T_i$. Use $N,U,S_{\rm int}$ for probe totals. Assume absolutely continuous states with positive temperatures and the equations almost everywhere on each finite interval considered. Stationary balances are a special case. These are the [flat-density inventory conventions](https://github.com/blakestone-x/math/blob/main/science/quantum-transport/2026-12-20-existence/index.md).

Let $C$ be the maximum, over partitions separating H and C, of the sum of $a_{ij}=\min(n_i,n_j)$ across the partition. Use all terminal pairs, even if a particular device has a missing link. At heat price $0\le b<\eta_C$ define

$$
 D(b)=\sup_{V'\ge0}\int_{\mathbb R}
 [(V'-bE)(f(E/T_H)-f((E-V')/T_C))]_+\,dE.
$$

This is the best direct one-mode elastic value of power minus $b$ times hot heat. The bias $V'$ is a free comparison variable. For price $b$ in this range we prove

$$
 P-bQ+\dot Z_b\le C D(b)
 \tag{1}
$$

with a nonnegative inventory function given below, under either of these hypotheses.

* At $b\ge\eta_C/4$, **all finite mode counts and any number of probes** are allowed.
* At $b<\eta_C/4$, the leads each have one mode and $C\ge4$. The cut condition holds whenever there are at least two positive-mode probes.

Thus $\bar P-b\bar Q\le C D(b)+[Z_b(0)-Z_b(\tau)]/\tau$ over any duration $\tau$. For a cycle, or for a convergent long-time pair, the initial penalty drops out. No bound on final stored energy is required. In particular at a hot heat cap $q\ge0$, the limiting upper bound is

$$
 \inf_{0\le b<\eta_C}\{bq+C D(b)\}.
$$

This is $C$ times the closed concave direct frontier at cap $q/C$. This support formulation allows convex mixtures of direct operating points. The direct band principle is due to [Whitney, Phys. Rev. B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425).

## 1. Directional currents can be bounded with downhill edges

At each energy and time let $u_{ij}=a_{ij}(f_i-f_j)_+$. These are directed capacities for an auxiliary flow. For any vertex set $A$ the total scattering weight from $A$ to its complement equals the reverse weight by the row and column laws. Pair the outgoing marginals indexed by $i\in A$ with the incoming marginals indexed by $j\notin A$ using any nonnegative coupling $m_{ij}$ of their equal totals. Each entry is at most $a_{ij}$. It follows that

$$
 \sum_{i\in A}j_i=\sum_{i\in A,j\notin A}m_{ij}(f_i-f_j)
 \le \sum_{i\in A,j\notin A}u_{ij}.
$$

Together with $\sum j_i=0$ these are the max-flow cut conditions for divergences $j_i$ at capacities $u_{ij}$. Indeed attach a source at positive supplies and a sink at negative supplies. The cut conditions exactly allow all supplies to be sent. Divide the resulting downhill flows on each unequal pair by the positive occupation difference and symmetrize to obtain $0\le r_{ij}=r_{ji}\le a_{ij}$ and $j_i=\sum_j r_{ij}(f_i-f_j)$. Equal-occupation edges take weight zero.

These auxiliary weights need not satisfy the original row limits. We use only their edgewise bounds. We never need a measurable selection since the next pointwise upper bound eliminates them before integration.

In particular the entropy production $\Sigma=-\sum_i Q_i/T_i$ is nonnegative by this representation. With $W=Q/T_H$ and

$$
 F=U-T_C S_{\rm int}+\tfrac12 S T_C^2\sum_i d_i
  =\tfrac12\sum_{i\ \mathrm{probe}}d_i[\mu_i^2+S(T_i-T_C)^2],
$$

where density sums run over probes, conservation gives $Q_C=P-Q+\dot U$ and

$$
 T_C\Sigma=\Delta W-P-\dot F.
 \tag{2}
$$

## 2. A temperature weight that preserves the elastic objective

Suppose $\eta_C/4\le b<\eta_C$. Choose $\lambda=h/(1-b/\eta_C)$ and $c=\lambda-h\ge h/3$. For a temperature $T$ define the normalized slope $u=1/(gT)$ and set

$$
 L(u)=\frac{\lambda(\lambda+1)}{\lambda+\operatorname{clip}(u-h,0,1)},\qquad
 A=\sum_{i\ \mathrm{probe}}d_i S\int_{T_C}^{T_i}[L(1/(gT))-\lambda]\,dT .
$$

Thus $L(h)=\lambda+1$, $L(h+1)=\lambda$. Unlike a linear interpolation in inverse temperature, $(u+c)L(u)$ is constant throughout $[h,h+1]$. The probe entropy equation gives exactly

$$
 \sum_i L(u_i)\int x_i j_i\,dE=W-\dot A-\lambda\Sigma
 =\frac{\lambda}{T_C}\left(P-bQ+\dot Z_b\right),\qquad
 Z_b=F-\frac{T_C}{\lambda}A .
 \tag{3}
$$

This storage is nonnegative. For $T\le T_C$ the integrand of $A$ vanishes. Above $T_C$ it is at most $\lambda(T-T_C)/T_C$ because in the interpolation region it equals $\lambda(h+1-u)/(c+u)$, and above $T_H$ it is one. Integration proves the claim.

The next two sections bound the left side of (3). They adapt the [stationary near-Carnot cut argument](https://github.com/blakestone-x/math/blob/main/science/quantum-transport/2026-12-19-many-probes/sharp_many.md) while retaining the full logistic difference.

## 3. Comparing a single edge

Order an unordered pair by its normalized slopes $a=u_i\le u_j=d$. Put $L_i=L(a)$, $L_j=L(d)$, $k=L_i-L_j$. Its term is at most $a_{ij}$ times the positive part of

$$
 (L_i x_i-L_j x_j)(f_i-f_j).
$$

If $k=0$ it contributes nothing positive. If $k>0$ then $d>a$ and the arguments cross at some energy $E_*$ with common value $X$. Using $y=g(E-E_*)$, they read $X+ay$ and $X+dy$. Define

$$
 B=\frac{d L_j-a L_i}{k}.
$$

When $a,d$ are both in $[h,h+1]$, $B=c$ by the constant-product identity. Moving either endpoint outside while holding its clipped weight fixed only increases $B$. Therefore the bracket $k(X-By)$ permits positive payoff only between $y=0$ and $y=X/B$. Negating $X,y$ simultaneously preserves the product. We need only consider $X\ge0$.

The integrated edge contribution is bounded by $a_{ij}k/g$ times

$$
 J(a,d,X)=\int_0^{X/B}(X-By)[f(X+ay)-f(X+dy)]\,dy.
$$

For slopes in $[h,h+1]$ this is at most $J(h,h+1,X)$ by pointwise comparison of the occupation difference. The direct edge has $k=1$, $X=V'/\Delta$ and yields

$$
 \sup_{X\ge0}J(h,h+1,X)/g=\lambda D(b)/T_C .
$$

It remains to show that allowing exterior slopes cannot increase the maximum of $J$ over $X$.

## 4. Why arbitrarily hot or cold probes do not invalidate the comparison

Fix the clipped slopes and move either endpoint outwards, keeping $k,L_i,L_j$ fixed. Set $\psi=X-By$, $D_f=f(X+ay)-f(X+dy)$, $w=-f'$, and $w_i=w(X+ay),w_j=w(X+dy)$. All integrals in this section are over $0<y<X/B$.

At a maximizing $X$ we have $X>0$ and

$$
 \int \psi(w_i-w_j)=\int D_f,\qquad
 \int \psi(d w_j-a w_i)=B\int D_f.
$$

The first equation differentiates in $X$, with a zero endpoint term. The second integrates by parts in $y$ since $D_f(0)=0$. Solving gives

$$
 \int\psi w_i=(L_i/k)\int D_f,\qquad
 \int\psi w_j=(L_j/k)\int D_f.
$$

For a lower-end displacement $-a$ the derivative of $J$ at fixed $X$ is $\int y[\psi w_i-(L_i/k)D_f]$. For an upper-end displacement $d$ it is $\int y[\psi w_j-(L_j/k)D_f]$. Both are nonpositive at each maximizing $X$. To see this, the logistic identities are

$$
 \frac{\psi w_i}{D_f}=\psi\left(1-f(X+ay)+\frac1{\exp((d-a)y)-1}\right),
 \qquad
 \frac{\psi w_j}{D_f}=\psi\left(f(X+dy)+\frac1{\exp((d-a)y)-1}\right).
$$

The second ratio decreases in $y$. In the first, a lower endpoint is being moved only when $a\le h$. The derivative of $\psi[1-f(X+ay)]$ is

$$
 [1-f(X+ay)]\,[-B+a\psi f(X+ay)]\le0
$$

because $B\ge c\ge h/3$ and $X f(X)\le1/3$ for $X\ge0$. The last inequality follows from $1+e^X\ge2+X+X^2/2\ge3X$. Thus the first ratio also decreases when needed. Under the measure $D_f\,dy$ each derivative is its total mass times the covariance of $y$ with a decreasing ratio. This is nonpositive by averaging the pairwise differences over two independent copies. The possible singularity at zero is integrable against that measure.

For completeness, $0\le J\le X^2 e^{-X}/(2c)$ and $J>0$ for $X>0$. On each finite segment of exterior movement with strictly positive slopes, all maximizers lie in one compact subinterval of $(0,\infty)$ by continuity and the positive minimum of the trial value at $X=1$. The maximum is locally Lipschitz there as a function of displacement, by bounded first derivatives on this compact set. At any differentiability point its derivative equals the partial derivative at a maximizer by touching from below. It is therefore nonincreasing by absolute continuity. Moving outwards one endpoint at a time proves the comparison, with no global temperature bounds.

Finally $\sum_{i<j}a_{ij}k\le C$. The quantity $k=|L_i-L_j|$ is the probability that a threshold chosen uniformly between $\lambda$ and $\lambda+1$ separates the pair. Every such partition separates H from C except at null endpoints. Summing and applying (3) proves (1).

## 5. Low heat prices

Now let both leads have one mode and $0\le b\le\eta_C/4$. Put $w_H=1-b$, $w_C=1$, $\theta=(T_H+T_C)/(1/w_H+1/w_C)$. Use storage

$$
 Z_b=U-\theta S_{\rm int}+\tfrac12 S\theta^2\sum_{i\ \mathrm{probe}}d_i\ge0.
$$

At external terminal $i$, let $p_i(E)=\sum_j t_{ij} f_j$ be the returning occupation. With binary entropy $H(p)=-p\log p-(1-p)\log(1-p)$ the sum of both return entropies obeys

$$
 \sum_{i=H,C}\int H(p_i)\,dE\ge S(T_H+T_C)-\dot S_{\rm int}.
$$

Indeed Jensen's inequality at every terminal gives $\sum_i n_i H((\sum_j t_{ij}f_j)/n_i)\ge \sum_i n_i H(f_i)$. At each probe the excess is bounded above by the tangent at $f_i$, giving $-x_i j_i$ and integrating to $\dot S_i$. The Fermi entropy integral equals $ST_i$ by the logistic moment formula.

At a lead the entropy tangent at the Fermi function of the same $\mu_i$ and temperature $\theta/w_i$ gives

$$
 \theta\int H(p_i)\,dE
 \le -w_i Q_i+\frac{S}{2}\left(w_i T_i^2+\frac{\theta^2}{w_i}\right).
$$

This uses $\int (E-\mu_i)(f_i-f_i^*)\,dE=S(T_i^2-(\theta/w_i)^2)/2$ for the reference occupation $f_i^*$. Combining and using $Q_H+Q_C=P+\dot U$ yields

$$
 P-bQ+\dot Z_b\le \frac S2\frac{[(1-b)T_H-T_C]^2}{2-b}.
 \tag{4}
$$

To compare this with $4D(b)$ take $z=b/\eta_C$, $r=T_C/T_H$, and use a direct step above the crossing at $v=V'/\Delta=\log6$. Integrating gives

$$
 D(b)/\Delta^2\ge(1-z)v\log(1+e^{-v})-z(1+r)D_2(v)
 \ge 0.27(1-z)-z(1+r)/6,
$$

where $D_2(v)=\sum_{k\ge1}(-1)^{k+1}e^{-kv}/k^2\le1/6$. The first term uses $\log6>1.79$ and $\log(7/6)>1/6-1/72$. The desired inequality follows from

$$
 4[0.27(1-z)-z(1+r)/6](2-z+zr) \ge \tfrac{33}{20}(1-z)^2
 \quad(0\le z\le1/4,\ 0\le r\le1).
$$

Indeed the left side is concave in $r$. At $r=0$ lower bound its last factor by $7/4$, and at $r=1$ that factor is 2. After subtraction the two lower bounds are concave in $z$ and positive at 0 and $1/4$. Since $S/2<33/20$, this proves the comparison. Thus $C\ge4$ suffices at low prices.

## 6. Efficiency, endpoint accounting and size of the improvement

Let $\bar Q>0$ and $\bar P\ge \rho\eta_C\bar Q$, with $\rho=1-\delta\in(0,1)$. For every permitted $0\le b<\rho\eta_C$,

$$
 \bar P\le \frac{C D(b)+[Z_b(0)-Z_b(\tau)]/\tau}{1-b/(\rho\eta_C)}.
 \tag{5}
$$

In particular choosing $b$ with

$$
 \lambda=h+\frac{2h\rho}{3\delta},\qquad b=\eta_C(1-h/\lambda)
$$

is allowed in the high-price proof if $\rho\ge1/3$, and using (1) with the low-price storage covers the other case for the stated unit-lead networks. Define $M=\max_{X\ge0} X^3(-f'(X))$, $K_*=(9/8)(T_H/T_C)\Delta^2 M$. Bounding the elastic integrand by $(X-cy)y(-f'(X))$ for $y>0$ gives $D(b)\le T_C M/(6g\lambda c^2)$ by Section 3. Substitution in (5) yields

$$
 \bar P\le C K_*\frac{\delta^2}{\rho^2}+
 \frac{3\lambda}{h}\frac{Z_b(0)-Z_b(\tau)}{\tau}.
 \tag{6}
$$

For any fixed bias and floor this upper bound holds on **every** qualifying finite interval. In a joint limit with $\delta\downarrow0$ the endpoint term can matter. For fixed initial storage bounded uniformly as $\delta$ varies, duration much larger than $\delta^{-3}$ suffices to make the positive correction negligible on the $\delta^2$ scale. A complete cycle cancels that correction exactly regardless of its period. If power is instead taken as $VI_H$, replace $Z_b$ by $Z_b-VN+\sum_i d_i V^2/2$ with the sum over probes. This merely completes squares around $V$ and uses $I_H+I_C=\dot N$.

For a concrete example, let $T_H=2$, $T_C=1$ and take three unit-mode probes and one mode on each lead. The largest cut has six edges. With $\rho=0.99$ the bound on any complete cycle from (6) is strictly below $0.001700$ in the stated units. This compares at an absolute efficiency of 49.5%. The bound is not an achievable power claim at a finite gap.

The [stationary many-probe construction](https://github.com/blakestone-x/math/blob/main/science/quantum-transport/2026-12-19-many-probes/sharp_many.md) reaches the leading coefficient $C K_*$ for $m\ge3$ unit-mode probes by using fixed equilibria. Subject to that lower construction, the same supremal leading coefficient follows for the enlarged class of constant states and global long-time or periodic operation. With arbitrary fixed mode counts and $m\ge3$ the analogous lower construction is given in the [mode-count law](https://github.com/blakestone-x/math/blob/main/science/quantum-transport/2026-12-19-mode-law/README.md). This argument makes no attraction claim for a chosen stationary realization and gives no nonconstant orbit achieving the same coefficient.

With two unit-mode probes $C=4$ is only an upper bound. Constraints beyond this cut matter for fixed-budget stationary comparisons. The argument gives neither a general replacement of an oscillation by a steady network of the same size nor a physical model of control costs, quantum noise or finite relaxation times.

## Replay

Run `python3 check.py` with assertions enabled in this folder. It checks the elementary rational constants in Sections 5 and 6, the storage and support coefficients at illustrative rational inputs, and a finite family of nonsymmetric routing stress tests. The cut, entropy and envelope arguments are analytic and do not rely on the examples.

