# Krizek’s divisor identity for multiples of six with four distinct prime factors

*Blake Stone math project · 12 December 2026 · Computer-assisted proof proposal awaiting independent review*

**Theorem.** For all positive exponents $a,b,c,d$ and primes $5\le p<q$, the integer

$$
n=2^a3^b p^c q^d
$$

satisfies $\mathrm{A245212}(n)\ne\sigma(n)$. Together with the [two-odd-prime theorem](../../A245212-two-primes/README.md), this proves [Krizek’s conjecture](https://oeis.org/A245212) for all multiples of six with at most four distinct prime factors.

The proof uses two finite computations. A short check of rational numbers justifies an exponential size bound. An exact search then rules out every candidate within that bound. The two larger primes and all four exponents are free in the theorem.

## 1. Bounding the smaller unknown prime

Let $U(n)=n\tau(n)$ and $H(n)=\sum_{v\mid n}v\tau(v)$. The equation to exclude is $H(n)+\sigma(n)=2U(n)$. Write

$$
h_r=H(r^e)/U(r^e),\qquad s_r=\sigma(r^e)/U(r^e)
$$

at each prime power $r^e\Vert n$. Then $s_r=(1+r^{-1}+\cdots+r^{-e})/(e+1)$ decreases strictly with $e$, and $h_r=(r-s_r)/(r-1)$ increases strictly. Multiplicativity gives

$$
\prod_r h_r+\prod_r s_r=2. \tag{1}
$$

Set $m=2^a3^b$, and abbreviate $H=H(m)$, $S=\sigma(m)$, $U=U(m)$, $G=2U-H$. Necessarily $G>0$ since every $h_r>1$. Comparing the factors at $(a,b)=(6,1)$ and $(2,8)$ gives

$$
a\le5,\qquad b\le7\text{ if }a\ge2,
$$

because $h_2 h_3>2$ at both pairs.

Suppose first that $a=1$. In the left side of (1), replacing $s_3$ by zero and $h_3$ by $3/2$ strictly increases the value. The increase is

$$
s_3(h_2h_p h_q/2-s_2s_p s_q)>0,
$$

since $h_2=5/4$ and $s_2s_p s_q\le(3/4)(3/5)(4/7)$. Consequently $2<(15/8)(p/(p-1))^2$, so $p\le31$.

Put $C=c+1$, $D=d+1$ throughout. For $a\ge2$ we obtain a different bound on $p$. The last two primes contribute factors $h_p h_q>1$ and $s_p s_q>1/(CD)$, so $CD>S/G$. Let

$$
w=\max(4,1+\lfloor S/G\rfloor).
$$

Then $CD\ge w$ and $H+S/w<2U$. Since both $h_r$ and $(e+1)s_r$ are bounded by $r/(r-1)$,

$$
2U\le (H+S/w)\left(\frac{p}{p-1}\right)^2.
$$

Subtracting $H+S/w$ and using $2+1/(p-1)\le9/4$ gives the convenient bound

$$
p\le 1+\frac{5Uw}{wG-S}. \tag{2}
$$

For $2\le a\le5$, $1\le b\le7$, $G>0$, the largest floor of (2) is $9967$. The [verifier](verify.cpp) computes these bounds and aborts if any exceeds $10000$.

## 2. Excluding an intermediate equality

We adapt the [geometric truncation lemma](../../A245212-two-primes/README.md) and the [argument for an initial prime](../../A245212-two-primes/fixed-support-size.md). At $r^e$, the **truncated** pair replaces the exact normalized pair by

$$
s_r^0=\frac{r}{(r-1)(e+1)},\qquad
h_r^0=\frac{r-s_r^0}{r-1}.
$$

An **initial** pair is $(h_r,s_r)=(1,1/(e+1))$. Keep the pair at $2$ exact. Sort the four entries

$$
3^b,\quad p^c,\quad q,\quad q^d
$$

in increasing order, with the base $q$ preceding its power in a tie. The pairs at $3,p$ start truncated and become exact when the corresponding entries are reached. The pair at $q$ starts initial, becomes truncated at the base entry, then exact at the power entry.

We claim that no stage before the last can satisfy (1) if the exact equation holds. Once the base $q$ has been reached, this is precisely the geometric truncation lemma. Before then, restoring $q$ from its initial pair strictly increases both products. If neither $3$ nor $p$ is truncated, the claim follows immediately. Otherwise equality at the intermediate stage would require the restoration of the truncated pairs alone to **decrease** the sum.

Here is the sign check. Write $\lambda_r=h_r/s_r$ at the current stage. At a truncated prime $i$, restoring the pair changes $s_i$ by $-i^{-e_i}/((e_i+1)(i-1))$ and $h_i$ by the opposite amount divided by $i-1$. Thus a negative first-order contribution requires $\prod_{r\ne i}\lambda_r<i-1$. Both cross terms when restoring two primes are positive. The prime $3$ cannot contribute negatively since $\lambda_2\ge5/3$, $\lambda_q=D\ge2$ and $\lambda_p\ge1$. Thus $p$ must be truncated with

$$
\lambda_2\lambda_3 D<p-1=P . \tag{3}
$$

If $3$ is also truncated, the unnormalized equation obtained by multiplying (1) by $(a+1)(b+1)CD$ has left side with numerator divisible by $p$ and denominator coprime to $p$. Indeed the truncated factors at $p$ supply the numerator factor, and the only prime divisors of the denominators divide $2P$. Hence $p\mid C$, because (3) implies $a+1,b+1,D<p$ using $\lambda_2\ge a$, $\lambda_3\ge b$. Divide the total change by the current product of the $s_r$. The contribution from $3$ is

$$
(\lambda_2\lambda_p D/2-1)3^{-(b+1)}>3^{-(b+1)}
$$

since $\lambda_p=C-1/P\ge p-1/P$. The contribution from $p$ exceeds $-p^{-C}$, and both cross terms are positive. As $b+1<p\le C$, the sum increases, a contradiction.

It remains to consider $3$ exact and $p$ truncated. Substitution into (1) gives

$$
C=\frac{p(PS-DH)}{DP(2UP-pH)}. \tag{4}
$$

By (3), $PS-DH>0$, so $2UP-pH$ must also be positive. For each admissible $a,b,p$ with this positive denominator factor we test every integer $D\ge2$ satisfying $DH<PS$. The search is finite **before** any size bound on the powers is used. For $a\ge2$, we already have $b\le7$. For $a=1$, condition (3) gives $2b<P\le30$, so $b<15$. The program runs this test inside the later, wider loop over $b$. None of the $355{,}267$ fractions (4) is an integer at least two. This proves the claim.

## 3. A uniform size bound

Let $B=b+1$, $t=a+1$, $T=tBCD$, and $K=128T\,2^a\,4P^2$. Give the base entry $q$ weight two and the other entries weight one. At a stage with next entry $v$, let $V$ denote the product of the already reached entries raised to their weights.

The absolute discrepancy in (1) at the current stage is at least $1/(T\,2^a\,4P^2 V)$ by Section 2. To see the denominator bound, remove the local factor $1/(e+1)$ from each pair. The remaining denominators divide $1$ initially, $(r-1)^2$ when truncated and $r^e$ when exact. In particular the factor $(q-1)^2$ can be bounded in size by $q^2$ after reaching $q$.

All normalized coordinates are at most two, and each differs from its exact value by at most $2/v$. This follows from the displayed tail errors in Section 2 and the geometric series at an initial prime. Telescoping the two products of four factors gives a total discrepancy of at most $128/v$. Hence $v\le K V$.

The successive exponents of $K$ in this bound start at one and are multiplied by $1+j$ after reaching an entry of weight $j$. Since $q$ precedes $q^d$, the final bound is $K^{12}$. Write $W=\max(3^b,p^c,q^d)$ and $\ell=\log_2 W$. Then $B,C,D\le\ell+1$. Using $a\le5$ and $P<10000$ yields

$$
2^\ell\le K^{12}\le [2^{44}(\ell+1)^3]^{12}.
$$

At $\ell=900$ the reverse strict inequality holds by integer comparison, and $2^\ell/(\ell+1)^{36}$ increases thereafter. Thus

$$
\max(3^b,p^c,q^d)<2^{900}. \tag{5}
$$

## 4. Exact enumeration

The program enumerates $a,b,p$ under Section 1 and (5), then $c,d\ge1$ subject to $p^c<2^{900}$ and $(p+2)^d<2^{900}$. For each $c$, put

$$
A=H(m)H(p^c),\qquad J=S\sigma(p^c),\qquad M=2U C p^c .
$$

Once $A\ge M$ the current and all larger $c$ are impossible by monotonicity of $h_p$. The parity test uses that $H(r^e)$ at an odd prime is odd precisely for $e\equiv0,1\pmod4$, while $\sigma(r^e)$ is odd precisely for even $e$. The products at $2$ are odd, so the two odd-part products must have matching parity.

For the remaining tuples put $g=D(M-A)-J$. Expanding (1) in powers of $1/q$ gives $g=\sum_{i=1}^d ((D-i)A+J)/q^i$. Thus $g>0$ and

$$
\frac{dA+J}{q}\le g<\frac{dA+J}{q-1},\qquad
q=\left\lceil\frac{dA+J}{g}\right\rceil.
$$

The program keeps all odd candidates exceeding $p$, including composites. It rejects $q^d\ge2^{900}$, first using $d\lfloor\log_2q\rfloor$ as a lower bound on the binary logarithm. The final equality is checked after clearing $(q-1)^2$ in the formulas for $H(q^d)$ and $\sigma(q^d)$.

| Stage | Count |
|---|---:|
| Triples $(a,b,p)$ | 7,112 |
| Intermediate fractions tested | 355,267 |
| Integral values $C\ge2$ in (4) | 0 |
| Tuples $(a,b,p,c,d)$ | 130,245,309 |
| Odd candidates $q>p$ | 33,029,085 |
| Exact tests with $q^d<2^{900}$ | 24,714,453 |
| Equalities | **0** |

This completes the proof. To reproduce the [recorded output](verification.txt), use C++17 and GMP with its C++ bindings. OpenMP is optional.

```sh
c++ -O3 -std=c++17 -fopenmp verify.cpp -lgmpxx -lgmp -o /tmp/krizek-six
OMP_NUM_THREADS=6 /tmp/krizek-six
```
