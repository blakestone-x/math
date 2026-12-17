# Every skew eight-dimensional box loses to the ball at every volume share

17 December 2026. If \(P\) is an eight-dimensional parallelotope and \(B\) is its equal-volume ball, then for every \(0<c<1\) the relative perimeter profiles satisfy
\[
 I_P(c)<\tfrac{999}{1000}I_B(c).
\]
This strengthens the dimension-three-through-seven comparison in batch 3541 by a new angle–projection tradeoff. The key fact is that if all projected cones have relatively large solid angle, then the inverse Gram matrix is quantitatively far from singular. No dimension-nine assertion, minimizer classification, or historical priority is claimed.

## 1. Homogeneous corner and projection bounds

Normalize volume to one, take \(c\le1/2\), and write \(C_k=k^k\omega_k/2^k\), where \(\omega_k\) is the unit \(k\)-ball volume. For a \(k\)-parallelotope of volume one whose smallest signed vertex cone has spherical fraction \(a\,2^{-k}\), the corner-sector argument gives \(I(c)^k\le a C_k c^{k-1}\). Indeed a small truncated radial sector is exactly admissible at that vertex, and concavity of \(I^{k/(k-1)}\) from zero propagates its upper tangent bound. This is the same profile concavity input as batch 3541, with the actual angle instead of its average.

Let \(d=8\), and let \(L\ge1\) be the longest edge length. Take sections by planes orthogonal to a longest edge. each projected point contributes at most one intersection with a fixed transverse plane, so every such section area is at most the projection volume \(1/L\). Axial superlevel volumes vary continuously from one to zero, so \(I_P(c)\le1/L\).

Keep \(k\) edges and project orthogonally along the span of the other \(d-k\). If \(D\) is the volume of the removed-edge parallelotope (and \(D=1\) when \(k=d\)), the projected parallelotope has volume \(1/D\), and an admissible projected fence lifts to a full fence of perimeter \(D\) times its projected perimeter. Indeed the lift is the full union of fibers over the projected competitor; fibers over an interface generally shear with the projected point, but the shear is in the span of the fibers and adds only tangential components to the \(d-1\)-Jacobians. Equivalently the determinant-one block triangular shear cofactor fixes normals perpendicular to the fiber span. Hence
\[
 I_P(c)^k\le D\,a\,C_k\,c^{k-1}.
\tag{1}
\]
Always \(a\le1\) and \(D\le L^{d-k}\).

## 2. An angle–projection tradeoff

Let \(G\) be the Gram matrix of the original edge basis, \(Q=G^{-1}\), and \(R_{ij}=Q_{ij}/\sqrt{Q_{ii}Q_{jj}}\) its normalized inverse correlation matrix. For any retained index set \(S\), the projected Gram matrix is the corresponding Schur complement of the removed block of \(G\); its inverse is \(Q_{SS}\). The spherical fraction of a signed cone of the projected parallelotope is the associated sign-pattern probability of a Gaussian with correlation \(R_{SS}\). To see this, express an isotropic Gaussian in coordinates in the projected edge basis; its covariance is the inverse projected Gram matrix, and radial normalization gives uniform direction.

Fix a putative threshold \(h>0\) and suppose \(I_P(c)\ge h\). Then \(L\le1/h\), and each \(k\)-edge projected cone has probability at least \(2^{-k}m\) where
\[
 m=\frac{h^d}{C_k c^{k-1}}.
\]
This follows from (1) and \(D\le h^{-(d-k)}\). If \(m>1\), a contradiction already follows. More generally one may replace \(m\) by any lower bound in \([0,1]\). The same bound is required for every \(k\)-subset, not only the one containing an extremal pair.

Let \(M\) be the second-moment matrix of the vector of signs of a centered Gaussian of correlation \(R\). Each \(k\)-principal block satisfies \(M_{SS}\succeq mI\), by subtracting \(m\) times the uniform sign law on that block. Averaging the resulting padded quadratic forms counts a diagonal term in \(\binom{d-1}{k-1}\) sets and an off-diagonal term in \(\binom{d-2}{k-2}\) sets. Since \(M_{ii}=1\), this yields
\[
 M\succeq\left[1-\frac{d-1}{k-1}(1-m)\right]I .
\]
Also \(|M_{ij}|\le1-m\) for each pair, by using its joint sign expectation in one such block. For \(i\ne j\), \(M_{ij}=2\arcsin(R_{ij})/\pi\). This bivariate identity follows by expressing the variables as the projections of a standard isotropic planar Gaussian onto unit axes with dot product \(R_{ij}\); the signs disagree on angular fraction \(\arccos(R_{ij})/\pi\). Put \(t=(\pi/2)(1-m)\). Then
\[
 R=I+\tfrac{\pi}{2}(M-I)-E,\quad E_{ii}=0,\quad
 |E_{ij}|\le t^3/6.
\]
Indeed \(R_{ij}=\sin(\pi M_{ij}/2)\), and \(|u-\sin u|\le |u|^3/6\) by integrating \(1-\cos u\le u^2/2\). The row-sum bound on the symmetric error yields
\[
 R\succeq\lambda I,\qquad
 \lambda=1-\frac{(d-1)t}{k-1}-\frac{(d-1)t^3}{6}.
\tag{2}
\]

If \(\lambda>0\), write \(\ell_i=\sqrt{G_{ii}}\). From \(\det Q=1\) and \(G_{ii}=(R^{-1})_{ii}/Q_{ii}\),
\[
 \prod_i\ell_i^2=\det R\prod_i(R^{-1})_{ii}\le\lambda^{-d}.
\]
Here \(\det R\le1\) by Hadamard. The product of the \(d-j\) shortest lengths is at most the geometric mean of all lengths raised to \(d-j\), by sorting their logarithms. Delete those edges; their fiber volume is at most \(\lambda^{-(d-j)/2}\). A second use of (1) now gives the contradiction to \(I_P(c)\ge h\) whenever
\[
 (C_j c^{j-1})^2<h^{2j}\lambda^{d-j}\quad(2\le j<d).
\tag{3}
\]
This necessary condition for failure is dimension-free; the certified dimension range here is not.

## 3. Exact cap comparison

For a unit-radius Euclidean eight-ball, use the sharp orthogonal-cap profile as in batch 3541. Write \(x=(1-q^2)/(1+q^2)\), \(z=2q/(1+q^2)\), \(r=z/x\) with \(q\in(0,1)\). The rim level in host coordinates is \(x\); the interface radius is \(r\), and its normalized polar rim level is \(z\). Integrate the two axial tips for the region's volume, and integrate the spherical interface for its area. With \(H(u)=\int_u^1(1-s^2)^{7/2}ds\) and \(J(u)=\int_u^1(1-s^2)^{5/2}ds\), the resulting share \(c(q)\) and perimeter \(b(q)\) in a ball normalized to volume one are
\[
 c(q)=\frac{128}{35\pi}[H(x)+r^8 H(z)],
 \qquad b(q)^8=(16/15)^8 24^7\pi^{-4}r^{56}J(z)^8 .
\tag{4}
\]
The sharp classification is the classical ball theorem already cited in batch 3541. The shares increase strictly with \(q\), since the defining spheres centered at distance \(\sqrt{1+r^2}\) move less than their radii increase. The sharp profile increases up to half share by symmetry and profile-power concavity.

The attached exact checker specifies increasing rational anchors \(q_i\) with strict rational upper shares \(U_i>c(q_i)\) and lower perimeters \(V_i<b(q_i)\). On the first interval, \(C_8 U_1^7<(\rho V_1)^8\), where \(\rho=999/1000\). By concavity of \(I_B^{8/7}\), this proves the required ratio from zero to the first anchor by comparing to the native cone upper bound. On each subsequent anchor interval take \(c\le U_i\) and \(h=\rho V_{i-1}\). If \(C_k U_i^{k-1}<h^8\), the preceding immediate contradiction applies. Otherwise the checker substitutes an upper bound for \(C_k\) and \(\pi\) and a lower bound \(m\) as above into (2), and verifies strict positivity and (3), using \(U_i\) again. This proves \(I_P(c)<h<\rho I_B(c)\). Beyond the last anchor, \(\rho V_{\rm last}>1\) and the universal section bound \(I_P(c)\le1\) applies. Symmetry under complements concludes.

For exact integration of (4), all signs of errors are tracked. For \(f(s)=(1-s^2)^{e/2}\), \(e=5,7\), differentiating twice on \([0,1]\) gives \(|f''|\le e+e(e-2)\le42\). For \(N\) panels the midpoint error on \([u,1]\) is at most \(42(1-u)^3/(24N^2)\). A panel value at rational \(s\) is enclosed between \(W/T\) and \((W+1)/T\) where \(W=\lfloor\sqrt{\lfloor T^2(1-s^2)^e\rfloor}\rfloor\); the code uses integers throughout. The checker also verifies the \(\pi\) bracket via Machin's identity and alternating arctangent sums. The exact coefficients in (1) for \(k=2,\ldots,8\) are \(\pi,\;9\pi/2,\;8\pi^2,\;625\pi^2/12,\;243\pi^3/2,\;823543\pi^3/840,\;65536\pi^4/24\). No floating-point decisions are needed.

Run the standalone certificate with \`node verify-dim8.js\`.
