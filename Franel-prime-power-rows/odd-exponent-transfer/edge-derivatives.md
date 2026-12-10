# Exact valuations of the square and cube signed Franel edge strips

Fix odd multiplier \(3\le a<p\), odd prime \(p\), child width \(P=p^q,\ q\ge1\), parent width \(U=P/p\), and signed local parity \(e-m\) odd. Let \(H_T\) be the full **unnormalized** signed numerator of width \(T\), as in [the prime-product sieve](quadratic-prime-region.md). Interior symmetric block phases may be nonreal, but the first and last are 1.

For an odd prime \((a-1)P<\ell<aP\), put \(d=aP-1-\ell\), an odd integer \(1\le d<P\). Then
* at \(m=2\), \(H_P\in\ell\mathcal O\setminus\ell^2\mathcal O\);
* at \(m=3\), the same holds whenever \(\ell>3d+1\), automatic for \(a\ge5\).

In fact the normalized first residue \(H_P/\ell\bmod\ell\) is a **rational nonzero scalar** in the cyclotomic integer ring \(\mathcal O\), so \(H_P\ne0\) at any such width, independent of all the interior phases. This statement is not a valuation normalized relative to a ramified number field.

**At all depths, including depth one**, for either \(m=2,3\), the signed transfer cannot vanish if \(D=\prod_{(a-1)P<\ell<aP}\ell>2^{m(aU-1)}\) and at least one such \(\ell\) meets the corresponding residue condition above. As a consequence, given any \(\epsilon>0\), at every sufficiently large prime \(p\), uniformly for all \(a\) with \(p\ge a^{17/13+\epsilon}\) and every \(q\ge1\), there is no signed root at 2 or 3. This is a subquadratic large-prime exclusion at depth one and does not assume real phases there. It is not a result about every higher exponent.

## The residue is the derivative of an odd-row sum

The only indices with \(\ell\nmid\binom{\ell+d}{k}\) are \(0,\ldots,d\) and their reflections; this is the one-digit Lucas computation. Since \(m\ge2\), the other terms vanish modulo \(\ell^2\). Reflection preserves the local alternating sign because \(P\) is odd. Thus
\[
 H_P\equiv2F_{d,m}(\ell)\equiv2\ell F_{d,m}'(0)\pmod{\ell^2},
 \quad F_{d,m}(X)=\sum_{k=0}^d(-1)^k\binom{X+d}{k}^m .
\]
These polynomials have denominators prime to \(\ell\), and \(F_{d,m}(0)=0\) by odd-row reflection.

For squares, put \(S(X)=[z^d](1+z)^d(1-z)^{d+X}\); differentiating one of the two equal binomial factors at 0 gives \(F_{d,2}'(0)=2S'(0)\). Using \((1-z^2)^d\log(1-z)\) and then reflecting \(j\leftrightarrow d-j\),
\[
 F_{d,2}'(0)=-2\sum_{j=0}^{(d-1)/2}\frac{(-1)^j\binom dj}{d-2j}
 =-\sum_{j=0}^d\frac{(-1)^j\binom dj}{d-2j}
 =\frac{d!}{2\prod_{j=0}^d(j-d/2)} .
\]
The last identity is partial fractions of \(d!/[x(x+1)\cdots(x+d)]\) at \(x=-d/2\). Its numerator and denominator are \(\ell\)-units because \(\ell>d\) is odd.

For cubes write \(d=2r+1\). The exact derivative is
\[
 F_{d,3}'(0)=(-1)^{r+1}
 \frac{r!(6r+4)!(r+1)!^2}{(3r+2)!(2r+2)!^2(2r+1)!}. \tag{1}
\]
Indeed the full sum of \((-1)^k\binom vk^3\) through infinity is \({}_3F_2(-v,-v,-v;1,1;1)\). For real \(v=d+X,\ 0<X<1/2\), [Dixon's well-poised summation, DLMF 16.4.4](https://dlmf.nist.gov/16.4.E4) evaluates it as
\[
 \frac{\Gamma(1-v/2)\Gamma(1+3v/2)}
      {\Gamma(1-v)\Gamma(1+v/2)^2\Gamma(1+v)}.
\]
The omitted \(k>d\) tail is \(O_d(X^3)\): the \(k=d+1\) binomial is \(O_d(X)\), and each further absolute binomial ratio is at most \((k-d-1)/k\), giving \(O_d(X)/\binom{k}{d+1}\). Thus its right derivative at zero is zero. The simple zero of \(1/\Gamma(1-v)\) has derivative \((-1)^d(d-1)!\) there, and the half-integer factorial formulas in the other gamma factors give (1). In particular all possible numerator or denominator prime factors are at most \(6r+4=3d+1\). For \(a\ge5\) our prime satisfies \(\ell>4P>3d+1\). At \(a=3\) the individual prime criterion is retained, and the [complete multiplier-three result](three-rational-complete-785.md) already covers all parameters.

## Product and asymptotic consequences

At a transfer root \(H_P=2^{ma(P-U)}H_U\). The \(D\)-divisibility and norm argument in [the prime-product proof](quadratic-prime-region.md) show that the displayed strict bound forces \(H_P=H_U=0\), contradicting the nonzero derivative residue. In particular no separate-vanishing or real-phase theorem is needed for this implication.

For \(b=17/13+\epsilon\) let \(p\ge a^b\). Set \(x=(a-1)P\). Then \(x<P^{1+1/b}\), and \(b/(b+1)>17/30\). The short-interval prime count of [Guth and Maynard, Corollary 1.3](https://arxiv.org/html/2405.20552v2) implies \(\log D\ge(1-o_\epsilon(1))P\), uniformly as \(p\to\infty\). In detail take \(17/30<\rho<\min(0.98,b/(b+1))\), partition the interval of length \(P\) into \(\lfloor P/x^\rho\rfloor\) equal pieces, and apply the corollary on each; their lengths lie between \(x^\rho\) and \(2x^\rho\), uniformly in its allowed range. Now \(p/a\ge p^{1-1/b}\to\infty\), so for either fixed \(m\), \(m(aU-1)\log2=o(P)\). The product inequality holds. For \(a=3\) use the earlier theorem; otherwise every \(\ell\) is admissible even for cubes. The resulting power cutoff is asymptotic, not an explicit small-prime claim.

[Independent exact derivative and row regressions](verify-edge-derivatives.cjs) / [output](edge-derivatives.out).