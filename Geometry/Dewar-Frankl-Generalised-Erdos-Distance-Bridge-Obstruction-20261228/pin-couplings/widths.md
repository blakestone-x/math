# Opposite line directions and arbitrary widths chosen by an initial residue

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Endpoint weights](endpoint-weights.md) · [Paths](paths.md) · [Exact checks](check_widths.py) · [Output](widths-results.txt)

## 1. Statement

Let $0<\epsilon,\delta<1$, $Q\le m^{1-\epsilon}$, and let $S$ be a nonempty set of Gaussian integer residue classes modulo $Q$. Consider the sites of $[0,m)^2\cap\mathbb Z[i]$ reducing into $S$. Let $P$ be any subset of at least a $\delta$ fraction of these sites, with $n=|P|\ge2$. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$.

First reveal the joint residue $i$ at all nonsplit prime powers of $Q$, including 2. Then reveal the split prime powers $p^k\Vert Q$ in decreasing order of $p$, where $p\equiv1\bmod4$. Assume the following.

* At each split prime the **number** $m_p(i)$ of possible next symbols is determined by $i$. The set of those symbols can depend arbitrarily on the entire preceding history.
* For $k=1$ allow **all widths** from $1$ to $p^2$. For $k>1$ require $\max_i m_p(i)/\min_i m_p(i)\le p$. There is no restriction on the absolute width in this last condition.

We propose
$$
                  \boxed{\displaystyle\sum_{x\in P}D_x(P)
                          \gg_{\epsilon,\delta} n^2/\sqrt{\log(2n)}.}         \tag{1}
$$
In particular at *every* squarefree split level one can switch among points, horizontal and vertical lines, full planes, and arbitrary subsets. The cardinalities need not be prime powers. Different levels can share the same initial information. When the nonsplit part is absent this specializes to equal branching. For a uniform label in $S$, the law of $i$ is
$$
             \pi_i=T_i/|S|,\qquad T_i=\prod_{p\mid Q,\ p\ {\rm split}}m_p(i).
$$
Indeed each prefix with initial residue $i$ has as many continuations as the product of the remaining widths, so every subsequent transition is uniform on its support.

The point with two opposite lines in [Endpoint weights §7](endpoint-weights.md) can give local probability one at a denominator prime. Our argument allows that full loss. It compares the widths in the two directions of a pair of initial residues. In one direction, the possible losses at denominator primes are outweighed in the sum by the gains at primes where the pin has more choices. At such a prime the rotation can avoid paying only by being congruent to one. A spacing argument limits how often this occurs.

For the arm selection and comparison framework we use [Paths](paths.md) (P), [Marginals](marginals.md) (M), [Equal branching](global-mask.md) (EB) and [One-sided chains](../pin-depth/one-sided-chain.md) (OS), including their free sieve and height inputs. The rotation spacing calculation is related to [Simultaneous rotations §3](../angular.md), here for a single rotation with two different divisibility requirements. We use no general plane distance preprint.

## 2. A sum over rational rotations

Write $u=\alpha/\beta\ne1$ for a rotation with coprime Gaussian integer terms and $q=N\beta=N\alpha$ for its denominator norm. Here $N$ is the Gaussian norm. Then $q$ is supported on split primes. The signed orders at those primes determine $u$ up to four units, by unique factorization. Put
$$
                        D=N(\beta-\alpha)=q|1-u|^2\le4q.
$$
At any split $p\mid D$, $u$ and its inverse are integral units at both sides and the two orders of $1-u$ agree by conjugation. Hence $p^2\mid D$ and $u\equiv1\bmod p$ on both sides.

For large $U$, sum over nonidentity rotations with all primes of $q$ through $2U$. Write $\lambda=1/\log(2U)$ and let $\omega$ count distinct prime factors. Let $d,f$ be coprime squarefree products of split primes, and $C_0$ any fixed constant at least one. We claim that for a fixed $C_2$ depending only on $C_0$,
$$
 \sum_{\substack{d\mid q\\ f\mid D}} C_0^{\omega(q)}q^{-1+2\lambda}
      \ll (\log(2U))^{O(1)}\frac{C_2^{\omega(d)}}d
                         \left(\frac{\sqrt d}{f}+\frac1{\sqrt f}\right).     \tag{2}
$$
No bound on the primes of $f$ is required.

For the unweighted sum with exponent $-1-\lambda$, peel off from $u$ a rotation of norm of denominator $d$ with the prescribed signs, fixing its unit to one. There are at most $2^{\omega(d)}$ choices. The remaining rotation $v$ has denominator norm $q/d$. In a dyadic range $L\le q<2L$ two different remainders $v,v'$ with the same peeled factor satisfy
$$
             f^2\le q(v/v')|1-v/v'|^2\le (2L/d)^2 |v-v'|^2 .
$$
Indeed all factors are units above $f$ and the corresponding full rotations are congruent to one there. The circle thus allows $O(1+L/(df))$ choices per peeled factor. Also $L\ge f^2/8$ since $u\ne1$. Summing the two terms with $L^{-1-\lambda}$ gives
$$
                   O\left(2^{\omega(d)}
                          (f^{-2}+\lambda^{-1}/(df))\right).
$$
For the sum with weight $C_0^{2\omega(q)}$ and exponent $-1+5\lambda$ drop $f\mid D$. It is at most $(\log(2U))^{O(1)} C_3^{\omega(d)}/d$ by the Euler product, since $p^{5\lambda}\le e^5$ for each allowed prime, and each required prime costs at most $C_3/p$. Here and below we take $U$ sufficiently large for convergence at each prime. Cauchy–Schwarz on these two sums proves (2).

## 3. Choosing a direction

For an ordered pair of feasible initial residues $i,j$ write
$$
  a_p=\max(1,m_p(j)/m_p(i)),\qquad b_p=\max(1,m_p(i)/m_p(j)),\qquad
  B=\prod_p b_p,\qquad N_{ij}=\prod_p a_p b_p .
$$
All profile products run over the split levels of $Q$. Thus $N_{ij}=N_{ji}$ measures total variation of the log widths by $\log N_{ij}$. Define
$$
       K_{ij}(u)=\frac1q\prod_{p\mid q}\min(p,a_p)
                               \prod_{p\nmid D} b_p^{-1},                    \tag{3}
$$
taking $a_p=b_p=1$ away from the profile. A prime of $q$ never divides $D$.

**Direction lemma.** For every unordered pair choose one orientation $i,j$ so that for all sufficiently large $U$ the sum in the range of §2 satisfies
$$
             \sum_u C_0^{\omega(q)}q^{2\lambda}K_{ij}(u)
                     \ll (\log(2U))^{O(1)} N_{ij}^{-1/256}.                 \tag{4}
$$
The choice is independent of $U$. Either direction works for equal profiles. Without choosing a direction the same estimate with $N_{ij}$ in place of $N_{ij}^{-1/256}$ holds by the Euler product and $K_{ij}\le N_{ij}/q$.

For the proof expand the first product in (3) in indicators $1_{d\mid q}$ with coefficients $\prod_{p\mid d}(\min(p,a_p)-1)$, and the second in indicators $1_{f\mid D}$ with coefficients $B^{-1}\prod_{p\mid f}(b_p-1)$. These have disjoint prime lists. Apply (2) termwise. For a list of factors $t=(t_p)$ in $[1,p^2]$ put
$$
 \begin{aligned}
     F_s(t)&=\prod_p\left(1+C_2(\min(p,t_p)-1)p^{-1+s}\right),\\
     G_s(t)&=\prod_p\frac{1+(t_p-1)p^{-s}}{t_p}.
 \end{aligned}
$$
Up to the logarithmic factor the bound is
$$
                   F_{1/2}(a)G_1(b)+F_0(a)G_{1/2}(b).                      \tag{5}
$$

We record the elementary estimates, with $T=\prod_p t_p$,
$$
      F_{1/2}(t)G_1(t)\ll T^{-1/8},\qquad
           F_0(t)\ll T^{1/256},\qquad G_{1/2}(t)\ll T^{-1/8}.                \tag{6}
$$
At large $p$ with $t_p\le p^{1/4}$ each positive numerator factor in these bounds is at most $t_p^{1/256}$, by $t_p-1\le t_p\log t_p$ and $C_2p^{-1/4}\le1/256$. For $p^{1/4}<t_p\le p$ the first product has local factor $O(t_p^{-1/2})$ by $1+t_p/\sqrt p\le2\sqrt{t_p}$ and $1+t_p/p\le2$. For $p<t_p\le p^2$ it is $O(p^{-1/2})$. In these latter ranges the local $F_0$ factor is bounded and the $G_{1/2}$ factor is at most $t_p^{-1}+p^{-1/2}$. These prove the claimed powers for all large primes, with bounded total cost on the finitely many others.

The first terms of (5) in opposite directions have product $\ll N_{ij}^{-1/8}$. Choose the direction with the smaller first term. It is $\ll N_{ij}^{-1/16}$ and is at least $1/B$, so $B\gg N_{ij}^{1/16}$. The second term in this direction is $\ll N_{ij}^{1/256}B^{-1/8}\ll N_{ij}^{-1/256}$. This proves (4). In particular the proof spends no divisor-counting factor on an arbitrary collection of ratios close to one.

## 4. Arms and success conditions

We specify how to retain arms with the orientation in §3. Use $\mu$ uniform on $S$, $M_0=\lceil m/Q\rceil$ and $X=M_0^\theta$ for the small fixed exponent of M §2. Let $T_0$ consist of classes carrying at least $\delta M_0^2/4$ sites of $P$, so $\mu(T_0)\gg_\delta1$ at large $m$. Let $\nu$ be uniform on $T_0$. Use the near laws of P §3 with $a=1/8$. At large $p$, for a uniform support within $p^{-a}$ in $\ell^1$ of a uniform additive coset, its core is exactly the intersection with that coset. Indeed the size ratio is $1+O(p^{-a})$, giving relative error below $p^{-1/16}$ throughout the intersection. Fix a first split side at each prime independently of the arms. A near type consists of the depth of the projection on this side and the full coset size.

Use the two kinds of exceptional split divisors of $Q$ from P §3, with $b=1/40$.

1. Some first-side residue at depth $1$ through $k$ has $\nu$-mass in $[p^{-b},1-p^{-b}]$.
2. No near type has $\nu$-mass at least $1-p^{-b}$.

Take $H$ sufficiently large, fixed and dyadic. Let $R\ge H$ be the largest dyadic scale with at least $R^{4/5}$ exceptions in $[R,2R)$, if any. In that case put
$$
 Y=\exp(R^{9/50}),\quad \eta=(2R)^{-b},\quad
 F=R^{9/20},\quad L_*=\exp(R^{1/10}).                                      \tag{7}
$$
We have $2R<Y<X$ since $\log m\ge R^{4/5}\log R$. Otherwise take $Y=H,\eta=1,L_*=1$. Remove from $T_0$ the deficient prefixes before $p>Y$ as in M §2, at threshold $p^{-1/400}$. The loss in $\mu$ is at most $Y^{-1/400}$ by disjoint maximal deficient prefixes. Call the survivors $T$.

Use the tests of M §2 at split primes $Y<p\le X$ with **one modification** inside $Q$. Give constant weight $1-1/p$ also when the two near cosets have unequal full sizes. Thus a nonconstant test requires matching first projected cosets and equal sizes. For such a pair of histories with common first depth $t$, forbid agreement of two core symbols through depth $t+1$. When $t=k$ use a free digit and give noncore pairs weight $1-1/p$. For $t<k$ all passing pairs have weight one. In all other history cases inside $Q$ the constant weight is $1-1/p$. Outside $Q$ require zero first-side order. These tests are symmetric in the two sites. Let $W$ be their product and $\Omega\asymp\sqrt{\log Y/\log X}$ the sieve product.

The mixing estimate M (3) holds as before. On the nonconstant tests the forbidden row and column masses are $O(1/p)$ and the average exclusion is $1/p+O(p^{-1-1/16})$, by the uniform projections and the core sizes. The replacement by a constant on additional history pairs preserves these bounds for the normalized kernels. Write $K_{>p}$ for the normalized product strictly above $p$ within $Q$, averaging free tests. For any functions of the labels and $p\ge Y$,
$$
 \left|\mathbb E_{\mu\times\mu}K_{>p}g_1 g_2-\mu(g_1)\mu(g_2)\right|
              \ll p^{-1/16}\|g_1\|_2\|g_2\|_2.                              \tag{8}
$$

With $R$ present use the successes of P §4. Take a kind occurring at least $R^{4/5}/2$ times in its interval. For kind 1 the pin misses and the endpoint hits a chosen witnessing residue. For kind 2 a success means that one law is far or their near types differ. On $T\times T$ the success probability per chosen prime in unnormalized $\mu\times\mu$ mass is $\gg_\delta\eta$. For kind 2 use the sum of squared type masses to count matches. By (8) on a rectangle or on the disjoint matching rectangles, the lower free sieve and averaging as in P §4 give arms of total weight $\gg\eta\Omega n^2$ succeeding at a fraction at least $c_0\eta$ of the primes. Without $R$ take all passing arms on $T\times T$.

For an arm let $i,j$ be its initial residues. If $R$ exists use one of the next two alternatives accounting for at least half this reserve.

* **Close.** $N_{ij}\le L_*$. Keep the arms with their original direction and success conditions.
* **Separated.** $N_{ij}>L_*$. Orient every such arm as in (4), forgetting its success conditions. An unordered pair had at most two orientations, and the weights are symmetric. At least half the indicated weight survives.

Without $R$ orient all arms as in (4), with the same bounded loss. Ties for identical initial residues allow both directions. The orientation is imposed on the arms themselves, with no use of mixing on the orientation event.

Use the exterior order cutoff $C_4\eta^{-1}\log Y$ of M (4). Group by pin, squared length and orders above $X$, then perform the large-denominator deletion of M §3. The cutoff cost was bounded on all arms, and its size is $o(\log m)$ as $R$ grows, bounded otherwise. Thus the list of possible rotations still has size $m^{o(1)}$ and the reserve persists. The number of groups at any pin and length is bounded. Among groups originally of size at least four, all remaining comparisons have $q\le M_0^{1/2}$ and every prime of $q$ above $Y$ divides $Q$ and is at most $X$. Only these groups require an estimate.

## 5. The local bound with specified initial residues

In units of $\Omega n^2$ consider a comparison of distinct arms with weight $W(x,y)W(x,z)$. We will declare $y$ to be the **output**. Thus
$$
                            y=x+u(z-x)
$$
and $i,j,l$ denote the initial residues of $x,y,z$, respectively. At the nonsplit level $u$ is a unit, so $j$ is determined by $i,l$ and conversely $l$ by $i,j$. Either endpoint may be designated output by inversion. Use the comparison integral EB §4 with inputs $x,z$, their genuine independent transition laws and uniform extra digits, imposing feasibility for $y$. Before the split levels the measure is $\pi_i\pi_l$.

At unchanged tested levels keep both tests. For an upper bound either single normalized test suffices. As in [Endpoint weights §4](endpoint-weights.md), when both free tests are active the congruences coincide since $u$ is a unit on that side. One active free test is also just one congruence. This uses a single free-box upper sieve on classes modulo $Qq$, of remaining side $\gg M_0^{1/2}$. At changed primes drop tests at normalization cost at most $(1-1/p)^{-1}$, preserving necessary order conditions on the labels. The original comparison can be restricted by initial residues or preceding histories before taking these upper bounds.

Conditional on feasible preceding histories at a split prime in $Q$, the three sizes are known from $i,j,l$. The following estimates are uniform in the rest of the histories.

* At $p^r\Vert q$, substituting $y$ for $x$ at fixed $z$ gives the inverse determinant $p^{-r}$ and costs at most $p^{-r}m_p(j)/m_p(i)$ as in P §2. If $k=1$ integrality alone also costs at most $p^{1-r}$, since $r-1$ additional digits on the expanding side must agree. For $k>1$ the assumed ratio is at most $p$. This proves the factor $p^{-r}\min(p,a_p)/b_p$ before test normalization. Outside $Q$ the cost is $p^{-r}$.
* At an unchanged prime dividing $D$, ignore the output and keep just the input arm test, giving at most $1+O(p^{-1-1/16})$ at a tested prime and one otherwise. The same bound works at any unchanged level with $b_p=1$.
* At any other unchanged level in $Q$ with $b_p>1$, $1-u$ and $u$ are units on both sides. Substitute $y$ for $x$. With uniform $y,z$ on their supports and the recovered pin required to be feasible, the factor outside this new probability is exactly $1/b_p$. At untested primes this suffices. If either test has constant weight $1-1/p$, the same estimate holds after normalization.

For the last case suppose both history pairs carry the nonconstant rule. All three near cosets have the same size $d$ and the same projected coset. Under uniform inputs on the two **full** endpoint cosets the recovered pin is uniform on a coset of size at least $d$, since the two coefficients are automorphisms. Unless this coset is the pin coset, the fraction landing in the latter is at most $1/p$, by subgroup indices. At most $O(p^{-a})$ further mass is in the pin support away from its coset, by cardinality. The actual endpoint laws are within $O(p^{-a})$ of these uniform laws. Hence in this case even after dividing by $1-1/p$ the integral inside the factor $1/b_p$ is at most one for large $p$.

If the recovered coset is the pin coset, consider the event that both endpoint symbols lie in their cores and agree on the next first-side digit. It has probability at least $(1-O(p^{-a}))/p$ under the actual endpoint laws. Under full uniform cosets the probability is $1/p$ even with either endpoint fixed. Trimming both costs $O(p^{-a}/p)$ and the density ratios on their cores are $1+O(p^{-a})$. The same reasoning includes the averaged free digit. On this event the recovered pin either fails feasibility or belongs to its core and agrees through the same digit, since $1-u$ is a unit. The test excludes the latter possibility. This proves the upper bound $1+O(p^{-1-a})$ inside the factor $1/b_p$. This summable error matters when many widths have ratios close to one.

Thus by successive conditioning the comparison at fixed rotation and initial residues costs at most
$$
                   O\left(\pi_i\pi_l C_0^{\omega(q)} K_{ij}(u)\right).       \tag{9}
$$
Here $C_0$ can be fixed before §3. Only the rule for the **number** of continuations was used to keep (3) independent of the later symbols.

## 6. Summing with the two endpoints in the correct order

When the direction lemma is imposed on the arms, choose the output $y$ so that
$$
                  T_j N_{ij}^{1/512}\ge T_l N_{il}^{1/512}.
$$
The input measure in (9) is then at most $\pi_i\pi_j(N_{ij}/N_{il})^{1/512}$. Fix $i,j$ and sum over rotations. There is at most one $l$ per rotation. Both arms are in the chosen direction from the pin, so (4) applies to $i,j$. If at least one of $N_{ij},N_{il}$ is at least $V\ge1$, we have
$$
       (N_{ij}/N_{il})^{1/512}\le N_{ij}^{1/256} V^{-1/512}.
$$
Using (4), then summing $\pi_i\pi_j$, bounds the total for primes through $2U$, **even with the extra factor $q^{2\lambda}$**, by
$$
                     O\left((\log(2U))^{O(1)} V^{-1/512}\right).            \tag{10}
$$
An ordered comparison costs at most a factor two for the choice of output. In the close case of §4, where no direction was imposed, choose the larger of $T_j,T_l$ to be the output. Then $\pi_l\le\pi_j$ and the unrestricted bound after (4) gives
$$
                       O\left((\log(2U))^{O(1)} L_*\right)                  \tag{11}
$$
with the same extra factor. Neither estimate assumes independence of the two endpoint residues in a comparison.

### Large changes

For largest changed prime $p>Y$ in a dyadic interval $[U,2U)$, the part with $\max(N_{ij},N_{il})\ge U^{1/100}$ costs $O(U^{-1/51200+o(1)})$ by (10). In the close case this part is empty, since $2U>Y$ and $L_*<U^{1/100}$ at large $H$.

When both quantities are smaller, in **either** orientation the changed factors together are bounded by $U^{1/100} C_0^{\omega(q)}/q$. Indeed the product of all $a_p$ is at most $N_{ij}$. At unchanged primes use just the first input test and discard output restrictions. We can therefore impose an event on the histories of either arm strictly before $p$ at the cost of its $K_{>p}$-mass, by taking that arm as input and integrating the later levels first. At this point use the original input measures, so no ratio of selector probabilities occurs. The initial size restrictions can be discarded after the uniform estimate on the later levels. There is no need for the ordering used in (10) here.

The Euler sum of $C_0^{\omega(q)}/q$, including rotations through $2U$, is $(\log(2U))^{O(1)}$. Requiring a particular $p\in[U,2U)$ gains $O(1/U)$. Hence the fewer than $U^{4/5}$ exceptional largest primes give $O(U^{1/100-1/5+o(1)})$. For a regular largest prime the ordinary estimate gains $O(U^{-9/400})$ by the following version of P §6.

* A surviving history lacking the prevalent type has $\mu$-mass $O(p^{1/400-b})$ by prefix deletion. Use (8) paired with an arbitrary history.
* On three prevalent histories, an omitted endpoint can be taken as input and fixed in the substitution for the pin. Its omitted mass is $O(p^{-1/16})$. If only the pin is omitted, condition on the pin. On two endpoint cores the cost at this change is $O(p^{-r})$ uniformly in the pin lift. Indeed the two full cosets have common size $d$ and common projection size $j_0$. In the recovered pin one unit coefficient supplies $j_0$ projected elements and the other supplies $d/j_0$ kernel elements, giving this estimate by [OS §3](../pin-depth/one-sided-chain.md). The pin omission now pays its own $O(p^{-1/16})$ mass.
* On three cores the first orders of the arms differ and are both at most the prevalent depth $t$. Let $s$ be the last depth having a $\nu$-atom of mass $>1-p^{-b}$, allowing depth zero. If the smaller order is below $s$, one history forces disagreement with this atom on its core. Otherwise the larger order arm has equal projected labels at depth $s+1\le t$, with each such label of mass below $p^{-b}$. Each surviving prefix has conditional mass at least $p^{-1/400}/2$ in $T_0$ on its core. Thus the disagreement event, or each label event in the second case, has $\mu$-mass $O(p^{1/400-b})$. Apply (8), summing the errors over disjoint labels as in M (7).

The regular contribution is $O(U^{1/100-9/400+o(1)})$. These estimates give a summable power saving over dyadic $U$, and $o(\eta)$ in total if $R$ grows.

## 7. Small changes and outcome

If there is no $R$, (10) at $U=H,V=1$ bounds the remaining comparisons by a constant, including nonidentity units. Cauchy–Schwarz on group weights proves (1) as in M §6. Now suppose $R$ exists.

In the separated case, use (10) with $U=Y$ and $V=L_*$. Even including all comparisons with changes through $Y$, their cost is $o(\eta)$ since $\log L_*=R^{1/10}$ dominates $\log\log Y$. Join all distinct arms in each originally large group.

In the close case, for changes through $Y$ and $\log q\ge F$, (11) at $U=Y$ gives cost
$$
          O\left((\log(2Y))^{O(1)} L_* \exp(-2F/\log(2Y))\right)=o(\eta)
$$
since $9/20-9/50=27/100>1/10$. Below this threshold use the original successes of §4.

* For kind 1 join arms with at least $(c_0\eta)^2/2$ overlap in their successful fractions. The independence number is $O(\eta^{-2})$ by M §6. Each shared hit implies the prime divides $D$ since the endpoint difference has larger first order than either arm. Thus $\log(4q)\gg \eta^2R^{4/5}\log R>2F$ at large $R$. There is no joined pair left at these small denominators.
* For kind 2 join every pair. As in P §7 revert to the comparison before bounding with (9). On the whole chain, including the joint level, replace the two input probabilities by the product of all three probabilities to the power $2/3$. This preserves the weight on each feasible triple by uniformity of the complete labels. At unchanged nonsingular primes the OS §4 stability estimate gives a factor $\exp(-c p^{-1/4})$ at a mismatch since matched additive cosets have equal sizes and projected depths. Our extra constant tests only replace a normalized factor by one on specified histories, where the untested bound applies. At all other unchanged nonsingular primes the normalized costs are at most $1+O(p^{-1-1/16})$ when tested and one otherwise. There are $O(1+\log q)$ changes and singularities and their combined determinant cost is $O(q^4)$ by OS §4. At least a constant times $\eta R^{4/5}$ first-arm mismatches remain off these primes. They are determined before the corresponding symbols. The conditional multiplier argument there gives cost $O(q^4)\exp(-c'\eta R^{4/5-1/4})$ per rotation. This sums to $o(\eta)$ since $4/5-1/4-b=21/40>9/20$ and there are $\exp(O(F))$ rotations through $\log q<F$.

For large fixed $H$ the joined weight costs less than half the reserve. Select arms independently with probabilities given by their weights. Delete at most one arm per selected edge and leave originally small groups alone. The expected retained count is $\gg\eta\Omega n^2$ and each group contributes $O(\eta^{-2})$. There are boundedly many groups per pin and length, giving
$$
                \sum_xD_x(P)\gg\eta^3\Omega n^2
                      \gg R^{3/200}n^2/\sqrt{\log(2n)}.
$$
This completes the proposed proof.

## 8. What the width hypothesis permits

If every transition is uniform and every support has size a power of its own prime, the dependence of the widths on the initial residue alone is **automatic**. Conditional on $i$, each complete label has the same probability, the reciprocal of its fiber size. Along a path this is the reciprocal of the product of its widths. Unique factorization now fixes each prime exponent from $i$. This observation also occurs in [the axis argument](axis-switches.md). In particular when the split part is squarefree the result includes arbitrary adaptive uniform laws on additive cosets, with no common centers, sizes or directions assumed.

For example reserve distinct nonsplit labels for all strings of point, horizontal line, vertical line and full plane types over a chosen list of squarefree split primes. Given a string let the supports have the indicated types and allow their translations to depend on all earlier symbols. Every such string is feasible. To make the strings equally likely allocate $\prod_p p^{2-d_p}$ distinct labels to a string of sizes $p^{d_p}$, taking a sufficiently large power of 3 for the initial modulus. At every prime the earlier unweighted joint product is $p^2$ and both unweighted projected products are $p$. The opposite projections in [Endpoint weights (1)](endpoint-weights.md) give $A_p=p$ too. A point pin and opposite lines through it can attain the full local loss. Inequality (4) is a statement about **sums** over rotations, allowing such individual comparisons.

The same theorem holds on every fixed positive fraction with an adjusted density parameter, yielding the usual almost-all-pins and tree consequences in [graph assembly](../pin-scales/graphs.md). The additional rooted input for graphs with cycles is specified there. A remaining question is how to use (2) with widths depending on actual split histories. In (10) we fixed $i,j$ **before** summing over rotations. Prescribing further histories could change their probabilities under the substitution in §5. The [higher-power extension](deep-widths.md) permits arbitrary variation under a condition on the projected sizes. Unrestricted [Erdős 604](https://www.erdosproblems.com/604) remains open here.

Run the [standard-library checks](check_widths.py) and compare to the [saved output](widths-results.txt). They exercise the divisibility and spacing argument, the product expansion, the orientation cost and local substitutions. These finite identities do not certify the analytic estimates.
