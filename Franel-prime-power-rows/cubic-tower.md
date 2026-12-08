# An optimal cubic supercongruence for the corrected Franel tower

For \(N\ge1\) and nonnegative integer \(r\), define
\[
 T_N(r)=\sum_{j=0}^{N-1}\left((-1)^j\binom{N-1}j\right)^r,\qquad
 D_N(r)=\frac{1-rN}{N}\,T_N(r).
\]
Thus \(T_N(r)\) is the ordinary shifted Franel sum for even \(r\), and the alternating one for odd \(r\).

**Theorem.** If \(p\ge5\) is prime, \(p\nmid a\), \(a\ge1\) and \(q\ge1\), then for every integer \(r\ge0\),
\[
       D_{ap^q}(r)-D_{ap^{q-1}}(r)\in p^{3q}\mathbb Z_p .
\]
There is no upper bound on \(a\). If \(1\le a<p\), fix any residue class \(0\le e<p-1\) and put \(r=e+(p-1)t\). The difference is divisible by \(p^{3q}\) **coefficientwise** in the restricted power-series ring \(\mathbb Z_p\langle t\rangle\). In the normalization \(L_q=aD_{ap^q}\) this proves the cubic-strength step conjectured after the [earlier tower theorem](https://github.com/blakestone-x/math/blob/e8a0ef1649dd68880350a6f586d49c705130a614/Franel-prime-power-rows/analytic-tower.md). The limit satisfies \(L_\infty\equiv L_q\bmod p^{3(q+1)}\); in the nine three-root classes in that note the two nonzero roots agree with their limiting roots modulo \(p^{3q+1}\), by division by \(p^2\) and simple-root lifting. The cubic exponent cannot be improved uniformly (already \(p=5,a=1,r=2\) is sharp at every level).

## 1. An exact reflection identity that eliminates the linear term

Set \(b_k=(-1)^{k-1}\binom{N-1}{k-1}\), \(w_k=b_k^r\) for \(1\le k\le N\). If \(r\) is odd and \(N\) is even, reflection gives \(T_N(r)=0\) and the same holds one level lower. In every other case \(w_N=1\) and \(w_{N-k}=w_{k+1}\) for \(1\le k<N\). Abel summation gives
\[
 D_N=(1-r)w_N+
 \sum_{k=1}^{N-1}\left[\frac{k}{N}(w_k-w_{k+1})-r w_k\right].
\]
Average the summands at \(k\) and \(N-k\). Their average is
\[
 E_N(k)=\tfrac12\left[\left(\frac{2k}N-1\right)(w_k-w_{k+1})
                    -r(w_k+w_{k+1})\right],\qquad
 D_N=1-r+\sum_{1\le k<N}E_N(k).
\]
Since \(b_{k+1}/b_k=1-N/k\), writing \(y=N/k\) gives \(E_N(k)=w_k g_r(y)\), where
\[
 g_r(y)=\tfrac12[(2/y-1)(1-(1-y)^r)-r(1+(1-y)^r)] .
\]
Both its constant and linear terms vanish. When \(v_p(y)=d>0\),
\[
 g_r(y)\equiv -\frac{r(r-1)(r+1)}{12}\,y^2\pmod{p^{3d}},\qquad
 g_r(y)\in p^{2d}\mathbb Z_p. \tag{1}
\]
This is the two-order cancellation needed below. For integer \(r\) it follows directly by binomial expansion. It also holds coefficientwise for the analytic variable \(r=e+(p-1)t\): the coefficient of \(y^m\) in the expansion has denominator dividing \(2(m+1)!\), and for \(m\ge3,\ p\ge5\) one has \(md-v_p((m+1)!)\ge3d\) (for \(m=3\) the factorial is a unit; for \(m\ge4\) use \(v_p((m+1)!)\le m/4\)). The coefficient valuations tend uniformly to infinity.

## 2. Prefix divisibility on the units

For a multiple \(K\) of \(p^s,\ s\ge1\), let \(H_j(K)=\sum_{0<i<K,\ p\nmid i}i^{-j}\). Complete reduced residue blocks show \(H_2(K)\equiv0\bmod p^s\): multiplication by 2 permutes the unit residues modulo \(p^s\), and \(2^2-1=3\) is a unit. Pairing \(i\) with \(K-i\) then gives
\[
 2H_1(K)\equiv-K H_2(K)\equiv0\pmod{p^{2s}}. \tag{2}
\]
Take \(N=ap^q\) and \(k\) divisible by \(p\), and let \(s=v_p(k)\). Denote the corresponding weights at level \(N/p\) by primes. The two binomial anchors have the same scaling ratio
\[
 R_k=\frac{b_k}{b'_{k/p}}
 =\prod_{\substack{1\le i<k\\p\nmid i}} (1-N/i)
 =\frac{b_{k+1}}{b'_{k/p+1}},
\]
where the last equality uses the common quotient \(1-N/k\). This follows from the product formula for the signed \(b_k\), deleting the indices divisible by \(p\). In the product, the linear term has valuation at least \(q+2s\) by (2); the quadratic term has valuation at least \(2q+s\) because \(\sum_{i<j}1/(ij)=(H_1^2-H_2)/2\). All higher terms are in \(p^{3q}\). Thus
\[
 R_k\equiv1\pmod {p^{q+2\min(s,q)}}. \tag{3}
\]

## 3. Compare the retained and omitted indices

At a retained index (\(p\mid k\)), \(E_N(k)=R_k^r E_{N/p}(k/p)\) exactly. If \(s<q\), (1) gives \(E_{N/p}(k/p)\in p^{2(q-s)}\mathbb Z_p\), since \(w'_{k/p}\) is integral and the ratio \(y=N/k\) is unchanged. Equation (3) gives the remaining \(q+2s\) powers of \(p\). If \(s\ge q\), use the displayed symmetric formula for \(E\): \(k/N\) is integral and all weights are integral, even when some binomial coefficients are nonunits. Now (3) already gives \(3q\) powers. In both cases the summand difference vanishes modulo \(p^{3q}\).

At an omitted index (\(p\nmid k\)), (1) reduces the total contribution modulo \(p^{3q}\) to
\[
 -\frac{r(r-1)(r+1)}{12}N^2
 \sum_{\substack{1\le k<N\\p\nmid k}}\frac{w_k}{k^2}.
\]
The weighted sum lies in \(p^q\). Indeed let \(B_i=\sum_{1\le k\le i,\ p\nmid k} k^{-2}\). If \(v_p(i)=s>0\) then \(B_i=H_2(i)\in p^s\), and \(B_{N-1}=H_2(N)\in p^q\). For \(s<q\) the relation \(w_{i+1}=(1-N/i)^r w_i\) gives \(w_{i+1}-w_i\in p^{q-s}\); for \(s\ge q\) the difference is still integral. Abel summation expresses the weighted sum as \(B_{N-1}w_{N-1}+\sum_{i=1}^{N-2} B_i(w_i-w_{i+1})\), and every term is in \(p^q\). This completes the fixed-integer proof.

## 4. Analytic exponent classes

For \(a<p\) all \(b_k\) are units by Lucas' theorem. Write \(b^r=b^e(b^{p-1})^t\), with the last term expanded by the principal-unit binomial series. This is in \(\mathbb Z_p\langle t\rangle\). For a principal unit \(u\equiv1\bmod p^h,\ h\ge1\), its \(r\)-power is \(1\bmod p^h\) coefficientwise by the same expansion. Multiplication of these unit powers respects products. Reflection holds with parity \(e\), the exact Abel identities extend from nonnegative integral \(t\) by analytic uniqueness, and (1), (3) and the weighted-sum proof now hold coefficientwise. The symmetric formula gives an integral expression for \(D_N\) at retained indices with \(s\ge q\); elsewhere integrality follows from (1). At level zero \(N=a\) is a unit. Completeness gives the stated limit. We do not claim full analytic interpolation on nonunit rows when \(a\ge p\).

## Checks and context

The [standalone checker](verify_cubic_tower.js) tests 1,044 full-row integer-exponent steps, including 348 cases with \(a\ge p\), independently checks 1,218 coefficients on 132 exponent classes, and tests equality of valuations in four levels of the \(p=5,r=2\) example. The computations expand literal binomial rows, not the reflection proof.

[Shen and Cai](https://doi.org/10.7169/facm/1694) treat related fixed-row congruences; [Lengyel](https://www.mathstat.dal.ca/FQ/Papers1/55-5/Lengyel.pdf) treats related unshifted/lacunary sums and Jacobsthal-type scaling. A closely related method appears in [Bajaj's meander-tower note](https://github.com/rbajaj5/a183068-supercongruence/blob/main/related-results/MeanderAdjacentBinomialTowers.md): reflection, double-order cancellation, retained-index scaling and reciprocal-square sums are used there for a different family. Here the reflection is for the corrected signed Franel sum and the result includes coefficientwise interpolation of the exponent. The \(r=2\) specialization is classical binomial scaling by Vandermonde. This is a research draft; no literature priority or external refereeing is claimed.


Companions: [sharp increments at exponent two](tower-sharpness.md), [integer-exponent ternary cases and sharp failure](ternary-tower.md).
