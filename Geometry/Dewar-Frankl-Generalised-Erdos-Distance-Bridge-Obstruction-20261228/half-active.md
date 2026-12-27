# A family that forces almost all primes into one block

**Proposed separation argument · 27 December 2026**

The [growing-block proof](growing-blocks.md) allows arbitrary dependence among a growing number of prime powers. Here is a family where its conclusion cannot be obtained simply by finding a fixed positive fraction dense in a bounded-block product on the same square. The comparison allows a new modulus with any fixed power saving. Normalized additive energy also vanishes on every fixed positive fraction.

## 1. Exactly half the residues are nonzero

For arbitrarily large dyadic $R$, take $b=2\lfloor R^{1/7}/2\rfloor$ distinct primes $p\equiv1\bmod4$ in $[R,2R)$. Such dyadic intervals occur infinitely often. Otherwise the reciprocal sum on this progression would converge by geometric summation, contrary to [Mertens' theorem in progressions](https://doi.org/10.1016/0022-314X(74)90032-8). Write
$$
       k=b/2,\qquad h=\lfloor R^2/2\rfloor,\qquad Q=\prod p,\qquad m=Q^b .
$$
For each prime take $h$ nonzero Gaussian residues $A_p$ modulo $p$. They may for instance include all the nonzero points on both split coordinate axes, since $2p-2\le h$ for large $R$. In $[0,m)^2$ take all Gaussian integers satisfying the following single joint restriction.

* Exactly $k$ of the $b$ residues are nonzero.
* Each nonzero residue belongs to its $A_p$.

Call the resulting site set $P$ and its mask modulo $Q$ the set $S$. Since $Q$ divides $m$,
$$
                    |P|=(m/Q)^2 |S|,\qquad |S|=\binom{b}{k}h^k .
$$
The active set of primes for a uniform point is a uniform $k$-subset, and given this subset the active values are independent uniform. The modulus satisfies $Q\le m^{1/2}$ and $\sum p^{-1/6}\le R^{-1/42}$. Thus the proposed sharp bound applies with one block for all sufficiently large $R$. Every fixed positive fraction of size $n$ has pinned sum $\gg n^2/\sqrt{\log(2n)}$ with constant depending only on that fraction.

Some features distinguish this mask from earlier sufficient conditions. At any one prime the zero class has mass $1/2$ and the $h$ others have mass $1/(2h)$. Thus the [normalized projection second moment](pin-scales/correlated.md) is at least $(h+1)(1+1/h)/4$. In any order of revealing the primes the final conditional law can be a singleton or uniform on $h$ values. The positive probability ratio across histories is $h$. In the example containing the axes the row and column through zero each have size $p$, outside the [row times column hypothesis](log-patterns.md). These observations concern the displayed mask, without making any exclusivity claim about all possible proofs.

## 2. Additive energy

Let $E$ count ordered solutions of $x+y=z+w$. For three independent uniform $x,y,z\in S$, write $w=x+y-z$. Unless the three active sets all coincide their union has size greater than $k$. To have $w\in S$ there must then be at least one cancellation to zero at a prime in that union. Conditional on the three active sets, at a fixed such prime expose all but one of the active values. The remaining uniform value must equal one prescribed residue, costing at most $1/h$. A union bound and the probability of identical supports give
$$
     \frac{E(P)}{|P|^3}
              \le \frac{E(S)}{|S|^3}
              \le \binom{b}{k}^{-2}+\frac{b}{h}=o(1).                        \tag{1}
$$
The first inequality reduces a triple in the square modulo $Q$, where all classes in $S$ have equally many lifts. Requiring its fourth point to lie inside the square can only decrease the count.

For every $P'\subseteq P$ of size at least $c|P|$ the bound on normalized energy is multiplied by at most $c^{-3}$. Cauchy–Schwarz gives $|P'+P'|\ge |P'|^4/E(P')$. Consequently every such fraction has diverging doubling ratio.

## 3. Changing the modulus and the blocks

Fix $\epsilon'>0$. Consider any competing set $V$ defined on the same square by a product of arbitrary restrictions on disjoint blocks of prime powers at any $Q'\le m^{1-\epsilon'}$. Append missing original primes as unrestricted singleton blocks. Let $D$ be the largest number of original primes in one resulting block, counting any extra prime powers at an original prime just once.

We claim that, uniformly in the restrictions,
$$
                 \frac{|P\cap V|}{|P|}
                   \ll \sqrt{\frac{|V|}{|P|}}\ (1+b-D)^{-1/4}.              \tag{2}
$$
In particular if $|P\cap V|\ge c|P|$ and $|V|\le C|P|$, then
$$
                               D\ge b-O_{c,C}(1).
$$
Thus even after thinning, a bounded-block product cannot work for this family. This compares products in the original coordinates, with no arbitrary change of grid or similarity in the comparison.

To prove (2), use the uniform residue law modulo $L=\operatorname{lcm}(Q,Q')$. Since $L/m\le m^{1/b-\epsilon'}=o(1)$, every union of classes has square density equal to its uniform probability times $1+O(L/m)$. This is a relative estimate from counting lifts coordinatewise. In particular it suffices to prove (2) for probabilities under this law. Assume $V$ nonempty.

Partition the competing blocks into two groups with $a$ and $b-a$ original primes such that $\min(a,b-a)\ge (b-D)/2$. For example place the blocks successively on the side with the smaller running count. The difference never exceeds $D$. Let $X,Y$ count the nonzero original residues on the two sides. Conditional on $P$, $Y=k-X$ and
$$
       \pi_j=\Pr(X=j\mid P)=
                 \binom{a}{j}\binom{b-a}{k-j}/\binom{b}{k}.
$$
The elementary central binomial bounds $\max_i\binom{r}{i}\asymp2^r/\sqrt{1+r}$ give
$$
               \max_j\pi_j\ll
               \sqrt{\frac{1+b}{(1+a)(1+b-a)}}\ll (1+b-D)^{-1/2}.
$$
Conditional on $V$, the two counts are independent by the product structure and the Chinese remainder theorem, even for higher exponents in $Q'$. Write their laws as $u_j,v_j$.

On the event $X=j,Y=k-j$ bound the intersection mass by the geometric mean of the two separate masses. Sum and use Cauchy–Schwarz to get
$$
   \frac{\Pr(P\cap V)}{\sqrt{\Pr(P)\Pr(V)}}
       \le\sum_j\sqrt{\pi_j u_j v_{k-j}}
       \le\sqrt{\max_j\pi_j}.
$$
This proves (2). For a union of $t$ products of total size at most $C|P|$, each with block count at most $D$, another Cauchy–Schwarz gives covered fraction $O(\sqrt{Ct}\,(1+b-D)^{-1/4})$. A cover of a fixed positive fraction with bounded $D$ therefore needs at least order $\sqrt b$ products under this total size restriction.

## 4. How many products are necessary?

One can sharpen the last cover bound. Take $1\le D\le b$ and $b/D$ sufficiently large. Fix $0<c\le1$ and $C\ge1$. Let $t$ be the fewest products as above, each putting at most $D$ original primes in a block, whose total size is at most $C|P|$ and whose union covers at least $c|P|$ points of $P$. Allow different moduli, all subject to the fixed power saving $0<\epsilon'<1$. Then
$$
              \boxed{\displaystyle
                    \log t\asymp_{c,C,\epsilon'}
                                \frac bD\log(1+D).}                          \tag{3}
$$
For the upper bound take the original modulus $Q$, which is admissible for large $b$. Partition into $\lceil b/D\rceil$ blocks of size at most $D$. Specify the number of active primes in each block and impose the original permitted values, with the counts summing to $k$. These products partition $P$, with at most $(1+D)^{\lceil b/D\rceil}$ count vectors.

For the lower bound discard all products with $|P\cap V|<\theta |V|$, where $\theta=c/(2C)$. This loses at most $c|P|/2$ points. For each nonempty remaining product use its own uniform residue law as in §3. In this law $\Pr(P\mid V)\ge\theta/2$ for large $b$. Ignore blocks having no original primes and let $r_1,\ldots,r_s$ be the remaining block sizes counting just original primes, including the free singletons. Thus $1\le r_i\le D$ and $\sum_i r_i=b$. Given $V$, the counts of nonzero original residues in these blocks are independent. Their sum has an atom at $k$ of mass at least $\theta/2$.

**Elementary concentration fact.** For independent integer random variables $Z_j$, if their sum has an atom of mass at least $\rho>0$, then
$$
                        \sum_j(1-\max_s\Pr(Z_j=s))=O_\rho(1).
$$
Sample two independent copies of each variable and choose between them by independent fair coins. The number $M$ of unequal pairs has mean $\lambda=\sum_j(1-\sum_s\Pr(Z_j=s)^2)$ and variance at most $\lambda$. Condition on all sampled pairs. Choosing the larger values for any strict superset of indices strictly increases the sum, so the subsets giving a specified sum form an antichain on $M$ indices. Such a family has at most $\binom{M}{\lfloor M/2\rfloor}$ members, since the nested initial segments of a uniform random permutation meet it at most once and any given size-$r$ set appears with probability $1/\binom Mr$. The conditional atom is therefore $O((1+M)^{-1/2})$. For $\lambda\ge1$ the event $M<\lambda/2$ has probability at most $4/\lambda$ by Chebyshev. Averaging proves $\lambda=O_\rho(1)$, and $\lambda$ dominates the displayed sum.

Apply the fact and choose a mode for each block count under $V$. By Markov's inequality there is a fixed $J=J(\theta)$ such that, conditional on $V$, more than $J$ mismatches have probability at most $\theta/4$. Let $H_V$ denote the event of at most $J$ mismatches. Hence
$$
                    \Pr(P\cap H_V)\ge(\theta/4)\Pr(V).                      \tag{4}
$$
Under $P$ the activity indicators have the law of $b$ fair bits conditioned to sum to $k$. Conditioning costs at most $O(\sqrt{1+b})$ in an upper bound. Before conditioning, the block counts are independent and the chance of matching one prescribed count on block $i$ is at most $(1+r_i)^{-1/2}$. Here $\binom{r}{\lfloor r/2\rfloor}/2^r\le(1+r)^{-1/2}$ follows by induction on even $r$ and comparison of odd rows to the next even row. Thus
$$
 \Pr(H_V\mid P)\ll_J \sqrt{1+b}\,(1+b)^J(1+D)^{J/2}
                            \prod_i(1+r_i)^{-1/2}.
$$
We allowed a choice of at most $J$ exceptions and dropped their matching factors. Concavity gives $\log(1+r_i)\ge(r_i/D)\log(1+D)$. By (4) and the uniform lifting comparison each retained product has size at most
$$
            |P|\exp\left(-\frac{b}{2D}\log(1+D)+O_\theta(\log b)\right).
$$
Since the retained products cover at least $c|P|/2$, it follows that
$$
                 \log t\ge\frac{b}{2D}\log(1+D)-O_{c,C}(\log b).             \tag{5}
$$
The error is lower order as $b/D\to\infty$, since $\log b=\log(b/D)+\log D$. This proves the lower bound in (3).

**Leading constant for partial covers.** For fixed $0<c<1$, if both $D$ and $b/D$ tend to infinity, we obtain
$$
                    \log t=(1/2+o(1))\frac bD\log D .                        \tag{6}
$$
For the upper bound use the disjoint construction above with $g=\lceil b/D\rceil$ blocks of sizes $r_i$. Under $P$ let $X_i$ denote their counts. The individual activity indicators have mean $1/2$ and variance $1/4$, and distinct ones have covariance $-1/(4(b-1))$. Therefore
$$
                   \mathbb E\sum_i(X_i-r_i/2)^2\le b/4.
$$
Keep only vectors with squared deviation sum at most $b/(4(1-c))$. By Markov they cover at least $c|P|$ with total size at most $|P|$. Their number is at most
$$
             \exp\left(\frac b{4D(1-c)}\right)
             \prod_{i=1}^{g}\sum_{j\in\mathbb Z}\exp(-(j-r_i/2)^2/D)
                       \le (C_c\sqrt D)^g .
$$
Each one-dimensional sum is bounded by two plus the corresponding Gaussian integral. Taking logs proves (6) by (5). We have used $c<1$ for this refinement only.

The cover statement is a limitation on this method of representing the set. It does not preclude different methods of proving a pinned estimate.

[Finite checks](check_half_active.py) · [Output](half-active-results.txt). The checks do not establish the asymptotics or the pinned theorem.
