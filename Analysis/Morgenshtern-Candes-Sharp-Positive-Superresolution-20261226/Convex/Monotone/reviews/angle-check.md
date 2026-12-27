# Independent slope-angle check

I tested the statement before seeing the proposed proof. The claimed sharp constants hold. This is an independent argument using a rotation of gradient graphs and the two unit-speed trajectories of the second potential. The calculation works in every real Hilbert space and needs no Hessian differentiability.

## Rotation and value oscillation

Write \(m=\tan\alpha_-\), \(L=\tan\alpha_+\) with both angles in \((-\pi/2,\pi/2)\), \(\theta=\alpha_+-\alpha_-\), \(\gamma=(\alpha_-+\alpha_+)/2\), \(c=\cos\gamma\), \(s=\sin\gamma\), \(a=\tan(\theta/2)>0\). For chords \(h=x-y\), \(v=\nabla f(x)-\nabla f(y)\) the hypotheses give
\[
                 \langle v-mh,Lh-v\rangle\ge0 .
\]
Indeed \(p=f-mq\), \(q(x)=\|x\|^2/2\), is convex with the upper gradient model of curvature \(L-m\), obtained by integration on segments. For \(p-\langle \nabla p(y),\cdot\rangle\), minimize the quadratic upper model at \(x\) and compare the value with its global minimum at \(y\). This gives a lower bound \(\|\nabla p(x)-\nabla p(y)\|^2/(2(L-m))\) on the Bregman difference. Sum the two orientations to obtain the chord inequality.

Under \(h'=ch+sv\), \(v'=-sh+cv\), one has
\[
 v'+a h'=(v-mh)/(c+ms),\qquad
 a h'-v'=(Lh-v)/(c+Ls).
\]
The denominators are positive by the angle choice. Thus \(\|v'\|\le a\|h'\|\). This chord bound by itself needs a global graph assertion. For \(s>0\) form
\[
 F(u)=\inf_x\left\{f(x)+\frac{c}{2s}(\|x\|^2+\|u\|^2)
                                     -\frac1s\langle u,x\rangle\right\}.
\]
For \(s<0\) take the supremum, and for \(s=0\) set \(F=f\). The extremization uses a strongly convex objective for \(s>0\), with modulus \((c+ms)/s\), or a strongly concave one for \(s<0\), with negative curvature bound \((c+Ls)/s\). The optimizer exists by coercivity and weak compactness after the appropriate sign change, and is unique. It satisfies \(u=cx+s\nabla f(x)\). Strong monotonicity makes \(x(u)\) globally Lipschitz. Comparing neighboring optima in each other's objectives gives the Fréchet derivative \(\nabla F(u)=(cu-x(u))/s=-sx(u)+c\nabla f(x(u))\). This is exactly the rotated graph.

The inverse rotation has the same extremum construction since \(-a,a\) return to \(m,L\); its kernel is the negative of the previous kernel with arguments exchanged. The stationary pair is the unique optimizer in both directions, so the two transformations are exact inverses. Each is monotone in its potential and commutes with addition of constants, hence
\[
              \operatorname{osc}(F-G)=\operatorname{osc}(f-g).
\]
The simultaneous rotation preserves graph Hausdorff distance by orthogonality.

## Lower bound on oscillation

Translate points and subtract a common linear function so that the point of the first graph being tested is \((0,0)\). Let \(D>0\) be its distance from the second graph. Then \(\|\nabla G(x)\|^2+\|x\|^2\ge D^2\) for every \(x\), with no nearest point assumption. Consider the two solutions
\[
 x_\pm'(t)=\pm\nabla G(x_\pm(t))/\|\nabla G(x_\pm(t))\|,
                    \qquad x_\pm(0)=0 .
\]
They exist locally by Lipschitz continuity off the zero set. They have speed one and thus \(\|x_\pm(t)\|\le t\). Put \(b=aD/\sqrt{1+a^2}\). Along either trajectory the gradient norm is bounded below by
\[
       w(t)=
       \begin{cases}
          \sqrt{D^2-t^2}, &0\le t\le b,\\
          D\sqrt{1+a^2}-at, &t\ge b .
       \end{cases}
\]
The first formula uses distance, the second uses the Lipschitz bound from time \(b\). Let \(T\) be the first intersection with \(at\):
\[
 T=\begin{cases}
 D\sqrt{1+a^2}/(2a), & a\le1,\\
 D/\sqrt{1+a^2}, & a\ge1 .
 \end{cases}
\]
The trajectories exist through \(T\), since the estimate first holds to \(\min(T,b)\), and then to \(T\) if needed. At any hypothetical earlier finite endpoint the trajectory converges by the speed bound and the limiting gradient is nonzero by \(w(t)\ge aT>0\) on \([0,T]\). Hence the equation continues locally. In particular, \(T>D\) for small \(a\) creates no exception.

We have \(|F(x)-F(0)|\le a\|x\|^2/2\) and \(\pm (G\circ x_\pm)'(t)\ge w(t)\). Comparing the two endpoint values yields
\[
 \operatorname{osc}(G-F)\ge 2\int_0^T w(t)\,dt-aT^2.
\]
For \(a\ge1\) the integral uses only the circular segment and gives \(D^2\arctan(1/a)\) after subtraction, since \(\sqrt{D^2-T^2}=aT\). For \(a\le1\) the contribution through \(b\) is \(D^2[\arctan a+a/(1+a^2)]\) after doubling. Add \(2D\sqrt{1+a^2}(T-b)-a(T^2-b^2)-aT^2\). Simplification gives
\[
    D^2\left(\arctan a+\frac{1-a^2}{2a}\right).
\]
These are precisely the proposed constants. Taking the supremum over points and then interchanging the two graphs proves the statement. The argument also covers infinite Hausdorff distance by arbitrarily large finite tested distances.

## Equality and variants

In dimension one prescribe \(G'(x)=w(|x|)\), \(F'(x)=a|x|\) for \(|x|\le T\) and both derivatives equal to \(aT\) outside. They are \(a\)-Lipschitz: the circular arc is used only up to \(b\), where the derivative of that arc has magnitude \(a\), and all other slopes are in the allowed interval. These are gradients of \(C^1\) potentials. The second graph stays outside the radius-\(D\) ball because the tangent prolongation is above the circular arc and the constant continuation increases the squared distance away from the join. Its distance from \((0,F'(0))\) is exactly \(D\) by evaluation at zero. The difference \(G-F\) is increasing, with oscillation exactly the computed integral. The preceding inequality bounds both directed graph distances by \(D\), so there is equality. Applying the inverse rotation gives equality for arbitrary finite \(m<L\).

The sharp constant persists as a supremum even among real-analytic functions with strict pointwise slope gaps on the line. For the centered case fix \(a'<a\), use the preceding pair for \(a'\), then convolve the two functions with the same narrow Gaussian. Their derivatives converge uniformly since they are Lipschitz. The potentials are Lipschitz as well and converge uniformly, giving convergence of oscillations. The graph distances converge by the uniform errors of the gradients. The new slopes stay in \([-a',a']\), permitting the inverse rotation with strict gaps and preserving real analyticity by the inverse function theorem. Let \(a'\uparrow a\). This does not assert attainment with strict bounds.

## Direct comparisons from primary sources

* D. Davis and D. Drusvyatskiy, *Graphical convergence of subgradients in nonconvex optimization and learning*, [arXiv:1810.07590v2](https://arxiv.org/abs/1810.07590v2), Theorem 5.1, pp. 20–21, equations (5.2)–(5.4), is a close precedent. For lower-bounded finite-dimensional functions with common domain and relative weak convexity, value oscillation bounded by \(u-l\) gives a Bregman proximal estimate. In the Euclidean specialization the squared proximal difference is at most \((u-l)/(\bar\rho-\rho)\), giving a global graphical distance bound in the weighted maximum norm \(\max\{|x|,|v|/\bar\rho\}\). Their proof compares the two regularized minimizers. Their tightness comment concerns square-root order. At \(\rho=0\) this already supplies the convex finite-dimensional proximal estimate in graph.tex with \(\lambda=1/\bar\rho\). It does not give the angle constant for Hilbert product norm with two curvature bounds.
* F. Ruan, [arXiv:2405.10289v6](https://arxiv.org/abs/2405.10289v6), Theorem 1, concerns pointwise Hausdorff distances of subdifferentials estimated using subgradient selections. For differentiable input, the selected gradients are the complete subdifferentials. This is a different estimate from the graphical one in the angle question.
* A related finite-dimensional symplectic perspective is J.-P. Chassé and R. Leclercq, *A Hölder-type inequality for the Hausdorff distance between Lagrangians*, [arXiv:2308.16695v2](https://arxiv.org/abs/2308.16695v2), Theorem 1 and Remarks 3–4. They obtain a square-root estimate involving a spectral or Hofer distance, a derivative norm of a symplectomorphism and constants depending on the data, for closed connected Lagrangians under their hypotheses. The example in Remark 4 uses derivative graphs. It does not give the claimed global flat Hilbert estimate or the universal constants.
* The Brøndsted–Rockafellar estimate controls graph proximity to a supporting affine function. A. Domínguez Corella and A. Villegas-Acuña, [arXiv:2606.00283v3](https://arxiv.org/abs/2606.00283v3), Theorems 1.1, A.1 and C.1, give separate displacement and slope bounds for approximate minimizers. Their general proximal kernels are convex with nondecreasing radial slopes. The angle envelope here is decreasing and comes from a global graph exclusion, using the two-sided derivative bound.

I checked searches under graphical convergence, subdifferential graph distance, quantitative Attouch theory, Hessian and semiconvexity bounds, Hausdorff and Hofer distance, and gradient or Lagrangian graphs. I found no prior exact angle coefficient. This is not evidence sufficient to claim worldwide priority.

## Subsequent audit of Monotone/angle.tex

After the independent check I compared the draft. Its switch of \(F,G\) and scaling by \(D\) give the same analysis above. The secant identity has coefficient \(c^2-a^2s^2=1/((c+ms)(c+Ls))\) for finite endpoints. For \(L=+\infty\), \(s>0\), \(a=c/s\), \(m=(1-a^2)/(2a)\), so the quadratic difference reduces to \(2a\langle v-mu,u\rangle\). The positive-\(s\) extremum still exists when \(f\) is extended-valued since \(f-mq\) is closed proper convex and the remaining quadratic is strongly convex. The Lipschitz deduced for the optimizer, and therefore Fréchet differentiability of the transformed potential, hold for a multivalued original subgradient as well. Oscillation only needs to decrease in the submitted proof. The reverse rotation for finite bounds is strictly admissible because \(c-|s|a>0\). The limit argument for \(L=+\infty\) proves optimality.

A stronger attainment observation for \(L=+\infty\) is available. Start with the centered piecewise sharp pair \(F,G\) on the real line in the draft. Their derivatives are bounded. Define
\[
       f(x)=(a q-F)^*(x/s)-a q(x)
\]
and similarly for \(g\). The function \(B=a q-F\) is finite convex and supercoercive with \(2a\)-Lipschitz gradient. Its conjugate is finite and \(1/(2a)\)-strongly convex by the quadratic model inequality in bounds.tex. Since \(1/(2as^2)-a=m\), the function \(f-mq\) is finite closed convex. By conjugate subgradient inversion,
\[
  y\in\partial(f-mq)(x)+mx
  \iff \exists X:\ X/s-a x=y,\quad aX-F'(X)=x/s .
\]
The last two equalities say exactly \(x=cX-sF'(X)\), \(y=sX+cF'(X)\). They retain vertical segments where the first expression is constant. The supremum transform cannot increase oscillation of a difference. The resulting rotated graphs still have distance one, so the sharp bound gives equality for finite-valued inputs also at this endpoint.
