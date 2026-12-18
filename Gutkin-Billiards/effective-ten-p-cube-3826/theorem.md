# Gutkin at n=10p³−1: complete effective exception-free packet proof for p≥10^160

18 December 2026. Independently reconstructed in a cold audit; no priority claim. The B=5 argument also excludes that sector for all prime exponents uniformly once the packet-height estimate applies.

**Theorem.** The primitive reduced odd Gutkin polynomial at index \(n=10p^3-1\) is irreducible over \(\mathbb Q\) for every prime \(p\ge10^{160}\). The proof applies to all residue classes modulo eight and does not decide smaller primes in the order-eight case.

Set \(m=5p^3\), \(N=n-1=2(m-1)\). Assume that a proper grouping of the factors gives coprime integer leads \(1<L\le M\), \(LM=m-1\); let \(d\) be the degree corresponding to \(L\). Use the [odd evaluator 3626](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md), [height window 3637](https://github.com/blakestone-x/math/blob/dfcdf9af70043d6637dff36578114b1a7c5fc726/Gutkin-Billiards/minus-center-irreducibility-3637/theorem.md), [odd Newton packets 3795](https://github.com/blakestone-x/math/blob/dd2d889a30201e09409c2e39b623ae02cf6040cc/Gutkin-Billiards/odd-half-successor-newton-packets-3795/theorem.md), and [refined congruence 3799](https://github.com/blakestone-x/math/blob/805acae49d8f5dba211c799159421825dab765f9/Gutkin-Billiards/odd-refined-evaluator-and-two-adic-packets-3799/theorem.md).

**Order and congruences.** The evaluator gives \(L^N\equiv1\bmod p^3\), so the order of \(L\bmod p\) divides \(\gcd(8,p-1)\). Orders one or two require \(p^3\mid L\mp1\) by LTE, since \(p\nmid N\), impossible for \(1<L\le\sqrt{5p^3-1}\). In order four, \(p^3\mid L^2+1\), so \(v=(L^2+1)/p^3\in\{1,\ldots,5\}\), and \(L\mid5-v\) because \(v(5p^3-1)=5L^2+5-v\). If \(v<5\), then \(L\le4\), impossible for our \(p\); if \(v=5\), then \(L=M>1\), against coprimality. Thus the order is eight and \(p^3\mid L^4+1\).

Put \(J=(L^3-M)/p^3\), an integer since \(L^4+1=L(L^3-M)+5p^3\). Write \(L^4=-1+w\) with \(p^3\mid w\). Here \(N/4\) is an even integer and is congruent to \(-1/2\bmod p\). Consequently \(L^N\equiv1+w/2\bmod p^4\). Comparing \(L^N\equiv1+2m\eta\bmod p^4\) from 3799, where \(\eta\in\{0,1\}\), gives
\[
 L^4+1\equiv20\eta p^3\pmod{p^4},\qquad LJ\equiv20\eta-5\pmod p.
\]

**Degree-to-height gate.** Over the unramified splitting extension of the ten residual centers, each has one top packet of width \(p^2(p-1)\); the total remaining width at each is at most \(p^2\). This follows directly from 3795 with \(a=3,c=5\), including the shortened initial packets at \(\pm1\). Each component's local degree therefore differs from \(0\) or \(p^3\) by at most \(p^2\), so the rational grouped factor has \(d=Bp^3+E\), \(0\le B\le10\), \(|E|\le 10p^2+4\); the harmless +4 allows both offsets even if counted separately. As in 3820, put \(H=n\log L/\log(n/2)\); 3637 gives \(0\le H-d<5\), since \(H-d=(\log F(1)-\log\rho(F))/\log(n/2)\), \(1\le F(1)<n^3\), and \(1/2<\rho(F)\le1\). Also \(H<n/2\). It follows \(B\le5\) and, using \(n=10p^3-1\),
\[
 \left|\log L-\frac B{10}\log m\right|\le\epsilon:=\frac{3\log m}{p}.
\]
Indeed \(|H/n-B/10|\le(10p^2+10)/n\le2/p\) for \(p\ge3\), and \(|\log(n/2)-\log m|<1/m\).

**\(B\le3\).** Then \(L^4\le m^{6/5}e^{4\epsilon}<2m^{6/5}\) and \(|L^4+1-20\eta p^3|<p^4\). Hence the congruence forces exact equality. Modulo \(L\), since \(5p^3\equiv1\), this requires \(L\mid1-4\eta\), impossible as \(L>3\).

**\(B=4\).** The height gate gives \(L\le4p^{6/5}\), \(L\ge p^{6/5}/2\), \(M\le10p^{9/5}\). Let \(U=J^2-25L\). Since \(5\epsilon\le1\), the height gate gives \(|L^5/(25p^6)-1|\le10\epsilon\). Expanding \(J^2\) therefore gives
\[
 |U|\le 250L\epsilon + 2 L^3M/p^6 + M^2/p^6
 \le3000p^{1/5}\log m+1280p^{-3/5}+100p^{-12/5}.
\]
Modulo \(p\) the integer \(L\) is a common root of \(X^4+1\) and \(25X^3+UX^2-(20\eta-5)^2\), since \(L^2(J^2-25L)+25L^3=(LJ)^2\). The resultant is nonzero because \(X^4+1\) is irreducible over \(\mathbb Q\) and the other polynomial has degree three. Its absolute value is at most \((250+|U|)^4\) by evaluating at the four complex unit roots. But \(250+|U|\le5000p^{1/5}\log m\), and \((5000\log m)^4 < p^{1/5}\), so the nonzero integer resultant has magnitude less than \(p\), impossible.

**\(B=5\).** Use the *difference of the complementary leads*, \(T=M-L\), rather than the fourth-power remainder. Modulo \(p^3\),
\[
 T\equiv-(L+L^{-1}), \qquad T^2\equiv2
\]
because \(LM\equiv-1\) and \(L^{-2}\equiv-L^2\). Meanwhile \(L\ge\sqrt m e^{-\epsilon}\) and \(M=(m-1)/L\le\sqrt m e^\epsilon\), so
\[
 0\le T\le \sqrt m(e^\epsilon-e^{-\epsilon})\le3\sqrt m\,\epsilon.
\]
Thus \(T^2\le45p^3\epsilon^2 <p^3\) since \(\epsilon<1/10\), forcing \(T^2=2\), impossible. These same estimates exclude \(B=5\) for \(m=5p^a\) whenever the degree-to-height gate has \(\epsilon=3\log(m)/p<1/10\): the congruence is then modulo \(p^a\) and \(45p^a\epsilon^2<p^a\). This last observation is not full irreducibility for higher powers.

**Numerical threshold.** At \(P=10^{160}\), \(\log(5P^3)<1110\), \(P^{1/5}=10^{32}\), \((5000\cdot1110)^4 <10^{28}\), and \(\epsilon<1/10\) with \(e^{4\epsilon}<2\). Each indicated fixed power of \(\log(5p^3)\) divided by its corresponding positive power of \(p\) decreases on \(p\ge P\) by differentiation. In the first sector \(2\cdot5^{6/5}p^{-2/5}+p^{-4}+20p^{-1}<1\); the displayed height, lead and resultant inequalities thus apply uniformly. No finite factorization or approximate arithmetic is used.

Historical scope: [Borisov–Filaseta–Lam–Trifonov](https://people.math.sc.edu/filaseta/trifmaterial/papers/noncycl.pdf), Conjecture 3 and Theorem 4, and [Gutkin’s billiards paper](https://link.springer.com/content/pdf/10.1007/s00021-011-0071-0.pdf). Targeted primary-source search on 18 December 2026 did not find this explicit prime-cube progression; no priority claim. This extends the existing prime-square packet result 3820 but does not settle the unrestricted polynomial conjecture.
