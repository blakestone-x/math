# How often must optimal sensor placement change?

**Research draft · 27 December 2026**  
These are proposed mathematical results for the graph model of fragile power domination. They do not establish guarantees for an electrical network with analog measurements. The literature check is selective. No claim of priority or peer review is made.

## Summary

A system designer might expect the same few placements to compete as sensors become less reliable. In the graph model, the best placement can follow the upper envelope of **any finite family of rational polynomials** of the allowable degree. The construction uses connected split graphs of diameter at most three. Every site remains eligible to receive a sensor. This includes vertices added by the construction.

The following sharp growth rates follow. Here $n$ is an upper bound on the number of vertices, $k$ counts sensors and $b$ means that the placement must observe the whole graph whenever **fewer than** $b$ sensors fail. For $b=0$ there is no deterministic condition. For $b=1$ full coverage is required if all sensors work.

| Fixed sensor budget and guarantee | Maximum number of optimal intervals |
|---|---:|
| $k=b+1$ | One |
| $k=b+2$ | $\Theta(n^{2/3})$ |
| $k=b+3$ | $\Theta(n)$ |

For $k=b+2$, **every finite list of distinct rational switch points in the open unit interval** is achievable. The minimum graph size is proportional to the sum of their reduced denominators, up to constants depending only on $k$ and an additive constant for an empty list. For two sensors on trees the earlier draft gives the smaller order $\Theta(n^{2/5})$. The extra flexibility in the present examples comes from sharing vertices between many possible placements.

For $b\ge1$ the constructions actually require at least $k$ sensors to meet the guarantee. Moreover, their intended placements win **even when competing against all** $k$-site placements, including those failing the guarantee.

The [dependence theorem](dependence.md) gives two common-cause environments with identical failure statistics on every group of fewer than $k$ sensors but opposite unique optimal $k$-site placements. It quantifies the exact minimax regret and also treats arbitrary exchangeable laws.

A separate [multivariate result](interactions.md) allows every nonlinear coefficient of expected coverage on a fixed set of eligible sites to be specified independently, while retaining an arbitrary original graph as an induced subgraph.

## 1. Model and normalization

On a finite simple graph use $k$ distinct sites, one sensor per site. Each sensor fails independently with the same probability $0<q<1$. For the surviving set $W$, first observe every site in $W$ and its neighbors. Then repeatedly let an observed vertex with exactly one unobserved neighbor observe that neighbor. Write $O(W)$ for the final observed set. It is independent of the order of legal steps because a force available in a smaller observed set stays available in a larger one unless its target is already observed. In particular $O(\varnothing)=\varnothing$.

For a placement $S$ write $A_f(S)$ for the sum of $|O(W)|$ over all ways for exactly $f$ of its sensors to fail. Then the expected observed count is

$$
E_S(q)=(1-q)\sum_{f=0}^{k-1} A_f(S)q^f(1-q)^{k-1-f}.
$$

This is the fragile power domination model of [1, 2]. When the guarantee applies, $A_f(S)=|V|\binom{k}{f}$ for $f<b$. Remove those common terms and divide by $(1-q)q^b$. Thus every feasible placement competes by an integer polynomial

$$
P_S(q)=\sum_{f=b}^{k-1} A_f(S)q^{f-b}(1-q)^{k-1-f}
$$

of degree at most $D=k-1-b$. Each coefficient in the ordinary power basis has magnitude at most $3^k n$, by the binomial theorem. These changes preserve all comparisons for $0<q<1$.

A **regime** is a maximal positive-length interval on which the maximum agrees with a single polynomial, counting identical profiles once. An isolated tie is not an additional regime. A profile which leaves and later returns contributes distinct intervals. Statements about constrained optima assume at least one feasible placement.

## 2. Exact realization of arbitrary competing profiles

**Theorem 1.** Fix $k\ge2$ and $0\le b\le k-1$. Let $f_1,\ldots,f_m$ be integer polynomials of degree at most $D=k-1-b$ and coefficient magnitude at most $H$, with $m\ge1$. There is a connected split graph on $O_k(m+H+1)$ vertices with diameter at most three and $m$ distinct designated placements $S_i$ satisfying

$$
E_{S_i}(q)=F(q)+(k+2)(1-q)q^b f_i(q)
$$

for the same function $F$ for all $i$. Every other placement of size $k$ has a strictly smaller score than every designated placement on $0<q<1$. All designated placements meet the guarantee. For $b\ge1$ they are exactly the size-$k$ placements meeting it, and no smaller placement does. For rational polynomials first clear denominators by a single positive multiplier. The size bound then refers to the resulting integer coefficients.

### Construction

Use a clique of $k-1$ anchors $a_1,\ldots,a_{k-1}$ and $m$ alternatives $x_1,\ldots,x_m$. The intended placement $S_i$ consists of the anchors plus $x_i$. All other vertices form an independent set. Partition them into blocks of at least $K=k+2$ vertices having identical neighborhoods in the clique. Write $J_j=\{a_1,\ldots,a_j\}$, including $J_0=\varnothing$.

1. **Reserve.** Add a block of $K$ vertices adjacent to $J_{r}$ and all alternatives, with $r=\max(0,b-1)$.
2. **Variable blocks.** Write $f_i=\sum_{j=b}^{k-1} c_{ij}q^{j-b}$, and put $d_{ij}=c_{ij}-\min_h c_{hj}$. For $j=b,\ldots,k-1$ and $1\le u\le\max_i d_{ij}$, add one block of $K$ vertices adjacent to $J_j$ and all $x_i$ with $d_{ij}\ge u$. Write $R$ for the number of vertices in the reserve and variable blocks combined.
3. **Anchor blocks.** Put $t=\max(1,b)$ and $L=kR+2k+1$. For every $t$-subset of anchors add a block of $L$ vertices adjacent only to those anchors.

Every independent vertex has a clique neighbor. The asserted diameter follows. There are at most $2kH$ variable blocks and at most $2^{k-1}$ anchor blocks, giving the claimed size.

### Why indirect propagation cannot spoil a score

For any placement of at most $k$ sensors, a block with no surviving clique neighbor has at least two untouched vertices immediately after the initial observation step. Even if sensors have been put inside the block, the first force into these untouched vertices is impossible. Its initiator would have at least two unobserved neighbors. Therefore each independent vertex is observed precisely when it carries a survivor or has a surviving clique neighbor. This proof also handles sensors on the independent side which might initiate forces elsewhere.

For intended placements the clique is observed exactly when some sensor survives. The reserve and anchor blocks contribute common terms. In a variable block of type $j$, a vertex with just the $j$ selected neighbors in $J_j$ is observed with probability $1-q^j$. Having the additional neighbor $x_i$ raises this probability by $(1-q)q^j$. Summing over the $K d_{ij}$ affected vertices for each $j$ gives Theorem 1's displayed formula.

### Global optimality over all vertices

Put $p=1-q$. Compare any outsider placement to any intended one. Its expected contribution from the clique cannot be larger, since observation there requires some survivor.

First suppose an anchor is missing. Some anchor block then has $l<t$ of its $t$ neighbors selected. For a block with $l$ selected neighbors and $u$ selected vertices inside, its expected deficit relative to the intended placement is

$$
L(q^l-q^t)-u p q^l.
$$

This follows by counting each block vertex's probability of being unobserved. If $l<t$, the deficit is at least $(L-k)pq^{t-1}$, since $q^l-q^t\ge p q^l$ and $q^l\ge q^{t-1}$. On all blocks with $l=t$ the total possible gain is at most $kpq^t$, from direct placements inside them. Each reserve or variable vertex has at least $b$ selected neighbors in the intended placement. Its possible gain is at most $q^b-q^k\le kpq^b$. Since $t-1\le b$, the net deficit is at least

$$
(L-2k-kR)pq^{t-1}>0.
$$

If all anchors are present but the last sensor is inside a block, compare to the anchors alone. The extra contribution to the independent side is at most $p q^r$ because every block has at least $r$ anchor neighbors. An intended alternative adds at least $Kpq^r$ from the reserve. This proves strict domination in both cases.

Finally, for $b\ge1$ and placements of size at most $k$, the guarantee forces at least $b$ selected clique neighbors for each block. Otherwise failing those fewer than $b$ sensors leaves at least two untouched vertices in that block. Each anchor block has just $b$ neighbors, so all anchors are required. The reserve has only $b-1$ anchor neighbors, so an alternative is also required. Conversely, every intended placement has at least $b$ neighbors for every block and at least one surviving clique sensor under any allowed failure pattern. This proves the full assertion.

## 3. Sharp laws

### One and two effective degrees of freedom

If $k=b+1$, all reduced scores are constant and there is one regime. Let $k=b+2$, so the scores are lines. At each genuine switch the slope strictly increases. The reduced denominator of the switch point divides this positive integer increase. Hence if the distinct switch points are $a_j/b_j$ in lowest terms, then

$$
\sum_j b_j\le 2\cdot3^k n.
$$

Conversely, given any strictly increasing list $0<a_1/b_1<\cdots<a_s/b_s<1$, use $s+1$ polynomials

$$
f_i(q)=\sum_{j=1}^i (b_j q-a_j),\qquad 0\le i\le s.
$$

At a particular $q$ the successive differences are positive up to the number of crossed switches and negative thereafter, with a single zero at a listed point. Therefore the upper envelope has precisely the prescribed switches, each between consecutive profiles. Theorem 1 uses $O_k(1+\sum_j b_j)$ vertices. This proves the asserted cost law.

At most $h^2$ reduced fractions in $(0,1)$ have denominator at most $h$. Thus $s$ distinct switches cost $\Omega_k(s^{3/2})$ vertices. For the reverse bound choose all reduced $0<a<b\le h$. There are $\Theta(h^2)$ such fractions, with denominator sum $O(h^3)$. For an elementary lower count at most $h^2\sum_{l\ge2}1/l^2\le 3h^2/4$ pairs in $[1,h]^2$ share a nontrivial divisor. Remove the single coprime diagonal pair and halve by symmetry. This gives the sharp $\Theta_k(n^{2/3})$ law.

### Quadratic scores

Let $k=b+3$. Every score is an integer quadratic of coefficient magnitude at most $C=3^k n$. Add the common term $C q^2$ to make them all convex. Their maximum is convex with all one-sided derivatives between $-C$ and $5C$. At a genuine switch, the two neighboring profiles have a difference which changes sign. If linear, its derivative has absolute value at least one. If quadratic, the derivative magnitude at the switch is the square root of its positive integer discriminant, again at least one. The common convexifying term cancels in differences. Each switch therefore incurs an upward derivative jump of at least one. There can be at most $6C$ of them.

For a matching construction take

$$
f_{a,b}(q)=-(bq-a)^2,\qquad 0<a<b\le h,\quad \gcd(a,b)=1.
$$

Each is the unique winner at its root, hence wins throughout some open interval. There are $\Theta(h^2)$ profiles of height at most $2h^2$, so Theorem 1 realizes them on $O_k(h^2)$ vertices. Taking $h$ proportional to $\sqrt n$ with small enough constant proves the sharp $\Theta_k(n)$ result.

Both orders hold with the winning intervals counted **inside any fixed nonempty open subinterval** of $(0,1)$. Restrict the fractions to that subinterval. For width $w$ the number of integer pairs before reduction is $wh^2/2+O(h)$. Subtracting the pairs divisible by each common divisor $l\ge2$ costs at most $(wh^2/2)\sum_{l\ge2} l^{-2}+O(h\log h)$, leaving $\Theta_w(h^2)$.

## 4. More sensors

For any $D\ge1$ two designated placements can alternate exactly $D$ times. Realize the zero polynomial and $\prod_{j=1}^D(b_jq-a_j)$ for distinct reduced rational roots. More generally a point of $(0,1)$ can be a genuine switch if and only if it is algebraic of degree at most $D$. Necessity follows from a difference polynomial. Sufficiency uses the minimal polynomial and zero, since its roots are simple in characteristic zero. Other real conjugate roots in the interval may also produce switches. This last statement does not promise to prescribe an isolated irrational switch without its conjugates.

The largest possible number of regimes for effective degree $D\ge3$ is left open here. The quadratic proof cannot be reused without more work. A difference cubic can switch with zero derivative. In addition, these dense split graphs need not model the topology of an actual power distribution network.

## Background and reproduction

1. B. Bjorkman, Z. Brennan, M. Flagg and J. Koch. [Power domination with random sensor failure](https://arxiv.org/abs/2312.12259). The expected value model and intersections between specified placements.
2. B. Bjorkman, S. English, J. Koch and A. Verga. [On Fragile Power Domination](https://arxiv.org/abs/2507.14620). Expected coverage polynomials, graph extensions and optimality questions.

Run `python3 verify.py` from this directory. It uses only the Python standard library. It computes marking closures directly and compares polynomial coefficients or exact rational values. The tests provide checks of the constructions, not a computational proof of the asymptotic estimates.

[Earlier tree proof](https://github.com/blakestone-x/science/blob/main/observability-20261227/baseline/sensor-proof.md) · [Research index](https://github.com/blakestone-x/science/blob/main/observability-20261227/README.md)
