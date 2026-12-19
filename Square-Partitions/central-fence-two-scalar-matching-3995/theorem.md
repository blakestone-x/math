# A two-scalar-ODE exact reduction for centrally symmetric fence walls

This is an exact criterion for existence of a proper chord-law successor, not a proof that a nonround example exists. It complements [fixed-wall finiteness](../finitely-many-global-fence-successors-3986/theorem.md) and does not remove the small divisors of [the formal disk bifurcation](../fourfold-formal-disk-fence-bifurcation-3988/theorem.md).

Let \(R\) be a positive continuous periodic radius in the outward-normal angle parametrization of a strictly convex wall, with \(X'=RT\). For a central wall choose origin at its center, so \(R(\theta+\pi)=R(\theta)\), \(X(\theta+\pi)=-X(\theta)\). At length \(L>0\) put \(x=(\pi-u)/2\),
\[
 a(u)=\frac{\tan x}{2x},\qquad
 d(u)=\frac{2x\csc(2x)-1}{4x^2},\qquad A=L a,\quad D=L d,\quad C=A-D,
\quad 0<u<\pi .
\]
Then \(a'<0,d>0\) and \(a'=-d\cot(u/2)\), the latter by differentiating the displayed formula. Let \(z(u)=\int_{\pi/2}^u d(v)\,dv\). The two scalar equations are
\[
 z_+'=R(\theta)/L-a(u(z_+)),\qquad
 z_-'=-R(\theta)/L+a(u(z_-)).
\]
Each has at most one proper periodic solution. Indeed, in the forward equation the right side is strictly increasing in \(z\), so any two nonintersecting solutions have positive difference with positive derivative everywhere (or exchange them), impossible for periodic solutions; uniqueness at an intersection follows from local Lipschitz regularity in \(z\). The backward equation has the opposite monotonicity and the same conclusion. For two lengths where proper periodic solutions exist, \(L_2>L_1\) implies \(z_{\pm,2}>z_{\pm,1}\) pointwise: at a nonpositive minimum of their difference the derivative is zero, while the strict length-force difference and monotonicity give a negative forward derivative or positive backward derivative. In a central wall both periodic solutions are automatically \(\pi\)-periodic, by uniqueness under translation.

For every \(0<L<2R_{\min}\) each scalar equation has a periodic solution. Take \(u_\ell=a^{-1}(R_{\max}/L),u_h=a^{-1}(R_{\min}/L)\), so \(0<u_\ell\le u_h<\pi\). The forward field points out of the closed interval \([z(u_\ell),z(u_h)]\), so its reverse-time flow leaves it invariant and has a fixed point after a full backward period by the intermediate value theorem. The backward field leaves the interval invariant in forward time and likewise has a fixed point. Local existence and continuation hold on this compact interval. A constant radius gives the trivial constant solution. This is a sufficient interval for the auxiliary ODEs, not a necessary bound on proper chord lengths.

Write \(f(\theta)=\theta+u(z_+(\theta))\), \(g(\theta)=\theta-u(z_-(\theta))\). Every proper chord-law successor of length \(L\) supplies exactly this pair and satisfies \(g=f^{-1}\) by the differentiated contact laws in 3986. Conversely if the two proper periodic scalar solutions exist and \(f\circ g=\mathrm{id}\), then degree one and the right inverse imply \(f,g\) are inverse: \(g\) is an injective degree-one continuous circle map and hence a homeomorphism, so both are inverses and \(C^1\). The two equations give
\[
 R(\theta)=C+D f',\qquad
 R(f(\theta)) f'=D+C f'.
\]
Define \(E(\theta)=X(f(\theta))-X(\theta)-A(u,L)[n(f(\theta))-n(\theta)]\).
With \(\gamma=f(\theta)\), \(u' = f'-1\), and \(n(\gamma)-n(\theta)=\tan(u/2)[T(\theta)+T(\gamma)]\), the first equation and \(A_u\tan(u/2)=-D\) give
\[
 E'=[(R(f)-A)f'+D(f'-1)]T(f)=0
\]
by the second equation. Thus in general exact matching forces a **constant residual vector**. In a centrally symmetric wall it vanishes because \(\pi\)-periodicity of the scalar solution gives \(E(\theta+\pi)=-E(\theta)\). For a noncentral wall matching plus the residual vanishing at one basepoint is necessary and sufficient; this extra condition must not be dropped.

For a simple auxiliary orientation guarantee, \(D/A\ge1/3\). This is equivalent to \(x(3-2\sin^2x)-3\sin x\cos x\ge0\), whose derivative is \(4\sin x(\sin x-x\cos x)>0\) for \(0<x<\pi/2\). Therefore \(C\le 2A/3\), and if \(R_{\max}<3R_{\min}/2\) the periodic solutions on the displayed interval give \(f'>0\) and \(g'>0\) even before matching, by the scalar equations and \(A\le R_{\max}\).

Thus in the central near-disk problem the two elementary periodic solves exist uniquely, and the single nonnegative scalar diagnostic \(\int_0^{2\pi}|f(g(\theta))-\theta|^2\,d\theta\), taken on the degree-one lifts with forward and backward proper increments, is zero exactly for true contact-law branches inside the length sweep interval. Pointwise-in-length numerical slopes or a near-zero diagnostic do not themselves prove equality or actual existence. No experimental solve or claim on area minimization.


As a separate necessary bound, any proper periodic auxiliary solution requires $L<2\overline R$, by integration and $a(u)>1/2$, where $\overline R$ is the mean radius. This is not an existence condition. An independent cold audit verified the two flow directions, inverse-lift criterion, cancellation of the constant residual and orientation bounds.
