# Conditional chronology on a refining parking lattice

**26 December 2026.** This supplement extends the continuum proof in the independent critical-law audit. It uses the same $P,Q,D_L(t)$, the same endpoint convention and the same $c=e^{-2\gamma}$. It gives a proposed proof in ordinary mathematics. In particular there are no formal verification or literature-priority claims here.

Take $h=1/k\to0$ with $k$ integral and $L/h$ integral. Each possible left endpoint $0,h,\ldots,L-1$ has an independent Poisson clock of rate $h$. Free lengths $g_i$ now lie in $\{0,h,\ldots,1-h\}$. In the comparison product rule use rate

$$
w_i=h+g_{i-1}+g_i.
$$

All limits below are for $L,t\to\infty$. Write $d=ht$.

## Two regimes

1. If $d\to\lambda\in[0,\infty)$ and $L\log^2(t)/t^2\to\rho\in(0,\infty)$, the conditional TV distance converges in distribution to

$$
 1-\prod_{z\in\Pi_\lambda}(1-e^{-z}).
$$

Here $\Pi_\lambda$ is a Poisson random measure with intensity

$$
 \frac{c\rho}{4}\times
 \begin{cases}
 z\,dz & \lambda=0,\\
 \lambda^2\displaystyle\sum_{j=1}^\infty j\,\delta_{j\lambda} & \lambda>0 .
 \end{cases}
$$

The product counts multiplicity. The limit of $\mathbb E D_L(t)$ is

$$
 1-\exp\left[-\frac{c\rho}{4}\,
 \frac{\lambda^2e^{-\lambda}}{(1-e^{-\lambda})^2}\right],
$$

using the continuous value one for the fraction at zero.

2. If $d\to\infty$ and $L h^2\log^2(1/h)e^{-d}\to\sigma\in(0,\infty)$, then

$$
 D_L(t)\ \xrightarrow{\mathsf P}\ 1-\exp(-c\sigma/4).
$$

In this regime many centers have two zero incident gaps. The individual predicted late probability at each is very small, and the error ceases to have a random limit. These statements require the mesh to vanish. They make no assertion for fixed $k$.

## Discrete changes to the proof

The proofs below use $N=t$ in the first regime and $N=1/h=k$ in the second. Set

$$
 r=hN,\qquad \ell=t/N,\qquad
 S=L e^{-d}\log^2(N)/N^2.
$$

In the first regime $r=d$ is bounded, $\ell=1$ and $S\to\rho e^{-\lambda}$. In the second $r=1$, $\ell=d\to\infty$ and $S\to\sigma$. Thus $S$ stays bounded above and bounded away from zero. Counts in position and in each gap coordinate are integrated against $h$ times counting measure. In formulas for conditional laws all layout-dependent normalizations cancel.

**Run densities.** The shared length in (1) of the audit becomes $1-h-g_i$. A run endpoint with one internal gap $p$ has bare width $p+h$, including the site of its prescribed arrival. Its exterior no-block factor $\Psi_h(D,s)$ now concerns the nearest $k-1$ sites in a domain of $D/h$ exterior sites. If $D<1-h$ this factor equals $e^{-Ds}$. Otherwise

$$
 \Psi_h(D,s)\le C((1+s)^{-1}+h).
$$

Indeed if a first attempted blocker in the nearest $k-1$ sites has been prevented, an earlier exterior success at distance $1+bh$ for $0\le b\le k-2$ was needed. The nearest $b$ sites must remain attempt-free by $s$, since a blocker nearer than $1+bh$ but outside the first $k-1$ would conflict with that success. The bound is obtained from

$$
 e^{-(1-h)s}+
 \int_0^s e^{-(1-h)y}h\sum_{b=0}^{k-2}e^{-bh(s-y)}\,dy
$$

using $h\sum_{b=0}^{k-2}e^{-bhz}\le h+\min(1,1/z)$ for $z>0$ and splitting at $s/2$. This gives a cost at most $C(1+|\log(p+h)|)$ after integrating an exterior peak with factor $e^{-(p+h)s}$. On the half-line the exact factor is

$$
 \Phi_h(s)=\exp\left(-\sum_{j=1}^{k-1}\frac{1-e^{-jhs}}{j}\right)\longrightarrow \Phi(s).
$$

For the formula, the first $k-1+j$ sites have no successes up to $s$ with probability $e^{-jhs}\Phi_h(s)$, by removing the first $j$ attempt-free sites. Sum the hazard over $1\le j<k$ and integrate. The convergence follows by Riemann sums. The Poisson insertion argument for the run is unchanged, with repeat attempts at prescribed sites included in the void conditions. In the tiling argument use half-open tiles and a half-open central unit. Each contains the same total site measure as its length.

**Boundary and comparison.** The peak shift and stochastic domination used for (2) still hold. Two late adjacent rods imply a unit interval of eligible sites without attempts up to $t$, hence an empty half-unit grid cell with site measure at least $1/4$ for small $h$. The expected pair contribution $O(L^2 e^{-t/4})$ vanishes in both regimes since $\log L=O(\log N+d)=o(t)$.

Use a boundary strip of length $C_0\log N$ at each end. In the two-rod argument the factor $e^{-tg}$ is replaced by $e^{-d-tg}$. The short exterior cost $1/(x+g+h)$ integrates over wall distances $0\le x<1-h$ to at most $C(1+|\log(g+h)|)$ with measure $h$ per site. Combining both time orders bounds the expected weighted boundary count by

$$
 C(1+\log N)e^{-d}
 \sum_{g=0,h,\ldots,1-h} h e^{-tg}(1+|\log(g+h)|)
 =O\big(e^{-d}(1+\log N)^2/N\big).
$$

For this sum the first term is $h(1+|\log h|)=O((1+\log N)/N)$ since $h=O(1/N)$. Bound the rest by the decreasing integral with $t\ge N$.

**Cutting the four gaps.** For the five-rod run use the gaps $p,x,y,q$ as in the continuum audit, and put

$$
 w=h+x+y,\quad u=h+p+x,\quad v=h+q+y,\quad
 \alpha=Nx,\quad\beta=Ny,\quad z=Nw=r+\alpha+\beta,
 \qquad a=-\log u/\log N,\quad b=-\log v/\log N.
$$

Use classes $H,J$ and remainder $B$ with the original cuts on $a,b,a+b$, cutting $\varepsilon\le z\le K$. In the first regime when $\lambda>0$, take the two cutoffs away from positive integer multiples of $\lambda$. In the second take $0<\varepsilon<1<K<2$, which restricts $H,J$ to $x=y=0$.

The nonpeak estimate (3) holds with $u,v$ as above and the logarithms of $p+h,q+h$. A nonpeak has total rate at least one. The central comparison weight is $e^{-tw}=e^{-d}e^{-\ell(\alpha+\beta)}$. To detail the remainder bounds, one side's harmonic sum satisfies

$$
 \sum_{p=0,h,\ldots,1-h}\frac{h}{h+p+x}
 \le 1+\log(1+N/(r+\alpha)).
$$

After division by $\log N$ this is bounded by $C(1+|\log(r+\alpha)|)$ for large $N$. For $\alpha$ in a bounded set with $r+\alpha$ bounded away from zero, the normalized sum converges to one. With the additional restriction $a\in[a_0,a_1]\subset(0,1)$ it converges uniformly there to $a_1-a_0$. This follows by comparison with the logarithmic integral, since $h/N^{-a_1}=O(N^{a_1-1})$. These conclusions hold uniformly on compact positive $\alpha$ ranges even when $r\to0$. The normalized measures in $a,b$ thus approach Lebesgue measure on the unit square. The sums of the endpoint logarithms without reciprocal widths are bounded independently of $h$.

For clarity, in the variables $\alpha,\beta$ the measure per site is $r$ after extracting $N^{-1}$ on each side. Against $e^{-\ell\alpha}$ the logarithmic bound above is uniformly integrable when $r\to0$. On $\alpha=mr\le\delta<1/2$ the sum of $r(1+|\log((m+1)r)|)$ is bounded by the integral of $1+|\log y|$ over $(0,\delta+r)$ for small $r$. At infinity the exponential dominates uniformly. For a positive limit of $r$ use geometric summation. In the second regime all nonzero indices vanish under $e^{-d(m+n)}$. These estimates justify discarding tails and the boundary of the square, as well as the band $|a+b-1|\le\eta$, after letting the cuts tend to their limits. Terms using either endpoint logarithm in place of a reciprocal contribute $O(S/\log N)$. The full weighted nonpeak expectation is bounded, and (2) for $B$ tends to zero in successive limits, keeping the stated $z$ cuts fixed in the second regime.

**Conditional entropy in J.** The rate $w$ plus the two sharing penalties now equals $2-h$. The single-coordinate density ratio is bounded by $2/w$. Late neighbors cost at most

$$
 2L\exp(-\ell N^\eta)\log(2N/\varepsilon)=o(1).
$$

For early neighbors the integrals in Section 4 of the audit use $1-h-x,1-h-p$ and their reflections as penalties. The same lower bound on the terminal integral applies, and $1-h-x\ge1/2$ in the trimmed region. The relative tail deficit is at most $Cw/(uv)\le CK N^{-\eta}$ and the surrogate mass is at most $e^{-\ell\varepsilon}\le e^{-\varepsilon}$. The identical chain-rule calculation proves $\mathbb E\|P_J-Q_J\|_{\rm TV}=o(1)$.

## Counting the H centers

The weighted cost of coupling the finite bulk to an infinite line is $O(L e^{-d}e^{-c_1 C_0\log N})=o(1)$ for sufficiently large $C_0$, by capacity and separating tiles. Here and below a weight means $e^{-tw}$ or its upper bound $e^{-d}$. This use of coupling is for weighted counts. We estimate actual late counts directly in finite volume below to avoid conditioning on a coupling event.

In the leading orientation with peaks at $-1,1$ the two exterior rates are one, and the center rate is $2-h$. The stationary density after time integration is therefore

$$
 \frac1{uv}\int_{(0,\infty)^3}\!
 \Phi_h(y_-)\Phi_h(y_+)e^{-y_- -y_+ -(2-h)s}
 e^{-u\max(y_-,s)-v\max(y_+,s)}\,dy_-\,dy_+\,ds
 =\frac{c/2+o(1)}{uv}.
$$

All other orientations have total density at most

$$
 C[(1/u+1/v)\log N+(1+1/w)\log^2 N]=o(1/(uv))
$$

uniformly on $H$, also in the finite bulk. Indeed $p+h\ge u/2$, $q+h\ge v/2$, $w\ge\varepsilon/N$, and $uv<N^{-1-\eta}$. The expected weighted count of these orientations tends to zero by the harmonic sums. The expected weighted count of all $H$ centers is bounded.

One must control the **actual** probability of late centers even when their number diverges. Given the layout let $M$ be the greater adjacent time. Stochastic domination yields

$$
 \mathbb E[e^{wM}-1\mid X]\le w/(u-w)+w/(v-w)=O_K(N^{-\eta}).
$$

Both denominators are positive for large $N$. Conditional on the neighbors, a central peak has the shifted exponential time. Hence

$$
 \Pr(s_0>t\mid X)\le
 2e^{-\ell N^\eta}
 + e^{-tw}\left(\Pr(0\text{ is a peak}\mid X)+O_K(N^{-\eta})\right).
$$

A central peak is among the other orientations. Summing this inequality shows that the expected actual late count on $H$ vanishes. Thus the TV distance differs from $1-\prod_{i\in H}(1-e^{-tw_i})$ by an error tending to zero in expected absolute value in the successive limits, as in the continuum proof.

### Bounded d

For fixed cuts the stationary leading mean in $H$ follows by integrating the density above. In the center position scaled by $L$ the measure divided by $L$ converges to Lebesgue measure on $(0,1)$. The factors $h/u,h/v$ give $\log^2 N\,da\,db$ in the sense of normalized sums. The two central coordinates carry $N^{-2}$ times the product of the measures $r\sum_{m\ge0}\delta_{mr}$. These converge to Lebesgue measure on $[0,\infty)$ if $\lambda=0$, or to the corresponding atomic measure with mesh $\lambda$ otherwise. The factor left in front is $c\rho/2$. The convergence statements with these joint cuts follow by the compact uniform estimates above, and the contribution of $\alpha$ or $\beta$ close to zero for $r\to0$ is bounded by the same integrable logarithmic majorant.

The count is Poisson in the limit by the same block argument. To detail discretization, trim the three earlier times to $[0,R]$ and the two peaks to $(R,\infty)$. This replaces $c/2$ by $c_R$ of the audit in the limit. At time $R$ the three earlier positions have successive distances $2+u-h,2+v-h$, with $u/h,v/h$ feasible sites. For each later rod a uniform fill has probability at most $(K/N+h)/u$ or $(K/N+h)/v$ of achieving the near-center bound. Two trimmed centers cannot share a fill, by the same index separations as in Section 5 since $p,q\gg1/N$. The five- or six-site insertion uses measure $h$ at each position and the changes to relative lattice widths are bijections onto their ranges. Summing the four factors with the harmonic bound gives an ordered pair estimate $C_{R,K}(1+B)^2(\log N/N)^4$ for a block of length $B$. Using blocks of order $\sqrt L$ and logarithmic buffers now proves the Poisson limit by the Laplace functional argument in the audit. Remove $R$ by the lost first moment.

Removing the cuts supplies the area $1/2$ in $a,b$. The pushforward under $z=r+\alpha+\beta$ has the stated multiplicity because $m+n+1=j$ has $j$ ordered solutions for $m,n\ge0$. In the limiting Poisson measure on the triangle $a+b>1$ the expected sum of $e^{-z}$ over the omitted parts tends to zero by integrability. The Poisson product formula and $\sum_{j\ge1}j x^j=x/(1-x)^2$ yield the announced mean.

### Diverging d

Write $M_H$ for the number of $H$ centers. In this case $x=y=0$ throughout $H$. The same mean calculation, now with exactly one central pair of gap values, gives

$$
 e^{-d}\mathbb E M_H\ \longrightarrow\
 (c/2)\sigma\,\big|\{(a,b)\in[\eta,1-\eta]^2:a+b>1+\eta\}\big|.
$$

There may be too many centers for a rare-event limit over the entire line. To show concentration, first trim at $R$ as above, at vanishing expected weighted cost as $R\to\infty$. On the stationary line divide the bulk into blocks of length $N$, allowing a last shorter block. For each count use a version generated solely from that block and a padding of length $N$ on each side, using the same Poisson input there and empty boundaries. By separating tiles this changes each count with probability at most $Ce^{-c_2 N}$. Its effect on the full weighted count in mean absolute value is $O(e^{-d} L e^{-c_2 N})=o(1)$. No simultaneous coupling of every block is required.

Localized counts whose block indices differ by more than three are independent. The stationary mean per block is $O(\log^2 N/N)$, and its second factorial moment is $O_R(\log^4 N/N^2)$ by the same two-center bound. The second moment of a localized block differs by at most $O(N^2 e^{-c_2N})$ by capacity. Summing second moments and bounding the finitely many neighboring covariances per block by Cauchy–Schwarz gives variance $O_R(L\log^2 N/N^2)$ for the localized sum. After weighting by $e^{-d}$ the variance is $O_R(e^{-d})=o(1)$. Removing $R$ in mean absolute value proves concentration of $e^{-d}M_H$ at the displayed limit. Finally $1-(1-e^{-d})^{M_H}$ tends to one minus the exponential of its negative limiting weighted count. Letting $\eta\downarrow0$ proves the second assertion.
