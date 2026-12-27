# A light-prime sieve and a local inverse bound for sparse rectangles

**Research draft for review · 27 December 2026.** We use [sparse pins](../../pin-fibers/sparse-pins.md) (SP), [two rotations](../../pin-fibers/sparse-structure.md) (SA), [the uniform height implication](../../pin-fibers/sparse-iteration.md) (SI), [the one-band sieve](../../pinned-604-additive-sets/sieve.md) and [the rank-two reductions](../../pinned-604-additive-sets/rank-two.md) (RT). In particular RT imports the reciprocal prime sum argument of Price §23. All results here are subject to those inputs. We use no conjectural lower bound on pin counts.

## 1. A local obstruction

Use the notation of SP. The set $P$ has $n$ points in a rank-two arithmetic rectangle with $N$ sites, $K=N/n$, $T=\log K$, $L=\log(2n)$. Write $S(P)=\sum_{x\in P}D_x(P)$ for the sum of positive pinned distance counts and $E(P)$ for the additive energy. Assume $T$ is sufficiently large and $T\le c_0\sqrt{\log N}$.

After the elementary reductions of SP §1 we may assume the generator ratio is imaginary quadratic, of absolute field discriminant $\Delta$. The other cases already give linear counts at each pin. Set $Y_0=e^{100T}$, $H_p=\lceil100T/\log p\rceil$. For either prime ideal $\mathfrak p$ over a split rational prime $p$, write $D_{\mathfrak p,j}$ for the probability that two independent uniform points of $P$ have equal residues at that side through level $j$, in the sense of SP §1. This includes the diagonal. For a sufficiently large **absolute** constant $C_0$ put
$$
 \mathcal A=\sum_{\substack{p\le T^{C_0}\\p\ {\rm split}}}
 (\log p)\min_{\mathfrak p\mid p}\sum_{j=1}^{H_p}
                \min(D_{\mathfrak p,j},1-D_{\mathfrak p,j}).                 \tag{1}
$$
In particular $\mathcal A\ll T$ by SP (3). Each inner sum is the expected absolute deviation of the truncated order from its median. A fixed large common divisor can contribute very little. Only **one** side per prime is needed, since the length fixes the sum of the orders.

**Proposed inverse bound.** There are absolute $C_0,C,c_0,c>0$ such that for every $C_0\log T\le s\le T$,
$$
 S(P)\le c n^2\sqrt{s/L}
 \quad\Longrightarrow\quad
 \boxed{\displaystyle\log\Delta+\log\frac{n^3}{E(P)}
                    \le C(s+\mathcal A).}                                  \tag{2}
$$
Thus if $\mathcal A\le B\log T$, then for suitable $C_B$ the pin sum is $\gg n^2\sqrt{\log T/L}$ whenever $E(P)\le n^3T^{-C_B}$ or $\Delta\ge T^{C_B}$. This includes the situation where one can choose a side at each $p\le T^{C_0}$ with all $D_{\mathfrak p,j}\le B' p^{-j}+1/n$, for fixed $B'$. The diagonal contribution after summation is negligible since $T^{C_0+1}=o(n)$. No hypothesis is made at larger primes.

More generally, if $b=\log(n^3/E(P))$ and $b\ge C'(\mathcal A+\log T)$ for a large absolute $C'$, then
$$
                         S(P)\gg n^2\sqrt{b/L}.                              \tag{3}
$$
Indeed $b\le T+\log 4$ by $|P-P|\le4N$ and Cauchy–Schwarz. Use $s=b/(2C)$ in (2), increasing $C$ to at least two first. Equations (2)–(3) retain a restriction on the low-prime distribution. They do not resolve the unrestricted problem.

The key is to sieve selected primes as small as $T^{C_0}$ even though the loss from the ambient rectangle is $e^T$. The sieve works for products of arbitrary subsets with a small **absolute** error, and can carry a score from untested primes. We give this part in detail.

## 2. A moment estimate with an extra score

Fix $0<\alpha<1/4$, an integer $M\ge1$ and an error exponent $A\ge 10$. Choose $C_0$ large enough in terms of these constants. Use any list of split primes
$$
  T^{C_0}<p\le Y_0,\qquad D_{\mathfrak p,1}\le p^{-\alpha}
$$
with one designated side $\mathfrak p$ per prime. Write $I_p(d)$ for its bad-event indicator, equality of residues at level one for displacement $d$. Group the list by
$$
        2^j C_0\log T<\log p\le2^{j+1} C_0\log T,\qquad j\ge0 .
$$
An allowed support $I$ selects at most $2(M+j)+1$ primes from block $j$. Set $q_I=\prod_{p\in I}p$ and $I_I(d)=\prod_{p\in I} I_p(d)$. For any real coefficients $|a_I|\le1$ form
$$
              F(d)=\sum_I a_I I_I(d),\qquad f_0=\sum_I a_I/q_I
$$
over allowed supports, including the empty one.

The nonnegative score $B(d)$ can equal one. We also allow a finite sum of nonnegative terms, each on a single **untested** prime $p\le Y_0$, with periodicity in the two coefficient coordinates modulo $p^{H_p}$. The score is a function of the difference. For uniform independent residue coordinates on these untested primes assume
$$
                \big(\mathbb E_{\rm ind} B^m\big)^{1/m}\le T^4,
           \qquad m=2\lceil T/\log T\rceil.                                 \tag{4}
$$
For any $X,Y\subseteq P$ we claim
$$
 \frac1{n^2}\sum_{x\in X,y\in Y}B(y-x)\big(F(y-x)-f_0\big)
                          =O(T^{-A}).                                       \tag{5}
$$
The range $T\le c_0\sqrt{\log N}$ here needs sufficiently small $c_0$ depending only on the fixed constants.

To prove (5) set
$$
 g(x)=\frac1n\sum_{y\in Y}B(y-x)
       \sum_{I\ne\varnothing}a_I\big(I_I(y-x)-q_I^{-1}\big).
$$
First average $g^m$ over independent uniform residues of $x$. The $y$ variables retain their original values in $Y$. Given a tuple $I_1,\ldots,I_m$ of nonempty supports, the corresponding term vanishes if one support is disjoint from the union of the others. Indeed we can center in those primes for each fixed $y$ tuple. Otherwise the intersection graph has no isolated vertex. There is an ordering with at least $m/2$ steps meeting an earlier support, obtained by visiting a spanning tree in each component from the root outwards.

Here are absolute bounds for these terms. First integrate the score factors at the untested primes. For every fixed tuple of $y$'s the integral of their product is at most $T^{4m}$ by Hölder, (4) and translation invariance. Bound each centered factor by $I_I+q_I^{-1}$. Averaging over the $y$'s with their factors $1/n$ now gives a product of nonnegative functions
$$
        h_I(x)=\frac1n\sum_{y\in Y}\big(I_I(y-x)+q_I^{-1}\big).
$$
For any ordering let $O$ be the previously used primes and $J=I\cap O$. Conditional on the residues at $O$, the average of $h_I$ over its fresh primes is at most
$$
 \frac2{q_{I\setminus J}}
 \begin{cases}
  1,&J=\varnothing,\\
  (\max J)^{-\alpha/2},&J\ne\varnothing .
 \end{cases}                                                               \tag{6}
$$
For the second line the proportion of $P$ in any one old residue at prime $p$ is at most $\sqrt{D_{\mathfrak p,1}}$, and $1/q_J$ satisfies the same upper bound with $p=\max J$. The product of the bounds (6) controls the integral of the product by integrating the last factor first, then proceeding backwards.

For each step the sum of the fresh weights $\prod_{p\in I\setminus J}1/p$ over all choices is at most $\prod_{p\le Y_0}(1+1/p)\le T^{C_1}$ with an absolute $C_1$, by the reciprocal prime bound. If $J\ne\varnothing$ and $\max J$ belongs to block $j$, the number of possible $J$'s is at most
$$
                     \exp(C_M(j+1)^2\log T).
$$
Indeed $|O|=O_M(m(\log T)^2)\le T^2$, and through block $j$ there are $O_M((j+1)^2)$ selected entries in one support. Thus for any fixed $D>0$, by taking $C_0$ sufficiently large, the sum of (6) over intersecting choices is at most
$$
       2 T^{C_1}\sum_{j\ge0}
          \exp\big((C_M(j+1)^2-\alpha 2^j C_0/2)\log T\big)
                      \le T^{-D}.                                            \tag{7}
$$
The sum over disjoint choices is at most $2T^{C_1}$. Summing in the selected order, allowing all $m!$ orderings and at most $2^m$ patterns of intersecting steps, gives
$$
         \mathbb E_{\rm ind}|g|^m
         \le T^{4m} m! 2^m (2T^{C_1})^m T^{-Dm/2}
         \le T^{-(A+5)m}                                                     \tag{8}
$$
with $D$ sufficiently large.

The comparison with the actual rectangle requires cancellation to be handled before taking absolute values. In each expanded term, choose one score summand per factor if needed. Any support has
$$
 \log q_I\le\sum_{j:\,2^j C_0\log T<100T}
          (2(M+j)+1)2^{j+1}C_0\log T\ll_M T\log T .
$$
Each score summand adds at most $200T$ to the log modulus. The common modulus of a term is at most $\exp(O_M(mT\log T))\le N^{1/20}$ by decreasing $c_0$. Since $\min m_i>N^{1/3}$ in our reduction, the two-coordinate residue probabilities on the rectangle differ from uniform by relative $O(N^{-1/4})$. Bound the absolute comparison error by this factor times the sum of the independent absolute majorants. For the latter sum use (4) and (6) in the original order, including **all** tuples and allowing disjoint and intersecting choices at every step. This costs at most $T^{O(m)}$. Nonnegativity of the score summands allows them to be recombined before using (4). Hence
$$
 \mathbb E_R |g|^m\le T^{-(A+5)m}+O(N^{-1/4}T^{O(m)})
                       \le 2T^{-(A+5)m}.
$$
Here $m\log T=O(T)$ and $\log N\gg T^2$. Restriction to $P$ costs at most $e^T$, whose $m$-th root is at most $T$. Hölder now proves (5).

## 3. The two sieve intervals

At the light primes of §2 let $W_\ell$ denote survival and $\Omega_\ell=\prod(1-1/p)$. Use the one-band construction with the blocks of §2, ordered from small log primes upwards. The order is permitted since the reciprocal sums on individual blocks are bounded. With $M$ fixed sufficiently large, let $U_\ell$ be the product of the upper block polynomials through degree $2(M+j)$ and $E_\ell$ the sum with exactly one factor replaced by the positive elementary symmetric polynomial at the next degree. Then
$$
 0\le U_\ell-W_\ell\le E_\ell,\qquad
 \Omega_\ell\le u_\ell\le1.02\Omega_\ell,\qquad
                 0\le e_\ell\le0.02\Omega_\ell ,
$$
where lowercase letters are independent means. These follow from the summable factorial errors in the one-band proof. Both expansions have coefficients of modulus at most one on allowed supports, since the exceptional block of a term of $E_\ell$ is identifiable by its degree.

Independently test one fixed side over each split $Y_0<p\le N^\theta$ as in SP §3, taking $\theta$ a sufficiently small absolute constant. Write $W_h,\Omega_h,U_h,L_h$ for the high survival indicator, product, majorant and minorant, with means $u_h\le2\Omega_h$ and $l_h\ge0.9\Omega_h$. Put $W=W_h W_\ell$ and $\Omega=\Omega_h\Omega_\ell$. With $A=10$, we have for all products of subsets
$$
 \frac1{n^2}\sum_{x\in X,y\in Y} W(y-x)
           \ge 0.8\,\Omega\frac{|X||Y|}{n^2}-O(\Omega_h T^{-10}).             \tag{9}
$$
For any of the scores in §2,
$$
 \frac1{n^2}\sum_{x\in X,y\in Y} W(y-x) B(y-x)
      \le 3\Omega\frac1{n^2}\sum_{x\in X,y\in Y} B(y-x)
                         +O(\Omega_h T^{-10}).                               \tag{10}
$$

Indeed $W\ge L_h U_\ell-U_h E_\ell$ by the pointwise bounds and $W\le U_h U_\ell$. For a nonnegative low polynomial $G=U_\ell,E_\ell$ or $U_\ell B$, use the Gram calculation of SP (6) on $X,Y$ separately. Either high polynomial can be replaced by its mean with absolute normalized error $O(\Omega_h g_0 K/Y_0)$, where $g_0$ is the independent mean of $G$. The low frequencies separately have denominators $\le\exp(O_M(T\log T))\le N^{1/100}$ and $g_0=O(T^4)$ by (4) and the disjoint prime supports. Apply (5) to the remaining low factors. This gives (9)–(10), with all the errors in high-sieve units. The rational prime product estimate gives $\Omega_\ell\gg1/T$.

## 4. The cost of recording the remaining orders

We may assume $\log\Delta\le C_*T$ by SP (2), since that estimate already implies the desired pin lower bound for every $s\le T$, with a smaller constant in the premise of (2) here. Temporarily use a parameter $C_0\log T\le V\le T$ with no further restriction on $\Delta$.

For $p\le T^{C_0}$ select the side minimizing (1). At split $T^{C_0}<p\le Y_0$ select a side with $D_{\mathfrak p,1}\le p^{-\alpha}$ whenever possible, calling such primes light. Call all others heavy and select either side there. Use the low test of §3 **only** at light primes with $\log p>V$. With $\alpha$ fixed sufficiently small below and $C_0$ sufficiently large, the following estimates hold.

1. On light primes with $\log p\le V$, the expected sum of the selected truncated orders times $\log p$ is $O(V)$ on ordinary pairs. Use SP §2 with $a=T/V$ and the full truncations $H_p$. Indeed $a(\log p)p^{-\alpha/2}\le1/4$ for large $T$ on $p>T^{C_0}$. The logarithm of the independent exponential moment on any sublist is $O(aV)$ by the local telescoping there, including the full geometric series. Each individual scaled mean is at most $200Ta p^{-\alpha}=o(T)$. If the total scaled mean exceeds a large constant times $T$, take the shortest initial list reaching this threshold, of scaled mean $W'=O(T)$. The positive moment of degree $\lfloor W'\rfloor$ uses modulus $\le Y_0^{2\lfloor W'\rfloor}\le N^{1/10}$ after decreasing $c_0$. The Jensen and Stirling argument of SP §2 gives the contradiction. All constants in the $O(V)$ bound can be chosen absolute, independently of $\alpha$ once $C_0$ is sufficiently large.
2. On all untested $p\le Y_0$ together the corresponding ordinary mean is $O(T)$ by SP (3), with absolute constant. In particular
$$
     \sum_{\rm heavy} p^{-\alpha}\log p\ll T,\qquad
     \sum_{\rm heavy}p^{-2\alpha}\ll T^{1-\alpha C_0}=o(1).                    \tag{11}
$$
3. On $p\le T^{C_0}$ use the sum of absolute deviations of the selected truncated orders from their medians, weighted by $\log p$. Its ordinary mean is exactly $\mathcal A$. Indeed for a nonnegative integer-valued variable $Z\le H_p$ take $m_p$ to be the number of indices $1\le j\le H_p$ with $\Pr(Z\ge j)\ge1/2$, and sum the expected mismatches of the indicators $1_{Z\ge j}$ and $1_{m_p\ge j}$.

All three scores satisfy (4). For the first two, each summand is nonnegative, bounded by $200T$ and has independent mean at most $(\log p)/(p-1)$. Their sum has independent mean $O(T)$. By independence across rational primes and the chord bound for $e^x$ on $[0,1]$, the exponential moment of the sum divided by $200T$ is bounded. Its $m$-th moment therefore has $m$-th root $O(mT)$. For the third score use domination by the ordinary truncated order score plus $\sum m_p\log p\ll T$, by the median definition and SP (3).

By (9)–(10) and Markov, at least $c_1\Omega n^2$ passing nonzero arms have all three scores bounded respectively by
$$
                      C_2 V,\qquad C_2 T,\qquad C_2(1+\mathcal A),             \tag{12}
$$
for absolute constants $c_1,C_2$. As in SP §3 also remove arms hitting a side through level $H_p$ for any $p\le Y_0$. The high-test upper bound there costs $O(\Omega_h n^2 K Y_0^{-1/2})=o(\Omega n^2)$, and includes the diagonal if needed. Alternatively the diagonal alone costs at most $n=o(\Omega n^2)$, since $\log\Delta\le C_*T$ gives $\Omega_h\gg\sqrt{T/L}$ by RT. Decrease $c_1$ as needed.

Group these arms at each pin and length by their orders above $N^\theta$. This gives a bounded number of groups, since the normalized ideal norm is $O(N^{10})$ by SP §1. Within any group the orders on the two tested lists are fixed. On all other split primes the change in the chosen order determines the opposite change on the other side. For every ratio $u=d'/d$ within a group, let $H(u)$ be the log norm of its denominator ideal as in SI. Then
$$
                H(u)\le 2 C_2 T,\qquad
       \#\{u:H(u)\le h\}\le\exp(C_3(V+\mathcal A)+2\alpha h)                 \tag{13}
$$
where the count is over **all groups together**. In fact $H(u)$ is the sum of the absolute changes in the selected orders times $\log p$, proving the first assertion by (12). On primes through $T^{C_0}$ the signed deviations from the fixed medians can be recorded per arm by two positive integers of product at most $\exp(C_2(1+\mathcal A))$, using prime powers for positive and negative deviations separately. The selected light orders below the test need one integer per arm of size at most $\exp(C_2 V)$. On heavy primes record just the signed changes $k_p$. By (11) the number of such vectors with cost at most $h$ is bounded by
$$
 e^{2\alpha h}\prod_{\rm heavy}
        \left(1+2\sum_{j\ge1}p^{-2\alpha j}\right)
                  \le e^{2\alpha h+o(1)} .
$$
The resulting ideal orders determine the ratio up to at most six units. This proves (13). The constants $C_2,C_3$ here do not depend on $\alpha$ or $C_0$.

## 5. Removing rare pairs by their heights

Write $B_*=V+\mathcal A$. We first prove the implication
$$
  S(P)\le c_2\Omega n^2
     \quad\Longrightarrow\quad
  \log\Delta+\log(n^3/E(P))\le C_4 B_*                                      \tag{14}
$$
with constants independent of $V$ and of $\log\Delta/V$. If $B_*\ge\delta T$ with a fixed small absolute $\delta>0$, use $\log\Delta\le C_*T$ and $n^3/E(P)\le4e^T$ directly. Hence assume $B_*<\delta T$.

For distinct nonreal rotations $u,v$ let $Q_{u,v}$ count the ordered pairs in $P^2$ on which both rotations have outputs in $P$. Use the uniform absolute constant $C_{\rm ht}\ge1$ from SI §2. If $Q_{u,v}\ge n^2e^{-4w}$ for $w\to\infty$, $w=O(T)$, then
$$
              \max(H(u),H(v))\le C_{\rm ht}w,\qquad
                         \log\Delta\ll w.                                    \tag{15}
$$
Set $h_* = D_* B_*$ with a sufficiently large absolute $D_*$. The following deletions refer to base arms of (12). Their comparison partners always come from the original groups in §4.

For $h=h_*,2h_*,4h_*,\ldots$ with $h<2C_2T$, remove base arms with two distinct nonreal rotations to their group having maximum height in $(h,2h]$. By (15) with $w=h/(2C_{\rm ht})$, each such pair satisfies $Q_{u,v}<n^2e^{-2h/C_{\rm ht}}$. The high-test transfer SA (7) bounds the passing count for a given pair by
$$
          O\big(\Omega_h n^2(e^{-2h/C_{\rm ht}}+e^{-17T/4})\big),
$$
since $K^2Y_0^{-1/16}=e^{-17T/4}$. Here and below $\Omega_h$ denotes the **high sieve product**, independent of the height variable $h$. By (13) we multiply this bound by at most $\exp(2C_3 B_*+8\alpha h)$ per interval. Choose $\alpha$ so small that $8\alpha\le1/(2C_{\rm ht})$ and $16\alpha C_2\le1/2$. Choose $D_*$ so large that $2C_3/D_*\le1/(2C_{\rm ht})$ and $D_*/C_{\rm ht}>10$. Then take $\delta$ sufficiently small. Summing the deletions costs $o(\Omega n^2)$, since $B_*\ge C_0\log T$ and $\Omega_h/\Omega\ll T$.

Among pairs with both heights at most $h_*$, remove base arms admitting a pair with $Q_{u,v}<n^2 e^{-4D'B_*}$. The list of pairs has size at most $\exp((2C_3+4\alpha D_*)B_*)$. Choose $D'$ larger than $2C_3+4\alpha D_*+10$ and decrease $\delta$ if necessary so that $(2C_3+4\alpha D_*)\delta<1$. The same high-test transfer gives another $o(\Omega n^2)$ loss.

Finally, groups of size at most three account for at most a fixed constant times $S(P)$ base arms. With $c_2$ sufficiently small in (14), some remaining base arm belongs to a group of size at least four. At most two ratios are real, so it admits a pair of distinct nonreal rotations, necessarily with
$$
                       Q_{u,v}\ge n^2 e^{-4D'B_*}.
$$
By (15) this gives $\log\Delta\ll B_*$. For either one of the two rotations the unconstrained triple count $T_u$ of SP §6 is at least $Q_{u,v}$, and SP §7 gives $T_u^2\le n E(P)$. This proves (14).

## 6. Removing the discriminant dependence

Fix $0<\xi<\min(1/C_*,1/(2C_4))$ once and for all, and take
$$
                           V=\max(s,\xi\log\Delta).
$$
Then $C_0\log T\le V\le T$. We tested at most one side of each split prime with $e^V<p\le N^\theta$, and none below or at $e^V$. By the uniform split-prime estimate of RT with $V\ge\xi\log\Delta$,
$$
                          \Omega\gg_\xi\sqrt{V/L}.
$$
Taking $c$ sufficiently small in (2) triggers (14). Since $V\le s+\xi\log\Delta$, absorb $C_4\xi\log\Delta$ into the left side. This proves (2), including the large-discriminant cases already set aside.

The saving in (3) is strongest when additive energy is low relative to the deviations in (1). A union of many residue classes at small primes may have a large value of (1). The argument supplies no general way to remove that obstruction or to deduce small doubling from large energy.
