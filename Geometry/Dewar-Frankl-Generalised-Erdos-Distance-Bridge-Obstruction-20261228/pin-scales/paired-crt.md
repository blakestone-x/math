# Completely arbitrary restrictions on pairs of comparable primes

27 December 2026 · Proposed proof for independent review

The [block congruence argument](regular-crt.md) required control of the maximum fiber size of a projection. Here we remove this requirement for pairs of comparable primes. The key extra arithmetic fact is that each odd prime where a rotation is integral but $1-u$ is singular costs **two powers** of that prime in the norm of the numerator of $1-u$.

## 1. Statement

Retain the notation of [the congruence argument](crt-pins.md), denoted CP, with $Q\le m^{1-\epsilon}$. Partition its prime factors into singletons and pairs. In each block $B$ allow any nonempty set of Gaussian residues modulo $\prod_{p\in B}p^{k_p}$, where $p^{k_p}\Vert Q$. Impose the product of these conditions in the square of side $m$. A singleton admits arbitrary exponents. For each ordered pair $p,r$ in a two-prime block with $p$ split, suppose
$$
                           p^{k_p}\le r^{2-\kappa}                    \tag{1}
$$
for a fixed $0<\kappa\le 1$. For instance all pairs of comparable primes with exponents one satisfy this with $\kappa=1/2$ for large primes. Finitely many bounded primes can have their own singleton or joint conditions, by the fixed-prime remark below.

For every subset $P$ of relative density at least $\delta>0$ in this restricted square with $n=|P|\ge2$, we obtain
$$
             \sum_{x\in P}D_x(P)\gg_{\delta,\epsilon,\kappa}
                                   n^2/\sqrt{\log(2n)} .              \tag{2}
$$
The two projections of a paired condition may be arbitrarily irregular.

Use $X=M^\theta$, $M=\lceil m/Q\rceil$, with a sufficiently large fixed $H_0$ and sufficiently small $\theta$ as in CP. Ignore blocks with no split prime for the local tests. For a block write $l=\min B$, $S$ for its allowed residues, $H$ for a closest additive coset and $d=|H\triangle S|/|S|$. The coset is a product over the block. Use exactly the masks of [the block argument, §2](regular-crt.md), with the threshold $d\le l^{-\rho}$, $\rho=\kappa/4$, for a near block and $l\le H_0$ for an exceptional block. That proof of the lower bound $\gg_\delta\Omega n^2$ for passing arms does not use any bound on fiber sizes and still works with this threshold since $\sum_l l^{-1-\rho}$ converges. Group as in CP §4 above $X$.

## 2. Summing with a singularity factor

Take a nonidentity rotation $u=\alpha/\beta$ in lowest Gaussian terms in a within-group comparison, and $q=N(\beta)=N(\alpha)$. Consider first $q\le M^{1/2}$. Use the local counting of CP §4 on $x,y,z=x+u(y-x)$, enlarging the sets to the allowed residues. Uniform lifts of $x,y$ in their masks give the local probabilities before multiplication by the ordinary sieve factors. As there, use the tests for the first arm only when sufficient for an upper bound. At an unchanged near block the ordinary upper sieve factor for tests with $t=k_p$ is averaged over the residue pair after imposing the tests with $t<k_p$. We measure local costs relative to the product of $1-1/p$ over tests in the block.

Let $U$ be the product of the odd primes in $Q$ at which $u$ is a unit but $1-u$ is not. At a split prime where this occurs on either side, it occurs on both since the two residues of $u$ are reciprocals. An inert prime already has norm $p^2$. Thus
$$
                    U^2\mid N(\beta-\alpha)\le 4q .
$$
We may **increase** every rotation bound by the factor $2\sqrt q/U$. Factor $\sqrt q/U$ locally as $\sqrt{q_B}/U_B$ per block, putting $q_B=\prod_{p\in B}p^{j_p}$ for the part of $q$ there and $U_B$ for the corresponding part of $U$. Split primes outside $Q$ dividing $q$ are bounded and contribute $p^{-j_p/2}$ by CP §4 after this adjustment.

### Unchanged blocks

Here $q_B=1$. Call a nonexceptional block with a split prime significant if $d\ge l^{-1+\rho}$. We have the following upper bounds on adjusted relative costs with an absolute $c>0$, for $H_0$ large enough.

* Significant blocks cost at most $e^{-cd}$. If $U_B>1$ the local adjustment gives a factor at most $1/l$. Otherwise $u$ and $1-u$ are units throughout the block. Dropping the tests in it, the additive energy argument of CP §2 over this finite abelian group gives success at most $1-c' d$. Relative normalization costs $1+O(1/l)$, absorbed since $d\ge l^{-1+\rho}$. In either case $d\le1$ by comparison with a singleton.
* Every other nonexceptional block having a split prime is near, with cost at most $1+O(d/l+1/l^2)$ by the block calculation of [§3](regular-crt.md). These errors are summable. Blocks with no split prime and exceptional blocks cost at most one.

### Changed blocks

Here $q_B>1$. Let $b=d$ for near blocks, $b=1$ otherwise. Dropping the test factors costs at most an absolute constant per changed block. For a near block some member of $x,y,z$ must lie outside $H$, since the first order at a changed prime would otherwise be the same in both passing arms.

First suppose every unchanged prime in the block has $1-u$ invertible there. Then use $(y,z)$ as the variables in the entire block. The inverse $x=A y+(1-A)z$ has integral coefficients, $A=-u/(1-u)$, and the change of measure costs $1/q_B$. In fact the changed factors give CP (2) and the other factors have unit Jacobian. As in CP §2 the contribution with some member outside $H$ for a near block costs $O(d/q_B)$. That argument uses only that $AJ+(1-A)J$ contains $J$ for the subgroup $J$ of $H$. Thus after the adjustment the cost is
$$
                                  O(b/\sqrt{q_B}).                    \tag{3}
$$

It remains to consider a pair with one changed prime $p$, $q_B=p^j$ with $j\ge1$, and its partner $r$ unchanged with $1-u$ singular there. Before adjustment, the cost is
$$
                          O\big(b\min(1,p^{k_p-j})\big).               \tag{4}
$$
Indeed, with $x,y$ fixed modulo the block modulus, integrality of $z$ requires agreement to $j$ digits on the expanding side at $p$. Thus even ignoring the first $k_p$ digits one pays the displayed factor over the remaining uniform lifts. If $x$ or $y$ lies outside $H$ count these class pairs first, paying $O(d)$ in the near case. For $z$ outside, change from $(x,y)$ to $(x,z)$, which preserves Haar volume since the local determinant of $u$ has absolute value one. Enlarge to all independent $x,z$ in the mask with $z$ outside $H$, retaining just integrality of $y=x+u^{-1}(z-x)$, and apply the same calculation on the opposite side. This proves (4) without a marginal assumption.

For odd $r$ the local adjustment includes $1/r$, so (4) becomes
$$
                 O\left(b\frac{p^{k_p/2}}{r}\,p^{-|j-k_p|/2}\right)
                       \ll b\,l^{-\kappa/2}p^{-|j-k_p|/2}.            \tag{5}
$$
For $r=2$, (1) implies $p^{k_p}\le4$, impossible at a split $p$.

### Convergence

At most $4\cdot 2^{\omega(q)}$ rotations have denominator norm $q$. The constant four is global and the factors two per changed prime are bounded by four per changed block. Sum (3) and (5) over all nonzero changes within one block, using both bounds to majorize the two cases without knowing $u$. The resulting contribution is
$$
                                 O(b\,l^{-\kappa/2}).
$$
Indeed (3) sums geometrically starting at $O(l^{-1/2})$, and the sum in (5) centered at $k_p$ is bounded. For significant blocks this is $O(d\,l^{-\kappa/2})$ if near, and $O(l^{-\kappa/2})$ otherwise. For a significant far block $l^{-\kappa/2}\le d l^{-\rho}$. Consequently the total factor for a significant block, including the unchanged term, is at most
$$
                       e^{-cd}+O(d\,l^{-\rho})\le1
$$
for large $H_0$. For a nonsignificant nonexceptional block with a split prime we have $d<l^{-1+\rho}$ and the total factor is at most $1+O(l^{-1-\rho})$. There are only boundedly many exceptional blocks and each costs a bounded amount.

Multiplying these upper bounds proves an $O(1)$ total after the normalization by $\Omega n^2$. The decomposition is valid even though $U$ depends on the specific rotation, because the bounds after adjustment depend only on $q$ and the original block data. CP §6 applies without change to larger denominators, giving (2). As in that argument the result holds inside every subset of fixed positive relative size.

## 3. More than two prime factors

The same result holds for arbitrary blocks $B$ with at most two split primes, allowing any number of nonsplit coordinates. Replace (1) by the condition at each $r\in B$
$$
              \prod_{\substack{p\in B,\ p\ne r\\p\ \mathrm{split}}}p^{k_p}
                  \le r^{2-\kappa}.
$$
There is no condition on a block containing no split prime. In the lower sieve use $r_B\le 2/l$ in the notation of the block argument, as only split primes are tested. The control of $r_B$ and its error sums is the only use there of a block size assumption. For an unchanged block with a split prime, only those two possible tests affect relative normalization. If $2\in B$ and $B$ contains a split prime the displayed condition is impossible, so the singularity adjustment still handles every relevant singular prime. In the changed case (3) is unchanged. If some unchanged prime $r$ is singular, repeat (4) with the product of the factors $\min(1,p^{k_p-j_p})$ over the changed primes $p$. They use independent extra digits above the fixed block residues. The adjusted bound then becomes
$$
               O\left(b\,l^{-\kappa/2}
                   \prod_{p\text{ changed}}p^{-|j_p-k_p|/2}\right)
$$
by the new hypothesis. The geometric sum is still uniformly bounded after extracting $b\,l^{-\kappa/2}$, as there are at most two changed primes. There is no sum over possible partners $r$, since the bound is uniform for every rotation. All other arguments apply without modification.

One may place a fixed list of bounded primes with fixed exponents into a separate arbitrary joint restriction. Leave them untested. Their adjusted changed terms are summable since conditional on residues one pays $\prod_p\min(1,p^{k_p-j_p})$ for the extra digits, and the adjustment costs at most $\prod_p p^{j_p/2}$. Constants may also depend on this list.

The argument gives no unrestricted statement for coupled pairs with unrelated exponents and widely separated scales, or for general dependencies across many primes.

[Finite checks](check_paired_crt.py) · [Output](paired-crt-results.txt)
