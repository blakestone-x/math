# Supplement. Which separations can Lorentzian geometry reproduce?

Let $P_n$ be $n$ independent uniform points in $(0,1)^k$ ordered by strict increase in every coordinate, equivalently the intersection of $k$ independent uniform rankings. For $x<y$ let $h(x,y)$ be the maximal number of links on a chain from $x$ to $y$. Write $F(x,y)=(\prod_j(y_j-x_j))^{1/k}$. A pair passes a test of distortion $D\ge1$ at common scale $s>0$ if its images are in forward chronological order and their Lorentzian time separation $\tau$ satisfies

$$
s\,h(x,y)\le \tau(f(x),f(y))\le Ds\,h(x,y).
$$

Thus $D$ is the ratio of the upper and lower factors. We impose no condition on incomparable pairs. The map, scale and flat target dimension may depend on the sample. All probability statements below are for fixed $k$ as $n\to\infty$.

## One inequality used twice

In Minkowski space use the sign convention $Q(v)=v_0^2-\|\mathbf v\|^2$. For chronologically ordered images $A\ll B\ll C\ll E$, expanding squares gives

$$
\tau(A,E)^2+\tau(B,C)^2-\tau(A,C)^2-\tau(B,E)^2
=2\langle B-A,E-C\rangle\ge0,
$$

because the two vectors are future timelike. Take markers $p_i,q_i$, $0\le i<m$, with $p_0<p_i<q_{i-1}<q_i$ for $1\le i<m$. Require the three successive pairs of every quadruple to pass, along with the $m$ pairs $(p_i,q_i)$ and the outer pair $(p_0,q_{m-1})$. Applying the inequality to each quadruple and summing cancels intermediate terms involving $p_0$. Substituting the bounds and canceling $s^2$ gives the necessary condition

$$
\sum_{i=0}^{m-1}h(p_i,q_i)^2
\le D^2\left[h(p_0,q_{m-1})^2+
\sum_{i=1}^{m-1}h(p_i,q_{i-1})^2\right]. \tag{1}
$$

## Macroscopic pairs in dimension $k\ge3$

**Claim.** For every finite $D$ there exist $a,b>0$ depending only on $k,D$ such that, with probability tending to one, every map into every finite-dimensional Minkowski space at every scale fails on at least $bn^2$ pairs with $h\ge a n^{1/k}$.

**Proof.** Fix $\varepsilon=1/5$, $\delta=m^{-k}$ and write $\mathbf1$ for the all-ones vector of length $k-1$. Take

$$
p_i=\left(\frac{i/m}{1+\delta},\frac{\varepsilon i}{m}\mathbf1\right),
\qquad
q_i=\left(\frac{(i+1)/m+\delta}{1+\delta},
(1-\varepsilon+\varepsilon(i+1)/m)\mathbf1\right).
$$

All required comparisons are strict. Replacing $h$ by $F$ in (1), the left side is at least $[(1-\varepsilon)^{k-1}/2]^{2/k}m^{1-2/k}$. The bracket on the right is at most $1+m\delta^{2/k}=1+1/m$. Choose $m$ large enough for a strict violation, then keep it fixed. A common translation and positive uniform contraction put all markers inside the open cube while preserving the violation.

For any fixed axis-aligned box of positive volume $V$, its longest chain cardinality divided by $n^{1/k}$ converges in probability to $c_k V^{1/k}$ for a constant $c_k>0$. This follows by conditioning on its binomial count, rescaling the box and applying [Bollobás and Winkler (1988)](https://doi.org/10.1090/S0002-9939-1988-0943043-6). Enclose each marker in a small disjoint open box. For each required pair all choices of representatives remain ordered. Their interval contains the fixed box from the upper corner of the lower neighborhood to the lower corner of the upper neighborhood, and lies inside the corresponding outer box. The inner chain cardinality bounds interval height below, the outer cardinality bounds it above. Boundary ties have probability zero.

As neighborhood widths decrease, both limiting bounds tend to $c_k F$ at that marker pair. By strict slack, choose fixed widths so that even the inner limits on the left of (1) and outer limits on the right violate (1), and all inner limits are positive. Simultaneous convergence for finitely many boxes gives this violation for every representative tuple with high probability, with every required height at least $a n^{1/k}$ for some $a>0$. Also each neighborhood then contains at least $\rho n$ points for a fixed $\rho>0$, with high probability.

On that sample, fix any candidate map and scale. Select one representative uniformly and independently per neighborhood. Every tuple fails at least one of the $J\le4m-2$ required pairs. By a union bound, one neighborhood pair has failure probability at least $1/J$, giving at least $\rho^2n^2/J$ distinct failures. The sample event was defined without reference to the candidate. This proves the simultaneous claim. The constants may be extremely small.

## All pairs, including microscopic intervals, for $k\ge2$

**Claim.** With probability tending to one, any map passing on every comparable pair must have $D=\Omega_k((\log n/\log\log n)^{1/4})$, even for $k=2$.

**Proof.** Start in two coordinates with the same markers and $0<\delta<1/m$. For each $i$ place an increasing chain of $m$ new points in the horizontal band

$$
\frac{i/m+\delta}{1+\delta}<x<\frac{(i+1)/m}{1+\delta}.
$$

Use disjoint vertical bands strictly inside $(\varepsilon,1-\varepsilon)$ in *decreasing* order as $i$ increases. Thus different added chains are mutually incomparable. Use no other points. Each $(p_i,q_i)$ has height at least $m+1$. Each $(p_i,q_{i-1})$ is a link since the horizontal gap contains no point. The outer interval has at most $3m$ points on any chain, because it can use only one added chain and the $2m$ markers. By (1),

$$
D^2\ge\frac{m(m+1)^2}{(3m-1)^2+m-1}\ge m/9 .
$$

This pattern has $N=m^2+2m$ events with distinct ranks in each coordinate. Copy the first ordering into each additional coordinate to realize it in any $k\ge2$.

Poissonize by taking a Poisson number of uniform points of mean $n$. Partition the unit cube into $n$ equal-volume axis-aligned strips. Counts are independent Poisson variables of mean one. A strip has exactly $N$ points with the prescribed $k-1$ coordinate rankings relative to the first with probability $e^{-1}(N!)^{-k}$. Such a strip is order-convex, so outside points cannot change these interval heights. Set $m=\lfloor\sqrt{c\log n/\log\log n}\rfloor$ with $0<c<1/k$. Stirling's formula gives $\log(N!)=(c+o(1))\log n$. The probability of missing the pattern in every strip is at most $\exp[-n^{1-kc+o(1)}]$. Conditioning the total on exactly $n$ points costs a factor $O(\sqrt n)$ in this failure bound. It still tends to zero.

For $k=2$, $F^2=\Delta x_1\Delta x_2$ is exactly squared Minkowski separation in null coordinates. The obstruction here uses rare, small intervals. It is compatible with the fixed-box continuum law.

## Continuum obstruction in curved spacetime

**Claim.** On any nonempty open box in $\mathbb R^k$, $k\ge3$, there is no map to a smooth, second-countable, time-oriented, strongly causal Lorentzian manifold satisfying, for every strictly coordinatewise ordered pair $x<y$,

$$
f(x)\ll f(y),\qquad
sF(x,y)\le\tau(f(x),f(y))\le DsF(x,y)
$$

for fixed $s>0$ and finite $D$. Here $\ll$ means connected by a future timelike curve and $\tau$ is the supremum of proper lengths over future causal curves between the endpoints. Continuity of $f$ is unnecessary.

**Proof.** Cover the target by countably many open causally convex neighborhoods $U$, each with compact closure in a convex normal neighborhood $V$, such that the length in an auxiliary Riemannian metric of any future causal curve contained in $U$ is bounded by a constant $C_U$. Causal convexity means that a causal curve with endpoints in $U$ stays in $U$. Such neighborhoods exist by strong causality and local cone bounds, and second countability gives a countable subcover. See [Minguzzi (2019), Theorems 1.35, 2.4 and 2.9](https://link.springer.com/article/10.1007/s41114-019-0019-x).

An uncountable strictly increasing diagonal segment in the source has two distinct points whose images lie in the same $U$. Every point strictly between them coordinatewise maps into $U$ by concatenation of timelike curves and causal convexity. For timelike related $P,Q\in U$, with timelike-positive metric convention,

$$
\tau(P,Q)^2=W(P,Q)=g_P(\exp_P^{-1}Q,\exp_P^{-1}Q).
$$

Indeed all competing curves stay in $U\subset V$, and the unique local geodesic maximizes their lengths. The signed function $W$ is smooth on $V\times V$, so its second-variable differential has norm at most $L$ on $\overline U\times\overline U$ in the auxiliary metric.

Fit the preceding markers into this smaller source box by one fixed contraction and translation for all $m$. Denote their images by $P_i,Q_i$. Join successive $Q_i$ by future timelike curves in $U$. Their concatenation has auxiliary length at most $C_U$. Integrating the second-variable derivative with $P_i$ held fixed along each segment yields

$$
\sum_{i=0}^{m-1}\tau(P_i,Q_i)^2
\le \tau(P_0,Q_0)^2+
\sum_{i=1}^{m-1}\tau(P_i,Q_{i-1})^2+LC_U .
$$

The upper distortion bound keeps the right side bounded independently of $m$. The lower bound makes the left side grow at least as a positive constant times $m^{1-2/k}$. This is impossible. This continuum argument supplies no uniform chart bounds for a sequence of varying curved targets.

## Relation to the literature

[Felsner, Fishburn and Trotter (1999)](https://doi.org/10.1016/S0012-365X(98)00314-8) established a different obstruction involving faithful representation of a finite three-dimensional order by inclusion of balls. In Minkowski coordinates a point corresponds to a ball with spatial center and time coordinate as radius after a common shift. Faithful order representation also constrains incomparable pairs. The estimates here test only forward comparable pairs and their quantitative separations. They are derived here without a claim of priority.
