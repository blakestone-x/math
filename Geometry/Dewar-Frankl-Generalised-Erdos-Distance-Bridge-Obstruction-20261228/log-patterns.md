# Pinned distances for row and column products just below a prime

27 December 2026 · Proposed proof for independent review

## 1. Statement

Take the Gaussian square $z=i$ of [the larger sieve proof](low-patterns.md), denoted LP. Thus $Q\le m^{1-\epsilon}$, the single mask $S\subset(\mathbb Z/Q)^2$ is arbitrary nonempty, and $P$ is a fraction at least $\delta$ of the allowed sites in $[0,m)^2$. Here $\epsilon,\delta>0$ are fixed and $n=|P|\ge2$. Assume the split factors of $Q$ have exponent one. At each split $p\mid Q$ use the coordinates $(a+hb,a-hb)$ modulo $p$, $h^2=-1$, and let $R,T$ be the row and column sizes through a point of the image $S_p$.

Let $(b_j)_{j\ge0}$ be any fixed nonnegative summable sequence. The following condition suffices at each such point with **both** $R,T\ge2$:
$$
      RT\le b_j p\quad\text{when}\quad 2^j\le\log p<2^{j+1}.          \tag{1}
$$
Then
$$
                     \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)},      \tag{2}
$$
with constant depending only on $\epsilon,\delta$ and the sequence. For example $RT\le Cp/(\log\log(3p))^{1+\rho}$ for any fixed $C,\rho>0$ suffices. No balance of the fibers of the joint mask or independence across primes is needed.

The improvement over the power saving in LP (1) comes from ordering primes by their number of possible unit residues within blocks of comparable **logarithms**, and bounding the number of ratios after fixing their later changes. We use LP §§2–3, the one-band sieve there and the large-denominator estimate from [the congruence argument](pin-scales/crt-pins.md), designated CP §6.

## 2. Each ordered class pair

Use the dense classes and passing tests of LP §2 with $Y=H$ fixed and sufficiently large, $M=\lceil m/Q\rceil$, $X=M^\theta$, with $\theta$ sufficiently small. Ignore LP (5). The split-prime product from $H$ through $X$ is $\gg1/\sqrt{\log(2n)}$ by the prime product in the two odd residue classes modulo four. Group the passing arms by pin, radius and orders above $X$, with boundedly many groups per pin and radius.

Fix the input classes $a,b\in S$. For a comparison of arms $(x,y)$ and $(x,z')$ in the same group let $u=(z'-x)/(y-x)$, a Gaussian rational rotation with denominator ideal norm $q$. Over $H<p\le X$ only split $p\mid Q$ can change, and each change has size one. Indeed by the passing test and LP §3 a change requires orders $(0,1)$ on the first arm and $(1,0)$ on the second, in the order of the contracted and expanded sides $s,t$ respectively. In particular $w,w'$, the images of $a,b$ in $S_p$, must agree in coordinate $t$ and differ in coordinate $s$. This fixes the orientation. Put
$$
          U_p=\#\{c\in S_p:c_t=w_t\},\qquad
          V_p=\#\{c\in S_p:c_s=w_s\}.
$$
Both must be at least two, since the other arm has its nonzero digit on side $t$. List all split $H<p\le X$ dividing $Q$ with this input pattern and $U_p,V_p\ge2$. For **every** rotation realized with these input classes, a listed prime either changes or its multiplier on side $s$ lies in a set of at most $U_p$ unit residues, as in LP §3.

Write $q=q_0\prod_{p\in I}p$ with $q_0$ supported at split primes through $H$ and $I$ the set of changed listed primes. For $q\le M^{1/2}$ the cost of an individual rotation in units of $\Omega_{a,b}M^4$ is at most a constant times
$$
                   \frac1{q_0}\prod_{p\in I}\frac{2V_p}{p}.         \tag{3}
$$
For the listed primes this is LP §4 with the contracted digit fixed to $w_s$ and $V_p$ choices for the expanded digit. At $p\le H$ with change $r$, integrality alone on the expanded side costs at most $p^{-\max(0,r-v_p(Q))}$ on the free lifts. The split part of $Q$ is squarefree, so the combined loss compared with $1/q_0$ is bounded in terms of $H$. These are all conditions on lifts modulo $Qq$, allowing the same upper sieve outside $q$ as in LP. The sum of $1/q_0$ including orientations is bounded by $\prod_{p\le H}(1+2/(p-1))$. In §§3–4 fix $q_0$ and its orientations.

## 3. Ordering the candidates

Choose $H=\exp(2^{j_0})$ with $j_0$ sufficiently large. Split the list into blocks $j\ge j_0$ given by (1), and within each block order the primes by increasing $U_p$, breaking ties arbitrarily. For a particular rotation let $k_j$ count its changes in block $j$ and let $n_j=\sum_{l\le j} k_l$. Use the classification below only on **occupied** blocks, where $k_j>0$.

Form the shortest initial segment in block $j$ with
$$
                              \sum_p 1/U_p\ge A n_j,                \tag{4}
$$
for a large absolute $A$ to be chosen. If there is such a segment, let $p_*$ be its last entry. Call the occupied block dense for this rotation if the segment exists and at least one changed prime in the block is $p_*$ or later. Otherwise call it sparse. The segment uses all listed primes in that interval, regardless of which ones change.

For a sparse block with fixed $k_j,n_j$ all changes are among candidates of total reciprocal weight below $A n_j$, using the prefix strictly before $p_*$ or the whole block if no threshold is reached. Thus the sum over its possible changed sets of their factors in (3) is at most
$$
                         \frac{(2A b_j n_j)^{k_j}}{k_j!}.           \tag{5}
$$
This follows by expanding a power of the sum and retaining the ordered tuples with distinct entries.

For a dense block $j$ fix **only** $n_j$ and the changes strictly after that block, as well as the already fixed small part. The number of distinct rotations satisfying these specifications is
$$
                                   O(U_{p_*}).                     \tag{6}
$$
Indeed for any two of these rotations $u,u'$ their ratio $v=u/u'$ has denominator norm $d$ with
$$
                      \log d\le 2 n_j\,2^{j+1}.
$$
All later and small-prime valuations cancel, and the denominator of the quotient divides the product of the first denominator and the second numerator within the remaining primes. Each residue coincidence on the selected side at a prime of the segment where both are units forces $p\mid N(d(v-1))$. For distinct rotations this is a nonzero integer at most $4d^2$. The two rotations therefore have at most $10 n_j$ coincidences there.

Let $F$ be the number of rotations and $J$ the segment size. Each row in their residue table is missing at most $n_j$ entries. In column $p$ let $f_p$ be the number present. By Cauchy–Schwarz the number of ordered coincidences between distinct rows is at least
$$
       \sum_p(f_p^2/U_p-f_p)
           \ge F^2\left(\sum_p 1/U_p-2n_j\right)-FJ,
$$
since $f_p^2\ge F^2-2F(F-f_p)$. Comparing with $10F^2 n_j$ and taking $A=32$ gives $F\ll J/\sum_p(1/U_p)\le U_{p_*}$ up to an absolute constant. This proves (6) without prescribing any of the changes through block $j$.

## 4. Summation and conclusion

For sparse blocks after a specified index, suppose the number of changes through that index is $a\ge0$. Bound their total weight using (5), summing over all later counts. For $k=k_j$ and $n'=n_j$ one has
$$
                       (n')^k\le e^k n'!/(n'-k)! .
$$
For example sum $\log x$ over integers from $n'-k+1$ to $n'$ and compare with its integral starting at $n'-k$. Hence the factorials telescope. Summing first over all tuples of counts of total $b$, the multinomial formula bounds this weight by
$$
            \binom{a+b}{b}\omega^b,\qquad
                 \omega=2e A\sum_{j\ge j_0} b_j .
$$
Summing in $b$ gives $(1-\omega)^{-a-1}$. Take $j_0$ large enough that $\omega<1/4$ and $2b_j\le1/4$ throughout. When all occupied blocks are sparse take $a=0$ and allow the four Gaussian units, since the changed sets and the fixed small part determine a rotation up to a unit. This gives a bounded contribution including no changes.

Otherwise take the **last** dense block $j$ and fix $a=n_j\ge1$. For each choice of later changes all rotations satisfying these conditions together have weight from blocks through $j$ at most
$$
              O(U_{p_*})\frac{2b_j}{U_{p_*}}4^{-(a-1)}
                            \ll b_j4^{-(a-1)} .
$$
In fact some change in that block is at or after $p_*$, and each of the other $a-1$ factors is at most $1/4$. We have used (6) to count the rotations. The later blocks are sparse, so their summed weight costs at most $(1-\omega)^{-a-1}$ as just proved. The product sums over $a$ and then $j$ by summability of $b_j$. This proves the bounded sum of (3) including finally the small part.

For clarity about $q>M^{1/2}$, all denominators are supported on primes dividing $Q$ or bounded by $H$. The list size is $m^{o(1)}$ by CP §6, since $q\le 2m^2$. For two distinct nonreal rotations, one of denominator norm above $M^{1/2}$, CP §6 (4) gives at most $n^2m^{-\xi}$ base pairs attaining both outputs in $P$ for some fixed $\xi>0$. That calculation uses only $n\gg_\delta m^{2\epsilon}$ and the Gaussian square. As there, in groups of size at least four discard each base arm admitting such a large denominator. There is always a second nonreal comparison because only two rotations are real. This loses $o(n^2/\sqrt{\log(2n)})$ arms globally. Smaller groups need no estimate on their rotations.

Finally, put $W=M^4\sum\Omega_{a,b}$ over dense class pairs as in LP. The retained arm count is $\gg W\gg n^2/\sqrt{\log(2n)}$. The comparison count is $O(W)$ by (3)–(6) on the larger groups and the trivial bound of three comparisons per arm on smaller groups. Cauchy–Schwarz and bounded multiplicity per pin and radius prove (2).

The endpoint with $RT$ only bounded by a constant times $p$ remains outside this argument. Summability is used both in the last dense block estimate and in the factorial sum over sparse blocks.

The computations in [the lower-power checks](check_low_patterns.py) illustrate the local rotation conditions used here. They do not establish the ordered summation argument of §§3–4.
