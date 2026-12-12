# Krizek’s divisor identity through three distinct prime factors

*Blake Stone math project · 12 December 2026 · Computer-assisted proof proposal awaiting independent review*

[Combined manuscript](proof.pdf) · [TeX source](proof.tex) · [Odd-case checker](verify.py) · [Recorded output](verification.txt)

**Proposed theorem.** For every positive integer $n$ having at most three **distinct** prime divisors, $\mathrm{A245212}(n)=\sigma(n)$ if and only if $n$ is a power of two, including $1$. The multiplicities of the primes are unrestricted.

[Jaroslav Krizek’s conjecture](https://oeis.org/A245212) asks for this conclusion for all $n$. Put $H(n)=\sum_{d\mid n} d\tau(d)$, where $\tau$ counts divisors and $\sigma$ sums them. The identity is equivalent to

$$
H(n)+\sigma(n)=2n\tau(n).
$$

The [two-odd-prime proof](../A245212-two-primes/README.md) handles every even integer in the theorem and all odd integers with at most two prime factors. Here we settle the remaining odd triples by covering their infinite exponent ranges with a finite family of boxes. This part is independent of the large even-case enumeration. A [separate finiteness theorem](../A245212-two-primes/fixed-support-size.md) applies at each fixed number of distinct prime factors greater than one. Neither argument resolves the unrestricted conjecture.

## 1. Only three sets of primes can remain

For each prime power $p^e$ exactly dividing $n$ write

$$
s_p(e)=\frac{\sigma(p^e)}{(e+1)p^e}
=\frac{p}{(p-1)(e+1)}(1-p^{-e-1}),\qquad
h_p(e)=\frac{H(p^e)}{(e+1)p^e}=\frac{p-s_p(e)}{p-1}.
$$

The second identity follows from $(p-1)H(p^e)+\sigma(p^e)=(e+1)p^{e+1}$ by telescoping. Multiplicativity reduces the equation to $D(s)=0$, where

$$
D(s)=\prod_{p\mid n}\frac{p-s_p}{p-1}+\prod_{p\mid n}s_p-2.
$$

Each $s_p(e)$ is the average of $1,p^{-1},\ldots,p^{-e}$, strictly decreasing to zero. At every finite positive exponent it lies strictly between zero and one. The function $D$ is affine separately in each variable, so at an interior point of the unit cube it is a convex combination of all corner values with strictly positive weights.

At the all-ones corner $D=0$. At a corner having nonempty set $S$ of zero coordinates it equals $\prod_{p\in S}p/(p-1)-2$. If the product over all primes is at most two and $n$ is odd with three prime divisors, these corners are nonpositive and the singleton corners are strictly negative. Equality is impossible.

For three odd primes the product can exceed two only if the first two are $3,5$. Even the products for $(5,7,11)$ and $(3,7,11)$ are below two. With $3,5$ present we require $15r>16(r-1)$, or $r<16$. Thus the only sets to check are

$$
\{3,5,7\},\quad \{3,5,11\},\quad \{3,5,13\}.
$$

## 2. Covering all positive exponents

Each box specifies a singleton exponent $a_p$ or a ray $e_p\ge a_p$ for each prime. For a singleton keep the value $s_p(a_p)$. For a ray take both endpoints $0,s_p(a_p)$ in the corresponding interval of $s$ values. The zero endpoint is the limit at infinity. By separate affinity, if all corners have strictly the same sign then the entire box is excluded, even on its boundary. The checker stops with an error on any zero corner. None occurs.

Start with three rays at one. For a box with both signs and at least two rays, choose the free prime minimizing $(a_p+1)(p-1)$, breaking ties by the smaller prime. Replace its ray by the two disjoint cases $e_p=a_p$ and $e_p\ge a_p+1$. This choice affects only running time. The two children exhaust their parent.

If just one ray at $p$ remains with both signs, write $H,S,D_0$ for the products of $H(q^e),\sigma(q^e),(e+1)q^e$ on the two fixed prime powers. Equality forces

$$
s_p(e)=u=\frac{pH-2(p-1)D_0}{H-(p-1)S}.
$$

The strict change of sign gives a unique positive target and a nonzero denominator. There is at most one candidate exponent. Indeed

$$
\frac{p}{(p-1)u}
=e+1+\frac{e+1}{p^{e+1}-1},
\qquad
e=\left\lfloor\frac{p}{(p-1)u}\right\rfloor-1,
$$

since the last fraction lies strictly between zero and one for $p\ge3,e\ge1$. Moreover $p^e$ divides the denominator of $u$ even before reduction, because $\sigma(p^e)\equiv1\pmod p$. This necessary test alone rejects every last-ray candidate in the run. The code also checks the exact equation if this test passes.

## 3. Exact certificate

The [Python checker](verify.py) evaluates corners by clearing positive denominators. It uses integer arithmetic and no external packages. A positive exponent is never represented by the zero marker used for a limit. Run `python3 -B verify.py` and compare with the [recorded output](verification.txt).

| Odd primes | Strictly negative | Strictly positive | Last denominator fails | Total leaves |
|---|---:|---:|---:|---:|
| 3, 5, 7 | 576 | 21 | 702 | 1,299 |
| 3, 5, 11 | 1,383 | 54 | 2,295 | 3,732 |
| 3, 5, 13 | 6,228 | 107 | 9,794 | 16,129 |
| Total | 8,187 | 182 | 12,791 | **21,160** |

Each tree finishes with one more leaf than splits. Every leaf is excluded. The largest lower endpoint encountered is 2,112, a statistic of the partition. No cap is imposed on the exponents. This proves the odd triple assertion subject to the finite check. Together with the [two-odd-prime argument](../A245212-two-primes/README.md) it gives the stated classification. Any counterexample must have at least four distinct prime factors.

## 4. A second verification by ordering the primes

The [second checker](crosscheck.py) uses neither the subdivision nor the floor formula. Let $A=\prod_{p\mid n}p/(p-1)>2$. Since each $s_p/p<1/((p-1)(e_p+1))$, equality implies

$$
2>A\prod_p(1-s_p/p)\ge A\left(1-\sum_p s_p/p\right).
$$

Thus some prime $i$ with exponent $a$ satisfies $(i-1)(a+1)<3A/(A-2)$. Fix it and call the remaining two primes $j,k$. Put $B=h_i(a)j k/((j-1)(k-1))$. We must have $B>2$. Indeed, for the two free variables the corner with both zero gives $B-2$. The corners with one zero are strictly negative since even the product of the two largest available prime ratios is below two. The corner with both one gives $h_i+s_i-2<0$ since $i>2$ and $s_i<1$. Separate affinity gives the claim. Applying the preceding product estimate to these two variables, we may order them so that the exponent $b$ at $j$ satisfies $(j-1)(b+1)<2B/(B-2)$.

Finally, with $m=i^a j^b$ and $k^c$ remaining, multiply the original equation by $k-1$ and use $(k-1)H(k^c)=k^{c+1}(c+1)-\sigma(k^c)$. Because $\sigma(k^c)$ is prime to $k$, we obtain

$$
k^c\mid H(m)-(k-1)\sigma(m).
$$

The checker loops through all six orders, allowing overlap. The difference is nonzero for each of the 28,858 ordered pairs of exponents considered. The resulting 6,975 direct tests use the defining divisor sums and yield [no equality](crosscheck.txt).

## Follow-up

The [four-prime supplement](../A245212-four-primes/README.md) covers the previously suggested family involving 2, 3 and 5. Among integers with four distinct prime divisors, only multiples of four coprime to three remain. A [separate argument](../A245212-four-primes/smallest-odd-prime.md) bounds their smallest odd prime in terms of the exponent of two.
