# Whitney extension on a separable Hilbert space at order two

I find the anchor-weight argument valid. It gives an affirmative answer to Johanis, arXiv:2507.09384v1, Problem 18 (p. 8), for real-valued functions and matches the full prescribed jet, with local rather than uniform hypotheses. This note gives an independent implementation including a short smoothing lemma based solely on finite-dimensional convolutions. The smoothing uses only separability and local bounds. I have also checked the truncation and Gaussian alternative in rio-johanis.tex through the smoothing lemma, which appears valid.

## An elementary local smoothing lemma

Let \(H\) be a separable real Hilbert space, \(F\in C^{1,1}(B(x_0,2R))\) with \(\operatorname{Lip}(DF)\le L\), \(0<\delta<R/4\). There is \(G\in C^\infty(B(x_0,R))\) with
\[
  |G-F|\le CL\delta^2,\quad
  \|DG-DF\|\le CL\delta,\quad
  \|D^2G\|\le CL. \tag{1}
\]
Constants are universal. When \(L=0\) take \(G=F\). Translate the center to zero. Let \(P_n\) be orthogonal projection onto the first \(n\) coordinates of a fixed orthonormal basis, \(P_0=0,\ Q_n=I-P_n\). Use the constant projection \(I\) after the last basis element in finite dimension.

Take a fixed decreasing smooth cutoff \(\chi\) between zero and one, equal to one on \([0,1/4]\), zero on \([1,\infty)\). Write
\[
 X_n(x)=\chi(\|Q_nx\|^2/\delta^2),\quad X_{-1}=0,\qquad
 w_n=X_n-X_{n-1},\quad n\ge0 .
\]
The \(w_n\) are nonnegative and sum to one locally finitely. Indeed, on a neighborhood of each \(x\) all sufficiently late \(Q_n\) are small on that neighborhood. Their supports, including derivative supports, lie in \(\|Q_nx\|\le\delta\). The important variation bounds are
\[
 \sum_n |D w_n(x)v|\le C/\delta,\qquad
 \sum_n |D^2 w_n(x)[v,v]|\le C/\delta^2 \qquad(\|v\|=1). \tag{2}
\]
To see them, at each point start with the earliest \(n_0\) with \(\|Q_{n_0}x\|\le\delta\); earlier terms vanish with all derivatives. The three sequences for \(n\ge n_0\),
\[
 z_n=\|Q_nx\|^2/\delta^2,\qquad
 u_n=\langle Q_nx,Q_nv\rangle/\delta,\qquad v_n=\|Q_nv\|^2
\]
are bounded by one and have total variations at most one, by monotonicity of the squared norms and \(\sum_{i>n_0}|x_i v_i|/\delta\le1\) for the middle term. Therefore \(2\chi'(z_n)u_n=\delta D X_n(x)v\) and \(4\chi''(z_n)u_n^2+2\chi'(z_n)v_n=\delta^2 D^2X_n(x)[v,v]\) have bounded total variations, also allowing the first jump from zero, proving (2).

By compactness of the projected closed radius \(R\) ball in \(P_nH\), choose \(N_n\ge n\) with
\[
 \sup_{\|x\|\le R}\|Q_{N_n}\nabla F(P_n x)\|\le L\delta.
\]
This choice of a *later* truncation is essential. On the support of \(w_n\), \(\|Q_{N_n}x\|\le\delta\), \(\|Q_{N_n}\nabla F(x)\|\le2L\delta\). Taylor's formula and orthogonality show that \(F(P_{N_n}x)\) differs from \(F(x)\) by at most \((5/2)L\delta^2\), and its derivative \(P_{N_n}\nabla F(P_{N_n}x)\) from \(\nabla F(x)\) by at most \(3L\delta\). On \(P_{N_n}H\), convolve \(F\) with a smooth centered probability supported in the radius \(\delta\) ball, then pull back by \(P_{N_n}\). The new function \(G_n\) is smooth on \(B(0,R)\), with the same two errors up to absolute constants by Taylor's formula, and Hessian norm at most \(L\) since the gradient Lipschitz constant is preserved.

Finally put \(G=\sum_n w_n G_n\). In its first and second derivatives, terms involving derivatives of the weights may subtract the first jet of \(F\) at the point. Thus
\[
 D^2G[v,v]=\sum_n w_nD^2G_n[v,v]
 +2\sum_n Dw_n[v](DG_n-DF)[v]
 +\sum_n D^2w_n[v,v](G_n-F).
\]
Use (2), with the analogous first derivative identity, to get (1). No second Fréchet derivative of \(F\) was used. Scalar symmetric Hessians are controlled by their diagonal norm. This also explains why a global truncation of the final extension would be too crude: the output of this lemma has locally finite-rank Hessian. To reproduce noncompact prescribed Hessians one applies (1) only to local residuals, adding the exact reference polynomial back afterwards.

## Local setup and weights

Use the jet notation \(P_a\) of the proposed proof. Johanis Definition 1 says that the maximum \(R_{ab}\) of the normalized remainders in both orientations satisfies \(R_{ab}\to0\) for distinct \(a,b\to a_0\), at each \(a_0\in E\), for \(j=0,1,2\). This is weaker than a uniform small-scale condition on \(E\). Initially restrict \(E\) to its intersection with a small closed ball about one site on which \(R_{ab}\le1\) for all pairs. A local extension on a smaller open concentric ball suffices, and all its anchors may be taken in this restricted set.

At scale \(t>0\) set
\[
 u_a=t+\sup_{b\ne c\in E}
         \frac{t R_{bc}}{t+\|a-b\|+\|a-c\|},\qquad
 W_a(x)=u_a(1+\|x-a\|^2/t^2)^{3/2}.
\]
The empty supremum is zero. We have \(t\le u_a\le t+1\) and
\[
 R_{ab}\le u_a(1+\|a-b\|/t),\qquad
 u_b\le(1+2\|a-b\|/t) u_a.
\]
The second inequality follows by the triangle inequality inside each denominator. If \(a\to a_0\) and \(t\downarrow0\), then \(u_a\to0\): pairs wholly inside a given neighborhood of \(a_0\) have small \(R\), while any other pair has denominator bounded below by a fixed positive distance once \(a\) lies in a smaller neighborhood. This step is why replacing \(u_a\) by a uniform modulus is unsafe.

For all \(a,b,x,\ 0\le j\le2\) one has
\[
 \|D^j(P_b-P_a)(x)\|\le C t^{2-j}(W_a(x)+W_b(x)). \tag{3}
\]
Choose \(c\in\{a,b\}\) farther from \(x\), and \(s=\|x-c\|\), so \(\|a-b\|\le2s\). Taylor expanding at \(c\) bounds the left side by \(C R_{ab}s^{2-j}\). Now \(R_{ab}\le (1+2s/t)u_c\), and \((s/t)^{2-j}(1+2s/t)\le C(1+s^2/t^2)^{3/2}\). In particular the exponent three suffices globally, including when the step stencil is far from the anchor set.

The weights satisfy \(\|D\log W_a\|\le C/t\), \(\|D^2 W_a\|\le CW_a/t^2\). Thus for \(\|h\|,\|e\|\le t\), \(W_a(x+h)\le C W_a(x)\) and, with \(A_hT=(T(x+h)+T(x-h))/2,\ \Delta_h=A_h-I\),
\[
 A_hW_a\le(1+C_* \|h\|^2/t^2) W_a,\qquad
 |\Delta_e W_a|\le C W_a\|e\|^2/t^2 .
\]

## A one-stage monotone Bellman construction

For \(D\) large absolute use
\[
 U(x)=\inf_b\{P_b(x)+Dt^2W_b(x)\},\qquad
 S_v(x)=\inf_b\{-\tfrac12 D^2P_b[v,v]+D W_b(x)\}
                \quad (\|v\|=1).
\]
The infima are finite by (3), and
\[
 |U-P_a|\le C t^2 W_a,\qquad
 |S_v+\tfrac12D^2P_a[v,v]|\le C W_a .
\]
For \(\|e\|\le t\), also
\[
 \Delta_e(U-P_a)\le C W_a\|e\|^2,\qquad
 \Delta_e(S_v+\tfrac12D^2P_a[v,v])\le C t^{-2}W_a\|e\|^2 .
\]
Indeed at \(x\) a sequence of competitors approaching either infimum satisfies \(W_b(x)\le C W_a(x)\), by choosing \(D\) more than twice the constant in (3). Evaluate the same competitors at \(x\pm e\) and use the weight bounds. No minimizer, compactness of bounded sets, or nearest site is required.

Put \(\theta=\lambda\|h\|^2/t^2,\ v=h/\|h\|\), with \(\lambda\ge 4(C_*+1)\) and \(0<\theta<1/2\). Starting at \(F_0=U\), define \(F_{n+1}(x)\) as the infimum of \(U(x)\) and all
\[
 \theta U(x)+(1-\theta)(A_hF_n(x)+\|h\|^2S_v(x)).
\]
For quadratic polynomials this subtracts any \(P_a\) exactly because \(\Delta_hP_a=\frac12\|h\|^2D^2P_a[v,v]\). For each \(a\), the properties \(|F_n-P_a|\le Mt^2W_a\) and \(\Delta_e(F_n-P_a)\le MW_a\|e\|^2\) for all \(\|e\|\le t\) are invariant for large absolute \(M\). Indeed the common normalized upper bound for each continuation option is
\[
 \theta C+(1-\theta)\{M(1+C_*\|h\|^2/t^2)+C\|h\|^2/t^2\}\le M
\]
by the choice of \(\lambda,M\). For an upper second difference take the same near-optimal option at the two translates, sending the central error to zero. The added stop option gives \(F_1\le F_0\), so monotonicity makes \(F_n\) decrease to a finite \(F_t\). All upper estimates persist. For each fixed \(x,h\) one may pass to the limit in the inequality against that continuation option using only convergence at three points. Rearrangement gives
\[
 \Delta_h(F_t-P_a)
 \ \ge\ \frac{\theta}{1-\theta}(F_t-U)
       -\|h\|^2(S_v+\tfrac12D^2P_a[v,v])
 \ \ge\ - C \|h\|^2 W_a .
\]
Thus for every fixed \(A<\infty\), on \(B(a,At)\),
\[
 |F_t-P_a|\le C_A t^2u_a,\qquad
 \|D(F_t-P_a)\|\le C_A tu_a,\qquad
 \operatorname{Lip}(D(F_t-P_a))\le C_Au_a. \tag{4}
\]
For the implication to derivatives restrict to each affine plane, use local midpoint convexity and concavity after quadratic adjustment, and mollify on smaller disks to get a common Hessian bound there. The plane derivatives agree on common lines and are linear on all pairs of directions. Their uniform bound follows by a line step of length comparable to \(t\) in a slightly larger ball; the common quadratic Taylor error implies Fréchet differentiability, and the gradient Lipschitz estimate follows by testing the difference along any unit direction in the plane spanned by that direction and the displacement. This argument works in a Hilbert space without a spectral or measure-theoretic differentiation theorem.

## Smoothing with noncompact anchor Hessians and recombining scales

For a bounded open ball \(\Omega\) where a local extension is wanted, work on \(\Omega_t=\{x\in\Omega:\operatorname{dist}(x,E)<4t\}\). Take a countable cover of \(\Omega_t\) by small balls \(B_i\) of radii \(r_i\le t/4\), so \(4B_i\subset\Omega_t\), with an anchor \(a_i\in E\) within \(4t\) of the center. Such a countable cover exists by separability. There is a nonnegative smooth locally finite partition \(\psi_i\) on \(\Omega_t\), supported in \(2B_i\), each with globally bounded first and second derivatives individually. Explicitly take scalar smooth squared-distance bumps \(\chi_i\) equal to one on \(B_i\), zero outside a slightly smaller ball than \(2B_i\), and \(\psi_i=\chi_i\prod_{j<i}(1-\chi_j)\). Local finiteness follows from the first covering bump identically one on a neighborhood. No uniform bound on the degree of overlap is claimed.

Apply (1) on \(2B_i\) to \(F_t-P_{a_i}\), whose gradient has Lipschitz constant \(L_i=C u_{a_i}\) on \(4B_i\) by (4). Add \(P_{a_i}\) back to the smooth output to get \(T_i\). For any \(\delta_i<r_i/2\) we have
\[
 |T_i-F_t|\le C u_{a_i}\delta_i^2,\quad
 \|DT_i-DF_t\|\le C u_{a_i}\delta_i,\quad
 \|D^2T_i-D^2P_{a_i}\|\le C u_{a_i}.
\]
Choose \(\delta_i\le t\) so that
\[
 \delta_i\|D\psi_i\|_\infty+\delta_i^2\|D^2\psi_i\|_\infty\le 2^{-i}.
\]
Put \(V_t=\sum_i\psi_i T_i\). For \(x\in\Omega_t,\ \|x-a\|\le 8t\) and \(x\in\operatorname{supp}\psi_i\) one has \(\|a_i-a\|\le13t\), hence \(u_{a_i}\le 27u_a\) and \(\|D^2P_{a_i}-D^2P_a\|\le C u_a\). Then
\[
 \|D^j(V_t-P_a)(x)\|\le C t^{2-j}u_a,\quad j=0,1,2. \tag{5}
\]
For \(j=0,1\) subtract \(F_t,DF_t\) from the sums using \(\sum_i\psi_i=1\) and \(\sum_iD\psi_i=0\). For \(j=2\) use
\[
 \sum_i \psi_i (D^2 T_i-D^2 P_a)
 +2\sum_i D\psi_i\mathbin{\odot}(DT_i-DF_t)
 +\sum_i D^2\psi_i(T_i-F_t).
\]
Here \(\odot\) denotes the symmetric bilinear product. The main terms are averaged with nonnegative weights and the other errors are summable independently of how many sets overlap. No second derivative of \(F_t\) is asserted. This is the point at which preserving the full, possibly noncompact, reference Hessian is indispensable.

Smooth cutoffs at all dyadic scales can be constructed on \(\Omega\) by the same local smoothing lemma. For any \(A\subset H\) and width \(r>0\) first make a \(C^{1,1}\) cutoff \(G\) between zero and one, equal to one on \(A\), zero at distance \(\ge r\), with \(\|DG\|\le C/r,\operatorname{Lip}(DG)\le C/r^2\). At \(r=1\) put \(D=\{x:\operatorname{dist}(x,A)\le1/4\}\), \(q=\min(1,16\operatorname{dist}(\cdot,D)^2)\), \(1-G(x)=\sup_y(q(y)-32\|x-y\|^2)\). The convexity and concavity calculations in the finite-dimensional proof are identical in \(H\), using suprema and not needing maximizers. The plane argument from (4) gives the derivative bound. The empty set case uses zero. Smooth this \(G\) on \(\Omega\) via (1), taking \(\delta\) less than a sufficiently small absolute multiple of \(r\) and of the ball radius, then compose with a fixed smooth scalar clipping map from \(\mathbb R\) into \([0,1]\) equal to zero up to \(1/4\) and one from \(3/4\) onward. This preserves all required plateaus and the two derivative bounds.

Let \(\rho=\operatorname{dist}(\cdot,E)\). Take \(H_t\) on \(\Omega\) for \(A=\{\rho\ge t\}\) and width \(t/4\), and \(w_t=H_t-H_{2t}\). The \(w_t\) are nonnegative, smooth, with \(\|D^j w_t\|\le C t^{-j}\) for \(0\le j\le2\), supported in \(3t/4\le\rho\le 2t\). Note that the support stays strictly inside the domain \(\Omega_t\) of \(V_t\), so \(w_tV_t\) is smoothly extended by zero across its relative boundary. Their sum is one off \(E\), with at most three terms active at any point including derivative supports.

Put \(f=\sum_{t\ {\rm dyadic}}w_t V_t\) off \(E\) in \(\Omega\), and prescribe the jet values on \(E\). For each \(x\notin E\) choose \(a=a(x)\) with \(\|x-a\|\le2\rho(x)\). This is an approximate nearest point, always available. At active scales \(\|x-a\|\le4t\), so differentiating after subtracting \(P_a\) gives
\[
 \|D^j(f-P_a)(x)\|
 \le C\rho(x)^{2-j}\sup_{3t/4\le\rho(x)\le2t}u_a(t),
                  \qquad j=0,1,2.
\]
As \(x\to a_0\in E\) the supremum tends to zero by the joint limit property of \(u_a\). Furthermore \(\|a-a_0\|\le3\|x-a_0\|\), so comparison by Taylor expansion gives
\[
 \|D^j(P_a-P_{a_0})(x)\|
 \le C R_{a,a_0}\|x-a_0\|^{2-j}=o(\|x-a_0\|^{2-j})
\]
using zero if \(a=a_0\). For \(x\in E\) the corresponding assertion for the jet at \(x\) is the Whitney condition itself. Together these estimates prove continuity in operator norm of the extended fields through order two and Fréchet differentiability of orders zero and one at \(a_0\), with the required derivatives. All limits are local at a fixed \(a_0\). We obtain \(C^2\) on \(\Omega\), smooth on \(\Omega\setminus E\).

Finally cover the full space by the open balls for which the normalized remainders on a larger concentric closed ball were bounded, together with balls disjoint from the original closed set (where a zero smooth local extension suffices). Refine by a countable cover with doubled balls inside the original open sets, and use the preceding elementary bump partition. No quantitative partition estimates are needed at this last stage. The jets agree, since near each point of the original set each contributing extension has that same Taylor polynomial there and the partition sums to one. The resulting global function is \(C^2(H)\) and smooth off the original set.

## Failure modes tested

* A closed set in \(H\) need not have nearest points. Approximate sites on every ball and at every final evaluation suffice.
* Pointwise Whitney remainders do not imply a uniform modulus even on bounded closed sets. Only the two-site quantity near the single site under consideration is sent to zero. The initial restriction giving all-pair boundedness is done separately on each patch, before all suprema.
* Compactness of arbitrary closed balls and infinite-dimensional Gaussian smoothing are unnecessary. The only compact sets in (1) are projected finite-dimensional closed balls. The integer \(N_n\) depends on the scale, the ball and the desired tolerance, with no need to bound its size.
* Naive approximation \(F(P_nx)\) with no later \(N_n\) fails already for affine functions, and its finite-rank Hessian would miss identity-like prescribed Hessians. The later truncation controls the tail gradients, and reattaching a full quadratic before partitioning retains the noncompact part.
* Uniformly bounded overlap of the spatial ball covers is unnecessary, and countable partitions do not cost uncontrolled derivatives. In (2) we bound the variation for each fixed direction, sufficient for a scalar Hessian. In (5) errors are chosen after the partition; estimates of weighted second derivatives use only nonnegative weights of sum one.
* The argument obtains continuity of the Hessian, with no asserted uniformity on a ball or on the whole space. It is compatible with the counterexamples of Wells and Johanis for uniform moduli or higher order versions.

## Literature and scope of the smoothing lemma

I examined the following primary sources and the accompanying arXiv metadata results in the shared workspace. I did not establish global priority.
* M. Johanis, [arXiv:2507.09384v1](https://arxiv.org/abs/2507.09384), Definition 1, Problem 18, Corollary 14, Theorem 23. The first-order correction and the scalar restriction are substantive; the stronger uniform-Hessian-continuity and vector-valued versions cannot be inferred.
* N. Moulis, [Approximation de fonctions différentiables sur certains espaces de Banach](https://doi.org/10.5802/aif.400), Ann. Inst. Fourier 21 (1971), I.A Theorem 1 p. 295 and I.B Theorem 2 p. 306. Her use of finite-dimensional subspaces and gluing is direct background. Fine \(C^1\) approximation alone does not provide the uniform Hessian bound in (1), and her higher-order approximation takes a smoother input.
* Z. Wang, [arXiv:2611.12181v1](https://arxiv.org/abs/2611.12181), Introduction and main results. This is a study of fine real-analytic \(C^0,C^1\) approximation, with consequences for extensions analytic off closed sets. Its Whitney extension application concerns first-order data, not the order-two local jets of Johanis.
* V. Rayskin, [arXiv:1910.14248v2](https://arxiv.org/abs/1910.14248), concerns extension of maps with bounded derivatives from particular families of open sets under geometric assumptions. It is not an all-closed-set criterion in terms of two-point remainders.
* E. Pasqualetto, [arXiv:2409.01772v1](https://arxiv.org/abs/2409.01772), Theorem 3.2, takes cylindrical approximants on a prescribed sigma-compact subset with asymptotic slope control. Asymptotic first-order Lipschitz control and pointwise convergence on sigma-compact sets do not supply the local \(C^1\) errors with common Hessian control used here.

These comparisons specifically concern the materially relevant hypotheses; they do not assert that (1) viewed in isolation is novel.
