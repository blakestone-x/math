# A quadratic bound in the exponent, and a smaller rational-root region

Let \(2\le a<p\), \(p\) an odd prime, \(q\ge2,\ U=p^{q-1}, P=pU\). Every hypothetical higher integer root \(m\ge2\) of the full-row transfer satisfies the **explicit** necessary inequality
\[
 \frac{\pi^2}{8}p<m^2\log 2+\frac ma(10+\log p).                  \tag{1}
\]
In particular **no** \(m=2,\ldots,23\) is a root for any multiplier, prime, branch or depth \(q\ge2\). For **every fixed \(m\ge2\)**, only finitely many parameter tuples \((a,p,q,e)\) at those depths can be exceptions. In fact \(p\le (8\log2/\pi^2)m^2+O(\log(2m))\) with an absolute error constant. This statement concerns the real-sign, positive-parent-depth regime: it is not deduced for \(q=1\) or general complex cyclotomic parent heights.

There is also a combined asymptotic obstruction. If \(h,j\) are the first and last equal adjacent pairs of the real half-profile, \(k=a-2j\), then along any surviving roots as \(p\to\infty\), uniformly
\[
  p\left(\frac{h}{am}+\frac{\pi^2}{8m^2}\right)\le\log 2+o(1),
 \qquad
  p\left(k^2+\frac4\pi hk\right)\le(2\log2+o(1))a^2.              \tag{2}
\]
Thus for any \(\epsilon>0\), at all sufficiently large primes
\[
             p\ge \left(\frac{2\log 2}{1+4/\pi}+\epsilon\right)a^2
\]
gives the standard *complete rational* classification, uniformly over all \(a<p,\ q\ge2\) and branches. The coefficient is approximately 0.610. This is a sufficient region, not an optimality claim.

## Compare the integer parent height to the *child* at an actual equality

By [805](uniform-integer-depth-two-805.md) and [807](odd-signs-parity.md) the only possible higher roots have odd \(a\), signed parity, and real signs. By [the global nonvanishing corollary](singly-exponential-cutoff.md), the unnormalized parent \(H_U\) at such a root is a **nonzero ordinary integer**. Let \(Z_P\) be the normalized child, so \(|H_U|=2^{m(aU-1)}|Z_P|\). Use the spectral parameters \(t=(a-2j)/a,\ R=e^{-D(t)},\ G=\cos(\pi/(2m))\); [809](tilted-entropy-ceiling.md) gives \(G<R,\ m<\pi a/(2k)<2a\). The globally alternating child has modulus at most \(G^{m(aP-1)}\le2R^{maP}\) by circle convolution and \(G^{-m}\le2\). Relative to the centered reference, the paired outer corrections run only through \(j\), with magnitudes bounded by four times their tip powers. The final tip is at most \(R^{aP}\) by the entropy bound, earlier tips decay by \(e^{-2}\) per block, and \(4/(1-e^{-2m})<5\). Hence
\[
            1\le |H_U| <7\,(2^{aU}R^{aP})^m .                    \tag{3}
\]
This uses more than the parent-only bound \(2^{m(aU-1)}\): the same value has to be the much smaller normalized child.

Write \(W=aU/m,\ \lambda=m\log(R/G)\). The upper [resonance inequality](resonance-third-depth.md) is \(\lambda aU<\log5000+\frac12\log W\). Taking logs of the positive bound (3) thus gives
\[
 p(-\log G)<\log2+
      \frac{\log7+p(\log5000+\frac12\log(aU/m))}{maU}.
\]
The function \((\log5000+\frac12\log(aV/m))/V\) decreases for \(V\ge p\) since \(m<2a\). At \(U\ge p\), the error is at most
\[
   \frac{\log7/p+\log5000+\frac12\log(ap/m)}{ma}
                        <\frac{10+\log p}{ma}.
\]
The lower bound \(-\log G\ge\pi^2/(8m^2)\) proves (1).

## Absolute corollaries and explicit cutoff arithmetic

As \(m/a<2\), (1) bounds \(p\) by \(c m^2+C(10+\log p)\), \(c=8\log2/\pi^2,\ C=16/\pi^2\). For sufficiently large \(p\) the error is at most \(p/2\), so \(p=O(m^2)\); substituting this back yields \(p\le cm^2+O(\log(2m))\). Thus at fixed \(m\) the prime, then \(a<p\), have finitely many choices. For each the [explicit depth theorem](uniform-polynomial-depth.md) eliminates all \(q\ge2a^2+4\). This proves the asserted global finiteness.

Multipliers \(a\le301\) are already fully classified at these depths by [814](second-depth-301.md). For a remaining odd multiplier one has \(a\ge303,\ p\ge307\). If \(m\le23\), (1) implies
\[
  \frac{\pi^2}{8}p<23^2(0.7)+\frac{23}{303}(10+\log p).
\]
At \(p=307\), the left is \(>307(3.14)^2/8\), whereas the right is \(<23^2(0.7)+(23/303)\cdot16\), smaller. The left-minus-right increases for \(p\ge307\). This proves the unconditional square-through-23 exclusion, without assuming a numerical short-interval threshold.

For an independently useful finite reduction, if \(m\le133\) then \(p<10001\); if not, at \(p=10001\) already
\[
   10001(3.14)^2/8>133^2(0.694)+2(10+10),
\]
and the left-minus-right increases afterwards (\(\log10001<10,\ \log2<0.694\)). Hence all such cases with \(q\ge3\) are closed by [811](resonance-third-depth.md). At this point the interval \(24\le m\le133\) still requires a finite depth-two check above multiplier 301; this height theorem does not present that calculation.

## Combining the height with many prime divisors

The [first-run product](first-last-sign-runs.md), \(D_h=\prod_{(a-h)P<\ell<aP}\ell\), divides \(H_U\), so (3) holds with \(D_h\) in place of 1. Its log is uniformly at least \((1-o(1))hP\) as \(p\to\infty\), by the cited prime-counting theorem. Divide by \(maU\) and substitute the same upper resonance bound to obtain
\[
 (1-o(1))\,hp/(ma) + p(-\log G)
               <\log2 + (10+\log p)/(ma).
\]
From the quadratic-in-\(m\) bound, \(m^2\gg p\) along surviving roots as \(p\to\infty\), and \(a>m/2\). The additive error is therefore \(o(1)\), and \(hp/(ma)\) is bounded, so the relative \(o(1)\) also changes the total only by \(o(1)\). The lower bound on \(-\log G\) gives the first part of (2). Inserting \(m<\pi a/(2k)\) yields the second. Since \(h,k\ge1\), this gives the stated uniform large-prime region. The remaining rational exponents are covered as in [802](odd-prime-windows-802.md), [783](three-integer-roots-783.md), [798](general-eventual-rational-798.md), and [805](uniform-integer-depth-two-805.md): \(0\) has the exact cyclotomic branch test and \(1\) the standard congruence test. This makes no irrational-zero claim.

[Exact arithmetic for the two cutoffs](verify-exponent-height.cjs) / [replay](exponent-height.out).