# Arbitrary pairs of distinct primes in the Gaussian square

**Direct proof candidate · 27 December 2026 · For independent review**

## 1. Statement

Let $Q\le m^{1-\epsilon}$ with fixed $0<\epsilon<1$. Partition its prime divisors into singletons and pairs. A singleton may have any exponent. In a pair require both exponents in $Q$ to be one. On each block allow **any nonempty set** of Gaussian residues modulo its part of $Q$. Use the product of these conditions in the square $[0,m)^2$ of Gaussian integers. Let $P$ be any subset of at least a fixed positive fraction $\delta$ of these sites and $n=|P|\ge2$. We propose
$$
                       \sum_{x\in P} D_x(P)
                            \gg_{\epsilon,\delta} n^2/\sqrt{\log(2n)}.       \tag{1}
$$
Here $D_x$ counts positive distances. The number of pairs, the ratio of the primes in each pair and the degrees in the bipartite graph of allowed residues may all vary arbitrarily. No assumptions about additive energy or regularity of projection fibers are needed.

This removes the comparison of the prime sizes in the squarefree case of [paired restrictions](pin-scales/paired-crt.md) (PR). We use [the congruence proof](pin-scales/crt-pins.md) (CP), [the block extension](pin-scales/regular-crt.md) (RB) and the norm observation of PR. The Price and Zou manuscripts and the conditional arithmetic compression arguments are unnecessary. A large contribution from a change at the larger prime requires a large discrepancy between two fiber sizes in a particular direction. Rotations acting invertibly through both coefficients lose mass in **both** directions of that discrepancy.

## 2. Sieve and normalization

Take $M=\lceil m/Q\rceil$, $X=M^\theta$ with $\theta>0$ sufficiently small, and a sufficiently large fixed $H_0$. For each block write $l$ for its least prime, $S$ for the allowed block classes, $s=|S|$, $H$ for a closest additive coset and $d=|H\triangle S|/s$. Thus $d\le1$ by using a singleton. Use RB §2 with the near threshold $d\le l^{-1/8}$, leaving blocks with $l\le H_0$ exceptional and untested. Outside $Q$ test order zero at one side of every split prime between $H_0$ and $X$. In a near block, at each split prime $p\le X$ test the first order on a pair with both classes in $H$, requiring it to equal the exponent of the projected coset on that side. The tests have lower bound $\gg_\delta\Omega n^2$ passing arms with $\Omega$ their product of $1-1/p$. Indeed the row sum in RB is $O(1/l)$ and $\sum(l^{-2}+d/l)$ over near blocks tends to zero with $H_0$. Also $\Omega\gg1/\sqrt{\log(2n)}$. Group by pin, positive radius and orders above $X$, at bounded cost per pin and radius.

For a nonidentity comparison $z=x+u(y-x)$ within a group let $q$ be the norm of the reduced denominator of $u$. Write $q_B$ for the part of $q$ on block $B$. As in PR, call an odd unchanged prime singular if $1-u$ is not invertible there. Then $u=1$ modulo that prime, since at split primes the two components are reciprocal. The product $U$ of these distinct singular primes dividing $Q$ satisfies $U^2\le4q$ by taking the norm of the difference of reduced numerator and denominator. Insert the factor
$$
                  4^\lambda q^\lambda/U^{2\lambda}\ge1                       \tag{2}
$$
in the upper bound, where $0<\lambda\le1/8$ is a sufficiently small absolute constant. Factor it over blocks and the bounded primes outside $Q$, keeping $4^\lambda$ global.

For $q\le M^{1/2}$ use the uniform lifts of CP §4 modulo $Qq$ and the upper sieve on the free digits. As in RB §3, divide the cost by $\Omega n^2$. A block contributes its success probability in the lifted model, multiplied by its part of (2), and divided by the block product of test factors. At unchanged near blocks include any applicable free-digit sieve factors as in RB. At changed blocks we may drop the tests while retaining the implication that in a near block at least one of $x,y,z$ is outside $H$. The product normalization there is $1+O(1/l)$, and is exactly one in far blocks. The implicit constant from the free-digit sieve is paid just once.

We sum over the absolute order changes and their sides. These data over all blocks and the bounded primes determine $u$ up to four units. All bounds below may be maximized over rotations compatible with the given local changes before summing. The unchanged term uses a maximum among possibilities for singularities. For changed terms we may add the bounds for different singularity cases.

Here are the costs that follow directly from CP and PR, writing $b=d$ for near blocks and $b=1$ otherwise.

* If there is a change but no singular partner, change from $(x,y)$ to $(y,z)$ throughout the block. The raw cost is $O(b/q_B)$, including the near saving by PR §2. Summing with (2) over such changes and orientations gives $O(b l^{-1+\lambda})$.
* For a change of size $j\ge1$ at the smaller prime $l$ with singular partner $p>l$, the raw cost is $O(b l^{1-j})$ by PR (4), using the digits above the mask. Summing after adjustment gives $O(b l^{-\lambda})$.
* If a block is unchanged with a singular prime, its adjusted relative cost is at most $(1+O(1/l))l^{-2\lambda}$. With no singularity the raw success probability is at most $1-cd$ for an absolute $c>0$ by CP §2 applied to the block. At any unchanged near block we also have relative cost $\le1+O(d/l+l^{-2})$ by RB §3 using only the tests, since the local adjustment is at most one.

Exceptional blocks cost a bounded factor in the sum. Indeed if the least prime is bounded, a change solely at an arbitrarily large partner $p$ costs at most $l^2/p^j$ before adjustment. Fix both classes at $l$ and change variables at $p$ as in RB (3), bounding the number of possible first classes at $l$ by $l^2$. This works even for $l=2$. A change solely at $l$ uses $O(l^{1-j})$, both changes use $1/q_B$, and a singleton uses the usual Jacobian. Bounded primes outside $Q$ likewise sum geometrically.

## 3. The remaining change and the reverse discrepancy

Let $p>l$ be split and changed, with $l$ singular, in a nonexceptional pair. Write $F_a\subset\mathbb F_p^2$ for the fiber of $S$ at the Gaussian residue $a$ modulo $l$, $f_a=|F_a|$. Use split coordinates at $p$. For independent classes of $x,y$ let their $l$ residues be $a,b'$ with probabilities $f_a/s,f_{b'}/s$. We have $z_l=b'$. Define
$$
                    D=\Pr(f_{b'}\ge\sqrt p\,f_a).
$$
For a point $w$ of the $p$-plane let $R_b(w),C_b(w)$ be the row and column sizes of $F_b$ through it. The raw probability of success, ignoring tests, at order change $j$ on either prescribed side is exactly
$$
          p^{1-j}\mathbb E_{a,b'}\frac{\sum_{w\in F_a}R_{b'}(w)C_{b'}(w)}
                                              {p f_a f_{b'}}.                \tag{3}
$$
Indeed in the expanding coordinate the first digit of $y$ must equal that of $x$. The next $j-1$ required digits cost $p^{1-j}$. The output digit there is then uniform. In the contracting coordinate the output digit is the digit of $x$. Interchanging the two roles gives the same product.

Let $Z$ be twice the expectation in (3), summing the two orientations at $j=1$. We have
$$
         Z\le(1+1/p)D+2/\sqrt p,\qquad Z\le 2l^2/p.                          \tag{4}
$$
In fact $\sum_w R_b(w)C_b(w)=f_b^2$ over the whole plane. Thus outside the event of $D$ the integrand after doubling is at most $2/\sqrt p$. The second bound follows by using the whole plane in every term, summing over at most $l^2$ values of $a$ and using $\sum f_b^2\le s^2$. For the first bound on the event, $f_b\ge R_b+C_b-1$ and
$$
            \frac{2R_b C_b}{p(R_b+C_b-1)}\le\frac{2p}{2p-1}\le1+1/p
$$
for positive row and column sizes by monotonicity. Zeros contribute nothing.

At a rotation leaving both primes unchanged and with no singularity in this block we have the additional upper bound
$$
                         1-2D+4p^{-1/4}                                      \tag{5}
$$
on raw success. On the event of $D$, let $c'=(1-u)a+u b'$ be the required $l$ residue. If $f_{c'}<p^{-1/4}f_{b'}$, varying $y_p$ at fixed $x_p$ gives success at most $p^{-1/4}$ by invertibility. Otherwise for each $b'$ there are at most $p^{1/4}s/f_{b'}$ possible $a$, since $a\mapsto c'$ is injective. Each has probability at most $f_{b'}/(\sqrt p\,s)$, giving another $p^{-1/4}$. The reversed event has the same bound by interchanging the roles of the coefficients $u,1-u$. These two events are disjoint and each has probability $D$, proving (5).

The sum of the adjusted changed costs in (3) is therefore at most
$$
             (1+O(1/l))\,\frac{2^\lambda Z^{1-\lambda}}{1-p^{-1+\lambda}}
                    \le D+O(\lambda)+O(l^{-1/3}).                            \tag{6}
$$
Indeed the adjustment at $j=1$ is $(p/l^2)^\lambda$, controlled by (4), and $2^\lambda z^{1-\lambda}\le z+O(\lambda)$ uniformly for $0\le z\le2$. When $p\le l^2$ we can simply omit the $2^\lambda Z^{1-\lambda}$ replacement and use $Z$, removing the $O(\lambda)$ term.

## 4. A bound uniform near cosets

We need one further estimate when $d$ is small. The implied constants in this section are absolute for $0<\lambda\le1/8$. For the change of §3 the total adjusted cost is
$$
          O\big(d^{1+\lambda}+b p^{-1+\lambda}\big).                         \tag{7}
$$
When $p>l^2$ the first power of $d$ in (7) may be replaced by $d^{3/2}$.

Write $H=H_l\times H_p$. We partition according to membership in $H$ on the three classes and give bounds for each orientation. They are independent of the particular rotation with this change. Call a point outside $H$ an outlier. Uniform lifts are understood as in (3).

* At most one outlier costs $O(b p^{-j})$ before adjustment. The case of zero outliers is omitted for a near block. If $y,z$ are both inside, either the expanding projection of $H_p$ is full and the matching first digit of $y$ costs $1/p$, or that projection is a singleton and the required output digit of $z$ costs $1/p$. Together with the $j-1$ extra matching digits this gives $p^{-j}$. For an outlying $x$ we also have its mass at most $d$. For an outlying $y$ use the same argument with the matching digit of $x$ or the output digit of $z$. For an outlying $z$ reverse the rotation, interchanging $y,z$. The map $(x,y)\mapsto(x,z)$ preserves Haar volume since $u$ has determinant one. In these bounds extend the inside inputs to $H$, costing at most $(1+d)^2$.

* If $x$ and at least one of $y,z$ are outliers the raw cost is $O(d^2 p^{1-j})$ by using those two points as inputs. A second upper bound is $O(d l^2 p^{-j})$ by RB (3). In fact, if $y$ is outside, fix $y,z$ in the changed coordinates and use at most $l^2$ choices for $x_l$, since $z_l=y_l$. The number of choices of the full $y,z$ residues is at most $d s^2$. The case of $z$ outside is identical.
* If $y,z$ are outliers the same estimates are $O(d p^{1-j})$ using the $y$ condition only and $O(d^2 l^2 p^{-j})$ by using both conditions after the change of variables.

For each of the last two cases take the first bound to power $1-\lambda$ times the second to power $\lambda$. Multiplication by $p^{j\lambda}l^{-2\lambda}$ leaves $O(d^{2-\lambda}p^{-(j-1)(1-\lambda)})$ and $O(d^{1+\lambda}p^{-(j-1)(1-\lambda)})$ respectively. For $p>l^2$ the second case with both $y,z$ outside can use just $O(d^2 l^2 p^{-j})$ before adjustment, saving the full $d^2$. Summation and the test normalization give (7).

## 5. Summability and conclusion

Choose a small absolute $d_0>0$, then a sufficiently small fixed $\lambda>0$, then $H_0$ sufficiently large. For clarity we check the sum of the local upper bounds over all possible changes including no change. Constants in the $O$ terms used to choose $d_0$ are independent of $\lambda$.

**Far blocks.** Ignore singular unchanged contributions when taking the maximum if their upper bound is below the other upper bound used for the unchanged term. For a pair with split larger prime, a nonsingular unchanged cost is at most
$$
                  1-\max(cd,2D)+4p^{-1/4}.
$$
We may take $c<1/4$. The extra change of §3 costs at most $D+O(\lambda)+O(l^{-1/3})$ by (6). On $d\ge d_0$ these two terms together leave a gap of at least $cd_0/4$ for small enough $\lambda$ and large $H_0$, since $\max(cd,2D)-D\ge cd/2$. A singular unchanged term in place of the nonsingular one also leaves a fixed gap since $D\le1/2$ and $l^{-2\lambda}$ tends to zero. All other changes from §2 cost $O(l^{-\lambda}+l^{-1+\lambda})$.

For $l^{-1/8}<d<d_0$ we sharpen two details. If $p\le l^2$, use (6) without the $O(\lambda)$ error. If $p>l^2$, use the stronger version of (7), at most $cd/4$ by choosing $d_0$ small enough and $H_0$ large. In both cases a gap $\gg d$ remains. For a change at the **smaller** prime $l$ with singular larger partner we need a bound better than $O(l^{-\lambda})$ when $d$ is small. Apply the proof of (7) with the changed prime now $l$ and singular partner $p$. It gives
$$
                 O(d^{1+\lambda}+l^{-1+\lambda}).
$$
In that proof the adjustment $l^\lambda/p^{2\lambda}\le l^{-\lambda}$ in the first-digit calculation also gives, directly using at least one outlier or none,
$$
                  O(d l^{-\lambda}+l^{-1+\lambda}).
$$
Indeed at least one outlier costs $O(d l^{1-j})$ using $x,y$ or $x,z$ as inputs, and no outliers cost $O(l^{-j})$ as above. This is $o(d)$, as are all nonsingular changes. Thus every sufficiently large far block has total factor at most one. If the larger prime is nonsplit or the block is a singleton, simply omit the unavailable changes and use $1-cd$ for the nonsingular unchanged term. Blocks without a split prime may always be bounded by one.

**Near blocks.** The combined changed terms are
$$
 O(d l^{-1+\lambda}+d l^{-\lambda}+d^{1+\lambda})
                  =O(d l^{-\lambda/8}).
$$
For $d\ge l^{-1+\lambda/16}$ the generic unchanged cost, even with the normalization $1+O(1/l)$, is at most $1-cd/2$. The singular unchanged alternative is smaller than this upper bound. Thus the sum is at most one. For $d< l^{-1+\lambda/16}$ use instead the unchanged test bound from §2, giving total at most $1+O(l^{-1-\lambda/16})$. These errors sum absolutely over distinct block minima.

Multiplying the upper bounds over blocks, with the bounded exceptions, the four global units and the global constant from (2), gives $O(\Omega n^2)$ comparisons at moderate denominators. For $q>M^{1/2}$ the support needed by CP §6 is unchanged. Remove base arms admitting such comparisons in groups of size at least four at a cost $o(\Omega n^2)$. Small groups cost at most three comparisons per arm. The identity contributes one per arm. If $A_*$ arms remain, then $A_*\gg\Omega n^2$ and the sum of squares of remaining group sizes is $O(A_*)$. Cauchy–Schwarz and the bounded number of groups per pin and radius prove (1).

This gives the same estimate inside every fixed positive fraction by changing $\delta$. It leaves open the treatment of arbitrary simultaneous dependencies on three or more primes and of unbounded powers in a paired condition. In particular no assertion about unrestricted planar sets follows from the product hypothesis.

[Finite checks](check_all_paired.py) · [Output](all-paired-results.txt)
The [extension with inert prime powers](split-inert-full.md) permits arbitrary joint restrictions on one split prime of exponent one and any number of odd inert prime powers within each of the additional blocks.
