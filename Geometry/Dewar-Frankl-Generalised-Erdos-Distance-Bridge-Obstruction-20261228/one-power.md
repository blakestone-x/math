# Paired primes with one unrestricted exponent

**Proposed direct proof for review · 27 December 2026**

Use the Gaussian square of [arbitrary pairs](all-paired.md) (AP). Let $Q\le m^{1-\epsilon}$ for fixed $\epsilon>0$ and partition its prime divisors into singletons and pairs. In each block allow any nonempty set of Gaussian residues modulo the part of $Q$ on that block. In a pair the part may now be
$$
                                p^k r,\qquad k\ge1,
$$
where $p,r$ are distinct primes **in either size order**. The exponents $k$ have no common upper bound. Singleton exponents are arbitrary. Keep any fixed fraction $\delta>0$ or more of the Gaussian sites of $[0,m)^2$ satisfying the product of the restrictions. Write $n\ge2$ for the number retained and $P$ for their set. We propose
$$
                    \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta}
                                  n^2/\sqrt{\log(2n)}.                        \tag{1}
$$
The additional types of blocks in [the inert extension](split-inert-full.md) may occur alongside these. The inputs are AP, [CP](pin-scales/crt-pins.md) and [RB](pin-scales/regular-crt.md). This argument does not invoke the general ordinary-distance or polylogarithmic pin manuscripts.

The issue is that either prime in one block can support a costly order change. The new observation is that the successful input pairs for the two changes have small intersection, even if one family uses the reversed segment. A direct count of two outputs is essential for this step.

## 1. Normalization and the charges to be summed

Use AP §§1–2, including the threshold $d\le l^{-1/8}$ for near blocks, where $l=\min(p,r)$, $S$ is the allowed set in this block, $s=|S|$, and $d=|H\triangle S|/s$ for a closest additive coset $H$. Use $b=d$ on near blocks and $b=1$ otherwise. Leave blocks with $l\le H_0$ untested. All tests and the lower bound for passing arms work for these exponents by RB §2. Assume $q\le M^{1/2}$ as in AP for the local summation, and write $u=\alpha/\beta\ne1$ for a rotation in lowest terms.

At an unchanged prime power $a^e$ let $T_a$ be the kernel size of $1-u$ modulo $a^e$ on the Gaussian coordinate. It is the ideal norm of the greatest common divisor of $(a^e)$ and $(\beta-\alpha)$, since $\beta$ is a unit there. In particular the product of the $T_a$ divides $N(\beta-\alpha)\le4q$. Use the AP adjustment
$$
                    4^\lambda q^\lambda \prod_a T_a^{-\lambda}\ge1,
                             \qquad 0<\lambda\le1/8 .                         \tag{2}
$$
Only unchanged factors of the modulus enter this product. At an odd unchanged prime $T_a=a^{2h}$ for $0\le h\le e$, by reciprocal multipliers in the split case and the residue degree in the inert case. A singularity means $T_a>1$. For an unchanged block with a singularity its local factor from (2) is at most $l^{-2\lambda}$ for $l>H_0$.

As in AP, changes with no singularity cost $O(b l^{-1+\lambda})$ in total, after adjustment, by changing variables to the two outer endpoints throughout the block. This includes changes at both primes. In the remaining case denote the sole changing split prime by $a$, its exponent in the modulus by $e$, and the partner kernel size by $T>1$. With absolute change $i\ge1$ put
$$
                             q_a=a^i,\qquad t=q_a/T .
$$
The local adjustment is $t^\lambda$. Raw cost means the probability on two independent uniform lifts of $S$ that $z=x+u(y-x)$ is also in the lifted set. Probabilities may include further restrictions as indicated. The raw cost is at most
$$
             \min(1,T/q_a,a^{-(i-e)_+}).                                    \tag{3}
$$
For the second term use RB (3), with at most $T$ values of the partner coordinate of $x$ for any two given endpoint classes. For the last term use integrality in the expanding coordinate on the free digits. The first and last bounds hold with an extra $O(d)$ if an outlier is required, using $x,y$ or $x,z$ as inputs, since interchanging $y,z$ preserves volume and inverts $u$.


For a change at $p$ the singular partner has exponent one, so $T=r^2$ (for odd $r$). For a change at $r$ the bound (3) after adjustment is $\le r^{-(i-1)(1-\lambda)}$ by interpolation, uniformly in $T$. Hence even blocks with $l\le H_0$ have bounded total factor. For the $p$ change in such a block use that $T$ has at most two nontrivial choices even at $r=2$, and sum $\min(t^\lambda,t^{-1+\lambda})$ geometrically. We henceforth take $l>H_0$.

## 2. Outliers and removal of the small contributions

The estimates of AP §4 extend to the larger powers. With at most one outlier the raw cost is $O(b/q_a)$, omitting zero outliers in a near block since the test there prevents a change. To check this at prime powers, the inverse image of the coset at $a$ in the split local ring is a translate of an open additive subgroup $J\subseteq\mathbb Z_a^2$. For $v=u$ or $1-u$ the probability that a uniform point of $J$ is mapped by $v$ into any given translate of $J$ is at most $a^{-i}$. Indeed the projection of $vJ$ on the expanding factor is $a^{-i}$ times the projected subgroup, up to a unit. Thus at most one of $a^i$ equal classes can work. This also holds for $u^{-1}$ with the other expanding factor. Fix the outlier, enlarge the inside inputs to $H$, and use this estimate on the other input as in AP. If the outlier is $z$, interchange the endpoints first.

The remaining two kinds of cost have upper bounds, respectively,
$$
 \begin{array}{ll}
 x\text{ and an outer endpoint outside}:&
           O(\min(d^2,d/t)),\\
 y,z\text{ outside}:&
           O(\min(d,d^2/t)).
 \end{array}                                                               \tag{4}
$$
These follow by using two ordinary inputs as in AP, then using $y,z$ with the partner kernel bound. If $a=r$ the first bounds $d^2,d$ in these minima may both be multiplied by $r^{1-i}$ using the free digits.

For $a=p$ the sequence of $t$ increases by the factor $p$ at each step. For $A,B>0$,
$$
              \sum_i t^\lambda\min(A,B/t)\ll A^{1-\lambda}B^\lambda           \tag{5}
$$
by splitting at $B/A$. Constants are absolute for $l$ sufficiently large after fixing $\lambda$, since $l^\lambda\ge2$. For $a=r$ interpolate between the strengthened bounds of (4) with exponents $1-\lambda,\lambda$, obtaining the same bound with decay $r^{-(i-1)(1-\lambda)}$ before summation, uniformly over all singularities. Thus the total of these adjusted changes, counting either orientation, is
$$
                     O(b l^{-1+\lambda}+d^{1+\lambda}).                      \tag{6}
$$
This already suffices for near blocks by AP §5. It is essential here to apply (5) when the changed prime can have arbitrarily high exponent.

For far blocks keep only the following possibilities as potentially large:
$$
                      l^{-1/8}\le t\le l^{1/8},
           \qquad i=1\ \text{if }a=r.                                       \tag{7}
$$
There is at most one $i=j$ for $a=p$ since $T=r^2$ is fixed, and at most one $h$ with $T=p^{2h}$ for $a=r$ since distinct values differ by at least $p^2$. For $a=p$ the skipped terms of (4) cost $O(d l^{-\lambda/8})$ in total by summing $d\min(t^\lambda,t^{-1+\lambda})$ on the two tails. For $a=r$ use the strengthened interpolation for $i\ge2$ and the same tail estimate for $i=1$, taking a maximum over $h$. Together with the at-most-one-outlier terms and nonsingular changes the discarded costs are $o(d)$ uniformly since $d>l^{-1/8}$. If $d<d_0$ for a small fixed constant, also skip the terms in (7) with $t>1$ at cost $O(d^{3/2}+l^{-1+\lambda})$. Indeed the second row of (4) costs $O(d^2)$ after adjustment and the first costs $O(d^{2-\lambda})$ by interpolation.


## 3. A discrepancy for each possible change

For each retained changing prime choose one rotation giving the maximum raw block success for its change in a prescribed direction. Use the unrestricted raw probability, dropping tests in this far block. Its inverse realizes the opposite maximum by changing $(x,y)$ to $(x,z)$. One can maximize over the symmetric set of all rotations of the given local type and kernel, whether or not they arise in comparisons, as only finitely many lift digits affect the count. Omit empty types. Write $\mathcal V$ for the resulting at most four rotations and $E_u$ for the success event on the common probability space of two independent allowed lifts $x,y$. Put
$$
                              Z=\sum_{u\in\mathcal V}\Pr(E_u).
$$
The total adjusted cost of all retained changes is at most $Z+O(\lambda)$, since by (3) the adjustment replaces a probability $z$ by at most $z^{1-\lambda}\le z+O(\lambda)$ uniformly on $[0,1]$. For $d<d_0$ it is at most $Z$ by the last deletion in §2.

For a changing prime $a$ use the fiber sizes $f_c$ of $S$ over the full unchanged partner classes $c$. If the two inputs have partner coordinates $c,w$, write $w'=(1-u)c+uw$. The discrepancy event is
$$
                            D_a(x,y):\quad f_w\ge l^{1/2} f_c .
$$
Then
$$
                       \Pr(E_u\setminus D_a)\le l^{-1/2}.                     \tag{8}
$$
Indeed for each $c,w$ the change of variables in the changing coordinate gives at most $f_w f_{w'}/(q_a s^2)$ by RB (3), with the input probabilities included. Off $D_a$ bound $f_w$ by $l^{1/2}f_c$ and sum, using that $w\mapsto w'$ is a permutation and $q_a\ge l$.

For any rotation with both coefficients $u,1-u$ invertible throughout this block, the probability of success on $D_a$ is at most $2l^{-1/4}$ by AP (5), with $l$ used in the threshold. The argument only needs the permutation of either input with the other fixed, on both the partner group and the changed-prime coordinate group. It also holds on $D_a(y,x)$. To bound the loss at this unchanged rotation it remains to estimate the **union** of all these discrepancies.

## 4. Intersections of two output events

The following finite-precision determinant estimate avoids assuming that two discrepancy events are independent. Take the two outputs
$$
                      z=x+u(y-x),\qquad w=x+v(y-x).
$$
Their simultaneous success probability is at most
$$
           \prod_{\mathfrak p\mid p r}
                (N\mathfrak p)^{\min(e_{\mathfrak p},
                                  {\rm ord}_{\mathfrak p}(u-v))},             \tag{9}
$$
where $e_{\mathfrak p}$ is the local exponent of the block modulus and the order of zero is infinite. This applies to any coefficients, including $v=1-v_0$ for a reversed input pair. Indeed start with unrestricted integral Haar inputs in the block, use $x,y-x$ as variables, and prescribe one class each for $z,w$. The difference variable must map under $u-v$ to a prescribed class modulo the block modulus. Its probability at a prime ideal is at most the factor in (9) times $(N\mathfrak p)^{-e_{\mathfrak p}}$. The $x$ variable then costs another $(N\mathfrak p)^{-e_{\mathfrak p}}$. Sum over $s^2$ allowed output class pairs and divide by the probability of two allowed inputs. This gives (9) by dropping the input restrictions in the numerator.

* For $u,u^{-1}$ on the same input order the two expanding factors in (9) at the changing prime give $q_a^{-2}$. At the partner $u$ is one modulo its prime and $u+1$ a unit since the prime is odd. Thus the loss is exactly $T$ by $u-u^{-1}=(u-1)(u+1)/u$. The bound is at most $l^{-7/8}$ by (7). For opposite input orders involving the same changing prime the two required discrepancies are disjoint after (8).

* Suppose both changing primes occur, necessarily both split. Write $u$ for a change $j$ at $p$ and $v$ for a change of size one at $r$. For the same input order, on each contracting side the other multiplier is a unit, so (9) costs $1/(p^j r)$.
* On opposite input orders the relevant difference is $u+v-1$. Here $v$ has singular precision $h$ at $p$ with $1\le h\le k$ and $T_v=p^{2h}$. The two conditions (7) give
  $$
        |j\log p-2\log r|\le(\log l)/8,\quad
        |\log r-2h\log p|\le(\log l)/8 .
  $$
  Hence $|j-4h|\le3/8$, so $j=4h$. On the expanding side at $p$ the order is $-j$. On the contracting side the truncated order is at most $h$. Indeed if $h<k$ the order of $v-1$ is exactly $h<j$, and otherwise truncation suffices. At $r$ the expanding order is $-1$ and the contracting loss is at most one by truncation. Thus (9) is at most $p^{h-j}\le l^{-3}$. Simply treating the contracting coefficient as a unit in this reversed case would be incorrect.

Apply the two-term inclusion-exclusion lower bound to the events $E_u\cap D_a$ for $u\in\mathcal V$ and their input reversals. There are at most eight such events. By (8)–(9) their union has mass at least $2Z-O(l^{-1/2})$. In particular $Z\le1/2+O(l^{-1/2})$. The preceding generic success estimate on each discrepancy therefore bounds the unchanged nonsingular probability by
$$
                              1-2Z+O(l^{-1/4}).                              \tag{10}
$$

## 5. End of the argument

On far blocks the unchanged nonsingular cost is also at most $1-cd$ by the additive energy argument of CP. Thus adding the changed costs leaves a margin at least $\max(cd,2Z)-Z\ge cd/2$ before errors. For $d\ge d_0$ those errors are $O(\lambda)+o(1)$, and for $l^{-1/8}<d<d_0$ they are $O(d^{3/2})+o(d)$. The singular unchanged alternative has cost at most $l^{-2\lambda}$ and combines with $Z\le1/2+O(l^{-1/2})$ as well. Choose $d_0$ small, then $\lambda$ small, then $H_0$ large. Hence each nonexceptional far block contributes at most one in total.

On near blocks (6) gives $O(d l^{-\lambda/8})$ after including the other changes. Exactly as in AP §5, use the unchanged saving for $d\ge l^{-1+\lambda/16}$ and the test-only bound otherwise. This gives summable excesses. The product, large-denominator deletion and Cauchy–Schwarz steps of AP now give (1). The conclusion persists inside every fixed positive fraction of $P$.

We used the squarefree partner twice. Its fixed nontrivial odd kernel size leaves at most one candidate $j$ in (7), and truncation at one controls the reversed comparison in §4. When both exponents grow, several changes of different sizes at the same prime may survive. The argument above does not sum those changes or handle general planar sets.

[Finite checks](check_one_power.py) · [Results](one-power-results.txt)

