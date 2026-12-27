# Iterating the denominator bound for sparse pins

27 December 2026 · Proposed proof for independent review

This note sharpens [the sparse estimate](sparse-pins.md) (SP) and [the structural alternative](sparse-structure.md) (SA). It uses their notation and proofs. The iteration keeps the original point set and the original groups of equal-length arms fixed.

## 1. Result

For every $0<\beta<\gamma<1/2$ and $0<\epsilon<1/4$ there are constants $c,C,\kappa>0$ depending only on these parameters such that **all the conclusions of SA, §1, hold with**
$$
                         b=T^{1-\kappa},\qquad M=\exp(C b)                       \tag{1}
$$
in place of $b=T/\log T$ and its corresponding $M$. As there, $T=\log K$, $K=N/n$, $L=\log(2n)$, $n,K$ are sufficiently large and $T\le c\sqrt{\log N}$. The premise is
$$
                         \sum_{x\in P} D_x(P)\le n^2 T^{1/2-\gamma}/\sqrt L.    \tag{2}
$$
Under the same premise,
$$
                                 E(P)\ge n^3\exp(-C b).                         \tag{3}
$$
Thus for each $0<\gamma<1/2$ there is $\kappa_\gamma>0$ such that the estimate
$$
                      \sum_{x\in P}D_x(P)\gg_\gamma n^2 T^{1/2-\gamma}/\sqrt L
$$
holds if $T\le c_\gamma\sqrt{\log N}$ and **any one** of the following is true, with sufficiently large $C_\gamma$.

* $E(P)\le n^3\exp(-C_\gamma T^{1-\kappa_\gamma})$.
* The field discriminant satisfies $\log\Delta\ge C_\gamma T^{1-\kappa_\gamma}$.
* The lattice index $F$ and physical aspect ratio $A$ satisfy $FA\ge K\exp(C_\gamma T^{1-\kappa_\gamma})$.

Take for instance $\epsilon=1/10$ and $\beta=\gamma/2$ in the first assertion. Nonquadratic generator ratios were already treated in SP. The improvement over the two previous arguments is asymptotic. No useful numerical size of $\kappa_\gamma$ is asserted.

## 2. The uniform implication from two rotations

We record one point of uniformity in SA, §§4–5. For distinct nonreal unit complex numbers $u,v$ in the field of the rectangle suppose
$$
           Q_{u,v}(X,Y)\ge n^2 e^{-4w},\qquad w\to\infty,\quad w=O(T).
$$
Here $Q$ counts pairs in $X\times Y\subset P^2$ on which both rotated targets land in $P$. For a field element $u$ let $H(u)$ be the logarithm of the ideal norm of its denominator in the reduced fractional ideal of $u$. Then
$$
                        \max(H(u),H(v))\le C_1 w                               \tag{4}
$$
with an **absolute** $C_1$. In fact the graph argument of SA with $\delta=e^{-4w}$ gives $|B|\ge\delta n/4$ and $|B-B|+|B-tB|\ll\delta^{-14}|B|$, where $t=[u/(u-1)]/[v/(v-1)]$. The successive ideal fibers argument there needs only $\log|B|\ge(\log N)/2$ and $w=o(\log N)$, which hold here. It bounds the log norms of the numerator and denominator ideals of $t$ by an absolute constant times $w$. The reconstruction identities in SA, §5, give a positive integer of size at most $\exp(O(w))$ clearing each rotation, hence (4) since the ideal norm of an integer $q$ is $q^2$. This also gives $\log\Delta=O(w)$.

The point of (4) is that it bounds the cost of a **change** of orders between two displacements. When listing a rotation, orders common to the two displacements cost nothing.

## 3. Sorting the primes

We are in the case of SA, §2, after its initial reductions. Keep the notation there and take the same small $\eta<\epsilon^2/1000$. The high sieve uses lower cutoff $Y_0=K^{100}$ and upper cutoff $N^\theta$. As in SP, §3, discard nonpassing arms and discard those for which some split-prime order at $p\le Y_0$ reaches $H_p=\lceil(\log Y_0)/\log p\rceil$. By SP, (7), impose the full score bound $C_2 T$ with $C_2\ge1$ fixed large enough depending on $\eta$. We arrange that these latter deletions and the two Markov deletions below together cost at most $\eta\Omega n^2$ passing arms. This includes the diagonal if necessary.

Choose $0<\alpha<1/4$ so that
$$
                           2\alpha C_1\le 1/2,\qquad 2\alpha C_2\le1/4 .
$$
Later choose $0<\kappa<\alpha/8$ sufficiently small. For $p>\sqrt T$ up to $Y_0$ call a split rational prime heavy if at least one of its two sides satisfies $D_{p,1}\ge p^{-\alpha}$ in SP, §2. All remaining split primes in this interval are called light. By SP, (3), applied on both sides,
$$
             \sum_{\rm heavy}p^{-\alpha}\log p\ll T,\qquad
             \sum_{\rm heavy}p^{-2\alpha}\ll T^{1-\alpha/2}=o(b).             \tag{5}
$$
The small primes $p\le\sqrt T$ are counted separately.

**Light-prime means.** For $b\le V\le 100T$, on either ideal side,
$$
           \sum_{\substack{\rm light\\ p\le e^V}}(\log p)
                              \sum_{j=1}^{H_p}D_{p,j}\ll V.                    \tag{6}
$$
The constant is absolute. One needs the full truncation $H_p$ even if $e^V$ is much smaller than $Y_0$. To verify (6), use the proof of SP, §2, with
$$
            a=T/V,\qquad g_p=(\log p)\sum_{j\le H_p} f_{p,j}.
$$
Uniformly on these primes
$$
                a(\log p)\sqrt{D_{p,1}}
                  \le T^\kappa(\log p)p^{-\alpha/2}\le1/4
$$
for sufficiently large $T$, because $p>\sqrt T$. The independent exponential moment of $a\sum g_p$ over any sublist has logarithm $O(aV)=O(T)$ by the same local telescoping, valid for every $a>0$. Also
$$
            a\,\mathbb E_P g_p\le 200 T^{1+\kappa}p^{-\alpha}=o(T).
$$
If the left side in (6) exceeds a sufficiently large absolute constant times $V$, choose a shortest initial sublist on which $W'=a\sum\mathbb E_P g_p$ reaches that constant times $T$. Then $W'=O(T)$. In the positive moment of degree $\lfloor W'\rfloor$ each monomial has modulus at most $Y_0^{2\lfloor W'\rfloor}\le N^{1/10}$ by the assumed range of $T$ with small $c$. The rectangle comparison and Stirling argument of SP, §2, give the same contradiction. This proves (6) with the asserted uniformity.

Put $Z=e^b$. Apply (6) at $V=b$ for the light primes $p\le Z$. Their total log score on both sides has mean $O(b)$. Next split $Z<p\le Y_0$ into intervals $V/2<\log p\le V$ using $V=100T,50T,25T,\ldots$ down to the last $V\ge b$. On each interval (6) bounds the mean **number of light prime factors with multiplicity** by an absolute constant, counting both sides. Summing, the mean is at most $C_3(1+\kappa\log T)$ with $C_3$ absolute. These are means on all pairs of $P$, with truncation. The independent-residue means satisfy the same bounds by $\sum_{p\le e^V}(\log p)/p\ll V$ and the geometric series for higher powers. Apply SP, (6), to both scores, which are nonnegative with individual frequency denominators at most $Y_0^2$. By Markov the retained passing arms may be required to satisfy
$$
 \begin{aligned}
 \text{log score at light }p\le Z&\le C_4 b,\\
 \text{number of factors at light }p>Z&\le C_4(1+\kappa\log T),
 \end{aligned}                                                                  \tag{7}
$$
with $C_4$ depending on $\eta$ and independent of $\kappa$. The orders of retained arms are already below the truncation thresholds.

## 4. Groups and a list of rotations of bounded denominator

At each pin and positive radius group the retained arms according to their orders above $N^\theta$ and their orders at the light primes $p>Z$. The first set of labels costs a bounded factor as in SP. The second costs at most
$$
             2^{C_4(1+\kappa\log T)}\le T^\rho,\qquad \rho=(\gamma-\beta)/2,
$$
for all sufficiently large $T$ on choosing $\kappa$ so small that $C_4\kappa\log 2<\rho$. Indeed the two orders at a split prime have fixed sum $j$ and allow at most $1+j\le2^j$ allocations. The high sieve fixes all orders in $Y_0<p\le N^\theta$. In contrast to SP, the heavy primes of **all** sizes up to $Y_0$ are left free within a group.

Let $\mathcal U(h)$ be the list of all ratios $u=d'/d$ between two displacements from the same group, over all groups, subject to $H(u)\le h$. For an absolute choice of scale in the term involving $h$ we have
$$
                           \log |\mathcal U(h)|\le C_5 b+2\alpha h             \tag{8}
$$
whenever the list is nonempty, with $C_5\ge1$ fixed. To check this, the primes $p\le\sqrt T$ cost $O(\sqrt T\log T)=o(b)$ in logarithm, by the full score bound. By (7) the light orders at $p\le Z$ of each arm can be recorded by one positive integer at most $\exp(C_4 b)$ per side, namely the product of the corresponding powers. For the heavy primes specify the signed integer change $k_p$ in one of the two orders. The other change is $-k_p$, so the cost in the log norm of the denominator is exactly $|k_p|\log p$. The number of possible vectors of changes is at most
$$
            e^{2\alpha h}\prod_{\rm heavy}
                     \left(1+2\sum_{j\ge1}p^{-2\alpha j}\right)
                    \le \exp(2\alpha h+o(b))
$$
by (5). Once the ideal changes are fixed there are at most six choices of unit. This proves (8). Initially all ratios satisfy $H(u)\le h_0=C_2 T$, since on each split prime the loss of orders is at most the sum of the orders of the first displacement.

## 5. Repeated removal of rare pairs

As in SA, §3, delete groups of size less than $2T^\beta+4$ at total cost $o(\Omega n^2)$ by (2). Freeze all the other groups. For fixed $X,Y\subset P$ consider the surviving base arms $(x,y)\in X\times Y$. At every stage each such arm continues to be compared with **its original frozen group**, including targets that may no longer be eligible as base arms.

Set recursively
$$
                    w_j=C_5 b+2\alpha h_j,\qquad h_{j+1}=C_1 w_j .
$$
Since $2\alpha C_1\le 1/2$, we have $h_j\le 2^{-j}h_0+2 C_1 C_5 b$. In particular $b\le w_j\le T/2$ for all stages when $T$ is sufficiently large, by $2\alpha C_2\le1/4$ and $b=o(T)$. After $O(\log T)$ stages $w_j=O(b)$.

Inductively, all nonreal rotations from any remaining base arm to its frozen group belong to $\mathcal U(h_j)$. This holds initially. At stage $j$ remove base arms on which some pair of distinct nonreal rotations from $\mathcal U(h_j)$ has both outputs in $P$ but satisfies
$$
                              Q_{u,v}(X,Y)<e^{-4w_j}n^2.
$$
By SA, (7), and (8) above, the number lost at this step is at most
$$
 \begin{aligned}
  O_\eta(\Omega n^2)e^{2w_j}\left(e^{-4w_j}+K^2Y_0^{-1/16}\right)
               &\ll_\eta \Omega n^2(e^{-2b}+e^{-13T/4}).
 \end{aligned}
$$
The sum over $O(\log T)$ steps is $o(\Omega n^2)$. Every remaining base arm has at least $T^\beta$ distinct nonreal rotations to the frozen group. Each of them can be paired with another, so (4) puts every one in $\mathcal U(h_{j+1})$. This closes the induction.

Include a last step with $w_j=O(b)$. We now have the count of SA, (8), and every remaining base arm has the required family of rotations, with each pair occurring on at least $e^{-O(b)} n^2$ pairs from $X\times Y$. The graph, height, coset and rectangle arguments of SA, §§4–7, apply unchanged with the new $b$. In particular $b=o(T)$ still makes the sum of the coset errors negligible. Taking $X=Y=P$, one of these nonidentity rotations satisfies $T_u\ge n^2 e^{-O(b)}$ in the notation of SP, §7. The bound $T_u^2\le n E(P)$ proves (3).

The procedure stops at the cost of specifying the light primes below $Z$. The proof does not control sets meeting all the structural conclusions simultaneously. In particular a sparse subset of a square Gaussian grid with sufficiently high additive energy is not covered just by sitting in that grid.
