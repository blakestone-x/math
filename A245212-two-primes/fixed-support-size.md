# Effective finiteness at each fixed number of prime factors

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

**Theorem.** Fix $k\ge2$. There are only finitely many positive integers $n$ with exactly $k$ distinct prime factors satisfying

$$
H(n)+\sigma(n)=2n\tau(n),\qquad H(n)=\sum_{d\mid n}d\tau(d).
$$

A finite algorithm lists all of them. Both the primes and all their exponents may vary.

For [Krizek’s conjecture](https://oeis.org/A245212), this reduces the search at every fixed value of $\omega(n)$ to a finite one. The [earlier finiteness theorems](../A245212/prime-rays.tex) fixed either the permitted primes or the odd exponent pattern. The bounds here are much too large for a general practical enumeration. The [two-odd-prime result](README.md) uses sharper bounds to carry out an actual classification.

## 1. A sequence of rational approximations

Use the notation and formulas of [Sections 1 and 2 of the companion proof](README.md). Write $r^{e_r}\Vert n$, $d_r=e_r+1$, $P_r=r-1$, $T=\prod_r d_r$, and $D_r=d_rP_r-1$. We use three stages of the local pair $(F_r,G_r)$.

| Stage | Pair |
|---|---|
| Initial | $(d_r,1)$ |
| Truncated | $(rD_r/P_r^2,r/P_r)$ |
| Exact | $(H(r^{e_r})/r^{e_r},\sigma(r^{e_r})/r^{e_r})$ |

The normalized pair is $(h_r,s_r)=(F_r/d_r,G_r/d_r)$ in every stage. All coordinates are at most two in normalized form. Both the initial and truncated $h_r$ are at most its exact value. The initial $h_r$ is strictly smaller.

Sort the $2k$ entries $r,r^{e_r}$, for every prime $r\mid n$, by increasing size. For a tie reveal the base before the power. A base changes the local stage from initial to truncated and a power changes it to exact. Give each base entry weight $2$ and each power entry weight $1$. At a given step let $V$ be the product of the already revealed entries raised to their weights. The common denominator of the current two normalized products divides an integer of size at most $TV$, since each local denominator before division by $d_r$ divides $1,P_r^2$ or $r^{e_r}$ according to the stage.

Suppose $w$ is the next entry and the current approximation does not satisfy

$$
\prod h_r+\prod s_r=2. \tag{1}
$$

Its discrepancy is at least $1/(TV)$. The change from each normalized coordinate to its exact value is at most $2/w$ by the formulas above. Telescoping the two products bounds the discrepancy by $K/w$, where $K=k2^{k+1}$. Thus

$$
w\le KTV. \tag{2}
$$

Write $N=6^k$. As long as (2) applies, each successive entry is bounded by $(KT)^N$. Indeed the exponent in the bound starts at $1$ and increases by a factor $1+m$ when an entry of weight $m$ is used. The product of all such factors is $N$. Define

$$
B=1+N\log_2(KT).
$$

Every power revealed up to and including the first stage satisfying (1) therefore has $d_r\le B$. If the first such stage is the final one, then $T\le B^k$ and we already have a bound polynomial in $\log T$.

## 2. The only possible earlier equality

Suppose (1) first holds before the final stage. Let $E,I,J$ denote respectively the exact, truncated and initial primes at that point. If $J$ were empty, the noncancellation lemma in the [companion proof](README.md) would rule out equality. If $I$ were empty, restoring the initial primes to their exact pairs would increase both products. Thus $I,J$ are both nonempty.

Let $\lambda_r=F_r/G_r$ in the current stage and $L=\prod\lambda_r$. Restoring only the truncated pairs to their exact values must strictly decrease the sum of the two products, because restoring the remaining initial pairs will strictly increase it to $2$. The change on restoring $I$, divided by the current product of the $s_r$, is at least

$$
\sum_{r\in I}(L/D_r-1)r^{-d_r}
$$

by equation (3) of the companion proof. Hence some $i\in I$ has $L<D_i$. In particular $i$ is odd and $d_j\le i-1$ for every $j\ne i$, because $i-1>\prod_{j\ne i}\lambda_j\ge\prod_{j\ne i}e_j$.

Set $R=\max I$. After multiplying (1) by $T$, both products on the left have numerator divisible by $R$ and denominator coprime to $R$. Initial pairs are integral in this unnormalized form. Hence $R\mid d_i$. If $|I|\ge2$, equation (4) and the ensuing comparison in the companion proof apply verbatim. Indeed they use only $d_i\ge R$, $d_j\le i-1$ for $j\ne i$, and $\lambda_j\ge1$. Each other summand then exceeds $i^{-d_i}$, contradicting the required decrease.

We have proved that $I=\{i\}$, with $d_i\ge i$ and $d_j<i$ for all $j\ne i$. We next bound this single remaining exponent without assuming that its power has been revealed.

## 3. Two bounds from the first product alone

Write

$$
H_* = \prod_{r\in E}h_r,\quad S_* = \prod_{r\in E}s_r,\quad
D=\prod_{r\in J}d_r,\quad P=i-1 .
$$

All products over $E$ use exact pairs. The inequality $L<D_i$ says $D H_*/S_*<P$. Substituting the truncated pair at $i$ into (1) yields the strict estimate

$$
0<2-\frac iP H_*
=\frac{i}{P d_i}\left(\frac{S_*}{D}-\frac{H_*}{P}\right)
\le\frac{2}{d_i}, \tag{3}
$$

since each exact $s_r\le1$.

Repeat the sorted exposure using **only** the primes in $E$. Let $H'$ be the current product of their normalized first coordinates, and $V'$ the weighted product of the entries revealed in this second pass. Let $w$ be its next entry, with $w=\infty$ after the last one. The definition of $B$ gives a denominator bound $B^k V'$ for $H'$. Also

$$
0\le H_*-H'\le k2^k/w .
$$

Put $C=2^{k+2}(k+1)$ and $A=C B^k$. Equation (3) gives two strictly positive rational gaps. First,

$$
\frac{1}{B^k V'}\le 2-H'
\le \frac{2}{d_i}+\frac{2^k}{P}+\frac{k2^k}{w}
\le\frac{C}{\min(i,w)}.
$$

Second,

$$
\frac{1}{i B^k V'}\le 2-\frac iP H'
\le \frac{2}{d_i}+\frac{k2^{k+1}}{w}
\le\frac{C}{\min(d_i,w)} .
$$

For the first gap, use $H_*\le2^k$, $P\ge i/2$, and $d_i\ge i$. For the second, the extra denominator divides $P<i$. These bounds hold even at the end of the pass, with $1/w=0$.

Thus $\min(i,w)\le A V'$ and $\min(d_i,w)\le i A V'$. Apply the exponent argument after (2) to each inequality separately, stopping at the first $w$ at least as large as the corresponding threshold. Such a step always exists because the last comparison uses $w=\infty$. This gives

$$
i\le A^N,\qquad d_i\le(i A)^N .
$$

Consequently

$$
T\le d_i i^{k-1}\le A^{N(N+k)}. \tag{4}
$$

## 4. Effective enumeration

Bound (4) also dominates $T\le B^k$ from the final-stage case. For fixed $k$ its right side is a polynomial in $\log_2 T$ with explicit coefficients. One entirely integer stopping rule is to put $u=\lfloor\log_2 T\rfloor$, replace $B$ by $1+N(u+1+\lceil\log_2 K\rceil)$, and compare the resulting polynomial $f(u)$ to $2^u$. Its degree is $m=kN(N+k)$ and its coefficients are nonnegative. For $u\ge2m$ we have $f(u+1)/f(u)\le(1+1/u)^m<2$. Hence the first $u\ge2m$ with $2^u>f(u)$ excludes this and every larger value. This bounds $T$ and all exponents.

For each bounded exponent tuple, reveal each prime together with its entire power in increasing order of prime base. Keep all remaining pairs initial. Every proper prefix gives a strict deficit in (1), since replacing an initial pair by the exact one increases both coordinates. The same comparison as in (2) now bounds the next prime by $KT$ times the product of the already chosen powers. There are finitely many choices at each of the $k$ steps. Testing the resulting integers proves the theorem. $\square$
