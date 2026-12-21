# Critical third-tail branching: one-sided logarithmic remainder

Use the conventions of [4267](../4267-exact-critical-bessel-speed/theorem.md) and the first-moment framework of [4259](../4259-leading-law-tail-criterion/theorem.md). For this lower-deficit direction only, the negative part of the best child displacement need have only a first moment (as for 4259’s converse and mean speed convergence), not the square needed by the forward resetting construction. Retain all other assumptions. Set \(L=\log N\), \(D=QY^2/2\), \(K=D\pi^2\). If \(F(t)=Q(\log B>t)\sim c t^{-3}\) for \(c>0\), then the following lower-deficit estimate holds:
\[
 \liminf_{N\to\infty}\frac{L^3}{\log L}\left[\theta(v-v_N)-\frac{K}{(L+3\log L)^2}\right]\ge 2\pi^2c .
\]
In effective-width notation \(U_N=\sqrt{K/[\theta(v-v_N)]}\), this is
\(\liminf[(L+3\log L)-U_N]/\log L\ge c/D\).
This is **one-sided**; the complementary exact loglog coefficient is not established even by the growing-width virtual population construction. A separate internal audit checked the spectral shift, endpoint curvature, fixed pad, integrated leakage and width conversion. No external peer review.

## Spectral shift

Fix \(0<\beta<1\), \(0<\eta<c\), \(R=L^\beta\), \(w=L+3\log L\), fixed pad \(d>0\) eventually large; \(W=w+2d\). On \(0\le t\le W\) use the potential
\(V(t)=(c-\eta)(R+t)^{-3}\).
Let \(\lambda\) be the lowest Dirichlet eigenvalue of \(-D\partial_t^2+V\), and normalize its positive ground state \(g\) by \(g'(0)=1/W\). The sine trial and Poincaré give \(K/W^2\le\lambda\le K/W^2+O(\log L/L^3)\): normalize the trial sine and estimate \(\int_0^W t^2(R+t)^{-3}\asymp\log(W/R)\). The bounds in [the fractional-correction proof](../4270-fractional-speed-correction/theorem.md) apply with \(\int_0^W tV(t)\,dt=O(1/R)\), yielding \(g\asymp \operatorname{dist}(t,\{0,W\})/W\), \(|g'|\lesssim1/W\), \(|g''|\lesssim (V+W^{-2})\operatorname{dist}(t,\{0,W\})/W\), and \(|g'''|\lesssim(V+W^{-2})/W\) inside and on O(\log L) extensions via the ODE. In particular, Duhamel with \(k=\sqrt{\lambda/D}\) gives
\[
 g(t)=\frac{\sin(kt)}{kW}+O(t/(RW)),\qquad
 \int_0^W g(t)\sin(\pi t/W)\,dt\sim W/(2\pi).
\]
The difference bound uses \(|\sin(k(t-s))|/k\le t\), \(g(s)\lesssim s/W\), and the integrated potential moment above. Test the ODE against \(\sin(\pi t/W)\) and integrate by parts:
\[
 (\lambda-K/W^2)\int_0^W g(t)\sin(\pi t/W)\,dt
 =\int_0^W V(t)g(t)\sin(\pi t/W)\,dt .
\]
On \(t\le\delta W\), \(g(t)=(t/W)(1+O(\delta^2)+o(1))\) and \(\sin(\pi t/W)=(\pi t/W)(1+O(\delta^2))\); on \(t>\delta W\) the latter integral is \(O_\delta(W^{-2})\). For fixed \(\delta>0\), \(\int_0^{\delta W}t^2(R+t)^{-3}\,dt=\log(W/R)+O_\delta(1)\). Letting first \(L\to\infty\) then \(\delta\downarrow0\), one gets
\[
 \lambda-K/W^2\sim 2\pi^2(c-\eta)(1-\beta)\log L/L^3 .
\]

## Nonlinear supersolution and fixed-pad corrections

Fix \(\epsilon>0\) and \(a=\lambda-\epsilon\log L/L^3\); \(a>0\) for all large \(L\). Take a nonnegative smooth cutoff \(\chi\), supported on fixed-fraction endpoint neighborhoods of radius \(\kappa W\), equal to 1 on the inner halves, with first derivative \(O_\kappa(W^{-1})\). Let \(u\) solve Dirichlet zero boundary conditions and
\[
 u''=-A W^{-1}[\log L\,V+W^{-2}]\chi, \qquad \phi=g+u .
\]
Then \(u\ge0\), and Green bounds as in [the fractional-correction proof](../4270-fractional-speed-correction/theorem.md) give
\(\|u\|_\infty\le CAW^{-1}(\log L/R+\kappa^2)\) and
\(\|u'\|_\infty\le CAW^{-1}(\log L/R^2+\kappa/W)=o(W^{-1})\).
These follow from \(\int tV=O(R^{-1})\) and \(\int V=O(R^{-2})\). Thus \(\phi\asymp \operatorname{dist}/W\), \(|\phi'|\lesssim W^{-1}\) and \(|\phi'''|\lesssim (V+W^{-2})/W\) for sufficiently large \(L\), with constants independent of fixed \(A\). Extend \(u\) by the same curvature equation a distance \(M+1\) beyond both endpoints, \(M=C\log L\) with \(C\) large; extend \(g\) by its ODE there. Slopes remain uniformly bounded in magnitude by \(C/W\), and the third derivative estimates survive because \(R\gg M\). Beyond these layers extend \(\phi\) in any globally Lipschitz manner with the same \(O(W^{-1})\) slope bound (linear suffices). No Taylor is used on those far extensions.

At \(x\in[0,w]\) split original families according to \(\log B\le x+R\) (“small”) or not, and set \(t=x+d\). Uniformly on the strip the marked lost mass is \(O((R+t)^{-3})\) and at least \(V(t)\) because \(x+R=t+R-d\). Lost marked moments of order \(j=1,2\) are \(O(V(t)\log^j L)\) by exponential splitting at a large multiple of \(\log L\). Under the operator \(e^a Q[\cdot(x+Y-a);\mathrm{small}]\), Taylor of \(\phi\) on \(|Y|\le M\) plus exponential control of the far Taylor terms and the Lipschitz continuation give
\[
 e^a Q[\phi(t+Y-a);\mathrm{small}]
 \le \phi(t)+(a-V)\phi+D\phi''+C_0W^{-1}(\log L\,V+W^{-2}).
\]
The mass expansion is controlled on the upper side by \(e^a(1-q)\le 1+a-q+O(a^2)\) for \(a>0\), since the mixed term is nonpositive. As in the fractional proof, the first moment error uses \(QY=0\) and \(|\phi'|\lesssim W^{-1}\); the second multiplied by \(g''\) uses \(\sup_t (\operatorname{dist}\cdot V\log L)=O(\log L/R^2)\), and the part multiplied by \(u''\) is \(o(W^{-1}(\log L V+W^{-2}))\). The third derivative is \(O((V+W^{-2})/W)\), comparable potential over shifts \(M+1\) and bounded third mark moment; errors from \(|Y|>M\) can be made \(o(W^{-10})\) by the exponential moment and the global slope bound. \(C_0\) can be independent of fixed \(A\) for all sufficiently large \(L\).

The ODE bracket is \(-\epsilon(\log L/L^3)g+(a-V)u+D u''\). The correction's middle term is at most \(a\|u\|_\infty=O(A/W^3)(\log L/R+\kappa^2)\). By first choosing \(\kappa\) small enough, then \(A\) large, the negative curvature covers this and the Taylor error on the endpoint neighborhoods where \(\chi=1\), with the full \(-\epsilon(\log L/L^3)g\) margin. Elsewhere \(g\) is bounded below, \(V=O_\kappa(W^{-3})\), the possible positive error is \(O_{A,\kappa}(W^{-3})\), and the margin dominates. In particular the transformed whole-family linear expression for \(\phi\) is \(\le\phi-\frac12\epsilon(\log L/L^3)g\) uniformly on \(t\in[d,W-d]\).

To treat physical clipping without logarithmic padding, use the fixed-pad subtraction from 4259. Set \(H(x)=W\phi(x+d)-e^{-\nu(x+d)}-e^{-\nu(w+d-x)}\), with small fixed \(\nu>0\), and \(f=1\) on \(x<0\), \(f=e^{-x}H(x)/H(0)\) on \([0,w]\), and \(f=0\) on \(x>w\). For \(d\) sufficiently large, \(H\gtrsim d\) and its derivative is bounded on \([-d/2,w+d/2]\), so \(e^{-x}H\) decreases there. In particular \(0\le f\le1\), and \(G=H(0)e^x f\le H\) on this pad. For \(x\in[0,w]\), by strict Jensen and small lost \(Q\)-mass uniformly, each negative exponential term gives slack at least a constant times its own magnitude after applying \(e^a Q[\cdot(x+Y-a);\mathrm{small}]\). Explicitly \(e^a Q[e^{\pm\nu(Y-a)};\mathrm{small}]\) tends uniformly to \(Q e^{\pm\nu Y}>1\), using Hölder and uniformly vanishing loss. On a landing event outside the pad, the positive discrepancy \(G-H\) is bounded by \(C(1+d+|Y-a|+e^{\nu|Y-a|})\), using the global slope bound and \(G\le H(0)\) on the far left. The landing requires \(|Y-a|\ge x+d/2\) or \(|Y-a|\ge w-x+d/2\). Choosing \(\nu\) sufficiently small within the moment neighborhood makes the exponential tail bound after expectation \(C(1+d)e^{-b d/2}(e^{-b x}+e^{-b(w-x)})\) with fixed \(b>2\nu\); fixed large \(d\) absorbs this in the negative-exponential slack. The linear margin from the previous paragraph remains.

For the nonlinear reproduction operator \({\cal T}f(x)=\mathbb E[1-\prod_i(1-f(x+Y_i-a))]\), bound small families linearly using the last paragraph, and big families by their probability. Scaled by \(e^xH(0)\), their contribution is at most \(H(0)e^{-R}F(x+R)\) by the first-moment bound on \(B\). This is uniformly smaller than the retained margin, since \(g(t)\gtrsim d/W\) on \([d,W-d]\). Thus \({\cal T}f\le f\) on \([0,w]\), automatically also to the left.

To the right the linear bound and \(H(y)\le C(1+w-y)\) for \(y\le w\) on the strip, plus \(G=H(0)e^y\) for \(y<0\), yield \({\cal T}f(x)\le C e^{-x}\): for \(x>w\), each contributing mark satisfies \(w-(x+Y-a)\le|Y-a|\). Therefore integrated leakage is \(O(e^{-w})\). The joint product-functional argument of 4259/4267 bounds one-step relative maximum-speed proxy increment by \(O(Ne^{-w})=O(L^{-3})\). After time tends to infinity, \(\theta(v-v_N)\ge a-O(L^{-3})\). The fixed pad costs \(O(L^{-3})\) relative to \(K/w^2\), so insert the eigenvalue and send \(\epsilon,\eta,\beta\downarrow0\). The effective-width conclusion is the first-order expansion of \(U_N\) or monotonic comparison from the lower bound.

Sources and caveats: the 4259 fixed-pad function and integrated product are inherited, as is the model of Mallein arXiv:1503.03762. The bounded-remainder theorem in [4255](../4255-additive-family-moment-classification/theorem.md) identifies a complementary moment threshold, not this one-sided coefficient. No priority claim. This is a one-sided statement under an exact cubic tail equivalent, not a full third-moment classification or a matched loglog correction.
