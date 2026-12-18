# Sharp spatial slope of the separable occupation profile

Use the radial occupation probabilities \(h=h_-\), \(h_+=p_0\mathbf1_{\{0\}}+\psi(h)\), \(W=h-\psi(h)=D(h)\), \(D(z)=kz^2/(1+az)\), and jump Green function \(G=\sum_{\ell\ge0}\nu^{*\ell}\). Constants \(c_G,c\) use [3692](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Derangement-limits/separable-second-order-matching-3692/theorem.md)'s notation, with \(c=2kc_G^2\). Let \(\Delta f(x)=f(x)-f(x+1)\). Then for each sign,
\[
 \Delta h_\pm(x)=\frac{c_G}{2c\,x^{3/2}\log x}
  + O\!\left(\frac{\log\log x}{x^{3/2}\log^2x}\right)
 \quad(x\longrightarrow+\infty).
\]
In particular the true profile varies by at most \(O(\theta h(x))\) on a radial block \([x,(1+\theta)x]\), \(0<\theta\le1\), uniformly for large \(x\). A geometric mesh thus controls the variation in the **true** profile with \(O(\theta^{-1}\log R)\) bins through radius \(R\); this is distinct from the pointwise residual obstruction to a geometric staircase trial (3755). No numerical \(C_{\rm sep}\), instantiated slope bound or bound on the gap of a particular solver is asserted.

## Green derivatives and positivity

Recall the exact prior inputs:
\[
 G(x)=c_G|x|^{-1/2}+O(|x|^{-1}),\quad
 h_\pm(x)\asymp (|x|^{1/2}\log |x|)^{-1},\quad
 h_+=2p_0 G-G*W,
\]
\[
 \sum_j W(j)=2p_0,\qquad
 \sum_{|j|>r}W(j)=\frac1{c\log r}
       +O\left(\frac{\log\log r}{\log^2r}\right),\qquad
 W(j)\ll \frac1{(2+|j|)\log^2(2+|j|)} .
\]
These are the Green cancellation and occupation law from 3692 and its pinned dependencies. The radial nonincrease of \(h\) is from 3746. Set \(\eta=\nu(1)-\nu(0)>0\), \(\mu=\nu+\eta\delta_0\). The probability \(\mu/(1+\eta)\) is symmetric unimodal (3740). Its Green function equals \((1+\eta)G\): expand \([(\nu+\eta\delta_0)/(1+\eta)]^{*n}\) in nonnegative kernels and sum the binomial series over \(n\). Convolution of two nonnegative radial nonincreasing sequences preserves radial nonincrease (layer-cake over symmetric integer intervals), so \(G\) is radial nonincreasing. All \(G\) coordinates are finite, also by integrability of the Fourier resolvent below. Since \(W\) is nonnegative radial nonincreasing, so is \(G*W\), by monotone limits of interval layer-cake and \(W\in\ell^1\). In particular \(0\le\Delta h_+(x)\le2p_0\Delta G(x)\) for \(x\ge1\).

For clarity the differentiated Green bounds are proved here. Define \(F(z)=S(\rho z)\) as in 3720 and \(M(t)=1/(1-F(e^{it}))\). The exact jump characteristic function is \(|M(t)|^2-1\) by the ordered sibling-list convolution, so
\[
 \widehat G(t)=\bigl[2-|M(t)|^2\bigr]^{-1}.
\]
Away from \(t=0\bmod 2\pi\) the expression is smooth: the square root's branch point on the unit circle is only \(1\), and the jump characteristic is strictly less than one by aperiodicity. For \(0<t\ll1\), \(F(e^{it})=s-\frac14\sqrt{1-\rho^2}\,e^{-i\pi/4}t^{1/2}+O(t)\) with a convergent power series in \(t^{1/2}\). Because \(1-s=1/\sqrt2\) and the displayed coefficient has positive real part when subtracted, \(2-|M(t)|^2\) has a strictly positive multiple of \(t^{1/2}\) as its first term. For negative \(t\) use evenness. Thus the derivatives through order \(l\) obey \(|\widehat G^{(l)}(t)|\ll_l |t|^{-1/2-l}\). Integrability and Fourier inversion can be justified using the Abel-resolvent \((1-\lambda\widehat\nu)^{-1}\) and dominated convergence: where \(\widehat\nu\ge0\) the integrands are bounded by \(\widehat G\), elsewhere by 1.

The multiplier for \(\Delta^j\), \(j=1,2\), is \((1-e^{-it})^j\) in the convention \(G(x)=(2\pi)^{-1}\int e^{-ixt}\widehat G(t)\,dt\). Its product with \(\widehat G\) has derivatives of order \(l\le j+1\) of size \(O(|t|^{j-1/2-l})\). Split the coefficient at a smooth periodic cutoff supported on \(|t|\le2/x\) which equals one on \(|t|\le1/x\). The small region contributes \(O(x^{-j-1/2})\) directly. On the complement integrate by parts \(j+1\) times: the final derivative has integral \(O(x^{1/2})\), including transition-strip derivatives by the same scale, so the contribution is again \(O(x^{-j-1/2})\). Hence
\[
 |\Delta G(x)|\ll(1+|x|)^{-3/2},\qquad
 |\Delta^2G(x)|\ll(1+|x|)^{-5/2}.
\]
With \(L=\lfloor x^{3/4}\rfloor\), the average of \(\Delta G(x),\ldots,\Delta G(x+L-1)\) differs from \(\Delta G(x)\) by \(O(Lx^{-5/2})\). Using the known undifferentiated asymptotic at \(x,x+L\) gives
\[
 \Delta G(x)=\frac{c_G}{2}x^{-3/2}+O(x^{-7/4}).
\]

## Two-step cancellation

The initial bound \(\Delta h_+\ll x^{-3/2}\) transfers to \(\Delta h\ll x^{-3/2}\) since \(\psi'(z)\) is bounded below by its \(k=2\) term on \([0,1/2]\), which contains \(h(x)\) for all large \(x\). Since \(D'(z)=O(z)\), initially \(\Delta W(x)\ll x^{-2}/\log x\).

In \(\Delta(G*W)(x)=\sum_{y\in\mathbb Z} W(y)\Delta G(x-y)\), partition the sum into:
- \(|y|\le x/2\). By the second-difference estimate the replacement of \(\Delta G(x-y)\) by \(\Delta G(x)\) costs \(O(x^{-5/2}\sum_{|y|\le x/2}|y|W(y))=O(x^{-3/2}/\log^2x)\). For the weighted sum split at \(\sqrt{x}\), using finite total mass below and the pointwise estimate above.
- Paired sites \(y=x-k,x+1+k\) for \(0\le k\le\lfloor x/3\rfloor\); disjoint from the first region for large integer \(x\). By symmetry of \(G\), their contributions add to \(\Delta G(k)[W(x-k)-W(x+1+k)]\). This costs \(O(x^{-2}/\log x)\sum_{k\le x/3}(2k+1)(1+k)^{-3/2}=O(x^{-3/2}/\log x)\). It costs \(O(x^{-3/2}/\log^2x)\) if \(\Delta W(t)\ll t^{-2}/\log^2 t\).
- Other sites with \(x/2<|y|\le2x\) satisfy \(|x-y|\gg x\) and have total \(W\)-mass \(O(\log^{-2}x)\). Sites with \(|y|>2x\) contribute \(O(\sum_{|y|>2x}|y|^{-5/2}\log^{-2}|y|)=O(x^{-3/2}/\log^2x)\).

Therefore, using the prior exact mass cancellation,
\[
 \Delta h_+(x)=\Delta G(x)\sum_{|y|>x/2}W(y)
              +O(x^{-3/2}/\log x).
\]
This gives \(\Delta h_+,\Delta h\ll x^{-3/2}/\log x\), so the improved bound on \(\Delta W\) in the middle region now holds. Re-evaluating with it improves the last error to \(O(x^{-3/2}/\log^2x)\). Substituting the exact tail asymptotic and leading Green slope proves the claimed formula for \(h_+\). For \(h\), use \(\psi'(z)=1+O(z)\) at zero and the mean value theorem. Finally sum the proved slope on a radial multiplicative block and use the known size lower bound for \(h(x)\) to obtain the stated mesh-control consequence. This does not assert comparison or convergence of a compressed nonlinear iteration.

For actual reconstruction at finite radii, the exact positive odd-kernel difference equation can also be used. With \(Q(z)=z+\eta\psi(z)\), \(b=p_0(\delta_0+\nu)\), put \(v(y)=\Delta(\psi(h))(y)\) for \(y\ge0\). Differencing the \(Q\) equation of 3746 and pairing opposite half-line indices gives
\[
 \Delta Q(h)(x)=\Delta b(x)+\sum_{y\ge0}
 [\mu(x-y)-\mu(x+y+1)]v(y)\qquad(x\ge0).
\]
The kernel is nonnegative because \(|x-y|\le x+y+1\) and \(\mu\) is radial nonincreasing. Thus one may bracket slopes by bracketing the nonnegative terms directly if useful. No implementation or speedup is claimed.
