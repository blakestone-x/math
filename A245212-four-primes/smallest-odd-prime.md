# The smallest odd prime in the remaining four-prime case

*Blake Stone math project · 12 December 2026 · Proof proposal for review*

Suppose a counterexample to [Krizek’s conjecture](https://oeis.org/A245212) has the form left by the [four-prime supplement](README.md),

$$
n=2^a m,\qquad m=p^b q^c r^d,\qquad a\ge2,\quad b,c,d\ge1,\qquad 5\le p<q<r
$$

with $p,q,r$ prime. Then

$$
\boxed{\quad \frac a2\le\frac{ab}{b+1}<p\le 3a-1.\quad}
$$

For example, $a=2$ forces $p=5$, and $a=3$ leaves $p=5,7$. The proof uses only the form of $n$ and the identity, independently of any computational exclusions.

## The exact relation

Write $H(v)=\sum_{t\mid v}t\tau(t)$ and $U(v)=v\tau(v)$, where $\tau$ counts divisors and $\sigma$ sums them. All three functions are multiplicative. Put $A=a+1$ and $\delta=(1-2^{-A})/A$. At the power of two the ratios $\sigma/U$ and $H/U$ are $2\delta$ and $2-2\delta$, respectively. So the equation $H(n)+\sigma(n)=2U(n)$ becomes

$$
H(m)-U(m)=\delta\big(H(m)-\sigma(m)\big). \tag{1}
$$

In particular, writing $\nu_2$ for the exponent of two, any surviving tuple must pass both tests

$$
\nu_2(H(m)-\sigma(m))=A+\nu_2(A)+\nu_2(H(m)-U(m)).
$$

$$
\frac{2^A-1}{\gcd(A,2^A-1)}\mid H(m)-U(m).
$$

Indeed, multiply (1) by $2^A A$ and use that $2^A-1$ is odd. Both differences are positive since $m>1$.

## Lower bound

Equation (1) implies $H(m)-U(m)<H(m)/A$. Rearranging and keeping the single proper divisor $m/p$ gives

$$
\frac{1}{a}>\frac{H(m)-U(m)}{U(m)}
\ge\frac{(m/p)\tau(m/p)}{m\tau(m)}
=\frac{b}{p(b+1)}.
$$

This proves the lower bound. The same argument works for each odd prime and its corresponding exponent.

## Upper bound

For $i^e$ exactly dividing $m$, put $s_i=\sigma(i^e)/U(i^e)$, so $0<s_i<1$ and $H(i^e)/U(i^e)=(i-s_i)/(i-1)$ by telescoping. The function

$$
F(s)=(1-\delta)\prod_{i=p,q,r}\frac{i-s_i}{i-1}+\delta\prod_{i=p,q,r}s_i
$$

is affine in each coordinate separately. At the actual interior point its value is one by (1). At the all-ones corner it is one. At every other corner it is at most the all-zero value, with strict inequality at corners having just one zero. Since all corners receive positive weights in the interpolation, the all-zero value must exceed one. Thus

$$
\delta<1-(1-1/p)(1-1/q)(1-1/r). \tag{2}
$$

When $a=2$, taking $p\ge7$ gives a right side at most $281/1001$ from $(7,11,13)$, less than $7/24=\delta$. Hence $p=5$.

Let $a\ge3$. Since $q\ge p+2$ and $r\ge p+4$, the right side of (2) is at most

$$
\frac{3p^2+9p+3}{p(p+2)(p+4)}<\frac3{p+2}.
$$

It follows that $p+2<3/\delta=3A+3A/(2^A-1)<3A+1$, since $2^A-1>3A$ for $A\ge4$. Integrality gives $p\le3a+1$.

If $p=3a+1$, then $p+2$ is divisible by three. Now $q\ge p+4$ and $r\ge p+6$. This improves the upper estimate in (2) to

$$
\frac{3p^2+17p+15}{p(p+4)(p+6)}<\frac3{p+3},
$$

where the last comparison reduces to $4p^2+6p-45>0$. Consequently $p+3\le3A$, excluding $p=3a+1$. Finally $3a$ is composite. This gives $p\le3a-1$.

The bounds restrict the smallest odd prime for each $a$. Better control of $a$ or on the two larger primes is still needed to make a complete search practical.
