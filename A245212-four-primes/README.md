# Krizek’s divisor identity with four distinct primes

*Blake Stone math project · 12 December 2026 · Computer-assisted proof proposal awaiting independent review*

[Combined manuscript](proof.pdf) · [TeX source](proof.tex) · [Three-prime theorem](../A245212-three-primes/proof.pdf) · [Original problem](https://oeis.org/A245212)

**Proposed theorem.** Let $n$ have at most four distinct prime divisors. If $4\nmid n$ or $3\mid n$, then $\mathrm{A245212}(n)=\sigma(n)$ exactly when $n$ is a power of two. All prime bases and exponents may vary.

A counterexample with four distinct primes must therefore have the form

$$
2^a p^b q^c r^d,\qquad a\ge2,\quad b,c,d\ge1,\quad 5\le p<q<r.
$$

A [further argument](smallest-odd-prime.md) restricts the smallest odd prime to $ab/(b+1)<p\le3a-1$. In particular, $a=2$ forces $p=5$.

The [small-exponent follow-up](../A245212-small-dyadic/README.md) now excludes $2\le a\le9$ without bounds on the odd primes or their exponents. This leaves $a\ge10$ and the general problem with more prime divisors unresolved. The [classifications for up to three distinct primes](../A245212-three-primes/README.md) include the powers of two, with $1=2^0$.

| Exactly four distinct primes | Proof | Reproducible checks |
|---|---|---|
| Odd, largest prime at most 256 | [Finite prime sets and modular divisibility](odd-small/README.md) | [223 prime sets](odd-small/verification.txt) · [Reverse-order test](odd-small/alternate.txt) |
| Odd, largest prime above 256 | [Three possible initial triples](odd-large/README.md) | [4,809,249 final tests](odd-large/verification.txt) |
| Divisible by six | [Two unrestricted larger primes](six/README.md) | [24,714,453 final tests](six/verification.txt) |
| Twice an odd number coprime to three | Argument below | No computational search required |

## The remaining case with a single factor of two

Suppose $n=2p^bq^cr^d$ with $5\le p<q<r$ primes and $b,c,d\ge1$. Put $H(n)=\sum_{v\mid n}v\tau(v)$ and $U(n)=n\tau(n)$. At each prime power $i^e$ write

$$
s_i=\frac{\sigma(i^e)}{U(i^e)},\qquad h_i=\frac{H(i^e)}{U(i^e)}=\frac{i-s_i}{i-1}.
$$

We have $h_2=5/4$ and $s_2=3/4$. The equation is

$$
\frac54 h_p h_q h_r+\frac34 s_p s_q s_r=2.
$$

View the left side as a separately affine function on the three-dimensional unit cube. Each actual $s_i$ is strictly between zero and one. At the all-ones corner the value is two. At any other corner it is at most

$$
A=\frac54\frac{p}{p-1}\frac{q}{q-1}\frac{r}{r-1},
$$

and some corners are strictly below two. Thus $A>2$ is necessary. The triple $(5,7,13)$ gives $2275/1152<2$ and dominates every triple other than $(5,7,11)$. The latter gives $A=385/192$.

Fix any one actual $s_i$, keeping the other two variables free. Their all-ones corner now has value $(5/4)h_i+(3/4)s_i<2$ because $i\ge5$ and $s_i<1$. The other three corners give at most $A(1-s_i/i)$. Consequently equality requires

$$
\frac{1}{i(e+1)}<\frac{s_i}{i}<1-\frac{2}{A}=\frac1{385}.
$$

Here the first inequality uses $\sigma(i^e)>i^e$. Since $i\le11$ this implies $e+1>35$, hence **all three odd exponents are at least 35**.

## A contradictory upper bound on the smallest power

Keep the pair at two exact. Start with all three odd pairs truncated, meaning $s_i^0=i/((i-1)(e+1))$ and $h_i^0=(i-s_i^0)/(i-1)$. Restore the exact pairs in order of increasing prime power. The [noncancellation lemma](../A245212-two-primes/README.md) implies that no stage before the last can satisfy the equation if the exact equation holds.

With $T=2(b+1)(c+1)(d+1)$ and $V$ the product of restored odd powers, a common denominator at each stage divides $2T(4\cdot6\cdot10)^2 V$. For the next power $v$, each coordinate differs from its exact value by at most $2/v$ and is at most two. Thus the nonzero discrepancy has absolute value at most $128/v$ by telescoping the two products. It follows that $v\le KV$ with

$$
K=128\cdot2T(4\cdot6\cdot10)^2<2^{25}(x+1)^3,
\qquad x=\log_2\max(5^b,7^c,11^d).
$$

The successive bounds on the three powers are $K,K^2,K^4$. Hence $2^x<[2^{25}(x+1)^3]^4$. This fails at $x=260$ and the ratio of the two sides increases thereafter. So $x<260$, giving $K<2^{50}$. But the smallest odd prime power is at least $5^{35}>2^{50}$. This contradiction completes the case.

The computer-assisted parts rely on the same noncancellation lemma, so reviewing that lemma is a priority. Independent re-execution of finite programs supports the tabulated counts. Formal certification and external review remain outstanding.
