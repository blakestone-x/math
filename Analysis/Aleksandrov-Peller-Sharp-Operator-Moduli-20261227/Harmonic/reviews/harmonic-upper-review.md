# Harmonic extension upper bounds, independent mathematical audit

**Verdict.** Both proposed upper bounds pass. I obtain the stronger finite rectangular quasicommutator result with both normal and adjoint defects. The estimates work for complex-valued boundary data. I give a proof below, including points where an extra logarithm or a chart singularity could otherwise enter. I evaluated the proposed argument as communicated, without a final TeX source.

Assume the operator Lipschitz seminorm of \(f:\mathbb T\to\mathbb C\) is at most one, subtract \(f(1)\), and put \(u=P f\). For \(0<h<2^{-8}\), set \(L=\lceil\log_2(1/h)\rceil\). For normal contractions \(A,B\), possibly on different spaces, and any contraction \(X\), assume
\[
 \|AX-XB\|,\ \|A^*X-XB^*\|\le h.
\]
Then \(\|u(A)X-Xu(B)\|\lesssim hL/\log(2+L)\). If \(u\) is also scalar Lipschitz with constant one the bound improves to \(C h\log(2+L)\). Larger \(h\le1\) are trivial with \(1+L\) in place of \(L\). All the arguments below hold with arbitrary spectral multiplicities.

## Circle divided differences and an extraction inequality

If \(U,V\) are unitaries, the two defects have equal norm by left and right unitary multiplication. Apply the operator Lipschitz estimate to \(U\oplus V\) and its conjugate by the exponential of the skew block matrix with entries \(X,-X^*\). Dividing by the real exponential parameter and passing to zero gives \(\|f(U)X-Xf(V)\|\le\|UX-XV\|\) by taking just one off-diagonal output block. Hence on disjoint finite spectra the Schur norm of the divided difference is at most one. On overlapping spectra one may set the matched entries to zero at cost two, since erasing the matched rectangles is identity minus an orthogonal block pinching. This derivation does not require real-valued \(f\).

Fix \(\zeta\) on the circle, let \(s_i=2^{-i}\), and define for \(i\ge0\)
\[
 \Delta_i(\zeta)=\max_{s_i/2\le x\le s_i}
 |f(\zeta e^{ix})+f(\zeta e^{-ix})-2f(\zeta)|/x.
\]
The decreasing rearrangement of this sequence is bounded by \(C/\log(1+n)\) at rank \(n\ge1\), uniformly in the center. To see this, take any \(n\) samples on different scales exceeding \(\lambda\). Select one parity of scales and one of six angle sectors for the complex second differences, retaining \(N\ge n/12\) samples. Order the selected \(x_i\) decreasingly, so \(x_j/x_i\le 2^{-(j-i)}\) for \(i<j\). Write
\[
 a_i=(f(\zeta e^{ix_i})-f(\zeta))/x_i,\quad
 b_i=(f(\zeta)-f(\zeta e^{-ix_i}))/x_i,\quad
 \delta_i=a_i-b_i.
\]
Both slopes are bounded by one. After rotation every \(\Re\delta_i\gtrsim\lambda\). The kernel
\[
 D_{ij}=(x_i a_i+x_j b_j)/(x_i+x_j)
\]
has Schur norm at most one by multiplying a circle divided difference on disjoint arcs by
\(i\zeta\int_0^1 e^{ivx_i}e^{-i(1-v)x_j}\,dv\).
For \(H_{ij}=1/(j-i)\) off the diagonal, zero on it, \(\|H\|\le\pi\) by compression of convolution with the Fourier coefficients of a sawtooth. Pair \(D\circ H\) against the normalized constant vector. Opposite entries subtract as
\[
 D_{ij}-D_{ji}=\frac{x_i\delta_i-x_j\delta_j}{x_i+x_j}
 =\delta_i+O(2^{-(j-i)})\qquad (i<j).
\]
The real part yields \(c\lambda\log N-O(1)\le\pi\) when \(N\ge2\). Small \(n\) follow by the scalar Lipschitz bound. In particular for \(p=1,2\) the sum of the \(p\)-th powers on any \(M\) scales is at most \(C M/\log^p(2+M)\), by splitting the decreasing majorant at \(\sqrt M\).

## Poisson estimates

Write \(f_t=P_{1-t}f\), \(a_t=(f_t-f)/t\), \(A_i=a_{s_i}\), \(A_{-1}=0\). With normalized angular measure, the kernel is
\[
 P_{1-t}(x)=t(2-t)/D,\qquad
 D=t^2+2(1-t)(1-\cos x)\asymp t^2+x^2\quad (0<t\le1,\ |x|\le\pi).
\]
Evenness lets us use half the second difference instead of the increment. For \(s_i/2<t\le s_i\) we obtain at each \(\zeta\)
\[
 |a_t|\lesssim 1+\sum_{j\le i}\Delta_j,
 \qquad
 t|\partial_t a_t|\lesssim s_i(1+i)+
 \sum_{j\ge0}2^{-2|i-j|}\Delta_j.
\]
Indeed \(|\partial_t(P_{1-t}/t)|\lesssim (t^2+x^2)^{-1}+t(t^2+x^2)^{-2}\). Integrating the first term times \(t\) and the absolute increments costs \(O(t(1+i))\). The second gives \(O(t^2s_j^2/(t^2+s_j^2)^2)\Delta_j\) on band \(j\). Angles larger than one are harmless. The same argument without differentiating gives the first estimate, bounding the tail by a geometric series. Consequently
\[
 |a_t-A_i|\lesssim1,\quad
 \sup_\zeta\sum_{i=0}^L |A_i(\zeta)-A_{i-1}(\zeta)|^2
 \lesssim L/\log^2(2+L),\quad
 \|\partial_t f_t\|_\infty\lesssim (1+i)/\log(2+i).
\]
For the square bound integrate in \(dt/t\) on each band and use the discrete convolution inequality on the first \(L+1\) bands. Terms from \(j>L\) have uniformly bounded squared sum by geometric decay, and \(A_0=O(1)\). This is a pointwise-in-center square bound, which is the needed ordering of the norms. The last bound follows from \(f_t=f+t a_t\).

For \(k=2,3\), the identity \(P_{1-t}(x)=\Re[(1+(1-t)e^{ix})/(1-(1-t)e^{ix})]\) gives \(|\partial_t^k P_{1-t}|\lesssim_k(t^2+x^2)^{-(k+1)/2}\). Subtraction of \(f(\zeta)\) and absolute integration yield \(\|\partial_t^k f_t\|_\infty\lesssim_k t^{1-k}\). Also \(\|\partial_t f_t\|_{\rm OL(\mathbb T)}\lesssim1/t\) by integrating rotations against the derivative of the kernel in absolute value. In particular \(\|f_t\|_{\rm OL(\mathbb T)}\le1\) and \(\|A_i\|_{\rm OL(\mathbb T)}\le2/s_i\).

Replace both operators by \((1-h)\) times the given operators. This costs \(O(hL/\log(2+L))\) by integrating the radial derivative over any interval of length at most \(h\), using the dyadic estimate also on all smaller scales. Under the additional scalar Lipschitz assumption the cost is \(O(h)\). Thus we can work at depths \(t\ge h\).

## Annulus Schur decomposition

Use \(z=(1-t)\zeta,\ w=(1-r)\eta\), \(h\le t,r\le3/4\). Label the dyadic bands of \(t,r\) by \(i,j\) as above, \(0\le i,j\le L\). We construct
\[
 u(z)-u(w)=S(z,w)(\zeta-\eta)+R(z,w)(t-r)
\]
with both Schur norms \(O(L/\log(2+L))\), or \(O(\log(2+L))\) under the extra scalar Lipschitz hypothesis. On every fixed block offset \(i-j\), uniform block Schur bounds combine without loss since the domains and ranges are separately orthogonal. The triangular mask on \(L+1\) block labels costs \(O(\log(2+L))\) by integration against the one-sided Dirichlet kernel, applying phases to the blocks. In particular the full mask minus any three offsets has absolute constant cost.

**Comparable bands**, \(|i-j|\le1\). Split
\[
 f_t(\zeta)-f_r(\eta)=f_t(\zeta)-f_t(\eta)+f_t(\eta)-f_r(\eta).
\]
In the first term use angular divided differences. The parameter \(t\) depends on the row, so one needs more than a bound separately for each \(t\). Start at \(s_i/2\) and integrate the divided differences of \(\partial_\tau f_\tau\) against the indicator of \(\tau\le t\) in each row, costing \(O(1)\) by the OL derivative estimate. For the second term divide by \(t-r\) using the integrated derivative at \(\tau=v t+(1-v)r\), \(0\le v\le1\). On a fixed band, \(\tau/s_i\in[1/4,2]\). Smoothly cut off the function of \(\tau/s_i\) equal to \(\partial_\tau f_\tau(\eta)\), keeping it unchanged on the required interval. To stay inside the Poisson parameter range, also cut off in \(\tau\) by a fixed function equal to one through \(3/4\) and zero past \(7/8\). On a fixed large periodic interval all its Fourier coefficients are bounded by
\[
 C M/(1+n^2),\qquad M=L/\log(2+L)
\]
using the two rescaled derivative bounds above. Under the extra scalar bound one can take \(M=1\). For each Fourier frequency the exponential splits between row \(t\) and column \(r\), while the coefficient itself depends only on column \(\eta\). Sum absolutely and integrate \(v\) to conclude. This also defines a bounded extension to \(t=r\).

**Distant bands**, \(|i-j|\ge2\). The leading \(f(\zeta)-f(\eta)\) costs \(O(1)\) in the angular part by the circle estimate and removal of the comparable offsets. On a fixed offset \(j-i=l\ge2\), \(r/(t-r)\) is a Schur multiplier of norm at most \(C2^{-l}\). Expand as \(\sum_{n\ge1}(r/t)^n\) on each block, using \(r/t\le2^{1-l}\) and separate powers. The reverse orientation has the same estimate for \(t/(t-r)\).

First suppose \(u\) is scalar Lipschitz. The quotient of \(t a_t(\zeta)-r a_r(\eta)\) by \(t-r\) equals the coefficient on the larger-depth side plus a geometric correction of the type just described, times the difference of the two coefficients. Each coefficient is bounded by one. The two main terms are row or column functions times triangular masks, hence cost \(O(\log(2+L))\) including removal of the first offset. Geometric corrections sum absolutely.

Without that extra hypothesis, use \(a_t=A_i+O(1)\) and \(a_r=A_j+O(1)\). The two bounded errors cost \(O(\log(2+L))\) by the preceding triangular argument. Keep the common leading radial coefficient
\[
 A_{\min(i,j)}(\zeta)=\sum_{0\le k\le L}
 \mathbf1_{\{k\le i\}}(A_k-A_{k-1})(\zeta)\mathbf1_{\{k\le j\}}.
\]
Its Schur norm is bounded by \(\sqrt{L+1}\) times the supremum of the square function, by the row/column Hilbert factorization or operator Cauchy–Schwarz. Thus its cost is \(O(L/\log(2+L))\). It is important to use the same side \(\zeta\) on both orientations, combine them first and remove the three comparable offsets only afterwards. A triangular projection on this whole coefficient would lose a logarithm.

For \(i<j-1\) the residual quotient is \(r(A_i(\zeta)-A_j(\eta))/(t-r)\). Its Schur norm is bounded by \(C2^{-|i-j|}L/\log(2+L)\) at each offset. For \(i>j+1\) use the exact identity
\[
 t A_i(\zeta)-r A_j(\eta)=(t-r)A_j(\zeta)
 +t(A_i(\zeta)-A_j(\zeta))+r(A_j(\zeta)-A_j(\eta)).
\]
The middle term gives the same geometric bound. The last term goes into \(S\) by angular division. For each fixed \(j\) the mask \(i>j+1\) is a row restriction, \(r\le s_j\) a column factor, and the circle OL cost is \(O(1/s_j)\). Each whole column band therefore costs \(O(1)\). Summing costs \(O(\sqrt{L+1})\) by Cauchy–Schwarz on the orthogonal initial projections. Indeed, if \(Y_j\) is the resulting output on a unit-norm input and \(P_j\) the initial projection, \(\|\sum Y_j v\|\le C\sum\|P_j v\|\le C\sqrt{L+1}\|v\|\). All costs fit the claimed order.

## From coordinates to arbitrary normal contractions

Use finite spectral approximants first. Cut each spectrum into radii \(<1/4,\ [1/4,1/2],\ >1/2\). Compress \(X\) to one of the nine pairs, inheriting the two defect bounds. On the annulus, write \(D=|A|,E=|B|\) with \(D,E\ge1/4\). We have \(\|D^2 X-X E^2\|\le2h\), and
\[
 DX-XE=\int_0^\infty e^{-sD}(D^2 X-X E^2)e^{-sE}\,ds.
\]
Thus both the radial defect and the angular defect for \(AD^{-1},BE^{-1}\) cost \(O(h)\). Applying the Schur decomposition to these defects gives the asserted bound there. If both radii are at most \(1/2\), expand the harmonic series of \(u\) in positive powers of \(z,\bar z\). Its coefficients are absolutely bounded since \(f(1)=0\) and \(f\) is scalar Lipschitz. The two defects and summability of \(n2^{1-n}\) give cost \(O(h)\). If one radius is below \(1/4\) and the other above \(1/2\), the squared-radius gap gives \(\|X\|\lesssim h\) by the same exponential integral with a difference rather than a sum of generators, or a geometric series. Boundedness of \(u\) finishes that case. Sum the nine pairs.

Arbitrary normal contractions follow by finite spectral rounding, with defects at most \(h+o(1)\), and norm continuity of the fixed continuous functional calculus under such rounding. Taking \(X=I\) proves the ordinary modulus. This proof does not require a universal commutator estimate for general normal operators with just one of the two defects.

## Points to retain in a condensed account

* A complex-valued second difference requires a common sector before the Hilbert test.
* The row-dependent angular divided difference on comparable bands needs the integrated derivative. The column-dependent radial divided difference needs uniform Fourier coefficient summability.
* Boundary and center can both be handled without a singular chart by the shrink and the squared-radius gap.
* The favorable square-function cost depends on the full two-sided minimum coefficient. The angular repair is paid separately.


## Check against the manuscript

I subsequently read Harmonic/scales.tex and Harmonic/upper.tex, including the finite Schatten refinements. I found no defect. Their reciprocal sum factorization is the Schur form of the Sylvester equation used above. The center cutoff uses the subtraction of a constant explicitly made in scales.tex. I checked Caspers–Sukochev–Zanin arXiv:1703.03089, Theorem 1.2 and (2.7), against the citation. The individual coordinate kernels do have the asserted weak type, with the zero diagonal prescribed exactly. Cross-list compressions hold by embedding a rectangular input in one off-diagonal corner and using the direct sum of the two commuting tuples. The singular-value distribution calculation costs \(q2^q(C/(q-1)+1/(2-q))\) on the \(q\)-th power, so the claimed cap follows on \(1<q\le3/2\) and by interpolation and duality elsewhere. The two coordinates have Schatten defects at most the complex input defect by contractivity of real and imaginary parts of an operator. Shrinking costs \(N^{1/p}\) times the uniform scalar error even for noncommuting inputs since each matrix is compared only to its own dilation in this step.

The separate HarmonicBV.lean checks the numerical finite-variation obstruction in Harmonic/cauchy.tex, including a conditional Bochner integral result. Its input hypotheses include the numerical sampling approximation, integrability and a sampled pole-weight representation. Deriving those inputs from the original analytic measure condition remains outside the formalization.
