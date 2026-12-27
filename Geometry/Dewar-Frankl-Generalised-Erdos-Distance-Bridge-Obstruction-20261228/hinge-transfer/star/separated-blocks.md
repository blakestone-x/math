# Separated blocks by the one-band sieve alone

**Direct proof candidate for independent review · 27 December 2026.** This proves the separated-block conclusion of [the rational residue note §7](rational-residues.md) (RR) without invoking any box descent. It uses [the congruence argument](../../pin-scales/crt-pins.md) (CP), [the regular block argument](../../pin-scales/regular-crt.md) (RB), and only the elementary lattice count in RR §7. In particular the Price and Zou inputs of the earlier sections of RR are unnecessary here.

## 1. Statement

Use an integer square of side $m$, $Q\le m^{1-\epsilon}$ for fixed $0<\epsilon<1$, and a partition of the prime divisors of $Q$ into blocks. For each block choose **any nonempty set** of Gaussian residues modulo the product of its full prime powers in $Q$. Take the product of these conditions across the blocks. Let $P$ be any subset of at least a fixed $\delta>0$ fraction of the allowed sites, $n=|P|\ge2$.

Singletons may have any exponents. In a nonsingleton block take odd primes of exponent one in $Q$, listed in increasing order and satisfying
$$
                       p_j\ge(p_1\cdots p_{j-1})^\lambda
                  \quad(j\ge2),\qquad \lambda>7/2
$$
for fixed $\lambda$. Then we propose
$$
                \boxed{\displaystyle\sum_{x\in P}D_x(P)
                       \gg_{\epsilon,\delta,\lambda} n^2/\sqrt{\log(2n)}.}
$$
The key point is to charge an unbalanced fiber only when a rotation changes an order and is congruent to the identity at different primes of the same block.

## 2. The cost for one rotation

Write $a_0=1/48$, $P_B=\min B$. Each block meets $[2,R]$ in $O(R^{a_0})$ primes by the growth condition (already successive squaring suffices). Use the tests and the grouping of RB §2 with $M=\lceil m/Q\rceil$, $X=M^\theta$. For clarity a block with $P_B\le H_0$ is exceptional. For every other block write $d_B$ for its normalized symmetric difference from a closest additive coset. It is near for $d_B\le P_B^{-1/3}$ and far otherwise. The lower bound $\gg_\delta\Omega n^2$ for the passing arms uses just the block sizes, the product masks and these distances to cosets. Here $\Omega$ is the product of $1-1/p$ at the tested primes and is $\gg_\epsilon 1/\sqrt{\log(2n)}$. No fiber hypothesis enters this step. At fixed pin and radius record both orders at split primes above $X$, giving $O_\epsilon(1)$ groups.

Write $u=(a+bi)/(a-bi)=\alpha/\beta$ for a nonidentity rotation between two arms of a group, with $b>0$, $(a,b)=1$, and $\alpha,\beta$ reduced Gaussian numerator and denominator. Put $q=N(\beta)$. As in RR §7, in each nonsingleton block $B$ let $A_B$ be the product of its primes dividing $q$ and $B_B'$ the product of its primes dividing $b$. Put
$$
            K_B=\min(A_B,B_B')^2
$$
on these blocks and $K_B=1$ for singletons. The two products have disjoint prime support since $(q,b)=1$. Write $K_*=\prod_B K_B$. RR §7, equations (11)–(14), proves for some $\xi>0$ depending only on $\lambda$
$$
          \sum_{u\ne1,\ q\le Z}\frac{K_*^{1+\xi}}q
                           \ll_\lambda \log(2Z).                              \tag{1}
$$
Indeed the lattice proof there sums the full product on the right of (11), regardless of the choice of the residue sets. It uses no sieve or pin bound.

Let $q\le M^{1/2}$. We claim that on a block meeting $q$ the probability cost of a successful rotation, with the two arms passing, is at most
$$
        \frac{C K_B}{q_B}
           \begin{cases}P_B^{-1/3}& B\text{ near},\\
                          1&\text{otherwise},\end{cases}                     \tag{2}
$$
where $q_B$ is the part of $q$ on $B$. This uses the lifted probability model of RB §3. In that proof the forgotten set of coordinates $D$ can include **additional** primes at which both $u$ and $1-u$ are units. Indeed there the change from $(x,y)$ to $(y,z)$ with $z=x+u(y-x)$ has unit determinant, and $x=(z-uy)/(1-u)$ is recovered from $y,z$ at the prescribed precision. This is also the local congruence count of RR §2. At odd primes in $B$ away from $bq$, both are units since $\beta-\alpha$ is $-2bi$ up to division by a divisor of $1+i$ and multiplication by a Gaussian unit.

In the chosen block with allowed set $S_B$ forget either just the primes dividing $q$ or every prime except those dividing $b$. For a singleton meeting $q$ forget it entirely. Denote the projected image by $T$ with fibers $S_v$. In the first choice the maximum fiber size is at most $A_B^2$, the average at least one. In the second choice $|T|\le (B_B')^2$. Thus one can choose
$$
                      |T|\max_v |S_v|\le K_B |S_B| .
$$
For singletons this holds by the one-label projection. Substitute this bound for the maximum-fiber hypothesis in RB §3, retaining its proof of the near-block saving. Specifically in the count (3) there, if $y$ or $z$ is outside the minimizing coset, the numerator is at most $2d_B|S_B||T|\max_v |S_v|$ by the permutation argument. Otherwise $x$ must be outside it since a changed prime gives different orders. For fixed projected inputs the forgotten components of $y,z$ may be extended to the corresponding coset $H_D$, since the minimizing coset splits across primes. On independent uniform inputs there the recovered $x_D$ is uniform on a coset containing $H_D$, because the two coefficients are integral and sum to one. This gives numerator at most $|T||H_D| d_B |S_B|$ with $|H_D|\le (1+d_B)\max_v|S_v|/(1-d_B)$ as in RB. The near tests are only used for this implication, so there is no requirement that their free digits be decided by the projected coordinates. This proves (2).

For unchanged blocks retain all the estimates of RB §3, including the saving at a far block where $u,1-u$ are units throughout, and the summable errors at near blocks. The $Qq$ lift count and the upper sieve for free digits there are unchanged. Dropping the tests in a changed near block costs only a bounded factor in (2). Therefore the total comparisons at this rotation divided by $\Omega n^2$ are bounded by a constant times
$$
       \frac{K_*}{q} W(u),\qquad
       W(u)=\prod_{B\text{ meeting }q} c_B\,
                   \exp\left(-c\sum_{B\in\mathcal A(u)}P_B^{-1/3}\right),
                                                                            \tag{3}
$$
where $c_B=C P_B^{-1/3}$ on near blocks and $C$ elsewhere, $C$ sufficiently large. The exponent sums over far blocks on which $u,1-u$ are units throughout. Only denominators supported on split primes in $Q$ and bounded split primes outside $Q$ need be summed.

## 3. Summability with a margin

Let $v=(1+\xi)/\xi$ and $\eta=a_0/2$. We show
$$
             \sum_{u\ {\rm supported}} q^{-1+\eta} W(u)^v\ll_\lambda 1.       \tag{4}
$$
Constants here can also depend on the fixed sieve parameters. The proof is the summation of RB §4 keeping half the power saving. We give it to specify the margin. Absorb the fixed powers of $C$ into $C_v$, bound the near factor by $C_vP_B^{-1/3}$, and retain the exponential at far blocks. Use $4\cdot2^{\omega(q)}$ as an upper bound on the choices of rotation.

Call a dyadic interval $[R,2R)$ dense if it contains at least $R^{1/2}$ eligible far primes. The others supply sparse far primes. Without the exponential, but replacing $\eta$ by $a_0$, the weight sum using just sparse far primes and all near and exceptional primes is bounded. Indeed the nonconstant part of the Euler factor of a block before multiplication by its $C_v$ or $C_v P_B^{-1/3}$ is
$$
                 \prod_{p\ {\rm allowed\ in}\ B}
                    (1+2/(p^{1-a_0}-1))-1
           \ll \sum_{p\ {\rm allowed\ in}\ B} p^{a_0-1}
           \ll P_B^{2a_0-1}
$$
by the block sizes. This is summable after the near saving, and there are boundedly many exceptional blocks. The sparse far sum is bounded by dyadic summation. Bounded primes outside $Q$ cost a constant.

For the remaining denominators choose the highest dense interval $[R,2R)$ contributing a far prime. Allow all far primes up to $2R$ in addition. The enlarged weight sum with exponent $a_0$ is at most $\exp(O_v(R^{2a_0}))$ by the same Euler bound. Thus $\log q>R^{1/5}$ contributes $\ll\exp(O_v(R^{2a_0})-\eta R^{1/5})$ at exponent $\eta$. Otherwise the interval supplies $\gg R^{1/2-a_0}$ distinct far blocks, of which only $O(1+R^{1/5})$ can meet $q N(\beta-\alpha)\le4q^2$. All others lie in $\mathcal A(u)$ since every singular prime divides that integer. As $P_B\le 2R$ on these blocks, the exponential in (3) contributes a saving $\exp(-c' R^{1/6-a_0})$ for large $R$. This too is summable after the enlarged Euler bound, proving (4).

Finally apply Hölder to (3). The sum is at most a constant times
$$
  \left(\sum_{u\ne1}q^{-1-\xi\eta}K_*^{1+\xi}\right)^{1/(1+\xi)}
  \left(\sum_{u\ {\rm supported}}q^{-1+\eta}W(u)^v\right)^{1/v}.
$$
The first factor is finite by (1) summed dyadically, the second by (4). This gives $O(\Omega n^2)$ comparisons at moderate denominators. For $q>M^{1/2}$ use CP §6 directly, which needs only the stated denominator support and the polynomial lower bound on $M$. It loses $o(\Omega n^2)$ base arms from groups of size at least four. The smaller groups contribute at most three times their own number of arms to the second moment. Therefore Cauchy–Schwarz as in CP gives $\gg\Omega n^2$ occupied groups and the claimed pin sum. The conclusion persists inside every fixed positive fraction of $P$.
