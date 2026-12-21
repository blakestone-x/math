# The optimal placement at large mass

**Candidate theorem.** For fixed $0<a<b$ the [Brownian placement problem](../v6/placement.md) has an explicit limiting density also when $\lambda\to\infty$. It depends on $a$ but is independent of the upper barrier $b$. The shortest time scale in the proof is the time between the excursion's first and last visits to the lower barrier. This is a separate continuum statement with no assumption on convergence of graph models.

## 1. Limit and rate

Let $p^a_t$ denote the Brownian heat kernel killed at $0,a$, $l_t^a(y)=\lim_{x\downarrow0}p^a_t(x,y)/x$, and
$$
 H(t)=-\tfrac12\partial_y l_t^a(a)
   =\tfrac12\int_0^a l^a_{t/2}(y)l^a_{t/2}(a-y)\,dy,\qquad
 w(t)=H(t)H(1-t),\qquad Z=\int_0^1 w(t)^{2/3}\,dt .
$$
The identity follows by reflection and the semigroup. The function $H$ is strictly positive at positive times, continuous there, and extends continuously by zero at time zero. Write $C=\sqrt{2\pi}/2$ for the normalization of the unit excursion bridge and $Q(a)=\Pr(\sup\mathcal E\le a)$. With $\mu_\lambda$ the minimizer of total mass $\lambda$, we propose
$$
 \begin{aligned}
 \sqrt{\lambda}\,[J(\mu_\lambda)-Q(a)]&\to C\sqrt{2/\mathrm e}\,Z^{3/2},\\
 \mu_\lambda/\lambda&\Rightarrow Z^{-1}w(t)^{2/3}\,dt .
 \end{aligned}                                                     \tag{1}
$$
In particular every nonempty interior interval eventually receives mass. We will also bound the longest empty interval inside each fixed compact subinterval of $(0,1)$ by $O(\lambda^{-1/3})$. This does not prove absence of gaps at any fixed large budget.

## 2. Separating the first and last visits

For $s<t$ write $u=t-s$ and let $Y$ be a standard Brownian bridge from zero to zero of duration one. Set $X_r=a+\sqrt u\,Y_{(r-s)/u}$ for $s\le r\le t$. Define
$$
 B_\mu(s,t)=\mathbb E\left[\mathbf1_{\{0<X_r<b\ \forall r\}}
               \exp\left(-\mathrm e\int_{[s,t]}\mathbf1_{\{X_r>a\}}\,d\mu(r)\right)\right].
$$
Then
$$
 J(\mu)-Q(a)=
   C\int_{0<s<t<1} H(s)H(1-t)\frac{B_\mu(s,t)}{\sqrt{2\pi(t-s)}}\,ds\,dt.       \tag{2}
$$

To verify (2) start a Brownian path at $x\in(0,a)$, end it at $x$ at time one, and work with unnormalized transition densities. Kill it upon leaving $(0,b)$. Paths avoiding $a$ contribute $p_1^a(x,x)$ with no penalty. For the rest split first at the initial hit of $a$ at time $s$. Its density before hitting zero is
$$
                  h_s(x)=-\tfrac12\partial_y p_s^a(x,a).
$$
For instance the probability of exit through $a$ by time $s$ is $x/a-\int_0^a(y/a)p_s^a(x,y)\,dy$ by the Markov property and the linear hitting probability. Differentiate using the heat equation. Reverse the remaining segment from $a$ to $x$, with the penalty measure reflected in time. Splitting this reversed bridge at its first hit of $a$ gives the second density $h_{1-t}(x)$. The remaining transition from $a$ to $a$ is exactly $(2\pi u)^{-1/2}B_\mu(s,t)$. These are ordinary first-hitting decompositions of endpoint densities. A bridge ending at $a$ from strictly below hits $a$ strictly before its end almost surely, since in reverse time a Brownian path started at $a$ oscillates about $a$ immediately. Penalties at the cutting points vanish.

Divide by the half-line killed density $(1-e^{-2x^2})/\sqrt{2\pi}$ and send $x\downarrow0$. The resulting bridge is the positive bridge limit defining the excursion. Its maximum has no atom at $a$ or $b$, and by Fubini the times when its value equals $a$ have zero $\mu$-mass almost surely. These facts justify taking limits of the bounded path functionals. The ratio $h_s(x)/x$ converges to $H(s)$ and stays uniformly bounded for $0<s\le1$ and $0<x<a/2$. Indeed in the reflected Gaussian series for $p_s^a$, the mixed spatial derivative at boundary $a$ and starting position in $[0,a/2]$ has all image distances at least $a/2$. Gaussian decay dominates any power of $s^{-1}$ near zero and the image series is uniformly summable there. Use $h_s(0)=0$. This also proves the claimed continuity at zero and allows dominated convergence in the integral, giving (2).

## 3. The short bridge integral

Write $U=\int_0^1\mathbf1_{\{Y_v>0\}}\,dv$. Then $U$ is uniform on $[0,1]$. Indeed, on a grid of $N$ equal steps the bridge increments are exchangeable and sum to zero. Its $N$ starting positions of grid steps are distinct almost surely. Cyclically shifting the increments puts each such position at the origin once, giving every count from zero through $N-1$ of grid positions strictly above the origin once. The empirical occupation fraction tends to $U$ because the zero set has zero Lebesgue measure almost surely. This proves the identity and yields
$$
  F(z)=\mathbb E e^{-zU}=\frac{1-e^{-z}}z,\quad F(0)=1,\qquad
  \int_0^\infty\frac{F(\mathrm e qv)}{\sqrt{2\pi v}}\,dv
                         =\sqrt{2/\mathrm e}\ q^{-1/2}               \tag{3}
$$
for $q>0$, by integrating first in $v$ and using $\mathbb E U^{-1/2}=2$. The integral diverges for $q=0$.

For a continuous probability density $\rho$ bounded away from zero, take $d\mu=\lambda\rho(t)dt$ and substitute $u=v/\lambda$ in (2). For fixed $s,v$ in the interior the bridge stays below $b$ and above zero with probability tending to one. The penalty tends to $\mathrm e v\rho(s)U$ in the exponent with negative sign. The integrand after multiplication by $\sqrt\lambda$ is bounded by a constant times $v^{-1/2}F(\mathrm e v\min\rho)$, integrable by (3). Thus
$$
 \lim_{\lambda\to\infty}\sqrt\lambda[J(\lambda\rho\,dt)-Q(a)]
       =C\sqrt{2/\mathrm e}\int_0^1 w(s)\rho(s)^{-1/2}\,ds.         \tag{4}
$$

## 4. A lower bound allowing arbitrary concentrations

Take any sequence of placements of masses $\lambda\to\infty$ such that $\mu/\lambda\Rightarrow\nu$. Let $\rho$ denote the density of its absolutely continuous part. We prove that the liminf of the scaled difference is at least the right side of (4), allowing infinity.

Take a finite partition with no interior division point charged by $\nu$. For one closed cell $I$ of length $d$, use just intervals $[s,s+u]\subset I$, with $0<u<d$. Put $w_I=(\min_I H(s))(\min_I H(1-s))$. Conditional on a fixed bridge shape $Y$, average over the admissible $s$. For each placement position $r$, the length of shifts $s$ for which $r\in[s,s+u]$ and $Y_{(r-s)/u}>0$ is at most $uU$. Hence the average unscaled integral in the exponential is at most $uU\mu(I)/(d-u)$. Convexity of the exponential gives
$$
 \int_{[s,s+u]\subset I} B_\mu(s,s+u)\,ds
 \ \ge\ (d-u)\,\mathbb E\left[\mathbf1_{\{0<a+\sqrt u\,Y<b\}}
               \exp\left(-\frac{\mathrm e u U\mu(I)}{d-u}\right)\right].
$$
The bridge confinement event here concerns its entire path and is independent of the choice of $s$. With $u=v/\lambda$ the right side tends to $d F(\mathrm e v\nu(I)/d)$. Retain cells strictly inside $(0,1)$, apply Fatou's lemma to the nonnegative integrals in $v$ and sum. Equation (3) gives the liminf bound
$$
             C\sqrt{2/\mathrm e}\sum_I d w_I(\nu(I)/d)^{-1/2}.
$$
Take partitions of mesh tending to zero, still avoiding atoms at interior cuts. At Lebesgue almost every interior point the enclosing cell average $\nu(I)/d$ tends to $\rho$ by differentiation of measures. This holds for arbitrary intervals containing the point, by comparison with a centered interval of twice the length. A second application of Fatou's lemma to the corresponding step functions gives the asserted lower bound.

## 5. Optimization and gaps

Hölder's inequality gives
$$
 Z=\int (w\rho^{-1/2})^{2/3}\rho^{1/3}\,dt
       \le\left(\int w\rho^{-1/2}\,dt\right)^{2/3}
            \left(\int\rho\,dt\right)^{1/3}.
$$
We may assume the first integral on the right is finite, so $\rho>0$ almost everywhere. The least possible limiting integral is $Z^{3/2}$, with equality only if the whole mass is absolutely continuous and $\rho=w^{2/3}/Z$. For the matching upper bound in (4) take normalized densities proportional to $w^{2/3}+\epsilon$ and then let $\epsilon\downarrow0$. Dominated convergence applies since $w/(w^{2/3}+\epsilon)^{1/2}\le w^{2/3}$. Compactness and the lower bound identify every subsequential limit of the normalized optimizers. This proves (1).

Finally, for a mass-free interval of length $d$ inside a fixed compact subinterval of $(0,1)$, restrict (2) to pairs entirely in this interval. The two hitting factors are bounded below. The bridge confinement probability without penalties is bounded away from zero uniformly for $u\le1$ by the positive probability of a unit bridge staying in a small neighborhood of zero. Integrating $(t-s)^{-1/2}$ gives a lower bound $c d^{3/2}$ on the excess above $Q(a)$. Equation (1) now gives $d=O(\lambda^{-1/3})$.

The ordinary unweighted occupation law has classical treatments, including [Jansons (1997)](https://doi.org/10.1214/ECP.v2-984). The [positive bridge representation](https://www.stat.berkeley.edu/users/aldous/205B/pitman_yor_guide_bm.pdf) and the uniform occupation fraction are standard. The proposed result here concerns optimization over arbitrary finite placement measures under an upper barrier. Neither the derivation nor a limited literature search establishes priority.

## 6. Where the support begins

Let $u_\lambda=\min\operatorname{supp}\mu_\lambda$. Symmetry gives the opposite endpoint $1-u_\lambda$. For fixed $0<a<b$,
$$
              \frac{a^2}{u_\lambda}=3\log\lambda+O(\log\log\lambda).
                                                                    \tag{5}
$$
The edge thus approaches zero on a logarithmic scale even though the optimal excess decays as a power.

Write $V(\lambda)=J(\mu_\lambda)$, $k_\lambda=\max K_{\mu_\lambda}$ and $A_\infty=C\sqrt{2/\mathrm e}\,Z^{3/2}$. By convexity and the first variation, for any $r>0$ we have
$$
             V(r)\ge V(\lambda)-\mathrm e k_\lambda(r-\lambda).
$$
Indeed integrating $K_{\mu_\lambda}$ against $\mu_\lambda$ gives $\lambda k_\lambda$ by optimality, and its integral against any other placement is at most that placement's mass times $k_\lambda$. Apply the inequality with $r=(1\pm\epsilon)\lambda$, use (1) at fixed $0<\epsilon<1$, and send $\epsilon$ to zero. The two secant bounds give $k_\lambda\sim A_\infty\lambda^{-3/2}/(2\mathrm e)$.

By (1) the point $u=u_\lambda$ tends to zero. For small $u$ we claim
$$
         c_1 u^{1/2} e^{-a^2/(2u)}
             \le k_\lambda\le c_2 u^{-1/2} e^{-a^2/(2u)} .
$$
For the upper bound use $k_\lambda=K_{\mu_\lambda}(u)\le K_0(u)$, integrate the half-line entrance bound $C' y u^{-3/2}e^{-y^2/(2u)}$ over $y>a$ and use a bounded final entrance factor.

For the lower bound evaluate $K_{\mu_\lambda}$ at $t=u-u^2$. Keep just excursions staying below $b$ with value $y\in[a+u,a+2u]$ at $t$, value $z\in[a-2u,a-u]$ at $u$, and staying below $a$ from $u$ on. The penalty is identically zero. Their density in $y,z$ is
$$
                    C l_t^b(y) p^b_{u^2}(y,z) l^a_{1-u}(z).
$$
The first factor after $C$ is bounded below by a positive constant times $u^{-3/2}e^{-a^2/(2u)}$, since $y^2/t=a^2/u+O(1)$ and the upper-boundary images in the half-line formula are exponentially smaller. The middle factor is at least a positive constant times $u^{-1}$ by the Gaussian kernel and reflection away from both boundaries. The last factor is at least a positive constant times $u$ by the strictly positive inward derivative $2H(1-u)$. The two integration intervals give area $u^2$. This yields the claimed lower bound.

Taking logs gives $a^2/u=3\log\lambda+O(1+|\log u|)$. Since $u\to0$, first absorb $|\log u|=o(1/u)$ to obtain $1/u\sim3\log\lambda/a^2$, then substitute this back to get (5).
