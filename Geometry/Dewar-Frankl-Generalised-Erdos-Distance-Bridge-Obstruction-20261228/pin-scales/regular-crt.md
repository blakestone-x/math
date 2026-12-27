# Congruence restrictions coupling several primes

27 December 2026 · Proposed extension for independent review

This note extends [the local congruence proof](crt-pins.md), denoted CP. Prime conditions may now be **dependent inside blocks**. In particular one may pair the distinct primes arbitrarily and use a different regular bipartite graph of allowed residues at each pair. The degrees may be one, so the density relative to the product of all the individual projections can tend to zero.

## 1. Statement

Use the notation of CP §1, including $Q\le m^{1-\epsilon}$. Partition the prime divisors of $Q$ into blocks $B$. Put $P_B=\min B$ and fix $a=1/48$ and $C\ge1$. Require
$$
             |B\cap [2,R]|\le C R^a\qquad(R\ge 2).
$$
In each block allow an arbitrary nonempty set
$$
         S_B\subseteq\prod_{p\in B}\mathbb Z[i]/p^{k_p}\mathbb Z[i],
                   \qquad p^{k_p}\Vert Q .
$$
For every subset $G\subseteq B$, write $T$ for the projection of $S_B$ onto the coordinates in $G$ and $S_v$ for the fiber above $v\in T$. Assume
$$
                       \max_{v\in T}|S_v|\le C P_B^a |S_B|/|T| .     \tag{1}
$$
There is no restriction on singleton blocks. For blocks of two primes, it suffices on either side of the bipartite graph to bound the maximum degree by $C P_B^a$ times the average on nonisolated vertices.

In the Gaussian square $[0,m)^2$, use the product of these block conditions. On every subset of size $n\ge2$ of relative density at least $\delta>0$ therein,
$$
             \sum_x D_x\gg_{C,\epsilon,\delta} n^2/\sqrt{\log(2n)}.  \tag{2}
$$
We prove this by modifying CP. All constants below may depend on the fixed data. The main issue is the factor $1/q$ for a rotation of denominator norm $q$. Applying a change of variables throughout a block would fail if $1-u$ were singular at one of the other primes. Instead we fix all coordinates at unchanged primes and use (1).

## 2. Masks

Use $M=\lceil m/Q\rceil$, $X=M^\theta$ and $H_0$ as in CP, chosen below. Call a block with $P_B\le H_0$ exceptional and do no tests in it. On any other block let $d_B$ be the relative size of the symmetric difference of $S_B$ from the closest additive coset $H$ in the product, normalized by $|S_B|$. Every such coset is a product $\prod H_p$ by coprimality. Call the block near if $d_B\le P_B^{-1/3}$ and far otherwise. Do no tests in far blocks.

Outside $Q$ use the CP tests at split primes $H_0<p\le X$. In near blocks at each split $p\le X$ take $t$ as in CP §3 from $H_p$. When both endpoints belong to $H$ in the **entire block**, require first order exactly $t$. With either outside $H$ impose no condition. Define $\Omega_0,\Omega_1,\Omega$ as in CP §3, counting as near primes only the split primes tested in near blocks. Again $\Omega\gg1/\sqrt{\log m}$.

For a near block write $r_B$ for the sum of $1/p$ over the tested primes in it. By dyadic summation $r_B\ll_C P_B^{a-1}$, and $\sum_B (r_B^2+d_B r_B)=o_{H_0\to\infty}(1)$ over near blocks, since their minima are distinct. At tests with $t<k_p$, under independent uniform endpoints in $H$ the failures are independent with probabilities $1/p$. Under endpoints in $S_B$, the kernel of their union has row sums $O(r_B)$ and mean
$$
                  b_B=\sum_{t<k_p} 1/p+O(d_B r_B+r_B^2)
$$
with the sum over these tests. Indeed start with $H$, delete endpoints in $H\setminus S_B$ using the row sum bound on $H$, and use $|H|/|S_B|=1+O(d_B)$. The kernel vanishes outside $H\times H$. The tensor proof of CP §3 applies verbatim with blocks in place of primes and $O(r_B)$ in place of $O(1/p)$. Thus a proportion $\gg_\delta\Omega_1$ of all pairs of allowed classes are dense in both endpoints and pass the tests with $t<k_p$. The remaining lower sieve with dummy exclusions as necessary gives $\gg_\delta\Omega n^2$ passing arms, as in CP. The high-prime grouping above $X$ is unchanged.

## 3. The cost of a rotation in one block

Use a nonidentity rotation $u$ as in CP §4, mapping $y-x$ to $z-x$. Within one block let $D$ be the nonempty set of primes with changed orders and $G=B\setminus D$. Write $q_B=\prod_{p\in D}p^{r_p}$ for the block part of the denominator norm. Let $S=S_B$, $P=P_B$ and $T,S_v$ be as in (1). At the unchanged primes $u$ is a unit in the local ring, including at nonsplit primes.

Condition on $x_G=v,y_G=w$ and hence $z_G=b=(1-u)v+uw$. At all changed primes apply the Jacobian identity CP (2), now allowing different restrictions on the three points. Under independent uniform endpoints in the lifted mask the probability that $z$ is integral and in the mask is
$$
 \frac{1}{q_B|S|^2}
    \sum_{v,w\in T}\#\{y_D\in S_w,\ z_D\in S_b:
                     A y_D+(1-A)z_D\in S_v\},\qquad A=-u/(1-u).   \tag{3}
$$
Use empty fibers outside $T$. Here $A$ acts only on $D$, where its coefficients and those of $1-A$ are integral. To see the normalization, the original conditional probabilities have weights $|S_v||S_w|/|S|^2$. The transformation from $(x_D,y_D)$ to $(y_D,z_D)$ replaces the raw Haar volume by $q_B^{-1}$ times the latter volume. Reducing all three conditions modulo the indicated prime powers gives precisely the count above. Both original and transformed volumes use the full residue space with uniform probability.

Dropping the last condition in (3), the sum is at most $|T|\,|S|\max |S_b|\le C P^a |S|^2$. For a near block we claim the stronger bound
$$
                     O_C(P^a d_B/q_B)                              \tag{4}
$$
on the probability with both arms passing. Indeed at least one of $x,y,z$ is outside $H$, since otherwise the first order at any changed prime would be fixed on both arms.

Write $d=d_B$, $H=H_G\times H_D$, and $e_v=|\{x_D\in S_v:(v,x_D)\notin H\}|$, extended by zero. Then $\sum e_v\le d|S|$. For $y$ outside use $\sum_{v,w}e_w|S_b|\le C P^a d|S|^2$. For $z$ outside use $\sum_{v,w}|S_w| e_b$ and the same bound since $w\mapsto b$ is injective for fixed $v$. If both are inside, extend their $D$-components to $H_D$. With uniform independent inputs there, the new $x_D$ is uniform on a coset containing $H_D$ as in CP §2. Thus for $x$ outside the count per pair $v,w$ is at most $|H_D|e_v$. Since
$$
          (1-d)|S|\le |H_G|\max |S_v|,
          \qquad |H_G||H_D|\le(1+d)|S|,
$$
we have $|T||H_D|\ll_C P^a |S|$. Summing proves (4).

For a far block with no changed prime, if $1-u$ is also a unit everywhere on it, CP §2's additive energy argument on this whole finite abelian group gives success at most $\exp(-c P_B^{-1/3})$. For an unchanged near block keep just the tests on $x,y$. As in CP §4, first condition on residues modulo $Qq$, then apply the ordinary upper sieve on the remaining coordinates, including the $t=k_p$ tests when applicable. Its factor from this block averaged over the class pair, including the earlier tests at $t<k_p$, is
$$
              \prod_{p\ \mathrm{tested\ in}\ B}(1-1/p)
                           +O(d_B r_B+r_B^2).
$$
Indeed the later factors apply on $H\times H$, which has probability $1-O(d_B)$ under the allowed classes, and the earlier failures there have mean $b_B$. These errors are summable. Dropping all tests in a changed near block costs at most a bounded extra factor there, since $r_B=o_{H_0\to\infty}(1)$. The test factors for primes outside $Q$ are the same as in CP.

## 4. Summing the estimates

For $q\le M^{1/2}$ repeat CP §4 with the bounds of §3. Including the multiplicity of rotations of denominator norm $q$, the resulting upper bound divided by $\Omega n^2$ is
$$
          O(W(q))\max_{u}\exp\left(-c\sum_{B\in\mathcal A(u)} P_B^{-1/3}\right),
          \qquad
          W(q)=\frac{2^{\omega(q)}}q\prod_{B\text{ meeting }q} b(B),
$$
where $\mathcal A(u)$ consists of the far blocks on which both $u$ and $1-u$ are units. Here $\omega(q)$ counts distinct prime factors, and $b(B)=C' P_B^a$ for exceptional or far blocks and $C'P_B^{a-1/3}$ for near blocks, with $C'$ fixed sufficiently large. The product is taken only once per block containing some prime divisor of $q$. Only split primes in the blocks up to $X$, and bounded split primes elsewhere, need to be considered. If no rotation occurs take the bound as zero.

Call a dyadic interval $[R,2R)$ dense if it contains at least $R^{1/2}$ eligible primes from far blocks. Each far prime in all other intervals is called sparse. The weighted sum of $W(q)q^a$ over $q$ involving no dense far prime is bounded uniformly. Indeed for a block with allowed primes $p$ the factor is
$$
               1+b(B)\left(\prod_{p}\left(1+\frac{2}{p^{1-a}-1}\right)-1\right).
$$
The expression in parentheses is $O_C(\sum_p p^{a-1})=O_C(P_B^{2a-1})$ by the block size condition. Summing after multiplying by $b(B)$ converges for near blocks since $3a<1/3$. There are finitely many exceptional blocks with bounded minima. For sparse far primes sum $O_C(p^{2a-1})$ per prime by using $P_B\le p$, giving a convergent dyadic sum. Bounded primes outside the blocks cost a constant.

For all other $q$ let $[R,2R)$ be the highest dense interval contributing a far prime to $q$. Allow also every far prime up to $2R$. The same argument bounds the enlarged sum of $W(q)q^a$ by $O(\exp(C''R^{2a}))$, using $\sum_{p\le2R}p^{2a-1}\ll R^{2a}$. Consequently $\log q>R^{1/5}$ contributes a summable $O(\exp(C''R^{2a}-a R^{1/5}))$.

For $\log q\le R^{1/5}$, the dense interval supplies $\gg_C R^{1/2-a}$ distinct far blocks. Only $O(1+R^{1/5})$ of these can fail to be in $\mathcal A(u)$, even if the failure takes place at a prime far outside this interval. Indeed for $u=\alpha/\beta$ in lowest Gaussian terms, any such block contains a prime dividing the positive integer $q N(\beta-\alpha)\le4q^2$. Also each supplied block has $P_B\le2R$. For large $R$ the exponential saving is therefore $\exp(-c' R^{1/6-a})$. Since $1/6-a>2a$, this gives a summable upper bound on these intervals as well.

The large-denominator argument of CP §6 uses only that all possible denominators are supported on the primes of $Q$ and bounded primes, together with the lower bound on the size of the set. It applies unchanged. Hence Cauchy–Schwarz gives $\gg\Omega n^2$ occupied pin-radius groups and proves (2).

The dependence across blocks is limited to taking a subset of fixed positive relative density. This proof gives no unrestricted result for arbitrary subsets of the residue space. Conditions (1) and the size bound concern the initial block restrictions, with no analogous conditions needed on the chosen dense subset.

[Finite checks](check_regular_crt.py) · [Output](regular-crt-results.txt)
