# Thick rows with many denominator primes

28 December 2026 · AI-assisted proof candidate for independent review

## 1. Two extensions and a reduction

For fixed $\alpha,C>0$ write
$$
 P=\bigcup_j P_j,\qquad P_j=\{u_j+t+i b_j:t\in A_j\},\quad
 A_j\subset\mathbb Z,\quad m_j=|A_j|\ge n^\alpha,\qquad n=|P|.
$$
Heights $b_j$ are distinct, and each $A_j$ lies in an interval of length $C m_j$. Suppose $u_j\in\mathbb Q$ with reduced denominator at most $n^C$ and the full horizontal span is at most $n^C$. Integral parts of shifts can be moved into the labels. We allow a common similarity. Take $n\ge2$. Put $L=\log(2n)$ and let $D_x(P)$ count positive distances.

**Theorem A.** There is $\sigma=\sigma(\alpha,C)>0$ such that if the **union** $G$ of horizontal denominator prime supports satisfies
$$
                         \sum_{p\in G} p^{-\sigma}\le B,                 \tag{1}
$$
then, with arbitrary real heights,
$$
               \sum_{x\in P}D_x(P)\gg_{\alpha,C,B} n^2/\sqrt L.           \tag{2}
$$

There is no common denominator size bound. For example each row can use an arbitrary divisor of a product of $\lfloor R^{\sigma/2}\rfloor$ primes in $[R,2R]$, subject to the individual size bound. One may take $R$ of order $\log n$ and $\sigma<1$. This allows unboundedly many prime factors per row. The [earlier result](../branching-and-pins/rows-powers.md) allows any union under a fixed bound on their number per row, so these hypotheses are complementary.

**Reduction without (1).** If the ordered row pairs with $(b_k-b_j)^2\notin\mathbb Q$ have weight at least $\eta n^2$ for fixed $\eta>0$, giving a pair weight $m_jm_k$, the conclusion strengthens to $\gg_{\alpha,C,\eta} n^2$ **with no restriction on the prime supports**. More generally either the linear aggregate bound holds or a positive fraction of the points on whole rows translates into one imaginary quadratic field with polynomially bounded individual heights. There is no assertion of a single polynomial denominator.

**Theorem B.** In an imaginary quadratic field $K$ with $|\mathrm{disc}\,K|\le n^C$, suppose, after translation, all $c_j=u_j+i b_j\in K$ have absolute multiplicative heights at most $n^C$, taking $0\le u_j<1$. Keep the row, thickness and span assumptions above. There exists $\sigma=\sigma(\alpha,C)>0$ such that the following suffices for (2). Choose a set $G$ and one set $S_j$ per row with
$$
         \sum_{p\in G}p^{-\sigma}\le B,\qquad
         \sum_{p\in S_j}p^{-\sigma}\le B\quad\text{for every }j.            \tag{3}
$$
For each split prime $p\notin G$, at least one of these three conditions must hold.

1. All $u_j-u_k$ are $p$-integral.
2. All $i(b_j-b_k)$ are integral on both sides of $p$.
3. For all $j,k$ with $p\notin S_j\cup S_k$, the difference $c_j-c_k$ is integral on both sides of $p$.

For instance take $G$ empty and use the rational primes below the denominator ideal of $c_j$ for $S_j$. The union of the $S_j$ can be unrestricted. The polynomial height bound on each $c_j$ is independent of any such union. Conditions 1 and 2 also permit large shared denominators in just one coordinate.

The first two results use the [quadratic correspondence argument](../separated-bridges/rows-real.md) with [rational labels](../branching-and-pins/rows-more.md). Theorem B has a separate proof. It adapts the [relative two-rotation method](../pin-scales/lattice-precision.md) to one free integer per point. Two useful features are a deterministic test on fractional differences and the use of **two** row supports to encode each changed prime. Neither the unrestricted ordinary-distance theorem nor an inverse theorem for that problem is assumed.

## 2. Irrational squared gaps and extraction of a field

We give the reduction first. Keep oriented distinct row pairs $j,k$ with $m_j\le m_k$. We can restrict initially to any fixed positive weight of such pairs, including just irrational squared gaps in the claimed linear case. Use [rows-more §1](../branching-and-pins/rows-more.md) through its field reduction. This step does not use the number of prime factors or squarefreeness. Indeed the labels in the correspondence are differences of two rational squares, of polynomial height by clearing the three row denominators. For three fixed rows and a nonzero label this also gives $n^{o(1)}$ possible horizontal displacement pairs by the integer divisor bound. Thus the same peeling and conjugate deletions cost $o(n^2)$ arms even on the restricted family.

Either we get the linear aggregate bound from unbounded pairs there, or we retain row pairs of weight $\gg n^2$ with $\beta^2=(b_k-b_j)^2$ of a common bounded degree $d$ and polynomial height. Within this family after the deletions, arms of the same pin and squared length
$$
                z=a+i\beta,\qquad r=z\bar z,\qquad
                a\in u_k-u_j+\mathbb Z
$$
have a common field $K=\mathbb Q(i\beta)$ of degree $2d$. The norms of numerator and denominator ideals, and the absolute values at embeddings and their inverses, are polynomially bounded for $z,r$. The field may vary across classes.

**When $d>1$.** Fix $\epsilon>0$ small. With $X=n^\theta$ for sufficiently small fixed $\theta>0$, we keep a fixed positive fraction of the arms satisfying
$$
             \sum_{\mathfrak p\mid p,\ p\le X}
               w_{\mathfrak p}(z)^+\log N\mathfrak p\le\epsilon\log n,
             \qquad h^+=\max(h,0).                                    \tag{4}
$$
Here $w$ is the integral ideal order and $N$ denotes the ideal norm. As in [rows-more §3](../branching-and-pins/rows-more.md), for a fixed pin and row, order at least $h>0$ restricts the target label to at most one class modulo $p^{\lceil h/e\rceil}$ where $e=w(p)$, by subtraction. Discard hits of order $e\lceil 2\log X/\log p\rceil$ at total cost $O(m_k/X)$ per pin and row, using $X^3\le n^\alpha$. The summed weighted cost below these caps is $O(m_k\log X)$ by the elementary prime sum, giving (4) by Markov. These counts can be made on the full initial row pairs before deletions.

Also discard arms with $w(r)=0,\ w(z)\ne0$ above $p>X$. One of the orders of $z,\bar z$ is then strictly negative and the other positive. The prime must divide the horizontal denominator since $z+\bar z=2a$. There are $O_C(1/\theta)$ such primes per row pair, each costing $O_d(m_k/X+1)$ by the positive-order test. Group the remaining arms at fixed pin and radius by their orders above $X$ and by intervals of width $\epsilon\log n$ in each $\log|\tau z|$ for embeddings $\tau$. This costs boundedly many groups, since the large-prime orders can now differ only above the support of $(r)$ and the total absolute large-prime orders of $r,z$ are bounded.

Fix a pin and target row $k$ and vary its target. All the denominator ideals of $r=a^2+\beta^2$ divide one integral ideal of norm $n^{O(1)}$ fixed by this row pair, by clearing the fixed denominators. For a comparison with $z'$ in the same group at $w=w_{\mathfrak p}$ put $m=w(r)$ and $m^-=\max(0,-m)$. Since $w(\bar z)=m-w(z)$,
$$
             |w(z'/z)|\le m^-+w(z)^++w(\bar z)^+
                                    +w(z')^++w(\bar z')^+.              \tag{5}
$$
Indeed each $w(z)$ lies between $-m^- - w(\bar z)^+$ and $w(z)^+$, and the corresponding inequalities hold for $z'$.

At $p\le X$ clip the signed order of each ratio to $[-m^-,m^-]$. Over **all** choices on this first row the clipped vectors number $n^{o(1)}$ by the divisor bound on the fixed ideal, since the field degree is bounded. The remaining order error has total absolute log norm at most $4\epsilon\log n$ by (4), conjugation stability and (5). Ratios with the same clipped vector therefore differ multiplicatively by an element of height at most $n^{10\epsilon}$, using the archimedean groups and large-prime equality. By the [bounded-degree height count](specialization.md) there are $n^{O_d(\epsilon)+o(1)}$ ratios for this pin and row.

A nonreal ratio $u$ can send $a+i\beta$ to a number with rational real part for at most one rational $a$. Two would imply $\Re u\in\mathbb Q$ and $\beta\Im u\in\mathbb Q$, forcing $\beta^2\in\mathbb Q$ by $|u|=1$. Take $\epsilon$ so the list size is $o(n^\alpha)$ and remove these single possibilities per pin and row. Only $\pm1$ remain inside each group. The linear aggregate bound follows.

**When $d=1$.** A row of size $\gg n$ already gives the linear bound by circle-line intersection. Use the initial rational squared-gap pairs of weight $\gg n^2$ before arm deletions. Two distinct anchor rows $j,l$ have common neighbors of total mass $\gg n$, by Cauchy–Schwarz on the incoming neighbor masses and $\sum m_j^2\le n\max m_j$. More precisely, if the pair weight is at least $\delta n^2$, a largest row of mass $\delta^2 n/4$ already suffices, and otherwise the diagonal costs at most $\delta^2 n^3/4$ in a total of at least $\delta^2 n^3$. We can assume there are at least three common neighbors by the same largest-row alternative.

Put $h=b_l-b_j$, $t_k=(b_k-b_j)^2$, $s_k=(b_k-b_l)^2$, $D_k=t_k-s_k$. Then
$$
          b_k-b_j=\frac{h^2+D_k}{2h},\qquad
          4t_k=h^2+2D_k+D_k^2/h^2.
$$
The $D_k$ are distinct. Subtract the second equations for two neighbors with different $D_k^2$ to see that $h^2$ is rational of polynomial height. All common neighbors translate into $K=\mathbb Q(ih)$ with polynomial individual heights and field discriminant, using the first equation and the rational horizontal data. Keep these whole rows. Their size is comparable to $n$, so fixed constants in powers can be enlarged. Applying Theorem B with every $S_j$ empty and condition 1 proves Theorem A once B is established. The exponent in A can be chosen solely in terms of $\alpha,C$ by starting with weight at least $3n^2/8$ in the largest-row alternative of [rows-more §1](../branching-and-pins/rows-more.md).

## 3. One congruence even on fractional displacements

Work now only under the hypotheses of Theorem B. Write $\Delta=|\mathrm{disc}\,K|$. The assumptions bound every point, displacement and nonzero ratio used below in height by $n^{O_C(1)}$, after a common horizontal integer translation to place one label at zero. This uses the full horizontal span and the individual height bounds. In particular numerator and denominator ideal norms are polynomially bounded.

Choose a large fixed $H>20$, $X=n^\theta$ with $\theta>0$ sufficiently small in terms of $\alpha$, including $3\theta\le\alpha/20$, and $Y=\max(H,\Delta^\kappa)$ with $\kappa>0$ sufficiently small that $Y<X$. Later we decrease $\kappa$ further. Test each split $Y<p\le X$. Order the two projections $K\to\mathbb Q_p$ once per prime. For the displacement $z=y-x$ use the first projection if both are integral or both nonintegral, and the unique integral one otherwise. **Forbid a zero digit at position zero** in this projection. For a fractional input this means the coefficient of $p^0$ in its ordinary $p$-adic digit expansion. Adding an integer leaves the negative digits unchanged and translates this digit modulo $p$. Thus every row pair gives exactly one excluded residue on the label difference, even when both sides have poles. This last case is deliberate padding.

Write
$$
              \Omega=\prod_{p\ {\rm tested}}(1-1/p)
                     \gg_{\kappa,H} 1/\sqrt L.
$$
The inequality is the [uniform split-prime estimate](rank-two.md), using $\log Y\ge\kappa\log\Delta$. The [one-band sieve](sieve.md) gives $\asymp\Omega m_jm_k$ passing pairs in each row pair. For unequal intervals take its minorant and majorant with denominator bound $n^{\alpha/40}$ and use the one-dimensional Gram bound separately on each interval as in [the rational-shift argument](../branching-and-pins/rows-more.md). Choose $H$ large enough for the lower bound. A further congruence of modulus $p^a\le n^{\alpha/20}$ for an untested prime costs $O(\Omega m_jm_k/p^a)$ by multiplying the upper polynomial by its indicator. These relative constants are independent of $\kappa$.

We will also use the following upper version. On at most eight independent integer intervals of lengths between $n^\alpha$ and $O_C(n)$, impose tests given by the complement of a union of at most nine affine hyperplanes at each selected prime, of densities $g_p\le9/p$ for the excluded unions. The passing count is $O(\prod(1-g_p))$ times the interval volume. Indeed the one-band upper polynomial has mean $O(\prod(1-g_p))$, bounding each Fourier coefficient by nonnegativity. With denominator bound $Q=n^{\alpha/40}$ there are $O(Q^9)$ frequencies and each nonconstant one has relative interval sum $O(Q/n^\alpha)$ by summing in one variable. Choose $\theta$ small enough for all these versions. Intervals can be enlarged to fixed-factor lengths to cover subsets.

Keep passing arms with
$$
     \sum_{\mathfrak p\mid p,\ p\le Y,\ p\ {\rm split}}
                w_{\mathfrak p}(z)^+\log p\le C_0\log Y .               \tag{6}
$$
A fixed positive fraction in units of $\Omega n^2$ remains with $C_0$ independent of $\kappa$. Indeed truncate at orders $\lceil 2\log Y/\log p\rceil$ as for (4), using the auxiliary sieve at moduli at most $Y^3$ and increasing $H$ if needed. The loss at the cap is $O(\Omega n^2/Y)$ and the mean below it is $O(\log Y)$ relative to $\Omega n^2$. Remove zero arms. At $p>X$ discard the exceptional arms and group by large orders as for (4), now with no archimedean grouping. The power saving there is negligible compared with $\Omega$. Call the resulting groups at a pin and positive radius the retained groups.

## 4. Which primes can change?

For $z,z'$ in one retained group let $u=z'/z$, with $q(u)$ the norm of its denominator ideal. A split prime contributes $p^j$ where $j$ is the absolute difference of orders on the first side. Other primes contribute nothing by conjugation. The following decomposition holds:
$$
 q(u)=q_* q_0,\qquad q_0\le Y^{2C_0},                                   \tag{7}
$$
where each prime of $q_*$ belongs to $G$ or occurs in at least **two of the three** row supports of $x,y=x+z,y'=x+z'$, counting the three positions separately.

Here is the verification. At a tested prime, if $m=w(z\bar z)\ge0$ both orders must be nonnegative, since a positive order opposite a negative one is forbidden. The first order is then zero and the allocation fixed. If $m<0$ both orders are nonpositive. Under condition 1 or 2 of B the two orders then coincide, since the sum or difference of the two projections is integral. Under condition 3 with at most one marked position, if the pin is unmarked one of the arms is integral on both sides, impossible. If just the pin is marked the two targets differ integrally, so the negative parts agree on each side, again fixing the allocation.

For a split prime at most $Y$ outside $G$ with fewer than two marks, the change is bounded by the sum of the four positive parts of the orders. Under 1 or 2, an arm with negative order must have both orders equal and negative. Under 3 with unmarked pin one arm is integral, giving $m\ge0$, so (5) applies with $m^-=0$. With just the pin marked the negative parts agree. This proves the bound by (6). Orders above $X$ were grouped. Take $q_0$ to consist exactly of the prime powers not covered by the support rule, proving (7).

## 5. Two rotations on horizontal rows

For distinct nonreal rotations $u,v\in K$ occurring together in a retained group with the same base arm, write $Z=\max(q(u),q(v))$. Count pairs $x,y$ giving four points
$$
                  x,\quad y,\quad x+u(y-x),\quad x+v(y-x)
$$
of $P$ with the three arms in one retained group. We show that for some $s=s(\alpha,C)>0$ the count satisfies
$$
                  e(u,v)\ll\Omega n^2 Z^{-s}.                         \tag{8}
$$
This does not use (3). The method is that of [lattice precision §2](../pin-scales/lattice-precision.md). The output count at fixed alternating sum and the last height argument need changes for horizontal rows.

**Walk extraction.** Put $\eta=e(u,v)/(\Omega n^2)$ and assume $\eta>0$. This ratio is bounded by §3. The ordered four-cycle count including repetitions is $O(\Omega^4 n^4)$. Fix the four row labels and use the upper sieve on four independent index intervals. At each tested prime the four edge exclusions are pairwise independent on the uniform residues since any two distinct edge differences are independent linear forms. The excluded union has density $4/p+O(1/p^2)$, giving the assertion after summing.

For precision, let $T$ be the bipartite matrix with kernel $1_{\rm edge}/\Omega$ on uniform probability spaces. The fourth powers of its singular values have bounded sum by the cycle count, so $TT^*T$ has bounded squared kernel norm by summing their sixth powers. Its kernel mean is at least $\eta^3$. Indeed it is $\eta$ times the average product of the row and column means of $T$ under edge probability, and Jensen for the logarithm gives the bound since $\mathbb E r\log r\ge\eta\log\eta$ for each marginal mean function $r$. Thus pairs joined by at least $(\eta^3/2)\Omega^3 n^2$ length-three walks have density $\gg\eta^6$ by Cauchy–Schwarz.

Apply [the elementary unweighted walk extraction, §4](../pin-fibers/sparse-structure.md) to that last graph. It gives sets $A,D$ of size $\gg\eta^6 n$ such that each pair in $A\times D$ has $\gg\eta^{36} n^2$ length-three walks in it. Expand the three edges independently. Every such pair thus has
$$
                         \gg\eta^{45}\Omega^9 n^8                        \tag{9}
$$
length-nine walks in the original graph.

**Sifting output tuples.** Write a walk as $a_0=x,a_1,\ldots,a_9=y$ and set $b_j'=(1-u)a_{\rm even}+u a_{\rm odd}$ for the successive edges. Then
$$
                V=b_1'-b_2'+\cdots+b_9'=(1-u)x+uy.
$$
Choose one endpoint pair in $A\times D$ per distinct $V$. The tuples from walks for these choices are distinct, since $V$ recovers the chosen endpoints and consecutive outputs recover the vertices. We claim that all such tuples number at most
$$
                       O\big(\Omega^9 n^9(1+\log(2Z))^{C_1}\big).       \tag{10}
$$

Fix the nine output rows of sizes $M_1,\ldots,M_9$. There are $O_C(\max M_j)$ possible $V$ since the imaginary part is fixed and the real part varies by an integer in an interval of that length. For each $V$ fix its chosen pair. Eliminate the output index of a largest row, using the alternating sum, and let the other eight integer indices vary over their intervals. Drop the membership requirement on the eliminated index. At tested primes where $u$ and $1-u$ are units on both sides, each edge difference in the ordered walk, oriented from even to odd, is affine in these eight variables on either projection with integral linear coefficients. This follows by successive inversion using $a_0$ and the $b_j'$. In particular its negative digits are fixed throughout these intervals. Our side choice in §3 is constant, and its test excludes a single affine hyperplane on the eight variables.

We check pairwise independence even when **different edges use different projections**. The choice of eliminated output does not matter on the space of variations with alternating sum zero. Use the first eight outputs as coordinates for this check. In a chosen projection put $U$ for the reduction of $u$, so $U\ne0,1$. For variations of the oriented edge differences $d_j=a_{\rm odd}-a_{\rm even}$, the first eight forms are triangular, with diagonal $1/U$ for odd $j$ and $-1/(1-U)$ for even $j$. The ninth form is the alternating sum of the first eight output variations divided by $1-U$, because $a_9$ is fixed. It is independent of the first seven individually. In the eighth form the coefficients at positions 7 and 8 are $1/(U(1-U))$ and $-1/(1-U)$, respectively. Their ratio differs from $-1$ since $U\ne1$, whereas the ninth form has ratio $-1$ in either projection. This proves the check.

The omitted primes divide $q(u)N((1-u)\mathfrak j)$ where $\mathfrak j$ is the denominator ideal of $u$. This positive integer is at most $4Z^2$. Thus dropping them from the ninth power product costs at most $(1+\log(2Z))^{O(1)}$, for instance by summing reciprocals of at most $O(\log(2Z))$ distinct primes. At the other primes the excluded union has density $9/p+O(1/p^2)$. Apply the eight-variable upper sieve of §3 and sum over $V$. This costs at most the product of the nine row sizes times $O(\Omega^9(1+\log(2Z))^{C_1})$. Sum over rows to give (10). The same proof works for $v$.

**Height.** Write $\lambda=u/(u-1)$, $\nu=v/(v-1)$, $t=\lambda/\nu$. It is nonreal since $\lambda,\nu$ are distinct with real part $1/2$. By (9) and (10),
$$
 |A-\lambda D|+|A-\nu D|\ll\eta^{-45}(1+\log(2Z))^{C_1}n .
$$
The difference triangle inequality with middle set $A$ now gives
$$
 |D-D|+|D-tD|\le K_0 |D|,\qquad
 K_0\ll\eta^{-102}(1+\log(2Z))^{2C_1}.
$$
Hence for $W=D-D$ the [covering argument, §5](../pin-fibers/sparse-structure.md) gives
$$
                   |W+tW+\cdots+t^{r-1}W|\le |W|K_0^{5(r-1)}
                   \quad(r\ge1).                                      \tag{11}
$$
This use of the covering argument only needs the two difference inequalities, with no integrality assumption.

If $\eta<n^{-\alpha/13}$ then (8) already follows for some $s>0$ from $Z\le n^{O_C(1)}$. Otherwise a single horizontal row contains a subset $D_0\subset D$ of size $\gg\eta^6 n^\alpha\ge n^{\alpha/2}$ for sufficiently large $n$, by pigeonholing over at most $n^{1-\alpha}$ rows. **Only the digits for (11) need to come from this row.** Translate $D_0$ by one of its points so that its differences are integers of magnitude at most $C n$.

Let $d>1$ be the norm of the numerator ideal $\mathfrak i$ of $t$ in lowest terms. All these translated points are distinct modulo $\mathfrak i^l$ for $l$ least with $d^l>C^2 n^2$. At some level $0\le j<l$ one residue class modulo $\mathfrak i^j$ has at least $|D_0|^{1/l}$ occupied children modulo $\mathfrak i^{j+1}$. Take one representative per child and subtract a fixed representative to obtain digits in $W$. Distinct digit strings give distinct sums in (11). At the first differing digit, after dividing by its power of $t$, some order at a prime of $\mathfrak i$ is strictly below that for $\mathfrak i^{j+1}$ while every later difference has at least that order. Let $r$ grow in (11) to obtain
$$
                (\log |D_0|)/l\le 5\log K_0 .
$$
Since $d\le n^{O_C(1)}$ this gives $d\le K_0^{O_{\alpha,C}(1)}$. Use $1/t$ for the denominator norm, with the same difference bound. Norm one is automatic.

With $a$ the denominator norm and $\xi=at\in\mathcal O_K$, the identities
$$
         v=\frac{a-\bar\xi}{a-\xi},\qquad
         u=\frac{\xi(a-\bar\xi)}{\bar\xi(a-\xi)}
$$
follow from $\bar\lambda=1-\lambda,\bar\nu=1-\nu$. As $|\xi|^2$ is the product of the two ideal norms, these formulas give $Z\le O(K_0^{O_{\alpha,C}(1)})$. Absorbing logarithmic factors proves (8), with the exponent independent of $\kappa,H$ and the support bounds.

## 6. Summing the rotations

Here we use (3). For each ordered pair of rotations in (8) classify its successful quadruples by **how (7) is witnessed**. The following details ensure that varying row supports incur no factor depending on their union.

Fix a dyadic range $Z_0\le Z<2Z_0$. Record the two error parts $q_0$ including the choice of side at each prime, and the signed prime powers from $G$ in the two denominators. At each remaining rational prime of either denominator choose two of the four positions marked there, as guaranteed by (7). Do this separately for each denominator and use a fixed tie rule. Place a copy of that signed prime power, including the rotation number and the chosen pair of positions, in the record of **both** positions. Call these four records $h_i$ and let $f_i(h_i)$ be the fraction of $P$ on rows whose supports contain every prime in $h_i$. The empty record has mass one. The full data recover both denominator ideals. A rotation in an imaginary quadratic field is fixed by its denominator ideal up to at most six choices, since the numerator is its conjugate and units are finite. Record these bounded choices as well.

For each such class the count, divided by $\Omega n^2$, is bounded by
$$
       O(Z_0^{-s})\quad\text{and}\quad
       O((1+\log(2Z_0))^{C_2} f_i(h_i) f_j(h_j))\quad (i\ne j).             \tag{12}
$$
The first bound is (8). For the second, any two positions recover $x,y$ since their coefficients in $x+\gamma(y-x)$ are distinct in $\{0,1,u,v\}$. On fixing those two rows, sift their label difference by the first arm test. Indeed $y-x$ is the difference of their points divided by the difference of the coefficients. Where that divisor is a unit on both sides, the negative digits are fixed and the chosen test excludes exactly one residue. As in (10), omitting the other primes costs a logarithmic power since the nonzero coefficient difference has numerator and denominator norms $O(Z_0^{O(1)})$, by clearing both denominator ideals and using its modulus at most two. The upper sieve and summation over the specified rows prove (12).

**The relative size matters.** We strengthen the first bound in (12) to
$$
                     O\big(Z_0^{-s}(\max_i f_i(h_i))^2\big).            \tag{13}
$$
Repeat §5 with the four positions restricted to their respective unions of whole rows, and write $N_*=n\max_i f_i(h_i)$ in place of $n$ in the probability normalizations and walk counts. Empty cases are immediate. Pad the graphs by isolated vertices to this size. The cycle estimate is $O(\Omega^4 N_*^4)$ since every input row is still a full row of the original problem. When counting the outputs for $u$, each of the nine output rows is now taken from the third union, and for $v$ from the fourth. Thus (10) holds with $N_*^9$, even though the chosen endpoints range over two different sets. The same walk lower bound uses $N_*^8$ in (9). The digit step uses at most $N_*/n^\alpha$ rows on the second side, so the row found there still has size $\gg\eta^6 n^\alpha$ for $\eta$ normalized by $\Omega N_*^2$. At that step and throughout the prime cutoffs, heights and interval estimates, keep $n$ as the original size parameter. This proves (13) with the same exponent.

Order the four masses as $a\le b\le c\le d$. Interpolate (13) with weight $1/4$ and the smallest pair bound with weight $3/4$. Since $(ab)^{3/4}d^{1/2}\le(abcd)^{1/2}$ we obtain the class bound
$$
       O\left(Z_0^{-s/4}(1+\log(2Z_0))^{C_2}
                 \prod_{i=1}^4 f_i(h_i)^{1/2}\right)                  \tag{14}
$$
in units of $\Omega n^2$. Having exactly the square roots is useful. Using (8) alone in this interpolation would lose powers of the masses.

**Summing the copied records.** For fixed global data take an independent summation variable on each of the six unordered pairs of positions, listing the signed powers assigned to it for each rotation. At a position its incident lists specify its record. Allow all combinations, assigning mass zero if the record is invalid, in particular if one prime is repeated for a single rotation or its indicated divisor exceeds $2Z_0$. The sum of $\prod_i f_i(h_i)^{1/2}$ is at most
$$
                         \prod_i\left(\sum_{h_i} f_i(h_i)\right)^{1/2}.
$$
Indeed in each variable exactly two factors depend on it. Apply Cauchy–Schwarz to them in that variable and iterate on the resulting square roots of sums. This permits dropping all compatibility requirements except for matching copies.

For a fixed row and one rotation an entry is a signed prime power with at most three choices of the other position. The sum over possible records on that row, weighted by the inverse $\sigma$ power of the product for both rotations, is at most
$$
              \prod_{p\in S_j}(1+6/(p^\sigma-1))^2
                           \ll_{\sigma,B}1
$$
by (3). Both products are at most $2Z_0$, so averaging over rows with their point weights gives $\sum_{h_i} f_i(h_i)\ll_{\sigma,B} Z_0^{2\sigma}$. The copied records thus cost $O_{\sigma,B}(Z_0^{4\sigma})$ in total. The same estimate without the position choices bounds the number of global signed powers in $G$ by $O_{\sigma,B}(Z_0^{2\sigma})$ for the two rotations together.

For each of the two error parts the signed choices for an integer $q_0$ number at most $2^{\omega(q_0)}\le q_0$, where $\omega$ counts distinct prime factors. Thus they cost at most $O(Y^{8C_0})$ together by (7). For any nonreal rotation $q(u)u$ is an algebraic integer of modulus $q(u)$, hence $q(u)\ge\sqrt\Delta/2$ by the integral basis. On our occupied range $Y^{8C_0}\ll_H Z_0^{16\kappa C_0}$. Take $\sigma>0$ and $\kappa>0$ so small that $6\sigma+16\kappa C_0<s/4$ in addition to the sieve cutoffs. By (14) the sum over dyadic $Z_0$ converges. We have proved
$$
                        \sum_{u\ne v}e(u,v)\ll\Omega n^2
$$
over distinct nonreal rotations.

For each retained base arm let $b$ count nonreal ratios to its group. The group's size is at most $2+b\le 3+b(b-1)$. Summing proves an $O(\Omega n^2)$ bound on the sum of squares of the group sizes since the total arm count is $O(\Omega n^2)$. The lower arm count and Cauchy–Schwarz give $\gg\Omega n^2$ occupied groups. There are boundedly many groups per pin and positive radius, proving (2).

## 7. Consequences, limitations and checks

Theorems A and B persist on subsets of fixed positive relative size, by discarding rows where the retained fraction is too small. To be precise about the exponent, choose it at the outset also small enough for $\alpha/2$ and enlarged polynomial bounds, for example $2C+2$. Restriction within rows leaves the original sets of prime supports available. Hence all but any fixed positive fraction of the pins have $\gg n/\sqrt L$ radii, with constants depending also on that fraction, by applying (2) to a proposed exceptional set. The interval enlargement factor $C$ in $C m_j$ may separately increase with the retained fraction. This changes sieve constants and $H$. It does not affect the correspondence degree or coefficient powers, the walk exponents or the polynomial height powers, so $\sigma$ can be kept fixed. A hinge has $\gg n^2/L$ ordered records at each such pin by using different radii. The [graph assembly argument](extensions.md) gives the lower bound $n^{v-1}/L^{b/2}$ up to a fixed factor for any fixed connected simple graph with $v$ vertices and $b$ bridges. Trees need only the pin estimate. Cyclic graphs additionally rely on the proposed rooted bridgeless theorem cited in that argument.

No universal sharp pinned bound is claimed. In particular the argument does not treat arbitrary joint denominator support on both coordinates. In (7) a change may be caused by just one horizontal denominator if the vertical displacements already have poles. Charging the change to only one position in (14) fails to give the square-sum estimate. A natural next target is Theorem A with (1) imposed separately per row and no condition on the union or on the real heights.

[Executable checks](check_row_denominators.py) · [Saved output](row-denominators-results.txt). These finite tests exercise digit selection on fractional inputs, changes of orders, the rank checks with mixed projections, and summation over copied records. They do not verify any asymptotic claim. The one-sided sieve and uniform prime sum use the inputs attributed to [Price §§23, 26–27](https://hexagonmath.org/2612.03581v1) in the linked notes. No claim of priority or external verification is made.
