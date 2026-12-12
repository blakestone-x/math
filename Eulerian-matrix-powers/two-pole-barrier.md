# Explicit square-root window and a barrier for two-pole dominance

Let \(P_n\) and \(H_n\) be the Eulerian square and reciprocal factorial-weighted Eulerian polynomial from [the negative-log window proof](negative-log-window.md). On the real coordinate \(u=-\log(-x)\), write \(v=|u|\). The pole of imaginary height \(b\pi\), \(b\ge3\) odd, has magnitude \(R_b\) times that of the pole of height \(\pi\).

**Proposition.** For sufficiently large \(n\), absolute two-pole dominance holds on \([-4\sqrt n,4\sqrt n]\). It cannot hold at any \(u\) with \(|u|\ge10\sqrt n\), regardless of the magnitudes of the real zeros of \(H_n\). More quantitatively, if \(v/\sqrt n\to\infty\), then \(\sum_{b\ge3,\ b\ {\rm odd}} R_b\gg v/\sqrt n\). Thus a proof through the large-modulus gap cannot rely on bounding the modulus of the residual pole sum by the sum of the individual moduli; it would need cancellation or a genuinely different approximation.

## The obstruction

Set \(S_b^2=(u^2+b^2\pi^2)/(u^2+\pi^2)\), \(s=1+e^{-u}\). The relative pole product is
\[
 R_b=S_b^{-n-1}\prod_\alpha
  \left(\frac{(u+s\alpha)^2+b^2\pi^2}{(u+s\alpha)^2+\pi^2}\right)^{1/2},
\]
where the \(n-1\) positive \(\alpha\)'s are the magnitudes of the real zeros of \(H_n\). Every product factor is at least 1. Hence
\[
 R_b\ge \exp\left(-\frac{(n+1)(b^2-1)\pi^2}{2(v^2+\pi^2)}\right).
\]
If \(v\ge10\sqrt n\), the lower bounds for \(b=3,5,7\) sum to at least \(e^{-0.4}+e^{-1.2}+e^{-2.4}-o(1)>1\). If \(v/\sqrt n\to\infty\), restrict to odd \(3\le b\le v/(\pi\sqrt{n+1})\): each term is at least \(e^{-1/2}\). This proves the quantitative claim.

## Explicit negative endpoint

The saddle proof in [the negative-log window note](negative-log-window.md) applies with \(v\le4\sqrt n\), except that its Riemann estimate near the mode must be replaced by a finite-mesh Gaussian estimate. All other local and tail estimates are unchanged: the only uses of small \(c\) were to bound the mesh error and to choose the final suppression rate. At \(v\le4\sqrt n\), the saddle width \(\sigma=(1+o(1))\sqrt n/L\) is at least \(0.249\) for sufficiently large \(n\). For any real center \(\mu\), the ratio of the two lattice sums at this width is bounded uniformly:
\[
 \frac{\sum_j ((j-\mu)/\sigma)^2 e^{-(j-\mu)^2/(2\sigma^2)}}
      {\sum_j e^{-(j-\mu)^2/(2\sigma^2)}}<
 5.2 .
\]
Indeed Poisson summation on the Gaussian and its second moment bounds the ratio by
\[
 \frac{1+2\sum_{k\ge1}|1-2a k^2|e^{-a k^2}}
      {1-2\sum_{k\ge1}e^{-a k^2}},\qquad a=2\pi^2\sigma^2\ge1.22.
\]
The first absolute term in the numerator sum is at most \(2e^{-3/2}<0.447\), by differentiating \((2a-1)e^{-a}\); the terms \(k\ge2\) are decreasing in \(a\) there. At \(a=1.22\), their sum is less than \(0.0671\) (the \(k=2,3\) terms contribute less than \(0.06667,0.000359\), respectively, and the tail is bounded geometrically by \(0.000001\)). The denominator sum is less than \(0.3037\), using the same comparison at \(a=1.22\), proving the claim. The finitely truncated saddle equation now gives \(\mathbb E_t[(J-\mu)^2]\le5.25\sigma^2\): choose the local truncation radius large enough to make the Gaussian envelope tails uniformly small, use the local \(1+o(1)\) coefficient estimate, and note the denominator lattice sum is bounded below by an absolute constant times \(\sigma\). As \(\sigma=(1+o(1))\sqrt n/L\) and \(L\ge v\), this gives \(\operatorname{Var}_tJ\le5.3n/v^2\), while the mean estimate is unchanged.

In the pole bound the positive log cost is thus at most
\(\tfrac92\cdot5.3(n/v^2)\min(\log b,\tfrac12\log(1+v^2/\pi^2))\). If \(b\pi\le v/10\), the negative component is at least
\[
 \frac49\cdot0.99 \cdot \frac{\pi^2}{1.01}(b^2-1)n/v^2
\]
in magnitude. Since \(9\log b\le\tfrac54(b^2-1)\), their net exponent is at most \(-0.97(b^2-1)n/v^2\). The sum of its exponentials at \(v\le4\sqrt n\) is bounded by \(\sum_{b\ge3,\ b\ {\rm odd}}e^{-0.97(b^2-1)/16}<0.93\); this follows by summing \(b=3,5,7,9,11\) and bounding the tail geometrically. For \(b\pi>v/10\), the negative component is at least an absolute constant times \(n\), while the positive component is \(o(n)\), and the sum is negligible by the \(S_b^{-2}\) prefactor as in the earlier proof. Therefore the leading sign alternation persists for \(-4\sqrt n\le u\le-\epsilon\sqrt{\log n}\). The original window already covers the remaining range with \(u<0\).

For \(0\le u\le4\sqrt n\), the [one-sided pole proof](moving-small-edge.md) works verbatim with the split \(b^2\pi^2\le n\) versus \(b^2\pi^2>n\): in the first part the negative exponential coefficient is at least \((4/9)\cdot0.9\cdot\pi^2/17>1/5\) multiplying \(b^2-1\), and in the second part each exponential is \(e^{-\Omega(n)}\). The sum stays below 1. This completes the explicit window.
