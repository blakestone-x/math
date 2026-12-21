# The signed second response to heavy offspring tails

## Statement

Use the discrete fixed-capacity branching-selection model and notation of [the third-order audit](../4230-third-order-width/theorem.md): bounded displacements, independent finite families across parents and generations, \(J\ge1\), \(1<\mathbb E J<\infty\), finite positive critical tilt \(\theta\), and tilted displacement variance \(\sigma^2>0\). The \(N\) rightmost children survive. Under the tilt-marked child-and-family law write \(F(x)=Q(\log J>x)\). Put
\[
W=\log N+3\log\log N,\quad U_N=\sqrt{\pi^2\sigma^2/(2\theta(v-v_N))},\quad
H_w(x)=\frac{w}{\pi}\sin(\pi x/w),\quad S(w)=\int_0^w F(x)H_w(x)^2\,dx.
\]
Suppose \(F(x)\sim c x^{-\alpha}\), \(c>0\). Write \(\gamma=2/\sigma^2,\;\beta=\gamma c\).
* If \(2<\alpha<5/2\), then \(W-U_N=\gamma S(W)+C_\alpha W^{5-2\alpha}+o(W^{5-2\alpha})\), where \(C_\alpha<0\) is given below by a coercive Dirichlet problem on \((0,1)\).
* If \(\alpha=5/2\), then \(W-U_N=\gamma S(W)-4\beta^2\log W+o(\log W)\). If additionally \(F(x)=c x^{-5/2}+O(x^{-5/2-\eta})\) for any \(\eta>0\), the little-oh error here is \(O(1)\).

More generally, at the critical power envelope \(F(x)=O((1+x)^{-5/2})\), equation (B) gives the exact integral second response up to bounded error, without regular variation.

These expansions subtract the **exact** \(S(W)\). Regular variation alone does not allow replacing it by its power asymptotic at this precision. The result is about the limiting speed at fixed capacity, not convergence at finite generation.

## Reduction to the shooting problem

Use [width.md equations (3), (7), (11)–(14)](../../v8/width.md), whose model comparison was reconstructed independently in the preceding audit. In both speed bounds take \(w=W\). For the two upper shooting solutions \(u\), let \(r\) be their shooting frequency, \(\rho=rw\), \(V_*(x)=V_i(x+B)\), and \(q=\gamma V_*(u-C_0)_+\). The marked second log moment is finite here. Put
\[
b=\cos(rd)+\int_{-2B}^w \cos(ry)q(y)\,dy,\qquad H_r(x)=\sin(rx)/r.
\]
The preceding estimates give \(b\asymp1,\ u(w)=O(1),\ |u'|\le2,\ u\ge0\) on \([0,w]\), \(|r-\pi/w|=O(w^{1-\alpha})\), and \(q/b\le C(1+x)^{1-\alpha}\) on \([0,w]\). All constants may depend on the fixed cutoffs and law. The exact sine-addition identity is
\[
u(x)/b-H_w(x)=H_r(x)-H_w(x)-H_r(x)\int_x^w\cos(ry)\frac{q(y)}bdy
+\frac{\cos(rx)}b\left[H_r(d)-\int_{-2B}^x H_r(y)q(y)dy\right].
\tag{A}
\]
In (12), replacing the clipping by \(u-C_0\) or by \(u\) costs \(O(1)\) in \(\int qH_w\), because \(\int xV_*<\infty\). Replacing \(V_*\) by \(F\) **in the leading term** costs \(O(1)\) by (14), since \(\int x\log(2+x)F(x)\,dx<\infty\). Both \(V_*\) satisfy \(V_*(x)\sim c x^{-\alpha}\) and the same power envelope as \(F\).

## Power correction

Let \(h(t)=\sin(\pi t)/\pi,\ J_0=\int_0^1h^2=1/(2\pi^2),\ A=\int_0^1t^{-\alpha}h^2,\ D=\beta A/J_0,\ \varepsilon=w^{2-\alpha}\), and put
\(z_w(t)=[u(wt)/(bw)-h(t)]/\varepsilon\).
From (13), \(|z_w(t)|\le Ct^{3-\alpha}\) for \(t\ge1/w\): the tail term there is \(O(x^{3-\alpha})\) and the frequency term is no larger for \(x\le w\). Below \(1/w\), \(|z_w|\le Cw^{\alpha-3}\). The leading part of (12), with these bounds and dominated convergence, gives \((\rho^2-\pi^2)/\varepsilon\to D\). Thus \((\rho-\pi)/\varepsilon\to\mu=D/(2\pi)\).

For fixed \(0<t\le1\), apply (A) with \(x=wt\). The forcing satisfies \(w q(ws)/(b\varepsilon)\to\beta s^{-\alpha}h(s)\) for fixed \(s>0\), and is bounded by \(Cs^{1-\alpha}\) on \(s\ge1/w\). The integral from \(t\) to 1 is separated from zero; the integral up to \(t\) has the extra sine factor \(O(s)\), hence is integrable at zero. The bounded initial interval contributes \(O(1/(w\varepsilon))\). This proves
\[
z_w(t)\to e(t)=\mu\partial_r[\sin(rt)/r]_{r=\pi}
-\beta h(t)\int_t^1\cos(\pi s)s^{-\alpha}h(s)\,ds
-\beta \cos(\pi t)\int_0^t s^{-\alpha}h(s)^2\,ds.
\]
In (12) divide \(\int uH_w\) by \(bw^3\) to get \(J_0+\varepsilon\langle h,e\rangle+o(\varepsilon)\). In the forcing integral, the normalized cross term converges since \(w^\alpha V_*(wt)h(t)z_w(t)\) is dominated on \([1/w,1]\) by \(Ct^{4-2\alpha}\); its initial contribution is \(O(w^{2\alpha-5})=o(1)\). Writing \(g(t)=(t^{-\alpha}-A/J_0)h(t)\), expansion of the quotient gives
\[
\rho^2-\pi^2=\frac{\gamma S(w)}{wJ_0}+
\varepsilon^2\frac{\beta}{J_0}\langle g,e\rangle+o(\varepsilon^2).
\]
All \(O(1)\) errors from (12), clipping and shifting became \(O(w^{-1})=o(\varepsilon^2)\). Expanding \(w-\pi/r=w(1-\pi/\rho)\) in \(\rho^2-\pi^2\) gives
\[
w-\pi/r=\gamma S(w)+w\varepsilon^2\left(\beta\langle g,e\rangle-\frac{3D^2}{8\pi^4}\right)+o(w\varepsilon^2).
\]

For the sign and a reproducible characterization, \(e(0)=0\) by its endpoint estimate \(O(t^{3-\alpha})\); \(e(1)=-\mu/\pi+\beta A=0\). Differentiating the displayed integrals cancels their boundary derivative terms and gives \(e'=O(t^{2-\alpha})\) at zero, so \(e\in H_0^1\). On the interior the equation is \((-\partial_t^2-\pi^2)e=-\beta g\); it holds weakly on \(H_0^1\) by density since \(|\varphi(t)|\le\sqrt t\|\varphi'\|_2\) makes \(g\in H^{-1}\). For \(f=e-h\langle h,e\rangle/J_0\) this is the same equation on \(h^\perp\), where the Dirichlet sine basis gives coercivity. Because \(\langle g,h\rangle=0\), the coefficient is
\[
 C_\alpha=-\int_0^1(|f'|^2-\pi^2|f|^2)\,dt-\frac{3D^2}{8\pi^4}<0.
\]
The quadratic form is nonnegative and \(D>0\). This characterization, or the explicit integrals defining \(e\), computes the same coefficient without a numerical sign test.

## Critical envelope and logarithmic correction

In fact only \(F(x)\le C(1+x)^{-5/2}\) is needed for an explicit second response with bounded error. Put \(A_0(x)=\int_0^x t^2F(t)\,dt\) and \(B_0(x)=\int_x^\infty tF(t)\,dt\). We prove
\[
 W-U_N=\gamma S(W)-\gamma^2\int_0^W (A_0(x)/x)^2\,dx+O(1).
\tag{B}
\]
In particular the residual after subtracting \(\gamma S\) is bounded if and only if this nonnegative integral is finite at infinity.

By (13), \(|u/b-H_w|\le C\sqrt{1+x}\) on \([0,w]\). On \(1\le t\le w\), the difference \(q(t)/b-\gamma tF(t)\) is bounded in absolute value by
\[
 C\bigl[V_*(t)\sqrt t+V_*(t)t(t/w)^2+t|V_*(t)-F(t)|\bigr].
\]
This follows from the clipping bound, the estimate for \(u/b-H_w\), and \(|H_w(t)-t|\le Ct(t/w)^2\). The Fubini argument of (14) also gives \(\int_1^w t^2|V_*(t)-F(t)|\,dt=O(1)\): its proof already bounds this larger weight by the integrable first log-weighted tail, regardless of \(w\).

In (A), replace \(q/b\) by \(\gamma tF(t)\), the cosine factors by 1, and \(H_r(t)\) by \(t\). In the lower integral up to \(x\), the three forcing-error terms after multiplication by \(t\) have respective integrals \(O(\log(2+x)), O(x^{5/2}/w^2), O(1)\). In the upper integral after multiplication by \(x\), their respective costs are \(O(1), O(x/\sqrt w), O(1)\), using \(x\le t\) for the shift error. The cosine and sine replacements add the same estimates from \((t/w)^2\); their prefactors at \(x\) cost \(O(x^{5/2}/w^2)\) since \(A_0(x)=O(\sqrt x)\), \(B_0(x)=O(x^{-1/2})\) for \(x\ge1\). Extending the upper tail to infinity costs \(O(x/\sqrt w)\); the bounded initial segment costs \(O(1)\) and the free sine difference costs \(O(x^2/w^{3/2})\). These bounds prove uniformly for \(1\le x\le w\) that
\[
 u(x)/b-H_w(x)=-\gamma[A_0(x)+xB_0(x)]+O(\log(2+x)+x/\sqrt w).
\]
The remainder integrates to \(O(1)\) against \(V_* H_w=O(x^{-3/2})\). In the main correction, replace \(V_*H_w\) by \(xF\); the shift costs \(O(\int x^{3/2}|V_*-F|)=O(1)\), and the sine replacement costs \(O(\int_1^w x^{-1}(x/w)^2dx)=O(1)\). Finite initial intervals also cost \(O(1)\). The phase denominator and quadratic Taylor correction cost \(O(M(w)^2/w)=O(1)\). Consequently the signed numerator correction to the width is
\[
 -\gamma^2\int_0^w xF(x)[A_0(x)+xB_0(x)]dx+O(1).
\]
Tonelli gives \(\int_0^w x^2F(x)B_0(x)dx=\int_0^w xF(x)A_0(x)dx+A_0(w)B_0(w)\), with the boundary product bounded. Also
\(2\int_0^w xF(x)A_0(x)dx=A_0(w)^2/w+\int_0^w(A_0(x)/x)^2dx\)
by differentiation of \(A_0^2/x\); the endpoint at zero vanishes and \(A_0(w)^2/w=O(1)\). This proves (B) after the same transfer as in the power case.

If \(F(x)\sim cx^{-5/2}\) then \(A_0(x)\sim2c\sqrt x\), giving \(4c^2\log W+o(\log W)\) for the integral in (B). Under the stronger tail rate, for \(0<\epsilon<\min(\eta,1/2)\) one has \(A_0(x)=2c\sqrt{x}+O(x^{1/2-\epsilon})\) for \(x\ge1\), so the remainder in that integral is bounded. This envelope formula also handles tails without a limiting power coefficient. For example \(F(x)\sim cx^{-5/2}/\sqrt{\log x}\) gives \(A_0(x)\sim 2c\sqrt{x/\log x}\) by comparison with the derivative of the latter function, and a divergent second correction \(-4\beta^2\log\log W+o(\log\log W)\).

## Transfer and prior work

Each cutoff gives the same expansion evaluated at \(w=W\). The speed inequalities (7) and (11) transfer them to \(U_N\) with \(O(1)\) width error, since \(r^2\asymp W^{-2}\) and the errors in the speed bounds are \(O(W^{-3})\). No derivative of the marked tail was used, and atomic laws are included. The family-size realizations in width.md §6 supply examples in both regimes while holding the mean offspring measure fixed.

[Bérard–Gouéré](https://arxiv.org/abs/0811.2782) and [Mallein](https://arxiv.org/abs/1503.03762) establish leading-order results; [Mallein's habilitation (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103) records the bounded-remainder prediction in the binary setting. The preceding audit establishes the heavy-tail response to first order and bounds the remaining error; here the next nonzero term is determined, in the regularly varying regimes stated. Targeted prior-art search on 2026-12-21 found those leading and predicted binary results, not the displayed marked-tail coefficients. Independent internal derivations and a separate cross-check of the logarithmic constant were completed; this is not a claim of external peer review or exhaustive priority.
