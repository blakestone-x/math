# Correlated congruences with equal branching

27 December 2026 · Proposed proof for independent review

This note addresses the large-energy case left open by [the correlated estimate](../pin-scales/correlated.md). The first result reaches the sharp pinned scale with unrestricted dependence between arbitrarily many distinct split primes, under an equal-fiber condition. We do not assume an energy saving, a product structure of the masks, or any partition into small blocks. There is also a version for prime powers.

## 1. Statements

As in [the congruence argument](../pin-scales/crt-pins.md), called CP, take $Q\le m^{1-\epsilon}$ for fixed $0<\epsilon<1$. Let $S\subset(\mathbb Z/Q)^2$ be nonempty. Take $P$ to be **any** subset of size $n\ge2$ of the Gaussian integers in $[0,m)^2$ whose residues belong to $S$, containing at least a fixed fraction $\delta>0$ of these allowed points. Write $D_x(P)$ for the number of distinct positive distances from $x$ into $P$.

**Theorem A.** Suppose $Q$ is squarefree with all its prime divisors split, that is, $p\equiv1\bmod4$. For every subset of the prime coordinates, suppose projection of $S$ onto those coordinates has equal nonempty fiber sizes. In the notation of the correlated estimate this is exactly $A=1$. Then
$$
               \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta}
                          n^2/\sqrt{\log(2n)} .                     \tag{1}
$$

**Theorem B.** The same bound holds with general $Q$ under the following conditions. Sample a uniform element of $S$. Expose the nonsplit coordinates jointly, then the split prime-power coordinates in **decreasing prime order**. At $p^k\Vert Q$ the history consists of the already exposed coordinates. Each feasible history has a fiber of possible next values. We require the conditional law on this fiber to be uniform on $d_p$ elements, with $d_p$ independent of the history. This is a condition on one chain of projections only. For each split $p$ use one of the two following hypotheses.

* $k=1$. If $d_p=1$, the unconditional distribution of the $p$ coordinate has either support size at most $p^\beta$ or largest atom at most $p^{-\beta}$, where $\beta=1/12$. For $d_p>1$ no additional condition is imposed.
* For arbitrary $k$, choose one of the two split projections to $\mathbb Z/p^k$ as the first projection. For every $j\le k$, its unconditional reduction modulo $p^j$ is uniform on its support.

Here nonsplit includes 2. In Theorem A, uniform fibers on all projections give the chain condition and uniform single-prime marginals, hence Theorem B applies. For example label every prime by an injective copy of the same finite alphabet (small enough for each prime). Any linear code over a finite field used as this alphabet gives uniform projection fibers on its image. The code may couple all coordinates. One can also use different alphabets and sizes under the stated hypotheses.

The bounds persist on all fixed positive fractions of $P$. Thus the tree argument of [Graph transfer](../pin-scales/graphs.md) applies directly, with the extra rooted input there for general graphs.

## 2. How to test a conditional fiber

Write $M=\lceil m/Q\rceil$, $s=|S|$, $X=M^\theta$ with a sufficiently small fixed $\theta>0$ and take a sufficiently large fixed $H_0$. As in CP, $n\asymp_\delta s M^2$ and $\log M\asymp_\epsilon\log n$ for large $m$. At split $H_0<p\le X$ outside $Q$ use the test of CP requiring first order zero for an arm $y-x$. At split $p\mid Q$ in this range we use the rules below. Set
$$
 \Omega=\prod_{\substack{H_0<p\le X\\ p\ {\rm split}}}(1-1/p)
                 \gg_\epsilon 1/\sqrt{\log(2n)}
$$
by Mertens' theorem for the fixed progression. All tests have weight at most one.

At a given split prime, use the two linear projections to identify the local ring with $\mathbb Z_p^2$, and take each allowed fiber modulo $p^k$ with free higher digits. Denote the current fibers for $x,y$ by $B_x,B_y$. Put $\alpha=1/6$. A fiber $B$ is near if some additive coset $H$ has $|B\triangle H|\le p^{-\alpha}|B|$. Choose such a coset deterministically whenever it exists. Under the first hypothesis of Theorem B, if $k=1$, $d_p>1$ and $B_x$ is near, designate as first side a projection of its chosen coset onto the full field, breaking ties deterministically. This exists since a singleton cannot be close to a fiber of size at least two. Use this same side for the other points whenever the pin $x$ and its history are fixed. In the other squarefree cases fix either side, and under the second hypothesis use its specified side. A chosen coset's projection onto this first side has the form $c+p^t\mathbb Z_p$ modulo $p^k$ with $0\le t\le k$. Call $t$ its depth. The projected uniform coset law is uniform on this projection.

Declare a **mismatch** when either fiber is not near, or when both are near but their first depths differ. This decision uses only the two histories. In the absence of a mismatch, consider the two projected cosets at the common depth $t$.

* If they agree and $t<k$, forbid $x,y$ to lie in their respective chosen cosets with equal first digits just after depth $t$, that is, equal projections modulo $p^{t+1}$. Take weight one on permitted arms and zero otherwise.
* If they agree and $t=k$ and both endpoints are in the respective chosen cosets, forbid agreement modulo $p^{k+1}$ on the first side. This is a test on the free digits.
* In all other cases, including mismatches, give the arm weight $1-1/p$.

The second case can be averaged in advance with local weight $1-1/p$ when reasoning about residue classes. Write $W_p$ for these local weights with that averaging, and $K_p=W_p/(1-1/p)$. For actual arms use the genuine free-digit tests instead. At every compatible pair of near fibers on which both points belong to the chosen cosets, passing forces the first order to be **exactly** $t$ if the projections coincide. Otherwise the order is determined by the first differing digit of the projected cosets, strictly before the end of their depth.

## 3. Mixing through the histories

Take independent uniform $x,y\in S$ for this section. For any initial interval of the descending tests, ending with primes $\ge R$ where $R\ge H_0$, set $K$ equal to the product of its $K_p$. We have
$$
      \left|\mathbb E K f(x) h(y)-\mathbb E f\,\mathbb E h\right|
            \ll R^{-\alpha}\|f\|_2\|h\|_2                           \tag{2}
$$
for all real functions on $S$, uniformly in the number of coordinates. Products can be empty.

Indeed at each current pair of histories the only nonconstant test on the current coordinate has forbidden row and column probabilities at most $(1+p^{-\alpha})/p$ by comparison with full cosets. Its mean forbidden probability is $1/p+O(p^{-1-\alpha})$. To see this, under the two full cosets, agreement of the next digit has probability $1/p$. Removing points in either coset missing from its fiber changes this by $O(p^{-1-\alpha})$ by the row bound on full cosets, and normalization contributes the same order of error. Thus $K_p-1$ has conditional mean $O(p^{-1-\alpha})$ and conditional operator norm $O(1/p)$ for the uniform fiber probabilities, by the absolute row and column sums.

For a proof of (2), normalize both functions to have norm one. Let $C_*$ be the maximum operator norm of the products over the initial intervals under consideration, including the empty one. Expand a product minus one by telescoping, with term $K_{>p}(K_p-1)$ at $p$. Replace each function in this term by its conditional mean through $p$ and decompose that as the mean on the earlier history plus the new martingale difference $\Delta_p f$ or $\Delta_p h$. The two old means contribute $O(C_* p^{-1-\alpha})$. For terms using a new difference, apply the local operator bound, then use nonnegativity of $K_{>p}$ on the two functions given by the conditional fiber norms. The resulting bound is
$$
               O(C_* p^{-1}(\|\Delta_p f\|_2+\|\Delta_p h\|_2)).
$$
Orthogonality and Cauchy–Schwarz over $p\ge R$ bound the total error by $O(C_* R^{-\alpha})$. Hence $C_*\le1+O(C_*R^{-\alpha})\le2$ for sufficiently large $H_0$, proving (2). In particular each product has total mass at most two.

Apply (2) to the indicator of allowed classes containing at least $\delta M^2/4$ points of $P$. As in CP §3 these have density bounded below in terms of $\delta$. Given a class pair, tests on free digits are surjective affine congruences in the difference of the free coefficient vectors. At a test with $t=k$ divide by $p^k$ before reducing modulo $p$. The [one-band sieve](../pinned-604-additive-sets/sieve.md) gives the lower bound on each dense pair and the upper bound on full classes, absorbing the exact factors $1-1/p$ already averaged in $W_p$. Thus the total weight of arms is $\asymp_{\epsilon,\delta}\Omega n^2$, even after deleting the diagonal.

## 4. Comparison weights

Group arms at each pin and radius by their orders above $X$ as in CP §4. There are $O_{\epsilon,\theta}(1)$ groups per pin and radius. For two positive-weight arms from $x$ to $y,z$ in a group write $u=(z-x)/(y-x)$ and $q$ for the norm of its reduced denominator. As in CP, only split primes dividing $Q$ and bounded split primes $p\le H_0$ can divide $q$. Each $p^r\Vert q$ corresponds to an order change by $r$ in absolute value, on both sides. The large-denominator argument of CP §6 uses only this support, the upper bound $q\le2m^2$ and $n\gg_\delta m^{2\epsilon}$. It removes $o(\Omega n^2)$ arms in groups of size at least four, after which only $q\le M^{1/2}$ remain there. Keep smaller groups as they are.

Consider the moderate comparisons $q\le M^{1/2}$. Their weight is the product of the two arm weights. For a fixed nonidentity $u$ impose integrality and the allowed classes of $z=x+u(y-x)$ on uniform independent lifts of $x,y$ modulo $Qq$. At each unchanged coordinate $p\mid Q$, $z$ is determined modulo $p^k$ from $x,y$ there. At a changed coordinate the extra $r$ digits determine $z$ modulo $p^k$. Thus in descending order we know the three histories before exposing the current fibers. On a history where the prefix of $z$ is disallowed the count is zero. At primes not dividing $Q$ that divide $q$, integrality alone costs $p^{-r}$ independently.

For clarity, the comparison count is bounded by $O_\delta(n^2)$ times the corresponding weighted probability on these lifts times the outside sieve factors. Indeed there are $(s q^2)^2$ original class pairs modulo $Qq$. Each leaves free side comparable to $m/(Qq)\gg M^{1/2}$. Apply the upper sieve on full boxes there for the first arm only, dropping the box constraint on $z$. For an unchanged $t=k$ test this supplies exactly the factor used in $W_p$, while at changed primes we drop the free test factors. At these primes we use only necessary conditions for two arms to pass, expressed on the current classes. In particular an impossible order change can be discarded even if a free digit of the second output is still undetermined. The outside tests use primes coprime to $Qq$ and contribute their own factors. As in CP the count before normalized probabilities is $\ll_\delta (s q^2)^2 (m/(Qq))^4\ll_\delta n^2$. Fix $\theta$ small enough for these uses. The same upper bound applies with any additional restrictions on the three histories. We may use either arm as the first by replacing $u$ with $1/u$.

At an unchanged tested coordinate the conditional weight is at most the first-arm mean
$$
                       (1-1/p)(1+O(p^{-1-\alpha})).
$$
If the histories give a mismatch and both $u,1-u$ are units at $p$, one gains a further factor $\exp(-c p^{-\alpha})$. Indeed, if either $B_x$ or $B_y$ is far from all cosets, its additive energy is at most $(1-c' p^{-\alpha}) d_p^3$ by the near-equality argument of CP §2. Cauchy–Schwarz applied to the two invertible dilates against the third fiber of size $d_p$ gives success at most $(1-c'p^{-\alpha})^{1/4}$. If both are near with different first depths, the dilated full cosets have different projected subgroup sizes, preserved by the units. The subgroups have the same size, since both sizes are powers of $p$ within relative $p^{-\alpha}$ of $d_p$. Their sum has size at least $p$ times that size. The uniform sum on the two dilates therefore lands in the third fiber with probability $O(1/p)$, with error $O(p^{-\alpha})$ from the two coset approximations. These estimates suffice also after normalization.

At a changed coordinate, the conditional probability is at most $p^{-r}$. In fact the substitution
$$
              x=A y+(1-A)z,\qquad A=-u/(1-u)
$$
has the Jacobian in CP (2), costing $p^{-r}$ and replacing the free inputs by independent uniform lifts in $B_y,B_z$, with $x$ required in $B_x$. The normalization is unchanged apart from the Jacobian because all three fibers have size $d_p$. This is the central use of equal branching. The same estimate holds at untested bounded primes. Thus each comparison costs, in units of $\Omega n^2$, at most a constant times
$$
              b(q)=\frac1q\prod_{p\mid q}(1-1/p)^{-1}.              \tag{3}
$$
The sequential bounds are valid by conditioning on all earlier coordinates. We will use them also with gains or restrictions on an initial interval of the histories.

## 5. What must happen at the largest changed prime?

Let $p>H_0$ be the largest prime dividing $q$. This is a tested split prime of $Q$. The other case, only bounded prime factors, sums directly in (3). All higher coordinates are unchanged. In particular $z$ there is an invertible affine function of $y$ for fixed $x$, and either arm can supply the upper sieve. We give a classification with two types of marked histories. A mark on $(x,y)$ at $p$ depends **only on the histories strictly before exposing $p$**, independently of the rotation. There is also a fixed set $\mathcal L_p\subseteq\mathbb F_p^\times$, of size at most $p^{3\beta}$, independent of the histories.

* Type I is a mismatch.
* Type II, specified below, is a difference already visible in two prefix-determined projected cosets with few possible labels. At a type II mark and an unchanged coordinate, if the first multiplier of $u$ modulo $p$ is outside $\mathcal L_p$, the conditional probability of a comparison is $O(p^{-\alpha})$. Here the side used for type II is always fixed in advance.

We show that either **one of the two arms is marked** or the contribution for this $u$ to the comparison bound in (3) gains a factor $O(p^{-\beta/3})$. At the largest prime, to charge a mark on a given arm, one can bound its contribution by (3) times the mass of the corresponding event under the original pair of histories weighted by $K_{>p}$. Indeed all earlier coordinates are unchanged. Discard there the restrictions on the second arm and its output. Use the $p^{-r}$ bound at $p$ and the uniform bounds at later coordinates. This estimate is valid with any added restrictions on the earlier histories of the given arm. We can reverse the two arms since $b(q)$ is unchanged.

Suppose neither arm has a type I mark. The three fibers are near and have a common first depth $t$ since the same side is used for the two arms. The cosets are $H_x,H_y,H_z$. The contribution where one of the three local values is outside its chosen coset costs $O(p^{-\alpha}p^{-r})$ conditionally. For $y,z$ use the substituted inputs in §4. For $x$, extend these two inputs to their cosets. The uniform recovered value is on a coset of size at least $|H_x|$. To see this, all three subgroup sizes equal some $h$. Their first projections have size $j=p^{k-t}$. Of the two coefficients $A,1-A$ one is a unit on the first side and the other a unit on the second. The first gives a subgroup with projection size $j$, and the other maps the kernel of that projection injectively on its second coordinate, giving at least $h/j$ elements of the kernel in the subgroup sum. Hence recovering a value in $B_x\setminus H_x$ costs $O(p^{-\alpha})$ before the Jacobian. This argument does not require equality of the three subgroups.

We may now require all three values to belong to their cosets. Their first-side projection labels modulo $p^t$ are fixed by the histories. The two orders differ, and their smaller value is some $j<t$ by the passing rule. In particular $t>0$. We treat the two hypotheses of Theorem B separately.

### Uniform projected prefixes

Use this case whenever the second hypothesis holds. Let $l$ be the deepest level $\le k$ at which the support size of the unconditional first projection modulo $p^l$ is at most $p^\beta$, permitting level zero. Write $C_p$ for this support. Declare type II on a compatible pair of histories if the two labels disagree modulo $p^{\min(l,t)}$. Include in $\mathcal L_p$ all ratios modulo $p$ obtained from triples $a,b,c\in C_p$ by
$$
        \frac{(c-a)/p^i}{(b-a)/p^i}\pmod p,\quad
            i=\operatorname{ord}_p(b-a)=\operatorname{ord}_p(c-a)<l.
$$
These ratios are defined using any lifts. There are at most $p^{3\beta}$ possibilities. At an unchanged prime with type II, if $x,y$ belong to their chosen cosets, the first-side ratio must be on the list since $z$ also has an allowed residue. Thus missing the list costs $O(p^{-\alpha})$ by the two near-fiber estimates.

At the largest changed prime, $j<l$ gives a type II mark on the arm with the smaller order. If $j\ge l$, the arm with the larger order has matching labels modulo $p^{l+1}$, where $l+1\le t$. Orient it as $(x,y)$. Define a partial label function of a single history by taking the projected coset residue modulo $p^{l+1}$ when the fiber is near and its depth is at least $l+1$. Each label event has probability at most $2p^{-\beta}$, because its conditional probability of producing that actual residue is at least $1-p^{-\alpha}$ and the unconditional projection is uniform at this level. By (2) the $K_{>p}$ mass of a pair with equal defined labels is at most
$$
       \sum_a \Pr(a)^2+O(p^{-\alpha})\sum_a\Pr(a)
                      \ll p^{-\beta}+p^{-\alpha}.
$$
Here and below the events in each sum are disjoint. Apply the initial-interval estimate above, giving the desired gain.

### Squarefree alternative

Here under the first hypothesis of Theorem B a near pin fiber with $d_p>1$ has the designated active side of depth zero. Consequently only $d_p=1$ requires attention. The two-dimensional residue is now fixed by the history. If the support has size at most $p^\beta$, mark type II when the first coordinates differ and use the same list construction at level one. The smaller order zero at a change indeed gives this mark. Uniform probabilities on the support are unnecessary.

Otherwise no type II marks are used. Every cell of the marginal two-dimensional law has mass $\le p^{-\beta}$. The order change requires $x$ to agree with $y$ on one side modulo $p$ and with $z$ on the other. On each side call an atom rare if its marginal mass is $\le p^{-\beta/3}$. Agreement at a rare atom with either arm costs $O(p^{-\beta/3}+p^{-\alpha})$ in $K_{>p}$ mass by (2), just as for the equal labels above. The remaining pin labels are in the product of at most $p^{\beta/3}$ nonrare atoms on each side. Their total probability is $\le p^{-\beta/3}$ by the cell bound, and their $K_{>p}$ mass with an arbitrary partner is $O(p^{-\beta/3}+p^{-\alpha})$ by (2). This proves the classification in both cases.

## 6. Summing over rotations

For any denominator norm $q$, there are at most $4\cdot2^{\omega(q)}$ rotations. Group by the largest prime divisor $p\in[R,2R)$ with $R$ dyadic. Finite initial intervals cost a constant by the Euler product at exponent one on a finite prime set. For large $R$, on support below $2R$ we have
$$
     \sum_q 2^{\omega(q)} b(q) q^{1/\log(2R)}
                                  \ll (\log(2R))^C                 \tag{4}
$$
by the geometric series at each prime, using $p^{1/\log(2R)}\le e$ and the ordinary reciprocal prime sum. Thus $\log q>(\log(2R))^2$ costs $O((\log(2R))^C/R)$. Below that threshold, (4) also shows that all contributions gaining $O(p^{-\beta/3})$ in §5 are summable over dyadic intervals.

We must handle a mark at $p$ on one arm. Orient that arm as the first, allowing a factor two. Set $J=\lceil R^{1/2}\rceil$. Consider its previous marks in the **same interval**, that is, at primes $p'>p$ below $2R$.

**Fewer than $J$ previous marks.** For fixed $p$ in the interval the sum in (4) at exponent one with the extra requirement $p\mid q$ is $O((\log(2R))^C/p)$, by extracting this one Euler factor with positive exponent. Multiply by the $K_{>p}$ mass of the event that this arm is marked here with fewer than $J$ previous marks. The sum of these masses over $p$ is $O(J)$. In fact $K_{>p}$ on the interval is bounded pointwise by a constant times the common product for primes $\ge2R$, since $K_{p'}\le(1-1/p')^{-1}$ and $\sum_{R\le p'<2R}1/p'=O(1)$. That common product has mass at most two by (2). For each history path at most $J$ positions qualify. Thus this part costs $O((\log(2R))^C J/R)$.

**At least $J/2$ previous type I marks.** All the corresponding primes are unchanged. Only $O(\log R)$ of them can have $1-u$ noninvertible, since in lowest Gaussian terms $u=a/b$ the bad primes divide $N(b-a)\le4q$, which is positive. By §4 each other such mark saves a factor $\exp(-c(2R)^{-\alpha})$. This bound holds for adaptive marks. Formally, multiply the local comparison weight by $\exp(c(2R)^{-\alpha})$ when the type I mark is present and the prime is nonsingular. The conditional estimates still hold with their original summable errors because the decision precedes the current coordinate. Integrate successively and undo the multiplier on the event in question. This gains $\exp(-c' J R^{-\alpha})$ over (3), sufficient by (4).

**At least $J/2$ previous type II marks.** If the given rotation hits fewer than $J/4$ lists in the interval, at least $J/4$ marked positions miss the list. Apply the same conditional multiplier argument with a fixed positive exponent, by the type II bound of §5. It remains to sum (3) over rotations hitting at least $J/4$ lists, counting only primes where the rotation is a unit. The following bound does not require any independence of the lists.

For a fixed $p'\in[R,2R)$ and a specified nonzero residue on its designated side, there are $O(1+U/p')$ rotations of denominator norm in $[U,2U)$ with that residue. Indeed $u\ne-1$ can be written
$$
                      u=(a+ib)/(a-ib),\qquad (a,b)=1,
$$
by rational scaling of $1+u$. The common ideal divisor of numerator and denominator divides $(2)$, so $a^2+b^2\le4q$. If the denominator is a unit at $p'$ the residue requirement is a nonzero linear congruence on $(a,b)$ modulo $p'$, of index $p'$. When $u$ is a unit there, $a-ib$ must be a unit on that side by primitivity at the odd prime. Ordering primitive vectors in each quadrant, the triangles of successive vectors and zero have disjoint interiors and area at least $p'/2$. This gives the claimed count in the enclosing disk. Axis directions and $u=-1$ cost only a constant.

Here $q\ge R$ and there are $O((\log(2R))^2)$ dyadic $q$ ranges to consider. Also $b(q)\ll \log(2R)/q$ by Mertens' bound since all prime factors are below $2R$. Thus for any one prime in the interval the sum of $b(q)$ over the individual rotations hitting its list is $O((\log(2R))^3 R^{3\beta-1})$. Summing over at most $2R$ primes and dividing by $J/4$ bounds this last case by
$$
                      O((\log(2R))^3 R^{3\beta-1/2}).
$$
This too is summable, since $3\beta=1/4$.

## 7. Conclusion

The remaining arms have total weight $\gg\Omega n^2$. The sum of the squares of the group weights is $O(\Omega n^2)$ by §6, with the identity and groups of size below four bounded by a constant times the total weight. Cauchy–Schwarz gives $\gg\Omega n^2$ occupied groups, proving (1) since the number of groups per pin and radius is bounded.

The proof uses the descending equal-branching structure to preserve the factor $1/q$ and the local unit losses even when future fibers depend on every previous choice. Removing that structure, especially when the conditional branch sizes can vary greatly, remains a separate problem. This proof also does not address arbitrary point sets outside the congruence model.

[Finite diagnostics](check_global_mask.py) · [Recorded output](global-mask-results.txt)

