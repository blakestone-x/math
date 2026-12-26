# Flat boundaries and the Taylor radius

26 December 2026

I checked the argument in Multiplier/variation.tex, including the atomic extension. I found no gap. Here is a different harmonic comparison and the ray argument in detail. If \(R_g=R\) on a nonempty open interval \(I\), the distance formula places every point of the line segment \(I+iR\) in \(\overline{\mathcal B}\). Indeed a closest point in the closed set must have the same real part as the center, since a small horizontal displacement toward its real part would otherwise strictly reduce the distance. The closed set is invariant under conjugation. No point of the segment can therefore be a regular escaping point. Escape is open locally by the finite continuation and strict escape threshold argument. Each open disk of radius \(R\) about a real center in \(I\) consists of escaping points, by the proof of the radius theorem.

## A finite hit must occur on each open interval of the line

The following observation also works for general transforms from the radius theorem. Choose any \(\zeta\in\Sigma\). Suppose there is a closed top interval of positive length, \([a_0,b_0]+iR\), contained in the segment and containing no recorded event. Use the closed rectangle above \([a_0,b_0]\) with this top edge. Each finite trajectory from the uniform remote-past starting index \(i_0\) through any prescribed step is holomorphic near the rectangle, with no zero of \(u_j\) or of \(s_j-\zeta\) there after shrinking this neighborhood for the prescribed step. Along the top \(|u_j|\le R_0\) for all \(j\), for the uniform escape threshold \(R_0\) from the Picard proof. Otherwise that parameter escapes. Inside the strip \(u_j/m^j\to g\ne0\), locally uniformly.

For \(j\ge i_0\) the ratios \(v_j=(s_{j+1}-\zeta)/(s_j-\zeta)\) omit zero and one. They are bounded on the real base uniformly in \(j\) by convergence to \(m\) and the finitely many initial steps. Schottky's theorem on the disk of radius \(R\) centered at any point \(x\) of the real base yields
\[
             \log^+|v_j(x+iy)|\le C/(R-y),\qquad 0\le y<R.
\]
Here the classical disk bound is \(\log^+ |v(z)|\le (C+\log^+|v(0)|)(1+|z|)/(1-|z|)\) on the unit disk for holomorphic functions omitting zero and one. Multiplication of the ratios and \(a u_n=(v_n-1)(s_n-\zeta)\) give
\[
 h_n(x,y):=n^{-1}\log|u_n(x+iy)|\le C'/(R-y)
\]
for large positive \(n\). These functions are harmonic on the rectangle. For \(y<R\), \(h_n\to\log m\), while the top edge has \(h_n\le n^{-1}\log R_0\).

For completeness one can carry out the harmonic comparison with just a scalar differential equation. Put \(\lambda=\pi/(b_0-a_0)\), \(\varphi(x)=\sin(\lambda(x-a_0))\) and \(I_n(y)=\int_{a_0}^{b_0}\varphi(x)h_n(x,y)\,dx\). Integration by parts twice gives
\[
 -I_n''+\lambda^2 I_n=\lambda(h_n(a_0,y)+h_n(b_0,y)).
\]
At an interior \(y_*\), the Dirichlet Green kernel for the operator on the left is
\[
 G(y_*,y)=
 \frac{\sinh(\lambda\min(y_*,y))\sinh(\lambda(R-\max(y_*,y)))}
 {\lambda\sinh(\lambda R)}.
\]
It is positive and \(O(R-y)\) at the top. Hence the upper majorant for the forcing is integrable against this kernel. Apply reverse Fatou in the Dirichlet representation. The bottom value and the interior forcing converge to those for the constant solution \(I_*=(2/\lambda)\log m>0\). The top value has limsup at most zero, giving
\[
     \limsup_n I_n(y_*)\le I_*
      \left(1-\frac{\sinh(\lambda y_*)}{\sinh(\lambda R)}\right)<I_*.
\]
But convergence is uniform across this interior segment. This contradiction proves the observation. In particular it suffices to exclude individual hits on the line.

## Excluding hits for exponential inputs

Take \(d=0\). The following assumptions suffice.

* The positive law of \(Z\) has exponential moments of every positive order.
* It has at least one atom.

Write \(L(t)=\mathbb E e^{-tZ}\). The transform \(\omega(s)=m L(1/s)\) is holomorphic off zero, which is a nonremovable singularity. All finite-support positive laws satisfy the assumptions.

If \(u_j=0\) is a first event, then \(\omega(s_j)=0\) with \(s_j\ne0\). The small contracting neighborhood from the Picard proof precludes escape for all nearby parameters, including points just below the line. Thus the only possible first hit is \(s_j=0\) at some \(\theta_0\) on the top line. At that point \(u_{j-1}\ne0\), and both \(s_j\) and \(u_{j-1}\) are holomorphic locally. Write
\[
          s_j(\theta_0+z)=A z^\ell+O(z^{\ell+1}),\qquad A\ne0.
\]
If the leading power maps any direction strictly below the segment to a vertical direction, choose \(c>0\) large and fixed. One can solve \(s_j=1/(c+it)\) on the lower side near the hit for all large \(|t|\) of a suitable sign. This follows from the local exact power representation after a conformal coordinate change. By the ray lemma below, applied to \(e^{-cz}\,d\mathbb P_Z(z)\) with the rotation from \(b=m u_{j-1}(\theta_0)\), one can take a subsequence with \(u_j\to w>0\) real and \(w\le |b|L(c)\). Then \(s_{j+1}\to aw>0\), \(u_{j+1}\to w\omega(aw)\). For large \(c\) this is a strictly trapping state since \(\omega(aw)\to0\) as \(w\downarrow0\) and \(|\omega|<1/2\) throughout the disk of radius \(aw/2\) at \(aw\). Geometric summation keeps all nearby later states in this disk in the first coordinate. This contradicts escape below the segment. No quantitative assumption near zero on the deduction law is needed.

The remaining possibility is \(\ell=1\) with nonzero purely imaginary derivative. In particular along real \(x\to0\),
\[
       1/s_j(\theta_0+x)=i c_0/x+c_1+i c_2+O(x)
\]
for real \(c_0\ne0,c_1,c_2\).

Put \(d\nu(z)=e^{-c_1z}\,d\mathbb P_Z(z)\) and \(P(t)=\int e^{-itz}\,d\nu(z)\). Then
\[
 u_j(\theta_0+x)
  =m u_{j-1}(\theta_0)\,P(c_0/x+c_2)+o(1),
                  \qquad x\downarrow0.
\]
The error is uniform along this approach, by the finite exponential moments applied to the \(O(x)\) perturbation of the argument. By the ray lemma below there are \(x\downarrow0\) along which \(u_j\) tends to a strictly negative real number \(w\). The next first coordinate tends to \(a w<0\), and the next second coordinate tends to \(w\omega(a w)<0\). Both stay negative in the limiting real trajectory, with \(\omega(s)>m\) for \(s<0\), so the absolute second coordinate eventually exceeds the escape threshold strictly. All these steps from \(s_{j+1}=a w\) are regular. By continuity, members of the selected sequence on the line escape, a contradiction. No argument about analytic continuation of the energy at the original hit is required.

## Ray lemma

If \(\nu\) is a finite positive measure on \((0,\infty)\) with at least one atom, the cluster set of its Fourier transform \(P(t)=\int e^{-itz}\,d\nu(z)\) as \(t\to+\infty\) meets every ray from zero at a point other than zero. By conjugation the same holds at negative infinity.

To prove this, take any weak subsequential limit \(\mu\) of the laws of \(P(t)\) for \(t\) uniform on \([T,2T]\). These laws have uniformly bounded support, and the support of the limit is contained in the cluster set. For every integer \(k\ge1\),
\[
 \int w^k\,d\mu(w)=0,\qquad
 \int |w|^2\,d\mu(w)=\sum_z \nu(\{z\})^2>0.
\]
Indeed average the exponentials and use dominated convergence. The frequency in the first integral is a sum of strictly positive frequencies. In the second integral the equal-frequency pairs survive. Rotate \(w\) so the proposed missing ray is the positive real axis. If the support misses that ray except possibly at zero, then
\[
                   \int \sqrt{1-\lambda w}\,d\mu(w)=1
                  \qquad (0\le\lambda<\infty),
\]
using the principal square root. The identity follows near zero by the convergent power series and the vanished moments. It continues along the positive axis since for each finite \(\lambda\ge0\), the image of the compact support misses the closed branch cut \((-\infty,0]\). Dividing by \(\sqrt\lambda\) and sending \(\lambda\to\infty\) gives \(\int\sqrt{-w}\,d\mu(w)=0\), impossible since the real part is strictly positive except at zero. This proves the lemma.

The proposed finite-frequency proof also works. Take a rational basis of the frequencies and rescale to clear denominators. The integer exponent vectors lie in a common open positive half-space since their scalar products with the basis vector are the original positive frequencies. A rational approximation to that vector and clearing denominators gives a single integer direction with strictly positive exponents. Kronecker density puts the image of that circle in the cluster set. The resulting polynomial has positive coefficients and zero constant term, so the open image of the unit disk contains a disk about zero and is bounded. Its boundary meets each ray away from zero and lies in the image of the unit circle by compactness and openness.

## Other cases

When every finite singularity of \(\omega\) is a pole, the no-hit argument is shorter. At a first singular hit \(u_{j-1}\ne0\), and \(|u_j|\) is unbounded along the punctured line. This contradicts the escape threshold. It covers in particular every finite-support positive-spacing law and rational transforms regular at infinity. The ray lemma requires a nontrivial second moment in the limit for Fourier values. It does not by itself treat purely continuous laws with an essential singularity at zero.


## Independent check of the subharmonic alternative

In the manuscript, regularity and the uniform escape threshold on the line give a bound for \(s_j\) there even if \(u_j\) is small. Multiplying the estimate for \(s_j/u_j\) by \(|u_j|\) suffices, and no zero of \(u_j\) remains. The functions extended by zero vanish locally around each line point for each fixed index because the constant in the logarithm is strictly larger than the uniform bound. Montel's theorem gives the claimed uniform bound on the subfamily where \(|v|\le1\) somewhere on the closed disk of radius \(3/4\), by passing to a limit of the corresponding points. An isolated pole would contradict Hurwitz for the reciprocals. On the other subfamily the Harnack factor is \((3/4+1/2)/(3/4-1/2)=5\). The resulting power bound in the distance to the line gives the stated small-power integral estimate. The supremum iteration is valid for each finite index by continuity on the full closed disk. Dominated convergence on the crossing disk then contradicts the area submean inequality, since the center is strictly below the segment and a positive fraction of the area is above it.

For laws without atoms a separate extension uses translated Laplace transforms, a Poisson integral and the great Picard theorem. The power of two in the general decay hypothesis there comes from taking the square of a positive harmonic lower bound of order \(1/y\). It is not asserted to be necessary.
