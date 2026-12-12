# The first omitted linear digit for arbitrary odd Franel blocks

Let \(p\ge5\) be prime, \(q\ge1\), \(P=p^q\), \(U=P/p\), and let
\(p\nmid a\), \(a\ge1\), \(0\le b<a\). For \(L=P,U\), let \(A(L)\)
be the alternating product of the \(p\)-free parts of the entries
\(\binom{aL-1}{bL+i}\), \(0\le i<L\), starting with exponent \(+1\).
Write \(\log\) for the Iwasawa logarithm and \(C=B_{p-3}/12\). Then
\[
 \frac{\log\!\big(A(P)/(A(U)\,2^{a(P-U)})\big)}{P^3}
 \equiv C a\left[a^2+7\left(\frac{1-a}{2}+b(b+1-a)\right)\right]\pmod p .
\]
This logarithm is the linear Taylor coefficient of the normalized odd
block transfer residual from the [arbitrary multiplier proof](arbitrary-multiplier.md).
The common top binomial cancels from the ratio, even when it is a nonunit.
For \(p=7\) the digit is nonzero for every multiplier coprime to 7
and every block, at every depth. Thus that coefficient alone proves
sharpness of the whole normalized block congruence at \(p=7\).
At other primes a vanishing linear digit does not by itself imply an
extra digit in the full series.

## Weighted unit intervals

In the binomial product
\(\binom{aP-1}k=(-1)^k\prod_{t\le k}(1-aP/t)\), the terms with
\(p\mid t\) cancel against the parent product when taking alternating
logarithms. Indeed \(t=pu\) contributes the parent factor
\(1-aU/u\), since inside the child sum the last digit occupies a
length-\(p\) interval whose alternating signs sum to one.
The remaining log is the sum of \(\log(1-aP/t)\) over all units
in the \(b\) complete \(P\)-blocks before \(bP\), plus the even unit offsets
of the next block, minus \(a(P-U)\log 2\). This is because a term
indexed by \(t\le bP\) appears once in the alternating total, and
one at offset \(i>0\) survives exactly when \(i\) is even.
Logarithms of signs and \(p\)-powers are zero.

Let \(F_j\) and \(E_j\) be the \(j\)-th reciprocal power sums on all
units in \(1,\ldots,P-1\) and on its even units respectively.
Reflection gives \(F_3\equiv0\bmod p\),
\(F_1\equiv-PF_2/2\bmod pP^2\), and
\(E_2\equiv F_2/2-PE_3\bmod pP\). The complete unit sum \(F_2\)
is zero modulo \(P\) by multiplying by a unit whose square is not
one mod \(p\). Set \(f=F_2/P,\ e=E_2/P,\ h=E_3\), read mod \(p\).
For a complete block starting at \(jP\), the first three inverse-power
sums, at respective precisions \(pP^2,pP,p\), are
\[
 -(j+\tfrac12)PF_2,\quad F_2,\quad 0.
\]
For the even partial block starting at \(bP\) they are
\[
 E_1-bPE_2+b^2P^2E_3,\quad E_2-2bPE_3,\quad E_3 .
\]
These are the binomial expansions under the respective shifts;
the indicated discarded terms vanish by the unit reflection identities.

Expand the log through cubic degree modulo \(pP^3\). Every subsequent
term has valuation at least \(3q+1\), including degree five at \(p=5\).
Subtract \(a\) times the unit case \((a,b)=(1,0)\), which removes
\(E_1\) and the logarithm of 2. By the [depth-stable central quotient](sharpness-all-depths.md),
the unit case, divided by \(P^3\), is \(C=f/2+h\). The contributions
from the complete blocks sum to \(a\,b(b-a)f/2\), and the partial
block contributes
\[
 a[b+(1-a)/2]e+a[b(a-b)+(1-a^2)/3]h .
\]
Combining these with \(aC\) and \(f=2(e+h)\) gives
\(aC+a[(1-a)/2+b(b+1-a)]e+a(1-a^2)h/3\).

Finally \(h=-B_{p-3}/4=-3C\). For this reduction, pair complete
length-\(p\) blocks of the even-unit residue sum: each pair contributes
one full unit residue sum to inverse cubes, hence zero. The unpaired
block gives the even inverse cubes modulo \(p\). These equal
\(2^{-3}\sum_{j=1}^{(p-1)/2}j^{p-4}\). Faulhaber's identity and
\(B_{p-3}(1/2)=(2^{4-p}-1)B_{p-3}\), with \(2^{4-p}\equiv8\bmod p\),
give \(-B_{p-3}/4\). Hence \(e=C-2h=7C\), proving the formula.
At \(p=7\), the bracket reduces to \(a^2\) and \(C=-1/360\) is a unit. ∎

The exact companion computes literal binomial rows and products, then
extracts the log digit by raising the ratio to \(p-1\).
It checks 891 block residues, including 144 sharp blocks at \(p=7\).
No literature priority is claimed.
