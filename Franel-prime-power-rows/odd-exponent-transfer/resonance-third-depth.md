# From the third depth: a single possible exponent/depth pair, and complete rational roots through multiplier 10,001

Consider the [Franel full-row transfer](all-full-row-prime-isolation-775.md) at multiplier \(2\le a<p\), odd prime \(p\), branch \(0\le e<p-1\), and depths \(q\ge3,\ U=p^{q-1},P=pU\).

* **Every \(a,p\):** Across **all** these depths and branches, there is **at most one** pair \((q,m)\), \(m\ge2\) an integer, at which any branch can vanish. The candidate \(m\) is determined by \(a,p\) alone. This does not assert a zero in a surviving case; different branches at the same pair are not counted separately.
* **All multipliers \(2\le a\le10001\):** There is **no** such pair at all. The complete rational-zero classification in \(\mathbb Z_p\), at every eligible prime and every \(q\ge3\), is:
  * \(0\) exactly when \(e\) is odd, or \(e\) is even and \(\sum_{k=0}^{a-1}\omega(\binom{a-1}{k})^e=0\) in the cyclotomic field. The latter is an exact finite field-of-roots-of-unity test, e.g. cyclotomic polynomial divisibility, **not** merely a congruence modulo \(p\); it cannot occur for odd \(a\).
  * \(1\) exactly when \(\binom{a-1}{k}^{e-1}\equiv(-1)^{k(e-1)}\pmod p\) for every \(0\le k<a\).
  
  The tests at 0 and 1 are from [798](general-eventual-rational-798.md) (the all-depth zero test) and [805](uniform-integer-depth-two-805.md). [783](three-integer-roots-783.md) rules out negative integers, and [802](odd-prime-windows-802.md) rules out all nonintegral rationals since \(10001<4205000\). At larger multipliers the one-pair theorem concerns positive integers only. Depths one and two and irrational zeros are not classified here.

## A two-sided resonance window

Even multipliers and unsigned parity have no higher integer root by 805. At odd \(a=2b+1\) use [the prime's forced sign vector and depth parity](odd-signs-parity.md); if the vector fails, or has no adjacent equal signs, there is nothing to test. Let \(j\le b\) be the last adjacent equal pair, \(t=(a-2j)/a\), \(D(t)=((1+t)\log(1+t)+(1-t)\log(1-t))/2\), and \(R=e^{-D(t)}\). Put \(G=\cos(\pi/(2m))\). By [the tilted entropy ceiling](tilted-entropy-ceiling.md), an actual root has \(G<R,\ mt<\pi/2\). Set
\[
 W=\frac{aU}{m},\qquad \lambda=m\log(R/G)>0.
\]
A root must satisfy the following explicit two-sided window:
\[
 \boxed{\qquad \sqrt W/25<\exp(\lambda aU)<5000\sqrt W .\qquad} \tag{1}
\]
The bounds use absolute constants independent of \(a,p,q,m\).

Write \(N=aU-1,\ x=2^{-N}\binom{N}{N/2},\ c=2^{-N}\binom N{jU-1}\). If \(L\) is the ordinary globally alternating parent-minus-child gap, the tilted entropy proof gives \(|L|<(41/10)c^m\) at a root. Also \(|L|>c^m\): at the root it is four times the modulus of a real signed sum with last summand \(D_j\), the parent-minus-child alternating block difference. That block has \(D_j/c^m\ge1/2-e^{-U/2}\) by 807's convexity estimate, and all earlier blocks together at most \(c^m/(e^{2m}-1)\). For \(U\ge5,m\ge2\), four times the difference exceeds one.

The same right-sum representation as in the tilted entropy proof bounds **both** sides of the tip:
\[
 R^{aU}e^{-2\operatorname{atanh}t}\le c/x\le R^{aU}.
\]
Indeed \(2\sum_{s=1,3,\ldots,K}\operatorname{atanh}(s/(aU))\), \(K=(a-2j)U\), lies between the integral from 0 to \(K\) and that integral plus \(2\operatorname{atanh}t\). The upper estimate follows by comparing every summand except the last to the integral on the following interval of length two. Further, \(t<\pi/(2m)\le\pi/4<4/5\) and \(\operatorname{atanh}(t)/t\le\operatorname{atanh}(4/5)/(4/5)<3/2\) by its positive power series. Hence \(2m\operatorname{atanh}t<5\).

All small-width exceptions in the preceding tilted entropy proof were excluded **for every \(2\le m<3a\)**. In its three remaining uniform regimes, its Gaussian slice satisfies \(\sigma^{m-1}A\ge1/5\) and \(1/(1+m/[a(P-U)])>99/100\). Its lower bound before assuming \(G\ge R\) therefore gives
\[
 |L|/c^m>\tfrac{99}{500}\sqrt W\, e^{-\lambda aU},
\]
using \(\pi N/(2m)>W,\ G^{mN}R^{-maU}=G^{-m}e^{-\lambda aU}\) and \(G^{-m}\ge1\). Together with the necessary upper bound \(41/10\) this yields the left half of (1).

For the other direction we need an upper bound with the **same** Gaussian normalization, not just \(G^{mN}\). Write \(J_U=f^{*m}(\pi)\) for the \(m\)-fold convolution of \(f(\theta)=\cos(\theta/2)^N\). In this integral, unwrap all lifts \(\sum_i\theta_i=s=(2k+1)\pi,\ \theta_i\in[-\pi,\pi]\). A nondegenerate lift has \(|s|<m\pi\). At angle \(s/m\) use the tangent upper bound for \(\log\cos(\theta/2)\) with remainder at most \(-(\theta-s/m)^2/8\), since its second derivative is \(-\sec^2(\theta/2)/4\le-1/4\). On the slice the linear terms sum to zero. Enlarge the integration from the bounded slice to its entire Euclidean hyperplane in the first \(m-1\) coordinates. The Gaussian calculation of the tilted entropy proof, now with variance \(4/N\) and no truncation, bounds this lift by
\[
  \big(\sqrt{2/(\pi N)}\big)^m\sqrt{\pi N/(2m)}\,
  \cos(s/(2m))^{mN}.
\]
The sum of the last factors over all lifts is \(<3G^{mN}\). For \(k\ge0\) and \(s=(2k+1)\pi>0\), the ratio to the \(s=\pi\) term is at most \(\exp[-k(k+1)\pi^2N/(2m)]\) by integrating the logarithmic derivative bound \(-\tan(\theta/2)/2\le-\theta/4\) on the positive interval; use symmetry and \(N/m>1\) to sum the geometric majorant. Degenerate boundary lifts are null. Thus \(|L|\le2J_U\) by \(J_P\le J_U\).

The central Wallis integral bound \(x\ge\sqrt{2/(\pi(N+1))}\) follows by comparing \(\int_0^{\pi/2}\cos^N s\,ds=\pi x/2\) with \(\int_0^{\pi/2}\cos^{N+1}s\,ds=1/[(N+1)x]\) for even \(N\). Consequently \((\sqrt{2/(\pi N)}/x)^m\le e^{m/(2N)}<2\). Concavity of \(\log\cos v\) between 0 and \(\pi/4\) gives \(G^{-m}\le2\). Combining the estimates, the root bound \(|L|/c^m>1\) gives the right half of (1): the constant needed is at most \(2\cdot3\cdot2\cdot2\cdot e^5\sqrt{\pi/2}<5000\).

## The only possible exponent at depth three or beyond

Define \(\mu=\pi/(2\arccos R)\), and \(m_*=\lceil\mu\rceil-1\). If \(m_*<2\) nothing remains. Otherwise \(m<\mu\). If \(m\le m_*-1\), integrate \(d\log G_z/dz=(\pi/(2z^2))\tan(\pi/(2z))\ge\pi^2/(4z^3)\) from \(m\) to \(m+1\le\mu\). Then
\[
 \lambda\ge\frac{\pi^2(2m+1)}{8m(m+1)^2}>\frac{\pi^2}{4(m+1)^2}>\frac1{a^2}
\]
since \(m+1\le m_*<\pi a/2\). By (1), \(U/a<\log5000+\tfrac12\log(aU)\), impossible at \(q\ge3\). Indeed for \(a\ge13,\ U\ge p^2>a^2\), \(U/a-\tfrac12\log(aU)\) increases in \(U\) and starts at \(a-\tfrac32\log a>\log5000\), increasing from 13. For \(a=11\) use \(U\ge169\); for \(a\le9\) the tilted entropy proof already excluded \(U<256\) and \(U/9-\tfrac12\log(9U)>\log5000\) at and above 256. Hence a root, if one exists, has \(m=m_*\), independent of \(e,q\).

## All-depth, all-prime exhaustion for 2 through 10,001 at \(q\ge3\)

The [self-contained checker](verify-resonance-third-depth.cjs) determines \(m_*\) and an exclusive terminal width without enumerating hypothetical primes to an arbitrary limit. For each odd \(3\le a\le10001,\ 1\le j\le(a-1)/2\), compare \(a(-\log G_m)\) to
\(aD=a\log2+j\log j+(a-j)\log(a-j)-a\log a\). The largest integer \(m\ge2\) for which the first exceeds the second is \(m_*\). These frontiers are nondecreasing in \(j\). The checker certifies strict inequality on both sides of each frontier with outward-rounded \(2^{-96}\) intervals. It encloses \(\pi\) by Machin's identity and alternating arctangent sums, then \(\cos(\pi/(2m))\) between odd- and even-truncation Taylor bounds. Integer logs are range-reduced by an exactly checked power of two; all remaining logs use \(2\operatorname{atanh}(v)\) with \(0\le v\le1/3\), 36 positive terms and an explicit remainder \(<2^{-96}\). No float-based equalities or assumed rounding buffers decide any profile.

For the surviving integer take a positive rational lower bound \(B\le a\lambda=m(a(-\log G_m)-aD)\). Any width with \(BU\ge20+\log_2(aU)\) fails (1), since this exceeds \(\log5000+\tfrac12\log(aU/m)\); the inequality continues to hold at larger real widths because its left-minus-right derivative is positive once \(BU\ge20\). The first test is at \((a+1)^2\), a lower bound on \(p^2\). If needed the tested width doubles until the cutoff inequality holds. Every required \(p\) then has \(a<p<\sqrt{\text{cutoff}}\); the exponent and depth of every checked row are exact.

There are 12,502,500 last-block profiles. 9,753,204 have \(m_*\ge2\), and all but 178 of these already fail before the first width. The largest exclusive terminal width is 377,291,776 at \(a=9711,j=4855,m_*=15254\). Among 36,227 bounded \((a,j,p,U)\) profiles, 34,743 are impossible by depth parity in 807 and 1,303 more by the actual prime's phase vector/last pair. The remaining **181** are tested using the two normalized Lucas engines of the tilted entropy proof, with the normalizer exponents reduced by Fermat before multiplication to keep all integer arithmetic exact. Seven survive the auxiliary prime 101 and none survive 103. This finishes the complete rational classification in the stated range. [Replay](resonance-third-depth.out); run `node verify-resonance-third-depth.cjs` with no dependencies or input files (roughly a minute on a modern machine).

## At most one depth for all remaining multipliers

For \(a>10001\), a potential pair at \(q\ge3\) has \(W>U/2\ge p^2/2>10^6\). Suppose two widths satisfy (1) at the forced exponent \(m_*\), and write \(U_2=rU_1,\ r\ge p\ge5\). The lower bound at the smaller width, raised to \(r\), contradicts the upper bound at the larger width: for \(W_1\ge10^6\),
\[
 W_1^{r-1}> r\,5000^2\,25^{2r}.
\]
This holds at \(W_1=10^6,r=5\) by integer comparison and persists as \(r\) increases, since \(W_1/625>(r+1)/r\). Smaller multipliers already have no pair at all. Thus the one-pair bound holds universally. When needed (1) can be tested without transcendental equality ambiguities by squaring: \((R/G)^{2maU}\) is algebraic, and its necessary bounds are the rationals \(W/625\) and \(5000^2W\).
