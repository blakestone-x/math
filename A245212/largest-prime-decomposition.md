# A245212: a largest-prime decomposition and a quantitative bound

Let $\tau(n)$ count positive divisors, $U(n)=n\tau(n)$, $H(n)=\sum_{d\mid n}d\tau(d)$, and $\sigma(n)=\sum_{d\mid n}d$. These are multiplicative. This is a separate global estimate for [Krizek's second divisor-moment identity](https://oeis.org/A245212), not an exclusion of individual candidates or a change to the fixed-valuation certificates.

**Theorem.** Fix integers $A,B,C$ with $A\ne0$. Let
$$
D=\{m\ge1:\ B H(m)+C\sigma(m)=0,quad 2A U(m)=B H(m)\}.
$$
This is a finite, effectively enumerable set. For each fixed $0<\kappa<1/\sqrt2$,
$$
\#\{n\le X:\ A U(n)=B H(n)+C\sigma(n)\}
= \sum_{m\in D}\pi(X/m)
 +O_{A,B,C,\kappa}\!\left(Xe^{-\kappa\sqrt{\log X\,\log\log X}}\right).
$$
Each main-term family is exactly the integers $mp$ with $m\in D$ and $p$ a prime larger than all prime divisors of $m$, up to the finitely many primes included by writing $\pi(X/m)$. For the A245212 coefficients $(2,1,1)$ the set $D$ is empty, so the error bound applies to the entire equality set, including powers of two. For the general coefficient family the $X/\log X$ scale can occur: for coefficients $(A,2A,-2A)$ the equality set is exactly the primes. Indeed $2(H-\sigma)-U=n(\tau(n)-2)+2\sum_{d\mid n,\ d<n}d(\tau(d)-1)$, which vanishes on primes, is positive on composites, and is $-1$ at $n=1$.

## 1. Split off the largest prime

Write $P^+(1)=1$. Fix $\kappa<c<1/\sqrt2$, and, for large $X$, put
$$
L=\log X,\quad R=\sqrt{L\log L},\quad Y=e^{cR}.
$$
Every equality with a largest prime $p>Y$ of exponent one is $n=mp$ with $p>P^+(m)$ and $m\le X/Y$. For such p, multiplicativity and the local values $U(p)=2p$, $H(p)=1+2p$, $\sigma(p)=1+p$ give
$$
p\,[2A U(m)-2B H(m)-C\sigma(m)] = B H(m)+C\sigma(m).
$$
Unless both the bracket and right-hand side vanish, at most one p can work for any m. Thus these choices contribute at most $X/Y$. Simultaneous vanishing is exactly $m\in D$. Conversely, if $m\in D$, every prime $p>P^+(m)$ gives an equality. These prime-extension families are disjoint, because each integer in one has its indicated prime as the unique largest prime and hence uniquely determines m. For fixed finite $D$, removing the restrictions $p>P^+(m)$ from its sum changes the count by only $O_D(1)$.

Outside the described families, if a largest prime exceeding Y occurs to exponent at least two then $p^2\mid n$ for some prime $p>Y$. The total is bounded by $\sum_{p>Y}\lfloor X/p^2\rfloor\ll X/Y$. Every other integer not yet counted has all its prime divisors at most Y.

## 2. The degenerate core set is finite and effective

If $B=0$, the two equations for $D$ would give $2A U(m)=0$, impossible. Otherwise membership forces $H(m)/\sigma(m)=-C/B$. A nonpositive target is impossible. Consider a fixed positive target $u=-C/B$.

For $p^e$ dividing $m$ exactly, with $e\ge1$, the local ratio is
$$
G_e(p)=\frac{\sum_{j=0}^e(j+1)p^j}{\sum_{j=0}^e p^j}.
$$
For real $x\ge1$ this is the expectation of $j+1$ under weights proportional to $x^j$. Its derivative with respect to $\log x$ is the variance of j, which is positive. Consequently
$$
\frac{e+2}{2}=G_e(1)\le G_e(p)< e+1,
\qquad
0< e+1-G_e(p)\le\sum_{s\ge1}s p^{-s}\le4/p.
$$
Every local factor is at least $3/2$. Since $H(m)/\sigma(m)$ is the product of the local ratios, both the number of primes in m and each exponent are bounded in terms of u. Handle $m=1$ directly. For any fixed nonempty exponent list $e_1,\ldots,e_s$, set $P=\prod_i(e_i+1)$. A solution would have $u<P$. Telescoping the product differences shows
$$
P-u\le \sum_{i=1}^s
  (e_i+1-G_{e_i}(p_i))\prod_{j\ne i}(e_j+1)
 \le \frac{4sP}{\min_i p_i}.
$$
This bounds the smallest prime effectively. Fix it with its exponent and recurse on the shorter exponent list with target divided by its local ratio; an empty list has product 1. Thus there are finitely many candidates for $H/\sigma=u$, and one can check the remaining equation $2A U=B H$ on them. In particular, $D$ is finite. For the target coefficients $(2,1,1)$ the positive values $H$ and $\sigma$ cannot satisfy the first equation of $D$.

## 3. Bound the smooth remainder

For $\alpha=1-c\sqrt{\log L/L}$, Rankin's elementary inequality gives
$$
\#\{n\le X:P^+(n)\le Y\}
\le X^\alpha\prod_{p\le Y}(1-p^{-\alpha})^{-1}.
$$
Here $\alpha\ge1/2$ for large X. For $p\le Y$, $p^{1-\alpha}\le Y^{1-\alpha}=L^{c^2}$. Also $\sum_{p\le Y}p^{-1}\ll\log\log Y$: for example use $p^{-1}\le e p^{-1-1/\log Y}$, bound the sum by $e\log\zeta(1+1/\log Y)$ from the Euler product, and use the integral bound for $\zeta(s)$ at $s>1$. Consequently the logarithm of the Rankin product is $O(L^{c^2}\log\log Y)=o(R)$, since $c^2<1/2$. Therefore the smooth count is at most $X\exp(-cR+o(R))$, which is $O_\kappa(Xe^{-\kappa R})$ with our fixed choice of c.

Combining this estimate with the two $O(X/Y)$ terms and the exact prime-extension count proves the result.

For a contrasting bound uniform in $B,C$, see the [companion valuation estimate](uniform-logarithmic-saving.md). No computation or finite search is needed to prove this asymptotic formula.
