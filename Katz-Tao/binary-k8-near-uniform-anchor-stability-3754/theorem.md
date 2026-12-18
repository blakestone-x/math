# A neighbourhood of uniform binary laws satisfies the K8 entropy bound

Let \(\mathcal R\) be any finite set of distinct Walsh labels on the fixed binary space \(\mathbb F_2^N\), with weights \(0<w_a\le1\). Let \(\nu\) be uniform counting probability, \(\mu=q\nu\), and \(\epsilon=\|q-1\|_{2,\nu}\). Write \(d(b)=1-h_2((1+b)/2)\), and let \(f=\mathbb E[(-1)^X\mid U]\) be any anchor bias. Then uniformly over all anchors,
\[
 \limsup_{\mu\to\nu,\ \mu\ne\nu}
 \ \sup_{|f|\le1}
 \frac{\sum_{a\in\mathcal R} w_a d(\mathbb E_\mu[f\chi_a])-\mathbb E_\mu d(f)}
 {D_2(\mu\|\nu)}
 \le\frac32 .
\]
In particular for all binary data laws in some neighbourhood of uniform on \(\mathbb F_2^{36}\), the full weighted 145-row K8 inequality holds for arbitrary anchor. In deficit form its budget is \(1-H(X\mid U)+4D_2(\mu\|\nu)\). One may even replace each row weight by 1 on the deficit side with the same budget. No neighbourhood radius, result uniform in dimension, unrestricted binary law, or nonbinary claim.

## Equality and compactness

On the uniform law, put \(b_a=\mathbb E_\nu[f\chi_a]\). For each integer \(j\ge1\), \(\sum w_a b_a^{2j}\le(\mathbb E_\nu f^2)^j\le \mathbb E_\nu f^{2j}\), by Parseval, superadditivity of the positive integer power, and Jensen. The positive even-power series for \(d\) gives the uniform inequality. Equality requires either \(f=0\), or \(f=t\chi_{a_0}\) for a weight-one included row and \(t\ne0\). Indeed equality in the fourth-power sum forces at most one Fourier coefficient in the set, and Parseval plus positive weights then forces the asserted support and weight.

Consider any sequence \(\mu\to\nu\), \(\mu\ne\nu\), and anchor biases for which the claimed normalized excess has limsup greater than \(3/2\). Take a subsequence converging coordinatewise to a limiting \(f\). Compactness here is on the fixed finite space. The excess is eventually positive, so continuity forces uniform equality at the limit; a strictly negative uniform gap could not have positive excess nearby. Along this sequence \(\|q-1\|_\infty=o(1)\) and \(D_2(\mu\|\nu)=(1+o(1))\epsilon^2/(2\ln 2)\). The two equality limits are handled separately below.

## Zero-bias limit

Put \(Q=\mathbb E_\mu f^2\), \(V=\operatorname{Var}_\mu(f^2)\), and \(T=\mathbb E_\mu[(q-1)f^2]\), now for the members of the sequence. Parseval gives \(\sum_{a\in\mathcal R} (\mathbb E_\mu f\chi_a)^2\le\mathbb E_\nu(q f)^2=Q+T=o(1)\). For \(\phi(z)=d(\sqrt z)\), its positive coefficients and \(\phi(0)=0\) give superadditivity up to total argument one. Thus the sum of row deficits is at most \(\phi(Q+T)\). Since the coefficient of \(z^2\) in \(\phi\) is \(1/(12\ln 2)\), Jensen gives \(\mathbb E_\mu\phi(f^2)-\phi(Q)\ge V/(12\ln2)\). Also
\[
 T=\epsilon^2 Q+\operatorname{Cov}_\mu(q-1,f^2)
 \le \epsilon^2 Q+(1+o(1))\epsilon\sqrt V,
\]
because \(\mathbb E_\mu(q-1)=\epsilon^2\) and \(\|q-1\|_{2,\mu}\le\sqrt{\|q\|_\infty}\epsilon\). Since \(\phi'(z)\to(2\ln2)^{-1}\) as \(z\downarrow0\), the excess is bounded by
\[
 \frac{(1+o(1))\epsilon\sqrt V}{2\ln2}-\frac{V}{12\ln2}+o(\epsilon^2).
\]
If \(T<0\) the change of \(\phi\) is nonpositive, so the same upper bound applies. Maximizing the quadratic in \(\sqrt V\) yields \((3/2+o(1))D_2(\mu\|\nu)\).

## Nonzero one-character limit, including deterministic anchors

Multiply the bias by the limiting character and write \(g=f\chi_{a_0}\), \(p=\mathbb E_\mu g\), \(v^2=\operatorname{Var}_\mu g\). Then \(g\to t\ne0\) uniformly and the distinguished row contributes \(d(p)\). The remaining rows are Fourier coefficients at nonzero labels of
\[
 q(g-p)+p(q-1)
\]
and therefore their sum of squared biases is at most \((\sqrt{\|q\|_\infty}\,v+|p|\epsilon)^2\). Those biases tend uniformly to zero on the fixed row set, so the sum of other deficits is at most \((1+o(1))(\sqrt{\|q\|_\infty}\,v+|p|\epsilon)^2/(2\ln2)\). The principal Jensen gap is
\[
 \mathbb E_\mu d(g)-d(p)\ge\frac{v^2}{2\ln2(1-\min_{\operatorname{range}g}|g|^2)} .
\]
This follows from \(d''(x)=[(1-x^2)\ln2]^{-1}\), extended to deterministic endpoints by continuity; constant deterministic members have zero variance and can be handled directly. Let \(c=[1-\min |g|^2]^{-1}\). Optimizing the resulting quadratic in \(v\ge0\) gives the excess bounded by
\[
 \frac{(1+o(1))p^2\epsilon^2}{2\ln2}
 \frac{c}{c-(1+o(1))\|q\|_\infty}.
\]
For \(0<|t|<1\) the factor including \(p^2\) tends to \(t^2(1/(1-t^2))/(1/(1-t^2)-1)=1\); for \(|t|=1\), \(c\to\infty\) and it again tends to one. Thus this case has excess at most \((1+o(1))D_2(\mu\|\nu)\). Both limits contradict the assumed larger limsup.

## Scope and context

The proof uses the Walsh equality calculation in [3750](https://github.com/blakestone-x/math/blob/8c2876854f2efd5b93ae8eb0b6ae08a14540e74b/Katz-Tao/binary-k8-walsh-haar-spectral-3750/theorem.md), and classical entropy calculus. It is local in the law, not a perturbative assumption on the anchor. The result does not require any Haar-noise decomposition or spectral smallness criterion for the individual data laws in that neighbourhood. Primary K8 context: [Pohoata–Zakharov](https://arxiv.org/abs/2411.13395) and the [weighted rows of 3690](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sharp-cubical-entropy-k8-3690/theorem.md). No numerical radius or priority claim.

## Sharpness across sizes of complete Walsh tests

The universal asymptotic coefficient \(3/2\) cannot be replaced by a smaller constant valid across all sizes and all labeled families. To see this, take all Walsh tests on a group of size \(M=2^N>1\), each with weight one. Let \(g=1_{\{0\}}\), \(f=\tau g\) and \(q=1+c\tau^2(g^2-\mathbb E_\nu g^2)\), with \(c>0\) fixed and \(\tau\to0\). This is a positive probability density for small \(\tau\). Put
\[
 V=\operatorname{Var}_\nu(g^2)=M^{-1}-M^{-2},\qquad
 Q=\mathbb E_\nu g^4-\sum_a\widehat g(a)^4=M^{-1}-M^{-3}.
\]
All row biases equal \(\tau q(0)/M\). Expanding \(M d(\tau q(0)/M)-q(0)d(\tau)/M\), and the relative entropy of \(q\), through degree four gives the ratio limit
\[
 \frac{cV-Q/6}{c^2V}.
\]
Choose \(c=Q/(3V)\) to obtain \(3V/(2Q)=3M/[2(M+1)]\), tending to \(3/2\) as \(M\to\infty\). This is not a claim of sharpness for the particular K8 row set.
