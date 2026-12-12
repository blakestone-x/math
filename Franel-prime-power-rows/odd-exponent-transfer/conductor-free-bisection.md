# Symmetric roots of unity cannot bisect two scaled signed binomial-power rows indefinitely

This theorem does not require a prime, a \(p\)-adic transfer, a bound on the order of a root of unity, or real phases.

Take odd integers \(T>a\ge3\). Let \(w_1,\ldots,w_a\) be any complex roots of unity with \(w_i=w_{a+1-i}\), and let \(m\ge2\) be integral. For either \(V=1\) or \(V=T\) put
\[
 S_V=\sum_{i=1}^{a}w_i\sum_{k=0}^{V-1}(-1)^k
                        \binom{aV-1}{(i-1)V+k}^m .
\]
**Theorem.** For all sufficiently large \(T\), uniformly in every other parameter, \(S_1\) and \(S_T\) cannot both be zero. Equivalently only finitely many triples \((a,T,m)\) could admit such a simultaneous cancellation. No explicit terminal \(T\), enumeration of the finite remainder, or impossibility for general nonalgebraic phases is claimed. This is a structural binomial-row theorem; nonzero but equal normalized moments are a different question.

## Reduction to a common spectral rate

Suppose counterexamples exist along \(T\to\infty\). Write \(a=2b+1\). At width one the central term is unique. For normalized binomial probabilities \(b_V(k)=2^{-(aV-1)}\binom{aV-1}{k}\), let \(x_V\) be the peak. At offset \(r\) from the width-one center, \(b_1(b+r)/x_1\le e^{-2r^2/a}\) by summing the backward log ratios \(2\operatorname{atanh}((2h-1)/a)\ge2(2h-1)/a\). If \(m\ge a/2\), the noncentral modulus in units \(x_1^m\) is at most \(2\sum_{r\ge1}e^{-r^2}\le2e^{-1}/(1-e^{-3})<1\). Thus \(S_1=0\) forces \(m<a/2\) without hypotheses on \(T\) or the phases. In particular there are only finitely many candidate \(m\) for each bounded \(a\).

Divide phases by the central phase. The reference signs \(\sigma_i=(-1)^{b+i-1}\) realize the globally alternating profile up to one common sign at both odd widths. If all phases equal their reference signs, the ordinary alternating moment cannot vanish: it is, up to sign, the positive circle convolution \(J_V=(\cos(\theta/2)^{aV-1})^{*m}(\pi)\), as seen near equal angles \(\pi/m\). Let \(j\le b\) be the last mismatch on the left, including its reflected partner. The nonzero algebraic integer \(w_j-\sigma_j\) (using normalized phases) has a complex conjugate of absolute value at least 1: otherwise its nonzero integer norm would have absolute value less than 1. Choose that embedding of the full cyclotomic field containing all phases. The two zero identities, reflection, all phases' unit modulus, and all later matches persist. This step removes any dependence on the order of the phases.

Set \(t=(a-2j)/a,\ D(t)=((1+t)\log(1+t)+(1-t)\log(1-t))/2,\ R=e^{-D(t)},\ G=\cos(\pi/(2m))\). Let \(c_{V,i}=b_V(iV-1),\ c_V=c_{V,j}\). At \(T>a\), every left outer signed block has magnitude between half its tip power and its tip power: the binomial probabilities are increasing and convex, since \((aT-1-2k)^2>aT+1\) before any outer tip (or directly check their consecutive second difference), and powering preserves positive convexity. The odd alternating sum has the stated lower bound by pairing second differences. The ratio of successive outer tips moving left is at most \((j/(a-j))^T<e^{-2}\), by the \(T\) backward steps and \(t\ge1/a,\ T>a\). Hence at the vanished child
\[
       \tfrac12 c_T^m<J_T<5c_T^m.                                  \tag{1}
\]
Indeed the last paired correction is at least \(2\cdot1\cdot c_T^m/2\); earlier corrections total at most \(4c_T^m/(e^{2m}-1)<c_T^m/2\). The same estimates with upper modulus 4 bound the whole correction by \(5c_T^m\). These are ordinary odd-width binomial estimates as in [the prior local-block calculation](large-prime-first-depth.md), not prime-specific statements.

For \(n=aT-1\) we have \(m/n\to0\), since \(m<a/2\) and \(T\to\infty\). The lower averaged Gaussian slice in [the width-one saddle proof](first-depth-signed-gaussian.md) applies verbatim to this \(n\):
\[
 J_T\ge(1-o(1))G^{mn}\!
  \left(\sqrt{2/(\pi n)}\right)^m\sqrt{\pi n/(2m)}\,G^{m-1}.
\]
For clarity the estimate uses one lift near \(\pi/m\), conditioned independent Gaussian coordinates with variance at most \(4/n\), and expected Taylor remainder \(O(1/\sqrt n+m/n)\); the fraction outside the coordinate cube is \(O(me^{-cn})\). Thus it is uniform along every sequence here, even if \(a\) is bounded. The upper Gaussian lift bound in [811](resonance-third-depth.md) is
\[
 J_T\le3G^{mn}\left(\sqrt{2/(\pi n)}\right)^m\sqrt{\pi n/(2m)}
 \quad(n/m>1).
\]
Neither bound requires a transfer zero. Wallis gives \(\sqrt{2/(\pi(n+1))}\le x_T\le\sqrt{2/(\pi n)}\), and [the exact tip sum](resonance-third-depth.md) gives
\(R^{aT}e^{-2\operatorname{atanh}t}\le c_T/x_T\le R^{aT}\).
The lower Gaussian bound compared with the upper half of (1) forces
\[
    (R/G)^{maT}\ge C\sqrt{aT/m}
\]
for an absolute positive \(C\) along sufficiently large terms: the powers \(G^{m-1}G^{-m}=G^{-1}\ge1\). In particular \(R>G\). The elementary comparison \(D(t)>-\log\cos t\) (\(\operatorname{atanh}t>\tan t\) via their derivatives) then gives \(mt<\pi/2\), so \(2m\operatorname{atanh}t<5\) as \(t\le\pi/4\). The upper Gaussian bound and the lower half of (1) now imply \((R/G)^{maT}\le C'\sqrt{aT/m}\) with an absolute \(C'\): \(G^{-m}\le2\), and the Wallis-to-Gaussian ratio to power \(m\) is \(<2\). Thus
\[
 maT\log(R/G)=\tfrac12\log(aT/m)+O(1),\qquad
 am|\log(R/G)|=o(1),\qquad m^2|\log(R/G)|=o(1),                  \tag{2}
\]
because \(a<T,\ m<a/2\).

If \(a\) stays bounded, pass to constant \(a,m,j\). Equation (2) would give \(R=G\). But with \(c=2G\), \(c^a=a^a/[j^j(a-j)^{a-j}]\) would be rational. All conjugates of the algebraic integer \(c=\zeta_{4m}+\zeta_{4m}^{-1}\) are real. Since \(a\) is odd they must then be equal, making \(c\) a rational integer, impossible for \(1<c<2\). Hence we may pass to \(a\to\infty\).

## The two width-one limits

For completeness the parent contradiction uses only (2), not primality or prime intervals. The first parent moment is zero by assumption; as in the [two-limit proof](first-depth-signed-gaussian.md), the successive earlier single-entry tips have ratios \(\le e^{-2t}\), whence
\[
                  J_1/c_1^m\le4/(1-e^{-2mt}).                      \tag{3}
\]
If \(m\) stays bounded, pass to fixed \(m\): \(D(t)\to-\log G>0\). If \(m\to\infty\), (2), \(m^2(-\log G)\to\pi^2/8\), and \(D(t)\sim t^2/2\) give \(mt\to\pi/2\). Thus (3) stays bounded. Pass to a subsequential limit of \(m/a\in[0,1/2]\).

At limit 0 the same lower Gaussian slice applied with \(n=a-1\), together with \(c_1\le x_1R^a\), yields \(J_1/c_1^m\ge(1-o(1))\sqrt{\pi n/(2m)}G^{-1}e^{-am\log(R/G)}\to\infty\), a contradiction.

At limit \(v>0\), \(k=a-2j\) is eventually a fixed positive odd integer and \(v=\pi/(2k)\) because \(mt\to\pi/2\). By the exact backward probability ratios, at each fixed offset \(r\) the parent probability divided by its peak, raised to power \(m\), converges to \(e^{-2vr^2}\) and is dominated by \(e^{-v r^2}\). By Gaussian Poisson summation, \(J_1/x_1^m\) tends to \(\sum_r(-1)^r e^{-2vr^2}\ge2\sqrt{k}e^{-\pi k/4}\). The tip, at offset \(-(k+1)/2\), has limit \(c_1^m/x_1^m=e^{-\pi(k+1)^2/(4k)}+o(1)\). The resulting lower limit of \(J_1/c_1^m\) exceeds \(2e^{\pi/2}>8\), whereas (3) tends to \(4/(1-e^{-\pi})<5\). This contradiction exhausts all possibilities.

[Exact regression on nonprime odd widths](verify-conductor-free-bisection.cjs) / [output](conductor-free-bisection.out); the finite sample does not establish a terminal width.