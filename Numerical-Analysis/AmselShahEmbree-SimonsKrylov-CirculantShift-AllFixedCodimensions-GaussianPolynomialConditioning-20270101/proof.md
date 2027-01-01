# Polynomial conditioning of Gaussian Krylov compressions of a cyclic shift at every fixed codimension

## Statement and scope

Fix an integer \(r\ge1\). Let \(U\) be the real cyclic permutation matrix of order \(n>r\). Independently of \(U\), choose \(b\) standard real Gaussian, or standard circular complex Gaussian (variance one per complex coordinate). Compress \(U\) orthogonally to
\[
K=\operatorname{span}\{b,Ub,\dots,U^{n-r-1}b\}.
\]
The dimension is almost surely \(n-r\). Write \(H=Q^*UQ\) for any orthonormal basis \(Q\) of \(K\).

**Theorem.** For each fixed \(r\) and \(A>0\) there is a finite \(C=C(r,A)\) such that, for sufficiently large \(n\), with probability at least \(1-n^{-A}\), \(H\) has simple eigenvalues, each pair of distinct eigenvalues is separated by at least \(n^{-C}\), and it has a right eigenbasis \(V\) of unit columns with
\[
\|V\|_2\|V^{-1}\|_2\le n^C.
\]
This is an exact-arithmetic statement for the distribution just specified. Neither uniformity in growing \(r\), expectations of condition numbers, nor an arbitrary Krylov dimension is asserted.

The motivation is the random Krylov conditioning question in the Simons workshop report, arXiv:2602.05394v2, §3.3, Problem 3.5, scribed by Rikhav Shah and Mark Embree (https://arxiv.org/html/2602.05394v2). The same project has treated two steps and separately codimension one; this argument covers every fixed codimension, real and complex, by reducing the higher-dimensional secular determinant to one scalar rational function. The new ingredient is simultaneous interpolation of the low Fourier moments and two secular values.

Throughout, constants and powers in polynomial estimates may depend on \(r,A\), not on \(n\). A bound described as polynomial means \(Cn^C\) for some such finite constant. Constants can be enlarged to absorb fixed multiplicative factors for large \(n\).

## 1. The orthogonal complement and a scalar secular equation

Diagonalize \(U\) by the unitary Fourier matrix, writing its poles as \(\lambda_j=e^{2\pi i j/n}\), \(0\le j<n\), and use \(b_j\) for Fourier coordinates. They are almost surely nonzero. In the complex model they are independent standard circular Gaussians. In the real model the nonreal conjugate pairs have independent circular representatives, with the one or two real Fourier coordinates independent real standard Gaussians.

The Vandermonde matrix on the distinct \(\lambda_j\) shows that the Krylov vectors have the stated rank. Put \(a_j=|b_j|^{-2}\) and let the columns of \(X\) be
\[
X_{j\ell}=\lambda_j^{\ell-r}/\bar b_j,\qquad 0\le\ell<r.
\]
Indeed their inner products against the \(k\)-th Krylov vector are sums of \(\lambda_j^{r-\ell+k}\), which vanish for \(0\le k<n-r\). Their independent columns therefore span \(K^\perp\).

Write
\[
G=X^*X,\qquad M(z)=X^*(zI-U)^{-1}X,\qquad
S(z)=\sum_j\frac{a_j}{z-\lambda_j},\quad m_l=\sum_j a_j\lambda_j^l.
\]
Using the orthonormal basis \([Q,XG^{-1/2}]\), the complementary principal-minor identity for an inverse gives
\[
\det(zI-H)=\det(zI-U)\det M(z)/\det G. \tag{1}
\]
The identity holds initially off both spectra and then rationally everywhere. Here \(G_{pq}=m_{q-p}\) and \(M_{pq}(z)=\sum a_j\lambda_j^{q-p}/(z-\lambda_j)\).

Let \(q(\lambda)=\lambda^{r-1}+\sum_{l=0}^{r-2}c_l\lambda^l\) be the monic polynomial orthogonal to all smaller degrees for the discrete measure \(\sum a_j\delta_{\lambda_j}\); for \(r=1\), take \(q=1\). Its coefficients are smoothly determined by the low moments \(m_0,\dots,m_{r-1}\) and their conjugates: the Gram matrix of smaller degrees is positive definite. Define
\[
F(z)=\sum_j \frac{a_j\overline{q(\lambda_j)}}{z-\lambda_j}.
\]
In \(M(z)\), replace its polynomial column basis \(1,\lambda,\dots,\lambda^{r-1}\) by \(1,(\lambda-z),(\lambda-z)\lambda,\dots,(\lambda-z)\lambda^{r-2}\). The change is triangular of determinant one. The last columns are \(-G[:,0:r-1]\), where the range denotes indices \(0,\dots,r-2\). Replace the last row by its combination with earlier rows with coefficients \(\bar c_l\) (last coefficient one), giving zeros in these last columns and entry \(F(z)\) in the first column. Expanding shows
\[
\det M(z)=\det G_{r-1} F(z), \tag{2}
\]
where \(G_{r-1}\) is the leading principal matrix of size \(r-1\) and its empty determinant is one. The two signs \((-1)^{r-1}\) cancel. Thus eigenvalues inside the unit disk are precisely the zeros of \(F\), with multiplicities.

All roots \(\xi\) of \(q\) lie strictly inside the unit disk. If \(q(\lambda)=(\lambda-\xi)h(\lambda)\), orthogonality to \(h\) expresses \(\xi\) as the weighted mean of the \(\lambda_j\) with weights \(a_j|h(\lambda_j)|^2\). At least two distinct nodes have positive weight because \(n>r\) and \(\deg h=r-2\). Strict convexity of the disk proves the assertion. Consequently the coefficients of \(q\) have absolute sum at most \(2^{r-1}\), and
\[
q^\star(z)=z^{r-1}\overline{q(1/\bar z)}
=\prod_\xi(1-\bar\xi z),\qquad |q^\star(z)|\ge(1-|z|)^{r-1}. \tag{3}
\]
All coefficients of \(q\) are real in the real Gaussian model, since the moment Gram matrix is real by conjugate symmetry.

## 2. High-probability polynomial margins

Choose a fixed \(B>2(A+5)\). With failure probability \(o(n^{-A})\),
\[
E=\{n^{-B}\le a_j\le n^B\ \text{for all }j\}. \tag{4}
\]
For circular Gaussian, \(|b_j|^2\) is exponential, hence the upper tail of \(a_j\) is at most \(n^{-B}\) and the lower tail exponentially small. For real axes the upper tail is \(O(n^{-B/2})\) and the lower tail exponentially small. A union bound suffices. On \(E\), Fourier orthogonality gives
\[
n^{1-B}I\le G\le n^{1+B}I,\qquad T=\sum_j a_j\le n^{B+1}. \tag{5}
\]
The same applies to all leading Gram submatrices.

A Ritz eigenvalue satisfies \(|z|<1\). Equality in projection contraction would force its normalized lifted vector \(x\in K\) to be a coordinate eigenvector of \(U\), incompatible with its orthogonality to the nonzero first-column entries of \(X\). More quantitatively, if \(P\) projects onto \(K\), \(PUx=zx\) and \(\|x\|=1\), then \(\varepsilon=\|(U-z)x\|=\sqrt{1-|z|^2}\). At least one pole is within \(\varepsilon\); if \(\varepsilon<1/n\), all other poles are at distance at least \(2/n\) by the spacing \(2\sin(\pi/n)\ge4/n\). Thus \(\|x_{\ne j}\|\le n\varepsilon/2\) and \(|x_j|\ge1/2\). The normalized first column \(v\) of \(X\) satisfies \(|v_j|\ge n^{-B-1/2}\) on \(E\); orthogonality gives \(|v_jx_j|\le\|x_{\ne j}\|\). In particular \(\varepsilon\ge n^{-B-3/2}\). When \(\varepsilon\ge1/n\) the latter bound also holds. Set \(\eta=n^{-2B-4}\). Every root lies in \(|z|\le1-\eta/2\) for large \(n\). On the larger disk
\[
D=\{|z|\le1-\eta/4\}
\]
all pole distances are at least \(\eta/4\), and (3) gives \(|q^\star|\ge(\eta/4)^{r-1}\). The coefficient sum and (5) bound \(F,F',F''\) there by a deterministic polynomial \(L\ge1\), on \(E\).

We also exclude a polynomially small neighborhood of zero. The low moments are the real vector \(\mathbf m=(m_0,\Re m_1,\Im m_1,\dots,\Re m_{r-1},\Im m_{r-1})\) in the complex model, or \((m_0,\dots,m_{r-1})\) in the real model. The joint density of these and the next moment (\(\Re m_r,\Im m_r\) or \(m_r\)) is uniformly bounded by a constant depending only on \(r\). To see this, select \(2r+1\) asymptotically equally spaced poles in the complex model: their matrix for real trigonometric polynomials of degree \(r\) has determinant bounded away from zero by the Vandermonde identity and continuity. In the real model choose \(r+1\) pair representatives with cosine coordinates near distinct fixed points in \((-1,1)\); the Chebyshev polynomial evaluation matrix is invertible uniformly. Condition all other independent weights, including the real axes in the latter model. The selected inverse-exponential density \(a^{-2}e^{-1/a}\) on \(a>0\) is bounded, so the linear image has a bounded joint density. Removing conditioning preserves the bound.

Now
\[
F(0)=-m_{-r}-\sum_{l=0}^{r-2}\bar c_l m_{-l-1}. \tag{6}
\]
The second term depends only on \(\mathbf m\). On \(E\), all its low moment coordinates lie in \([-T,T]\subset[-n^{B+1},n^{B+1}]\). Integrating the joint density just established, the probability of \(E\) and \(|F(0)|\le d\) is bounded by a polynomial times \(d^2\) in the complex model or \(d\) in the real model, for \(0<d\le1\). This is an unconditional density integration over the low moment coordinates, not an assertion that selected weights remain independent conditional on those moments. For a zero within \(|z|\le\zeta\le1/2\), the segment estimate gives \(|F(0)|\le L\zeta\). Choosing \(\zeta=n^{-C_0}\) with \(C_0\) sufficiently large therefore excludes all such zeros on \(E\) with additional failure \(o(n^{-A})\).

## 3. Moment augmentation of secular values

For \(z\ne0\), iteration gives
\[
\sum_j\frac{a_j\lambda_j^{-l}}{z-\lambda_j}
=z^{-l}S(z)+\sum_{u=1}^l z^{-(l-u+1)}m_{-u}.
\]
Multiplying the defining formula for \(F\) by \(z^{r-1}\) consequently yields
\[
z^{r-1}F(z)=q^\star(z)S(z)+P(z;\mathbf m), \tag{7}
\]
where \(P\) is a polynomial in \(z\) determined entirely by the low moments and \(q\). Define the moment-dependent center \(s_0=-P/q^\star\). If \(|F|,|F'|\le d\) at a point of \(D\), (3) and (7) imply
\[
|S-s_0|+|S'-s_1|\le n^{C_1}d,\qquad
s_1=-\big((q^\star)'s_0+P'\big)/q^\star. \tag{8}
\]
Indeed differentiation yields \((r-1)z^{r-2}F+z^{r-1}F'\) on the left and the product rule on the right; the expression when \(r=1\) simply omits the first term. Coefficients of \(q^\star\) and its derivative are bounded by constants, and the denominator is bounded below by a power of \(\eta\). The center is real at real \(z\) in the real model. We only use the centers for low moments attainable on \(E\), where the Gram matrix is invertible. Elsewhere centers may be defined arbitrarily.

### 3.1 Complex Gaussian joint density

Uniformly for \(z\in D\), \(|z|\ge\zeta/2\), the joint real vector
\[
(\mathbf m,\Re S,\Im S,\Re S',\Im S')
\]
has density bounded by a polynomial in \(n\).

Proof: choose \(2r+3\) poles with angles approaching distinct equally spaced prescribed angles. A unit real linear functional on this vector has coefficients in
\[
f(\lambda)=\sum_{l=-(r-1)}^{r-1}d_l\lambda^l+
\Re\left(\frac{\alpha}{z-\lambda}+\frac{\beta}{(z-\lambda)^2}\right),\qquad
d_{-l}=\bar d_l.
\]
The sign of \(\beta\) accounts for differentiation; this change and the representation of real imaginary coordinates have fixed norm comparability. Let \(u\) be the maximum of \(|f|\) at the selected poles. On the circle the conjugate of \((z-\lambda)^{-1}\) is \(\lambda/(\bar z\lambda-1)\). Hence
\[
R(\lambda)=\lambda^{r-1}(z-\lambda)^2(\bar z\lambda-1)^2 f(\lambda)
\]
extends to a polynomial in \(\lambda\) of degree at most \(2r+2\). Its values at selected poles have modulus at most \(16u\). Since the nodes remain separated, ordinary Lagrange interpolation bounds every coefficient of \(R\) by \(C_ru\).

Let \(\rho=1-|z|^2\ge\eta/4\). At \(\lambda=z\), all polynomial-moment and conjugate rational terms vanish to order at least two; the double-pole term gives \(R(z)=\beta z^{r-1}\rho^2/2\). Thus \(|\beta|\le C_ru\,|z|^{-(r-1)}\rho^{-2}\). Differentiating at \(z\), the simple-pole term is \(-\alpha z^{r-1}\rho^2/2\) and the remaining contribution is \(\beta[\lambda^{r-1}(\bar z\lambda-1)^2]'_{\lambda=z}/2\). Its derivative factor is bounded by a constant, so \(\alpha\) has a bound polynomial in \(\zeta^{-1},\eta^{-1}\) times \(u\). Removing both rational terms at the sampled poles (all denominators at least \(\eta/4\)) leaves the trigonometric polynomial moment part bounded by another such polynomial times \(u\). Multiplying by \(\lambda^{r-1}\) and interpolating bounds each \(d_l\). Since the original functional is unit, \(u\ge n^{-C_2}\).

This proves a polynomial lower bound on the least singular value of the real square evaluation matrix whose columns are the joint-vector contributions at the selected poles. Its absolute determinant is at least a reciprocal polynomial because its dimension is fixed. Conditioning the other weights and applying the bounded independent inverse-exponential densities proves the claimed density. No independence of moments and secular values is used.

### 3.2 Real Gaussian joint densities

For real \(z\in D\), \(|z|\ge\zeta/2\), the vector \((\mathbf m,S,S')\) has polynomially bounded density. For nonreal \(z\in D\), \(|z|\ge\zeta/2\), \(|\Im z|\ge\delta_0\), the vector \((\mathbf m,\Re S,\Im S,\Re S',\Im S')\) has density bounded by a fixed polynomial in \(n,\delta_0^{-1}\). Here the exponent is independent of \(\delta_0\).

Use independent pair representatives of poles, \(x=\Re\lambda=\cos\theta\). Their weights contribute \(2T_l(x)\) to \(m_l\), with \(T_l\) the degree \(l\) Chebyshev polynomial. Set
\[
w=(z+z^{-1})/2,\quad B_z=(z^2-1)/(2z^2),\qquad
h_x(z)=\frac{1}{z-\lambda}+\frac{1}{z-\bar\lambda}
=\frac1z+\frac{B_z}{w-x}.
\]
Since \(w'=B_z\), \(B_z'=z^{-3}\),
\[
h_x'=-z^{-2}+\frac{z^{-3}}{w-x}-\frac{B_z^2}{(w-x)^2}. \tag{9}
\]
Here \(|B_z|\ge\rho/2\), \(|w|\le |z|^{-1}\). For nonreal \(z\), \(|w-\bar w|=\rho|\Im z|/|z|^2\).

Choose \(r+4\) pair nodes with their cosine coordinates approaching distinct fixed interior points. For any unit real functional on the complex secular and real moment vector, write its value at each node as
\[
f(x)=\sum_{l=0}^{r-1}2d_lT_l(x)+\Re(\alpha h_x+\beta h_x').
\]
Multiply by \((w-x)^2(\bar w-x)^2\) to get a polynomial \(R(x)\) of degree at most \(r+3\). At the selected nodes its magnitude is at most \(C(1+|w|)^4u\), \(u=\max|f(x)|\). The fixed separated interpolation gives all coefficients bounded by a polynomial in \(\zeta^{-1}\) times \(u\), and hence \(R(w)\) and \(R'(w)\) have the same type of bound. The unconjugated rational part is \(C_0+C_1/(w-x)+C_2/(w-x)^2\) with \(C_1=\alpha B_z+\beta z^{-3}\), \(C_2=-\beta B_z^2\). At \(x=w\), all terms other than this part vanish to order two. Therefore
\[
R(w)=C_2(\bar w-w)^2/2,\quad
R'(w)=-C_1(\bar w-w)^2/2-C_2(\bar w-w).
\]
The lower bounds on \(|w-\bar w|\) and \(|B_z|\) isolate first \(\beta\) and then \(\alpha\) with a bound polynomial in \(n,\delta_0^{-1}\) times \(u\). Removing their contributions from the selected node values is legitimate with polynomial bounds because (9) is the sum of two ordinary secular terms and their derivatives, with pole distances bounded below by \(\eta/4\). The remaining Chebyshev polynomial has its coefficients bounded via interpolation at any \(r\) selected nodes. Thus a unit functional has maximum at least the reciprocal of a polynomial.

For real \(z\), choose \(r+2\) pair nodes, \(\alpha,\beta\) real, and multiply by \((w-x)^2\) instead. This polynomial has degree at most \(r+1\); interpolation, evaluation at real \(w\) and derivative there isolate \(C_2\) and \(-C_1\). The same bounds follow without any \(\delta_0\). In both cases the square evaluation determinant is bounded below by the corresponding reciprocal polynomial. Condition unused pair weights and all real axes (which need not have bounded inverse-weight densities). The selected independent inverse-exponential pair weights have bounded densities. This proves both assertions.

### 3.3 Unconditional small-ball bounds

Combining (8) with the density estimates, integrating the low moments only over \([-n^{B+1},n^{B+1}]\) in each coordinate, gives
\[
\begin{array}{ll}
\Pr(E,\ |F(z)|,|F'(z)|\le d)\le n^C d^4
   &\text{complex Gaussian},\\
\Pr(E,\ |F(t)|,|F'(t)|\le d)\le n^C d^2
   &\text{real Gaussian, real }t,\\
\Pr(E,\ |F(z)|,|F'(z)|\le d)\le n^C\delta_0^{-C}d^4
   &\text{real Gaussian, }|\Im z|\ge\delta_0 .
\end{array} \tag{10}
\]
These estimates hold at the specified \(D\) and origin-separated arguments. Constants absorb the fixed coordinate volumes and the radii in (8). The joint density, not any conditional density with respect to the low moments, is used in each integral. Thus the random coefficients of \(q\) do not cause a dependency loophole.

## 4. Uniform simple-root and gap estimates

Work on \(E\) excluding the origin disk just described. In the complex model, let \(\tau=n^{-C_3}\) be sufficiently small. Cover the disk by a square grid of spacing of order \(\tau/L\), retaining only points in \(D\) with \(|z|\ge\zeta/2\). A root in the buffered smaller disk \(|z|\le1-\eta/2\) and \(|z|\ge\zeta\) is within \(\tau/(4L)\) of a retained grid point, for sufficiently large \(C_3\). If the root derivative is at most \(\tau\), the grid point has both \(|F|,|F'|\le2\tau\). The grid size is \(O((L/\tau)^2)\), so (10) makes the probability at most a polynomial times \(\tau^2\). Choose \(C_3\) large to make this \(o(n^{-A})\).

For the real model first exclude nonreal roots within a small polynomial strip of the real axis and poorly conditioned real roots. Here \(F(\bar z)=\overline{F(z)}\). If \(z=t+iy\) is a nonreal root with \(|y|\le\delta_1\), then \(t\) is real and, by Taylor with the uniform second derivative bound on the segment,
\[
|F(t)|\le L y^2/2,\qquad |F'(t)|\le L|y|/2.
\]
The latter follows by taking imaginary parts and dividing by \(y\ne0\); the former by real parts. Assume \(\delta_1<\zeta/4\), so \(|t|\ge\zeta/2\), with room for a nearby real mesh point. If instead a real root has derivative at most \(\delta_1\), the same \(O(L\delta_1)\) estimates hold. A real grid of spacing of order \(\delta_1/4\), inside \(D\) and \(|t|\ge\zeta/2\), transfers both inequalities to a grid point, with bound \(CL\delta_1\). Its size \(O(\delta_1^{-1})\) and the real bound in (10) show failure at most a polynomial in \(n\) times \(\delta_1\). Set \(\delta_1=n^{-C_4}\) sufficiently small. Then use the complex grid as above for the remaining nonreal roots, with \(\tau<\delta_1/4\), retaining points \(|\Im z|\ge\delta_1/2\). The extra factor \(\delta_1^{-C}\) in (10) is a predetermined polynomial; choose \(C_3\) still larger to make failure \(o(n^{-A})\). Hence in both Gaussian models all roots satisfy \(|F'(z)|\ge\tau\), after decreasing \(\tau\) if necessary. All failures together are at most \(n^{-A}\) eventually.

The determinant identity (1)–(2) makes these roots simple. For any two distinct roots \(z,w\), the segment is in convex \(D\), and Taylor's remainder yields
\[
0=F(w)=F'(z)(w-z)+R,\qquad |R|\le L|w-z|^2/2.
\]
Therefore \(|z-w|\ge2\tau/L\). This bound is polynomially small only; no claim of a sharp exponent is made.

## 5. Eigenbasis conditioning

For \(z\) away from poles and roots, set \(D_z=(zI-U)^{-1}\). The compressed resolvent has the identity
\[
(zI-H)^{-1}
=Q^*\big[D_z-D_zX M(z)^{-1}X^*D_z\big]Q. \tag{11}
\]
In fact the bracket kills \(X\) on the right and \(X^*\) on the left; multiplication on the left by \(zI-U\), followed by projection onto \(K\), is the identity on \(K\). Thus (11) needs no Hermitian property of \(D_z\). At a simple Ritz root \(z_*\) its residue is the spectral projector
\[
-\frac{Q^*D_{z_*}X\,\operatorname{adj}M(z_*)\,X^*D_{z_*}Q}
{(\det M)'(z_*)}.
\]
Here \(\|D_{z_*}\|\le4/\eta\), \(\|X\|^2\le n^{1+B}\), and \(\|M\|\le\|X\|^2\|D_{z_*}\|\); the adjugate has norm at most a fixed constant times \(\max(1,\|M\|)^{r-1}\). By (2), (5) and the derivative estimate,
\[
|(\det M)'(z_*)|\ge n^{(1-B)(r-1)}\tau.
\]
Every spectral projector consequently has polynomially bounded norm.

Choose unit right eigenvectors as columns of \(V\). The corresponding rows of \(V^{-1}\) are left eigenvectors dual to these columns; the rank-one spectral projector is their outer product. Its operator norm equals the Euclidean norm of that row. Hence \(\|V\|\le\sqrt n\) and \(\|V^{-1}\|\le\sqrt n\max_i\|\Pi_i\|\). Increasing the fixed exponent yields the theorem, including the stated eigenvalue separation and probability. All assertions are invariant under an orthonormal change of Krylov basis. For real \(H\), \(V\) is allowed complex, as is necessary if nonreal Ritz values occur.

## 6. Consequence for pseudospectral area

On the same high-probability event, Bauer–Fike or the elementary diagonalized resolvent formula puts the \(\epsilon\)-pseudospectrum in the union of \(n-r\) disks of radius \(\epsilon n^C\). Its planar area is thus at most \(\pi n^{2C+1}\epsilon^2\), simultaneously for all \(\epsilon>0\). This is a high-probability estimate and does not imply an expectation bound on the complementary rare event.

## Source and audit note

The exact source question is the conditioning of random-start Krylov projected shifts in Problem 3.5 of §3.3 of arXiv:2602.05394v2. The proof here is limited to fixed codimension and does not purport to solve its arbitrary-depth version. The earlier endpoint r=1 used a scalar secular function and a separate real-axis mesh; our higher-codimension reduction uses reversed orthogonal polynomials and moment-augmented densities to preserve that mechanism. The exact endpoint predecessor is [Polynomial eigenbasis conditioning of codimension-one cyclic shift Krylov compressions](https://github.com/blakestone-x/math/blob/f1697788b149654ef0a682dca6264e11e189a8fc/Numerical-Analysis/AmselShahEmbree-SimonsKrylov-CirculantShiftCodimensionOne-PolynomialEigenbasisConditioningJointSecularAntiConcentration-SP16-20270101/paper.pdf). Its r=1 case is explicitly antecedent; every fixed r≥2 extension is the scope here. The earlier k=2 result is [Two-step random Krylov conditioning](https://github.com/blakestone-x/math/blob/aab96ed18485cbe74cd57607147ae0b219d219a0/Numerical-Analysis/Simons-Ritz-Arbitrary-Buffer-Sharp-Angle-Exponents-20261228/Two-Step-Random-Krylov-Conditioning.md). Direct source verification: the actual HTML lines 517–534 were read, including Problem 3.5, its explicit circulant-shift special case, and its distinction between high-probability eigenbasis conditioning and expected pseudospectral area. The current own repository tree at f1697788b149654ef0a682dca6264e11e189a8fc was checked for all-fixed-codimension and circulant-shift aliases, with no matching earlier r≥2 result. Independent mathematical cold review by comb and the root each reconstructed the full proof (20,886 and 21,634 bytes, respectively) and found no gap. Prior independently cold-reviewed all 20,886 bytes and reconstructed the complement, scalar determinant, reversed-polynomial bound, origin density, both augmented interpolations, real strip and all projector estimates without a gap. Live WRS (14,045 entries) and AIRR (5,288 entries) exact circulant-Krylov/codimension aliases gave zero matching titles or abstracts; current targeted Gaussian fixed-codimension cyclic-shift searches found no exact theorem. This is a scoped search receipt, not a universal novelty guarantee. All three independent mathematical reviews passed the claimed fixed-r scope; no claim for growing r or an expectation bound has been made.

