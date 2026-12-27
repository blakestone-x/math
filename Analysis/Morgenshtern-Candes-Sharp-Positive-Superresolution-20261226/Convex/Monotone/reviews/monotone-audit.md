# Independent audit of the uniform Legendre and graph approximation manuscript

26 December 2026. Review of the following source snapshots.

| Source | SHA-256 |
|---|---|
| paper.tex | 5ea91fe2a54c8d49de0253e3f2e82996d1c814810e0ad273d1cd0e636bf27f6a |
| steep.tex | c5d20dc9d6278ade5a9399ac266bb1e81c863fd585a19073a3c7ed9711bc1e9e |
| graph.tex | 660b27ef788bc99d57cbf29ca22c177e9c34d46b94fc8bbe91cbe5e707962789 |
| bounds.tex | d4f86d69cf2d803a9701e2f40a2fa43724fa2b1930e8c9180a64cb36f532be59 |

## Verdict

No substantive gap in the four mathematical sources inspected. This is a proof audit conditional on the two draft inputs explicitly identified by the manuscript. The leading two-radius constants can be made sharp for **all** competitors with the specified domain interiors. The secondary Hausdorff term can be improved from \(\sqrt{2\epsilon}\) to the sharp \(2\sqrt{\epsilon/\pi}\). Proofs follow the detailed audit.

## Legendre and steepness checks

* paper.tex lines 87–127 specify strict Hessian bounds in operator order with constants allowed to depend on the point. This is sufficient for local invertibility and dual gradient regularity. The label Legendre also fits the Banach-space interpretation with locally bounded subdifferential on its domain and locally bounded inverse on its domain, by continuity of both inverse gradients on open sets. Lines 129–142 give a sound necessity test. After subtracting a tangent, the local quadratic lower bound at one point gives a uniform strictly positive secant slope on a small sphere. Monotonicity along rays gives affine-plus-norm growth up to an additive constant. Where only the open domain is used for the minorant, radial lower bounds persist at the finite boundary points of the original function by lower semicontinuity and convexity together. This suffices for nonempty dual interior. Lines 144–162 clearly distinguish the separate analytic and convex-smoothing inputs from formal verification of an obstruction.
* steep.tex lines 3–15. Baire on an interior closed ball supplies an upper bound on a smaller ball. Interpolating with an interior point beyond the point of interest transports the bound locally. Fenchel's inequality on the bounded dual ball gives the asserted affine-plus-norm lower bound.
* Lines 17–48. The distance to the complement of an open convex set is concave by interpolation of inscribed balls. Each \(b_j\) is convex, bounded between zero and one. The smooth maximum is monotone in each argument and at least the maximum by Jensen. If \(b_j=0\), then the second input to M lies below the first by at least \(1/4-\sigma>1/20\). This persists for all sufficiently large j on one neighborhood of each point, justifying the locally finite formula after subtracting A. The upper bound \(h+4/5\) is \(h+1-1/4+1/20\). The infinite convex combination preserves the stated positive Hessian bound.
* Lines 50–82. The estimates on d extend along the half-open segment by continuity at its endpoint. Since \(r\ge d_0\), \(s_j>t_j\) as claimed. The rise before including h is \(7/8-1/20-1/4=23/40>1/2\). The possibly negative contribution of h is bounded below by a fixed finite scalar times the segment length, by the one-dimensional supporting inequality at 0 and monotonicity of secant slopes. The weighted derivative lower bound grows like \(\sigma d_0 2^{j-1}\), and the common lower bound on all other terms follows from the eventual equality to A near u and monotonicity. Thus the derivative truly diverges along the segment.
* Lines 84–104. The infimum of the quadratic form on the unit sphere is continuous in the base point by the operator norm estimate. The prescribed approximation therefore preserves positive lower Hessian bounds and all directional divergences. The two-sided initial error σ, subsequent error σ, and subtraction \(2\sigma\) give \(h-4\sigma\le g\le h\). Taking epigraph closures retains these inclusions, including at infinite boundary values. At a finite boundary point the convex chord estimate gives the upper radial limsup, and lower semicontinuity supplies the reverse inequality. The interior inequalities and the affine lower bound preclude any vertical fiber extending to \(-\infty\). Conjugation reverses the inequalities exactly.
* Lines 106–136. A boundary subgradient would upper-bound the slopes of chords ending at the boundary and thus the ongoing directional derivative. The gradient image is open by the inverse function theorem, using the invertibility of each Hessian. The coercivity argument after shifting by a dual interior point uses only a bounded dual neighborhood, and weak compactness provides a minimizer. The inverse gradient is differentiable by the inverse function theorem and the conjugate optimizer formula. Its derivative is bounded below locally since the primal Hessian is bounded at each point. Conjugacy proves the asserted subdifferential domains. For gradient blowup on arbitrary norm-convergent sequences one uses weak sequential compactness of a bounded subsequence in Hilbert space and the strong-weak closed graph of the subdifferential. This needs no separability.

## Graph and proximal bounds

* graph.tex lines 3–41 use the standard resolvent identity. Firm nonexpansiveness of P and of \(I-P\) follows from the same inequality. Lines 43–68 justify closedness and attainment by weak compactness of the radius balls and weak lower semicontinuity, valid also with one radius zero. Splitting a supremum proves the infimal convolution conjugate formula. Applying it on the other side and using biconjugacy verifies the formula for \(k^*\) and both exact effective domains.
* Lines 70–91. With \(v_0=P_{\lambda h}(x)\), the stationarity vectors at \(z\) and \(v_0\) differ by \(-(d+\lambda b)/\lambda\), while \(z-v_0=d-w\). This confirms the sign in the monotonicity inequality. Completing the square places d in the ball of center \((w-\lambda b)/2\) and radius \(\|w+\lambda b\|/2\). The parallelogram identity gives the stated Euclidean two-radius bound. Adding the two strong convexity inequalities gives exactly \(\|v-u\|^2\le\lambda((k-g)(v)-(k-g)(u))\). Both differences are finite since the domains coincide. The one-sided error gives the better factor 1.
* Lines 93–107. The derivative of the primal resolvent is the inverse positive operator indicated and is strictly between 0 and I in the strong operator-order meaning used here. The dual residual has the right scaling by direct substitution in the inclusion. The two inverses and their gradient potentials follow as stated.
* Lines 109–138. The two directions of the graph enlargement argument are both valid. For a given point of \(\partial k\), choose \(x=u+y\) and use the preceding decomposition. Conversely a maximizing w for p exists in the radius ball, including for \(p=0\). The supporting inequality for all decompositions shows equality of the infimum at \(z+w\) and gives the required p as subgradient. The norm term admits a subgradient everywhere. The Minty parameter at λ=1 gives the displayed safe bound for the second step. A stronger bound is given below. Surjectivity, monotonicity and cyclic monotonicity give maximal cyclic monotonicity.
* Lines 140–166. For nonempty closed convex C, \(\dom\iota_C^*\) contains zero and any s>0 gives nonempty enlarged dual interior. The projection ray argument gives \(\intr(C+rB)=\{d_C<r\}\) and the sharp lower bound from the supremum of image distances. No boundary regularity follows.
* Lines 168–188. The horizontal strip example checks out, including \(p=(0,t)\) as normal at height r and the claimed proximal difference. The assertion about the zero-radius case is appropriately restricted to k when the interiors might fail. Both leading square-root formulas are correct.
* Lines 190–211. I checked Wang [arXiv:2611.12181v1](https://arxiv.org/abs/2611.12181), Theorem 8.1, p. 84. It explicitly allows any \(\ell_{2m}(\Gamma)\) in its usual norm, arbitrary real Banach targets, and strict derivative norm below the given positive Lipschitz upper bound at each point. Here use 1 as the Lipschitz bound. Compactness of each individual segment and norm continuity of the derivative yield strict contraction along that segment, sufficient for both injections, despite the lack of a single global strict contraction factor. Minty's rotation gives the stated Hausdorff error \(\eta/\sqrt2\).

## Endpoint criteria, including nonconvex f

* bounds.tex lines 1–40. Subtracting a finite uniform error from the lower and upper shifts gives two convex minorants to which the one-point criterion applies independently. The points of strict gaps may differ. The case \(m<0<M\) does not require f itself convex.
* Lines 41–65. Conjugating the quadratic upper support to F gives the displayed lower bound on \(F^*\) for each x. Taking the supremum of the uncorrected affine supports recovers \(F^*\), so inserting the nonnegative term gives equality including infinite values. The difference \(h=F^*-q/L\) is closed convex as a supremum of affine functions, proper since F has finite supporting slopes. Completion of the square and the linear scaling by L give \(J^*(v)=h^*(v/L)+q(v)/L\). The optimizer identity recovers \(\nabla F=P_{Lh}\circ (LI)\).
* Lines 66–85. \(\intr\dom h=\intr\dom F^*\) and \(L\intr\dom h^*=\intr\dom J^*\). The conjugate in G is between F and \(F+\epsilon\), so the shift has the correct sign. The gradient differences have no extra L factor because it already appears as the proximal parameter. The derivative of the optimizer supplies exactly the factor L shown in the Hessian identity. Both endpoint gaps are then positive at each point. All estimates are unchanged by the possibly negative quadratic shift.
* Lines 87–121. For gradient-only approximation enlarge the two domains by arbitrarily small positive radii and use the formula without the error shift. For a relaxed endpoint the changed F or J receives a positive quadratic added to a function with an affine minorant. Its conjugate is finite everywhere. Relaxing one endpoint does not change the opposite condition. If f is convex and Lipschitz, the domain of \(h=f^*-q/L\) is bounded and an affine lower bound makes \(h^*\) finite, exactly as claimed. Lines 123–140. \(A-\tfrac12\le A_1\le A\) follows by minimizing \(t^2/2-t\). The gradient formula and the dual endpoint counterexample are correct. In this example \(\dom J^*\) lies in the nonnegative cone of ℓ₂, since \(A_1\) vanishes on negative rays, so its interior is empty. The reflected version gives the reverse obstruction.

## Stronger sharp constants

**Independent of the chosen approximation.** In the horizontal-axis example let g be any proper closed convex function with primal and dual interiors the horizontal and vertical open strips of half-widths r and s, both positive. For fixed \(|a|<r\) put \(z=(t,a)\), choose \(y\in\partial g(z)\), and take \(t\to\infty\). For every \(0<b<s\),
\[
 y_1\ge\frac{g(t,a)-g(0,a)}{t}
       \ge b-\frac{g^*(b,0)+g(0,a)}{t}.
\]
Also \(y_1\le s\) since the domain of a convex function with nonempty interior lies in the closure of that interior. Thus \(y_1\to s\). At \(x=z+\lambda y\), the proximal error is \(\sqrt{a^2+\lambda^2 y_1^2}\), and the distance of \((z,y)\) from the original graph is \(\sqrt{a^2+y_1^2}\). Let \(a\uparrow r\). This proves both lower bounds for every competitor with the prescribed interiors, with no need to identify a particular k.

**Sharp Hausdorff cost of a one-sided value error.** If two proper closed convex functions differ by values in a fixed interval of length ε on their common domain, then
\[
 d_{\rm H}(\gra\partial k,\gra\partial g)\le 2\sqrt{\epsilon/\pi}.
\]
Indeed fix a graph point of one, translate it to \((0,0)\) by subtracting its supporting affine function and translating both domains, and call the other resulting function u. Then \(u(0)-\inf u\le\epsilon\). If D is the distance from \((0,0)\) to \(\gra\partial u\), let \(z_t=P_{tu}(0)\) and \(m(t)=u(z_t)+\|z_t\|^2/(2t)\). For \(t>0\),
\[
  D^2\le(1+t^2)\|z_t/t\|^2,\qquad
  -m'(t)=\|z_t/t\|^2/2.
\]
The first bound uses \(-z_t/t\in\partial u(z_t)\). The derivative follows by testing minimizers at nearby parameters in each other's objectives, using continuity of \(z_t\) for \(t>0\).
That continuity follows from the resolvent inequality \(\|z_s-z_t\|\le|s-t|\,\|z_t/t\|\). Since \(\inf u\le m(t)\le u(0)\), integration gives \(\epsilon\ge D^2\pi/4\). Repeat in the opposite direction. This improves the corollary to \(\sqrt{r^2+s^2}+2\sqrt{\epsilon/\pi}\).

Equality for the one-sided value comparison holds on the real line. Use \(u(0)=0\) and derivative \(-D\) left of 0, \(-\sqrt{D^2-x^2}\) on \([0,D]\), then zero. This derivative is monotone and continuous. Set \(k=\max(u,0)\). Then \(0\le k-u\le\pi D^2/4\), \((0,0)\in\gra\partial k\), and its distance from the other graph is exactly D. Both conjugate domains have nonempty interior. Approximating u from below by the Legendre theorem shows sharpness in the limiting sense even with the output restricted to that class.

**Proximal cost.** In one dimension set \(k=c|x|\), \(u=c|x-a|-\epsilon/2\), \(a=2\lambda c\), \(ca=\epsilon/2\). Then \(0\le k-u\le\epsilon\). At \(x=a/2\) the proximal images are 0 and a, so equality with \(\sqrt{\lambda\epsilon}\) holds. Again the two domains have the required interiors and a tiny additional one-sided Legendre smoothing preserves limiting sharpness. For the endpoint theorem take \(\lambda=L\), \(f=mq+(k+q/L)^*\) and \(G=mq+(u+q/L)^*-\epsilon\), allowing the same tiny smoothing and adjusting the shift accordingly. This shows the gradient estimate is sharp as a consequence of the fixed one-sided error and Hessian inequalities. Because one can always request a stricter tolerance in an existence theorem, this does not impose a lower bound on the best attainable gradient accuracy at a fixed upper tolerance.

## General form of the sharp graph estimate

For any absolute norm \(\varphi\) on the plane measure graph distances by \(\varphi(\|x\|,\|p\|)\). The same integration gives the sharp factor
\[
        d_{{\rm H},\varphi}\le\sqrt{\epsilon/A_\varphi},
        \qquad A_\varphi=|\{(t,s)\in[0,\infty)^2:\varphi(t,s)\le1\}|.
\]
Indeed the coefficient \(\tfrac12\int_0^\infty\varphi(t,1)^{-2}\,dt=A_\varphi\) by the substitution \((t,s)\mapsto(ts,s)\). For equality write \(a=1/\varphi(1,0)\) and \(q(t)=\max\{s\ge0:\varphi(t,s)\le1\}\) on \([0,a]\). This is nonincreasing and concave, continuous up to the endpoints by compactness and concavity. Prescribe \(u(0)=0\), derivative \(-Dq(0)\) left of zero, \(-Dq(x/D)\) on \((0,aD)\), and zero after \(aD\). At \(aD\) allow the subgradient segment. Every point of that segment has distance at least D from the origin because its first coordinate is \(aD\). Every point on the curved part has distance exactly D and every other point at least D. As before \(k=\max(u,0)\) and \(0\le k-u\le D^2 A_\varphi\). This is also the sharp product-norm estimate on distance from a Fenchel gap of size \(\epsilon\) to an exact subgradient graph. It is related to the Brøndsted–Rockafellar approximation theorem and its refinements. I have not established priority for this estimate.

## Analytic input

I supplied a proposed proof of the needed fine analytic approximation on Hilbert spaces of arbitrary density in a separate source, analytic-all.tex. It depends on the Whitney draft's transfinite smoothing lemma and a cutoff for quadratic sums. If adopted after independent audit, the separability restrictions on analyticity in the Legendre results can be removed.
