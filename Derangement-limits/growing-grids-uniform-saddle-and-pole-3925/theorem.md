# A saddle-point law for growing pinned permutation grids, including coalescence with the pole

December 19, 2026 UTC. Independently internally audited. Uses the [fixed prescribed-template model of batch 3918](../growing-grids-hidden-singleton-levels-3918/theorem.md), not a union over templates. Let \(k\ge2\) be fixed, \(m\to\infty\) the number of active points, \(B=L+1\) the number of visible-level gaps, and \(D_r\) the number of hidden patterns of length \(r\). There are no growth restrictions on these integers. Put
\[
 F(t)=(1-t)^{-B}\prod_{r=1}^k(1-t+k^{-r}t^r)^{-D_r},\qquad
 \mathscr D=t\,d/dt.
\]
Choose \(t\in(0,1)\) as the unique solution of \(\mathscr D\log F(t)=m\), let \(V=\mathscr D^2\log F(t)\), and put \(v=t/(1-t)^2\). If \(v/V\to0\), in particular whenever \(B\to\infty\), then the number of distinct permutation outputs is
\[
 U\sim k^m F(t)t^{-m}/\sqrt{2\pi V}.
\]
Otherwise the following subsequence formula covers every remaining regime: for a fixed \(B\) and \(v/V\to a\in(0,1/B]\), let \(\tau=\sqrt{1/a-B}\) and \(g_B(x)=x^{B-1}e^{-x}/(B-1)!\) for \(x\ge0\), zero for \(x<0\) (take \(g_1(0)=1\)). Then
\[
 U\sim \frac{k^mF(t)t^{-m}}{\sqrt V}\,
 \frac{1}{\sqrt a}\mathbb E[g_B(B-\tau Z)],\qquad Z\sim N(0,1).
\]
The equivalent is positive, including \(\tau=0\). In particular, the usual Gaussian saddle prefactor is not correct in general: take fixed \(B=1,D_r=0\), in which case the correction is \(e^{-1}\), not \(1/\sqrt{2\pi}\). This is specifically a counting theorem for a class with a number of prescribed levels that may grow without bound and can be superlinear in \(m\).

## Tilt and uniform estimates

By batch 3918, \(U=k^m[t^m]F(t)\,(1+O_k(e^{-c_km}))\). Under the \(t\)-tilt, independently take \(B\) geometric variables \(G\) with probabilities \((1-t)t^j\) on \(j\ge0\) and \(D_r\) variables \(H_r\) of probability generating function \(A_r(tz)/A_r(t)\), where \(A_r(x)=(1-x+k^{-r}x^r)^{-1}\). Their sum \(S\) satisfies the exact identity
\[
 [x^m]F(x)=F(t)t^{-m}\Pr(S=m).
\]
The derivative of the mean with respect to \(\log t\) is the variance and is strictly positive (there is at least one geometric variable); the mean tends from zero to infinity. Thus the saddle exists and is unique.

Uniformly for \(0<t<1\), the tilted \(H_r\) mean and variance are \(\asymp_k t\) and the centered absolute third moment is \(O_k(t)\). In fact the normalized coefficients of \(A_r\) are the probabilities that an iid \(k\)-letter word avoids a fixed unbordered distinct-letter word, bounded by \(C_k\rho_k^j\) for fixed \(\rho_k<1\) via disjoint windows; the coefficients at 0 and 1 are respectively 1 and at least \(1-1/k\). Therefore the first three raw moments are \(O_k(t)\), and \(p_0\gg_k1,p_1\gg_k t\) give lower bounds on mean and variance. They also imply \(|\mathbb E e^{i\theta H_r}|\le \exp(-c_k t\theta^2)\) on \([-\pi,\pi]\): square the modulus and keep only the terms with difference \(\pm1\). Write \(V_h\) for the total hidden variance. In particular \(V=Bv+V_h\gg_k m\).

The geometric centered absolute third moment is \(O(v+v^{3/2})\). For example its third raw moment is \(t(1+4t+t^2)/(1-t)^3\); use \(t\le1/2\) and \(t>1/2\) separately, absorbing the mean cube by Jensen. Its exact characteristic modulus is \((1+2v(1-\cos\theta))^{-1/2}\). The Lyapunov ratio of the triangular sum is thus \(O_k(V^{-1/2}+\sqrt{v/V})\).

## Gaussian local limit

If \(v/V\to0\), Lyapunov implies pointwise convergence of the normalized centered characteristic function to \(e^{-x^2/2}\), at \(\theta=x/\sqrt V\). For Fourier inversion only an integrable dominating bound is needed, uniformly on \(|x|\le\pi\sqrt V\). If \(V_h\ge V/2\) the hidden factors give \(e^{-c_k x^2}\). Otherwise \(Bv\ge V/2\) and \(v/V\to0\) forces \(B\to\infty\) on these indices. The geometric factors bound the modulus by \((1+c x^2/B)^{-B/2}\). For \(B\ge4\) this is bounded by \((1+c x^2/4)^{-2}\), since \((1+y/B)^B\) increases in \(B>0\). These two integrable envelopes, together with centering at the integer \(m\), prove \(\Pr(S=m)\sim (2\pi V)^{-1/2}\).

## Coalescence with the pole

Suppose \(B\) is fixed and \(v/V\to a>0\), so \(t\to1\). Put \(s=1-t\), and let \(Q\) be the hidden sum. Then \(s^2V\to 1/a\) and \(s^2V_h\to1/a-B=\tau^2\). If \(\tau=0\), \(s(Q-\mathbb E Q)\to0\) in probability by Chebyshev. If \(\tau>0\), \(V_h\to\infty\) and the hidden Lyapunov ratio is \(O_k(V_h^{-1/2})\), so \(s(Q-\mathbb E Q)\Rightarrow\tau Z\). Consequently \(s(m-Q)=Bt-s(Q-\mathbb E Q)\Rightarrow B-\tau Z\).

The independent geometric sum has mass \(p_j=s^B \binom{j+B-1}{B-1}(1-s)^j\) for \(j\ge0\), zero otherwise. Uniformly on integers, \(p_j/s-g_B(sj)\to0\). On bounded nonnegative \(sj\), this follows by expanding the fixed product \(s^{B-1}\prod_{\ell=1}^{B-1}(j+\ell)\) and using \(\log(1-s)=-s+O(s^2)\); outside a fixed compact interval the product times \(e^{-sj}\) bounds the error by a uniformly decaying exponential times a fixed polynomial. For negative \(j\) both terms vanish. Conditioning on \(Q\) now gives
\[
 \Pr(S=m)/s\longrightarrow \mathbb E[g_B(B-\tau Z)].
\]
The only possible discontinuity of \(g_B\) is at zero for \(B=1\); the limiting random argument has no atom there because it is either normal with positive variance or the strictly positive constant \(B\). This proves the correction, including the absence of any hidden factors. Every sequence has subsequences covered by one of the two assertions: either \(v/V\to0\), or it stays bounded below along a subsequence, forcing \(B\) bounded; refine to constant \(B\) and a limit of \(v/V\). No fixed proportion assumptions are needed.

Prior art: [Flajolet and Sedgewick, Analytic Combinatorics, Ch. VIII](https://algo.inria.fr/flajolet/Publications/book.pdf) for the classical saddle/local-limit method for large powers; [Alshammari and Bevan](https://arxiv.org/abs/2408.00607) for asymptotics of fixed monotone grids. This is the variable-count prescribed-template specialization with the explicit pole correction; no general novelty or priority claim. The count transfer and the avoidance-law derivation remain those of 3918. No change to its exponentially close anchor distribution.


Run `node check.cjs` to replay 63 exact avoidance recurrences, 432 feasible products (401,624 brute word checks), and 415 exact checks on geometric masses. The local limit and pole correction are analytical.
