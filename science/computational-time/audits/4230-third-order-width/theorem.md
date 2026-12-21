# Third-order branching-selection width: cold audit and quantitative remainder

Use the discrete fixed-capacity selection model of [v8 width.md](../../v8/width.md): i.i.d. finite families with \(J\ge1,\ 1<\mathbb EJ<\infty\), uniformly bounded child displacements, finite positive critical tilt \(\theta\), and nonzero variance \(\sigma^2\) in the tilted displacement units. The \(N\) rightmost children survive at each step. Let \(F(t)=Q(\log J>t)\) under the tilt-marked child-and-family law, \(W=\log N+3\log\log N\), and \(U_N=\sqrt{\pi^2\sigma^2/[2\theta(v-v_N)]}\).

Two cold internal reconstructions checked the third-order classification in width.md under its stated model and moments:
- If \(\int_0^\infty t^2F(t)\,dt<\infty\), then \(U_N=W+O(1)\), including deterministic binary families in the stated tilt and bounded-step regime.
- If \(\int_0^\infty tF(t)\,dt<\infty\) but \(\int_0^\infty t^2F(t)\,dt=\infty\), then
\[
 W-U_N\sim (2/\sigma^2)S(W),\qquad
 S(w)=\int_0^w F(x)\left(\frac{w}{\pi}\sin\frac{\pi x}{w}\right)^2dx.
\]
- The one-sided necessity argument when the second marked log moment is infinite independently rules out the bounded remainder and even the law \(U_N=W+o(\log\log N)\); the displayed equivalent to \(S\) itself is not claimed in that case.

A quantitative extension is proved below: under \(F(x)\le C(1+x)^{-\alpha}\), \(2<\alpha<3\),
\[
 W-U_N=(2/\sigma^2)S(W)+O(R_\alpha(W)),\qquad
 R_\alpha(w)=
 \begin{cases}
 w^{5-2\alpha}&2<\alpha<5/2,\\
 \log(2+w)&\alpha=5/2,\\
 1&5/2<\alpha<3.
 \end{cases}
\]
More generally the error is \(O(1)\) if \(\int_1^\infty x[M(x)+\log(2+x)]F(x)\,dx<\infty\), where \(M(x)=1+\int_0^x t^2F(t)\,dt\). If \(F(x)=O(x^{-3})\), this yields \(W-U_N=(2/\sigma^2)\int_0^W x^2F(x)\,dx+O(1)\), without a regular-variation assumption.

## Checks of the imported two-sided comparison

The centered, positive sine remainder in width.md §2 is obtained by averaging the exact forced ODE increment formula; for a negative increment both the sign of the sine and the integration orientation reverse. It therefore does not differentiate a potentially atomic tail. Fixed \(O(1)\) clipping paddings and the upper/lower shift of the tail dominate the bounded-step family deletion. Wronskian comparison gives \(O((1+|w-w'|)/w^3)\) frequency-square stability for nearby widths: the mixed leading terms cancel, and the remaining source integrals are bounded by the finite first weighted integral of the shifted tail. The integrated upper comparison is the translated maximum proxy also used in [4228](../4228-critical-tail-profiles/theorem.md); no second moment of raw family size is used.

For the pruned lower strip, the positive supersolution controls \(K_h D(x)\), \(D(x)=1+\min(x,w-x)\), for \(h=O(w^3)\). Reserve a final \(w^2\)-step segment to obtain the long-time bin and separated-bin bounds from the short-step centered walk; the latter come from split first/last boundary survival and independent bin concentration. The subsolution and same bin estimates leave mass at least \(c/w\) in a central interval. The short reversed connection from the center to a bounded endpoint window uses an enlarged terminal interval, so no nonlattice assumption is imposed.

The main delicate final-return comparison is preserving \(c/w^2\) central-to-endpoint probability under family pruning. If a mark is deleted in bin \(j<\varepsilon w/2\), the probability of being there from a central start is at most \(C(1+j)/w^2\). Its next bounded-step child position lies in \([j-B,j+1+B]\). To obtain a common envelope for remaining endpoint probabilities, translate every such start up to \(j+1+B\), drop the upper wall and enlarge the bounded terminal interval by \(1+2B\). The sum over all lengths of this envelope is uniformly bounded: at each visit there is a uniform chance of exiting below zero after a fixed number of consecutive negative steps, and visits separated by that many steps have a geometric tail. Thus correlated mark and jump do not make the union bound invalid; their total effect is at most \(Cw^{-2}\sum_j(1+j)V_2(j)\), small as the fixed cutoff shift increases. For far bins, separated-bin terminal probability is at most \(C/w^2\); summing times costs \(C V_2(\varepsilon w/2)=o(w^{-2})\). The resulting endpoint mass is at least \(cw^{-3}\) on the prescribed test windows.

The remaining forest argument uses the cutoff to bound ordered child pairs by \(C e^x(1+x)^{-12}\); same-parent displacements need not be independent. Conditional subtree independence, the unit-bin bounds and the first-deletion charge to \(N\) competitors yield \(Ce^w/(Nw^3)\) expected lost hits per seed pair. To check the powers, large split ancestor bins have total weight \(O(w^{-8})\); otherwise a candidate at or above \(w/2\) repays a factor \(w^{-3}\) by separation, and smaller candidates give the exponential gain. Window \(r\) with width \(W-r\) then has exponentially small unconditional failure, since \(e^W/(N W^3)=O(1)\) and the seed count grows polynomially in \(r\). For expected loss, reaching one window requires failure of its predecessor, not interwindow independence. This gives the \(O(W^{-3})\) speed comparison in both directions, or \(O(1)\) width precision. The second-moment-infinite necessity only uses the integrated upper bound with a finite-first-weighted-integral minorant, not this lower forest.

## Bounded or power-controlled phase error

Write \(H_w(x)=(w/\pi)\sin(\pi x/w)\). In (13) of width.md the comparison term \(x\int_x^\infty(1+t)V_i(t+B)\,dt\) can be replaced by its integral up to \(w\), since the coefficient of the sine is extended only that far. In particular \(\sup_{[0,w]}|u-bH_w|\le C M(w)\), by monotonicity, the tail shift argument at least \(x/2\), and \(x\le t\) in that integral. In the scalar phase identity (12), this bounds the denominator error by \(O(w^2M(w))\) around \(b w^3/(2\pi^2)\). It contributes \(O(M(w)^2/w)\) to the width, as does quadratic phase linearization.

To bound the numerator, use \(H_w\le x\) and the explicit terms of (13). The \(1+M(x)\) term is controlled by \(\int xM(x)F(x)\,dx\), with constants for bounded initial shifts. For the integral term swap the order: the inner accumulated \(\int_0^t x^2 V_i(x+B)\,dx\le C M(t)\), giving the same bound. The last \(x^2M(w)/w^2\) term contributes \(O(M(w)^2/w)\), using \(x^3\le wx^2\). The shifted tails are handled since their arguments are at least \(x/2\) apart from a bounded interval and \(M(2x)\le8M(x)\) by monotonicity of \(F\). The fixed subtractive constant in the source is controlled by the first weighted integral. Replacing the shifted tail with \(F\) costs the integral in (14), controlled by \(\int (1+t)\log(2+t)F(t)\,dt\). If the stated general weighted integral is finite, \(M(w)^2/w=O(1)\) since \((M^2)'=2x^2M(x)F(x)\) and division by \(w\) is dominated by division by \(x\le w\) on \([1,w]\). This proves the bounded-error claim. Under the polynomial envelope the same numerator conditions up to \(2w\) instead cost \(O(1+\int_1^{2w}x^{4-2\alpha}\,dx)\), with phase linearization and denominator replacement bounded by \(O(w^{5-2\alpha})\). This yields the three stated errors.

For \(F(x)=O(x^{-3})\), \(S(w)=\int_0^w x^2F(x)\,dx+O(1)\) by \(0\le x^2-H_w(x)^2\le Cx^4/w^2\). As an example, \(F(x)=c/[x^3\log x]+O(1/[x^3(\log x)^{1+\eta}])\) for large \(x\), with \(c,\eta>0\), gives
\[
 U_N=\log N+3\log\log N-(2c/\sigma^2)\log\log\log N+O(1).
\]
Such a law is realized by the same telescoping size-bias construction as width.md §6 on family sizes \(\lceil e^k\rceil\), using the decreasing tail \(c/(k^3\log k)\), compensating at family sizes 1 and 2 to retain mean 2 and keeping the bounded jump law unchanged. Thus the coefficient 3 can survive while the width does not have a bounded remainder. This concerns the order of limits with \(N\) fixed first; no finite-size rate or universality across other selection or continuous-time models is asserted.

**Prior and status.** [Bérard–Gouéré](https://arxiv.org/abs/0811.2782) prove the leading term in a discrete binary setting. [Mallein §5.1, (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103) states the bounded-remainder prediction in that context; [his fixed-population leading theorem](https://arxiv.org/pdf/1503.03762) addresses a broader marked moment regime. Internally independently audited, not externally peer reviewed. The preceding [4228 audit](../4228-critical-tail-profiles/theorem.md) covered a different leading-order comparison and is not used as verification of the third-order steps.
