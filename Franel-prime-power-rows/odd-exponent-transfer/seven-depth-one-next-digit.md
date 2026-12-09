# Franel cancellation depths at primes three and seven

Use the normalized aligned block discrepancy \(D_b(z)\) and the literal full-row discrepancy \(\Delta_{a,q}(r)\) from [the first-digit theorem](arbitrary-block-first-digit.md). Write \(a=p^h A,\ p\nmid A,\ Q=q+h\) when studying full rows; only coprime multipliers are needed in the normalized block assertions below.

## Seven: three simple roots at every depth

At \(p=7\), \(C=B_4/12=-1/360\equiv2\bmod7\). The first-digit theorem gives
\[
 7^{-3q}D_b(z)\equiv 5a^3 z(z-1)(z+1)\pmod7 .
\]
Integral restricted-series Hensel lifting gives one simple zero \(\beta_{b,+}\) above \(1\) and one \(\beta_{b,-}\) above \(-1\), and \(D_b(0)=0\) exactly, since each signed odd-length sum at zero equals one. No other zero exists. Dividing out the three linear factors leaves reduction \(5a^3\), a nonzero constant. To justify division, if \(f=\sum c_jz^j\) is integral restricted and \(f(\beta)=0\), the quotient by \(z-\beta\) has coefficient in degree \(i\) equal to \(\sum_{j>i}c_j\beta^{j-1-i}\); these coefficients are integral and tend to zero. Therefore every positive odd literal exponent satisfies
\[
 v_7(D_b(r))=3q+v_7(r)+v_7(r-\beta_{b,+})+v_7(r-\beta_{b,-}).
\]
The original binomial block has the additional valuation \(r\,v_7(\binom{a-1}b)\).

For an arbitrary positive multiplier in a full row, whenever \(r\equiv0\bmod7\) and the [base-seven digit factor from batch 736](arbitrary-block-prime-three-digit.md) is nonzero, one has
\[
 v_7(\Delta_{a,q}(r))=3Q+v_7(r).
\]
Indeed each exact normalized block factors by \(r\), and after division by \(7^{3Q}r\), each unit-weighted block contributes the same nonzero constant \(2A^3\bmod7\) times its top binomial weight. Every nonunit top binomial vanishes at that precision. Lucas's theorem and batch 736 determine exactly when the sum of these weights is nonzero. More generally, the same three-simple-root formula for a single full interpolant holds if all top binomials are units and the sum of the Teichmüller weights is nonzero; in the ordinary \(e=1\) branch its root above one is exactly one by the binomial theorem. One cannot combine nonunit top-binomial weights into a single full interpolation of this type for arbitrary literal exponents.

## Three: exact valuation at the residue zero; both cancellation residues at bottom depth

Let \(p=3\) and put \(s=3Q-1\). For every multiplier and positive odd \(r\equiv0\bmod3\), one has
\[
 v_3(\Delta_{a,q}(r))=s+v_3(r).
\]
Indeed each normalized block vanishes at zero; the derivative of its scaled discrepancy at zero reduces to \(L_b\) from [batch 736](arbitrary-block-prime-three-digit.md). After division by \(3^s r\), all surviving Lucas weights have \(L_b=1\), and their sum is \(2^{A-1}\not\equiv0\bmod3\).

At depth \(q=1\) in any coprime normalized block with \(L_b\ne0\), the leading polynomial is \(z(L_b-z)\), giving two simple Hensel roots exactly as above. At effective depth \(Q=1\) in a full row where every top binomial is a unit (for example \(A=1,2\)), there is an exact formula for every positive odd exponent:
\[
 v_3(\Delta_{A,1}(r))=2+v_3(r)+v_3(r-1).
\]
The full coefficientwise leading polynomial is \(2^{A-1}z(1-z)\). The only branch at three is \(e=1\), so the literal binomial theorem makes its root above one exactly one; the root above zero is again exactly zero. The Hensel factorization proves the stated formula. With nonunit top bins, the \(r\equiv1\bmod3\) case is not covered here. At \(Q\ge2\), the leading polynomial is \(z(1-z)^3\) for the unit-weighted sum, leaving the roots near one unresolved.

## Seven: explicit second digit at depth one

For every \(7\nmid a\), \(0\le b<a\), define the following polynomials modulo seven:
\[
\begin{aligned}
 P_+(a,b)&=a(1+2b+2b^2)+a^2(4+2b+4b^2)+a^3(1+3b)+a^4,\\
 P_-(a,b)&=a(6+5b+5b^2)+a^2(6+6b+4b^2)+a^3(2+3b)+a^4 .
\end{aligned}
\]
At \(q=1\), for \(t\in\mathbb Z_7\), the exact second digit on every cancellation class is
\[
 \frac{D_b(1+7t)}{7^4}\equiv P_+(a,b)+3a^3t,\qquad
 \frac{D_b(-1+7t)}{7^4}\equiv P_-(a,b)+3a^3t,\qquad
 \frac{D_b(7t)}{7^4}\equiv2a^3t\pmod7 .
\]
Hence these values determine the roots modulo 49 and distinguish valuation exactly four from all higher possibilities.

Here is a finite exact certificate for both universal polynomials. At depth one the normalized parent block is 1 and the child principal part at offset \(j\) is
\[
 V_j(a,b)=
 \prod_{u=0}^{b-1}\prod_{t=1}^{6}\left(1-\frac{7a}{7u+t}\right)
 \prod_{t=1}^{j}\left(1-\frac{7a}{7b+t}\right).
\]
For \(s=\pm1\), the exact discrepancy is \(\sum_{j=0}^6(-1)^jV_j^s-(1+63)^{sa}\).
Modulo \(7^5\) this is a polynomial in \(a,b\) of separate degrees at most four with coefficients in \(\mathbb Z_7\). Indeed truncate the log term at powers \(m\le4\) of \(7a/(7u+t)\), then truncate the denominator expansion \((7u+t)^{-m}\) at shift degree \(j\le4-m\). The full-block sum of \(u^j\) over \(0\le u<b\) is a rational polynomial of degree \(j+1\), with denominators prime to seven since \(j\le3\). Each resulting term attached to \(7^{m+j}\) has both parameter degrees at most \(m+j\); truncated exponentiation preserves the same grading bound. Log and exponential tails of degree at least five vanish modulo \(7^5\), since \(k-v_7(k)\ge5\) and \(k-v_7(k!)\ge5\) for \(k\ge5\). The same property for \((1+63)^{sa}\) follows by truncating its binomial series. This proof applies to the displayed rational products even for test grid pairs with \(b\ge a\), without regarding them as normalized actual binomial blocks.

The [exact grid checker](verify-seven-depth-one-next-digit.js) checks \(D_b(s)\equiv7^4P_s(a,b)\pmod{7^5}\) on all 98 cells \(a,b\in\{0,\ldots,6\}\), \(s=\pm1\), directly using modular inverses and products. As distinct residues have unit difference, the univariate Vandermonde matrix is invertible modulo \(7^5\) on any five of the nodes; applying this twice proves the result for the whole polynomial, not just the grid. For \(s=\pm1,0\), expand \(D_b(s+7t)/7^3\) modulo \(7^2\) by Taylor; the derivative modulo seven is \(3a^3\) at \(s=\pm1\) and \(2a^3\) at zero. This proves all three formulas.

One new literal full-row case follows even when the low digit cancels out all the leading data in batch 736. Suppose \(p=7,\ Q=1,\ A\equiv4\bmod7,\ r\equiv3\bmod6,\ r\equiv1\bmod7,\ r>0\). Write \(A=7m+4\). At this cancellation residue the nonunit top-binomial weights vanish from the second digit. The surviving low block residues are \(0,1,2,3\), with low Lucas weights \(1,3^r,3^r,1\equiv 1,6,6,1\bmod7\). The sum of the weights is 0 modulo seven; the sum weighted by \(P_+(4,b)\) is 1. Therefore
\[
 \Delta_{A,1}(r)/7^4\equiv F_m(r)\pmod7.
\]
In particular it has exact valuation four if the higher base-seven digits of \(A-1\) include no 3. If a higher digit is 3, only the lower bound five is obtained here. The \(r\equiv-1\bmod7\) variant instead has zero second digit for this same low-digit pattern.
