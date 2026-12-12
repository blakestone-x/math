# Odd integers with four prime factors and largest prime above 256

*Blake Stone math project · 12 December 2026 · Computer-assisted proof proposal awaiting independent review*

**Theorem.** If $n$ is odd, has exactly four distinct prime factors and has a prime factor greater than $256$, then $\mathrm{A245212}(n)\ne\sigma(n)$.

Together with the [small-prime enumeration](../odd-small/README.md), this covers all odd integers with four distinct prime factors in [Krizek’s conjecture](https://oeis.org/A245212). We first bound the three smaller primes. A rational approximation argument then bounds every prime power by $2^{1600}$, allowing an [exact finite check](verify.cpp).

## 1. The three smaller primes

Write $U(n)=n\tau(n)$ and $H(n)=\sum_{v\mid n}v\tau(v)$. At each prime power $r^e\Vert n$, set

$$
s_r=\frac{\sigma(r^e)}{U(r^e)}
=\frac{1+r^{-1}+\cdots+r^{-e}}{e+1},\qquad
h_r=\frac{H(r^e)}{U(r^e)}=\frac{r-s_r}{r-1}.
$$

The equation in question is $H(n)+\sigma(n)=2U(n)$, or equivalently

$$
\prod_{r\mid n}h_r+\prod_{r\mid n}s_r=2, \tag{1}
$$

with products over primes. The left side is affine separately in the $s_r$. At the corners of the unit cube it takes the value $2$ at the all-ones corner and $\prod_{r\in I} r/(r-1)$ at a corner with nonempty set $I$ of zero coordinates. Since all actual coordinates are interior and singleton corners are strictly below two, equality requires $\prod_{r\mid n} r/(r-1)>2$.

Write $q$ for the largest prime. If either $3$ or $5$ is absent, the product is at most $(3/2)(7/6)(11/10)(257/256)<2$. If the third prime is at least $17$, it is at most $(3/2)(5/4)(17/16)(257/256)=65535/32768<2$. Hence

$$
n=3^a5^b p^c q^d,\qquad p\in\{7,11,13\},\qquad q\ge257
$$

with all four exponents positive.

## 2. Five successive approximations

Use the local pairs from the [fixed-number-of-primes proof](../../A245212-two-primes/fixed-support-size.md). An **initial** pair has $h_r=1$ and $s_r=1/(e+1)$. A **truncated** pair has $s_r=r/((r-1)(e+1))$ and $h_r=(r-s_r)/(r-1)$. The exact pair is as in Section 1.

Sort the five entries $3^a,5^b,p^c,q,q^d$ in increasing order, with the base $q$ before its power in a tie. Begin with the first three primes truncated and $q$ initial. At the base entry $q$ set its pair to truncated. At each prime-power entry set its pair to exact.

**Claim.** If (1) holds, every stage before the final one has nonzero discrepancy.

Indeed, if an earlier stage satisfies (1), take the first such stage. Section 2 of the [fixed-number-of-primes proof](../../A245212-two-primes/fixed-support-size.md) applies to this stage. That argument depends only on which pairs are exact, truncated or initial and on equality of both the current and final expressions. It proves that some prime must still be initial and exactly one prime $i$ is truncated, with

$$
i-1>\prod_{r\ne i} h_r/s_r .
$$

In this application the initial prime must be $q$, with ratio $d+1\ge2$. At every odd prime the exact ratio is strictly above $e+1-1/(r-1)\ge3/2$. Therefore $i-1>2(3/2)^2$, forcing $i=p$. Since $p-1\le12$ and the exact ratio also exceeds $e$, the two exact exponents $a,b$ are each at most three.

But then $h_3<4/3$, $h_5<6/5$ by evaluation at exponent three and monotonicity, and $s_3s_5\le(2/3)(3/5)=2/5$ by evaluation at exponent one. At the truncated prime $p$, $h_p<7/6$ and $s_p\le7/12$. With the initial pair at $q$, the current left side of (1) is strictly below

$$
(4/3)(6/5)(7/6)+(2/5)(7/24)=119/60<2.
$$

This contradiction proves the claim.

## 3. Bounding the prime powers

Let $T=(a+1)(b+1)(c+1)(d+1)$ and $K=128T\cdot 2^2 4^2(p-1)^2$. Assign weight two to the base entry $q$ and weight one to the other four entries. Before reaching the next entry $v$, let $V$ be the product of the already reached entries raised to their weights. We have

$$
v\le K V. \tag{2}
$$

To see this, remove a factor $1/(e+1)$ from each local pair. The resulting denominators divide $1$ initially, $(r-1)^2$ when truncated and $r^e$ when exact. Thus the current discrepancy has a common denominator of size at most $T\cdot 2^2 4^2(p-1)^2 V$, using $(q-1)^2<q^2$ once $q$ is reached. The discrepancy is nonzero by Section 2. Each normalized coordinate is at most two and differs from the exact value by at most $2/v$. For truncated pairs the errors are $r^{-e}/((e+1)(r-1))$ in $s_r$ and this quantity divided by $r-1$ in $h_r$. For the initial pair at $q$ the bound follows by summing a geometric series. Telescoping the two products of four factors bounds the discrepancy by $128/v$, giving (2).

The exponent of $K$ in the bound starts at one and is multiplied by $1+j$ after reaching an entry of weight $j$. The last entry is a prime power, so the largest entry $W$ satisfies $W\le K^{24}$. For $\ell=\log_2 W$,

$$
2^\ell\le [2^{21}(\ell+1)^4]^{24},
$$

since $K<2^{21}T$ and each exponent is at most $\ell$. At $\ell=1600$ the reverse strict inequality holds by integer comparison. The ratio $2^\ell/(\ell+1)^{96}$ increases thereafter by logarithmic differentiation. Hence

$$
W<2^{1600},\qquad K<2^{21}\cdot1601^4<2^{64}. \tag{3}
$$

## 4. Reducing the finite search

For $m=3^a5^b p^c$ abbreviate $H=H(m)$, $S=\sigma(m)$, $U=U(m)$ and $G=2U-H$. Since $1<h_q<q/(q-1)$ and $s_q<q/(2(q-1))$, a solution requires

$$
H<2U,\qquad 514H+257S>1024U. \tag{4}
$$

At fixed $a,b,p$, divide these inequalities by $U$. Both tests are affine in the strictly decreasing variable $s_p$. The program uses binary search in $c$ for each test and keeps the intersection of the two intervals.

Write $D=d+1$, $g=DG-S$, and $L=dH+S$. Expanding the exact equation in $1/q$ gives

$$
g=\sum_{j=1}^d\frac{(D-j)H+S}{q^j},\qquad
0<L/q\le g<L/(q-1).
$$

Thus $q=\lceil L/g\rceil$, and $D\ge w=\max(2,1+\lfloor S/G\rfloor)$. Since $(DH+S)/(DG-S)$ decreases with $D$ on this range,

$$
q\le Q=1+\left\lfloor\frac{wH+S}{wG-S}\right\rfloor.
$$

We use (2) once more to shorten the interval for $d$. Put $u$ equal to the binary length of $Q$, so $2^8<q<2^u$. Order the binary lengths of $3^a,5^b,p^c$ from smallest to largest. Before processing each length $s$, let $R$ be $64+2u$ plus the sum of the preceding lengths.

* If $s>R$, the entry $q^d$ must precede this fixed power. Otherwise (2) and (3) would bound the power strictly below $2^R$. Ties in binary length cause no issue since a preceding length equal to $s$ already gives $R>s$.
* In that case (2) bounds $q^d<2^R$, so $8d<R$. Applying (2) to the fixed power gives $s\le R+du$. The code therefore retains only $\lceil(s-R)/u\rceil\le d\le\lfloor R/8\rfloor$.
* After processing all three lengths, $d\le\lfloor R/8\rfloor$ always holds with the final $R$, by (2) at $q^d$.

The search also imposes $257^d<2^{1600}$. At an odd prime $r$, $H(r^e)$ is odd exactly for $e\equiv0,1\pmod4$, while $\sigma(r^e)$ is odd exactly for even $e$. We require matching parity of the two products. The code then computes the unique candidate $q$ and tests every odd candidate above $256$ with $q^d<2^{1600}$, including composites. The last equality is checked by clearing $(q-1)^2$ in the two local sums. All calculations are integral.

| $p$ | Triples after (4) | Tuples after size tests | Odd candidates $q>256$ | Exact tests | Equalities |
|---:|---:|---:|---:|---:|---:|
| 7 | 261,038 | 90,707 | 34,045 | 34,045 | 0 |
| 11 | 1,247,374 | 1,484,354 | 608,300 | 608,300 | 0 |
| 13 | 5,286,984 | 9,902,203 | 4,166,963 | 4,166,904 | 0 |
| **Total** | **6,795,396** | **11,477,264** | **4,809,308** | **4,809,249** | **0** |

This completes the proof. Reproduce the [recorded run](verification.txt) using C++17 and GMP with its C++ bindings. OpenMP is optional.

```sh
c++ -O3 -std=c++17 -fopenmp verify.cpp -lgmpxx -lgmp -o /tmp/krizek-large-odd
OMP_NUM_THREADS=6 /tmp/krizek-large-odd
```
