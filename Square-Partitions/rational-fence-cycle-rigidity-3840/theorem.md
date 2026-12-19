# Rational near-disk fence cycles without prescribed midpoint normals

December 19, 2026 UTC. Independently cold-audited. We prove rigidity of **analytic families** of globally minimizing shared-endpoint cycles at rational disk-marked shares, without fixing midpoint normals. A pentagram construction shows why comparing lengths of ordinary orthogonal cycles alone cannot establish this result. Neither theorem resolves the global shortest-fence conjecture.

## Setting and theorem

Let \(x=\pi p/m\) for relatively prime positive integers \(p,m\), \(0<x<\pi/2\), and write \(z=\pi/2-x\). The unit disk's marked cap, bounded by the minor orthogonal arc at wall normals \(t-x,t+x\) and the intervening short wall interval, has area
\[
 a(x)=x-\cot z+z\cot^2 z.
\]
Consider strictly convex walls of area \(\pi\) whose support functions form a real-analytic family in a fixed \(C^2\) norm through the unit disk. Suppose for a sequence of positive parameter values tending to zero there are \(m\) proper orthogonal minor arcs of the disk sign, of common length, each cutting area \(a(x)\). They share endpoints in traversal step \(p\) on \(m\) distinct contacts in physical cyclic order, and approach the regular disk cycle, up to a common rotation. If all those arcs are globally minimizing fixed-area fences at those parameter values, the analytic family consists of disks near zero.

No assertion is made for arbitrary nonanalytic near-disk families, a half share, cuts without endpoint sharing, or cycles approaching a different limiting configuration. The previous fixed-midpoint local result [3831](../actual-even-cycle-fence-branches-3831/theorem.md) has different assumptions.

## The actual cycle has no first-order length change

Translate the analytic walls to remove the first harmonics of the support. If not identically the disk after centering, the first nonzero Taylor term is \(\epsilon^r f\) with \(r\ge1\) and \(f\) real and nonzero. The area constraint gives zero mean, and centering gives zero first harmonics. Let \(x_j\) be the half-gaps between successive normals in traversal order (use increasing angular lifts with winding \(p\)); \(\sum_j x_j=mx\). The given cap areas differ from the disk areas \(a(x_j)\) by \(O(\epsilon^r)\): endpoints, wall Green integrals and the smoothly determined minor orthogonal arcs are uniformly close at fixed normals in a compact neighborhood of the regular geometry. The derivative
\[
\frac{d a}{d z}=\frac{2\cot z\,(\sin z\cos z-z)}{\sin^2z}<0
\]
is nonzero. Hence \(x_j-x=O(\epsilon^r)\); after a common phase the normal offsets have that same bound.

For a disk-sign minor arc put \(D(z)=\sin z/z\) and \(E(z)=(2z-\sin 2z)/(8z^2)\). Elementary circular arc geometry gives chord equal to the common length \(L\) times \(D(z_j)\), in the tangential direction of the mean normal, and signed arc Green integral equal to the chord Green integral minus \(L^2E(z_j)\), where \(z_j=\pi/2-x_j\). The signed wall intervals wind \(p\) times; summing marked areas gives
\[
 L^2 Q=x-a(x),\qquad
 Q=\frac{A_{\rm polygon}}{mL^2}-\frac1m\sum_j E(z_j).
\]
For the complex edge vectors divided by \(L\), write their normalized discrete Fourier coefficients \(\widehat v_h\) with frequency \(h=0,\ldots,m-1\). Closure kills the zero mode. The shoelace formula in vertex Fourier coefficients and multiplication by \(e^{2\pi i h/m}-1\) to take edges give
\[
 \frac{A_{\rm polygon}}{mL^2}
  =\frac14\sum_{h=1}^{m-1}\cot(\pi h/m)|\widehat v_h|^2 .
\]
Only \(h=p\) is nonzero along the regular cycle. The linear change in its squared modulus is zero: normal-gap changes sum to zero, and midpoint perturbations in the base coefficient to first order are purely imaginary relative to that coefficient. The mean of the \(E\) term has no linear change either, by \(\sum_j z_j=mz\). The smooth positive length law gives \(L=L_{\rm disk}+O(\epsilon^{2r})\).

## A competitor detects every nontranslation first variation

At fixed \(t\), transport the disk cap and its arc by a radial collar diffeomorphism of the wall, then use an interior normal bump and the scalar implicit-function theorem to correct the cap area exactly. The bump has nonzero area derivative. At the disk, the variation of the radial boundary equals \(f\), the support variation. The wall outward area flux is \(\int_{t-x}^{t+x}f(\theta)\,d\theta\), so the arc flux is its negative. The curvature vector points into the cap with magnitude \(\cot x\); the interior length variation is \(\cot x\) times the outward arc flux. The two orthogonal endpoint contributions are \(f(t-x)+f(t+x)\). Consequently the competitor length is
\[
 L_{\rm disk}+\epsilon^r J_x f(t)+o(\epsilon^r),\qquad
 J_x f(t)=f(t-x)+f(t+x)-\cot x\int_{t-x}^{t+x}f(\theta)\,d\theta .
\]
There is no need for the comparator itself to be orthogonal after perturbation. The mean of \(J_x f\) is zero. Its multiplier on frequency \(n\ne0\) is \(2(\cos(nx)-\cot x\sin(nx)/n)\). It vanishes at translations and nowhere for \(|n|\ge2\): at a cosine zero it is directly nonzero, and otherwise a zero would give the forbidden equation \(n\tan x=\tan(nx)\) by [Van Cyr, Theorem 1](https://arxiv.org/abs/1103.5072). Thus \(J_xf\) is nonzero and negative at some fixed \(t\). Its \(O(\epsilon^r)\) gain beats \(O(\epsilon^{2r})\) for all sufficiently small positive parameters in the sequence, contradicting global minimality. This establishes the analytic-family conclusion.

## Why an ordinary cycle can be shorter: a pentagram

Take \(m=5,p=2\), \(y=\pi/5\), \(x=2y\), \(z=\pi/10\). In traversal order prescribe normal offsets \(u_j=\epsilon\cos(2\pi j/5)\) to first order. The normalized edge vectors are the regular phase times
\(D(z-\delta_j)e^{i\mu_j}\), with \(\delta_j=(u_{j+1}-u_j)/2\) and \(\mu_j=(u_{j+1}+u_j)/2\). The closure derivative with respect to the real cosine-sine plane of frequency \(p\) is invertible: its negative sideband lands at zero frequency and has nonzero factor \(D\cos x+D'\sin x\). The forcing mode 1 contributes nothing to closure at first order. The implicit-function theorem therefore gives exact edge closure by adding a zero-mean correction in that plane of order \(O(\epsilon^2)\).

The first variation of \(Q\) vanishes on all offsets, so the correction does not affect its \(\epsilon^2\) coefficient. The two sideband squared magnitudes are \((D\cos y\mp D'\sin y)^2/4\) per \(\epsilon^2\). The base squared magnitude changes by \(D(D''\sin^2y-D\cos^2y)/2\), and the averaged \(E\) term changes by \(E''\sin^2y/4\). The resulting coefficient in \(Q\) is
\[
 \frac{D(D''\sin^2y-D\cos^2y)\cot x}{8}
 +\frac{(D\cos y-D'\sin y)^2\cot(x+y)
        +(D\cos y+D'\sin y)^2\cot(x-y)}{16}
 -\frac{E''\sin^2y}{4}.
\]
It lies in \((0.00660,0.00664)\); the closure factor lies in \((0.20533,0.20536)\). These are exact outward interval bounds: run **node check-pentagram.cjs**, which certifies angle bounds from Machin's identity and the other trigonometric constants from their quadratic radicals. Thus the positive length given by \(L^2Q=x-a(x)\) is strictly below the disk length for all sufficiently small nonzero parameters.

For exact realization, integrate the closed edges, scale by \(L\), and use the prescribed endpoint normals to define the corresponding orthogonal arcs. Their minor arcs and chord lengths agree by construction. Prescribe the wall's support and its first derivative at the contacts from the positions, using real-analytic trigonometric Hermite interpolation. The map is onto at distinct nodes: products \(\prod_{k\ne j}(1-\cos(\theta-\theta_k))\) and their products with \(\sin(\theta-\theta_j)\) independently control two jets at node \(j\). A finite trigonometric space remains onto as the nodes vary.

Next adjust the elementary wall interval Green integrals while leaving the contact jets fixed. The target marked intervals are sums of \(p\) consecutive elementary intervals in physical order; this circulant system is invertible because \(\gcd(p,m)=1\). At the disk, a no-jet perturbation \(g\) changes an interval Green integral by \(\int g\), since the endpoint term \([g']/2\) vanishes. For an invertible derivative choose trigonometric approximations to one positive interior bump per elementary interval, multiplied by the common product vanishing to first order at the moving nodes. The resulting derivative can be made arbitrarily close to an invertible positive diagonal matrix. The analytic implicit-function theorem realizes the required integrals exactly. By the length law their sum is \(\pi\). Strict convexity and properness persist by \(C^2\) closeness and transverse entry at the endpoints.

This gives nonround analytic walls with five ordinary orthogonal cuts of the specified area, their cycle strictly shorter than the disk cycle. It does **not** show they minimize; indeed the preceding rigidity theorem excludes an all-minimizing family.
