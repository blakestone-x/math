# Distinct multiples for arbitrary divisor sets

**Further results, 12 December 2026.** For the first $n$ integers the [weighted prime splitting argument](log-saving/README.md) improves the bound to $O(n^{4/3}/(\log(2n))^{1/3})$. For general moduli we beat exponent $1/3$ under either [size clustering](clusters/README.md) or [a common reduced residue condition](residues/README.md). The unrestricted exponent in this paper remains $1/3$.

*Blake Stone math project · 12 December 2026 · AI-assisted proof proposal awaiting independent review*

[Manuscript](proof.pdf) · [LaTeX source](proof.tex) · [Finite checks](check.py) · [Recorded output](verification.txt)

**Theorem.** There is an absolute constant $C$ with the following property. Given $n$ distinct positive integers $a_1,\ldots,a_n$ with maximum $M$, every interval of $\lceil Cn^{1/3}\rceil M$ consecutive integers contains distinct $x_1,\ldots,x_n$ such that $a_i\mid x_i$ for every $i$.

In the notation of [Erdős problem 709](https://www.erdosproblems.com/709), this gives $f(n)\ll n^{1/3}$. Taking $a_i=i$ gives a worst-case interval length $O(n^{4/3})$ for [problem 711](https://www.erdosproblems.com/711). The open-interval convention changes the length by at most one. These are upper bounds. The correct order of growth and the proposed $n^{1+o(1)}$ upper bound in problem 711 remain unresolved by the argument.

For a fixed multiplier, see the [partial matching formulas](fixed-length/README.md) and the reduction to arithmetic progression projections for clustered moduli.

## Background and strategy

Erdős and Surányi gave $f(n)\ll n^{1/2}$ in 1959. Erdős restated the question in [Some of my forgotten problems in number theory](https://doi.org/10.46298/hrj.1992.125), §1. For the initial segment $1,\ldots,n$, Chen and Korsky's [Improved Bounds for Distinct Multiples in Intervals](https://arxiv.org/abs/2607.26450), version 2, gives the upper bound $n^{4/3}\exp(O(\log n/\log\log n))$. Their Lemma 2.1 introduced the progression path count used in Section 4 below. The [research record for problem 709](https://erdosproblems.ai/wiki/problems/integer_sequences/E0709) reports an unchecked September 2026 claim of $n^{1/3+o(1)}$ for arbitrary divisor sets. This proof does not assume that claim.

The obstacle is that the divisors in problem 709 can be arbitrarily large compared to their number. A nonzero difference in the interval can have many of them as divisors. We split the family by prime valuations until every such difference has at most one surviving divisor from the family. Each split also divides the available integers into disjoint parts. The exponent $2/3$ in the local estimate below compensates for the multiples lost at each split. This avoids a factor depending on the maximum divisor count.

## 1. An expansion estimate for every interval length

Let $L\ge2$ be an integer and let $\mathcal D$ be a family of $m$ distinct integers in $(H/2,H]$, where $H$ is a positive integer. In an interval $I$ of $LH$ consecutive integers put

$$
B=\{x\in I:d\mid x\text{ for some }d\in\mathcal D\}.
$$

We prove

$$
|B|\gg \min\{Lm^{2/3}, L^{3/2}m^{1/2}\}. \tag{1}
$$

Assume $m>0$. For every $d\in\mathcal D$ choose $L$ consecutive multiples of $d$ in $I$, writing them as $dj$ for indices $j$ in an interval $J_d$ of $L$ consecutive integers. These choices remain fixed. We first take $L$ sufficiently large. Section 4 also treats bounded $L$.

## 2. Splitting by prime powers

Start at the pair $(\mathcal D,B)$. Stop early at any node $(D,V)$ with $|D|\le m/L^6$. At every other node consider a prime $p\le2L$ and define

$$
h=\min_{d\in D}\nu_p(d),\qquad
D_+=\{d\in D:p^{h+1}\mid d\},\qquad \theta=|D_+|/|D|.
$$

If some such prime has $\theta\ge p^{-5/4}/100$, split on one of them. The high child is $(D_+,V_+)$ with $V_+=\{x\in V:p^{h+1}\mid x\}$. The low child consists of the two complements in $D,V$. Both divisor families are nonempty and strictly smaller. If there is no such prime, stop normally. Each prime can be used for a **low** choice at most once along a path, since all divisors in that child have valuation exactly $h$.

Fix a sufficiently large absolute constant $P_0>3$. Put

$$
w_p=\begin{cases}
1 & (p<P_0),\\
(1-2/p)^2 & (p\ge P_0).
\end{cases}
$$

For each permitted split,

$$
Z=\theta^{2/3}+(1-\theta)^{2/3}w_p\ge1. \tag{2}
$$

For $p<P_0$ this is immediate. For larger $p$ the expression is concave in $\theta$ and equals one at $\theta=1$. At $t=p^{-5/4}/100$ it is at least $1+t^{2/3}-t-4/p\ge1$ for sufficiently large $P_0$, since $t^{2/3}=100^{-2/3}p^{-5/6}$.

Choose a random path, taking the high and low children with respective probabilities $\theta^{2/3}/Z$ and $(1-\theta)^{2/3}w_p/Z$. At any node let $\rho$ be the product of $1-2/p$ over the preceding low choices with $p\ge P_0$. The conditional expectation of

$$
\frac{|V|}{|D|^{2/3}\rho^2}
$$

at the next node is its present value divided by $Z$, since the two new sets of integers partition $V$. In particular the expected value at the terminal node is at most $|B|/m^{2/3}$.

We also control the cost of the large primes chosen low. Set $W=(\log L)^{36}$. At a split on $p>W$, the conditional expected contribution to $\sum_{p>W,\,\mathrm{low}}1/p$ is at most a constant times $W^{-1/6}$ times the expected decrease of $\log|D|$ capped at one per step. The cap is applied before taking the expectation. Indeed, if $\theta\le1/2$, the high child decreases $\log|D|$ by at least $\log2$ and has probability $\gg p^{-5/6}$ by $Z\le2$. If $\theta>1/2$, the low child itself decreases $\log|D|$ by at least $\log2$. The total capped decrease is at most $6\log L+1$ because the early stopping condition fails before the last step. Summing gives expected cost $O(W^{-1/6}\log L)=O((\log L)^{-5})$.

By Markov's inequality applied to both quantities, there is a terminal node $(D,V)$ with

$$
\frac{|V|}{|D|^{2/3}\rho^2}\le 3\frac{|B|}{m^{2/3}},
\qquad \sum_{p>W,\,\mathrm{low}}\frac1p\le(\log L)^{-4}. \tag{3}
$$

Write $s=|D|$. At an early stop put $D'=D$. At a normal stop proceed as follows. Delete from $D$ every divisor whose valuation at any $p\le2L$ exceeds the minimum at that prime. By the stopping rule this removes at most

$$
\frac{s}{100}\sum_{j=2}^\infty j^{-5/4}\le\frac{s}{25}.
$$

Call the remaining family $D'$. **At a normal stop a nonzero integer $z$ with $|z|<LH$ has at most one divisor in $D'$.** Indeed, for every such divisor $d$ we have $|z|/d<2L$. All prime exponents of this quotient are determined by $z$ and the common valuations at primes up to $2L$. So the quotient, and hence $d$, is unique.

## 3. Many progressions survive

Let $\mathcal P$ consist of the primes chosen low on this path. For each $d\in D'$, call $j\in J_d$ good if no prime in $\mathcal P$ divides $j$. Then $dj\in V$. At each high choice $d$ itself contains the required prime power. At each low choice $d$ has exactly the minimum valuation, and $j$ contributes no further factor of that prime.

We show that each $J_d$ has $\gg\rho L$ good indices, and for **every** good $j$ there are $\gg\rho L$ nonzero $k$ for which $j+k,j+2k$ are also good indices in $J_d$.

Here is a uniform elementary sieve argument. For counting $j$, exclude one residue modulo each prime of $\mathcal P$. For the second assertion, take $k$ of one sign, with $1\le|k|\le\lfloor(L-1)/4\rfloor$, pointing toward the more distant endpoint of $J_d$. Then $j+k,j+2k\in J_d$. For each odd prime of $\mathcal P$ exclude at most two residues of $k$. At $2$ exclude at most one, since if $2\in\mathcal P$ then $j$ is odd.

In either count let $J$ be the interval being sieved, and $a_p$ the number of forbidden residues. For the primes at most $W$ the density product satisfies

$$
\prod_{p\in\mathcal P,\ p\le W}(1-a_p/p)\gg\rho,
\qquad \rho\gg (1+\log W)^{-10}. \tag{4}
$$

For the first inequality only finitely many small primes need separate constants. For the second, the large-prime cost in (3) contributes a factor bounded away from zero. Use $-\log(1-2/p)\le 3/p$ for sufficiently large $p$ and

$$
\sum_{p\le W}\frac1p\le e\log\zeta(1+1/\log W)\le e\log(1+\log W),
$$

by the Euler product and the integral comparison for the zeta series.

For completeness, truncate inclusion-exclusion at the largest odd integer $r\le\sqrt{\log L}$. This gives a lower bound by the Bonferroni inequalities. For each subset of primes, the Chinese remainder theorem gives the density contribution times $|J|$ with absolute error at most the product of the $a_p$ in that subset. The total rounding error is at most $(1+2W)^{r+1}=L^{o(1)}$. The omitted tail of the density expansion is absolutely bounded by

$$
\sum_{i>r}\frac{(2\sum_{p\le W}1/p)^i}{i!}=o((\log L)^{-10}),
$$

using the displayed prime sum and $r\sim\sqrt{\log L}$. Since $|J|\gg L$, the surviving count is $\gg\rho L$. Finally every prime $p>W$ under consideration is at most $2L$, so even including rounding it removes $O(L/p)$ integers. Their total cost is $O(L(\log L)^{-4})=o(\rho L)$ by (3) and (4). Both assertions follow.

## 4. Counting paths with a midpoint

Put $b=|V|$ and $P_d=\{dj:j\in J_d\text{ good}\}$ for $d\in D'$. For $u\in V$ let $r(u)$ be the number of these sets containing $u$. Section 3 gives $\sum_{u\in V}r(u)\gg s\rho L$.

**Normal stop.** Count tuples $(d,u,e,x,w)$ with $d,e\in D'$, $u\in P_d\cap P_e$, $x,w\in P_e$ and $u+w=2x$, $w\ne u$. The two divisor labels may coincide. By Section 3 applied in $P_e$, the number $T$ of tuples satisfies

$$
T\gg\rho L\sum_{u\in V}r(u)^2\gg\frac{s^2(\rho L)^3}{b}. \tag{5}
$$

Conversely, the triple $(d,x,w)$ determines $u=2x-w$ and also $e$, since $e\mid w-x$ and $0<|w-x|<LH$. For each $d$, let $m_d(c)$ be the number of elements of $V$ in residue class $c$ modulo $d$. The condition $d\mid u$ gives $w\equiv2x\pmod d$. Thus

$$
T\le\sum_{d\in D'}\sum_{c\bmod d}m_d(c)m_d(2c)
\le\sqrt2\sum_{d\in D'}\sum_{c\bmod d}m_d(c)^2
\le\sqrt2(sb+b^2). \tag{6}
$$

The middle step uses Cauchy–Schwarz since doubling has fibers of size at most two. The last sum counts ordered pairs of elements of $V$ in a common residue class. Equal elements contribute at most $sb$. Every unequal pair contributes at most once, again by uniqueness of the divisor of a nonzero short difference.

If $b\ge s$, (5) and (6) imply $b\gg s^{2/3}\rho L$. If $b<s$, they imply $b\gg s^{1/2}(\rho L)^{3/2}$. In either case the first inequality of (3) gives
$$
|B|\gg \frac{m^{2/3}b}{s^{2/3}\rho^2}
\gg \min\{m^{2/3}L,m^{2/3}s^{-1/6}L^{3/2}\}.
$$
This proves (1) since $s\le m$ and $\rho\le1$.

**Early stop.** Count ordered pairs of distinct elements in each $P_d$. There are $\gg s(\rho L)^2$ such pairs with multiplicity, for sufficiently large $L$ by (4). A fixed pair occurs for at most $2L$ divisors, since dividing its absolute difference by $d$ gives a positive integer below $2L$ determining $d$. Thus $b\gg\rho\sqrt{sL}$. By (3) and $s\le m/L^6$,
$$
|B|\gg m^{2/3}s^{-1/6}\rho^{-1}L^{1/2}\gg m^{1/2}L^{3/2},
$$
as needed. For bounded $L\ge2$, the same pair count on the original family, using all $L$ indices, gives $|B|\gg\sqrt{mL}$, sufficient after adjustment of the absolute constant. This completes the proof of (1).

## 5. Hall's condition at all scales

Consider $KM$ consecutive integers with $K\ge2$ integral and a nonempty subfamily of $m$ of the original divisors. Split this subfamily into the ranges
$$
M/2^{j+1}<d\le M/2^j,\qquad j=0,1,2,\ldots.
$$
For some $j$ the range contains $s\ge m/(2(j+1)^2)$ divisors since $\sum_{j\ge0}(j+1)^{-2}<2$. Put $H=\lfloor M/2^j\rfloor$ and $L=2^jK$. These divisors lie in $(H/2,H]$, and $LH\le KM$. Applying (1) to $LH$ consecutive integers in the given interval shows that the number of distinct multiples of the subfamily in the whole interval is at least
$$
c\min\{Km^{2/3},K^{3/2}m^{1/2}\} \tag{7}
$$
for an absolute $c>0$, since $2^j/(j+1)^{4/3}$ and $2^{3j/2}/(j+1)$ are bounded away from zero.

Take $K=\lceil Cn^{1/3}\rceil$ with $C$ sufficiently large. Then (7) is at least $m$ for every $m\le n$. Hall's marriage theorem gives the desired matching. $\square$

**Shorter intervals.** For all $K\ge2$, the number of divisors that can simultaneously receive distinct multiples is $\gg\min(n,K^{3/2}\sqrt n)$. Indeed, the maximum matching size is the minimum of $n-m$ plus the neighborhood size over subfamilies of size $m$, by the deficiency form of Hall's theorem. For $m\le n/2$ use the first term alone, and for larger $m$ use (7). For $K=2$ the exact extremal matching size was determined separately by [van Doorn, Li and Tang](https://arxiv.org/abs/2603.28636) in their work on problem 650.

## Scope and next question

The proof uses no numerical search. As a separate check, run `python3 -B check.py` with standard Python 3.10 or later. The program tests 4,005 splitting trees, counts 79,958 paths both directly and through their encoded triples, and compares 2,667 matching sizes with the deficiency formula. These finite tests do not verify the asymptotic sieve estimates.

The key extra point over a direct application of the path count is the simultaneous control of the surviving integer set and the product of the low-branch densities in (3). Bounding the number of divisors of a short difference by a function of its absolute size would introduce a dependence on $M$ that problem 709 does not permit.

The initial-segment lower bound of Chen and Korsky, transferred to problem 709 by adjoining a representative for 1, still leaves a large gap. The next question is whether one can lower the exponent $1/3$ in the final matching result even in the case where no nonzero short difference has two divisors from the family.
