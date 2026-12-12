# Four distinct odd prime divisors with largest prime at most 256

*Blake Stone math project · 12 December 2026 · Computer-assisted proof proposal awaiting independent review*

**Theorem.** If $n$ is odd with exactly four distinct prime divisors, all at most $256$, then $\mathrm{A245212}(n)\ne\sigma(n)$. The exponents are arbitrary.

This is the bounded-prime part of the four-odd-prime case of [Krizek’s conjecture](https://oeis.org/A245212). The proof uses the [geometric truncation lemma](../../A245212-two-primes/README.md) and an integer computation reproducible in two modes.

## 1. Which primes matter?

Write $H(n)=\sum_{d\mid n} d\tau(d)$ and $U(n)=n\tau(n)$. We must exclude $H(n)+\sigma(n)=2U(n)$. For each prime power $p^e$ put

$$
s_p=\frac{\sigma(p^e)}{U(p^e)},\qquad
h_p=\frac{H(p^e)}{U(p^e)}=\frac{p-s_p}{p-1}.
$$

The equation is $\prod h_p+\prod s_p=2$ by multiplicativity. At any positive finite exponent $0<s_p<1$. As in the [three-prime proof](../../A245212-three-primes/README.md), separate affinity on the unit cube forces $\prod p/(p-1)>2$. Indeed all corners other than the all-ones corner give products over nonempty subsets, and the singleton products are strictly below two.

The smallest prime must be $3$, as the product for $5,7,11,13$ is below two. The next prime is at most $7$ since $(3/2)(11/10)^3<2$. The third is at most $31$ since $(15/8)(32/31)^2<2$. The checker lists every eligible increasing set $3,j,k,l$ by trial division and the inequality

$$
3jkl>4(j-1)(k-1)(l-1).
$$

It finds 223 sets with $l\le256$. If $l>256$ the same test forces the first three primes to be $3,5,k$ with $k\in\{7,11,13\}$. Indeed $(3/2)(7/6)(11/10)(257/256)<2$ and $(15/8)(17/16)(257/256)<2$. The [large-prime proof](../odd-large/README.md) handles that range.

## 2. A finite exponent bound

Suppose equality holds. Sort the four prime powers increasingly. Initially replace each $s_p$ by $s_p^0=p/((p-1)(e+1))$ and set $h_p^0=(p-s_p^0)/(p-1)$. Restore the exact pairs in sorted order. By the geometric truncation lemma the sum of products at every stage before the last differs from two. Let $v$ be the next power to restore, $V$ the product of already restored powers, $T=\prod(e+1)$ and $B=\prod(p-1)^2$.

The current discrepancy has absolute value at least $1/(TBV)$. A common denominator divides $TBV$ by the displayed local formulas. Each coordinate is at most two and changes by at most $2/v$ on restoring all remaining powers, since $s_p^0-s_p=1/((e+1)(p-1)p^e)$. Telescoping both products bounds the discrepancy by $128/v$. Consequently $v\le KV$ for $K=128TB$. The four successive upper bounds are $K,K^2,K^4,K^8$.

If $W$ is the largest power and $x=\log_2 W$, then $128B\le128(2\cdot6\cdot30\cdot255)^2<2^{40}$. Thus

$$
2^x\le [2^{40}(x+1)^4]^8 .
$$

This fails at $700$ by integer comparison and the ratio of the left to the right side increases for $x\ge700$. Hence every power is strictly less than $2^{700}$.

## 3. Testing the exponents by divisibility

At each prime $p$ choose $t_p$ maximal with $p^{t_p}<2^{30}$. Test directly the tuples in which all four exponents are below threshold. Otherwise select the first prime in increasing order for which $e\ge t_p$. Enumerate the other three exponents over their full allowed ranges, requiring the earlier ones to be below threshold.

Let $m$ be the product of the other three prime powers, $H=H(m)$, $S=\sigma(m)$, $U=U(m)$. Rearranging the original equation gives

$$
[H-(p-1)S]\sigma(p^e)=[pH-2(p-1)U](e+1)p^e.
$$

Since $\sigma(p^e)\equiv1\pmod p$, a necessary condition is $p^{t_p}\mid H-(p-1)S$. The modular test uses products of two residues at most $2^{30}-1$ at a time, with the intermediate reduction shown in the code. Adding the squared modulus before subtraction prevents unsigned underflow, and the total stays below $2^{61}$.

Only 74 triples survive. Let $u=[pH-2(p-1)U]/[H-(p-1)S]$. An equality requires $u=s_p>0$. The checker stops if both numerator and denominator vanish. Otherwise a zero denominator or nonpositive target excludes the tuple. As in the odd triple argument,

$$
e=\left\lfloor\frac{p}{(p-1)u}\right\rfloor-1
$$

because $p/((p-1)s_p)=e+1+(e+1)/(p^{e+1}-1)$. Only 19 recovered exponents lie in range, and each fails the original integer identity.

A second mode reverses the order, sets the threshold using $2^{20}$ and omits the floor formula completely. It checks every remaining exponent $e$ from $t_p$ through the valuation of $H-(p-1)S$ within the proved range. It stops on a zero difference. Both modes share the size bound and local divisor sums.

## 4. Reproduction

[Source](verify.cpp) · [Primary run](verification.txt) · [Alternate run](alternate.txt)

| Stage | Increasing order | Decreasing order |
|---|---:|---:|
| Prime sets | 223 | 223 |
| Direct tests below every threshold | 980,849 | 116,820 |
| Other-exponent triples | 1,574,441,430 | 5,907,503,295 |
| Passed divisibility | 74 | 146,469 |
| Last exponents tested | 19 | 148,079 |
| Equalities | 0 | 0 |

Run these commands with GMP and its C++ bindings. Remove `-fopenmp` for serial execution.

```sh
c++ -O3 -std=c++17 -fopenmp verify.cpp -lgmpxx -lgmp -o /tmp/odd-four
/tmp/odd-four
c++ -O3 -std=c++17 -fopenmp -DALTERNATE verify.cpp -lgmpxx -lgmp -o /tmp/odd-alt
/tmp/odd-alt
```
