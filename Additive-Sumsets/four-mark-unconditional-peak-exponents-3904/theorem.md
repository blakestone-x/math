# Sharp polynomial peak exponents in four-mark generator counts

December 19, 2026 UTC. Independently internally audited. Let \(G_b\) be the ordinary minimal equation count of a uniformly chosen primitive sorted four-mark projective monomial curve of degree \(b\). For fixed \(0<\theta<1\), set
\[
 M_\theta(b)=\max_{\substack{N\in\mathbb Z\\ b^\theta/2\le N\le3b^\theta}}\Pr(G_b=N).
\]
Then
\[
 \limsup_{b\to\infty}\frac{\log M_\theta(b)}{\log b}
   =-\min\left(2\theta,\frac{1+\theta}{2}\right).
\]
When \(\theta<1/3\), the limsup is a limit. For \(\theta\ge1/3\) this is an all-degree limsup attained in power on particular two-prime degrees, not an assertion at every degree or along primes. No relative pointwise law follows.

In fact for sufficiently large absolute \(T\le b\), \(1\le H\le T/2\), and every \(\varepsilon>0\),
\[
 \Pr(T<G_b\le T+H)
 \ll_\varepsilon b^\varepsilon\!\left(\frac{H+1}{T^2}
                                +\frac1{\sqrt{bT}}\right).
\]
The [refined-guard estimate](../four-mark-sharp-power-window-threshold-3903/theorem.md) charges \(G_b>T\), \(B_b\le T/2\) by the companion tail, where \(B_b\) is the transverse-unit strict-split count. It charges refined-guard failure with \(B_b>T/2\) by its enlarged bad-sector count. Together these have mass \(O_\varepsilon(b^\varepsilon[T^{-2}+(bT)^{-1/2}])\), dropping the logarithmic factors into an arbitrarily small power loss and absorbing \( (T/b)^{-\varepsilon}\le b^\varepsilon\). On all remaining curves \(|G_b-L|=O(1)\), with \(L\) the real transverse-unit score. The following exact arithmetic counts account for the rest. If (T/b) is bounded below by a positive constant, the fixed-threshold bound from [3858](../arithmetic-degree-scale-generator-law-3858/theorem.md) already gives (O(1/b)), which suffices here.

For an opposite-sign direction with primitive absolute coordinates \(A\ge B\ge1\) (weight reflection if necessary) and order \(g\mid b\), \(L=b/(g^2AB)\). The integer \(AB\) lies in an interval of length \(O(b(H+1)/(g^2T^2))\), and its possible factorizations cost \(b^{o(1)}\) per product. The signed level \(h=g(Ap-Bq)/b\) is integer in \((-gB,0)\); each of these levels allows \(O(b/B+1)\) weight pairs since \(p\) has a fixed residue modulo \(B\). This is \(O(gb)\) pairs per direction. Divide by the population \(\gg b^2\) and sum divisors \(g\le C\sqrt{b/T}\). The result is \(b^{o(1)}((H+1)/T^2+(bT)^{-1/2})\), since \(\sum_{g\mid b,g\le C\sqrt{b/T}}g\le C\tau(b)\sqrt{b/T}\) and \(\sum_{g\mid b}g^{-1}\le\tau(b)\).

For same signs let \(x=p/b<y=q/b\), \(h=g(Ax+By)\), and \(e=g(A+B)-h\). The real score is \(L=b(y-x)/(he)\), and changes by \(-(A+B)/(he)\) under each unit step \((p,q)\mapsto(p+B,q-A)\) along the level \(h\). Thus that level contributes \(O((H+1)g h)\) pairs, because \(he/(A+B)\le gh\) and \(g,h\ge1\). This argument includes all rounding phases. Also \(e\ge gA(1-x)\ge gA(y-x)\), and \(he\ge g^2AB(y-x)\); hence \(h\ll b/(TgA)\) and \(AB\ll b/(Tg^2)\) whenever the score is eligible. Put \(X_g=b/(Tg^2)\). The level range and \(h<g(A+B)\) give \(O((H+1)g^3\min(A,X_g/A)^2)\) pairs per direction. There are \(O(\min(A,X_g/A))\) possible \(B\)'s for a given \(A\). Sum over \(A\le\sqrt{X_g}\) and \(A>\sqrt{X_g}\) respectively using \(\sum A^3\) and \(X_g^3\sum A^{-3}\), for \(O((H+1)g^3X_g^2)\) pairs per order. Sum over \(g\), divide by \(\gg b^2\), and use \(\tau(b)=b^{o(1)}\). This proves the upper bound without assuming independence of any phase or direction.

Apply the bound with \(H=1, T=N-1\). When \(\theta\ge1/3\), [the two-prime composite construction](../four-mark-composite-one-third-spikes-3900/theorem.md) gives the reverse power lower bound along a sequence with \(N\asymp b^\theta\). Indeed take \(n\) between \(g^{(1+\theta)/(1-\theta)}\) and twice that number; the resulting \(N/b^\theta\) lies asymptotically between 1 and 2, including at the critical exponent. For \(0<\theta<1/3\), take \(T=b^\theta\) and \(H=\lceil(\log b)^2\rceil\). The refined averaged theorem gives a window mass \(\sim12H/(\pi^2T^2)\); pigeonhole provides one atom \(\gg b^{-2\theta}\) for every sufficiently large \(b\). This proves the exponent and its lower-scale limit assertion.

The arithmetic upper argument was separately analyzed on the explicitly guarded subclass. At prime degrees and \(\theta\ge1/2\), its sharper subpower bound there is \(b^{-1}\exp(((1-\theta)\log2+o(1))\log b/\log\log b)\), from the maximal divisor bound, and grouped balanced factors attain this on some prime degrees. That statement concerns the guarded subclass only; the unconditional power bound above does not imply a matching prime-only subpower bound. No external peer review or priority claim.
