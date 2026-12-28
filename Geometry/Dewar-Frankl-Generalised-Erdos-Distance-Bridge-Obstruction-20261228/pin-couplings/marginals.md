# Sharp pinned distances with no hypothesis on the marginal laws

**28 December 2026 · AI-assisted proof candidate for independent review**

[Project index](../README.md) · [Earlier chain argument](balanced.md) · [Finite checks](check_marginals.py) · [Output](marginals-results.txt)

## 1. Claim and scope

Let $0<\epsilon,\delta<1$, $Q\le m^{1-\epsilon}$ and let $S$ be any nonempty set of Gaussian residue classes modulo $Q$. Draw a uniform member of $S$. Reveal its nonsplit coordinates (including 2) jointly, then its split prime powers in **decreasing order of the rational prime**. At a level compare all positive next-symbol probabilities, including at different feasible histories. Let $D_p$ be the largest divided by the smallest at the level for $p^k\Vert Q$, $p\equiv1\bmod4$. Bound the analogous ratio at the joint level by $C\ge1$, taking ratio one for an empty level.

Suppose for every split level and all $U\ge2$ that
$$
 D_p\le C p^{1/100},\qquad
 \sum_{\substack{p\mid Q,\ p\le U\\p\equiv1\bmod4}}\frac{D_p}{p}
       \le C+10^{-5}\log U .                                             \tag{1}
$$
Among the Gaussian integers in $[0,m)^2$ reducing into $S$, keep any fraction at least $\delta$, giving a set $P$ of $n\ge2$ points. Write $D_x(P)$ for its positive distance count at $x$. We propose
$$
          \boxed{\displaystyle\sum_{x\in P}D_x(P)
                \gg_{\epsilon,\delta,C} n^2/\sqrt{\log(2n)}.}               \tag{2}
$$

This includes **every equal-branching chain** and all chains with $D_p\ll(1+\log p)^\nu$ for fixed $\nu<1$, with the stated joint-level bound. Indeed the reciprocal sum is then $o(\log U)$ by the reciprocal prime bound. Sparse exceptional levels can have power distortion. See [the companion proof](support.md) for a different condition allowing tiny positive probabilities and [the selector family](selector.md) for separation from older tests. Prime powers are arbitrary. There is no requirement on any individual unconditional projection. In particular the statement removes condition 2 of [Unequal probabilities](balanced.md) (UP) and enlarges the distortion range in its §8. It has no sparsity assumption on the split prime divisors, unlike the separate [angular argument](../angular.md), which allows unrestricted transition laws.

The proof uses [Equal branching](global-mask.md) (EB), UP, the [congruence proof](../pin-scales/crt-pins.md) (CP), and the [one-band sieve](../pinned-604-additive-sets/sieve.md). The idea of overlapping successes comes from [the sparse rectangle argument](overlap.md) and the single-class observation in [Concentration §2](concentration.md). Here we use the sieve and rotations of the congruence model directly. We do not assume the recent general distance preprints.

At a prime where no projected residue has intermediate probability, the order at a change is usually forced. If many primes have intermediate probabilities, **omit a whole initial range of sieve tests**. This gains arms. Two endpoints hitting the same specified residue while the pin misses it force a large denominator. The comparison estimate will pay for omitting the tests. We compute these probabilities on dense classes of the actual set so predictions survive passage to a positive fraction.

## 2. Which primes to leave untested

Write $s=|S|$, $M=\lceil m/Q\rceil$, $X=M^\theta$ for sufficiently small fixed $\theta>0$. We work at large $m$ where $n\asymp_\delta sM^2$ and $\log X\asymp_{\epsilon,\theta}\log(2n)$. Let $\mu$ be uniform measure on $S$. Let $T_0$ consist of classes containing at least $\delta M^2/4$ points of $P$. Its $\mu$-mass is bounded below in terms of $\delta$, since each class contains between $(M-1)^2$ and $M^2$ available sites. Denote by $\nu$ the uniform law on $T_0$.

Fix one of the two split sides at each $p^k\Vert Q$, using it throughout the tests. Call $p$ mixed if some residue on that side at some depth from 1 through $k$ has $\nu$-mass in
$$
                  [p^{-1/100},1-p^{-1/100}].
$$
Take a sufficiently large fixed dyadic $H$. Among dyadic intervals $[R,2R)$ with $R\ge H$ and at least $R^{1/2}$ mixed primes choose the largest $R$, if any. Set
$$
 Y=\exp(R^{1/10}),\quad \eta=(2R)^{-1/100}
$$
in that case, called the mixed case. Otherwise use $Y=H$ and $\eta=1$. In the mixed case $\log m\ge\log Q\ge R^{1/2}\log R$, so $2R<Y<X$ for sufficiently large $H$. In either case any dyadic interval $[U,2U)$ meeting $(Y,\infty)$ contains fewer than $U^{1/2}$ mixed primes.

Remove from $T_0$ every class having a prefix, immediately before some split level $p>Y$, with conditional $\mu$-probability of $T_0$ below $p^{-1/400}$. The resulting $T$ loses at most $Y^{-1/400}$ in $\mu$-mass. Take the maximal deficient prefix sets under inclusion. They are disjoint and each loses at most that fraction. All deficiencies and marginal laws use the **original** $T_0$. In particular we need no lower bound on the density of $T$ itself inside a surviving prefix.

Test just the split primes $Y<p\le X$. Outside $Q$ require order zero on one side of the arm $y-x$. Inside $Q$ use UP §2 with $a=1/8$, $\tau=1/16$ and the fixed first side, as follows.

* Given each of the two histories, a conditional law is near if within $\ell^1$ distance $p^{-a}$ of a uniform additive coset. Its core consists of coset members with relative probability error at most $p^{-\tau}$. Project each near coset on the first side, getting a residue of depth $t$ between 0 and $k$.
* If both laws are near with the **same projected coset**, forbid the two core points to agree on that side through depth $t+1$. When $t=k$ this uses one free digit. On those full-depth history pairs give weight $1-1/p$ if either point is outside the core. Give weight one to all other allowed pairs with matching projected cosets. On all other history pairs use constant weight $1-1/p$.
* A mismatch is a history pair where either law is not near or their depths differ. In particular distinct projected cosets at equal depth need not be mismatches.

Write $W$ for the product of the actual arm weights and
$$
    \Omega=\prod_{\substack{Y<p\le X\\ p\equiv1\bmod4}}(1-1/p)
                \asymp \sqrt{\log Y/\log X}
$$
by Mertens in the fixed progression. All positive weights are at most one. Only points of $P$ with classes in $T$ will be used.


## 3. A reserve of arms and a bound on exterior orders

Average the free-digit tests within $Q$ over uniform lifts and divide each tested level within $Q$ by $1-1/p$. Let $K_{>U}$ be the product of these normalized factors for levels above $U\ge Y$. For functions on $S$, EB (2) gives
$$
 |\mathbb E_{\mu\times\mu} K_{>U} f(x)g(y)-\mu(f)\mu(g)|
           \ll U^{-1/16}\|f\|_2\|g\|_2 .                                  \tag{3}
$$
Indeed the cores omit $O(p^{-\tau})$ in both the conditional law and the approximating uniform coset. The forbidden row and column probabilities are at most $(1+p^{-\tau})/p$. In the nonconstant test the conditional mean forbidden probability is $1/p+O(p^{-1-\tau})$ by uniform coset counting, with the same row bound controlling the cost of omissions. This also holds for the free-digit case. These are exactly the inputs to the telescoping martingale proof in EB §3. Neither this step nor the choice of first side uses a marginal condition.

For any two subsets of $T$ the total $W$-weight on their ordered arms, with zero displacements excluded, is bounded below by a fixed positive multiple of $\Omega n^2$ times the corresponding integral of $K_{>Y}$, less $O(n)$. For the upper bound use a constant multiple of the same quantity before diagonal deletion. As in EB §3, apply the one-band sieve to each class pair on the free coordinates of side $M$. Each free test is a single surjective affine congruence on their difference. The endpoints occupy a fixed fraction of this box for the lower bound. These bounds and (3) give total weight $\asymp\Omega n^2$.

In the mixed case fix one witnessing class $C_p$ at each mixed prime of the chosen interval and call $x\notin C_p,\ y\in C_p$ a success. Here membership refers to the one projected residue, including its chosen depth. Give these primes equal probability and write $w(x,y)$ for the fraction of successes. Both sides of each cut in $T_0$ have $\nu$-mass at least $\eta$, and one has mass at least $1/2$. The losses $Y^{-1/400}$ and $O(Y^{-1/16})$ are $o(\eta)$ as $R$ grows. Thus (3) and the preceding lower sieve give
$$
                   \sum_{x,y} W(x,y)w(x,y)\gg\eta\Omega n^2 .
$$
Keep only arms with $w\ge c_0\eta$ for sufficiently small fixed $c_0>0$. They have total weight $\gg\eta\Omega n^2$. Without the mixed case keep all arms of positive weight.

We need to control the untested primes outside $Q$. For an arm of squared length $d>0$ impose
$$
 \sum_{\substack{p\le Y,\ p\nmid Q\\p\equiv1\bmod4}}v_p(d)\log p
                 \le B,\qquad B=C_0\eta^{-1}\log Y .                         \tag{4}
$$
This costs at most half our reserve for large fixed $C_0$. To see this, count either side at $p$ to order at least $j$ by the auxiliary condition of the one-band sieve. It costs $O(\Omega n^2/p^j)$ for $p^j\le M^\lambda$, with fixed small $\lambda>0$, since $p\nmid Q$. The sieve is applied on full boxes for each class pair and the averaged internal factors sum by (3). In the mixed case $Y=M^{o(1)}$ uniformly as $m\to\infty$ by the lower bound on $\log m$ in §2, and the same holds for fixed $Y$. At the largest such $j$ the bound therefore costs $O(\Omega n^2 M^{-\lambda/2})$. Even counting all larger orders up to $\log(2m^2)/\log p$ at this last bound gives negligible total error. Sum the geometric series and use $\sum_{p\le Y}(\log p)/p\ll\log Y$. Markov's inequality proves the claim.

Group arms by pin, length and orders above $X$ as in CP §4. There are boundedly many groups per pin and length. A ratio $u=(z-x)/(y-x)$ in a group has reduced denominator norm $q\le2m^2$. Its prime factors are split and divide $Q$ or are at most $Y$. The part outside $Q$ is $\le e^B$ by (4), since the absolute change of either order is at most the sum of the two orders at that prime. Now $B=o(\log m)$, including when $R$ grows. Thus the list of possible ratios still has size $m^{o(1)}$. Use CP §6 for the part supported on $Q$ and at most $O(e^{2B})$ extra choices for the remaining signed orders.

In each group of at least four arms delete any arm admitting a comparison of denominator norm $>M^{1/2}$. Such an arm admits a second distinct nonreal rotation in that group. By the two-rotation bound CP (4) and the list size this loses at most $n^2m^{-\xi+o(1)}=o(\eta\Omega n^2)$ for fixed $\xi>0$. Leave smaller groups alone. Thus in the larger original groups only moderate denominators remain.

## 4. Comparison estimate at a large changed prime

Use weight $W(x,y)W(x,z)$ for comparisons. For a fixed nonidentity rotation $u$, $q\le M^{1/2}$, the ordinary upper bound in units of $\Omega n^2$ is a constant times
$$
 b(q)=\frac1q\prod_{p\mid q}\frac{D_p}{1-1/p},                              \tag{5}
$$
where $D_p=1$ outside $Q$. This follows from EB §4 and UP §2. At level $p^k$ with $p^r\Vert q$, substituting the two endpoints for the pin and first endpoint costs $p^{-r}$ and the ratio of conditional probabilities costs at most $D_p$. At unchanged levels keep the first-arm test, with summable relative errors $O(p^{-1-\tau})$ on tested levels. Untested levels need no test factors. These are successive conditional estimates, valid on each earlier history. The upper sieve on full boxes after fixing classes modulo $Qq$ has side $\gg M^{1/2}$ and is paid only once. No exterior prime dividing $q$ is tested.

For large $U$ we have
$$
 \sum_{\substack{q\ge1\\p\mid q\Rightarrow p\le 2U,\ p\ {\rm split}}}
    2^{\omega(q)} b(q) q^{1/\log(2U)}
                   \ll_C U^{1/1000}.                                       \tag{6}
$$
Indeed the local excess is $2D_p/((1-1/p)(p^{1-1/\log(2U)}-1))\le 20D_p/p$ for $5\le p\le2U$ and large $U$. Use (1) and $O(\log\log(3U))$ for the exterior reciprocal sum. With a specified factor $p\in[U,2U)$ required, (6) also gains $O_C(U^{-99/100})$ by extracting its local excess. There are at most $4\cdot 2^{\omega(q)}$ rotations per $q$.

**Claim.** In the same units, moderate comparisons ($q\le M^{1/2}$) whose largest changed prime $p$ lies in $[U,2U)$ and exceeds $Y$ cost $O_C(U^{-1/200})$, with the fixed sieve and density parameters understood.

Such $p$ divides $Q$ and $p\le X$. By (6) we can discard $\log q>\log^2(2U)$ at cost $O(U^{-1+1/1000})$. Mixed $p$ cost $O_C(U^{1/1000+1/2-99/100})$ in total. Consider a nonmixed $p$. If either arm has a mismatch at $p$, defer it to §5.

Otherwise all three conditional laws are near with the same first depth $t$. Their cosets have the same size, since their sizes are powers of $p$ within a factor $O(D_p)$ by comparison of core atoms. In the changed-level calculation the contribution with any point outside its core gains $O_C(p^{-\tau+1/100})$ over (5). After the substitution in (5) the two endpoints have independent conditional laws, so each misses its core with probability $O(p^{-\tau})$. On their cores dominate them by constant times the two full uniform coset laws. The recovered pin is uniform on a coset of at least the common size $h$ by the two projection and kernel counts in EB §5. One coefficient is a unit on the first side, giving projection size $p^{k-t}$. The other is a unit on the second, contributing at least $h/p^{k-t}$ points to the kernel. The pin has at most $O(D_p p^{-\tau}h)$ positive atoms off its core by comparing their probabilities with a core atom. This proves the saving.

On core triples, the first orders of the two passing arms differ. If the projected pin and endpoint cosets agree, passing forces order $t$, even in the free-digit case. Otherwise the two labels fix the order below $t$. Thus the smaller order $j$ satisfies $j<t$.

Let $l$ be the deepest level through $k$ at which a residue has $\nu$-mass $>1-p^{-1/100}$, allowing depth zero. If $l<k$, every residue at depth $l+1$ has mass $<p^{-1/100}$. Both facts refer to $T_0$. For a surviving history with a near law, the conditional $\nu$-probability of its core is $1-O(p^{-\tau+1/400})$ by §2. Consequently for any fixed depth $i$ and residue $b$ the $\mu$-mass of surviving near histories with $t\ge i$ and projected coset label reducing to $b$ is at most
$$
                         2p^{1/400}\nu(b).                                \tag{7}
$$
Indeed at least $p^{-1/400}/2$ of the $\mu$-continuations of each such prefix belong to $T_0$ and give this residue.

If $j<l$, at least one of the two histories on the smaller-order arm disagrees with the heavy residue through $\min(t,l)$. For that history **all** core continuations lie outside the heavy residue at depth $l$. This gives mass $O(p^{-3/400})$ by the argument of (7), without summing over $t$. If $j\ge l$, the larger-order arm has two matching labels through $l+1$. Each individual label event has mass $O(p^{-3/400})$ by (7), and the events are disjoint on each endpoint. By (3) their equality has $K_{>p}$-mass $O(p^{-3/400}+p^{-1/16})$, summing the errors by disjointness. The single exceptional history in the first case has the same bound paired with an arbitrary history.

In either case orient the indicated arm first. The event uses only its histories strictly above $p$. Since all earlier levels are unchanged, one can drop all output conditions there and bound by its $K_{>p}$-mass times (5), as in EB §5. Reversal uses $1/u$ and preserves $q$. Combined with (6) this costs $O_C(U^{1/1000-3/400})$ or less. This replaces the old small-list argument, including its marginal hypothesis.

## 5. Mismatches, including growing distortion

Orient a mismatched arm first. Count previous mismatches on it at tested primes in the same dyadic interval, strictly above $p$. If fewer than $J=\lceil\sqrt U\rceil$ precede it, the sum over $p$ of the corresponding $K_{>p}$-masses is $O(J)$. Indeed the partial products are bounded by a constant times $K_{>2U}$ by the reciprocal prime sum on $[U,2U]$. Each full history pair has at most $J$ qualifying positions and (3) bounds the mass of the common product. As in §4, charge each event by its mass times (5). Extracting the local excess in (6) gives total cost $O_C(JU^{1/1000-99/100})$.

With at least $J$ previous mismatches, use UP §§3–5 on the entire chain. On a successful triple of labels replace each ordinary factor $f(x)g(y)$ by $(f(x)g(y)h(z))^{2/3}$ for the three next-symbol laws, including the joint level. The product is unchanged since the three path probabilities are $1/s$. Additional free digits used for integrality and the sieve keep their original weights.

At an unchanged split level $v$ where $u,1-u$ are units, the untested sum of the replacement factors is at most one by the geometric mean of the three pair laws. For deficit $\zeta$ from one, UP §§3 and 8 give distance $O(D_v^2\sqrt\zeta)$ in $\ell^1$ to uniform cosets, matched under $(1-u)x+uy=z$ when the error is sufficiently small. The constants here are absolute. This uses pairwise distances $O(\sqrt\zeta)$, comparison of supports at cost $O(D_v)$, and passage to uniform pairs at cost $O(D_v^2)$.

* At a tested mismatch the deficit is $\gg v^{-2a}/D_v^4\gg_C v^{-29/100}$. Otherwise the matched cosets witness nearness and equal depths, since the multipliers are units on both sides. The first-arm test already gives the constant $1-1/v$.
* For other tested levels the sum with the first test is at most $1-1/v+O(v^{-1-\tau})$. This follows at deficit $\ge1/v$ immediately. At smaller deficit the stability error is $O_C(v^{-1/2+2/100})=o(v^{-a})$, so the matched cosets are the chosen ones by uniqueness. When the test is active on the cores, uniform matched coset inputs agree at the test digit with probability $1/v$ even after fixing any one of the three labels, as in UP §4. Thus all three are in their cores on a fraction $1-O(v^{-\tau})$ of these agreements, and their weights there are at least $1-O(v^{-\tau})$ times the uniform pair weight. Removing this contribution proves the estimate. For the averaged free digit use its exclusion probability $1/v$ on core pairs. Constant tests are immediate.

At the joint level, changed levels and singular unchanged levels compare the new factor to the old one pointwise, paying at most the local ratio to power $2/3$. In lowest Gaussian terms $u=\alpha/\beta$, every singular unchanged rational prime divides $0<N(\beta-\alpha)\le4q$. Hence (1) bounds the total extra factor by $\exp(O_C(1+\log q))$. At most $O(1+\log q)$ previous mismatches are singular. At every nonsingular previous mismatch insert a multiplier $\exp(c_C(2U)^{-29/100})$ for sufficiently small $c_C>0$ before successive conditional summation. The decision precedes the current level, so the estimates still hold. Removing the multipliers on the required event saves a factor bounded by
$$
              \exp\big(O_C(\log^2(2U))-c'_C U^{21/100}\big)
$$
relative to (5), including the extra factor above. This suffices by (6) and finishes the claim. Dyadic summation gives $O_C(Y^{-1/200}\Omega n^2)$ for all moderate comparisons with largest changed prime above $Y$.

## 6. Shared successes and conclusion

If there is no mixed interval of the prescribed size, $Y=H$ is fixed. Equation (6) with $U=H$ bounds the remaining moderate comparisons by $O_{C,H}(\Omega n^2)$, including any nonidentity units. Small groups and the diagonal cost at most a constant times the arm weight. Cauchy–Schwarz on group weights gives $\gg\Omega n^2$ occupied groups, proving (2).

In the mixed case put $a_0=c_0\eta$. In each surviving group join two distinct arms when their successes overlap on at least $a_0^2/2$ of the chosen primes. The independence number is at most $2/a_0^2$. Indeed on an independent family of size $s'$ the count $F$ of successes at a random chosen prime satisfies
$$
                (s'a_0)^2\le\mathbb E F^2\le s'+(s')^2a_0^2/2 .
$$

At a shared prime with cut of depth $i$, the two endpoints agree modulo that side to depth at least $i$ while $v_{\mathfrak p}(y-x)<i$. Hence
$$
                 u-1=(z-y)/(y-x)
$$
has positive valuation there, so the prime divides $N(\beta-\alpha)$. Distinct shared primes give
$$
       \log(4q)\ \ge\ (a_0^2/2)\sqrt R\log R\ \gg R^{48/100}\log R.          \tag{8}
$$
For moderate comparisons with every prime factor $\le Y$ use (6) at $U=Y$, extracting $q^{1/\log(2Y)}$ by (8). Their joined weight in units of $\Omega n^2$ is
$$
      O_C\big(\exp(O(R^{1/10})-c R^{38/100}\log R)\big).
$$
This is $o(\eta)$, as is the bound in §5 for the larger prime factors. Both estimates apply to the groups originally containing at least four arms. Take $H$ sufficiently large.

Here a weighted graph step matters because some arm weights are less than one. Independently select each surviving arm with probability equal to its weight. In each originally large group delete at most one selected arm per induced edge until the remainder is independent. In smaller groups keep all selected arms. The expected total left is $\gg\eta\Omega n^2$ by §3 and the joined-weight bounds. Each group retains $O(\eta^{-2})$ arms. We therefore obtain
$$
    \sum_x D_x(P)\gg\eta^3\Omega n^2
          \gg R^{1/50} n^2/\sqrt{\log(2n)}
$$
in the mixed case, using the bounded number of groups per pin and length. This proves (2). The extra factor here is for the specified choice of dense classes and interval.

## 7. Consequences and limits

Every fixed positive fraction of $P$ meets the same hypotheses with a smaller density parameter. Applying (2) to any set of bad pins gives $\gg n/\sqrt{\log(2n)}$ distances at all but an arbitrarily small fixed fraction of pins, with constants allowed to depend on that fraction. The [graph assembly](../pin-scales/graphs.md) gives $\gg_G n^{v-1}/(\log(2n))^{b/2}$ injective labeled length records for a fixed connected graph with $v$ vertices and $b$ bridges at large $n$, also depending on (1), $\epsilon$ and $\delta$. Trees need only the pin result. Cyclic graphs additionally use the rooted bridgeless theorem in that note.

The exterior cutoff (4) is important. Merely dropping all tests through $Y$ and counting all denominators composed of the resulting primes would not justify the subpolynomial list used to delete large denominators. At the other end, (6) still spends a factor $D_p$ for each changed prime. Can that step be replaced by an averaged bound on the histories which support changes? Highly distorted chains, general sparse grids and unrestricted strong [Erdős 604](https://www.erdosproblems.com/604) remain open here.

## 8. Reproduction

Run `python3 -I check_marginals.py` with Python 3.10 or later and compare stdout with [the saved output](marginals-results.txt). The checks cover prefix deletions on nonuniform trees, the mismatch formula, both sets of exponents, the two witness choices in [the companion proof](support.md), shared residues of Gaussian rotations through two digits and independent random selection. The last check enumerates every outcome for seven weighted arms. These diagnostics do not prove the asymptotic estimates. The drafts await independent review.
