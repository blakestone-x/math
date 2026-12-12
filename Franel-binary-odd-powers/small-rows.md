# Completing the small binary Franel rows

The [crossover theorem](crossover.md) remains valid at \(q=3,4\). Thus it applies at every \(q\ge3\). At \(q=1,2\) the valuations are constant, respectively 1 and 3 for every positive odd exponent.

Let \(n=2^q-1\), \(r=1+2^m u\ge3\), with \(u\) odd. Write \(b_k=\binom nk\), \(L_k=\log(b_k^2)\), and \(B_j=\sum_k b_k L_k^j\). As in the crossover proof, the sum is
\[
 S_n(r)=2^n+\sum_{j\ge1}\frac{2^{j(m-1)}B_j}{j!}u^j.
\]
All \(L_k\) are divisible by 8. Reflection \(k\leftrightarrow n-k\) contributes an extra factor of 2 to \(B_j\) because \(n\) is odd. Thus the degree-\(j\) coefficient has valuation at least \(1+j(m+2)-v_2(j!)\ge j(m+1)+2\).

The following moments are exact modulo \(2^{16}\):

| \(q\) | \(B_1\) | \(B_2\) | \(B_3\) | \(B_4\) |
|---:|---:|---:|---:|---:|
| 3 | 48256 | 45568 | 22528 | 0 |
| 4 | 44032 | 28672 | 0 | 0 |

To reproduce these residues, take \(x=b_k^2-1\) and compute \(x-x^2/2+x^3/3-x^4/4+x^5/5\) modulo \(2^{16}\), exactly dividing out powers of 2 and inverting odd denominators. The omitted terms have \(v_2(x^j/j)\ge 3j-v_2(j)\ge17\) for \(j\ge6\). The [standalone checker](verify_small_rows.js) computes the moments directly and checks the root residues against the original binomial sums.

- At \(q=3\), the constant has valuation 7, the linear coefficient has valuation \(m+6\), and the quadratic has valuation \(2m+6\ge8\). All coefficients of higher degree have valuation at least 8 by the paired bound. Thus the constant wins for \(m\ge2\). At \(m=1\) the constant and linear terms tie.
- At \(q=4\), the constant has valuation 15, the linear coefficient has valuation \(m+9\), and the quadratic has valuation \(2m+9>\min(15,m+9)\). The cubic and quartic are bounded below by \(3(m-1)+15\) and \(4(m-1)+13\) respectively, both strictly above \(\min(15,m+9)\). For \(j\ge5\) the paired lower bound is at least \(5(m+1)+2>\min(15,m+9)\). The only tie occurs at \(m=6\).

At each tie divide by \(2^n\): the normalized series has constant 1, odd linear coefficient, and even higher coefficients tending to zero. The same contraction and difference quotient as in the [crossover theorem](crossover.md) give a unique odd root \(\alpha_q\) and valuation \(n+v_2(u-\alpha_q)\). Modular lifting gives \(\alpha_3\equiv253\pmod{4096}\) and \(\alpha_4\equiv3069\pmod{4096}\).

For \(q=1\) the sum is 2. At \(q=2\) it is \(2(1+3^r)\); for odd \(r\), \(3^r\equiv3\pmod8\), so its valuation is 3. This completes the binary rows \(2^q-1\) for all \(q\ge1\); it does not address odd primes.
