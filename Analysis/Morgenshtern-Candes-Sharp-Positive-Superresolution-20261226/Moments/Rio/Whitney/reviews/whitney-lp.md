# Review of lp.tex and a Banach-space characterization

26 December 2026. I examined lp.tex against paper.tex, iteration.tex, approximation.tex, endpoint.tex and analytic.tex. The proof passes, including the singular power in the variation argument. One wording adjustment would remove the possibility of a false stronger reading. I also obtain a broader characterization that avoids the power-variation argument altogether.

## A broader scalar characterization

**Theorem.** On a real Banach space \(X\) with a countable unconditional finite-dimensional Schauder decomposition the following three properties are equivalent.

1. Every scalar local Whitney field of order two on a closed set extends with all prescribed jets to a \(C^2\) function on \(X\).
2. Every such field admits a \(C^2\) extension of its values alone.
3. \(X\) admits a nonzero \(C^2\) scalar function of bounded support with bounded Hessian on the whole space.

If \(X\) has a separating polynomial, all three hold, one can require real analyticity off the closed set, and fine \(C^2\) real-analytic approximation holds on arbitrary open subsets. Blocks can have unbounded dimensions. I have not established priority for this general formulation.

**Necessity.** Property 1 implies 2. To prove 2 implies 3 assume \(X\ne\{0\}\), fix a unit vector \(e\), let \(a_n=2^{-n}e\), and take disjoint open balls \(B_n\) centered at \(a_n\) of radii \(2^{-n}/8\), \(n\ge1\). On
\[
 E=(X\setminus\bigcup_n B_n)\cup\{a_n:n\ge1\}
\]
prescribe constant fields \(2^{-3n}\) at \(a_n\) and zero elsewhere. Zero belongs to \(E\) and is the only accumulation point of the centers. Every other site paired with a center \(a_n\) is at distance at least \(2^{-n}/8\) from that center. Thus the local Whitney condition follows even uniformly as distances tend to zero. A \(C^2\) extension of these values has bounded first and second derivatives on some neighborhood of zero, so on an entire ball \(B_n\) for some large fixed \(n\). Restrict to that ball and compose with a smooth scalar threshold equal to one near \(2^{-3n}\) and zero near zero. Extend by zero outside the ball. Near every boundary point the threshold vanishes by continuity, giving a \(C^2\) bump of bounded Hessian. This necessity argument applies in every real Banach space.

**Preparation from a bump.** The finite-dimensional and zero-dimensional cases follow directly, so consider an infinite decomposition. Write \(D_i\) for coordinate block projections and \(\Pi_j=\sum_{i\le j}D_i,\ Q_j=I-\Pi_j\). By unconditionality replace the original norm by
\[
       \sup_{|\lambda_i|\le1}\left\|\sum_i \lambda_iD_i x\right\|.
\]
It is equivalent and makes every block multiplier of modulus at most one contractive. Normalize a bump by translation, scalar rescaling and composition with a fixed smooth threshold to \(0\le\psi\le1\), equal to one on a ball of radius \(a>0\) about zero and supported in a ball of radius \(b>a\). Its first derivative is bounded as well, by integrating the bounded Hessian from zero within the support ball. Set
\[
 \Phi(x)=\sum_{j\in\mathbb Z}4^j(1-\psi(2^{-j}x)),\qquad
 \Psi(x)=1+\sum_{j\ge0}4^j(1-\psi(2^{-j}x)).
\]
Near a nonzero point the negative tail is a geometric sum of constants, the positive tail is zero, and only a bounded number of transition terms can occur, with \(2^j\) comparable to the norm at those transitions. Hence
\[
 \Phi\asymp\|x\|^2,\quad \|D\Phi(x)\|\lesssim\|x\|,\quad
 \|D^2\Phi(x)\|\lesssim1\quad(x\ne0).
\]
The function \(\Phi\) is \(C^{1,1}\) on all of \(X\), by the derivative bound at zero and integration along segments, splitting any crossing of zero. Thus \(|\Delta_v\Phi|\lesssim\|v\|^2\). The function \(\Psi\) is \(C^2\) everywhere, comparable with \(1+\|x\|^2\), with bounded Hessian and gradient \(O(1+\|x\|)\). Constants now depend only on the normalized bump and decomposition.

Every adjoint tail \(Q_j^*\ell\) converges in norm to zero for \(\ell\in X^*\). Otherwise choose successive disjointly supported finite block vectors \(y_i\), \(\|y_i\|\le1\), with \(\ell(y_i)\ge\delta>0\), by truncating suitable unit-ball tail vectors and changing their signs. Every sum of \(N\) such vectors with arbitrary signs has norm at least \(N\delta/\|\ell\|\), by unconditionality and the all-positive sum. Yet \(\mathbb E\Phi(\sum_{i=1}^N\epsilon_i y_i)\le C N\) by the centered difference bound, averaging one independent random sign at a time. This contradicts the quadratic lower bound. No separate shrinking assumption is required.

**Approximation on a ball without variation sums.** Let \(F\in C^{1,1}(B(0,2R))\) with \(\operatorname{Lip}DF\le L\), \(L>0\). The affine case is immediate. For \(0<r<R/2\) I claim there is \(G\in C^2(B(0,R))\) with
\[
  |F-G|\le C Lr^2,\qquad \|DF-DG\|\le C Lr,\qquad
          \|D^2G\|\le C L .
\]
Choose a strictly increasing sequence \(N_j\ge j\) so that
\[
          \|Q_{N_j}^*DF(\Pi_j x)\|\le Lr
                                   \qquad(\|x\|\le R).
\]
This uses the finite-rank head, norm compactness of its closed ball and the strong dual convergence just proved. Leave blocks \(i\le N_1\) unchanged. For \(N_j<i\le N_{j+1}\), multiply the \(i\)-th block by \(1-\psi(Q_jx/r)\). Write \(T(x)\) for the resulting vector. It satisfies \(\|T(x)\|\le\|x\|\). Near each point the range of \(T\) lies in a fixed finite head, since all sufficiently late \(\psi(Q_jy/r)\) are identically one on that neighborhood. Thus \(T\) is \(C^2\) with locally finite-dimensional range.

Fix \(x\), and choose the first \(j_0\ge1\) such that \(x\) lies in the closed support of \(y\mapsto\psi(Q_{j_0}y/r)\). Then
\[
 \|Q_{j_0}x\|\le br,\qquad
 \|Q_{N_{j_0}}^*DF(x)\|\le(1+b)Lr .
\]
The value \(T(x)-x\) and all outputs of \(DT(x)-I,D^2T(x)\) lie in the tail beyond \(N_{j_0}\). The multiplier inequality gives
\[
 \|T(x)-x\|\le br,\qquad \|DT(x)\|\le C,\qquad
                       \|D^2T(x)\|\le C/r .
\]
Indeed, for a unit direction each first derivative of any scalar cutoff is bounded by \(C/r\), and each second derivative on two unit vectors by \(C/r^2\). Terms multiplying blocks of \(x\) by such derivatives only use a tail of norm at most \(br\). The remaining terms multiply blocks of a unit direction by scalar coefficients bounded by one or \(C/r\). This avoids all counting of overlapping cutoffs.

Let \(Z_i\) be independent centered random vectors in the finite-dimensional blocks, each with a smooth compactly supported density on its open unit ball. With \(\lambda_i>0,\sum_i\lambda_i\le r\), put \(Y=\sum_i\lambda_i Z_i\). The series converges absolutely and \(\|Y\|\le r\). Then \(F_0(x)=\mathbb E F(x+Y)\), defined on \(B(0,2R-r)\), has
\[
 |F_0-F|\le Lr^2/2,\qquad \|DF_0-DF\|\le Lr,\qquad
 \operatorname{Lip}DF_0\le L .
\]
These follow by integration and the uniform Taylor remainder, using centering. The restriction of \(F_0\) to every finite initial head inside this ball is smooth. To see this, extend the bounded restriction \(F|_{B(0,2R)}\) by zero to a bounded measurable function, average first over the tail and convolve on the finite head with the product smooth density of the other variables. On the indicated ball this agrees with \(F_0\), and the Hessian norm of the restriction is bounded by \(L\) from the derivative estimate.

Take \(G=F_0\circ T\). The chain rule is valid locally within a finite-dimensional head. The value estimate follows from the error of \(F_0\), Taylor for \(F\), and the tail bound on \(DF(x)\) applied to \(T(x)-x\). For the derivative and Hessian, \(\|DF_0(Tx)-DF(x)\|\le(1+b)Lr\). In \(DF_0(Tx)(DT-I)\) and \(DF_0(Tx)D^2T\) only the tail of \(DF_0(Tx)\) beyond \(N_{j_0}\) contributes. That tail has size at most \(2(1+b)Lr\). The remaining Hessian term has norm at most \(L\|DT\|^2\). This proves all three claims.

**Cutoffs and completion.** The arbitrary-set cutoff in lp.tex first needs a \(C^{1,1}\) function on the whole space. For nonempty \(A\) and nonempty \(B=\{x:\operatorname{dist}(x,A)\ge1\}\), use the obstacles
\[
 L_0=\max(0,\sup_{a\in A}(1-C\Phi(x-a))),\qquad
 U_0=\min(1,\inf_{b\in B}C\Phi(x-b)).
\]
For \(C\) large the quadratic lower bound gives \(L_0\le U_0\), since \(\|x-a\|^2+\|x-b\|^2\ge1/2\). Their one-sided centered difference estimates follow by translation. The iteration in lp.tex and its slice argument give the required \(C^{1,1}\) separator with bounded first derivative. Apply the smoothing construction on any finite-radius ball, then threshold and rescale. This gives \(C^2\) cutoffs of width \(t\) on arbitrary specified balls, with derivative bounds \(Ct^{-j}\) through order two. Empty cases use constants. For a cutoff equal to one on \(B(c,R_1)\) and zero outside \(B(c,R_2)\), \(R_1<R_2\), take \(A\) the smaller ball, width \(R_2-R_1\), and smooth on a larger ball, extending by zero. In particular all fixed-radius ratios in endpoint.tex are available, even if the seed bump has a poor ratio.

In iteration.tex and endpoint.tex use
\[
          w_a(z)=C_*u_t(a)\Psi(z-a/t)^{3/2}.
\]
These are \(C^2\) weights satisfying the two differential inequalities of the weighted lemma and comparable to \(C_* u_t(a)(1+\|z-a/t\|)^3\). The slice argument works in the new norm, as checked below. Apply the ball smoothing estimate to each local residual. Use the constructed cutoffs for balls of radii \(6t,7t\), for the distance layers and for the final countable cover. All sums in endpoint.tex remain locally finite, with the same choices of summable local errors. This gives property 1.

**Analytic consequence.** A separating polynomial \(P=\sum_{i=1}^n P_i\) in positive homogeneous parts yields the homogeneous coercive polynomial \(U=\sum_i P_i^{2N/i}\), \(N=\operatorname{lcm}(1,\dots,n)\), with \(c\|x\|^{2N}\le U(x)\le C\|x\|^{2N}\). Take the normalized bump to be a smooth scalar cutoff in \(U\). Then \(T\), hence \(G\), is locally smooth in finitely many polynomial coordinates. In the fine approximation use a countable ball cover with an outer-to-inner radius ratio sufficiently large for the \(U\)-cutoffs, with the local Hessian oscillation bound on twice each outer ball. The proof of analytic.tex then applies with \(U\) as first coordinate and its translates in the partition, as detailed in whitney-analytic.md. It gives fine real-analytic \(C^2\) approximation and analyticity off the prescribed set.

## Audit of lp.tex

* Lines 1–18. Equivalent norms preserve Fréchet differentiability, continuity of derivatives, the local little-oh condition and the existence of any fine approximation. At order \(j\) adjust tolerances by the corresponding \(j\)-th power of a norm-equivalence constant. The words “scalar \(C^2\) extension conclusion” at lines 11–13 should mean existence of a \(C^2\) extension realizing all jets. The Hilbert theorem ends with a separate sentence asserting smoothness off \(E\). To prevent accidental inclusion, I recommend writing out just the \(C^2\) conclusion in the first sentence. For non-even \(q\) smoothness off \(E\) would be false in general, by the argument below.
* Lines 20–44. The Haar identification sends \(x\) to the sequence of Haar terms including the constant term. For finite partial sums, random signs have uniformly bounded action with uniformly bounded inverse by unconditionality, and averaging their \(q\)-powers gives both norm inequalities by Khintchine and Fubini. Passing to completions gives a closed image with finite-rank contractive coordinate truncations there. The tail is also contractive in this norm. Extending a functional to the ambient \(L_q(\ell_2)\) with Hahn–Banach and representing by a function in \(L_{q'}(\ell_2)\) proves strong convergence of the adjoint truncations. This uses \(1<q<\infty\) and Hilbert-valued duality. Uniform convergence on compact sets follows by finite nets and the projection bounds.
* Lines 46–61. For \(q>2\) the pointwise Hessian of the \(q\)-th power has norm at most \(q(q-1)|z|^{q-2}\) in the Hilbert fiber and is continuous even at the origin. Although the ambient space of bounded bilinear forms need not be separable, this map has separable range by continuity on the separable fiber. Given a norm-converging sequence of inputs, every subsequence has a subsubsequence with summable distances to the limit in the \(L_q\) norm. The sum of the lengths of the differences plus the length of the limit belongs to \(L_q\) and dominates the subsubsequence. The Hessians therefore converge in \(L_{q/(q-2)}\) of operator norm on the subsubsequence, proving full convergence by contradiction. Hölder against the two directions gives continuity of the integrated bilinear forms in the full operator norm. Integrating along straight segments yields the Fréchet formulas, with the parallel argument at first order. The case \(q=2\) has constant Hessian. Even powers are polynomials by integrating the product of Hilbert pairings, bounded by Hölder.
* Lines 63–79. The proposed \(w\) is comparable to a multiple of \((1+\|z-a/t\|)^3\) and has first and second derivatives bounded by fixed multiples of itself. All required comparisons of Taylor coefficients hold in arbitrary norms via the full multilinear norm. In the proof of the weighted lemma one may use a Euclidean norm on each finite-dimensional slice for the continuity step, even though its equivalence constants need not be uniform in the slice. Convolution then preserves the centered bounds in the original norm. A diagonal bound \(K\|v\|^2\) gives the full symmetric bilinear bound \(2K\) by applying polarization to two unit vectors, with \(\|v\pm w\|\le2\). Compactness of gradients on each finite-dimensional compact set and uniformity of the final constants give the asserted Fréchet regularity.
* Lines 81–109. At fixed \(s\) the variations of \(a,b,c\) in the tail are bounded by \(A,\sqrt{AD},D\) by summing coordinate differences, using Cauchy–Schwarz for \(b\). Their suprema obey the same bounds. For \(\gamma\ge2\) all displayed powers have bounded variation controlled by the maximum. The positive powers and exponent zero occurring in the other terms pose no difficulty for \(1\le\gamma<2\), with power zero interpreted as one even at a zero tail.
* Lines 110–127. For \(1<\gamma<2\) the only singular product has absolute value \(\le D a_n^{\gamma-1}\) and extends by zero at \(a_n=0\). At a positive tail the first step costs at most
\[
  2\sqrt D\, a_n^{\gamma-3/2}|x_{n+1} e_{n+1}|.
\]
Cauchy–Schwarz gives the claimed sum. If \(\nu=2\gamma-3\in(-1,0)\), then \(\sum a_n^\nu(a_n-a_{n+1})\le \int_0^A u^\nu\,du\), using the right endpoints of the successive disjoint intervals. For \(\nu\ge0\) the bound \(A^{\nu+1}\) suffices. For \(a_{n+1}>0\) the absolute second step is at most
\[
  (2-\gamma)D a_{n+1}\int_{a_{n+1}}^{a_n}u^{\gamma-3}\,du
  \le (2-\gamma)D\int_{a_{n+1}}^{a_n}u^{\gamma-2}\,du .
\]
At \(a_{n+1}=0\) the entire product change has already occurred at the first step. The second step then has zero cost. This proves the asserted \(C_q D A^{\gamma-1}\) bound. No Hilbert-space cancellation in the outer \(s\) integral is assumed.
* Lines 129–143. Tonelli bounds the variation of the integrals by the integrated variations. At derivative order \(j=0,1,2\), Hölder gives \(\int A^{\gamma-j/2}D^{j/2}\le \delta^{q-j}\), also directly at zero exponents. Division and scalar composition use the bounded variation product rule on \(\eta',\eta''\) composed with the normalized power. The first jump is bounded by the same magnitude estimates. All earlier discarded derivatives vanish since the cutoff is flat. Only one fixed direction at a time is needed. On the support of \(\phi_n\) one has \(\|Q_N x\|\le\delta\) and \(\|Q_N^*Dg(x)\|\le2L\delta\) for \(N=N_n\), so the Taylor linear term is bounded by \(2L\delta^2\), and the derivative of \(g(\Pi_N x)\) is \(\Pi_N^*Dg(\Pi_N x)\). Convolution on the finite-dimensional head can be supported in any sufficiently small norm ball and preserves the Lipschitz bound without a dimension factor. Polarize only after summing the directional errors.
* Lines 145–175. The squared norm is \(C^2\) off zero with uniformly bounded Hessian by the power estimates. On lines through zero it is an exact quadratic. Thus the centered difference estimate is global. Since the distances \(u,v\) to \(A,B\) satisfy \(u+v\ge1\), one has \(2u^2+2v^2\ge1\) and the clamped obstacles are ordered. The lower difference bound for \(L\) and upper one for \(U\) follow from translates of the squared norm by supremum and infimum respectively. Every iterate preserves the latter bound and stays above \(L\). Taking a decreasing limit using each fixed \(v\) yields the other bound. Boundedness of the value and the Lipschitz derivative estimate imply a uniform gradient bound by Taylor on unit lines. Smoothing on the target ball, then composing with a fixed smooth threshold, preserves both estimates and the required exact plateaus.
* Lines 177–190. For even \(q\), \(q\)-th powers are polynomial coordinates for the real and translated radii, with holomorphic extensions formed by complexification of the underlying multilinear forms. At real points the first unscaled coordinate controls all polynomial growth as needed in the real Gaussian estimates. The rest of the fine analytic proof uses separability and polynomial dependence. For all \(q\ge2\), the gluing uses \(C^2\) cutoffs and locally finite products, which give \(C^2\) off \(E\). The order-two extension follows.

## Sharp warning on off-set smoothness

If \(q\ge2\) is not even, no \(C^{\lceil q\rceil}\) bump exists on \(\ell_q\). Here is a proof. For a bounded \(j\)-linear form \(B\) with integer \(1\le j<q\), \(B[e_i^j]\to0\). Indeed complexify, multiply \(N\) basis vectors by unit complex scalars whose \(j\)-th powers align the diagonal entries, and independently multiply by uniform \(j\)-th roots of unity. Taking the expectation of \(B\) on the diagonal of the resulting sum gives the sum of the absolute values of those \(N\) entries, bounded by \(C_B N^{j/q}\). For \(j=1\) this calculation uses the deterministic root one. The sublinear bound rules out infinitely many entries above any positive threshold.

Suppose \(F(0)=1\), \(F=0\) outside the open unit ball, \(F\in C^k\) with \(k=\lceil q\rceil\). Fix \(0<\eta<1/2\). At any \(x\) and any sufficiently small \(h>0\) there are arbitrarily late signed basis vectors \(v\) with \(F(x+hv)\ge F(x)-\eta h^q\). For noninteger \(q\), Taylor through \(k-1\) has \(O(h^k)\) remainder, and all coefficients can be made arbitrarily small for the fixed \(h\) by the preceding argument. For integer odd \(q\), use order \(k\), choose the sign so the top coefficient is nonnegative, and use the \(o(h^k)\) remainder. The upper threshold on \(h\) can be chosen positive uniformly near any fixed \(x_*\) for this fixed \(\eta\), by local boundedness or small oscillation of \(D^kF\) at \(x_*\). The coordinate choice can depend on \(x,h\).

Starting at zero and using fresh strictly increasing coordinates, at each step take an admissible \(h\le1\) at least half the supremum of such steps. If the path stays inside the unit ball then \(\sum h_i^q\le1\), so it converges in norm. The uniform threshold near the limit contradicts \(h_i\to0\). On the first exit \(\sum h_i^q\le2\), giving \(F\ge1-2\eta>0\), a contradiction. A bump anywhere can be translated, normalized and rescaled to this setting. The same obstruction holds in \(L_q[0,1]\) by restriction to a disjoint-support isometric copy of \(\ell_q\) through a nonzero point of the bump.

Now set \(E=\{0\}\cup\{x:\|x\|\ge1\}\) and use the constant polynomial one at zero and zero elsewhere. A \(C^2\) extension that was \(C^k\) off \(E\) would give a \(C^k\) bump by composition with a smooth scalar cutoff equal to one near one and zero near zero. This proves the warning. Conversely, off \(E\) the displayed construction in lp.tex actually gives \(C^{\lceil q\rceil-1,\ q-\lceil q\rceil+1}_{\rm loc}\) for non-even \(q\). In a Hilbert fiber the top derivative of that order of the power is Hölder with the stated exponent by homogeneity, bounded derivatives on the unit sphere, and the split according as the displacement is at least half the larger norm or smaller. Hölder integration transfers this to \(L_q(\ell_2)\). All later expressions off \(E\) use smooth scalar operations, finite-dimensional convolution, polynomials, and locally finite products or sums.
