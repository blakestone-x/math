# First and last sign changes constrain positive-depth Franel exceptions

In the [full-row transfer](all-full-row-prime-isolation-775.md), take \(q\ge2,\ U=p^{q-1},\ P=pU,\ 2\le a<p\), \(p\) odd prime. Every higher integer root \(m\ge2\) would require odd \(a=2b+1\), signed local parity and the real symmetric signs \(s_1,\ldots,s_{b+1}\) of [807](odd-signs-parity.md). The first sign is 1. Among adjacent **equal** pairs in this half-list write \(h\) for the first and \(j\) for the last; if there is no such pair, 807 already excludes a root. Set \(G=\cos(\pi/(2m))\).

For every \(\epsilon>0\), uniformly at all sufficiently large primes \(p\), any such root requires
\[
     ph < (1+\epsilon)am\log(2G),\qquad
     ph(a-2j)<\big(\tfrac{\pi}{2}\log2+\epsilon\big)a^2 .
\]
Thus at \(m=3\), a surviving root must have \(h=1\): the sign of the second binomial coefficient \(a-1\) must be \(+1\). If the half-list has **a single equal adjacent pair**, it must be the final pair \(h=j=b\), and then \(p<(\pi\log2+\epsilon)a\). These are necessary conditions, not existence claims.

## No simultaneous zero at the two widths

At a transfer root write \(W=aU/m,\ R=a/[2j^{j/a}(a-j)^{(a-j)/a}],\ t=(a-2j)/a,\ \lambda=m\log(R/G)\). By [809](tilted-entropy-ceiling.md) \(R>G,\ mt<\pi/2\); by [811](resonance-third-depth.md) \(\exp(\lambda aU)>\sqrt W/25\). We show that at any such root with \(W\ge2^{20}\), the unnormalized child \(H_P\) and parent \(H_U\) cannot vanish separately, **without** requiring \(p\ge40m\).

Let \(n=aP-1,\ x\) be the normalized peak probability, \(c\) the last nonzero corrected outer tip at \(jP-1\), and \(J_P\) the normalized ordinary alternating magnitude of the child. As in [the product proof](quadratic-prime-region.md), a zero child forces \(J_P>c^m\) by the convex last outer block and the geometric bound on earlier corrections. Now use the **single-width** Fourier inequality established in [811's upper-bound proof](resonance-third-depth.md):
\[
 J_P\le 3\,G^{mn}\left(\sqrt{2/(\pi n)}\right)^m
                              \sqrt{\pi n/(2m)} .
\]
It applies to the single width, not just a transfer difference: log cosine has second derivative at most \(-1/4\), each odd-angle-sum lift is bounded by a full Gaussian slice, and the sum of the lift peak factors is \(<3G^{mn}\) when \(n/m>1\), as here. The Wallis inequality \(x\ge\sqrt{2/(\pi(n+1))}\) and \(n/m>1\) give \((\sqrt{2/(\pi n)}/x)^m<2\). Also \(c/x\ge R^{aP}e^{-2\operatorname{atanh} t}\). By \(mt<\pi/2,\ t<\pi/4<4/5\), we have \(2m\operatorname{atanh}t<5\), as in 811; \(G^{-m}\le2\). Thus
\[
 \frac{J_P}{c^m}<
   12e^5\sqrt{\pi/2}\,\sqrt{pW}\, e^{-\lambda aP}
 <2500\sqrt{pW}\, e^{-\lambda aP}.
\]
A zero therefore requires \((\sqrt W/25)^p<2500\sqrt{pW}\). This is impossible at \(W\ge2^{20},\ p\ge5\): the ratio of the left side to the right grows with \(W\), and at \(W=2^{20}\) it grows at each integer increase of \(p\) by a factor \(>(1024/25)/\sqrt2>1\); the inequality fails already at \(p=5\) since \(40^5>2500\cdot3\cdot1024\). All eligible odd multipliers have \(p\ge5\). Consequently at a transfer root in this explicit range, \(H_U,H_P\) are both nonzero.

## A longer prime interval from the first equal pair

The first \(h\) signs are \(1,-1,1,-1,\ldots\). At odd width \(P\) these local block phases turn the local sign into the globally alternating sign on the entire first \(hP\) entries. Pick any odd prime \((a-h)P<\ell<aP\), and put \(d=aP-1-\ell\). As \(h\le b\), \(d<\ell\) and the only indices of binomial coefficients not divisible by \(\ell\) lie in the first \(d+1\le hP\) entries and their reflections. The two strips have equal weighted terms by reflection, and the first reduces to the global alternating sum of the odd-index row \(d\). It vanishes modulo \(\ell\). Thus every such prime divides \(H_U\) at a transfer root, exactly as in [the original interval](quadratic-prime-region.md). Write \(D_h\) for their product.

The [uniform signed-parent estimate](square-global-finiteness.md) gives \(|H_U|<35000(2G)^{maU}\sqrt{aU/m}\). Hence an explicit exclusion criterion is
\[
   W\ge2^{20},\qquad D_h>35000(2G)^{maU}\sqrt{aU/m}.
\]
Indeed these inequalities force simultaneous zero by divisibility in the ordinary integers, contradicting the preceding section.

As \(p\to\infty,\ W>U/2\to\infty\) uniformly. Also \(\log D_h\ge(1-o(1))hP\) uniformly: the interval starts at \(x=(a-h)P\ge aP/2\), ends below \(2x\), and has length \(hP\ge P>x^{2/3}\). The partition argument (into pieces of size about \(x^{3/5}\)) from [the quadratic-region proof](quadratic-prime-region.md) suffices. If \(ph\ge(1+\epsilon)am\log(2G)\), the logarithm of the positive bound for \(|H_U|\) is \(\le hP/(1+\epsilon)+O(\log P)\). This contradicts the explicit criterion, proving the first inequality. Compose it with \(m<\pi a/[2(a-2j)]\) for the second. The cube consequence uses \(3\log(2G)=(3/2)\log3<2\), \(p>a\), and sufficiently small fixed tolerance.

For the single-pair case, bounded \(a\) and increasingly large \(p\) are excluded by [799](general-large-prime-rational-799.md); thus it suffices to consider large \(a\). If \(h=j=1\), \(m<\pi a/[2(a-2)]<2\). If \(2\le h=j\le b-1\), concavity gives \(h(a-2h)\ge\min(2a-8,3(a-3)/2)\), greater than \(1.2a\) for large \(a\). This is incompatible with the second inequality, \(p>a\), and \((\pi/2)\log2<1.1\). Only \(h=j=b\) remains, giving \(p<(\pi\log2+\epsilon)a\) after an arbitrarily small adjustment to the tolerance.

[Exact sign-run and prime-strip tests](verify-first-last-sign-runs.cjs) / [replay](first-last-sign-runs.out).