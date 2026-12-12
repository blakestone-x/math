# Late-growing permutations: the sharp odd/even excess, uniformly in multiplicity

Let $r$ denote alphabet size, $b\ge1$ the number of copies of each letter, $N=rb$, and $A(r,b)$ the number of words with those multiplicities whose first $k$ letters sum to at most $k(r+1)/2$ for every $k$. This is [A215561](https://oeis.org/A215561); its columns include [A147681](https://oeis.org/A147681), [A147682](https://oeis.org/A147682) and [A147684](https://oeis.org/A147684).

**Theorem.** As $r\to\infty$, uniformly over *all* integers $b\ge1$,
$$
\frac{(b!)^r A(r,b)}{(N-1)!}
=1+\frac{C_{r\bmod 2}}r+O(r^{-6/5}),
\qquad C_1=\sum_{k\ge1}\frac{d_k}k,\quad C_0=\sum_{k\ge1,\;2\mid k}\frac{d_k}k.
$$
Here $d_1=1$ and $d_k$ is the density at zero of a sum of $k$ independent uniforms on $[-1/2,1/2]$:
$$
d_k=\frac1{(k-1)!}\sum_{0\le i\le k/2}(-1)^i\binom ki(k/2-i)^{k-1}\qquad(k\ge2).
$$
The formula follows by inclusion-exclusion in the cube, differentiating its sliced volume. In particular $C_1-C_0>5/4$ (retain $k=1,3$, and note $d_5>0$), so for all sufficiently large even alphabet sizes the normalized excess is strictly smaller than at either odd neighbor, even if their multiplicities differ.

**Scope and credit.** [Shah and Kiselev, arXiv:2610.35779, p. 3 n. 4 and Appendix A](https://arxiv.org/pdf/2610.35779) report the ratio limit for single copies, credit a sketch to Wenlin Zhang, give an $O(\log p/p)$ bound for odd $r=2p-1$, and highlight the parity phenomenon. See also the [Omega/TrureTuring treatment of the ratio limit](https://the-omega-institute.github.io/trureturing-mdbook/Problems/shah-kiselev-2026-late-growing-ratio-limit.html). The [Left to Solve record for A215561](https://lefttosolve.com/p/oeis-a215561) credits a Lean proof for the different, fixed-$r$ row conjecture. Neither limit alone is the claim here. This is a classical proof of a sharp refinement, not a priority claim or a Lean formalization.

## 1. Count by zero-sum cycles

Label every copy and center each value by subtracting $(r+1)/2$. For any nonempty zero-sum subset $S$ of labels let $P(S)$ count linear orders with strictly negative proper nonempty partial sums. A circular order on $S$ breaks at all its maximum heights into a cyclically ordered list of these strict pieces: total sum zero makes the set of cuts intrinsic, and gluing is inverse. A weakly admissible linear order similarly decomposes at all returns to zero into a linear list. Consequently the count of weak orders equals the count of permutations of labels in which **each cycle sums to zero**. Indeed, for a fixed unordered partition into $t$ strict pieces with their orders specified, both a linear arrangement and a permutation into cycles of pieces give $t!$ choices.

Write $R_j$ for the latter count with $j$ cycles divided by $(N-1)!$. Then the left hand side of the theorem is $\sum R_j$, $R_1=1$, and
$$
R_j=\frac{N}{j!}\sum_{k_1+\cdots+k_j=N,\;k_i\ge1}
\frac{\Pr(\text{all blocks sum to zero})}{k_1\cdots k_j}.
$$
The blocks cut a uniform random ordering at the specified sizes; divide by rotations inside each cycle and by the ordering of cycles. In particular, for $p_k$ the zero-sum probability of a uniform $k$-subset,
$$
R_2=\sum_{1\le k<N/2}\frac{N p_k}{k(N-k)}
+\mathbf1_{2\mid N}\,\frac{2 p_{N/2}}N,
$$
where the last term is omitted for odd $N$.

## 2. Three or more cycles are negligible

For a population of $M$ labels with maximum value frequency at most $\delta M$, $\delta\le1/2$, a uniform $k$-subset, $1\le k\le M/2$, hits any given sum with probability at most
$$
q_\delta(k)=\min(2\delta,B/\sqrt k)
$$
for an absolute $B$. Reveal all but the last draw for the first bound. For the second, randomly pair $2k$ labels and take one member independently from each pair; the subset is uniform. In the first $\min(k,\lfloor M/8\rfloor)$ pairs the conditional chance of distinct values is at least $1/3$, since at least $3M/4$ labels remain before each pair and the maximum multiplicity is at most $M/2$. Thus except with probability $O(e^{-ck})$ there are $\gg k$ unequal pairs, by binomial domination (couple the successive indicators using fresh uniforms) and Chernoff; bounded $M$ is absorbed by $B$. Given $s$ unequal pairs, the choices of larger members yielding one sum form an antichain, of proportion at most $2^{-s}\binom{s}{\lfloor s/2\rfloor}=O(s^{-1/2})$ by Sperner. In particular
$$
Q(\delta)=\sum_{k\ge1}q_\delta(k)/k=O(\delta\log(e/\delta))
$$
by splitting at $\delta^{-2}$.

In the sum for $R_j$, put a largest block last, overcounting by at most a factor $j$ in the sense that the unrestricted sum is bounded by $j$ times the sum with this restriction. Eliminate its size by the total, paying $N/k_j\le j$. Every other block, when exposed, uses at most half the remaining deck. For $3\le j\le r/2$, at least $N/j$ labels remain and no multiplicity exceeds $b$, so
$$
R_j\le\frac{j^2}{j!}Q(j/r)^{j-1}
\le e j\left(\frac{B'\log(er)}r\right)^{j-1}.
$$
For $j>r/2$, expose first all nonfinal blocks smaller than $N/(2j)$; together they use less than half the deck, so each pays $q_{2/r}(k)$ in probability. Drop probability constraints for the rest; the harmonic sum for $N/(2j)\le k\le N$ is at most $1+\log(2j)$. Summing independently over the nonfinal sizes now bounds
$$
R_j\le\frac{j^2}{j!}\big[Q(2/r)+1+\log(2j)\big]^{j-1}.
$$
This tail is smaller than any inverse power of $r$ by $j!\ge(j/e)^j$, independently of $b$. Thus $\sum_{j\ge3}R_j=O(r^{-2}\log^2 r)$.

## 3. A local bound for the full deck

We need $p_k\ll 1/(r\sqrt k)$ for $1\le k\le N/2$. Put $D(t)=r^{-1}\sum_{a=1}^r e^{iat}$, $|t|\le\pi$. Then
$$
1-|D(t)|\gg\min(r^2t^2,1).
$$
Indeed for $|t|\le4/r$ average $1-\cos((a-a')t)\gg (a-a')^2t^2$ over two uniform letters to bound $1-|D|^2$; beyond that use $|D|\le\pi/(r|t|)$. All estimates concern sufficiently large $r$.

For $k\le L\log r$ with $L$ fixed, sampling with replacement and conditioning on distinct labels costs at most a factor two by the union bound. With replacement a point probability is bounded by the normalized integral of $|D(t)|^k$, which is $O(1/(r\sqrt k))$ by the Gaussian bound up to $4/r$ and integrating $(\pi/(r|t|))^k$ thereafter for $k\ge2$; $k=1$ is direct.

For larger $k$, select labels independently with probability $u=k/N$, conditioning on exactly $k$ selections, an event of probability $\gg k^{-1/2}$ by Stirling. The joint point probability for selection count and uncentered sum is bounded by the normalized double Fourier integral of
$$
\prod_{a=1}^r|1-u+u e^{i(s+at)}|^b
\le\exp\{-\tfrac k2(1-\Re(e^{is}D(t)))\}.
$$
Where $|D|<1/2$ or $|t|>4/r$ this is exponentially small in $k$ by the bound on $1-|D|$. In the remaining region integrating in $s$ costs $O(k^{-1/2})$ times $\exp(-ckr^2t^2)$ by translating the phase and using $1-\cos s\gg s^2$ on $[-\pi,\pi]$. Integrating in $t$ gives $O(1/(rk))+O(e^{-ck})$ before conditioning. Choosing $L$ large enough proves the bound.

## 4. The parity constants

Let $K=\lfloor r^{2/5}\rfloor$. If $k(r+1)$ is odd then $p_k=0$. Otherwise, for $1\le k\le K$,
$$
p_k=d_k/r+O(k^2/r^2).
$$
For independent draws the final value is forced, with probability $1/r$ if the preceding centered sum divided by $r$ lies in $[-(r-1)/(2r),(r-1)/(2r)]$. Couple these $k-1$ scaled draws to continuous uniforms by midpoint rounding. The error in the interval probability is $O(k/r)$ since a sum of one or more uniforms has density at most one, and the continuous interval $[-1/2,1/2]$ has probability $d_k$ under that sum. Handle $k=1$ directly. Conditioning on no repeated label changes a point probability by $O(k^2/(Nr))$: each pair collides with probability $1/N$, and given that collision the target has probability at most $1/r$ by fixing all but one independent letter with nonzero coefficient. The conditioning event has probability at least $1/2$.

Taking $r$ odd and tending to infinity for each fixed $k$ in the local bound gives $d_k\ll k^{-1/2}$. Thus both the discarded part of $R_2$ above $K$ and the corresponding tail of $C_{r\bmod 2}/r$ are $O(1/(r\sqrt K))$. Replacing $N/(N-k)$ by one below the cutoff costs $O(K/(Nr))$, and the short-range errors sum to $O(K^2/r^2)$. This proves the stated uniform remainder. $\square$

A [distributional companion](ties.md) gives the leading probability of each fixed number of good cyclic starts. In the three-start term for odd alphabet size, the finite supply of zero letters changes the leading constant by (-1/b). Run `python3 check_ties.py` to reproduce its exact small-deck checks.
