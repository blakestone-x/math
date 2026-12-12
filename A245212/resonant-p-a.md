# The resonant smallest prime \(p=a+1\) in the three-prime divisor identity

Let \(2^ap^bq^cr^d\) satisfy Krizek's second divisor identity, with \(p<q<r\) distinct odd primes. In the resonant case \(p=A=a+1\), put \(t=2^p,\ B=b+1\), and retain the local factors of the [three-prime proof](three-odd-prime.md). Put \(\alpha=((p-1)t+1)/t,\ \beta=(t-1)/t,\ \delta=p-\alpha h_p(b)>0,\ \nu=\beta S_p(b)\). The uniform penultimate-prime bound uses
\[
 D_0=\max(4,\lfloor\nu/\delta\rfloor+1),\qquad
 q-1<\frac{5p}{2(\delta-\nu/D_0)}.
\]
In this regime one can remove the large power \(p^b\) from the calculation of \(D_0\).

**Theorem.** Necessarily \(B\le t\). If \(B\le t/2\), then \(D_0=4\) and \(q-1<18(p-1)B\). If \(p\ge5\) and \(t/2<B\le t\), define
\[
 J=(p-1)(t-B)+1,\qquad M=(p-1)(t-1).
\]
Then
\[
 D_0=\max(4,\lfloor M/J\rfloor+1),\qquad
 q-1<5t(p-1)^2 B D_0 .
\]

**Proof.** Set \(x=p^{-B}\) and \(C=(p-1)t+1\). The geometric formula gives \(S_p(b)=p(1-x)/((p-1)B)\), and direct substitution gives
\[
 \delta=\frac{p(J-Cx)}{t(p-1)^2 B},\qquad
 \frac{\nu}{\delta}=\frac{M(1-x)}{J-Cx}.
 \tag{1}
\]
If \(B\ge t+1\) then \(J\le1-(p-1)<0\), contradicting \(\delta>0\).

For \(B\le t/2\) use \(x\le1/p^2\). The denominator \(J-Cx\) is at least \((p-1)t(1/2-1/p^2)+(1-1/p^2)\ge7(p-1)t/18\). Thus \(\nu/\delta<18/7<3\), so \(D_0=4\). Also \(\delta\ge7p/[18(p-1)B]\) and \(\delta-\nu/4\ge(1-18/28)\delta\ge5p/[36(p-1)B]\), giving \(q-1<18(p-1)B\).

For the remaining range \(p\ge5,B>t/2\), \(p^B>2p^2t^2\), as follows by taking binary logarithms and using \(2^{p-1}\ge2p+4\). Let \(D'=\max(4,\lfloor M/J\rfloor+1)\). Then \(1\le D'J-M\) is an integer, and \(D'C\le p^2t^2\). Thus
\[
 \delta-\nu/D'
 =\frac{p}{t(p-1)^2 B D'}\big[D'J-M+(M-D'C)x\big]
 \ \ge\frac{p}{2t(p-1)^2BD'}>0 .
\]
On the other hand \(\nu/\delta>M/J\) by (1), since \(C-J=(p-1)B>0\). Together these inequalities show \(D'=D_0\) and give the stated \(q\) bound. This is an arithmetic threshold and prime-size bound, not an exclusion of the resonant family. \(\square\)
