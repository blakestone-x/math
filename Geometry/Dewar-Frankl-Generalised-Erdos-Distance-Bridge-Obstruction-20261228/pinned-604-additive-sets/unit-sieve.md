# Sieving the leading digits when either input can be the pin

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Modal orders](modal-orders.md) · [Step intervals](step-intervals.md) · [Checks](check_unit_sieve.py) · [Output](unit-sieve-results.txt)

## 1. Data and tests

Here are the local estimates used by [Modal orders](modal-orders.md). We use the [two-block sieve of Step heights §5](step-heights.md) (ST), based on the [one-band sieve](sieve.md), as an internal proof candidate. The estimates concern two index boxes at a time. All prime lists below consist of split rational primes $p\equiv1\bmod4$. Use the two orders $v_h$ on $\mathbb Q(i)$ over $p$, with $v_h(p)=1$ for $h=1,2$. A side is one of these two projections to $\mathbb Q_p$. Write $V=[M]^2$ in Gaussian integer coordinates starting at zero. A piece consists of indices $t\in V$ giving sites
$$
                      x=a+g t,\qquad a,g\in\mathbb Q(i),\quad g\ne0,
                       \qquad v_h(a)\ge v_h(g) .
$$
The last condition is at every split prime and on both sides. Step orders can have either sign. We may discard the zero site. Take small fixed $\kappa>0$, say $\kappa<1/200$, and put
$$
             B=c\log M,\qquad X=M^\theta ,
$$
with $c>0$ sufficiently small in terms of $\kappa$ and $\theta>0$ sufficiently small in terms of $\kappa$ and any box size exponents used below. Take $H$ sufficiently large and fixed, $H\le Y\le B$, with
$$
          \Omega=\Omega_0\Omega_1,\qquad
          \Omega_0=\prod_{Y<p\le B}(1-1/p),\qquad
          \Omega_1=\prod_{B<p\le X}(1-1/p).
$$
Thus $\Omega\asymp\sqrt{\log Y/\log X}$ by Mertens' theorem in the fixed progression.

### Small primes and the order data

At $p\le B$ record at a site $x$ its two **actual** orders $e_{xh}=v_h(x)$, including negative orders. Its leading digits are
$$
                  \xi_{xh}=p^{-e_{xh}}x\bmod p\quad\text{on side }h,
                     \qquad \xi_{xh}\in\mathbb F_p^\times .
$$
At $p>B$ put $e_{xh}=v_h(g)$ on the piece. Write $E_x$ for the set of $p>B$ where at least one of these step orders is nonzero. We suppose
$$
                \sum_{p>B}(|e_{x1}|+|e_{x2}|)\log p\ll\log M ,
$$
so $\sum_{p\in E_x}1/p=o(1)$ uniformly. Orders and support notation for $y,z$ are analogous.

Call an original piece with specified small-prime orders a class. In a class put $b_{ph}=e_{xh}-v_h(g)\ge0$ at $p\le B$. Use just classes with
$$
                  D=\prod_{p\le B} p^{\,1+\max_h b_{ph}}\le M^\kappa .       \tag{1}
$$
The relative volume of such a class in the full residue space of its index vector is
$$
             \pi=\prod_{p\le B,\,h=1,2}(1-1/p)p^{-b_{ph}} .
$$
Indeed $x/g=t+a/g$ and $a/g$ is integral on each side. The two projections on Gaussian residues modulo each power are independent and uniform by splitting. Conditional on the orders the leading digits are independent uniform nonzero residues. All this is determined modulo $D$. The sum of $\pi$ over classes of a single piece is at most one. The full box count in any class is $(1+O(M^{\kappa-1}))\pi M^2$ by counting in each residue modulo $D$.

Only $o(M^2)$ indices per piece are lost in (1). The contribution of the ones in the exponent is at most $(\kappa/2)\log M$ by Chebyshev with $c$ small. Truncate each $b_{ph}$ through $\lceil\log M/\log p\rceil$ powers. This does not lose detection of the threshold for (1). The fraction of indices with $b_{ph}\ge j$ is $O(p^{-j}+1/M)$ by fixing the imaginary index and varying the real one. The average of the truncated sum of $b_{ph}\log p$ over both sides is $O(\log(2B)+B\log M/M)$ by partial summation from Chebyshev. Markov proves the assertion.

### Weights on arms

For an ordered arm $x,y$ use the following symmetric weight $W\in[0,1]$.

* There is no test at $p\le Y$. At $Y<p\le B$ use the first side in order $1,2$ on which $e_{xh}=e_{yh}$, and require unequal leading digits there. If neither side ties use the constant $1-1/(p-1)$.
* At $B<p\le X$ off $E_x\cup E_y$, require $v_1(y-x)=0$. On the support union skip the test. Use no tests above $X$.

Take the product. Define for positive arms
$$
          l_{yh}=\min(e_{xh},e_{yh}),\qquad f_{yh}=v_h(y-x)-l_{yh}\ge0.
$$
These excesses refer to the two sites of the arm, suppressing $x,p$. At small primes $p\le B$, excess is possible only on a side with equal actual orders. At a tested small prime, a positive weight forces **either** both excesses zero **or** both orders tied and only the second excess positive. In particular, at a fixed pin and length either all passing arms have zero excess there, or all have the same two excesses. Indeed in the latter case the order of the squared length exceeds $e_{x1}+e_{x2}$.

## 2. Lower estimate on each dense pair and upper estimates with congruences

Throughout use $\pi_x,\pi_y$ also for the volumes of the indicated classes. Given two classes with assigned subsets of at least $\rho\pi_x M^2,\rho\pi_y M^2$ indices for fixed $\rho>0$, we claim
$$
    \sum_{\rm assigned} W(x,y)\gg_\rho \Omega\pi_x\pi_y M^4,\qquad
    \sum_{\rm full} W(x,y)\ll \Omega\pi_x\pi_y M^4 .                        \tag{2}
$$
Here and below full means the indicated classes with no thinning. For diagonal arms in a lower bound one can subtract their count after summing over all class pairs in a disjoint assignment.

To see the lower bound, remove from each assigned subset the residue boxes modulo its $D$ with density below $\rho/4$. A fixed positive fraction depending on $\rho$ of the conditional class measure on residues is left, by (1). In each pair of remaining residue boxes the indices run through integer boxes of sides comparable to $M/D_x,M/D_y$, where the subscripts on $D$ denote moduli here. The large tests are affine exclusions with a unit coefficient in each block because the moduli use only small primes. ST (15) gives a lower bound by a constant times $\Omega_1$ times the product of the two box sizes on every such pair. Indeed its Fourier proof works for unequal boxes of side at least $M^{1-\kappa}/2$, taking the polynomial frequency denominator bound $M^\kappa$ by decreasing $\theta$. In each projected Gram estimate the off-diagonal row sum relative to the diagonal is $O(M^{5\kappa}/\text{side})$. The nonzero coefficients of the lower polynomial have size $O(\Omega_1/B)$, sufficient for fixed density. Omitting the two support lists only changes the product by $1+o(1)$.

Under the two conditional class laws, the small tests have product mean
$\prod_{Y<p\le B}(1-1/(p-1))\asymp\Omega_0$. After normalization the averaging operator on one tested digit acts on constants by one and on mean-zero functions by $-1/(p-2)$, since the alphabet has size $p-1$. Constant tests and unused digits just average. Tensoring and first averaging within each leading-digit fiber, the operator differs from full averaging by norm at most $1/(H-2)$. In particular the surviving sets of residue boxes have weighted pair mass $\gg_\rho\Omega_0$ for large $H$. Together with the large tests this proves the lower estimate.

### Common upper estimate

In either order of inputs below, a **digit prescription** specifies depths $j_{ph}\ge0$ and, on each side with positive depth, a primitive affine congruence through $j_{ph}$ digits. At $p\le B$ it is on the two locally normalized units $p^{-e_{xh}}x,p^{-e_{yh}}y$ or their counterparts for the other input order. At $p>B$ it is on the two free Gaussian indices projected to that side. Primitive means at least one unit coefficient. Write
$$
       N=\prod_{p,h}p^{j_{ph}},\qquad J_+=\sum_{p>H,h} j_{ph}.
$$
On each such side the cost under the full local law is at most $p^{-j_{ph}}(1-1/p)^{-1}$ by varying one input. Here cost denotes the fraction satisfying the condition. This uses units only for small primes. Two sides are independent before weighting. Drop tests at prescription primes.

With inputs $x,y$ and $N\le M^\kappa$ this gives
$$
 \sum_{\rm full} W(x,y)1_{\rm prescriptions}
       \ll_H \Omega\pi_x\pi_y M^4\, 8^{J_+}/N .                            \tag{3}
$$
Indeed each affected prime above $H$ costs at most $(1-1/p)^{-3}\le8$ beyond $1/N$, including the loss of a test. Below or at $H$ this costs a fixed constant, independent of the depths. With no extra conditions the absolute upper bound of (2) follows.

For clarity the full local means give upper bounds on boxes as follows. Use the nonnegative upper polynomial of ST for the remaining large tests with frequency denominators at most $M^\kappa$. Multiply by the class indicators, remaining small weights and prescription indicators. These are periodic with common modulus dividing $D_x D_y N$. The primes used in them are disjoint from the remaining large tests. The mean is bounded as claimed by Chinese remaindering. The product is nonnegative, so its Fourier coefficients are bounded by the mean. Every four-dimensional frequency has a common denominator at most $M^{4\kappa}$. There are $O(M^{20\kappa})$ such frequencies and a nonzero one contributes $O(M^{3+4\kappa})$ in the full box before its coefficient, negligible in total relative to $M^4$. The same computation applies to other periodic nonnegative factors of the indicated moduli.

The argument also applies on translated boxes of sides comparable to $M^\beta$ with the volume factor in place of $M^4$ if $24\kappa<\beta$, using $\theta$ sufficiently small for the chosen $\beta$. One may first substitute a translate plus a Gaussian multiple of each free vector, provided the multipliers are units on the sides at all the tests, class conditions and prescriptions used. The local means then stay the same.

### Affordable excess cutoffs

For every selected dense pair the lower bound in (2) survives requiring
$$
 \begin{array}{ll}
         f_{yh}\le F & (p\le H),\\
         f_{yh}\le1 & (H<p\le Y),\\
         f_{yh}=0 & (p\in E_x\cup E_y)
 \end{array}                                                             \tag{4}
$$
on both sides, with $F$ sufficiently large and fixed. Indeed at small primes an excess of at least $j$ requires equal orders and congruence of the normalized units through $j$ digits. At larger support primes it requires a primitive condition by division by $p^{l_{yh}}$ since the shift orders dominate the steps. None of these primes are tested. Thus for each single condition the cost relative to $\Omega\pi_x\pi_y M^4$ is $O(p^{-j})$ with an absolute factor by the proof of (3) for $p^j\le M^\kappa$. Use $\sum_{p>H}p^{-2}$, the finite sum of $p^{-F-1}$ and the reciprocal bound on the large supports. For larger support primes preserve the two small-prime classes, drop the tests, and fix one input. On the available input the one-digit condition restricts the index modulo a Gaussian prime of norm $p$ coprime to its class modulus $D$. Within each residue modulo $D$ spacing gives $O(1+(M/D)^2/p)$ choices. Thus the fraction in the full pair of classes is $O(M^{2\kappa-2}+1/p)$. This sums to $o(\Omega)$ over $O(\log M)$ such primes. All these losses are relative to the chosen class pair, even if very few class pairs are used. The assertion concerns positive arms, allowing the same separate subtraction for coincidences as in (2).

## 3. Using the two targets as inputs

Suppose $y,z$ are the inputs. Fix $u\in\mathbb Q(i)$ of modulus one, $u\ne1$, of Gaussian rational height $M^{O(1)}$, and set
$$
                 x=(z-u y)/(1-u),\qquad z-y=(u-1)(y-x).
$$
Count only actual comparisons on assigned arms satisfying (4), with weight $W(x,y)W(x,z)$. We may also restrict the family arbitrarily. The pin and its assigned piece are unique if present. On the small primes let $b_p$ equal zero unless the two order differences $e_{y1}-e_{z1},e_{y2}-e_{z2}$ have strictly opposite signs, in which case it is the minimum of their absolute values.

For the comparisons in question suppose at every $Y<p\le B$,
$$
                   |v_1(u)|\le b_p.                                       \tag{5}
$$
This follows from the minimum formula whenever the excesses of the two arms agree on each side, as in §1. At such primes with $b_p>0$ simply discard the test. We claim for $N\le M^\kappa$ and prescriptions on the **two inputs as specified in §2** that
$$
 \sum W(x,y)W(x,z)1_{\rm prescriptions}
       \ll_H \Omega\pi_y\pi_z M^4\frac{8^{J_+}}N
                     \prod_{\substack{Y<p\le B\\ b_p>0}}(1-1/p)^{-1}.     \tag{6}
$$

### Local majorants

For $Y<p\le B$ with $b_p=0$, both components of $u$ are units. The two orders of $1-u$ are equal since conjugation sends $u$ to $1/u$. Call this order $v\ge0$.

Suppose $v=0$. If some side has equal target orders, use the first such side $h$ and require unequal target leading digits there. To verify this, if the digits are equal then $x$ has that same order and digit there by its defining equation. For $h=1$ the test fails on both arms. For $h=2$ the first-side orders of $y,z$ differ. The first-side order of $x$ is then the smaller one since $u,1-u$ are units. The other target has its first tie with $x$ on side two, so that test fails. This proves the necessity. If neither side ties, one target is strictly higher on both sides because $b_p=0$. The pin has the two lower orders, so the higher target's arm has the constant weight $1-1/(p-1)$. In all cases the upper factor has mean $1-1/(p-1)$.

Suppose $v>0$. Unless at least one side has equal orders **and** equal leading digits for $y,z$, the order of $z-y$ is the minimum on each side. By the displayed equation the order of $x$ is then strictly below both target orders on each side. Use the square of the constant weight there and the upper bound one on the exceptional residues. The latter have measure at most $2/(p-1)$, so the mean is at most $1-1/p+O(p^{-2})$. The product of the resulting relative errors is bounded.

At $B<p\le X$ skip the primes of $E_y\cup E_z$ and all primes where $u$ or $1-u$ has a nonzero order. These primes above $B$ have reciprocal sum $o(1)$ by the height bounds. At every remaining prime require $v_1(z-y)=0$. Indeed if the pin step also has zero orders, the large test on $x,y$ gives this by the equation since $1-u$ is a unit. Otherwise (4) gives $v_1(y-x)=\min(e_{x1},0)\le0$. But $z,y$ are integral here and the same equation requires $v_1(y-x)\ge0$. Thus the desired exclusion holds without knowing the pin piece. It has a unit coefficient on each input block.

Using these majorants on the two input classes, the period and upper polynomial argument of §2 gives (6). In particular the $v>0$ estimate does not cost an unbounded product over the small prime factors of $1-u$.

## 4. Verification

Run the [exact diagnostic](check_unit_sieve.py) against [the output](unit-sieve-results.txt). It checks the independent class digits, the two-input majorants and the rigid excess when both small-prime orders tie. The estimates use input boxes and local divisibility of the shifts. The arguments do not cover arbitrary residue centers on pieces with positive step orders. The application in [Modal orders](modal-orders.md) also needs a count for the many possible prescriptions, beyond the single-prescription bounds here.
