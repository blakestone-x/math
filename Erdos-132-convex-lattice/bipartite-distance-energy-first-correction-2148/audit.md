# Independent mathematical audit: the secondary bipartite energy term

**Verdict: PASS**, exact theorem.md SHA-256
1ed67119e75aec7162403c42837c6d2fd5104d6622bbde7cee84e934481d425a.
This is an internal nonauthor check, not a novelty, external peer-review or formal-verification claim. Counts are ordered, positive lengths only, with possible overlap of the two site sets.

## Upper estimate and stability

I checked the [2142 dependency](https://github.com/blakestone-x/math/blob/45ef424156b4502b5909a17960ab08f8ad354cc9/Erdos-132-convex-lattice/bipartite-distance-energy-exceptional-mass-2142/theorem.md) directly for applicability. In particular its exceptional counts are not merely a small total: the selection has no repeated target across **all** bins. For the incidence constant $C$ as in the proof, $C m^{3/2}\log(2m)\le \sqrt n/10$ on the proposed range. Thus $E\ge n^2$ gives $\sum e_d^2\ge .9n^2$; since $\sum e_d\le n$, one radius covers at least $.9n$ targets.

For that union, let $M=m(m-1)$, $s$ its population and $q$ its excess radius incidences. Pairwise intersections give $q\le M$. By expanding the proposed majorant, its exact deficit from $U_m(s)$ is
\[
      U_m(s)-[(s+q)^2+2M((m-1)s-q)]=(M-q)(2s-(M-q)).
\]
This is nonnegative since $s>M$; a positive shortfall costs at least $2s-1$. The profile count may duplicate an incidence when a target is on more than one circle; this can only enlarge the upper estimate. When $m\ge3$ and $q=M$, equality throughout the intersection count forces all pair intersections selected, all transverse, none on a third circle. At such a target the third pin either loses a zero pair or gives a nonempty positive bin with an unavoidable duplication, and hence size below $2M$. In either case the energy bound is strict.

For $y=n-s$ off the union, the remainder in 2142 is at most $.1ny$ if $y\ge m$; for $0<y<m$ the trivial bound $m^2y^2\le m^3y$ suffices. The cross term omits the main radius and costs at most $4Mmy\le .04ny$. Since $y\le .1n$, the total off-union increase is at most $.24ny$, whereas $U_m(n)-U_m(s)\ge1.9ny$. The weaker debit $ny$ used in the theorem is safe, including $y=0$.

For fixed $m$ and $o(n)$ slack this forces $y=0,q=M$ eventually. The sum of bin slacks $r_d(2M-r_d)$ off the main radius bounds even the total incidence mass in nonfull bins. Each full bin uses both solutions of every ordered distinct-pin profile with no duplicates. Removing the exceptional $O_m(1)$ intersections and overlaps leaves each ordinary target contributing exactly $m-1$ off-radius incidences. Thus each circle has $n/m+o(n)$ targets. This argument does not pretend the unfilled bins are eventually empty.

For two pins the integer losses just checked dominate the residue loss at most four. With $q=2,y=0$ the off-main capacity is four, the total at most $n-2$. Filling bins greedily gives the stated residue. With pin spacing one and main radius two, each auxiliary radius in $(1,3)$ different from two supplies two transverse solutions in each direction, disjoint both from the main intersections and from every other such radius. This realizes each residue, including zero.

## Uniform lower estimate

The coefficient of $\sqrt2$ distinguishes signed slopes, and at fixed slope the half-open offset rows do not overlap. A signed map of multiplier $a$ moves the slope to $v'=av$ and the integer coordinate to $j+Ba^2/(2v')$. The latter is integral at surviving slopes because $|v'|\mid H$, including negative signs. The excluded slope fraction is at most $\log|a|/(k\log m)$ and the integer-row loss at most $1/(2k)$. The $1-2/k$ lower fraction is uniform, with no claim that the same elements work for every map.

The dyadic binomial bound gives $\vartheta(m)\le4m\log2$; splitting primes at $\sqrt m$ gives $\pi(m)\log m\le8m$ since $\log m/\sqrt m\le2/e$. So $\log H\le11km$, $\prod L_p\le H$ and $\log L\le26km<(\log n)/2$ at the indicated $k$. Consequently at $\log n\ge240m$ at least one block fits and fewer than $2m\sqrt n$ ordinary positions need padding. This handles every large integer $n$.

No three collinear pins lie on a circle, so all $M$ transverse intersection targets are distinct. Irrational horizontal coordinates distinguish the sample targets from them, and an overlap between circles would force a rational coordinate. Choosing $T$ as stated keeps all sample heights nonzero, all selected lengths positive and the pins disjoint. The signed contributions at squared labels $T^2+2w$ are exact. Cauchy's inequality on these $|U|$ labels gives the claimed $4M^2(1-2/k)^2|U|$. The linear contributions $2M$ and $2M^2/m$ sum to $2mM$; the relative losses from $1/k$ and $(M+2m\sqrt n)/n$ vanish uniformly along every $m=o(\log n)$ sequence. No constant term for $m\ge3$ follows.

## Additional checks

Run `python3 -IB independent.py | cmp - independent.out`. The separate checker tests 2,048 packing instances, 174,846 union comparisons and 360 signed maps over 1,606,188 coefficient choices across the grids. It also directly counts exact quadratic-irrational distance labels in a 49,154-target two-pin sample. These are diagnostics, not substitutes for the proof or the 2142 incidence input.
