# The complete Franel transfer digit at three for arbitrary multipliers

Let \(P=3^q,\ U=P/3,\ q\ge1\), and first take \(3\nmid a\), \(a\ge1\).
On each aligned child and parent block \(0\le b<a\) divide the binomial
entries by their common top binomial \(\binom{a-1}b\), even if nonunit.
These ratios are rational 3-adic units congruent to \((-1)^j\) at local
index \(j\); the odd interpolant sums their principal parts raised to
\(z\), weighted by \((-1)^j\). Let \(D_b\) be the resulting child minus
\(R^z\) times parent, \(R=2^{a(P-U)}\). All congruences of series below
are coefficientwise in restricted power series.

**Block theorem.** Put \(L_b=a b(b+1)-b+1\bmod3\). Then
\[
 \frac{D_b(z)}{3^{3q-1}}\equiv
 \begin{cases}L_b z-z^2,&q=1,\\L_b z-z^4,&q\ge2\end{cases}\pmod3.
\]
Every coprime block is sharp as a series. The two displayed polynomials
are distinct, even though they agree pointwise on \(\mathbb F_3\).
For the stronger block normalization at \(3\mid a\), see the
[separate divisible-multiplier result](prime-divisible-multiplier-digit.md).

**Full-row theorem.** For *every* \(a=3^h A,\ 3\nmid A\), and every
positive odd \(r\), write \(F_n(r)=\sum_{j=0}^{n}\binom nj^r\). Then
\[
 \frac{F_{aP-1}(r)-2^{ar(P-U)}F_{aU-1}(r)}{3^{3(q+h)-1}}
 \equiv 2^{A-1} r(1-r)\pmod3.
\]
Thus the integer discrepancy has valuation exactly \(3(q+h)-1\) if
\(r\equiv2\bmod3\), and at least one extra digit otherwise; this
includes every positive multiplier, irrespective of its higher base-3
digits.

## The local two-variable residual

Removing the multiples of \(P\) from the signed binomial product
\(\prod_{t\le k}(1-aP/t)\) divides out the top binomial up to sign.
Remove also the remaining constant factors with \(t\le bP\), and the
analogous prefix at the parent. The child and parent prefixes differ
by a principal unit with log
\[
 L_{\rm pre}=\sum_{t\le bP,\ 3\nmid t}\log(1-aP/t)\in3^{3q-1}\mathbb Z_3 .
\]
Indeed in each complete aligned block of units the reciprocal sum
vanishes mod \(3^{2q-1}\) and the inverse-square sum mod \(3^{q-1}\)
by the [prime-three harmonic estimates](prime-three.md); the cubic log
term has valuation at least \(3q-1\), and higher terms at least \(3q\).
Once the local residual below is seen to lie in \(3^{3q-1}\), restoring
prefixes and the principal factor \(R^z\equiv1\bmod3\) does not change
degrees two and above in its leading digit: the only additive correction
is \(zL_{\rm pre}/3^{3q-1}\), since the constant-prefix, signed local
block and normalization factors all reduce to 1 mod 3.

Set \(x=a-b,\ y=-b,\ A_0=x-y\) and work first in *formal* variables
\(x,y\). At local index \(t\), translation changes the factor to
\((1-xP/t)/(1-yP/t)\). Write \(\lambda(t)\) for its log for
\(1\le t<P\), \(c=(1-1/3)\log\langle2\rangle\), and define
\[
 d(k)=\sum_{t\le k,\ 3\nmid t}\lambda(t)-A_0Pc,\qquad
 w_s(k)=\sum_{t\le k,\ 3\mid t,\ 3^s\nmid t}\lambda(t).
\]
On an aligned interval \(I\subset[0,P)\) of width \(3^s\) write
\(\mathcal S_I\) for alternating sum starting with plus and put
\(D_s(I)=\mathcal S_I[\exp(zw_s)(\exp(zd)-1)]\).
At \(s=q\) this is precisely the local residual with the child divided
by \(R^z\), grouping the parent subproduct on successive triples.

Grade by total degree in \(x,y\). Write \(B_j(k)\) for the prefix sum
of inverse \(j\)th powers on unit indices, \(u(k)=-B_1(k)-c\), and
\(h_s(k)=-\sum_{t\le k,\ 3\mid t,\ 3^s\nmid t}1/t\).
The exact degree-one and degree-two expressions are
\[
 zPA_0\,\mathcal S_I u,\qquad
 -zP^2(x^2-y^2)\mathcal S_I B_2/2+
 z^2P^2 A_0^2\mathcal S_I(u^2/2+h_su).
\]
The [prime-three harmonic and quadratic-invariant bounds](prime-three.md)
give valuations at least \(q+2s-1,\ 2q+s-1\), respectively, for
all coefficients. At every scale degree three has valuation at least
\(3q-1\); degrees \(\ge5\) vanish modulo \(3^{3q}\). Degree four also
vanishes modulo \(3^{3q}\), except for one transfer at the top when
\(q\ge2\). Here are the bounds establishing these claims.

At \(s=1\) the degree-\(\ell\) coefficients from the unit and exponential
products have valuation \(\ge\ell q-v_3(\ell!)\), by binomial expansion
of each factor and multinomial integrality. This gives exactly the
needed estimates, including \(\ell\ge4\). To pass from \(s-1\) to \(s\),
multiply each of the three signed subblock residuals by \(\exp(zW_j)\);
\(W_j=w_s-w_{s-1}\) is constant on that subblock and has only indices
of valuation \(s-1\). Put \(\delta=q-s+1\). The degree-\(\ell\)
coefficient of the multiplier has valuation
\(\ge\ell\delta-v_3(\ell!)\). Its tails of degrees \(\ge1,2,3,4\)
have respective lower bounds \(\delta,2\delta,3\delta-1,3\delta\).
For degree three the prior degree-one and degree-two bounds, plus
\(2\delta,\delta\) respectively, both give \(3q-1\). For degrees
\(\ge5\) every contribution has bound \(\ge3q\) by multiplying prior
degrees \(1,2,3,4\) by these tails in reverse order. For degree four
only degree one times a cubic multiplier can survive: it has bound
\(q+2(s-1)-1+3\delta-1=3q+\delta-2\); all other new terms have
bound at least \(3q\). Thus no prior quartic can survive before the
top \(\delta=1\). This proves the induction.

## The entire homogeneous quartic

At \(s=q\ge2\), write the three subblocks \(j=0,1,2\), of width \(U\).
Their degree-one coefficients divided by \(3^{3q-3}\) are
\(zA_0\,\mathcal S_j u/(U^2/3)\), before external signs. For \(j=1\)
the signed harmonic quotient is \(1\bmod3\), as computed in the
[multiplier-one quartic proof](prime-three-first-omitted-digit.md).
On subblock \(j\), the increment \(W_j\) is the sum of
\(\log(1-3x/t)-\log(1-3y/t)\) for \(1\le t\le j\). Its exponential's
homogeneous cubic divided by 9 is
\[
 -z(x^3-y^3)\sum_{t=1}^j t^{-3}
 -\tfrac12 z^3 A_0^3\left(\sum_{t=1}^j t^{-1}\right)^3 \pmod3 .
\]
The mixed product of linear and quadratic logs is divisible by 27.
For \(j=0,2\) the two displayed sums vanish modulo three. At \(j=1\),
Frobenius gives \(x^3-y^3=A_0^3\) as polynomials modulo three,
and \(-1/2=1\bmod3\). With the external minus sign at that subblock,
the entire degree-four term on the leading scale is therefore
\(A_0^4(z^2-z^4)\). At \(q=1\) it is zero.

## The lower degrees

Every log starts in positive amplitude degree. After the quartic is
subtracted, the \(z^2\) coefficient can only be
\(A_0^2 U_q+A_0(x^2-y^2)V_q\), and the \(z^3\) coefficient only
\(A_0^3 W_q\). This follows directly from \(w_qd+d^2/2\) for \(z^2\)
and the fact that the log parts of degrees one and two are proportional
to \(A_0,\ x^2-y^2\), respectively. The integral constants modulo three
exist by the coefficientwise bounds (read each pure \(x^\ell\)
coefficient); they are independent of the block and the multiplier.
Reversing the row interchanges \(b\) and \(a-1-b\), with identical
normalization and alternating sign. In particular \(a=2,\ b=0,1\)
has \(x+y=2,0\) and the same \(A_0\) and quartic. Comparing quadratic
coefficients gives \(8V_q=0\bmod3\), hence \(V_q=0\).
The [known multiplier-one polynomial](prime-three-first-omitted-digit.md)
now gives \(U_q=-1,\ W_q=0\) at every depth: at \(q\ge2\) subtract
\(z^2-z^4\) first. For \(3\nmid a\), \(A_0^2=A_0^4=1\bmod3\),
so the nonlinear part is exactly as stated.

It remains to compute the *actual* linear term, with the prefixes
restored. Cancel all multiples of three against the parent in the
alternating log product. On the full interval starting at \(bP\), this
gives \(aP\,\mathcal S_bu-a^2P^2\mathcal S_bB_2/2-
a^3P^3\mathcal S_bB_3/3\bmod P^3\), with each harmonic prefix
starting at index 1. The [aligned first harmonic digit](prime-divisible-multiplier-digit.md)
gives \(\mathcal S_bu/(P^2/3)=b^2+b+2\bmod3\), also at \(q=1\).
Alternating a prefix selects all of each earlier complete block and
the even offsets of the terminal block. The signed \(B_2\) sum thus
equals \((2b+1)P/3\bmod P\): the full unit inverse-square sum is
\(2P/3\bmod P\), and the even half equals \(P/3\bmod P\) by
reflection; aligned shifts do not affect this precision. For \(B_3\)
the full blocks give zero mod 3 and the even offsets give \(2\bmod3\):
write their denominators as \(2v\), discard complete length-three
blocks, and use \((P-1)/2\equiv1\bmod3\). This also covers \(P=3\).
The linear residue is therefore
\(a(b^2+b+2)-a^2(2b+1)/2-2a^3=ab(b+1)-b+1\bmod3\).
This completes the block theorem.

## The full row

Absorb \(3^h\) into the depth, writing the very same two rows and
normalizing power with multiplier \(A\) at depth \(q+h\).
Restore the ordinary weight \(\binom{A-1}{b}^r\) and sum the blocks.
By Lucas a weight is zero mod 3 unless the low base-3 digit of \(b\)
is at most that of \(A-1\). Thus if \(A\equiv1\bmod3\) only
\(b\equiv0\) survives, and if \(A\equiv2\bmod3\) only \(b\equiv0,1\)
survive. In every such case \(L_b=1\); at integer \(r\),
\(r^4=r^2\bmod3\), so all surviving local digits are \(r(1-r)\).
Since \(r\) is positive and odd, every binomial weight raised to \(r\)
is congruent to that binomial modulo 3. The total weight is therefore
\(2^{A-1}\bmod3\), always nonzero. This proves the full-row theorem.

The companion exact checker computes normalized principal logs of
literal binomial entries and tests Taylor degrees zero through ten,
not just the three values of the polynomial function on the residue
field. It separately tests the integer full-row discrepancy. The
all-depth assertions rest on the proof above.

## A second exact full-row test at seven

At \(p=7\), [batch 733](arbitrary-block-first-digit.md) reduces the
normalized digit to \(3CA^3 z(z^2-1)/4\), independent of the block,
where \(a=7^h A\) and \(7\nmid A\). Thus the leading full-row
digit at scale \(7^{3(q+h)}\) is this coefficient evaluated at
\(r\), times \(F_{A-1}(r)\bmod7\). Lucas factors the last quantity
over the base-seven digits \(d\) of \(A-1\). Directly summing
\(\binom dj^r\bmod7\) gives:

| \(r\bmod6\) | Local values at \(d=0,1,2,3,4,5,6\) |
|---:|:---|
| 1 | \(1,2,4,1,2,4,1\) |
| 3 | \(1,2,3,0,3,5,1\) |
| 5 | \(1,2,6,5,5,4,1\) |

Consequently the full-row discrepancy has valuation exactly
\(3(q+h)\) if and only if \(r\bmod7\notin\{0,1,6\}\) and either
\(r\bmod6\ne3\) or \(A-1\) contains no base-seven digit 3.
Otherwise it gains at least one more digit; the next digit
is not determined here.

The [additional literal verifier](verify-three-seven-full-736.js)
checks the full-row tests on 2,052 cases at three and 999 at seven.

