# A sieve for intermediate primes in sparse rectangles

27 December 2026 · Proposed proof for independent review

We use [Sparse rectangles](../pin-fibers/sparse-pins.md) (SP), [Two rotations](../pin-fibers/sparse-structure.md) (SA), [the denominator iteration](../pin-fibers/sparse-iteration.md) (SI) and the [elementary sieve polynomials](../pinned-604-additive-sets/sieve.md). The proof needs no ordinary-distance or hinge lower bound.

## 1. Results and the obstruction at small primes

Use the notation of SP. In a planar arithmetic rectangle $R$ of side cardinalities $m_1,m_2$ and size $N=m_1m_2$ let $P$ consist of $n$ points, $K=N/n$, $T=\log K$, $L=\log(2n)$, and $\mathcal D=\sum_{x\in P}D_x(P)$ the number of ordered pin and positive radius pairs. Throughout, $n,T$ are sufficiently large and $T\le c\sqrt{\log N}$ for an absolute sufficiently small $c>0$. The range $K=O(1)$ is already covered by the [dense argument](../pinned-604-additive-sets/rank-two.md).

The case requiring attention in SP §1 has
$$
 m_1,m_2>N^{1/3},\quad R\text{ generated up to similarity by }1,z,
 \qquad z\text{ imaginary quadratic},\qquad \Delta=|\operatorname{disc}\mathbb Q(z)|\ll N^8 .
$$
For the other cases use the linear pinned estimates in that section. Write $F=[\mathcal O+\mathcal O z:\mathbb Z+\mathbb Z z]$ and $A=\max(m_1,m_2|z|)^2/(N|\operatorname{Im}z|)$ as in SA, $\mathcal O$ the full ring of integers. Define
$$
 {\cal R}=\max\!\left(\log(n^3/E(P)),\ \log\Delta,\ \log(FA/K)\right),
 \quad E(P)=\#\{x+y=x'+y':x,y,x',y'\in P\}.
$$

**Theorem.** There are absolute $c_1,C>0$ such that
$$
 {\cal R}\ge C T^{1-c_1}\quad\Longrightarrow\quad
       \mathcal D\gg n^2\sqrt{\frac{\min(T,{\cal R})}{L}}.              \tag{1}
$$
In particular $E(P)\le n^3/K^\epsilon$ for any fixed $\epsilon>0$ gives the full gain $\gg_\epsilon n^2\sqrt{T/L}$. This fixed-power case also follows by taking a constant multiple of $T$ as the grouping cutoff with suitable slack in SP. Here we obtain a uniform dependence on $\mathcal R$ down to much smaller values.

There is a second, data-dependent version. Fix a sufficiently large absolute exponent $a$. For a displacement $d=y-x$ let $V_{\rm low}(d)$ record the two ideal orders of
$$
                    J(d)=(d)(\mathcal O+\mathcal O z)^{-1}
$$
at every split rational prime $p\le T^a$, truncated separately at $H_p=\lceil100T/\log p\rceil$. At $d=0$ use the caps. These records are computed in the normalization of SP §1. Fix a small absolute $\eta>0$. Let $W$ be the log of the minimum number of **joint** records covering all but $\eta n^2$ ordered pairs of $P$. Then (1) holds with its hypothesis replaced by
$$
                      {\cal R}\ge C(W+\log T).                      \tag{2}
$$
The joint Shannon entropy in natural logs, divided by $\eta$, is an upper bound for $W$ by Markov applied to the negative log of the record probability. Marginal entropies need not be summed. Only primes of size at most a fixed power of $T$ appear in (2).

Here is a useful stronger form of the contrapositive. In (3) take either
$$
                       w=T^{1-c_1}\qquad\text{or}\qquad w=W+\log T.
$$
For some absolute $c_2,c_3,C_2>0$, whenever $w\le b\le c_2 T$,
$$
       \mathcal D\le c_3 n^2\sqrt{b/L}
       \quad\Longrightarrow\quad {\cal R}\le C_2 b.                 \tag{3}
$$
Under this premise one obtains two distinct nonreal rotations $u,v$ such that at least $n^2\exp(-C_2 b)$ pairs $x,y\in P$ satisfy both $x+u(y-x)\in P$ and $x+v(y-x)\in P$. The same assertion holds with $x\in X,y\in Y$ for every $X,Y\subset P$ each of size at least $n/10$, with the rotations allowed to vary. The disk and coset assertions of SA §1 hold with $\epsilon=1/10$ and $M=\exp(C_2 b)$. For any smaller fixed $\epsilon>0$ the analogous statements hold with constants, including $\eta$, adjusted to that $\epsilon$. To deduce (1) and (2) choose $b=\min\{c_2 T,{\cal R}/(2C_2)\}$ and enlarge $C$ accordingly. In the second version if $W+\log T$ exceeds $c_2T$, use (1) when $\mathcal R\ge C(W+\log T)$.

We can afford to list the prime powers below a tunable threshold and charge rare changes of orders at heavily biased primes as in SI. The new step is a sieve at all intervening primes with small residue concentration. It works even with a restriction by an arbitrarily chosen set of the joint low records. It uses cancellation in a high even moment, with the largest prime in each term paying for the number of possible overlaps of supports.

## 2. A uniform estimate for joint low-prime events

Let $Y_0=e^{100T}$, let $\alpha>0$ be fixed small, and choose $a>10/\alpha$. Initially allow
$$
                       C_4\log T\le B\le T ,\qquad Z=e^B ,
$$
where $C_4$ is large depending on $\alpha,a$ and the approximation tolerance. For split $p\le Y_0$ let $D_{p,1}$ on each side be the probability that the corresponding order is positive, under independent uniform sampling of $x,y\in P$. Call $p$ light if both probabilities are below $p^{-\alpha}$. Fix one side of each light prime in $Z<p\le Y_0$ and there forbid positive order. These are the middle tests. For $Y_0<p\le N^\theta$ use the high tests of SP at every split prime, with $\theta>0$ a sufficiently small fixed number. Let $W_m,W_h$ be the two passing indicators, with products $\Omega_m,\Omega_h$ of $1-1/p$ over their respective tests, and let $\Omega=\Omega_m\Omega_h$. We always have $\Omega_m^{-1}\le T^{O(1)}$ by the ordinary reciprocal prime bound.

For any fixed small tolerance $\eta_0>0$ the parameters can be chosen so that the following hold. Normalize all sums by $n^2$, using $\mathbb E$ for uniform pairs in $P^2$. Uniformly for $X,Y\subset P$,
$$
             \mathbb E 1_X(x)1_Y(y)W_mW_h
                      \ge (1-\eta_0)\Omega |X||Y|/n^2-o(\Omega).    \tag{4}
$$
For any $0\le G\le1$ depending only on $V_{\rm low}(d)$, with $d=y-x$,
$$
              \mathbb E W_m W_h G
                      \le (1+\eta_0)\Omega\,\mathbb E G+o(\Omega).  \tag{5}
$$
We also use (5) for $G$ a nonnegative score, a sum of terms $(\log p)1_{\{\text{order}\ge j\}}$ over any selection of **untested** split primes $p\le Y_0$, their two sides and $1\le j\le H_p$, without repetitions. In particular the error is absolute relative to $\Omega$. We give the proof in §§2–4.

### Approximating one event, or many events at once

Take $k$ fixed shifts $x-y_i$ and any $|f|\le1$ depending only on their low records. The variable is the coefficient vector $x$. Write $J_p(x)$ for the maximum of the $2k$ truncated orders over $p$. Extend $f$ by zero on unrealized data. Let $P_{p,j}$ be the operator on functions of these abstract records replacing each entry at $p$ by its minimum with $j$. The identity at this prime is
$$
        P_{p,0}+\sum_{j=1}^{H_p}(P_{p,j}-P_{p,j-1}).
$$
Expand the product of these identities. A term indexed by $m=\prod p^{j_p}$ has absolute value at most
$$
              2^{\omega(m)}\prod_{p\mid m} 1_{J_p(x)\ge j_p},
$$
where $\omega(m)$ counts distinct prime factors. Each difference operator vanishes unless some entry reaches the indicated order. The term is determined modulo $m$ by the surjections of SP §1. Each indicator has independent-residue mean at most $2k/p^{j_p}$ by the union bound, even for coincident shifts.

Truncate at $m\le e^{DkT}$ for a fixed large $D$ to form a polynomial $f_0$. The pointwise error is at most twice
$$
      E_0(x)=\sum_{e^{DkT}<m\le e^{DkT}T^a}
         \prod_{p^j\parallel m}(1+2j)\,1_{J_p(x)\ge j},              \tag{6}
$$
with the same prime and cap restrictions. Indeed if $\prod p^{J_p(x)}>e^{D kT}$ bound the error by $1+|f_0|$. Each active term of $f_0$ can be extended, one prime at a time, to a multiple in (6) whose exponents still do not exceed $J_p(x)$. The sum of weights over its divisors is $\prod(1+2j)$. The extra one is paid by doubling (6). At other inputs the error is zero.

For independent uniform residues the mean of $E_0$ is at most
$$
 e^{-\lambda D kT}\prod_{p\le T^a}
       \left(1+2k\sum_{j\ge1}(1+2j)p^{-(1-\lambda)j}\right)
             \le \exp(-\lambda D kT+O_a(kT^{1/2})),                \tag{7}
$$
where $\lambda=1/(2a)$. Use $\sum_{m\le T^a}m^{-1+\lambda}=O_a(T^{1/2})$. Thus any bound $e^{-C_5 kT}$ with $C_5$ fixed is possible by taking $D$ large. Each of $f_0,E_0$ is a sum of at most $e^{O_D(kT)}$ periodic terms of sup norm and modulus $\le e^{O_D(kT)}$. On the uniform rectangle the average of any one term differs from its independent-residue mean by at most its sup norm times $O(m/\min m_i)$ by counting intervals. We use this for $k\le3T$ and $c$ in $T\le c\sqrt{\log N}$ sufficiently small.

## 3. The middle-prime moment

For a middle prime put $g_p(d)=1_{\phi_p(x)=\phi_p(y)}-1/p$ using the chosen surjection to $\mathbb Z/p$. These variables have mean zero over independent uniform residues. Each residue of $\phi_p(y)$ occurs with probability at most $\sqrt{D_{p,1}}\le p^{-\alpha/2}$ under uniform $y\in P$.

Group middle primes in blocks $j=0,\ldots,J$ with $v_j/2<\log p\le v_j$, $v_j=100T/2^j$, stopping at $B\le v_J<2B$. Use the Bonferroni polynomials of the one-band sieve, with even upper degree $2(M+\min(j,J-j))$ and the next degree $r_j$ for the error in block $j$. The block means have the bounds there since each truncation degree occurs at most twice and the reciprocal sums per block are bounded. Thus the upper polynomial $U_m$ and error $E_m$ are nonnegative with
$$
 0\le U_m-W_m\le E_m,\quad
 \Omega_m\le \mu(U_m)\le(1+\delta)\Omega_m,\quad
 \mu(E_m)\le\delta\Omega_m ,
$$
where $\mu$ denotes independent-residue mean and $M$ is large in terms of a small tolerance $\delta>0$. Every monomial has log modulus at most $\sum r_j v_j\le C_M T$. There are at most $e^{O_M(T)}$ monomials including repetitions, and the sup norms obey the same bound.

Expand either polynomial $U$ in centered functions,
$$
                    U-\mu(U)=\sum_{S\ne\varnothing}c_S\prod_{p\in S}g_p .
$$
Each support has at most $r_j$ primes in block $j$. The coefficients are $\le T^{O_M(1)}$ in modulus by summing possible supersets weighted by reciprocals of their extra primes, using $\prod_{p\le Y_0}(1+1/p)\ll T$ and $O(J+1)$ block products. Each support has size $O_M(\log^2 T)$. Crucially,
$$
                     \max_{p\in S}\log p\ \ge\ c_M B |S|.          \tag{8}
$$
Indeed if the first occupied block is $j$ then $|S|\ll_M (1+J-j)^2$ by counting from the last block, while $\max\log p\ge B2^{J-j-1}$.

For $G$ as in (5), including either kind of auxiliary weight, and $Y\subset P$, let
$$
                  f(x)=\mathbb E_{y\in P}1_Y(y)G(y-x)(U(y-x)-\mu(U)).
$$
We claim
$$
                        \mathbb E_{x\in P}|f(x)|\le T^{-D_1}          \tag{9}
$$
for any prescribed fixed $D_1$ by taking $C_4$ large and $c$ small enough.

Take even $k=2\lceil T\rceil$. Average $f^k$ first on the whole rectangle. Expand over $k$ independent choices $y_i$ and nonempty supports $S_i$. For fixed $y_i$ replace the rectangle average in $x$ by the independent-residue model. The **total absolute error** after summing all choices with the given probability weights and coefficients is $\le e^{-10 kT}$.

* The number of support tuples and absolute coefficient bounds together cost $e^{O_M(kT)}$, since the product of primes in a support is at most $e^{C_M T}$. The centered factors have modulus at most one.
* For a bounded record function use (6)–(7) on the product of all $k$ weights $G$, taking $C_5$ sufficiently large relative to the support cost. The terms in the truncated expansion and envelope, multiplied by the centered factors, have sup norms, counts and moduli $\le e^{O_{D,M}(kT)}$. Rectangle counting therefore gives total error $\le e^{O_{D,M}(kT)} N^{-1/3}$ in addition to the independent envelope errors from (7). This is sufficient when $c$ is small since $kT\le3c^2\log N$.
* For the score expand each factor into $\le e^{O(T)}$ terms of sup norm and moduli $\le e^{O(T)}$ and apply rectangle counting directly.

In the independent-residue model the product of weights over the $k$ copies uses no middle test primes. Its mean for each fixed tuple of shifts is at most $(C kT)^k$. This is immediate for a bounded record function. For a score use Hölder in $x$ over the $k$ shifts. On one ideal side the exponential moment at $1/(400T)$ is $O(1)$ by independence and summing the geometric tails $p^{-j}$ at orders $j$, since $\sum_{p\le Y_0}(\log p)/p=O(T)$. More explicitly the excess at a prime is $O((\log p)/(T p))$ by telescoping, as $p^{1/(400T)}\le e^{1/4}$ and the geometric ratio $p^{-1+1/(400T)}$ stays below $0.8$. Use Cauchy–Schwarz with half the exponent for both sides. The $k$-th moment bound follows.

Consider now the product of centered factors at the middle primes. Its expectation over $x$ vanishes if any prime occurs in only one support. For a tuple without such primes write $m=\sum_i |S_i|$ and select the largest prime $p_i$ in each support. Order the $k$ copies so the sum of $\log p_i$ over indices with $p_i$ already in an earlier support is at least half the total. A random order has this property in expectation. Expand each occurrence as its equality indicator minus $1/p$.

For each prime $p$ we can extract a factor $1/p$ after averaging over $x$. More precisely, if some occurrences use the indicator, its earliest such occurrence costs $1/p$ and all later indicator occurrences require equality of the residue of $y_i$ to that of the first one. Each constant occurrence supplies $1/p$. If the earliest occurrence overall was a constant, use that constant for the extracted factor and keep the extra $1/p$ from the first indicator in reserve for its own position. With no indicators use only constants. Thus each occurrence after the first overall either forces a match to a previous $y$ or pays $1/p$. For each index with $p_i$ repeated from earlier, keep just this one restriction or payment and drop all others. The independent $y_i$ can be exposed in the chosen order. Given the preceding entries, any required match there has probability at most $p_i^{-\alpha/2}$. This reasoning is applied after bounding the separate auxiliary-weight expectation uniformly and dropping the indicators $1_Y$. Summing over the $2^m$ expansions gives a bound for the absolute contribution of the centered terms, averaged over the shifts, of
$$
               2^m\exp(-\alpha c_M B m/4)
                              \prod_{p\in\cup S_i}p^{-1}.            \tag{10}
$$

For fixed $m$ the choices of lengths of the $k$ supports and partitions of the $m$ slots by common prime cost at most $2^{m}m^m$ (order entries within each support increasingly). Assign primes to the parts in (10) with total reciprocal weight at most $(1+\sum_{p\le Y_0}1/p)^m\le (C\log T)^m$. Here $k\le m\le O_M(k\log^2 T)$. The coefficients and auxiliary moments are bounded together by $T^{O_M(k)}$. Consequently for $B\ge C_4\log T$ with $C_4$ sufficiently large the rectangle moment is at most $T^{-(D_1+2)k}$. Restriction to $P$ costs at most $K=e^T$ on this nonnegative moment, proving (9).

## 4. Combining the middle and high tests

Use the upper and error polynomials $U_h,E_h$ from the one-band construction at $Y_0<p\le N^\theta$ with the same tolerance $\delta$ and all the bounds of SP §3. For either polynomial $U'$ the nonconstant coefficients are $O_\delta(\Omega_h/Y_0)$ and the frequency denominators are $\le N^{1/1000}$ after choosing $\theta$ sufficiently small.

For $U$ equal to $U_m$ or $E_m$ we obtain
$$
 \mathbb E 1_X1_Y G U U'
               =\mu(U')\mathbb E 1_X1_Y G U +o(\Omega).           \tag{11}
$$
Here $1_X,1_Y$ refer to the two endpoints and $G$ can also be one. We recall the Gram estimate used to prove it. For any nonnegative trigonometric polynomial $B'$ on difference residues supported at primes $\le Y_0$, with individual denominators $\le N^{1/100}$, multiplication by $U'-\mu(U')$ gives
$$
 \left|\mathbb E 1_X1_Y B'(U'-\mu(U'))\right|
                    \ll_\delta \Omega_h \mu(B') K/Y_0 .
$$
All coefficients of $B'$ are at most $\mu(B')$ and the frequency decomposition is unique by coprimality. Apply the Gram calculation of SP (6) separately to $X,Y$ and use Cauchy–Schwarz. The same error estimate holds for a signed $B'$ with $\mu(|B'|)$ over the full residue group. For $G$ a score or one apply it to $B'=GU$, with $\mu(GU)=\mu(G)\mu(U)=O_\delta(T\Omega_m)$ and denominators $e^{O_M(T)}$. For general low-record $G$, use (6)–(7) with $k=1$, writing $G_0$ for the truncation. Apply the Gram estimate to $G_0 U$ and $2E_0 U$, using independence of the low and middle supports and $\mu(|G_0|)\le1+2\mu(E_0)$. The mean over actual pairs of $E_0 U$ is $\le e^{-10T}$ by (7), rectangle counting with one endpoint fixed, the density cost $K$, and $\|U\|_\infty\le e^{O_M(T)}$, choosing $D$ large enough. Nonnegativity of $U,U'$ therefore controls the replacement error on both sides of (11). All individual low frequency denominators here are $e^{O_{D,M}(T)}\le N^{1/100}$.

Combine (11) with (9), choosing $D_1$ large so $T^{-D_1}=o(\Omega_m)$. This evaluates each term with main term $\mu(U')\mu(U)\mathbb E 1_X1_Y G$ and error $o(\Omega)$. Use $U_m U_h$ as upper polynomial and subtract $E_m U_h+U_m E_h$ for the lower bound. Taking $\delta$ small enough proves (4) and (5).

## 5. Orders and rotation lists

We prove (3). Use a fixed $\eta_0<10^{-6}$ in (4) and (5), and take $\eta<\eta_0$ in the definition of $W$. We allow total additional deletions of at most $10\eta_0\Omega n^2$ arms. If $\log\Delta\ge C_* T$ for a sufficiently large absolute $C_*$, use SP §4 directly to contradict the premise of (3), with $c_3$ small enough. Otherwise use
$$
                     B=\max(C_4 b,\ \xi\log\Delta)
$$
with sufficiently small $\xi>0$ and $c_2>0$ so $C_4 b\le C_4 c_2 T\le T$ and $\xi C_*\le1$. The uniform reciprocal sum in [the rank-two argument](../pinned-604-additive-sets/rank-two.md) gives
$$
                         \Omega\gg_{\xi}\sqrt{B/L}.                \tag{12}
$$
Indeed omitting tests at non-light primes only increases the product. The constants controlling relative deletion costs and list sizes below are independent of decreasing $\xi$.

Discard every arm hitting a cap $H_p$ on either side at any split $p\le Y_0$. The cost even among all high passers is $O(\Omega_h n^2 K/\sqrt{Y_0})$ by SP §3, using its transfer at $Y_0$. This is $o(\Omega n^2)$ and includes the diagonal in the presence of a split prime. Always discard the diagonal as well. By SP (3), the total truncated log score at all **untested** split primes up to $Y_0$ has mean $O(T)$ over $P^2$. The score case of (5) and Markov allow a bound $C_6 T$ per retained arm, at loss $\le\eta_0\Omega n^2$, with $C_6\ge1$ independent of $\alpha$. The order of choices is to fix this constant first using the absolute bounds in SP. Then choose $\alpha>0$ so small that
$$
               2\alpha C_6\le 1/8,\qquad 2\alpha C_1'\le1/2,
$$
where $C_1'$ is the absolute constant in SI §2, then $a,C_4,c$ as required above. A split prime is called heavy if it fails the light criterion of §2.

There are two versions of the remaining argument. In the first let $P_0=\sqrt T$ and $c_1=\alpha/16$, so $B\ge T^{1-\alpha/16}$. In the second let $P_0=T^a$ and discard arms whose joint low record is outside a chosen covering list of size $e^W$. This costs $\le 2\eta_0\Omega n^2$ by (5). In the first version there are already $\exp(O(\sqrt T\log T))$ possible low records at $p\le P_0$ by the caps. In both cases all records at these primes can now be specified at cost $O(B)$ in log count.

We have the uniform light-prime estimate
$$
       \sum_{\substack{P_0<p\le e^B\\p\ {\rm light}}}
          (\log p)\sum_{j\le H_p} D_{p,j}\ll B                    \tag{13}
$$
on either side, where $D_{p,j}$ is the ordinary probability to attain order at least $j$. This is the proof of SI (6) with $V=B$. To check the range, put $t=T/B$. We have
$$
              t(\log p)p^{-\alpha/2}=o(1),\qquad
              tp^{-\alpha}=o(1)
$$
uniformly in (13), by $t\le T^{\alpha/16}$ in the first version and $p>T^a$ in the second. Thus the independent exponential moment argument there has log bound $O(tB)=O(T)$ and each prime contributes at most $200tT p^{-\alpha}=o(T)$ to the scaled observed mean. The shortest sublist and positive moment comparison on the rectangle in SI prove (13) with full caps. By (5) and Markov impose a log score bound $C_7 B$ on these primes on retained arms at cost $\le\eta_0\Omega n^2$. The orders can therefore be listed using two integers $\le e^{C_7 B}$ per arm, one product of prime powers per side.

For heavy primes $P_0<p\le Y_0$ we have
$$
         \sum_{\rm heavy}p^{-2\alpha}\ll P_0^{-\alpha} T=o(B)
$$
by SP (3), since $\sum_{\rm heavy}p^{-\alpha}\log p\ll T$. These primes will be charged only for **changes** of orders.

Within each pin and squared radius group the surviving arms by their orders above $N^\theta$ at bounded cost as in SP, using the polynomial ideal norm bound. At tested primes the two orders are fixed by their sum and the prescribed zero. Denote by $\mathcal U(h)$ the set of ratios $u=d'/d$ of displacements from the same group across all groups for which the log norm of the denominator ideal of $u$ is at most $h$. As in SI (8),
$$
                    |\mathcal U(h)|\le \exp(C_8 B+2\alpha h).       \tag{14}
$$
Indeed the records at the low primes and the listed light primes of two arms cost $O(B)$ in log count. At a remaining heavy prime one signed change $j$ specifies both changes, at log denominator cost $|j|\log p$. The corresponding list size is bounded by
$$
             e^{2\alpha h}\prod_{\rm heavy}
                       (1+2\sum_{j\ge1}p^{-2\alpha j})
                           \le e^{2\alpha h+o(B)} .
$$
Fixed prime ideals have no changes, and there are at most six unit choices. Initially all ratios in the groups have log denominator $\le C_6 T$ by the untested score bound.

## 6. Closing the argument

Discard groups of size below five. These lose at most $4C_\theta\mathcal D$ arms since there are at most $C_\theta$ groups per pin and radius. This is at most $\eta_0\Omega n^2$ under the premise of (3) for $c_3$ sufficiently small by (12). Freeze the other groups. For $X,Y\subset P$ consider their remaining base arms in $X\times Y$. All targets in the frozen group remain available when testing a base arm.

Set $h_0=C_6 T$ and
$$
              s_j=C_8 B+2\alpha h_j,\qquad h_{j+1}=C_1' s_j.
$$
Since $2\alpha C_1'\le1/2$, this gives $h_j\le 2^{-j}h_0+2C_1' C_8 B$. Increase $C_8$ to at least 2 and choose $c_2,\xi$ small enough that $2\log T\le s_j\le T/2$ throughout. The constants $C_6,C_7,C_8$ already chosen are independent of $c_2,\xi$. After $O(\log T)$ stages we have $s_j=O(B)$.

At stage $j$ remove any base arm with two distinct nonreal rotations $u,v\in\mathcal U(h_j)$ returning its target into $P$ but with fewer than $n^2 e^{-4s_j}$ such pairs in $X\times Y$. Use SA (7) and (14), **dropping the middle tests**, to bound the number removed by
$$
   O\!\left(\Omega_h n^2 e^{2s_j}
                     (e^{-4s_j}+K^2Y_0^{-1/16})\right).
$$
Since $\Omega_m^{-1}\ll T$ by the ordinary Mertens product, these costs over $O(\log T)$ stages are $o(\Omega n^2)$. Each remaining arm has at least two nonreal rotations to other members of its frozen group (at most two real choices). Inductively these rotations belong to $\mathcal U(h_j)$. Pair each with one of the others. By SI (4) the log denominator of each is $\le C_1' s_j=h_{j+1}$, proving the next stage. Include a final step with $s_j=O(B)$. By (4), for every $X,Y$ the remaining count is at least
$$
                   \Omega\big((1-\eta_0)|X||Y|-10\eta_0 n^2\big).
                                                                    \tag{15}
$$
In particular it is positive for $|X|,|Y|\ge n/10$. All the nonreal rotations to the frozen group of such an arm work in pairs on at least $n^2 e^{-O(B)}$ input pairs. The graph and denominator arguments of SA §§4–5 give $\log\Delta\le C_9 B$ and clearing integers of size at most $e^{O(B)}$ for these rotations, with $C_9$ independent of $\xi$. Also $\log(n^3/E(P))\le O(B)$ by the last Cauchy–Schwarz estimate of SP §7 applied to one such rotation on $P^2$.

For the coset and disk conclusions there is a detail about density. In SA §6 the upper estimate on coset pairs is needed **at the new density $\Omega$**. For clarity we give a version that avoids summing the error of (9) over cosets. Let $D_0=e^{C_{10}B}$ bound all the clearing integers and $\mathfrak a=\mathcal O+\mathcal O z$, $\Lambda=\mathbb Z+\mathbb Z z$. By SA §6 any remaining base arm has length at most $6D_0 h$ for $h=N|\operatorname{Im}z|/\max(m_1,m_2|z|)$, and its difference modulo $F\mathfrak a$ in $\Lambda/F\mathfrak a$ belongs to the set $S$ of at most $O(D_0^3)$ elements annihilated by some positive integer $\le 2D_0$. Indeed the normalized displacement $d$ and $ud$ both lie in $\Lambda$ and have perpendicular components bounded by $h$, so solve for the long component using $|\operatorname{Im}u|\ge\sqrt\Delta/(2D_0)$. Writing the integral multiple of $u$ in a basis $1,\tau$ of $\mathcal O$ gives a nonzero coefficient $\ell$ of $\tau$ with $|\ell|\le 2D_0$ and $\ell d,\tau\ell d\in\Lambda$, which is equivalent to $\ell d\in F\mathfrak a$ by the elementary index calculation there.

Let $P_i$ be the coset classes and choose the $\lceil T^3(|S|+1)\rceil$ largest nonempty classes, taking all if fewer exist. If the points in the other classes form a set $Y$ of size at least $n/20$, use $X=P$ in (15). The number of high passers in $P\times Y$ whose coset difference is in $S$ is at most
$$
  O\left(\Omega_h n^2/T^3+\Omega_h N n |S|/Y_0\right)
$$
by SA (6) upper bound, since each tail class has size $\le n/(T^3(|S|+1))$ and for each shift the sum of the square roots of the two class sizes is at most $n$. This is $o(\Omega n^2)$ on choosing $c_2,\xi$ so $D_0^3\le e^T$. Thus at least $19n/20$ points occupy $\exp(O(B))$ such classes, since $B\ge\log T$. For the disk take the first and last $\lfloor n/50\rfloor$ points ordered by projection on a longest side and apply (15), which is positive there too. All intermediate points are contained in a disk of radius $O(D_0 h)$ by the length bound. Intersecting the two conclusions leaves at least $9n/10$ points. Use SA §7 to fit $\ge n e^{-O(B)}$ points of one coset in a rectangle of size $\le e^{O(B)} N/(F A)$, giving $\log(F A/K)\le O(B)$. Smaller fixed exceptional fractions follow by decreasing tolerances and trimming smaller fixed end sets.

Finally take $C_9\xi<1/2$. The inequality $\log\Delta\le C_9\max(C_4 b,\xi\log\Delta)$ forces $B=C_4 b$. This proves (3) and the accompanying assertions. The product lower bound (12) is the only step here whose lower constant need depend on $\xi$, and $c_3$ can be chosen last.

The estimates do not settle sparse high-energy grids for which the low records are also complex, or even the regime of bounded $\mathcal R$ for which the conclusions of (3) are compatible with the hypotheses. No unrestricted claim about the strong pinned conjecture is made.

