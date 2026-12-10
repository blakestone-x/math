# A prime-dependent entropy ceiling for higher integer Franel roots

In the [full-row transfer](all-full-row-prime-isolation-775.md) let \(2\le a<p\), \(p\) odd prime, \(P=p^q,\ U=P/p\), branch \(e\bmod p-1\). 

**Global consequence.** At **every** eligible multiplier, prime, depth, and branch, a positive integer root satisfies \(m<\pi a/2\).

**Stronger prime-specific theorem.** At \(q\ge2\) the only case not already excluded for \(m\ge2\) by [805](uniform-integer-depth-two-805.md) and [807](odd-signs-parity.md) has odd \(a=2b+1\), odd \(e-m\), and the unique real vector of block signs described there. Let \(j\le b\) be its last equal adjacent pair, in the one-based indexing of 807. Put
\[
 t=(a-2j)/a,\qquad D(t)=\tfrac12[(1+t)\log(1+t)+(1-t)\log(1-t)],\qquad
 R_j=e^{-D(t)}=\frac{a}{2j^{j/a}(a-j)^{(a-j)/a}} .
\]
Necessarily
\[
 \cos\!\left(\frac{\pi}{2m}\right)<R_j,\qquad
 m<\frac{\pi}{2\arccos R_j}<\frac{\pi a}{2(a-2j)} .
\]
In particular \(R_j\le1/\sqrt2\) excludes **all** integer \(m\ge2\) for that sign vector. This test is exact in integers: it is equivalent to \(a^{2a}\le 2^a j^{2j}(a-j)^{2(a-j)}\). Surviving the ceiling is not evidence of a root. No irrational-zero claim is made.

We use [808's linear ceiling](linear-integer-ceiling.md) to restrict the remaining argument to \(2\le m<3a\). At depth one, its stronger \(m<a/2\) applies for \(a\ge9\). For \(2\le a\le8\) the [checker](verify-tilted-entropy-ceiling.cjs) applies 808's depth-one central triangle at \(m=\lceil3a/2\rceil\) and the smallest eligible prime. The worst-case parent modulus relative to \(x_1^m\) is bounded below by the number of equal central binomials minus the sum of the \(m\)-th powers of all noncentral ratios to the peak; this bound is nondecreasing with \(m\). The child upper bound relative to \(x_1^m\) is \(x_P^{m-1}/x_1^m\), decreasing in \(m\) and nonincreasing in \(P\). Thus those seven exact comparisons exclude all larger integers and primes; the global result at depth one follows. We now take \(q\ge2\).

### Necessary comparison: the ordinary Fourier gap versus the last discrepant tip

Set \(N=aU-1,\ x=2^{-N}\binom{N}{N/2}\), and \(c_i=2^{-N}\binom{N}{iU-1}\). Let \(L\) be the ordinary globally alternating normalized parent-minus-child moment of exponent \(m\). By [807](odd-signs-parity.md), after cancellation of the central block against a unit sign times \(L\), the signed transfer difference consists only of noncentral block differences through \(j\); each coefficient has modulus at most 4 including reflection. Each block difference has magnitude at most its parent tip to the \(m\)-th power, and successive earlier tips have ratios \(<e^{-2}\), as in 805. A zero must therefore satisfy
\[
 |L|\le4\sum_{i\le j}c_i^m<\frac{41}{10}c_j^m
\]
since \(m\ge2,\ e^4>50\).

Here an exact relative-entropy inequality improves estimates using just a quadratic tail:
\[
 c_j/x\le \exp[-aU D(t)-t].
\]
Indeed put \(K=(a-2j)U\), an odd integer. There are \((K+1)/2\) backward steps from the center to the tip, so the logarithm of \(x/c_j\) is \(2\sum_{s=1,3,\ldots,K}\operatorname{atanh}(s/(aU))\). For every nonnegative increasing function \(g\) this odd-index right sum with weight 2 dominates \(\int_0^K g(v)\,dv\), by partitioning at \(1,3,\ldots,K\). Apply this to the increasing nonnegative remainder after subtracting \(v/(aU)\) from \(\operatorname{atanh}(v/(aU))\). For the linear part the right sum exceeds the integral by precisely \((K+1/2)/(aU)>t\). The full integral is \(aU D(t)\), as \(D'(t)=\operatorname{atanh}t\).

Write \(G=\cos(\pi/(2m))\). Suppose \(G\ge R_j\). Then \(mt>3/2\). To see this, if \(mt\le3/2,\ m\ge3\), then \(t\le1/2\) and the entropy series \(\sum_{k\ge1} t^{2k}/[(2k-1)2k]\) gives \(D(t)\le t^2(1/2+t^2/[12(1-t^2)])\le19t^2/36\). Hence \(m^2 D(t)\le19/16<\pi^2/8\), contradicting \(-\log G\ge\pi^2/(8m^2)\). At \(m=2,\ t\le3/4\), we have \(D(t)\le D(3/4)<(\log2)/2=-\log G\) since \(7^7<2^{20}\). This proves the assertion in both cases.

### A tilted Gaussian on the angular slice

As in 808, let \(J_U=f^{*m}(\pi)\) for \(f(\theta)=\cos(\theta/2)^N\), on the \(2\pi\)-circle with normalized Haar measure. The ordinary absolute gap satisfies \(|L|\ge J_U/(1+m/[a(P-U)])\), regardless of the signs of the parent and child central coefficients. Write
\[
 \theta_0=\pi/m,\qquad d=\sqrt{8\log(3a)/N},\qquad
 \sigma=\cos((\theta_0+d)/2).
\]
We use the integral bound in the ranges below, where \(\theta_0+d<2\). For \(|y|\le d\), Taylor's theorem and the bound on the second derivative of \(\log\cos(\theta/2)\) give
\[
 \log\cos((\theta_0+y)/2)\ge \log G-\tfrac12\tan(\theta_0/2)y-y^2/(8\sigma^2).
\]
Restrict to one Euclidean lift with \(\theta_i=\theta_0+y_i,\ \sum_i y_i=0,\ |y_i|\le d\). The linear term cancels **exactly**, independently of \(N\). This restricted lift contributes to the nonnegative torus convolution as in 808. With \(v=4\sigma^2/N\), normalize the remaining factors \(\exp[-y_i^2/(2v)]\) as independent Gaussians. Their sum has density \(1/\sqrt{2\pi m v}\) at zero; multiplying this by \((2\pi v)^{m/2}\) gives the integral over the whole slice in the first \(m-1\) coordinates with \(y_m=-\sum_{i<m}y_i\). In the conditional Gaussian law on this slice each marginal has variance \(v(1-1/m)\le4/N\), by orthogonal projection off the all-ones direction. The Mills bound and union bound show that the restricted slice retains probability at least
\[
 A=1-\frac1{\sqrt{\pi\log(3a)}} .
\]
Indeed each marginal tail is at most \(\sqrt{2/\pi}\,[2/(d\sqrt N)]\,e^{-Nd^2/8}\), and \(m<3a\). Multiplying by the Haar factor \((2\pi)^{1-m}\) gives
\[
 J_U\ge G^{mN}\left(\sqrt{2/(\pi N)}\right)^m
 \sqrt{\frac{\pi N}{2m}}\;\sigma^{m-1}A .
\]
Now \(x\le\sqrt{2/(\pi N)}\) by the even-binomial Gaussian integral in 808. Under the hypothesis \(G\ge R_j\), \(G^N e^{aU D(t)}\ge1\). Dividing the lower bound by our tip inequality therefore yields
\[
 \frac{|L|}{c_j^m}\ge
 \frac{\sqrt{\pi N/(2m)}}{1+m/[a(P-U)]}\,\sigma^{m-1} A e^{mt}.
 \tag{*}
\]

### Uniform constants, then the finite edge

For \(s=\theta_0+d\le2\), \(\cos(s/2)\ge1-s^2/8\), and convexity of \(-\log(1-z)\) on \(0\le z\le1/2\) gives \(\log\sigma\ge-(\log2)s^2/4>-7s^2/40\). Also
\[
 (m-1)s^2\le\pi^2/4+2\pi d+3a d^2,
\]
since \((m-1)/m^2\le1/4\). In the three ranges below the denominator factor \(1/(1+m/[a(P-U)])>99/100\), since \(m/(a(P-U))<3/(aU)\). Also \(e^{mt}>e^{3/2}>22/5\).

* For \(a\ge49\), \(N>a^2\) and \(d<1/7,\ 3ad^2<5/2\): check at 49 using \(\log147<5\), then use monotonicity of \(\log(3a)/a^k\) for \(k=1,2\). Thus \(s<2,\ (m-1)s^2<6,\ \sigma^{m-1}>1/3\), \(A>2/3\), and \(\sqrt{\pi N/(2m)}>\sqrt{a/2}>49/10\). These bounds give \((*)>41/10\).
* For \(11\le a<49,\ U\ge4a\) we have \(N>(39/10)a^2,\ d<1/4,\ 3ad^2<2\); check at 11 with \(\log33<7/2\), then the same monotonicity. Hence \(s<2,\ (m-1)s^2<61/10,\ \sigma^{m-1}>1/3\) (use \(e^{427/400}<3\)). Again \(A>2/3\) and \(\sqrt{\pi N/(2m)}>\sqrt{(39/10)a/2}>46/10\); \((*)>41/10\).
* For \(3\le a<11,\ U\ge256,\ N\ge767\), we have \(d<21/100,\ 3ad^2<38/100\) by \(\log27<4\). Then \(s<2,\ (m-1)s^2<4.2,\ \sigma^{m-1}>2/5,\ A>1/2\), and the square root exceeds 11. These bounds more than suffice.

For the remaining 567 \((a,p,U)\) profiles we exclude **all** \(2\le m<3a\), even without the entropy hypothesis. The [finite certificate](verify-tilted-entropy-ceiling.cjs) enumerates exactly \(3\le a<11,\ U<256\) and \(11\le a<49,\ U<4a\) with odd \(a<p,\ U=p^{q-1},q\ge2\). Of 36,903 exponent profiles, 23,474 are already impossible by 807's real-phase and depth-parity conditions. Each remaining profile has one possible sign vector. For each of those 13,429 comparisons the two engines evaluate the unnormalized signed moment of the child minus \(2^{a(P-U)m}\) times its parent. One uses Pascal digit tables and most-significant-digit Lucas prefixes, the other factorial/inverse digit tables and a recursive least-significant-digit split with separately normalized parent and child. For an auxiliary odd prime the signed digit factors multiply because digit sum has the parity of the whole index; local block signs are restored from global signed prefixes by \((-1)^{j-1}\). The integer residues agree (after normalization) at each stage; 313 survive 101, 56 survive 103, 2 survive 107, and none survive 109. These nonzero reductions are exclusions, not rounded numerical gap estimates. [Recorded replay](tilted-entropy-ceiling.out).

This proves \(G<R_j\) in all cases. Finally \(D(t)>-\log\cos t\) for \(0<t<1\): both vanish at zero, while \(D'(t)=\operatorname{atanh}t>\tan t\), by \(1/(1-t^2)>\sec^2t\) from \(\sin t<t\). Hence \(\arccos R_j>t\); inverting the increasing function \(G_m\) gives the prime-specific bound and the global \(\pi a/2\) bound.
