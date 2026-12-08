# Tightening the absolute dyadic cutoff to 2,800

In the notation of [the absolute finite reduction](single-exponent-finiteness.md), every solution of A245212 with two distinct odd primes satisfies
\[
 \boxed{a+1<2800}.
\]
This improves the earlier \(2^{36}\) bound without enumerating prime bases or exponent patterns. It does not exhaust the remaining finite domain.

We use the preliminary bounds of the earlier note, independent of its absolute cutoff:
\[
 q>A,\quad A/2\le p\le2A+1,\quad c\le35B,\quad B\le32 C^2 A,
 \quad m=\min(b,c)<128A,\quad t=2^A.
\]
The lower bound \(p\ge A/2\) follows by integrality from \(a<2p\). In particular \(B,C\le2^{19}A^3\) and \(BC\le36A(m+1)^3\). The exact ray divisibilities give
\[
 q^c\le\tfrac32(B+1)t\,p^b q,\qquad
 p^b\le3(C+3)A t q^c. \tag{1}
\]
We suppose \(A\ge2800\) throughout.

We reuse two versions of the \(q=\infty\) gap from the earlier note. If \(p^b\ge2tAC\), freezing the \(p\)-tail in the **full** \(q=\infty\) gap gives \(q\le25tA^3BC\). If \(p^b\ge2aC\), freezing \(p^{-b}\) in the **principal** \(q=\infty\) gap instead gives \(L_p=ABC-aF_p C-G_p\ge1/(2r^2)\): that freeze raises the positive gap to a rational of denominator dividing \(r^2\), and the tail decreases it by at most \(aC/(r^2p^b)\). Here \(aC>r\) follows from \(r\le2A\) if \(C\ge3\), and \(r<3A/2+1/3\) if \(C=2\). Also \(t\ge9BCr^2\) for \(A\ge2800\) by the preliminary polynomial bounds. Subtracting \(W/t\le1/(4r^2)\) leaves the ordinary geometric \(q\)-tail, and hence
\[
 q\le1+12r^2ABC\le49A^3BC. \tag{3}
\]

## Case 1: \(b,c\ge21\)

Here \(C\le36(m+1)\) and \((A/2)^m>72A(m+1)\), so \(p^b\ge2aC\) and (3) applies. It yields \(q<2^{11} A^4(m+1)^3\). Freeze both odd tails in the principal equation,
\[
 K_\infty=ABC-aF_p^\infty F_q^\infty-G_p^\infty G_q^\infty,
 \qquad |K_\infty|\le W/t+4ABC(p^{-b}+q^{-c}).
\]
After clearing \(r^2s^2\le4A^2q^2\), the dyadic term is bounded by \(2^{130}A^{26}/2^A<1/4\), using also the preliminary bound \(q\le49\cdot2^{38}A^9\) from (3). The odd-tail term is bounded by
\[
 32A^3BCq^2p^{-m}
 < 2^{33}(m+1)^9 A^{12-m}2^m<1/4 .
\]
For the last inequality, the expression decreases in both \(A\ge2800,m\ge21\), and at \(m=21\) its binary logarithm is less than \(33+45+21-9\log_2(2800)<-2\). Consequently \(K_\infty=0\) by integrality. Reducing that frozen equation modulo \(q\) gives \(q\mid BC\), since \(q>A\).

Put \(L=\log_2 A,\ \ell=\log_2 p\), so \(\ell\ge L-1\). If \(q\mid B\) then \(b\ge q-1\); use \(\log_2(3(C+3)A)\le7\ell\) in the second inequality of (1) to get
\[
 c\log_2 q\ge(q-8)\ell-A\ge(q-8)(\ell-2).
\]
The log bound follows from \(C\le2^{19}A^3,\ A\le2p,\ \ell>10\); and \(2(q-8)\ge A\). As \((x-8)/\log_2 x\) increases for \(x\ge A+1\), this gives
\[
 c\ell\ge(A-7)\frac{(L-1)(L-3)}{L+1}\ge6(A-7)>4A .
\]
The middle bound uses \(L\ge45/4\), and \(b\ell>4A\) directly. If \(q\mid C\), then \(c\ge q-1\), and the first inequality of (1), with \(\log_2(\tfrac32(B+1))\le5L\), gives
\[
 b\ell\ge(q-2)\log_2 q-A-5L\ge(A-6)L-A>4A .
\]
Again \(c\ell>4A\). Thus \(p^{-m}<2^{-4A}\) in either case. But \(K_\infty=0\) makes \(W/t\le8ABCp^{-m}\), while \(W\ge(7/16)BC\), a contradiction.

## Case 2: \(\min(b,c)\le20\)

If \(b\le20\), then \(c\le b+1\le21\) by the \(q\)-freeze proof in the earlier note. More explicitly, (1) gives \(c\le B+(A+\log_2(\tfrac32(B+1)))/\log_2 q<A-1\), so that proof needs only \(t\ge144p^{3b}A^5B^3\) and \(3(B+1)/(2q)<1/2\); both hold here, the first since the binary logarithm of its right side is less than \(143+65\log_2 A<A\).

For the other direction we first sharpen the \(q\)-bound whenever \(C\le22\). In the proof of the general bound on \(B\), the case \(p^b<2tAC\) gives \(b\ell<2A\). Otherwise combine \(q\le25tA^3BC\) with (1) to get
\[
 b\ell\le CA+(3c+1)L+c\log_2 B+\log_2(3(C+3))+c\log_2(25C)
 \le CA+85L+532<(C+1)A .
\]
Here the second inequality uses \(B\le32 C^2 A,\ c\le21\), and the last follows at \(A=2800\) and by monotonicity thereafter. In both cases \(B\le(C+2)A/8\), using \(\ell>10\). If \(b\ge2\) then \(p^b\ge A^2/4>2aC\); (3) now yields \(q\le3234A^4\le p^{11/2}\), since \(A^3\ge3234^2 2^{11}\) for \(A\ge2800\).

If \(c\le20\) and \(b\ge(11/2)c+3\), freeze the \(p^{-b}\) component in the principal equation while keeping \(q^c\) exact. After clearing \(r^2q^c\), the error is at most
\[
 \frac{9BC A^2 q^c}{t}+\frac{3A(C+2)}2 q^c p^{-b}<1.
\]
The first term is at most \(1/4\) since \(2^A\ge1152 C^3 A^3(3A)^{(11/2)c}\) (take logarithms, bounded by \(246+113L<A\)). The second is at most \(\tfrac32 A(C+2)p^{-3}<1/4\). Thus the frozen number is zero, and reduction modulo \(p\) gives \(p\mid ABC\). But \(B<p\) by (1), as \(b\le(11/2)c+2A/\ell\le110+4p/\ell<p-1\); also \(C<p\). Since \(b\ge2\), the earlier proof gives \(A<2p\), so \(A=p\); substitution into the frozen equation gives \(q=(p-1)B\), impossible. Hence \(b<(11/2)c+3\) for \(c\le20\), implying \(b+(11/2)c\le222\) since this sum takes half-integer values and \(c\le20\) (for \(c=20\) the sum is integral, and for smaller \(c\) the bound has room).

Combining the two small-minimum cases gives \(b\le112,\ c\le21,\ BC\le113\cdot22\), and \(b+(11/2)c\le222\). We have \(q\le p^{11/2}\) as above when \(b\ge2\); when \(b=1\) we have \(c\le2\), and the \(q=\infty\) principal gap gives \(q\le4pABC\le72A^2\le p^{11/2}\). Finally the exact positive principal residual \(W/t\) has denominator dividing \(p^bq^c\), so
\[
 2^A\le Wp^bq^c\le \tfrac94 BC\,p^{222}.
\]
Its right side has binary logarithm at most \(13+222\log_2(2A+1)<A\) for \(A\ge2800\), since \((2\cdot2800+1)^2<2^{25}\) and the difference increases. This proves the bound.
