# One prescribed resonance can preserve every current ratio

**Proposed exact realization theorem.** Fix finitely many Fermi terminals with positive temperatures and positive integer mode counts. Fix any point $\zeta=a-i\gamma$ in the lower half-plane, without looking at the design. Permit arbitrary measurable, lossless scattering of those modes on the complete real energy line. In the reciprocal model the total transmission probabilities between terminals are symmetric. In the directional model this restriction is absent.

Write $m$ for the vector of all outgoing integrated particle and energy currents of any such design. For **every** $0<\epsilon<1$ there exists a rational inner scattering matrix on those very modes whose vector of currents is **exactly**
$$
                         (1-\epsilon)m .                            \tag{1}
$$
All poles lie at $\zeta$. In the reciprocal case the amplitudes themselves can be chosen symmetric, and even the [reciprocal capacity relaxation](../2026-12-19-current-projection/README.md) is allowed as input. In the directional case the input may equally be a doubly stochastic mode routing.

As $\epsilon\downarrow0$ the determinant degree is $O(1/\epsilon)$, with constants depending on the fixed target, states, modes and prescribed point. Peak proper delay is also $O(1/\epsilon)$. For the reciprocal model neither order can be reduced in general for a fixed location. The [directional theorem](directional-prescribed.md) improves both orders to the inverse square root of the loss. In particular every power supremum at fixed or lower-bounded efficiency and an upper heat budget is unchanged under the one-location restriction. Exact positive heat is a different constraint, addressed below.

The result uses the entire real energy axis. No auxiliary modes, equilibrium reservoirs, changes of voltage or temperature, or approximate balance equations enter (1). Pole multiplicity and sensitivity are unrestricted. This is a mathematical synthesis result, with no claim of small finite cost or tolerance to splitting a repeated pole.

## 1. The moment body

For $f_i(E)=(1+\exp(\beta_i(E-\mu_i)))^{-1}$ take a permutation of the incoming modes onto outgoing modes. Each row at terminal $i$ contributes $f_i-f_j$ to its particle current when fed from terminal $j$. Sum rows at each terminal and multiply by $1,E$ to make the moment integrand $F_p(E)$ for permutation $p$. Reflections give zero. In the reciprocal model use only disjoint swaps and reflections, by the cited current projection. In the directional model the squared moduli of a unitary form a doubly stochastic matrix. The Birkhoff–von Neumann theorem gives a mixture of permutations, and the usual subtraction algorithm with a fixed tie rule makes it measurable.

Let $K$ be the set of integrals obtained by measurable mixtures of the finite list of permutations. It is compact and convex by weak-star compactness of bounded mixture weights and integrability of the $F_p$. We always take interior and boundary relative to the linear span of $K$. All moments sum to zero across terminals in each of their two coordinates.

Every point in $K$ has a realization as a finite sequence of permutation intervals. For clarity here is an argument covering both models. Fix distinct constants $c_p$ and write
$$
 H_p(E)=\frac{c_p\exp(\tau E)}{\prod_i(1+\exp(\beta_i(E-\mu_i)))}
$$
where $\tau$ lies strictly between zero and $\sum_i\beta_i$ and avoids all subset sums. For an interior target maximize the integral of $H$ over the fiber of mixtures giving that target. The optimal value as a function of the target is concave and finite, hence admits a supporting affine majorant there. Subtract its linear part $\lambda\cdot F_p$ from $H_p$. An optimal mixture must now maximize this adjusted score pointwise almost everywhere.

Any two adjusted scores tie at only boundedly many real energies, uniformly in $\lambda$. Multiply by the common denominator. A nonzero multiple of $\exp(\tau E)$ remains, plus finitely many exponentials with subset-sum exponents and affine coefficients. Combine equal exponents first. The sum has at most the sum of the degrees plus one per nonzero term, less one, real zeros. Divide by the lowest exponential, differentiate one more time than that polynomial's degree and apply Rolle's theorem inductively. Thus only a bounded number of changes is possible. For a boundary point pass to approaching interior targets, keeping the pattern sequence fixed on a subsequence and taking limits of endpoints in the extended real line. Dominated convergence gives the prescribed target. See also the [sharper reciprocal count](../2026-12-19-current-projection/switches.md).

## 2. Removing degeneracies without moving any state

A difficulty is that $(1-\epsilon)m$ need not belong to the relative interior of the full $K$. Multiplying by a positive number smaller than one escapes all boundary faces **except** ones also containing zero. We show how to remove these obstructions by splitting the terminals into independent groups.

Suppose $m/2$ lies on the relative boundary. A proper supporting linear functional at that point also attains its maximum at zero and at $m$ by convexity. It assigns each terminal an affine price $p_i(E)$ for its particle current, with all modes of that terminal sharing that price. The maximum integrated reward is zero. In particular every individual swap has nonpositive pointwise reward almost everywhere, since otherwise it alone could be used on a positive-reward set. Thus
$$
                       (p_i-p_j)(f_i-f_j)\le0 .                     \tag{2}
$$
An attaining permutation has zero total reward almost everywhere.

Group the terminals by identical affine prices. Except at finitely many energies different groups have distinct prices. In the reciprocal case every active swap between groups must have zero reward and hence equal occupations. Replace it by reflections. In the directional case order the groups by decreasing price at that energy. The original occupations are nondecreasing across groups by (2). In an attaining permutation the occupations fed into the rows are also nondecreasing across groups, since a strict inversion could be exchanged to reduce the total incoming price-weighted occupation and increase the reward. Each group therefore receives exactly its original multiset of occupations, including multiplicities of tied values. Reassign identical incoming occupations to sources within the receiving group. The individual row currents are preserved. The choices are measurable by fixed finite tie rules.

Thus $m$ is attainable in the product of the smaller group problems. The split is proper since a single common price would vanish on the span by conservation. Repeat inside each group where needed. There are finitely many terminals. At termination $m/2$ lies in the relative interior of the resulting product body $K'$ and $0,m\in K'$. In particular the entire open segment from zero to $m$ is there by convexity. A zero-dimensional factor may simply reflect.

## 3. A continuous selector with a controlled moment error

We first prove exact realization of every point in the relative interior of a product body by rational scattering within its groups. For the quantitative claim, apply this construction around $m/2$ and mix with $m$ as follows. Choose a full-dimensional simplex within $K'$ containing $m/2$ in its relative interior. Its vertices and $m$ have finite permutation realizations by Section 1. Choose a closed ball $B$ of fixed radius $\rho>0$ about $m/2$ strictly inside the simplex in its affine span. A point $y\in B$ has continuous strictly positive barycentric weights. For $0<\epsilon<1/2$ use these weights with total mass $2\epsilon$, leaving the remaining mass on $m$. The desired average moment is
$$
             (1-2\epsilon)m+2\epsilon y .                            \tag{3}
$$
For an arbitrary interior target, center the simplex and ball on that target and simply use the weights with total mass one. The same proof then works with no base term, covering in particular the rest of (1).

Use the circle coordinate $z=(E-\bar\zeta)/(E-\zeta)=e^{i\theta}$ with $dE/d\theta=((E-a)^2+\gamma^2)/(2\gamma)$. Each $F_p$ including the change of measure is Lipschitz on the circle. Indeed Fermi differences and their derivatives decay exponentially at both ends, so even after multiplication by polynomial factors the value and derivative extend by zero at infinity.

Partition the circle into cells of maximum length $h$ refining the fixed permutation intervals of all vertices and the base. In each cell route the listed patterns consecutively for the fractions of arc length prescribed above. The boundaries depend continuously on $y$. The resulting moment differs from (3) by at most $C\epsilon h$ uniformly. Subtract the base pattern throughout the cell. Each other pattern contributes a difference on a subinterval of its prescribed length, versus its weighted average on the entire cell. Their discrepancy is bounded by the oscillation of the difference over the cell times the subinterval length. Sum the lengths of the non-base fractions and then sum the cells. For the qualitative interior assertion use $Ch$ instead. Choose $h$ sufficiently small once and for all, so in the quantitative argument this error is at most $\rho\epsilon/2$.

## 4. Rational gates and exact correction

Choose a fixed finite list of two-mode gates. In the reciprocal case include each possible swap once and activate precisely the disjoint swaps that are present. In the directional case fix a transposition factorization of each possible permutation and concatenate those lists, activating only the list of the desired permutation. Omit gates that are never used. The number of jumps of every activation indicator is bounded independently of $y,\epsilon$. Each indicator is constant or has both values on sets of positive length throughout the ball for fixed $\epsilon$, since the simplex weights are strictly positive.

Convolve the indicators on the circle with the nonnegative kernel of mass one proportional to
$$
 \left|\frac{\sin(N\theta/2)}{N\sin(\theta/2)}\right|^{12}.
$$
Its normalizing divisor is at least $c/N$ by restricting to $|\theta|\le1/N$. At circular distance $r$ from the nearest jump the error of the smoothed indicator $F$ is at most $C(1+Nr)^{-11}$, by integrating the kernel tail. Thus the **square root** of the error has integral at most $C/N$. For nonconstant gates $0<F<1$ everywhere.

For each gate take $\phi=\pi/4$ in the reciprocal case and $\phi=\pi/2$ in the directional case. Put
$$
 a_0=1-(1-\cos\phi)F,\quad b_0=F\sin\phi,\quad
 c_0^2+d_0^2=1-a_0^2-b_0^2=2(1-\cos\phi)F(1-F).
$$
Use real rational $c_0,d_0$ as in the [spectral completion](../2026-12-19-locations/locations.md). Explicitly $F$ has denominator $Q=((E-\zeta)(E-\bar\zeta))^s$ for $s=6(N-1)$. For a nonconstant gate the last expression times $Q^2$ is a polynomial strictly positive on the real line with positive leading coefficient at degree $4s$ because the value at infinity is positive. Factor it by taking all lower half-plane roots with multiplicities and the positive square root of the leading coefficient. The real and imaginary parts of the resulting factor divided by $Q$ give $c_0,d_0$. These coefficients vary continuously on the ball by continuity of separated multisets of roots. Use zero for both in constant gates.

Insert $a_0I+i(b_0 X+c_0Y+d_0Z)$ on the selected modes with the standard Pauli matrices $X,Y,Z$ and use the identity elsewhere inside that group. This block is unitary with determinant one. Multiply the whole group matrix by $z^s$ to clear upper half-plane poles. The result is analytic and contractive above the line by the maximum principle, with determinant $z^{s b}$ for a group of $b$ modes. Only the prescribed lower pole occurs. Constants may also be implemented directly.

Take the ordered product $U$ of the gates. Use $S=U$ directionally and $S=UU^{\mathsf T}$ reciprocally. Apart from common phases, the individual gates are within a constant times the square root of the indicator error in operator norm of identity or $\exp(i\phi X)$. For the reciprocal case active ideal gates are disjoint, so transposition and multiplication give the intended swaps up to phases. In the directional case $\exp(i\pi X/2)=i X$ already does so. Telescoping products and using the bounded moment weights gives a further error $O(1/N)$ in the vector of integrated currents.

The final product acts within each group and is admissible, so its currents belong to $K'$. The moment error $e(y)$ relative to (3) lies in the span of $K'$. It varies continuously with $y$ by the construction and dominated convergence. Take $N=\lceil C'/\epsilon\rceil$ with $C'$ sufficiently large. Then $\|e(y)\|\le\rho\epsilon$. The map $y\mapsto m/2-e(y)/(2\epsilon)$ sends the closed ball into itself. Brouwer gives a fixed point, which proves (1) exactly. For the qualitative interior claim use the center minus the error, taking $N$ sufficiently large. As $\epsilon\downarrow0$ the determinant degree is $O(N)$ since the mode and gate counts are fixed.

The Hermitian matrix $-iS^\dagger S'$ is positive semidefinite on the real axis by differentiating contractivity vertically. Its trace is the angular derivative of the determinant, equal to $2d\gamma/((E-a)^2+\gamma^2)$ for determinant degree $d$. This bounds every proper delay by $2d/\gamma$.

## 5. Heat constraints and endpoint caveats

Particle and energy balances at every floating reservoir are homogeneous. At fixed states and bias power and heat are linear in $m$. Thus (1) preserves both exact balances and any positive-heat efficiency, meeting every previously valid upper heat cap. If the cap must be attained **exactly**, the following sufficient condition holds. Suppose a balanced design at the same states and modes has heat strictly larger than the prescribed positive heat $q$. Scale that design's moment vector down to $q$ and suppose this point is in the relative interior of the original $K$. Then every balanced design at heat $q$ can be approached with exact heat and exact balances at the prescribed pole. Indeed mix the interior point with the desired design with arbitrarily small positive weight on the former. This stays in the interior with the required equalities. The quantitative simplex argument gives degree $O(1/\epsilon)$ for absolute power error $\epsilon$ by putting weight proportional to $\epsilon$ on the ball around that interior point.

A simple way to ensure the interior condition is to take noncollinear terminal signatures $( -\beta_i\mu_i,\beta_i )$ and a nonzero higher-heat target. In (2), for distinct signatures the price difference must be a nonnegative multiple of the difference of logits. This holds for parallel lines as well since any admissible affine price gap then has fixed sign on the entire real axis. For a noncollinear triple the multiples are equal by comparing two independent sides. Every other signature forms a noncollinear triangle with two of those three, forcing the same multiple even for duplicates. Thus the only proper supporting price at zero is a positive multiple of the logit vector up to a common affine term. Every nonzero moment vector gives strictly negative reward at that price. Indeed discounting exchanges of equal occupations, each reciprocal swap strictly decreases the reward, and directionally the sorting argument in Section 2 gives the same strictness. Hence every open segment from zero to a nonzero attainable vector lies in the original relative interior.

In contrast, even without probes a two-lead heat maximum at fixed positive bias can require a discontinuous indicator. With $T_H=2,T_C=1,\mu_H=0,\mu_C=1$, the hot heat integrand is $E(f_H-f_C)$ times the transmission. Maximizing it requires transmission one on $E<0$ and $E>2$ and zero on $0<E<2$ almost everywhere. A rational matrix cannot realize this endpoint. This example concerns the heat functional alone.

## 6. A sharp order obstruction with three terminals

Take three one-mode terminals $H,A,B$ at unit temperature, with chemical potentials $\log3,-\log3,0$ respectively. Assign particle prices $1,0,-1$ and no energy prices. In the reciprocal problem write $X=T_{HA}$, $Y=T_{HB}$ and $Z=T_{AB}$. The reward is
$$
 R=X(f_H-f_A)+2Y(f_H-f_B)+Z(f_A-f_B).
$$
Here $f_A<f_B<f_H$ everywhere, so the optimum $R_*$ is the larger of the first two coefficients since $X+Y\le1$. Choose a maximizing swap at each energy and take its full vector as $m$. At zero the two positive coefficients are $1/2$, with derivatives $0,1/8$ respectively. Thus $X=1$ is prescribed immediately to the left and $Y=1$ to the right.

With (1), integrated reward loss is precisely $\epsilon\int R_*$. In a fixed small neighborhood of zero,
$$
 R_*-R\ge c(1-X-Y+Z),\qquad XY\le4Z .
$$
The second inequality follows by orthogonality of rows $A,B$ separating the common column $H$. Whenever $1/4\le X\le3/4$, the right hand side of the first inequality is bounded below by a positive constant. Indeed either $Y<1/8$ or $Z\ge1/128$.

On smaller closed intervals on opposite sides, each winning coefficient exceeds the other by a fixed positive amount. For small loss there must be points with $X>3/4$ on the left and $X<1/4$ on the right. The portion in between where $X$ is in the middle range therefore has length $O(\epsilon)$ but contains a full continuous transition from $3/4$ to $1/4$. Hence $\sup |X'|\gtrsim1/\epsilon$. As $|X'|\le2\|S'\|$, this forces peak proper delay of order at least $1/\epsilon$, even allowing arbitrary locations. At a fixed prescribed location the trace bound in Section 4 also forces $d\gtrsim1/\epsilon$. This proves worst-case sharpness of both orders in the reciprocal model. The example is a statement about moment synthesis. It imposes no floating-reservoir balance conditions.

The three-terminal obstruction uses unitarity during a competition for a shared mode. A convex average of the two swaps could have $X=Y=1/2$ and $Z=0$ at the tie. It would evade the second inequality. This is why projection at a single energy is useful for designing the target and insufficient for proving a cost bound for smooth realizations.
