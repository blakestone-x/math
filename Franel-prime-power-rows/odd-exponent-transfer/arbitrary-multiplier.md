# Arbitrary multipliers in the cubic-precision odd Franel transfer

Let \(p\ge5\) be prime, \(a\ge1,\ q\ge1\), put \(P=p^q\), \(U=P/p\),
and \(h=v_p(a)\). For an odd positive integer \(r\), define
\[
 S_{q,b}(r)=\sum_{j=0}^{P-1}\binom{aP-1}{bP+j}^{r},\qquad
 S_{q-1,b}(r)=\sum_{j=0}^{U-1}\binom{aU-1}{bU+j}^{r}
 \quad(0\le b<a).
\]
Then
\[
 S_{q,b}(r)-2^{ar(P-U)}S_{q-1,b}(r)
 \equiv0\pmod{p^{3q+h+r\,v_p(\binom{a-1}b)}}.
\]
Without restricting to individual \(P\)-blocks, the full row satisfies the
transfer modulo \(p^{3(q+h)}\). In particular there is no small-multiplier
or binomial-unit hypothesis on the literal odd-power congruence.

**Proof.** In the product
\(\binom{aP-1}k=(-1)^k\prod_{1\le t\le k}(1-aP/t)\), the factors at
multiples of \(P\) at \(k=bP+j\) contribute exactly
\((-1)^b\binom{a-1}b\). All other factors are principal units because
\(v_p(aP/t)>0\) for \(p^q\nmid t\). Divide the binomial entries by the
common, possibly nonunit \(\binom{a-1}b\). Their residues are exactly
\((-1)^j\) at the child and at the matching parent with block length \(U\).
The normalized odd interpolant is therefore defined on every such block.

Apply the [cubic-precision proof](full-cubic-precision.md) to the
normalized blocks. Its aligned harmonic lemma and universal \(K_s\)
do not depend on \(a\) or \(q\). In the scale estimates replace the
amplitude valuation \(q\) by \(Q=v_p(aP)=q+h\), continuing to stop at
width \(p^q\); every estimate uses only \(s\le Q\). More explicitly
the unit log \(d(k)\) has valuation at least \(Q\), and at scale \(s\)
the first moment has valuation at least \(Q+2s\). The quadratic
coefficient \((aP)^2 K_s\) has valuation at least \(2Q+s\), and the
induction remainder is divisible by \(p^{3Q}\). The added parent log
factor between scales has valuation at least \(Q-s+1\), so the same
cross-term bounds apply without change. The identity at the end of
that proof now applies without a common unit factor, since we divided
out the entire top binomial. The normalized residual at scale \(q\)
thus has valuation at least \(Q+2q=3q+h\) coefficientwise; the quadratic
and remainder have at least this valuation as well. Evaluate at the
literal odd integer \(r\) and multiply back the factor
\(\binom{a-1}b^r\).

For the stronger full-row modulus, rewrite the same row using
\(a'=a/p^h\) and depth \(q'=q+h\). The parent row and the factor
\(2^{ar(P-U)}\) do not change. Sum the blockwise result at the new depth,
where every block is divisible by \(p^{3q'}\). ∎

The companion checker forms exact integer binomial rows and tests both
conclusions, including \(a\ge p\), nonunit top binomial coefficients,
and \(v_p(a)=2\).
