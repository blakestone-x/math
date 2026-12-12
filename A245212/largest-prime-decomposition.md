# A245212: a sharper dyadic largest-prime bound

Let $\tau(n)$ count positive divisors, $U(n)=n\tau(n)$, $H(n)=\sum_{d\mid n}d\tau(d)$, and $\sigma(n)=\sum_{d\mid n}d$. These are multiplicative. This is a separate global estimate for [Krizek's second divisor-moment identity](https://oeis.org/A245212), not an exclusion of individual candidates or a change to the fixed-valuation certificates.

**Theorem.** Fix integers $A,B,C$ with $A\ne0$. Let
$$
D=\{m\ge1:\ B H(m)+C\sigma(m)=0,quad 2A U(m)=B H(m)\}.
$$
This is a finite, effectively enumerable set. For each fixed $0<\kappa<\sqrt2$,
$$
\#\{n\le X:\ A U(n)=B H(n)+C\sigma(n)\}
= \sum_{m\in D}\pi(X/m)
 +O_{A,B,C,\kappa}\!\left(Xe^{-\kappa\sqrt{\log X\,\log\log X}}\right).
$$
Each main-term family is exactly the integers $mp$ with $m\in D$ and $p$ a prime larger than all prime divisors of $m$, up to the finitely many primes included by writing $\pi(X/m)$. For the A245212 coefficients $(2,1,1)$ the set $D$ is empty, so the error bound applies to the entire equality set, including powers of two. For the general coefficient family the $X/\log X$ scale can occur: for coefficients $(A,2A,-2A)$ the equality set is exactly the primes. Indeed $2(H-\sigma)-U=n(\tau(n)-2)+2\sum_{d\mid n,\ d<n}d(\tau(d)-1)$, which vanishes on primes, is positive on composites, and is $-1$ at $n=1$.

## 1. Separate the zero polynomial

For $n\ge2$ write $n=mp^j$, with $p$ its largest prime, $j\ge1$ and $p\nmid m$. Put $P^+(1)=1$. Then $p>P^+(m)$ if $m>1$, and the equality implies
$$
F_{m,j}(p)=0,\qquad
F_{m,j}(T)=(j+1)A U(m)T^j
 - B H(m)\sum_{i=0}^j(i+1)T^i
 - C\sigma(m)\sum_{i=0}^jT^i.
$$
For $j\ge2$, the constant and linear coefficients can both vanish only if $B H(m)=C\sigma(m)=0$. In that case the coefficient of $T^j$ is $(j+1)A U(m)\ne0$. Thus $F_{m,j}$ is a nonzero polynomial of degree at most $j$, and at most $j$ possible primes work for fixed $m,j$. For $j=1$, the zero polynomial occurs exactly when $B H(m)+C\sigma(m)=0$ and $2A U(m)=B H(m)$, that is, when $m\in D$. All other $j=1$ cases also obey the same root bound.

For any $m\in D$, every prime $p>P^+(m)$ gives an equality at $mp$. These prime-extension families are disjoint since the indicated prime is the unique largest prime and has exponent one. Once $D$ is shown finite, replacing the exact prime restrictions by $\pi(X/m)$ changes their total by only $O_D(1)$. The possible integer $n=1$ contributes at most one.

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

## 3. Count smooth cofactors band by band

Let $L=\log X$, $R=\sqrt{L\log L}$, and take $X$ sufficiently large. Fix $0<\kappa<\sqrt2$ and choose a fixed $0<d<1/2$ with $\kappa<2\sqrt d$. Group largest primes in half-open bands $P\le p<2P$, where $P$ runs over the powers of two with $2\le P\le X$. In each band put $s=\log P$, $b=\log 2$, $t=s+b$. Each admissible cofactor obeys $m\le X/P^j\le X/P$ and $P^+(m)\le2P$. The bound in Section 1 shows that the number of solutions outside the main-term families in this band for a fixed $j$ is at most
$$
j\,\Psi(X/P,2P),
$$
where $\Psi(M,y)$ counts positive integers at most $M$ with no prime factor exceeding $y$, including $1$. This bound is valid even when $y>M$; no assumption on their order is used.

With $\delta=\min(1/2,d\log L/t)$ and $\alpha=1-\delta$, the [Rankin inequality](https://tenenb.perso.math.cnrs.fr/PPP/Psi%2B.pdf#page=1) is
$$
\Psi(M,y)\le M^\alpha\prod_{q\le y}(1-q^{-\alpha})^{-1},
$$
where $q$ ranges over primes. It follows by bounding each summand $1$ by $(M/m)^\alpha$ and summing the geometric series. Here $\alpha\ge1/2$ and $q^\delta\le L^d$ for $q\le y=2P$. Also, for $y\ge4$, the Euler product for $\zeta$ and the integral test give
$$
\sum_{q\le y}\frac1q
\le e\sum_q q^{-1-1/\log y}
\le e\log\zeta(1+1/\log y)
\le e\log(1+\log y).
$$
Because $\log y\le L+\log2$, the logarithm of the Rankin product is $O(L^d\log L)=o(R)$ uniformly in $P$. Thus
$$
\Psi(X/P,2P)\le X\exp\{-s-\delta(L-s)+o(R)\}.
$$

If $s\ge2R$, the simpler bound $\Psi(X/P,2P)\le X/P$ already saves $\exp(-2R)$. If $\delta=1/2$, then $s+\delta(L-s)\ge L/2$. Otherwise substitute $s=t-b$ and use the arithmetic–geometric mean inequality to obtain
$$
s+\delta(L-s)
=t+\frac{d L\log L}{t}-b-d\log L+\frac{db\log L}{t}
\ge 2\sqrt d\,R-b-d\log L.
$$
Hence all bands give $\Psi(X/P,2P)\le X\exp\{-2\sqrt d\,R+o(R)\}$, uniformly. There are $O(L)$ bands, and $j\le L/\log2$, so summing the factor $j$ over each band contributes at most a further $O(L^3)=\exp(o(R))$. The strict margin $2\sqrt d-\kappa>0$ absorbs these losses. This handles all higher exponents by the same argument, and proves the stated error estimate without a separate square-divisor bound.

Combined with Section 1 and finiteness of $D$, this proves the theorem. The endpoint $\kappa=\sqrt2$ is not claimed here. For a contrasting bound uniform in $B,C$, see the [companion valuation estimate](uniform-logarithmic-saving.md). No numerical search or unproved prime-distribution hypothesis is used.
