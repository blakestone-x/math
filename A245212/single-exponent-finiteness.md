# An absolute finite reduction for two odd primes in A245212

Krizek's [second divisor identity](https://oeis.org/A245212) is \(H(n)+\sigma(n)=2U(n)\), with \(H(n)=\sum_{d\mid n}d\tau(d)\), \(U(n)=n\tau(n)\). This extends the [fixed-pattern finiteness theorem and 256-divisor verification](prime-rays.md) for \(n=2^a p^b q^c\), where \(p<q\) are distinct odd primes and \(b,c\ge1\).

**Theorem.** For any solution of this form put \(A=a+1,\ B=b+1,\ C=c+1\). Then
\[
 c\le35B,\qquad B\le32\,000\,000\,C^5,\qquad
 \min(b,c)<128A.
 \tag{1}
\]
More precisely,
\[
 A\ge32B\log_2(4B)\Longrightarrow c\le b+1,\qquad
 A\ge10^6C^3\Longrightarrow b\le5c+2.
 \tag{2}
\]
In particular fixing the dyadic exponent bounds both odd exponents, and fixing either odd exponent bounds the other, with arbitrary prime bases. The final argument below also gives the **absolute** bound \(A<2^{36}\) without fixing any exponent or prime. In particular the entire two-odd-prime class is effectively finite. The resulting search space has not been exhausted, so we do not assert that the class contains no solutions.

## Normalization and valuation bounds

There are no such solutions at \(a=0\): with \(u,v\) as below, \((H+\sigma)/U=(1+u/(p-1))(1+v/(q-1))+(1-u)(1-v)\) is separately affine on the unit square. At \((0,0)\) it equals 2, and at all other vertices it is at most \((3/2)(5/4)<2\). Since \(u,v\in(0,1)\), its value is strictly less than 2. This is the two-prime case of the [odd-support sign criterion](manuscript.tex). Set \(t=2^A,\ r=p-1,\ s=q-1\), and
\[
 F_p=H(p^b)/p^b,\quad G_p=\sigma(p^b)/p^b,
 \qquad F_q=H(q^c)/q^c,\quad G_q=\sigma(q^c)/q^c .
\]
Use \(G_p\le3/2,\ F_p\le3B/2\), with the analogous bounds for \(q\). Also
\[
 F_p^\infty=\frac{p(rB-1)}{r^2},\quad
 G_p^\infty=\frac{p}{r},\quad
 F_p=F_p^\infty+\frac{p^{-b}}{r^2},\quad
 G_p=G_p^\infty-\frac{p^{-b}}r .
 \tag{3}
\]
Use the symmetric formulas with \(s,C,q^{-c}\) for \(q\). If \(W=F_pF_q-G_pG_q\), the equality is exactly
\[
 ABC-aF_pF_q-G_pG_q=W/t,\qquad 0<W\le9BC/4 .
 \tag{4}
\]

We record two easy improvements in the smaller prime. Write \(u=1-\sigma(p^b)/U(p^b)\), \(v=1-\sigma(q^c)/U(q^c)\). The ratio \(R\) determining the dyadic exponent is
\[
 a<R=\frac{u+v-uv}{u/r+v/s+uv/(rs)}=a+\frac A{t-1}<A.
\]
As \(r<s\), the denominator is at least \((u+v)/s\) and the numerator is strictly less than \(u+v\), so \(R<s\). From \(a<R<s\) and integrality it follows that \(q\ge A+1\). The denominator is also at least \(1/(2p)\) (already \(u/r\) is that large at \(b=1\) and increases with \(b\)); hence \(a<2p\). Also, with \(z=uv/(u+v)<1/2\), \(R\ge r(1-z)/(1+z/r)\ge r^2/(2r+1)>r/2-1/4\). Since \(r\) is even, \(r\le2A\). When \(c=1\), \(v<1/2\), so \(z<1/3\) and \(r<3A/2+1/3\) by the same estimate. We have in particular \(p\le3A\), and \(p\ge A/3\) when \(A\ge3\).

For any prime \(q\) and \(m\) coprime to \(q\), the normalized ray equation is
\[
 2(q-1)U(m)-qH(m)=\frac{\sigma(q^c)}{(c+1)q^c}\big((q-1)\sigma(m)-H(m)\big).
\]
With \(m=2^ap^b\) the final bracket cannot vanish: otherwise both sides have zero constants and the equality holds all along the ray, including at exponent zero. But for the odd part \(p^b\) alone the dyadic ratio \(R\) is the integer \(p-1\), by the same local formula (with no \(q\)-factor), whereas \(a+A/(t-1)\) lies strictly between \(a\) and \(a+1\). Since \(\sigma(q^c)\) is prime to \(q\), it gives the exact divisibility
\[
 q^c\mid (q-1)\sigma(2^ap^b)-H(2^ap^b),
 \quad
 p^b\mid (p-1)\sigma(2^aq^c)-H(2^aq^c),
 \tag{5}
\]
with nonzero right sides. In particular
\[
 q^c\le\tfrac32 t p^b[q+AB],\qquad
 p^b\le 3(C+3)A t q^c.
 \tag{6}
\]

## Bounding the exponent of the larger prime at fixed \(b\)

Since \(q>A\) and \(p<q\), (6) gives
\[
 c\le B+\frac{A+1+\log_2(B+1)}{\log_2 q}.
 \tag{7}
\]
Suppose first \(A\ge A_0=32B\log_2(4B)\). Then \(C\le A\) by (7): \(B\le A/96\), \(A\ge192\), and the numerator of its fraction is at most \(2A\) while \(\log_2 q\ge7\). Also
\[
 t\ge144p^{3b}A^5B^3. \tag{8}
\]
For an explicit check, use \(p\le6A\), \(L=\log_2(4B)\ge3\); at \(A=A_0\) one has \(\log_2 A_0\le3L\), and the logarithm of \(144(6A)^{3b}A^5B^3\) is at most \(8+9B+9BL+9L<32BL\). The difference between \(A\) and that logarithm increases for \(A\ge A_0\).

The gap before inserting either the \(q\)-tail or the positive dyadic correction is
\[
 L_p=ABC-aF_pC-G_p
   =aF_p(F_q-C)+G_p(G_q-1)+W/t>0.
\]
It has denominator dividing \(p^b\). With (8), \(W/t\le1/(2p^b)\), so the remaining two tails, each bounded by its geometric-tail bound in \(q\), give
\[
 q-1\le 2p^b(aF_p C+G_p)\le3p^bABC.
 \tag{9}
\]
Now freeze the exponentially small \(q^{-c}\) component while leaving the exact smaller-base factor intact. By (3)–(4),
\[
 K=ABC-aF_p F_q^\infty-G_pG_q^\infty
   =W/t+q^{-c}\left(\frac{aF_p}{s^2}-\frac{G_p}{s}\right).
\]
The integer \(p^b s^2 K\) has absolute value at most
\[
 \frac{(9/4)BC p^b s^2}{t}+\frac32(B+1)q^{b+1-c}.
\]
By (8)–(9) the first term is at most \(81/(4\cdot144)\); if \(c\ge b+2\), the second is at most \(3(B+1)/(2q)<1/2\). Thus \(K=0\). But reducing \(p^b s^2 K\) modulo \(q\) implies \(q\mid ABC\), because both frozen \(q\)-factors carry \(q\) in their numerators. This is impossible as \(A,B,C<q\). Therefore \(c\le b+1\). If \(A<A_0\), then (7) and monotonicity of \(x/\log_2 x\) on \(x\ge3\) give \(c\le35B\): \((A+1)/\log_2(A+1)\le32B+1\), since \(\log_2 A_0\ge L\), and the other additive logarithmic term is at most \(B\). This proves the first bound and first implication.

## Bounding the smaller-prime exponent at fixed \(c\)

The preliminary bound
\[
 B\le32 C^2 A \tag{10}
\]
holds for every solution. To prove it, consider the *full* gap at \(q=\infty\),
\[
 V=ABC-(a+1/t)F_p C-(1-1/t)G_p
   =(a+1/t)F_p(F_q-C)+(1-1/t)G_p(G_q-1)>0.
\]
Freezing \(p^{-b}\) also raises \(V\), because \(\gamma C>r\) with \(\gamma=(at+1)/(t-1)=a+A/(t-1)\). Indeed if \(c\ge2\) use \(r\le2A\); if \(c=1\), use \(r<3A/2+1/3\). These estimates give strict inequality directly for \(a\ge4\); for \(a=1,2,3\) with \(c=1\) they give the even bounds \(r\le2,4,6\), respectively, and \(2\gamma\) exceeds each. For \(c\ge2,\ a=1,2,3\) the first inequality is again strict.

The twice-frozen \(V_\infty\) is therefore at least \(1/(tr^2)\). Unless \(p^b<2tAC\), the correction is at most \(1/(2tr^2)\), so \(V\ge1/(2tr^2)\). Its upper formula gives \(q\le25tA^3BC\). Together with (6) this gives
\[
 b\log_2 p\le4CA+c\log_2 B+5C^2 .
\]
For example expand \(\log_2[3(C+3)At(25tA^3BC)^c]\) and use \(\log_2 A\le A,\ \log_2 C\le C\). If \(b\ge16C^2\), then \(c\log_2 B\le b/2\), using \(\log_2 B\le\sqrt B\); hence \(b\le8CA+10C^2\). If \(b<16C^2\) there is nothing further to show. The other case \(p^b<2tAC\) gives \(b<A+1+\log_2 A+\log_2 C\) directly. All cases imply (10).

Now suppose \(A\ge10^6C^3\) and \(b\ge5c+3\). This time freeze \(p\) in the gap **before** the dyadic term, \(L_p=ABC-aF_p C-G_p\). The frozen value is larger because \(a C>r\), so at least \(1/r^2\); since \(p^b\ge2a C\), \(L_p\ge1/(2r^2)\). Subtract \(W/t\le1/(4r^2)\) and use the geometric-tail upper bound for the two terms in \(q\). This gives
\[
 q\le 1+12r^2 ABC\le1600 C^3 A^4\le p^5.
\]
Here (10) and \(p\ge A/3\) were used. All required exponential inequalities hold here; in particular \(2^A\ge1152 C^3 A^3(3A)^{5c}\). At \(A=10^6C^3\) the logarithm of the right side is at most \(71+122C+15C^2<100C^2\), and the difference increases thereafter. This also gives the preceding bound on \(W/t\) without any bound on \(q\).

Freeze \(p^{-b}\) in the principal equation, keeping the exact \(q\)-factor:
\[
 K'= ABC-aF_p^\infty F_q-G_p^\infty G_q
 =W/t+p^{-b}\left(\frac{aF_q}{r^2}-\frac{G_q}{r}\right).
\]
Multiply by \(r^2q^c\). The first term is at most \(9BCA^2q^c/t\le1/4\) by the exponential inequality just given and \(q\le p^5\le(3A)^5\). The second is at most \(\frac32 A(C+2)p^{5c-b}<1/4\). Therefore \(r^2q^c K'\) is an integer of magnitude less than 1, and \(K'=0\). Reduction modulo \(p\) gives \(p\mid ABC\). But (6) and \(q\le p^5\) give
\[
 b\le5c+\frac{A+\log_2(3(C+3)A)}{\log_2 p}\le 3p/4 .
\]
Indeed \(5c<p/4,\ \log_2 p\ge12,\ \log_2(3(C+3)A)\le A\), and \(A\le3p\). Thus \(B,C<p\). Since \(b\ge2\), \(u\ge1/2\), and \(a<R\le r/u\) gives \(A<2p\). Hence \(A=p\), so \(a=r\). Inserting \(A=p\) into \(K'=0\) gives \(rB(F_q-C)=F_q-G_q=q(F_q-C)\). Therefore \(q=rB\), impossible for a prime. This proves the second implication of (2); the bound \(B\le32\,000\,000 C^5\) follows from (10) below the threshold and from that implication above it.

## A bound on the smaller odd exponent at fixed dyadic exponent

Suppose \(m=\min(b,c)\ge128A\). By (1)'s first bound and (10), \(BC\le36A(m+1)^3\); also \(C\le36(m+1)\). Then \(p^b\ge3^m\ge2tAC\), e.g. \(3^m>72\cdot 2^A A(m+1)\) in this range. The full frozen-gap bound in the proof of (10) gives \(q\le25tA^3BC\).

Freeze both exponential tails in the full normalized exact equation. Its resulting principal value
\[
 V_{\infty,\infty}=ABC-(a+1/t)F_p^\infty F_q^\infty-(1-1/t)G_p^\infty G_q^\infty
\]
differs from zero by at most \(4ABC(p^{-b}+q^{-c})\), by (3), the bounds \(F_p,F_p^\infty\le3B/2,\ G_p,G_p^\infty\le3/2\), and their \(q\)-analogues. The absolute value after multiplying by the denominator \(t r^2s^2\) is consequently at most
\[
 \frac{2\cdot10^4\,36^3\,2^{3A} A^{12}(m+1)^9}{3^m}<1.
\]
For the last inequality the numerator's binary logarithm is at most \(30+3m/128+21\log_2(m+1)\), which is below \(1.5m\) at \(m=256\) and grows more slowly thereafter. This proves the frozen value is exactly zero.

For clarity write the original, unnormalized integer equation with \(X=p^b,\ Y=q^c,\ G=at+1,\ J=t-1,\ u_0=rB-1,\ v_0=sC-1\):
\[
 G(pu_0X+1)(qv_0Y+1)+Jrs(pX-1)(qY-1)-tABC r^2s^2 XY=0.
 \tag{11}
\]
The frozen value just proved zero is equivalent to the coefficient of \(XY\) in (11) vanishing. Reducing that coefficient modulo \(q\) gives \(q\mid ABC\), so \(q\mid BC\) since \(q>A\). The coefficient of \(Y\), \(q(Gv_0-Jrs)\), is positive because \(C>2r+1\). If \(q\le B\), then \(u_0>rs\) and the coefficient \(p(Gu_0-Jrs)\) of \(X\) is also positive, impossible. Otherwise \(C\ge q>B\), hence \(Y>X\), and \(Gv_0-Jrs>Jrs\), while \(Gu_0-Jrs>-Jrs\). The \(Y\) term then strictly dominates any negative \(X\) term. The constant \(G+Jrs\) is positive, again impossible. This proves \(m<128A\).

With \(a\) fixed, the last bound plus the first bound of (1) and (10) gives \(B,C\le524288 A^3\). With either odd exponent fixed, the first two bounds of (1) give a uniform bound for the other exponent. Thus the previously known fixed-pattern enumeration applies in each case, without restricting either prime in advance.

### Exact factorization identity

If the coefficients of (11) are denoted \(\mathfrak a XY+\mathfrak b X+\mathfrak c Y+\mathfrak d\), then
\[
 (\mathfrak aX+\mathfrak c)(\mathfrak aY+\mathfrak b)
 =BCr^2s^2\{tA(G+Jrs)-pqGJ\}.
\]
This follows by expanding and using \(u_0+1=rB,\ v_0+1=sC\). In particular the bracket of the determinant is independent of both odd exponents.


## Absolute finiteness: \(a+1<2^{36}\)

Suppose \(A\ge2^{36}\). If \(b\le35\), the first implication of (2) gives \(c\le36\). If \(c\le35\), the second implication gives \(b\le177\), since \(10^6(36)^3<2^{36}\). In either case \(BC\le6408,\ b\le177,\ c\le36\). We can finish this case directly without the earlier dyadic theorem. Since \(p\le3A\) and \(A\ge2^{36}\), we have \(t\ge(9/2)BCp^b\), so the previously derived positive gap \(L_p\ge1/p^b\), after subtracting \(W/t\), gives \(q\le4p^b ABC\). But the positive rational number \(W/t\) in (4) has denominator dividing \(p^bq^c\). Therefore \(t\le(9/4)BCp^bq^c\), whose binary logarithm is at most \(6585\log_2 A+14000<A\) (use \(p\le3A,\ q\le4p^b ABC\) and the three bounds above; compare at \(A=2^{36}\) and differentiate). Contradiction. Therefore both \(b,c\ge36\).

From \(\min(b,c)<128A\), \(c\le35B\), and (10), we have \(B,C\le2^{19}A^3\): when the smaller exponent is \(b\), \(C\le35\cdot128A+1\); when it is \(c\), \(B\le32(128A)^2 A\). Since \(p\ge A/3\) and \(b\ge36\), we have \(p^b\ge2a C\). The proof of the polynomial \(q\)-bound above, freezing the \(p\)-tail in \(L_p\), applies without prescribing \(c\): \(L_p\ge1/(2r^2)\) and \(W/t\le1/(4r^2)\). Indeed \(aC>r\) and \(2^A\ge9 BC r^2\) by the just established polynomial bounds. Consequently
\[
 q\le49A^3 BC\le49\cdot2^{38}A^9\le p^{11};
\]
the last condition follows from \(p\ge A/3\), \(A^2\ge2^{72}>49\cdot2^{38}\cdot3^{11}\).

Freeze **both** exponential tails in the principal equation, before its dyadic correction:
\[
 K_\infty=ABC-aF_p^\infty F_q^\infty-G_p^\infty G_q^\infty.
\]
Its denominator divides \(r^2s^2\); (3) and (4) bound its magnitude by \(W/t+4ABC(p^{-b}+q^{-c})\). The difference between either product and its frozen version can be telescoped into its two individual differences, with all remaining factors bounded by \(3B/2,3C/2,3/2\) as appropriate. We show \(|r^2s^2K_\infty|<1\). The dyadic contribution is bounded by
\[
 \tfrac94\cdot2^{38}3^{24} A^{30}/2^A<1/4
\]
using \(r^2s^2\le p^{24}\le(3A)^{24}\). The odd-tail contribution is bounded by \(2^{53}p^{31-\min(b,c)}<1/4\): here \(ABC\le2^{38}(3p)^7<2^{50}p^7\) and \(p\ge A/3>2^{34}\). Therefore \(K_\infty=0\). Reduction of this frozen integer equality modulo \(q\) gives \(q\mid ABC\), hence \(q\mid BC\) and \(\max(b,c)\ge q-1\ge A\).

The mutual divisibilities force the other odd exponent to be large as well. If \(c\ge A\), (6) gives
\[
 b\log_2 p\ge (c-1)\log_2 q-A-\log_2(\tfrac32(B+1)).
\]
We have \(\log_2(\tfrac32(B+1))\le4\log_2 p\), from \(B\le2^{19}(3p)^3\) and \(p>2^{34}\). Thus \(b\ge A-A/\log_2 p-5>A/2\). If \(b\ge A\), the other inequality of (6) yields
\[
 11c\log_2 p\ge b\log_2 p-A-\log_2(3(C+3)A).
\]
The final log is at most \(5\log_2 p\) by the analogous polynomial bound on \(C\), so \(c>A/24\). In all cases \(m=\min(b,c)\ge A/24\).

But \(K_\infty=0\) and the actual principal equation (4) now give \(W/2^A\le 8ABCp^{-A/24}\). Since \(F_p\ge B,\ F_q\ge C,\ G_pG_q\le9/4\), we have \(W\ge(7/16)BC\). Hence
\[
 \tfrac7{16}\le 8A\,2^A p^{-A/24},
\]
which is impossible for \(A\ge2^{36}\) and \(p>2^{34}\). This proves the claimed absolute cutoff.

For an explicit finite algorithm, loop over integers \(2\le A<2^{36}\), \(2\le B,C\le 2^{19}A^3\) (with \(\min(b,c)<128A\) and the other proved inequalities as filters), and odd primes \(p\le2A+1\). For each tuple form
\[
 \mathcal A=(at+1)H(p^b),\qquad \mathcal C=(t-1)\sigma(p^b),\qquad
 g=tABCp^b-C\mathcal A-\mathcal C .
\]
Discard \(g\le0\). Otherwise a solution requires
\(g=\mathcal A(F_q-C)+\mathcal C(G_q-1)\). Its first geometric-tail coefficient is \(K=c\mathcal A+\mathcal C\), and all subsequent coefficients are no larger. Thus
\[
 K/q\le g<K/(q-1),\qquad q=\lceil K/g\rceil .
\]
Test this single integer \(q\) for being an odd prime \(>p\) and verify (11) exactly. A simpler loop could use \(q\le1+3t p^b ABC\): the positive gap \(V\) in the proof of (10) has denominator dividing \(tp^b\). The resulting algorithms have an explicit finite domain without any input parameters, but practical exhaustive classification needs much tighter bounds or additional methods.


The [exact arithmetic replay](verify_single_exponent_finiteness.py) checks the local divisor formulas, principal and complete freezes, ray equalities, determinant and final-base reduction against direct integer sums, and checks the explicit inequality constants. It does not loop over the final finite output domain.

The [sharpened cutoff](cutoff-2800.md) replaces the coarse bound in the explicit finite domain by \(a+1<2800\).
