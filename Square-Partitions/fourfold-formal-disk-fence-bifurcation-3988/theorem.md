# A fourfold formal bifurcation for the fixed-length fence successor equation

**Result and limit.** At the unit disk with half advance \(t_*=\arctan\sqrt5\), the global proper fixed-length chord-successor equation has a uniquely normalized, nontrivial formal branch in the even fourfold-symmetric radius of curvature, tangent to \(\cos4m\). Every finite jet can be realized by smooth strictly convex walls and proper circle maps with chord-law residual of arbitrarily high finite order. This is not convergence, a genuine nondisk solution, a minimizer claim, or a resolution of the fence conjecture. The expected order-one Sobolev realization of the linearization does not have closed range, so the usual Fredholm Crandall–Rabinowitz theorem is unavailable there.

## Exact length elimination in midpoint coordinates

Let \(R\) be the wall radius of curvature as a function of normal angle. Use midpoint angle \(m\) and half advance \(t\in(0,\pi/2)\), endpoints \(m-t,m+t\), and set \(x=\pi/2-t\). The vector contact law at common arc length \(L\) is equivalent to
\[
 G(R,t;m)=\int_{-t}^{t} R(m+z)\sin z\,dz=0,\quad
 B(R,t;m)=\frac{x}{\sin x}\int_{-t}^{t}R(m+z)\cos z\,dz=L .
\]
This follows by resolving the chord into midpoint normal and tangent; \(2A\sin t = L\sin x/x\) when \(A=L\tan x/(2x)\). At \(R=1\) the length is \(B_0(t)=2x\tan t\). The derivative \(B_0'(t)=2(x-\sin t\cos t)/\cos^2t>0\), because \(x>\sin x\cos x\) for \(x>0\). Write \(L=B_0(\tau)\); pointwise local implicit solving gives \(t=t(R,\tau;m)\) uniquely for \(R\) uniformly close to 1 and \(\tau\) near \(t_*\). For smooth inputs this solution is smooth in \(m\), and sufficiently \(C^1\)-small perturbations ensure both endpoint maps \(m\mapsto m\pm t(m)\) are orientation-preserving circle diffeomorphisms. For even, fourfold radii \(t(m)\) is even and fourfold by uniqueness; the residual \(\mathcal F(R,\tau)(m)=G(R,t(R,\tau;m);m)\) is odd and fourfold. The linearization in the radius is the sine-kernel integral with fixed window \([-\tau,\tau]\), since \(G(1,t;m)=0\) identically in \(t\).

## Spectrum and exact one-mode resonance

On input \(\cos(jm)\) the linearization equals \(-q_j(\tau)\sin(jm)\), where
\[
 q_j(t)=\frac{\sin((j-1)t)}{j-1}-\frac{\sin((j+1)t)}{j+1}
 =\frac{2(\sin(jt)\cos t-j\cos(jt)\sin t)}{j^2-1}.
\]
These are the known constant-angle (fixed-window) multipliers of [Gutkin, Theorem 1 and Lemma 2](https://arxiv.org/abs/1012.2448), not claimed new. Here the multiplier arises as the derivative of a distinct variable-window law with the additional length constraint. For proper \(t\), \(q_j(t)=0\) iff \(\tan(jt)=j\tan t\): a vanishing \(\cos(jt)\) cannot make the numerator zero. The tangent quadrupling identity gives \(q_4(t_*)=0\) at \(\tan t_*=\sqrt5\); also \(q'_4(t_*)=2\sin(4t_*)\sin t_*\ne0\) by differentiating the endpoints of the integral.

There is no resonance \(j\ge5\) at \(t_*\). Write \(e^{2it_*}=(-2+i\sqrt5)/3\) and its \(j\)-th power as \((a_j+i\sqrt5 b_j)/3^j\) with integers \(a_j,b_j\). Starting from \((-2,1)\), multiplication gives \((-2a_j-5b_j,a_j-2b_j)\); modulo 3 any equal nonzero pair is multiplied by 2, so \(3\nmid a_j\). The reduced denominator of the real part is exactly \(3^j\). Resonance would make the same real part \((1-5j^2)/(1+5j^2)\), impossible when \(3^j>1+5j^2\). This inequality holds at \(j=5\) and inducts because \(3(1+5j^2)>1+5(j+1)^2\) for \(j\ge2\).

## Quadratic correction and unique formal recursion

Normalize \(R=1+\varepsilon\cos4m+\sum_{r\ge2}\varepsilon^r R_r(m)\), with \(R_r\) even fourfold trigonometric polynomials containing neither constants nor \(\cos4m\), and \(\tau=t_*+\sum_{r\ge1}\tau_r\varepsilon^r\). Such radii have no first harmonics, so integrating \(X'=RT\) closes the wall (up to translation). Positivity holds for any fixed truncation at sufficiently small real \(\varepsilon\).

At quadratic order \(t=t_*+\varepsilon(\tau_1+\beta\cos4m)+O(\varepsilon^2)\), where
\[
 \beta=-\frac{x_*}{\sin x_*}\frac{p_4(t_*)}{B_0'(t_*)},\qquad
 p_j(t)=\int_{-t}^{t}\cos(jz)\cos z\,dz.
\]
At resonance \(p_4(t_*)=2\cos(4t_*)\sin t_*\ne0\), by the addition identities. The residual at order two is \(\mathcal L R_2-q'_4(t_*)[\tau_1+\beta\cos4m]\sin4m\). Thus \(\tau_1=0\), and \(R_2= -\beta q'_4(t_*)/(2q_8(t_*))\cos8m\), a nonzero correction. Explicitly, its coefficient is $63x_*/[64(6x_*-\sqrt5)]>0$, using $q_4'(t_*)=-40/(9\sqrt6)$ and $q_8(t_*)=1280\sqrt5/(5103\sqrt6)$. In particular, the pure Gutkin one-harmonic curvature family with constant window does not satisfy the extra fixed length law as-is.

Inductively at degree \(r\ge2\), the unknown coefficients enter as \(\mathcal L R_r-\tau_{r-1}q'_4(t_*)\sin4m\); all other terms depend on previously determined jets and are finite odd fourfold trigonometric polynomials. To see the displayed dependence, expand \(\mathcal F\) in \(R-1\) and \(\tau-t_*\). The \(R-1\)-degree zero term is identically zero in \(\tau\). Terms with at least two powers of \(R-1\) cannot involve \(\tau_{r-1}\) in degree \(r\); the linear term contributes precisely the differentiated resonant multiplier on the leading mode. Then use \(\tau_{r-1}\) to kill the resonant coefficient and invert all remaining Fourier modes individually, uniquely. At each fixed finite order the implicit definition for actual polynomial data and its uniform Taylor expansion supply genuine smooth curves/maps whose vector contact law holds up to that order; this is an approximate solution only. For genuine orthogonal branches, equal area would follow automatically by first variation of fixed length and nonzero arc curvature; no independent equal-area constraint needed in the exact contact equation. No numerical claim is made.

## Why not invoke ordinary Crandall–Rabinowitz?

The operator between even fourfold mean-zero \(H^s\) and odd fourfold \(H^{s+1}\) is bounded, since \(q_j=O(1/j)\), but \(\liminf_{\ell\to\infty}\ell\,|q_{4\ell}(t_*)|=0\): the reduced-denominator argument also shows \(e^{2it_*}\) is not a root of unity, so \(4\ell t_*\) is dense modulo \(2\pi\) and approaches \(\pi/2\) along a subsequence. The displayed numerator formula shows the normalized multiplier tends to zero along that subsequence. Unit-norm kernel-orthogonal Fourier inputs then map to vectors with norm tending to zero, so the range is not closed on these spaces. This does not rule out a deeper convergence or analytic/Nash–Moser method; it rules out that straightforward Fredholm application. Known exact Gutkin billiard families fix the advance and solve only the direction condition. The variable-window formal construction and coefficient identities were independently reconstructed, including the resonant solvability condition at cubic order. No priority claim is made. See [3986](../finitely-many-global-fence-successors-3986/theorem.md) for the compatible fixed-wall finiteness result, which is about exact solutions on a single wall rather than formal branches of varying walls.