# Fine analytic approximation of higher jets on separable Hilbert space

Provisional research handoff, 2026-12-26. The question for scalar functions of class \(C^k\), \(k\ge3\), remains unresolved in this investigation. The obstruction below rules out one natural auxiliary theorem, with a test to distinguish actual scalar jets from general operator-valued data.

## A sufficient smoothing estimate

One route towards the Azagra–Fry–Keener question would regularize a \(C^{k-1,1}\) scalar function \(f\) on a ball of radius \(2R\) on the concentric ball of radius \(R\), attaining

\[
 \|D^j(G-f)\|\le C_k L\delta^{k-j}\quad(j<k),\qquad
 \|D^kG\|\le C_k L
\]

with \(L=\operatorname{Lip}D^{k-1} f\), for small \(\delta>0\), using a smooth \(G\) that locally factors through finitely many continuous scalar polynomials. For a given \(C^k\) function one can subtract the degree \(k\) Taylor polynomial at each center before applying the estimate. Shrinking the ball makes the top derivative small. The lower derivative errors can then be made small enough for gluing by decreasing \(\delta\) further. For a full proof one would still need the corresponding analytic approximation and gluing arguments.

Write \(P_n\) for initial coordinate truncations and \(Q_n=I-P_n\). The cutoffs \(\beta_n=\eta(\|Q_nx\|^2/\delta^2)\), with \(\eta\) smooth, equal to one near zero and vanishing on \([1,\infty)\), admit a locally finite telescoping partition \(\beta_n-\beta_{n-1}\), starting with the previous term zero. For fixed \(j\), the sum of absolute values of their directional derivatives of order \(j\) in a fixed unit direction is bounded by \(C_j\delta^{-j}\). Indeed, once \(\|Q_n x\|\le\delta\), the sequences of inner products \(\langle Q_nx,Q_nv\rangle\), \(\|Q_nx\|^2\) and \(\|Q_nv\|^2\) have total variation bounded by \(\delta,\delta^2,1\), respectively, by orthogonality and Cauchy–Schwarz. Apply the ordinary chain rule and the bounded variation product inequality. There is only one initial jump to include.

For \(k=2\) one can take a later finite-dimensional projection to capture the gradient uniformly over the compact ball in \(P_nH\). For higher \(k\), even \(\|x\|^2\) has Hessian that stays a distance 2 from every finite-dimensional-input truncation in operator norm. The polynomial itself is admissible, so this example tests the method alone. Choosing predetermined decreasing cutoffs \(\delta_n\downarrow0\) instead does not ensure coverage. The tails of a vector in a given ball can decrease arbitrarily slowly, by prescribing a decreasing sequence of squared tail norms and using their consecutive differences for squared coordinates, including along any strictly increasing subsequence of indices.

## Taylor expansion in tail coordinates

Put \(Y=P_nH,\ Z=Q_nH\) and \(A_j(y)=D_z^j f(y,0)\). One might seek smooth \(B_j\) on the finite-dimensional base satisfying

\[
 \|D_y^\ell(B_j-A_j)\|\le C_kL\delta^{k-j-\ell}
 \quad(0\le\ell<k-j),
 \qquad
 \|D_y^\ell B_j\|\le C_kL\delta^{k-j-\ell}
 \quad(k-j\le\ell\le k).
\]

Then \(\sum_{j<k} B_j(y)[z^j]/j!\) has the desired estimates on \(\|z\|\le\delta\), by the product rule and Taylor's formula with Lipschitz remainder. Each smooth coefficient on a compact base can separately be approximated in any finite number of derivatives by finite sums of smooth scalar functions times fixed forms, for example by convolution and then Riemann sums. The issue is the dimension-free bound before this approximation.

A centered Gaussian of coordinate standard deviation \(\delta/\sqrt n\) smooths \(y\mapsto|y_1|\) to a function whose second derivative in the first coordinate at zero is \(\sqrt{2/\pi}\sqrt n/\delta\). Using standard deviation \(\delta\) gives error of order \(\sqrt n\,\delta\) on \(y\mapsto\|y\|\) at zero. These invalidate the simplest fixed-bandwidth Gaussian strategy.

## A dimension obstruction to independent coefficient smoothing

Let \(j=k-1\ge2\), \(Y=\mathbb R^n\), and let \(Z\) contain an orthogonal copy of \(Y\) and a unit vector \(e_0\) perpendicular to that copy. For \(u\in Y\) define the symmetric \(j\)-linear form \(B_u\) by symmetrizing \(u^*\otimes(e_0^*)^{\otimes(j-1)}\). Its norm is at most \(\|u\|\), and the linear map \(B\mapsto j B[e_0^{j-1},\cdot]|_Y\), identifying \(Y^*=Y\), has norm at most \(j\) and returns \(u\) on \(B_u\). Thus \(A(y)=B_{(|y_i|)_{i\le n}}\) is 1-Lipschitz. A dimension-independent positive result for arbitrary \(A\) would give a smooth \(F\) approximating \((|y_i|)_{i\le n}\) on the unit ball with error \(\le C_k\delta\) in Euclidean norm and \(\|D^2F\|\le C_k/\delta\).

Choose \(t=c\delta\) with \(c\le1/C_k\), and \(\delta\) small enough that \(\sqrt n\,t\le1\). On each coordinate line of the ternary cube \(\{-t,0,t\}^n\) the average of the two endpoint target values of that component minus its central target value equals \(t\). For the smooth component the magnitude is at most \(C_kt^2/(2\delta)\le t/2\). At least one of the three component errors has absolute value \(\ge t/4\). Averaging over independent uniform ternary coordinates, the mean squared Euclidean error is at least \(nt^2/48\), contradicting the claimed error for large \(n\). One may first smooth the absolute values at a scale much smaller than \(\delta/\sqrt n\), changing only the numerical constants.

This example **cannot** have the required scalar-jet origin with a bounded regularity constant. For an actual \(A=D_z^{k-1}f(y,0)\) and a fixed unit \(e_0\), its vector contraction \(A[e_0^{k-2},\cdot]\) is approximated by the forward difference of order \(k-2\) of \(D_z f(y,t e_0)\) at \(t=0\) with step \(\delta\), divided by \(\delta^{k-2}\). For \(C^k\) scalar \(f\) with \(\|D^k f\|\le L\), the integral formula for differences gives error \(O_k(L\delta)\). For the second base derivative, apply the integral formula to \(k-3\) differences of \(D_y^2D_z f\), bound the remaining difference by the sum of the two values, and divide by \(\delta^{k-2}\). The result has norm at most \(2L/\delta\). For \(k=3\) no integral is needed in this second estimate. Thus one must exploit simultaneous compatibility across directions in the tail. Smoothing arbitrary forms loses information present in actual jets.

## Additional partial observation

For \(k=3\), a norm compact family of bounded symmetric operators \(A(y)\) on a separable tail admits uniform approximation by tridiagonal blocks. Choose nested finite-rank projections \(P_{j+1}\) strictly extending \(P_j\), exhausting the space, so \(\sup_y\|(I-P_{j+1})A(y)P_j\|\le\eta 2^{-j}\). Compactness of the family acting on each finite-dimensional unit ball permits this choice. Drop blocks with index difference at least two relative to \(P_j-P_{j-1}\). The discarded lower part has norm bounded by the sum of those estimates and the upper part is its adjoint. This does not address arbitrarily large diagonal block dimensions or control of high base derivatives upon summation. It therefore does not yet resolve the smoothing problem.
