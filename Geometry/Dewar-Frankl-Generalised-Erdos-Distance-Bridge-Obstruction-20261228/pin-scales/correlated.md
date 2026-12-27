# A single correlated set of allowed residues

27 December 2026 · Proposed proof for review

Here the permitted residue classes form **one set** $S\subset(\mathbb Z/Q)^2$. Correlations can extend across the entire modulus. We give a test involving only the second moments of projection fiber sizes. For sets passing the test we get a general bound within a factor $\sqrt{\log\log(3n)}$ of the conjectured scale, and a stronger result if the additive energy is small.

Keep the Gaussian square, $Q\le m^{1-\epsilon}$, $M=\lceil m/Q\rceil$, and relative density $\delta$ of [the local congruence proof](crt-pins.md), denoted CP. More explicitly take $P$ of size $n\ge2$ in the square of side $m$, with residues in the nonempty set $S$, containing at least a $\delta$ fraction of **all** such sites. Put $L=\log(3n)$, and let
$$
        g=\prod_{p\mid Q,\ p\equiv1\bmod 4}(1-1/p)^{-1}.
$$
In particular $1\le g\ll_\epsilon\sqrt{\log(2L)}$ for fixed $\delta$, by splitting at $p=L$ and using Mertens' estimate below and $\log Q=O_\epsilon(L)$ above.

For each subset $D$ of the split prime divisors of $Q$, project $S$ by forgetting the whole prime-power coordinates for $D$. Denote the image by $T$ and the fibers by $S_v$ for $v\in T$. Use the parameter
$$
                     A=\max_D \frac{|T|\sum_{v\in T}|S_v|^2}{|S|^2}.
$$
Thus $A\ge1$, with equality when all these projections have equal nonempty fiber sizes. We do not bound the number of coupled primes, or require that the allowed set be dense in the product of its individual projections. Write $E(P)$ for the number of additive quadruples $x+y=z+w$ in $P$.

## 1. Results

We obtain
$$
                 \sum_{x\in P}D_x(P)
                    \gg_{\epsilon,\delta} \frac{n^2}{A g\sqrt L}.  \tag{1}
$$
In particular if $A=O(1)$ the loss is at most the square root of a double logarithm, and if also $\sum_{p\mid Q,\ p\ {\rm split}}1/p=O(1)$ the sharp pinned scale follows.

For $A\le(\log(2L))^{10}$ there is an absolute sufficiently large $C$ such that
$$
       E(P)\le n^3\exp\big(-C\log(2L)\log\log(3L)\big)
         \quad\Longrightarrow\quad
                   \sum_{x\in P}D_x(P)
                      \gg_{\epsilon,\delta} n^2 g/\sqrt L .         \tag{2}
$$
The energy saving here is smaller than every fixed power of $n$ asymptotically. The number 10 can be replaced by any fixed exponent with a corresponding change of $C$. Both bounds apply inside every fixed positive fraction in the usual sense, using slack in the energy exponent and fixed factors in the restriction on $A$, since $S,Q$ stay fixed and additive energy is monotone. Thus [the tree assembly](graphs.md) applies with the corresponding gain or loss per bridge, with an additional rooted input for general graphs.

## 2. Proof

Use only the tests of CP at split primes outside $Q$ between $H_0$ and $X=M^\theta$. Their product $\Omega$ satisfies $\Omega\asymp_{\epsilon,\delta} g/\sqrt L$. Indeed there are boundedly many prime divisors of $Q$ above $X$ since $X$ is at least a fixed power of $m$. Count dense class pairs as in CP §3, now with no test at all on the original classes. This gives $\gg_\delta\Omega n^2$ arms. The same sieve gives $O_\delta(\Omega n^2)$ arms by upper bounding on the full allowed classes. Group by the orders above $X$ as in CP. There are boundedly many groups at one pin and radius. All rotation denominators are supported on the split primes of $Q$ and the fixed small split primes. CP §6 applies verbatim for denominators $q>M^{1/2}$, since its walk argument and list size use neither independence nor a projection hypothesis. Keep groups of size below four unchanged, and discard the negligible number of arms from larger groups as in that proof.

For a rotation $u\ne1$ of denominator norm $q\le M^{1/2}$ the number of comparisons is
$$
                              O_\delta(A\Omega n^2/q).              \tag{3}
$$
Indeed use the projection above with $D$ the primes dividing both $q$ and $Q$. At these primes make the change of variables in [Regular blocks §3](regular-crt.md), treating the whole set of primes as one block. At each other prime of $Q$, $u$ is invertible in the local ring. For fixed projected input classes $v,w\in T$ the projected output is $b=(1-u)v+u w$. Extend $f(v)=|S_v|$ by zero off $T$. The numerator of the probability formula (3) in that note is at most
$$
     \sum_{v,w\in T}f(w)f((1-u)v+u w)
                        \le |T|\sum_w f(w)^2\le A|S|^2 .
$$
This is Cauchy–Schwarz since for each fixed $v$ the map on the full set of $w$ is a permutation. At denominator primes outside $Q$ the independent integrality cost is the reciprocal of their part of $q$. The total cost is thus at most $A/q$. As in CP §4, $Qq$ resolves integrality and the output class, and leaves enough free digits for the full outside sieve. This proves (3).

For each $q$ there are at most $4\cdot2^{\omega(q)}$ rotations. Summing with the allowed prime support gives
$$
                 \sum_q 2^{\omega(q)}/q
                  \le\prod_p(1+2/(p-1))\ll_{H_0}g^2.
$$
The identity contributes only the number of retained arms. Cauchy–Schwarz therefore gives $\gg\Omega n^2/(A g^2)$ occupied groups, proving (1).

For (2) set $\sigma=1/\log(2L)$ and assume $L$ sufficiently large. On the same support
$$
                    \sum_q 2^{\omega(q)}q^{-1+\sigma}
                            \ll_{\epsilon,\delta,H_0}(\log(2L))^{12}.
$$
For primes up to $L$ the Euler factors have log at most $2e/p+O(p^{-3/2})$ since $p^\sigma\le e$ and $\sigma<1/4$. For larger primes the total log is $O_{\epsilon,\delta,H_0}(1)$ since the number of permitted primes is $O_{\epsilon,\delta,H_0}(L)$ and $p^{-1+\sigma}\le e/L$. Thus the contribution to (3) summed over $q>Z=\exp(40\log(2L)\log\log(3L))$ is $O(\Omega n^2)$ even after the factor $A$.

For $q\le Z$ there are at most $O(Z^2)$ rotations. For each nonidentity one the number of comparisons is at most $\sqrt{n E(P)}$, without any tests. Indeed count $(1-u)x+uy=z$ in $P$, apply Cauchy–Schwarz over $z$, and bound the mixed energy of the two nonzero dilates by $E(P)$ by Cauchy–Schwarz on differences. These comparisons sum to $O(\Omega n^2)$ under (2), for example with $C=200$ and large $L$. Applying Cauchy–Schwarz to the group sizes proves (2).

The method has two remaining losses. Highly unequal fiber sizes can increase $A$. Even for $A=1$, (1) loses a factor $g$ when the modulus has many small split primes, and (2) uses an energy saving to eliminate that loss.

[Checks of the fiber and energy bounds](check_correlated.py) · [Output](correlated-results.txt)

