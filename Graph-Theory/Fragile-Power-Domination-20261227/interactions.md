# Arbitrary nonlinear failure interactions on a fixed sensor set

**Research draft · 27 December 2026**  
The placement here is fixed. The main [profile theorem](README.md) concerns optimization across placements. These are separate statements.

## Proposed theorem

Let $G$ be any finite simple graph and $S$ a set of $s\ge2$ distinct monitored sites. Each site $i$ fails independently with probability $z_i$. For $A\subseteq S$ write $z_A=\prod_{i\in A}z_i$. In the observation process from [1, 2], the expected number observed is a multilinear polynomial in these variables with integer coefficients. Indeed,

$$
F_G(z)=\sum_{W\subseteq S}|O_G(W)|\,z_{S\setminus W}\prod_{i\in W}(1-z_i).
$$

**Theorem 2.** Prescribe any integer $c_A$ for every $A\subseteq S$ of size at least two. There exists a graph $G'$ containing $G$ as an induced subgraph such that, with the same sensors still at $S$,

$$
[z_A]F_{G'}=c_A\qquad (|A|\ge2).
$$

All adjustments work simultaneously. If $G$ is connected, so is $G'$. The statement does not prescribe the constant and degree-one coefficients, which are constrained by absence of observations when every sensor fails and by monotonicity.

Thus in this setting any prescribed higher-order interactions, including any choices of signs, are possible. Equivalently, any integer-valued table on nonempty survivor sets, extended by zero at the empty set, can be realized as the observed-count table up to addition of a modular function $\sum_{i\in W} d_i$. This follows by expanding the table's expectation as above and evaluating the resulting affine difference at deterministic failures. No assertion is made about minimizing the modular correction.

## Construction

A guard on a vertex consists of two fresh leaves adjacent only to that vertex. No new vertex ever receives a sensor.

**Isolate the original graph.** First put a guard on every original site in $S$, giving a baseline graph $G_0$. A surviving site immediately observes all neighbors. A failed site can itself be observed by propagation, but can never force anything. Both guard leaves stay unobserved because neither can be the first to be forced. Every new attachment meets $G_0$ only at original sites. The construction below also ensures no new vertex ever forces an original site. Consequently all observations inside $G_0$ are independent of the attachments.

**Subtract one.** For $A\ne\varnothing$, introduce a new vertex adjacent to all sites in $A$, together with a guard on that new vertex. It is observed exactly when some site in $A$ survives. Its guards are never observed. This component adds $1-z_A$. Repeating it $D$ times changes the coefficient of $z_A$ by $-D$ and alters no other nonconstant coefficient.

**Add a positive integer.** For $|A|\ge2$ choose $v\in A$ and put $B=A\setminus\{v\}$. Add two vertices $u_1,u_2$ adjacent to every site of $B$, each with its own guard. Add a vertex $x$ adjacent to $v,u_1,u_2$ and to the first vertex of a new path of $D\ge1$ vertices. There are no other edges in this attachment.

- Each $u_i$ is initially observed exactly when some site in $B$ survives. It can never force because both of its guard leaves remain untouched.
- The vertex $x$ is observed exactly when $v$ survives. Otherwise the failed $v$ is blocked, neither $u_i$ can force, and the path cannot be entered. When $x$ is observed its only original neighbor $v$ is already observed.
- If no site of $B$ survives, both $u_i$ remain unobserved. Neither can be the first forced by $x$, which sees them both. If some site of $B$ survives and $v$ survives, $x$ has just one unobserved neighbor, the path head. It then observes the entire path by propagation.

The added expected count is exactly

$$
(1-z_v)+2(1-z_B)+D(1-z_v)(1-z_B).
$$

Its coefficient on $z_A$ is $D$. Its only possible other nonlinear coefficient is $-(D+2)$ on $z_B$. The two witnesses and the guards block interference even if other attachments overlap on every original site.

**Finish in decreasing order.** Starting from $F_{G_0}$, process sets of size $s,s-1,\ldots,2$. Add a positive gadget for a positive residual, repeat the subtraction gadget for a negative residual, and do nothing for zero. Every adjustment affects only the target and possibly smaller sets. This proves Theorem 2.

For a size bound, let $M=\sum_{|A|\ge2}|c_A-[z_A]F_{G_0}|$. Instead of merging residuals, correct each initial term independently. A positive residual $D$ can be followed down one chain of proper subsets, with path sizes $D,D+2,\ldots$ until the remaining correction is only linear. There are at most $s$ stages, each adding the path and seven other vertices. A negative residual costs three vertices per unit. In total $|V(G')|\le |V(G)|+2s+O(s^2 M)$.

## Repeated sensors and prior work

If $m_i\ge1$ independent sensors are placed at site $i$, each failing with probability $q$, substitute $z_i=q^{m_i}$. To prescribe the coefficient of $q^r$ at each distinct exponent $r$ arising from at least two sites, a collision with a singleton exponent requires care. A descending construction still works. Choose one set $A$ of at least two sites with $\sum_{i\in A}m_i=r$ for each requested exponent. Process these exponents from largest to smallest using the actual univariate residual. The terms on $v$ and $B$ have strictly smaller exponents because all multiplicities are positive. This proves the induced-extension coefficient statement in Theorem 2.2 of [2] by a different construction.

This proof avoids relying on any assumption that a failed sensor's site remains unobserved in an enlarged graph. That assumption would be unsafe because a failed site can be marked by neighbors. The multivariate formulation prescribes distinct interactions even when they would merge into a single coefficient under a common failure probability.

## A separate prior solution

Conjecture 3.4 of [2] concerns the degree of the univariate expectation. A posted solution by Shivam Patel [3] already gives the missing implication. Its key triangular argument checks out. In particular, when $A_j$ is the total observed count over all survivor sets of size $j$, the coefficient of $p^t$ in $F(1-p)$ is

$$
\sum_{j=1}^{t}(-1)^{t-j}\binom{s-j}{t-j}A_j.
$$

Thus vanishing of all such expressions for $t>\ell$ characterizes degree at most $\ell$. The values $A_1,\ldots,A_\ell$ determine the remaining $A_j$ by triangular inversion. This is background, with no claim of a new solution.

## References

1. B. Bjorkman, Z. Brennan, M. Flagg and J. Koch. [Power domination with random sensor failure](https://arxiv.org/abs/2312.12259).
2. B. Bjorkman, S. English, J. Koch and A. Verga. [On Fragile Power Domination](https://arxiv.org/pdf/2507.14620), Theorem 2.2, Conjecture 3.4 and Theorem 3.6.
3. S. Patel. [Posted argument on the degree-bounded expected value polynomial conjecture](https://mathdb.com/p/u69609b54e03/degree-bounded-expected-value-polynomial-conjecture-for-frag). A reader contribution to MathDB.
