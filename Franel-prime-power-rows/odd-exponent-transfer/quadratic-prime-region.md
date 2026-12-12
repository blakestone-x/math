# A quadratic large-prime region, uniform from Franel depth two onward

Let \(2\le a<p\), \(p\) odd prime, \(q\ge2\), \(U=p^{q-1}, P=pU\). In the [full-row transfer](all-full-row-prime-isolation-775.md), for every fixed \(\epsilon>0\), **uniformly** for all sufficiently large primes \(p\), every depth and branch, an integer root \(m\ge2\) must satisfy
\[
                  p<(\log2+\epsilon)am .
\]
Consequently all rational roots in \(\mathbb Z_p\) are standard when
\[
             p\ge\big(\tfrac{\pi}{2}\log2+\epsilon\big)a^2
\]
and \(p\) is sufficiently large in terms of \(\epsilon\) only. The leading coefficient in this sufficient condition is about 1.089, not claimed optimal. Neither the unspecified asymptotic threshold nor the numerical leading coefficient is asserted to work for all smaller primes.

A sharpened necessary condition uses the one-based index \(j\) of the [last adjacent equal pair](odd-signs-parity.md): for sufficiently large \(p\), an actual higher root requires
\[
          p(a-2j)<\big(\tfrac{\pi}{2}\log2+\epsilon\big)a^2 .
\]
This excludes roots even below the uniform quadratic boundary in many sign profiles. It does not classify all primes or depth one.

## A divisibility sieve in the whole cyclotomic integer ring

Use \(n_T=aT-1\) and the unnormalized signed numerator
\[
 H_T=\sum_{i=0}^{a-1} w_i
       \sum_{k=0}^{T-1}(-1)^k\binom{n_T}{iT+k}^{m},\qquad
 w_i=\omega(\binom{a-1}{i})^{e-m}.
\]
The \(w_i\) are symmetric roots of unity with \(w_0=w_{a-1}=1\). This local formula applies at odd \(e-m\); at a transfer zero \(H_P=2^{ma(P-U)}H_U\). By [805](uniform-integer-depth-two-805.md) the only higher root in the stated depth range would have odd \(a\) and odd \(e-m\). The following divisibility argument even allows nonreal interior phases and works at depth one as an isolated implication.

For each prime \((a-1)P<\ell<aP\) put \(d=n_P-\ell\). It is odd, \(1\le d<P\), and \(d<\ell\). The binomial row index is \(\ell+d<2\ell\); modulo \(\ell\) only indices \(0,\ldots,d,\ell,\ldots,\ell+d\) can contribute, by Lucas. These short strips lie within the first and last blocks, with equal local signs under reflection (since \(P\) is odd). The residue in the full ring of cyclotomic integers is therefore
\[
 H_P\equiv2\sum_{k=0}^d(-1)^k\binom dk^m=0\pmod\ell
\]
by reflection inside the odd-index row \(d\). No prime above \(\ell\), specialization of phases, or assumption of a real profile is required. If \(H_P=2^{ma(P-U)}H_U\), each \(\ell\) divides \(H_U\) as an algebraic integer since \(\ell\) is odd. These distinct rational-prime ideals \(\ell\mathcal O\) are pairwise comaximal, so their entire product
\[
                      D=\prod_{(a-1)P<\ell<aP}\ell
\]
divides \(H_U\). If \(D>2^{m(aU-1)}\), then \(H_U=0\): every conjugate of \(H_U\) is bounded by \(\sum_k\binom{aU-1}k^m\le2^{m(aU-1)}\); thus \(H_U/D\), if nonzero, is an algebraic integer all of whose conjugates have modulus \(<1\), impossible by its nonzero integer norm. In particular a transfer root under this product condition would force \(H_P=0\) as well.

## Two incompatible inequalities

Write \(G=\cos(\pi/(2m))\), \(R=a/[2j^{j/a}(a-j)^{(a-j)/a}]\), \(\lambda=m\log(R/G)\). By [807](odd-signs-parity.md) a potential higher root has a real symmetric sign profile, with a final equal adjacent pair \(j,j+1\); all later signs alternate up to the center. By [809](tilted-entropy-ceiling.md), \(G<R\) and \(m<\pi a/[2(a-2j)]\le\pi a/2<2a\). The [resonance theorem](resonance-third-depth.md), specifically the lower-bound argument in its Section “A two-sided resonance window” (which uses the depth-two tilted-entropy regimes, not the subsequent depth-three exponent restriction), gives
\[
              \lambda aU>\tfrac12\log(aU/m)-\log25.
\]
If \(U\ge2^{24}\), this is \(>\tfrac14\log U\): \(a/m>1/2\) and \(U^{1/4}>25\sqrt2\).

Here is the competing inequality when \(H_P=0\). Set \(N=aP-1\), \(c=2^{-N}\binom N{jP-1}\) and \(x=2^{-N}\binom N{N/2}\). Normalize the center sign to \(+1\); compare the signed child with the global alternating row, matching its center sign. The last nonzero left-block correction is at the same \(j\) (all signs after \(j\) alternate). Its coefficient, with reflection, has modulus 4. The odd alternating block of increasing convex masses has modulus at least half the tip \(c^m\), while all earlier left blocks together have magnitude \(\le c^m/(e^{2m}-1)\); see [807](odd-signs-parity.md) or the direct [child-alone proof](first-depth-prime-height.md). These single-row estimates apply at \(P>a\), independently of which depth supplied that row. Thus the absolute ordinary alternating moment \(J\), if the twisted child vanishes, is greater than \(4(1/2-1/(e^{2m}-1))c^m>c^m\). On the other hand \(J\le G^{mN}\) by the \(m\)-fold convolution at \(\pi\) of \(\cos(\theta/2)^N\) and log concavity on the principal lifts. The [two-sided tip comparison](resonance-third-depth.md) yields
\[
                 c\ge xR^{N+1}\tfrac{j}{a-j}
                  \ge\frac{R^{N+1}}{a(N+1)}.
\]
It follows that \(N\log(R/G)<\log(a(N+1)/R)\le\log(2a^2pU)\), using \(R\ge1/2\). Since \(a<p\le U\), \((N+1)/N<2\), we obtain
\[
                \lambda aP<10m\log U.
\]
Multiplying the lower bound at \(U\) by \(p\) shows that \(p<40m\) whenever a root also has \(H_P=0,\ U\ge2^{24}\).

In particular here is an **explicit finite nonasymptotic criterion** at any eligible depth \(q\ge2\): if \(U\ge2^{24},\ p\ge40m,\ D>2^{m(aU-1)}\), no branch can vanish at \(m\ge2\).

## Uniform asymptotic for the prime product

Put \(x=(a-1)P\); then \(P>x^{2/3}\) because \(q\ge2\) gives \(a<p\le\sqrt P\). The prime-counting corollary of [Guth and Maynard, Corollary 1.3](https://arxiv.org/html/2405.20552v2) gives \(\log D\ge(1-o(1))P\) uniformly as \(p\to\infty\): the factors have logs at least \(\log x\). To apply their stated range \(x^{17/30+\delta}\le y\le x^{0.99}\) without assuming \(P\le x^{0.99}\), choose \(L=x^{3/5}\), \(k=\lfloor P/L\rfloor\), and split into \(k\) consecutive equal subintervals of length \(h=P/k\in[L,2L]\) for large \(x\). All starting points \(v\) are between \(x\) and \(2x\); their lengths satisfy \(v^{17/30+1/60}<h<v^{0.99}\) uniformly for large \(x\). Summing their prime counts \(h(1+o(1))/\log v\) yields \((1-o(1))P/\log x\). Endpoints of the full window are composite. Only this lower bound is used.

If \(p\ge(\log2+\epsilon)am\), then \(m(aU-1)\log2<P\log2/(\log2+\epsilon)\), strictly below \(\log D\) at uniformly large \(p\). Also \(m<2a\) implies \(m^2<2ma\le2p/(\log2+\epsilon)\), so \(p\ge40m\) and \(U\ge2^{24}\) uniformly for sufficiently large \(p\). The finite criterion proves the claimed obstruction. Compose it with \(m<\pi a/[2(a-2j)]\), choosing the small tolerance in the first estimate appropriately for the requested tolerance in the second.

Finally [802](odd-prime-windows-802.md) excludes noninteger rationals for every sufficiently large prime \(p\), uniformly in every \(a<p,\ q\ge2\). Negative integers are excluded by [783](three-integer-roots-783.md). The [standard tests](uniform-integer-depth-two-805.md) are: \(1\) iff \(\binom{a-1}{i}^{e-1}\equiv(-1)^{i(e-1)}\pmod p\) for every \(i\); \(0\) iff \(e\) is odd or the even-branch cyclotomic integer \(\sum_i\omega(\binom{a-1}{i})^e\) is exactly zero. No assertion is made about irrational roots.

[Optional exact modular regression](verify-quadratic-prime-region.cjs) / [replay](quadratic-prime-region.out). This finite regression is not a proof of the uniform short-interval estimate.