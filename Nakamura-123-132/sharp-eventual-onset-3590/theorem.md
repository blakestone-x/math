# The exact starting index in Nakamura’s prescribed-pattern formula

Let \(a_{r,s}(n)\) count permutations of length \(n\) with exactly \(r\) occurrences of \(123\) and \(s\) of \(132\), allowing the empty permutation. Let \(P_{r,s}\) be the eventual polynomial from the [existing rank-code manuscript](https://github.com/blakestone-x/math/blob/0579a554b5a8aba6f16da15bbe278928d06d92e8/Nakamura-123-132/prescribed-patterns.tex). Set \(K=r+s\) and \(d=r-s\).

**Theorem.** The least nonnegative integer \(N\) for which \(a_{r,s}(n)=2^nP_{r,s}(n)\) at every \(n\ge N\) is \(K+1\), except when \(K=d^2\ge4\), in which case it is \(K\). The first exceptions are \((r,s)=(3,1),(1,3),(6,3),(3,6)\). This is the last-failure threshold, not a claim about isolated earlier coincidences.

## 1. Decode the two maximal-length classes

In the manuscript’s complemented zero-based rank code, an exceptional digit \(e\ge2\) starts a pending comparison of its \(e\) smaller values. A cluster starts with such a digit while nothing is pending and ends when all comparisons finish. A cluster of length \(L_c\) and cost \(K_c=\sum \binom e2\) has deficit \(\delta_c=K_c+1-L_c\). Telescope the potential “largest pending size minus one,” with value zero between clusters. The digit losses contributing to this deficit are \(1+\binom e2-e\) for the initial digit, zero for an active binary digit, \(\binom e2\) for later exceptional \(e<q\), and \(\binom e2-1-e+q\) for later exceptional \(e\ge q\), where \(q\) is the previous largest size.

Every exceptional digit \(e\ge4\) costs more than one. Digit 2 has loss zero when it starts a cluster or renews size 2, and one if it arrives under size 3. Digit 3 has loss one at the start or under size 2. Hence the complete zero-deficit words are \(2^\ell u\) with \(\ell\ge1\), \(u\in\{0,1\}\), where powers denote repeated digits. The complete one-deficit words are \(2^\ell 3u2^m v\) with \(\ell,m\ge0\) and \(u,v\in\{0,1\}\). Indeed one 3 is necessary for a first unit of loss, and while its size remains 3 no additional exceptional digit has zero loss. After the first binary step brings it to size 2, only renewals and the final resolution are possible.

Write \(x\) for original \(123\) and \(y\) for original \(132\). The pairs in the initial run resolve at \(u\), and those in the second run at \(v\); the 3-prefix contributes \(u+v\) inversions and hence \(u+v\) original \(123\) occurrences. Thus the cluster count series are
\[
 A=\frac{x}{1-x}+\frac{y}{1-y},\qquad B=yA^2
\]
for zero and one deficit, respectively. For example, the loss-one word has \(x\)-exponent \(u(\ell+1)+v(m+1)\), and \(y\)-exponent \(1+(1-u)(\ell+1)+(1-v)(m+1)\).

## 2. Subtract the boundary binomial tails

If a tuple has \(j\) clusters with total length \(L\), let \(\delta=K+j-L\). Its polynomial term is \(2^{-1-L}\binom{n-K-1+\delta}{j}\), while its normalized literal term is zero if \(n<L+1\). A nonfitting term with nonnegative upper index vanishes in both. Define
\[
 E(n)=2^{K+1}\bigl(P_{r,s}(n)-2^{-n}a_{r,s}(n)\bigr),\qquad
 H=(1+A/2)^{-1}=\frac{(1-x)(1-y)}{1-(x+y)/2}.
\]
For \(K\ge1\) at \(n=K\), the only possible discrepancy is \(\delta=0\), with binomial \(\binom{-1}{j}=(-1)^j\) and scaled factor \(2^{-j}\). Thus \(E(K)=[x^ry^s]H\). For \(K\ge2\) at \(n=K-1\), the zero-deficit binomial is \(\binom{-2}{j}=(-1)^j(j+1)\), yielding \(H^2\). A deficit-one tuple is an arbitrary zero-deficit sequence on either side of one special cluster, with binomial \(\binom{-1}{j}\) and factor \(2^{1-j}\); it contributes \(-BH^2\). Therefore
\[
 E(K-1)=[x^ry^s]\left(H^2-4y(1-H)^2\right).
\]

## 3. These discrepancies certify the last failure

Let \(T=1-(x+y)/2\) and \(w=(x-y)/2\). Then \(H=T-w^2/T\). In degree \(k\ge2\), the coefficient of \(x^i y^{k-i}\) in \(H\), divided by \(2^{-k}\binom ki\), equals
\[
 G(k,z)=\frac{k-z^2}{k(k-1)},\qquad z=2i-k.
\]
This follows by expanding \(w^2\) against the geometric series for \(T^{-1}\). In degree one the two coefficients equal \(-1/2\). Thus \(E(K)\ne0\) unless \(K=d^2\ge4\).

For the square cases use \(H^2=T^2-2w^2+w^4/T^2\). Its similarly normalized coefficient for \(k\ge3\) is
\[
 F(k,z)=\frac{z^4-(6k-8)z^2+3k(k-2)}{k(k-1)(k-2)}.
\]
For \(k=3\) both sides vanish (the only possible \(z\) are \(\pm1,\pm3\)). For \(k\ge4\), the signed four-selection sum in \(w^4/T^2\) is \(4!\) times the fourth elementary symmetric polynomial of \(i\) signs \(+1\) and \(k-i\) signs \(-1\). Their first four power sums are \(z,k,z,k\); Newton’s identities give the displayed numerator. The factor \(k-3\) from \(T^{-2}\) cancels the final factor of the fourth falling factorial in the denominator.

At \(K=d^2\ge4\) we have \(r,s>0\). The ratio of the coefficient normalizer after stripping one \(y\) to the original normalizer is \(2s/K=(K-d)/K\). Hence \(E(K-1)\), divided by \(2^{-K}\binom Kr\), is
\[
 F(K,d)-\frac{4(K-d)}{K}\bigl(F(K-1,d+1)-2G(K-1,d+1)\bigr)
 =\frac{6d^3+8d^2-26d-48}{d(d^2-2)(d^2-3)}.
\]
For the simplification, at \(K=d^2\) the first term is \(-2/(K-2)\); the remaining term is \(8(K-d)(K^2+2Kd-3K-10d-6)/[K(K-1)(K-2)(K-3)]\). The parentheses factor as \((d+1)(d^3+d^2-4d-6)\), and \(K-d=d(d-1)\). At \(d=2,-2\) the final expression is \(-5,3\), respectively. For \(d\ge3\) the numerator divided by \(d\) is \(6d^2+8d-26-48/d>0\). For \(d=-t\le-3\), it is \(6t^2-8t-26+48/t>0\), since \(6t^2-8t\ge30\). In particular the formula fails at \(K-1\) in every square exception.

The manuscript already proves all \(n\ge K+1\). At \(K=0\), \(P_{0,0}=1/2\) but \(a_{0,0}(0)=1\), giving least onset 1. This proves all cases.

## Verification

Run `node verify.js` for the independent replay through length nine and `node boundary-check.js` for a separate comparison of the two discrepancy identities, literal counts and closed-form algebra. These are finite tests, not the proof for all \(r,s\).

Brian Nakamura’s [original Conjecture 1](https://arxiv.org/pdf/1301.5080) asks for the eventual formula beginning at \(K+1\). The original manuscript proves that sufficiency and the degree; this supplement determines the exact least onset. There is no external review or historical-priority claim. The Lean artifact for the original manuscript does not formalize this supplement.
