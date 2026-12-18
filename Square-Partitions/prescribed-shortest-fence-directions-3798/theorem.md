# Prescribing every shortest-fence direction and its order of isolation

18 December 2026. Independently cold audited. This is an inverse construction for minimizing relative perimeter in a fixed wall, not a maximization result over walls.

**Theorem.** Fix a smaller area fraction \(\lambda\in(0,1/2)\), a nonempty finite set of distinct directions \(\beta_1,\ldots,\beta_s\in\mathbb R/2\pi\mathbb Z\), positive integers \(r_i\), and positive numbers \(b_i\). For all sufficiently small \(\epsilon>0\) there is a real-analytic, strictly convex planar body \(K_\epsilon\) of area \(\pi\), tending to the unit disk in every \(C^j\) norm, with exactly \(s\) shortest fences for area \(\lambda\pi\). Their directions are exactly the \(\beta_i\). Here direction is the midpoint of the endpoint outward wall normals along the shorter angular interval; it is not the chord angle.

In coordinates that minimize locally over the transverse endpoint separation (at fixed area), the reduced length \(g_\epsilon\) satisfies
\[
   g_\epsilon(\beta_i+\tau)-\min g_\epsilon
      =\epsilon b_i\tau^{2r_i}+O_\epsilon(\tau^{2r_i+1}).
\]
The transverse endpoint Hessian is positive. Thus every prescribed even isolation order and every positive ratio of leading coefficients is attained. If the marked direction set has no nonidentity orthogonal symmetry, the wall has no nonidentity Euclidean symmetry. This does not prescribe both endpoint directions, the pressures, or cycles linking endpoints, as in the distinct [odd-cycle construction](https://github.com/blakestone-x/math/blob/f82d96e1e14207def24ba9d7c5607b292fa6658a/Square-Partitions/global-minimizing-palindromic-fences-3797/theorem.md).

## 1. Reduction to a circle of disk fences

For the unit disk, the minimizing cap at fraction \(\lambda\) has outward endpoint normal angles \(\beta\pm x\), \(0<x<\pi/2\). Nearby we write the endpoint angles as \(\beta\pm u\). Take the nearby circular arc with the area prescribed and write \(v\) for its half opening. On the disk the cap-area formula is
\[
 A(u,v)=u-\sin u\cos u
        +\sin^2u\,\frac{v-\sin v\cos v}{\sin^2v}.
\]
The area increases strictly with \(v\): the derivative of the last quotient is \(2(1-v\cot v)/\sin^2v\). This gives a unique nearby arc at the prescribed area by the implicit function theorem and persists for nearby walls. For the disk at fixed area the derivative of length with respect to \(u\) is \(2\cos(u+v)\), by the two tangential endpoint velocities; the varying circular-arc interior contributes zero to the fixed-area first variation. At orthogonal contact \(v=\pi/2-u\), the second derivative at fixed area is \(2(A_u/A_v-1)\). To see it is positive, along the orthogonal family the length \(L(u)=(\pi-2u)\tan u\) has positive derivative: its numerator after multiplication by \(\cos^2u\) is \(\pi-2u-2\sin u\cos u>0\). The first variation along this family gives \(dL/du=k\,dA/du\), where \(k=\cot u>0\), since the moving endpoints are tangent to the wall at orthogonal contact. Therefore \(A_u-A_v>0\). This proves strict transverse stationarity at \(u=x\), uniformly in \(\beta\). For each sufficiently nearby wall there is a unique nearby critical separation for every \(\beta\), with positive transverse second derivative. Its length is the reduced function \(g_h(\beta)\). In finite analytic support-function families all these maps are analytic by the area and stationarity equations.

Every global minimizer for sufficiently nearby walls lies in this coordinate neighborhood. Here we use the planar convex minimizer description and the disk classification of [Wang and Wang, Proposition 4 and §4.1](https://arxiv.org/html/2104.04954v1), and the same compactness argument as in [3797](https://github.com/blakestone-x/math/blob/f82d96e1e14207def24ba9d7c5607b292fa6658a/Square-Partitions/global-minimizing-palindromic-fences-3797/theorem.md). Explicitly, pull back relative-perimeter minimizers along radial diffeomorphisms converging to the identity in \(C^1\). The pulled-back volumes converge to the disk target. The nearby fixed-area circular chart supplies a trial length tending to the disk minimum; lower semicontinuity and the disk classification give convergence along a subsequence to a rotated orthogonal cap, with perimeters converging to its length. Each minimizing free boundary is a single constant-curvature arc or straight segment (an interior circle, if allowed in the description, is harmless). Positive limiting length bounds curvature magnitude by \(2\pi/\text{length}\). Compactness of initial positions, tangents and lengths then gives convergence of the parameterized boundaries, by the constant-curvature ODE. The limiting curve contains the interior perimeter support of the limiting cap and has the same length, so it equals that proper arc; a closed circle cannot be the limit. This forces every minimizer into the chosen endpoint and cap-area chart. Thus the minima of \(g_h\) classify all shortest fences, not just selected circular competitors.

## 2. Fourier response and the forbidden modes

Let \(f\) be a support-function velocity of mean zero. Total area has derivative \(\int f=0\) at the unit disk. At an orthogonal cap the normal velocities of the wall endpoints contribute \(f(\beta-x)+f(\beta+x)\); the tangential components of endpoint motion have zero contribution. The cap volume flux through the free arc is the negative of the occupied wall flux, so the interior first variation is \(-\cot(x)\int_{\beta-x}^{\beta+x}f(t)\,dt\). Varying the selected transverse separation gives no contribution by stationarity. Hence
\[
   Tf(\beta)=f(\beta-x)+f(\beta+x)-\cot(x)\int_{\beta-x}^{\beta+x}f(t)\,dt .
\]
The multiplier on sine and cosine of positive frequency \(n\) is \(2(\cos(nx)-\cot(x)\sin(nx)/n)\). Frequency 1 is absent, and for \(n\ge2\) its only zeros satisfy \(\tan(nx)=n\tan(x)\); a tangent pole is not a zero. By [the disjoint Gutkin resonance theorem](https://github.com/blakestone-x/math/blob/76dd2f216961540942914566f166a4e009be8314/Gutkin-Billiards/disjoint-resonance-conjectures-3606/theorem.md) at most one such additional frequency is absent. Call the forbidden positive frequencies \(F\). Every mean-zero trigonometric polynomial with no modes in \(F\) is thus \(Tf\) for a mean-zero polynomial \(f\). Only finite polynomials are inverted; no estimates on small nonzero multipliers are needed.

## 3. A positive potential with exact leading coefficients

Write
\[
 P(\beta)=\prod_i(1-\cos(\beta-\beta_i))^{r_i},
\]
and let \(p_i>0\) be its leading coefficient at the \(i\)-th zero. Choose a positive trigonometric polynomial \(B\) satisfying \(B(\beta_i)=b_i/p_i\). For example, for each \(i\) take the product of all factors \(1-\cos(\beta-\beta_j)\) with \(j\ne i\), normalized to have value one at \(\beta_i\). The sum of these polynomials with weights \(b_i/p_i\) is positive everywhere and has the stated values. Set \(Q=PB\), choose \(M>\max Q\), and put \(W_N=1-(1-Q/M)^N\). Then \(0\le W_N<1\); it converges to 1 almost everywhere and has the same zeros as \(Q\). Let \(\Phi\) be the vector of sine and cosine functions at the frequencies in \(F\), and solve
\[
  \left(\int W_N^2\Phi\Phi^{\mathsf T}\right)c=-\int W_N\Phi
\]
with integration over one period. The Gram matrix is positive definite because a nonzero trigonometric polynomial cannot vanish on a nonempty open interval, and it converges to the unweighted Gram matrix. The right side tends to zero. For sufficiently large \(N\), the product
\[
 V=\frac{M}{N}\,W_N(1+W_N c\cdot\Phi)
\]
is thus positive away from its marked zeros and has no forbidden modes. The quadratic factor in the correction affects no leading coefficient: \(W_N c\cdot\Phi\) vanishes at every mark, and \(W_N=(N/M)Q+O(Q^2)\) there. Thus \(V\) has exact leading coefficient \(b_i\) at its zero of order \(2r_i\). The polynomial \(H=V-\operatorname{mean}(V)\) has equal global minima there and is in the range of \(T\).

## 4. Exact nonlinear jet repair

The admissible polynomials (constant and forbidden modes absent) interpolate arbitrary prescribed jets through order \(2r_i\) at each mark. To see this, multiply powers of \(\sin(\beta-\beta_i)\) by a product vanishing to order \(2r_j+2\) at all other marks and nonzero at \(\beta_i\). Powers zero through \(2r_i\) give a triangular jet system. Sum the local interpolants. To remove the constant and forbidden modes, subtract
\[
  P_+\,c'\cdot(1,\Phi),\qquad
  P_+=\prod_i(1-\cos(\beta-\beta_i))^{r_i+1},
\]
with \(c'\) chosen by the positive definite \(P_+\)-weighted Gram matrix. No interpolated jet is changed.

Use the controls dual to the constraints consisting of the \(s-1\) marked value differences and all derivatives of orders 1 through \(2r_i\) at \(\beta_i\). Let their admissible polynomials be \(H_j\), with \(Tf_j=H_j\), and write \(Tf=H\). Take provisional support
\[
 \widetilde h=1+\epsilon\left(f+\sum_j a_j f_j\right),
 \qquad h=\sqrt{\pi/\operatorname{Area}(\widetilde K)}\,\widetilde h .
\]
The scale factor has first derivative zero at \(\epsilon=0\), for every fixed vector \(a\), since the support velocity has mean zero. The reduced length \((g_h-g_{\rm disk})/\epsilon\) extends smoothly across zero (integrate its \(\epsilon\)-derivative), with limit \(H+\sum_j a_jH_j\). Apply the finite-dimensional implicit function theorem at \((\epsilon,a)=(0,0)\): the exact target constraints are zero differences, zero derivatives below order \(2r_i\), and derivatives \((2r_i)!\,b_i\) of the scaled function at the leading orders. The Jacobian in \(a\) is the identity. This gives \(a(\epsilon)\to0\).

On small fixed disjoint mark neighborhoods the scaled Taylor quotients of order \(2r_i\) stay positive by the convergence of derivatives and the exact lower-jet constraints, including equality of marked values. On their complement \(V\) has a positive minimum, so the length gap persists by uniform convergence. It follows from §1 that there are exactly the asserted shortest fences. Strict convexity follows from \(h+h''>0\) for small \(\epsilon\); the finite polynomial support is analytic. Any Euclidean symmetry acts orthogonally on the normal midpoint set and would preserve it. If this action is the identity, the symmetry could only be a translation, which must be trivial for a bounded body.

## Examples and verification

At the resonant angle \(x=\arctan\sqrt5\), frequency 4 is absent in addition to frequency 1. The three directions \((1,0),(0,1),(-3/5,-4/5)\) have distinct squared chord distances \(2,16/5,18/5\), so their realization has no nonidentity Euclidean symmetry. The [exact checker](check.cjs) verifies the four forbidden moment equations and positivity of the corrected multiplier for their three quadratic wells by Gaussian-integer Laurent arithmetic, using \(M=8\) and \(N=128\). It does not stand in for the nonlinear repair.

An explicit mixed-order first variation at the same resonance is
\[
  V(\beta)=(1-\cos 3\beta)(1+\cos 3\beta)^2 .
\]
Its nonconstant frequencies are \(3,6,9\), so \(V-\operatorname{mean}(V)\) is admissible directly. There are three quadratic wells with leading coefficient \(18\), and three interleaved quartic wells with coefficient \(81/2\). The nonlinear repair makes these orders and scaled coefficients exact.

Prior-art context checked 18 December 2026: [Wang–Wang](https://arxiv.org/abs/2104.04954) provide the convex minimizing-arc and disk-profile inputs, and [Bogosel–Oudet](https://ems.press/content/serial-article-files/36673) study shape maximization of the minimum. No external peer-review or priority claim is made.
