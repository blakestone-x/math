# A uniform selector with a heavy atom in every split projection

28 December 2026 · Illustration and separation argument for independent review

The [proof candidate without marginal assumptions](marginals.md) includes the following equal-branching family. Even a fixed positive fraction of it cannot have fixed positive density inside a mask satisfying either version of [Conditional laws, §1](../pin-depth/one-sided-chain.md) at the same modulus. Here the issue is the unconditional law, since all positive transition probabilities at any one level are identical.

## 1. One nonsplit coordinate determines all split coordinates

Let $\mathcal P$ be all primes $p\equiv1\bmod4$ in $[R,2R)$, with $R\to\infty$. Write $t=|\mathcal P|\sim R/(2\log R)$ by the prime number theorem in this fixed progression. Put
$$
      N=\prod_{p\in\mathcal P}2p^2,\qquad
      k=\min\{h:3^{2h}\ge N\},\qquad
      Q=3^k\prod_{p\in\mathcal P}p,\qquad m=Q^2 .
$$
For $0\le j<N$ take the residue $(j\bmod 3^k,\lfloor j/3^k\rfloor)$ at $3^k$. These $N$ residues are distinct. Read the same $j$ in mixed radix with bases $2p^2$ in decreasing prime order, starting with the least significant digit. Identify digit $a_p$ with a fair bit and an independent uniform vector in $\mathbb F_p^2$ by writing $a_p=e_p p^2+r_p+p s_p$ with $0\le r_p,s_p<p$. Prescribe the split residue
$$
                      X_p=(e_p r_p,e_p s_p).
$$
We can use the two split projections as coordinates. Chinese remaindering gives a set $S$ of exactly $N$ Gaussian classes modulo $Q$. Both values of the bit can produce zero. Under a uniform member of $S$ the $X_p$ are independent, with law
$$
                \tfrac12\delta_{(0,0)}+
                     \tfrac12\operatorname{Unif}(\mathbb F_p^2).
$$
The maximum mass is $(1+p^{-2})/2$ for the pair and $(1+p^{-1})/2$ on either side. All these supports are full. Yet the first, nonsplit level is uniform and every split transition thereafter is deterministic, because $j$ is known. Thus every distortion in [Marginals, §1](marginals.md) is one. Its reciprocal-sum condition holds uniformly, even by summing $1/p$ over all integers in this interval.

In $[0,m)^2$ each residue has exactly $Q^2$ representatives. The proposed consequence for any fixed positive fraction $P$ of the $NQ^2$ allowed points, with $n=|P|$, is
$$
             \sum_{x\in P}D_x(P)\gg n^2/\sqrt{\log(2n)} .
$$
Here $D_x(P)$ counts distinct positive distances. This implication uses the linked proof candidate. The following separations are elementary and independent of its validity.

## 2. Partial covers by the earlier chains

Let $S'$ be any mask at the same modulus satisfying A or B of [Conditional laws, §1](../pin-depth/one-sided-chain.md) with fixed parameters and threshold. Denote uniform probabilities by $\Pr_S$ and $\Pr_{S'}$. Write
$$
               c=|S\cap S'|/|S|,\qquad B_0=|S'|/|S| .
$$
We show $c=o(1)$ whenever $B_0=O(1)$. This excludes retaining a fixed fraction at fixed density, also for the lifted sites by their equal class sizes.

**Levels with no near singleton.** At each such level of $S'$ every transition has maximum mass at most $1-p^{-1/8}/2$. Indeed a larger atom would give $\ell^1$ distance less than $p^{-1/8}$ to its own point mass. This includes every far law. A law near a coset of size at least $p$ also has maximum mass at most $1/p+p^{-1/8}$, smaller for large $p$. Merely having support of size at least two gives no such conclusion, since additional atoms can be arbitrarily small.

Let $J$ be the set of these levels. Under $S'$, membership in $S$ requires a valid initial selector and then a prescribed next digit at each split prime. Conditional on the history, the selector fixes that digit. Successive conditioning, dropping constraints elsewhere, gives
$$
     c=B_0\Pr_{S'}(S)\le B_0\prod_{p\in J}(1-p^{-1/8}/2)
        \le B_0\exp(-|J|/(2(2R)^{1/8})).
$$
This tends to zero if $|J|\ge t/3$.

**Levels with a near singleton.** At such a level the old near-coset size is $d_p=1$. To see the common size directly, the near singleton gives $V_p\ge1-p^{-1/8}$, so the old hypothesis $V_p W_p\le C p^{10^{-5}}$ bounds the width by $O_C(p^{10^{-5}})$. A law near a larger coset would require at least $(1-p^{-1/8})p$ support points. This is the only need for the width hypothesis here.

Write $\beta=1/12$. At exponent one, the earlier marginal alternatives require that on the pair or on one side the unconditional law in $S'$ have support at most $p^\beta$ or maximum mass at most $p^{-\beta}$. Indeed the projected-depth alternatives have only the depths zero and one. Choose one valid option at each such level. Unless $|J|\ge t/3$, at least $t/3$ levels share one of the next two types.

* If $h\ge t/3$ levels use small support, membership in $S'$ requires those projections to lie in fixed sets. By independence across primes, even when the projections vary with the level,
$$
                  c\le\left(\tfrac12+\tfrac12 R^{\beta-1}\right)^h .
$$
* If $h\ge t/3$ use small maximum mass, count the number $Z$ of **pair** zeros among those levels. Pair zero implies either projected zero. Hence $\mathbb E_{S'} Z\le h R^{-\beta}$ regardless of dependence. Under $S$ the independent zero indicators have total mean at least $h/2$ and variance at most $h/4$. Split the intersection according to $Z<h/4$ or $Z\ge h/4$. Chebyshev under $S$ and Markov under $S'$ give
$$
                 c\le \Pr_S(Z<h/4)+B_0\Pr_{S'}(Z\ge h/4)
                         \le 4/h+4B_0 R^{-\beta}.
$$

This proves the separation. It also excludes any bounded number of such covers with bounded total size relative to $S$.

## 3. Products over independent blocks

Partition the prime powers of $Q$ into arbitrary blocks, keeping each prime power intact. Let $U$ be the block containing $3^k$ and let $b$ count the split primes outside $U$. For any $A\subset S$ of size $c|S|$, projection to $U$ is injective, so $|\pi_U A|=|A|$. Every specified vector on the complement has probability at most $\prod_{p\notin U,\ p\in\mathcal P}\frac{1+p^{-2}}{2}$ under $S$. Thus
$$
 \frac{\prod_{B}|\pi_B A|}{|S|}
       \ \ge\ c^2\prod_{\substack{p\in\mathcal P\\p\notin U}}
                        \frac{2}{1+p^{-2}}
       \ \ge\ c^2(3/2)^b.
$$
Indeed the product on the complementary blocks dominates the number of joint complementary projections. Every product containing $A$ has at least this many classes relative to $S$.

For a bounded-size ratio and fixed $c>0$ the selector block must therefore contain all but boundedly many split primes. This rules out [sparse independent blocks](../growing-blocks.md), whose inverse-sixth-power condition permits only $O(R^{1/6})$ in a block here. The [reciprocal-third condition](../density-sections.md) permits $O(R^{1/3})$. More generally any cap $O(R^\gamma)$ with fixed $\gamma<1$ falls short. This also places the full prime list outside the hypothesis of [the one-quarter argument](../angular.md). These comparisons fix the grid and modulus. They make no claim about a different representation or about every other sufficient condition for the pinned inequality.

[Python diagnostic](check_selector.py) · [Recorded output](selector-results.txt). The diagnostic builds a small example by Chinese remaindering, checks the exact laws and partial-cover inequalities, and distinguishes small extra atoms from far laws. These finite checks cannot certify asymptotics or the pinned theorem.
