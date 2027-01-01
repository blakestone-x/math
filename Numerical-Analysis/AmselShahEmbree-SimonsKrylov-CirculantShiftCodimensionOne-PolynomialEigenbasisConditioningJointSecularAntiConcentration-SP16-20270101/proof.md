# Polynomial eigenbasis conditioning of codimension-one random Krylov compressions of the cyclic shift: real and complex Gaussian starts

## Abstract

The Simons Workshop's Problem 3.5 asks whether random-start Krylov compressions typically have polynomially conditioned normalized eigenvector bases, and notes that even the cyclic shift case remains open. We resolve its codimension-one endpoint: for the cyclic shift of order \(n\), with an independent standard complex Gaussian starting vector and Krylov dimension \(n-1\), the normalized Ritz eigenbasis condition number and the reciprocal Ritz eigenvalue gap are bounded by a fixed power of \(n\) with probability at least \(1-n^{-A}\), for every fixed confidence exponent \(A>0\) (allowing the power to depend on \(A\)). The orthogonal complement to this particular Krylov space has Fourier-coordinate squared magnitudes proportional to independent inverse exponential variables. The secular equation for the rank-one compression then reduces near-multiple eigenvalues to simultaneous small values of a complex rational function and its derivative. A quantitative five-point interpolation argument on a Möbius circle gives a polynomial four-dimensional joint density bound, and a fine net excludes such near-multiplicity uniformly over the admissible disk. A second argument covers real Gaussian starts, where Fourier weights have exact conjugate-pair dependencies: a real-axis two-variable density estimate first excludes nonreal roots arbitrarily close to the axis at a polynomial scale, then a five-node rational interpolation estimate yields four-dimensional anti-concentration away from it. This is not an arbitrary Krylov-dimension or arbitrary matrix result.

## 1. Source and statement

Amsel et al. [1], arXiv:2602.05394v2, Problem 3.5 in Section 3.3 (scribes Rikhav Shah and Mark Embree), ask about the eigenbasis conditioning and the expected pseudospectral area of a Krylov compression with a random starting vector. They explicitly indicate the cyclic shift test case, where a deterministic coordinate starting vector gives a nilpotent Jordan-block compression in every proper Krylov dimension. We study the other endpoint of proper Krylov dimensions, namely \(k=n-1\), using a rotationally invariant complex Gaussian start. Previous two-step results in the associated research repository [2] and nonnormal adversarial examples concern different dimensions or matrices; no general answer is implied here.

Let \(U_n e_j=e_{j+1}\) with indices taken modulo \(n\), a unitary permutation matrix on \(\mathbb C^n\). Let \(b\) have independent standard complex Gaussian entries (real and imaginary parts independent \(N(0,1/2)\)). Form the Krylov space
\[
 {\cal K}_{n-1}(U_n,b)=\operatorname{span}\{b,U_nb,\ldots,U_n^{n-2}b\}.
\]
Let \(Q\) be any orthonormal basis matrix of this space (it has the stated dimension almost surely). Set \(B=Q^*U_nQ\). For simple spectrum write \(\kappa_V(B)=\|V\|_2\|V^{-1}\|_2\), where the columns of \(V\) are any unit-norm eigenvectors, one for each eigenvalue. This number is independent of column phases and permutation. Write \(\operatorname{gap}(B)\) for the smallest distance between distinct eigenvalues when the spectrum is simple.

**Theorem.** For every fixed \(A>0\), there is a constant \(C_A\) such that, as \(n\to\infty\), with probability at least \(1-n^{-A}\) the matrix \(B\) has simple eigenvalues, all its eigenvalues lie strictly inside the unit disk, and
\[
       \kappa_V(B)\le n^{C_A},
       \qquad
       \operatorname{gap}(B)\ge n^{-C_A}.                   \tag{1}
\]
The bound is uniform over the choice of the orthonormal coordinate basis \(Q\) of the random Krylov space. One may take \(C_A=100(A+5)\), with a sufficiently large threshold \(n_0(A)\).

Consequently on the same event, for every \(\varepsilon>0\),
\[
 \operatorname{area}\Lambda_\varepsilon(B)
       \le \pi(n-1)n^{2C_A}\varepsilon^2,                 \tag{2}
\]
where \(\Lambda_\varepsilon(B)\) is the usual spectral-norm \(\varepsilon\)-pseudospectrum. This is a simultaneous high-probability area bound; it is not an asserted uniform expected-area estimate for all \(\varepsilon\downarrow0\), and the exceptional event in (1) has not been eliminated.

The result is a positive answer to the polynomial conditioning alternative in the specified codimension-one cyclic-shift model of Problem 3.5. Section 8 also gives the real Gaussian analogue. It is not a full solution of that problem for other Krylov dimensions or arbitrary nonnormal matrices. The proof is finite-dimensional and all probabilistic statements are explicit.

## 2. Exact rank-one secular representation

Conjugate by the unitary discrete Fourier matrix to set
\[
 U=\operatorname{diag}(\lambda_0,\ldots,\lambda_{n-1}),
 \qquad \lambda_j=e^{2\pi i j/n}.
\]
The transformed starting vector \(b\) again has independent standard complex Gaussian coordinates; almost surely none vanishes. Distinctness of the \(\lambda_j\) and the Vandermonde matrix show that \(b,Ub,\ldots,U^{n-2}b\) are linearly independent, so the orthogonal complement \(v\) of the Krylov space is a unit vector on one line.

Indeed the condition
\[
 \sum_{j=0}^{n-1}\overline v_j b_j\lambda_j^\ell=0,
                   \quad0\le\ell\le n-2
\]
has solution \(\overline v_j b_j\) proportional to \(\lambda_j\), since \(\sum_j\lambda_j^{\ell+1}=0\) in that range, and the nullspace is one-dimensional. Consequently
\[
 p_j=|v_j|^2=\frac{a_j}{T},\qquad
 a_j=|b_j|^{-2},\qquad T=\sum_{j=0}^{n-1}a_j .            \tag{3}
\]
The unnormalized variables \(a_j\) are independent and have the common inverse-exponential density
\[
 f(a)=a^{-2}e^{-1/a}\,{\bf1}_{a>0}.
\]
This density is bounded by \(4e^{-2}<1\), as is seen by maximizing \(x^2e^{-x}\) with \(x=1/a\). The normalized weights in (3) are not claimed independent.

Since \(B\) is a compression of \(U\), \(\|B\|\le1\). Its eigenvalues lie strictly inside the unit disk. To see strictness, if a normalized eigenvector \(x\in v^\perp\) has compressed eigenvalue \(z\) with \(|z|=1\), then projecting \(Ux\) to \(v^\perp\) preserves its norm. Thus \(Ux\in v^\perp\) and \(Ux=zx\). The distinct diagonal entries of \(U\) force \(x\) to be a coordinate vector, impossible because all \(v_j\ne0\).

Define
\[
 S(z)=\sum_{j=0}^{n-1}\frac{a_j}{z-\lambda_j},\qquad
 s(z)=\frac{S(z)}{T}=v^*(zI-U)^{-1}v.
\]
The characteristic polynomial of the compression satisfies the exact cofactor identity
\[
 \det(zI_{n-1}-B)=\det(zI_n-U)s(z).                      \tag{4}
\]
For \(z\notin\{\lambda_j\}\) this follows by writing \(zI-U\) in the unitary basis \([Q\ v]\) and taking the last diagonal cofactor of its inverse. Both sides extend polynomially. In the open disk the determinant of \(zI-U\) never vanishes, so the eigenvalues of \(B\), including multiplicities, are exactly the zeros of \(S\) there. This is the rank-one secular equation.

## 3. Uniform deterministic pole and boundary exclusion

Fix the confidence exponent \(A>0\), put \(b_0=A+3\), and introduce
\[
 {\cal E}=\{n^{-b_0}\le a_j\le n^{b_0}\text{ for every }j\}.
\]
By (3), \(a_j\) is inverse exponential, hence
\[
 \mathbb P({\cal E}^c)\le n^{1-b_0}+n e^{-n^{b_0}}.
                                                               \tag{5}
\]
Throughout \({\cal E}\) we have
\[
 T\le n^{b_0+1},\qquad p_j\ge n^{-2b_0-1}.
\]
Set \(d_0=n^{-2b_0-2}\) and \(\eta_0=d_0^2=n^{-4b_0-4}\).

Every zero \(z\) of \(S\) in the disk satisfies
\[
      \min_j|z-\lambda_j|\ge d_0,\qquad
      1-|z|^2\ge\eta_0.                                  \tag{6}
\]
For the first inequality, the minimal spacing between distinct roots of unity is \(2\sin(\pi/n)\ge4/n\) for \(n\ge2\) (use concavity of sine on \([0,\pi/2]\)). If the smallest pole distance \(d\ge2/n\), there is nothing to prove. Otherwise the closest pole \(\lambda_j\) is unique and every other pole has distance at least \(2/n\). The normalized secular equation \(s(z)=0\) gives
\[
 \frac{p_j}{d}\le \sum_{\ell\ne j}\frac{p_\ell}{|z-\lambda_\ell|}
       \le\frac n2 ,
\]
which implies \(d\ge2p_j/n\ge2d_0\).

For the second bound, the elementary Herglotz identity gives at a root
\[
 \sum_j p_j\frac{\lambda_j+z}{\lambda_j-z}
   =1+2z\sum_j\frac{p_j}{\lambda_j-z}=1.
\]
Taking real parts,
\[
       (1-|z|^2)\sum_j\frac{p_j}{|z-\lambda_j|^2}=1 .
\]
The first part of (6) bounds the positive sum above by \(d_0^{-2}\), yielding the second. In particular every eigenvalue lies in the disk of radius \(\sqrt{1-\eta_0}\le1-\eta_0/2\). This leaves a polynomial buffer to the circle and to all poles without a probabilistic assertion about individual eigenlocations.

## 4. A joint four-dimensional density bound

We need simultaneous small-value estimates for \(S(z)\) and \(S'(z)\). A two-dimensional value estimate for \(S\) alone would not survive a mesh union bound in the plane.

**Lemma.** There is an absolute constant \(C\) such that for \(n\ge10\), \(|z|<1\), and all \(\delta>0\),
\[
 \mathbb P\{|S(z)|\le\delta,\ |S'(z)|\le\delta\}
       \le C(1-|z|^2)^{-12}\delta^4.                   \tag{7}
\]
The probability is over the original independent weights \(a_j\), without conditioning on \({\cal E}\).

Proof. Let \(\rho=1-|z|^2>0\) and \(c_j=(z-\lambda_j)^{-1}\). Choose five of the poles nearest the five angles \(2\pi l/5\), \(0\le l<5\). For \(n\ge10\) their cyclic angular separation is at least \(2\pi/5-2\pi/n\ge\pi/5\), so their pairwise chord separation is at least \(1/2\).

The transformation \(c=(z-\lambda)^{-1}\) maps the unit circle in \(\lambda\) onto the circle
\[
       |c-a|=\rho^{-1},\qquad a=-\overline z/\rho .
\]
This follows from \(|zc-1|^2=|c|^2\), equivalently \(\rho |c|^2+2\operatorname{Re}(zc)=1\). For the five poles let \(u_j=\rho(c_j-a)\), so \(|u_j|=1\). Their pairwise separations satisfy
\[
        |u_j-u_\ell|
     =\frac{\rho|\lambda_j-\lambda_\ell|}
                 {|z-\lambda_j||z-\lambda_\ell|}
     \ge \rho/8,                                        \tag{8}
\]
since each denominator factor is at most two.

We prove a quantitative lower bound on the smallest singular value of the real \(4\times5\) coefficient matrix whose columns are
\((\operatorname{Re}c_j,\operatorname{Im}c_j,
\operatorname{Re}c_j^2,\operatorname{Im}c_j^2)^T\).
For a unit real linear functional on these four coordinates, write its value on a column as \(\operatorname{Re}(\alpha c_j+\beta c_j^2)\), where \(\alpha,\beta\in\mathbb C\) satisfy \(|\alpha|^2+|\beta|^2=1\). Express \(c=a+\rho^{-1}u\). On \(|u|=1\) the functional is
\[
     f(u)=\operatorname{Re}(D_0+D_1u+D_2u^2),
 \quad
 D_1=\rho^{-1}(\alpha+2a\beta),\quad
 D_2=\rho^{-2}\beta.
\]
Then \(P(u)=u^2 f(u)\) on the circle is the restriction of an ordinary polynomial of degree at most four: expand the real part using \(\bar u=u^{-1}\). Its coefficients of \(u^3,u^4\) are \(D_1/2,D_2/2\), respectively.

Let \(m_0=\max_j|f(u_j)|\) on the five selected points. Lagrange interpolation using (8) bounds every coefficient of \(P\) by
\[
 5\cdot16(8/\rho)^4 m_0.
\]
Indeed the coefficient \(\ell^1\)-norm of each product of four factors \(u-u_\ell\) is at most \(2^4\); each Lagrange denominator consists of four factors of modulus at least \(\rho/8\), and \(|P(u_j)|=|f(u_j)|\). Hence \(|D_i|\le K_0\rho^{-4}m_0\) for \(i=1,2\), with absolute \(K_0=160\cdot8^4\). Now
\[
 |\beta|=\rho^2|D_2|\le K_0\rho^{-2}m_0,\quad
 |\alpha|\le\rho |D_1|+2|a||\beta|
          \le3K_0\rho^{-3}m_0 .
\]
Since \(0<\rho\le1\) and \(|\alpha|+|\beta|\ge1\), this gives
\(m_0\ge\rho^3/(4K_0)\).

Thus the smallest row-space singular value of the stated \(4\times5\) matrix is at least \(c_0\rho^3\). By Cauchy–Binet its \(4\times4\) minors have sum of squared determinants equal to the determinant of its \(4\times4\) row Gram matrix, which is at least \((c_0\rho^3)^8\). There are five such minors. Some selected four columns therefore have an absolute determinant at least \(c_1\rho^{12}\) with absolute \(c_1>0\). Replacing the last two rows by their negatives does not change absolute determinants.

Since \(S(z)=\sum_j a_j c_j\), \(S'(z)=-\sum_j a_j c_j^2\), the four real variables \((\operatorname{Re}S,\operatorname{Im}S,\operatorname{Re}S',\operatorname{Im}S')\), conditional on all the \(a_j\) except these four chosen ones, are an affine invertible image of four independent scalar variables with densities bounded by one. The chosen indices depend only on the deterministic \(z\), not on the weights. The conditional joint density is bounded by \(c_1^{-1}\rho^{-12}\) on \(\mathbb R^4\), and so is the unconditional density. Integrating over the product of two complex disks of radius \(\delta\), whose four-dimensional volume is \(\pi^2\delta^4\), proves (7). \(\square\)

The interpolation argument explicitly allows the Möbius circle to have large radius near the boundary. Without (8) and this quantitative estimate, a generic nonzero determinant would not suffice to control the eigenvalue separation at dimension-dependent scales.

## 5. Mesh exclusion of near-multiple secular zeros

Work on the deterministic disk
\[
 {\cal D}=\{z:|z|\le1-\eta_0/4\}.
\]
Here \(\min_j|z-\lambda_j|\ge\eta_0/4\), and \(1-|z|^2\ge\eta_0/4\). On \({\cal E}\), for \(k=1,2\),
\[
  |S^{(k)}(z)|\le k! n^{b_0+1}(4/\eta_0)^{k+1}.
\]
In particular both \(|S'|\) and \(|S''|\) are bounded throughout \({\cal D}\) by
\[
       L=128 n^{b_0+1}\eta_0^{-3}.                     \tag{9}
\]
This is a deterministic number once \(n,A\) are specified.

Let \(\tau=n^{-40(b_0+1)-A}\) and choose a square mesh in the plane with side \(h=\tau/(4L)\), retaining the points in \({\cal D}\). For sufficiently large \(n\), \(h<\eta_0/16\). Every secular zero \(z_*\) lies in the smaller disk of radius \(1-\eta_0/2\) by (6); its nearest mesh point \(z_g\) lies in \({\cal D}\) and has \(|z_g-z_*|\le h\). The segment joining them stays in \({\cal D}\). If some zero also has \(|S'(z_*)|\le\tau\), then by (9)
\[
 |S(z_g)|\le Lh\le\tau,\qquad
 |S'(z_g)|\le\tau+Lh\le2\tau .
\]
There are at most \(C h^{-2}=O(L^2/\tau^2)\) retained mesh points. At each one, Lemma (7) bounds the probability of the displayed two small values by \(C'\eta_0^{-12}\tau^4\). We apply the probability lemma unconditionally at these fixed mesh points and take the union bound; thus there is no erroneous conditioning of the independent densities on the truncation event. It follows that
\[
 \mathbb P\bigl({\cal E}\ \cap\ \{\exists z_*:S(z_*)=0,\
                              |S'(z_*)|\le\tau\}\bigr)
       \le C L^2\eta_0^{-12}\tau^2
       \le C' n^{74(b_0+1)}\tau^2.                     \tag{10}
\]
Here (9) gives the factor \(n^{2(b_0+1)}\eta_0^{-18}\), and \(\eta_0=n^{-4(b_0+1)}\). Our choice of \(\tau\) makes the exponent in (10) equal to \(-6(b_0+1)-2A\), so (5) and (10) together are at most \(n^{-A}\) for sufficiently large \(n\).

Henceforth take the event \({\cal G}\) of probability at least \(1-n^{-A}\) on which \({\cal E}\) holds and
\[
                   |S'(z_*)|>\tau
                 \quad\hbox{at every secular zero }z_* .
                                                               \tag{11}
\]
By (4) all the eigenvalues of \(B\) are simple on this event. If two distinct roots are \(z_1,z_2\), their connecting segment stays in \({\cal D}\). Taylor's formula with integral remainder, together with (9), gives
\[
 |S'(z_1)|\,|z_2-z_1|
     =|S(z_2)-S(z_1)-S'(z_1)(z_2-z_1)|
     \le \frac L2 |z_2-z_1|^2 .
\]
Thus
\[
          \operatorname{gap}(B)\ge 2\tau/L .            \tag{12}
\]
This is polynomially small at worst. The factor is valid for all root pairs, not only consecutive roots in an ordering.

## 6. Exact eigenvector condition formula and the bound

Let \(P=I-vv^*\) project orthogonally onto the random Krylov space, now in the diagonal Fourier coordinates. A root \(z\) of \(s(z)=0\) has right and left eigenvectors of the compressed operator \(PU|_{v^\perp}\) given by
\[
       x_z=(zI-U)^{-1}v,\qquad
       y_z=(\bar z I-U^*)^{-1}v .
\]
Indeed \(v^*x_z=s(z)=0\), and \(Ux_z=z x_z-v\), so projection gives the right eigenvector equation. Likewise \(v^*y_z=\overline{s(z)}=0\) and the same calculation for \(U^*\) yields the adjoint eigenvector equation, with eigenvalue \(\bar z\). The vectors are nonzero. Their pairing is exactly
\[
 y_z^*x_z=\sum_j\frac{p_j}{(z-\lambda_j)^2}=-s'(z).
                                                               \tag{13}
\]
They have the same norm, and by (6) the norm of each is at most \(d_0^{-1}\), since \(v\) is unit and the diagonal resolvents have norm at most \(d_0^{-1}\).

Let \(W\) be the eigenvector matrix in any orthonormal coordinate basis of \(v^\perp\), whose columns are the normalized \(x_z/\|x_z\|\). The corresponding left row functional is
\[
       \frac{\|x_z\|\,y_z^*}{y_z^*x_z}
             \quad\text{restricted to }v^\perp.
\]
It pairs to one with the designated unit column, and to zero with all the others by the distinct eigenvalue equations. Hence these are exactly the rows of \(W^{-1}\) in the chosen basis. From (11), (3), (13) their norms are bounded by
\[
        \frac{\|x_z\|\|y_z\|}{|s'(z)|}
             \le d_0^{-2}\frac{T}{\tau}
             \le n^{5(b_0+1)}\tau^{-1}.                \tag{14}
\]
The operator norm of the unit-column matrix \(W\) is at most \(\sqrt{n-1}\), and the operator norm of its inverse is at most \(\sqrt{n-1}\) times the maximum row norm by its Frobenius norm. Therefore on \({\cal G}\)
\[
       \kappa_V(B)\le n^{5(b_0+1)+1}\tau^{-1}.           \tag{15}
\]
Using \(b_0=A+3\), the exponents in (12), (15) are both bounded by \(100(A+5)\) for sufficiently large \(n\) (the fixed factor in \(L\) is absorbed). This proves (1). Unitary changes of orthonormal Krylov basis preserve the result.

Finally the standard diagonalizable resolvent estimate
\[
      \|(zI-B)^{-1}\|
          \le \kappa_V(B)\bigl(\min_{\lambda\in\sigma(B)}|z-\lambda|\bigr)^{-1}
\]
gives inclusion of the \(\varepsilon\)-pseudospectrum in the union of \(n-1\) disks of radius \(\varepsilon\kappa_V(B)\). Taking areas proves (2), uniformly in \(\varepsilon>0\) on the single event \({\cal G}\).

## 7. Attribution and scope

[1] N. Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v2 (April 2, 2026), Section 3.3, Problem 3.5, actual https://arxiv.org/html/2602.05394v2 ; scribes R. Shah and M. Embree. Directly checked the arbitrary dimension/random start formulation and explicit cyclic shift example.

The rank-one cofactor identity and left/right secular eigenvector formulas are elementary standard linear algebra; the Krylov complement calculation is a direct Vandermonde identity. Our proof is specifically the inverse-exponential weight model of the codimension-one *Krylov* compression, as opposed to a Haar independently selected codimension-one subspace. The new argument is the quantitative joint value-and-derivative anti-concentration on the polynomially interior disk using five-point Möbius-circle interpolation, including an explicit polynomial singular value bound and a global mesh transfer to eigenbasis conditioning and Ritz gaps.

[2] Earlier two-step random Krylov conditioning result, immutable repository version https://github.com/blakestone-x/math/blob/aab96ed18485cbe74cd57607147ae0b219d219a0/Numerical-Analysis/Simons-Ritz-Arbitrary-Buffer-Sharp-Angle-Exponents-20261228/Two-Step-Random-Krylov-Conditioning.md . This prior is specifically the dimension-two Krylov problem for normal or suitably conditioned matrices; the codimension-one cyclic-shift theorem here concerns a Krylov dimension growing to \(n-1\) and its special inverse-exponential secular representation. The earlier two-step scope is credited, not claimed here. Sections 1–7 are limited to \(k=n-1\), complex Gaussian start and the cyclic unitary shift. No expectation bound with exponent near two for every precision is claimed, nor arbitrary Krylov dimension, arbitrary deterministic normal matrix, or general nonnormal matrix. The following Section 8 addresses separately the real-Gaussian start with its genuine pair dependencies.


## 8. Real Gaussian starts, exact conjugate pairing and the real axis

We now prove the corresponding assertion for a real starting vector. It is not obtained by treating the Fourier coordinates as independent complex Gaussians.

**Theorem 2.** Let \(b\in\mathbb R^n\) have independent \(N(0,1)\) entries and let \(U_n,Q,B\) be as in Section 1 (the real Krylov space can be given a real orthonormal basis; its complexification gives the same compressed spectrum). For every fixed \(A>0\), with probability at least \(1-n^{-A}\), the matrix \(B\) has simple spectrum and satisfies (1)–(2) with a polynomial exponent depending only on \(A\). One may take \(C_A=10000(A+5)\). The assertion concerns the same cyclic shift and \(k=n-1\).

### 8.1 Real Fourier secular law and deterministic margins

The real Gaussian vector projected onto the constant Fourier mode and, when n is even, the alternating mode, gives independent real standard Gaussian coordinates. On the other modes, choose one representative from each conjugate pair. The coordinates on these representatives are independent standard complex Gaussians, with the remaining coordinates their complex conjugates. This follows by using the real orthonormal basis of sine and cosine modes: all real coordinates in that basis are independent \(N(0,1)\); the complex DFT pair is formed by the corresponding real coordinates divided by \(\sqrt2\). The real axes are independent of all pairs.

The Vandermonde complement argument in Section 2 still applies in complex coordinates, giving the exact secular equation (4), where
\[
 S(z)=\sum_{\text{non-axis pairs }j}a_j h_{x_j}(z)
        +\sum_{\text{axes }k}\frac{a_k}{z-\lambda_k},
 \quad h_x(z)=\frac{2(z-x)}{z^2-2zx+1},\quad
 x_j=\cos(2\pi j/n).
 \tag{16}
\]
Here the pair variables \(a_j\) are independent inverse exponential variables; the axis variables are independent inverse \(\chi_1^2\) variables, independent of the pair variables. The value \(T=\sum_{j=0}^{n-1}a_j\) still counts both occurrences of each conjugate weight. In particular \(S(\bar z)=\overline{S(z)}\) away from its poles, and \(S,S'\) are real on the real line inside the disk.

Fix \(A>0\), set \(b_0=2(A+3)\), and let \({\cal E}\) again be the event \(n^{-b_0}\le a_j\le n^{b_0}\) for every index. For the complex pair variables the estimates of (5) apply. For an axis variable \(a=1/g^2\), with \(g\) real standard Gaussian, \(\mathbb P(a>n^{b_0})\le Cn^{-b_0/2}\) by the bounded Gaussian density, and \(\mathbb P(a<n^{-b_0})\le C e^{-n^{b_0}/2}\) by the Gaussian tail bound. The union bound therefore gives \(\mathbb P({\cal E}^c)=O(n^{-A-2})\). With
\[
 d_0=n^{-2b_0-2},\qquad \eta_0=n^{-4b_0-4},
 \quad {\cal D}=\{z:|z|\le1-\eta_0/4\},\qquad
 L=128 n^{b_0+1}\eta_0^{-3},
\]
all the deterministic conclusions (6), (9) apply verbatim, since they used only positivity of the normalized weights and their minimum on \({\cal E}\), not independence. In particular every secular zero lies in \(|z|\le1-\eta_0/2\). We have \(L\le n^{14(b_0+1)}\) for sufficiently large n. Only the joint density estimate must be replaced.

For \(n\) sufficiently large we can select five non-axis conjugate-pair representatives such that their five real cosine parameters \(x_j\in[-1,1]\) are pairwise separated by an absolute constant. For example take the Fourier angles nearest the five fixed angles \(\pi/6,\pi/3,\pi/2,2\pi/3,5\pi/6\) in the upper semicircle. Their cosines are distinct with constant separations, and the approximating angles converge uniformly as \(n\to\infty\). We use these independent pair variables, never conditioning on one while counting its conjugate copy separately.

### 8.2 Joint real-axis density

For any fixed real \(z\in(-1,1)\), the two-dimensional random vector \((S(z),S'(z))\in\mathbb R^2\) has a density bounded by an absolute constant for all sufficiently large \(n\).

To prove it, put \(D=z^2-2zx+1\). For a unit real functional \((\alpha,\beta)\) on these two coordinates, its value on the column from a pair parameter \(x\) is
\[
 \alpha h_x(z)+\beta h_x'(z)
  =\frac{2}{D^2}\big[\alpha(z-x)D+\beta(D-2(z-x)^2)\big].
 \tag{17}
\]
The bracket is a polynomial in \(x\) of degree at most two. The coefficient vectors of its two summands before \(\alpha,\beta\), written in ascending degree, are
\[
 \big(z(1+z^2),-1-3z^2,2z\big),\qquad
 \big(1-z^2,2z,-2\big).
\]
Their minor formed by the coefficients of \(x\) and \(x^2\) has absolute determinant \(2+2z^2\ge2\). All these coefficients are bounded absolutely by numerical constants. Hence for every real \(|z|<1\) and \(|\alpha|^2+|\beta|^2=1\), at least one coefficient in that bracket has absolute value bounded below by an absolute positive constant.

On any three selected separated cosine nodes, polynomial interpolation bounds the coefficients of a quadratic by an absolute constant times the maximum absolute value at those nodes. Because \(|D|\le4\), equation (17) bounds the absolute values of the bracket by eight times the absolute values of the functional. Thus at least one of the three functional values has modulus bounded below uniformly. The real \(2\times3\) coefficient matrix of these three pairs has smallest row singular value bounded below. By Cauchy–Binet some two of the pair variables have a real \(2\times2\) determinant bounded below by an absolute positive constant. Condition on all the others including the axes. The two chosen independent inverse-exponential variables have densities at most one, and the affine image has density bounded by a numerical constant, uniformly. Thus, for \(\delta>0\),
\[
  \mathbb P\{|S(z)|\le\delta,\ |S'(z)|\le\delta\}
                                      \le C\delta^2
                               \quad(z\in\mathbb R,\ |z|<1).
 \tag{18}
\]
This estimate includes \(z=0\) and does not degenerate at either end of the real interval.

### 8.3 Exclusion of nonreal zeros in a polynomial-width real-axis strip

Set
\[
 \zeta=n^{-40(b_0+1)-A}.
\]
For large n this is much smaller than \(\eta_0/16\). We claim that, except for probability \(O(n^{-A-2})\) in addition to \({\cal E}^c\), there is no nonreal secular zero with \(0<|\operatorname{Im}z|\le\zeta\), and every real secular zero \(z\) has \(|S'(z)|>L\zeta\).

Indeed let \(z=t+iy\) be such a nonreal zero on \({\cal E}\), so \(t\in\mathbb R\), \(|t|\le1-\eta_0/2\). The segment from \(t\) to \(t+iy\) is in \({\cal D}\). Since \(S(t),S'(t)\) are real, Taylor's formula and \(|S''|\le L\) give
\[
  |S(t)|\le L y^2/2,\qquad
  |S'(t)|\le L |y|/2 ,
 \tag{19}
\]
by separately comparing real and imaginary parts of
\(0=S(t)+iyS'(t)+O(Ly^2/2)\) and dividing the second by the nonzero y. For a real zero with \(|S'|\le L\zeta\), the two corresponding inequalities at the zero hold with \(|S|=0\).

Use a real mesh of spacing \(\zeta/4\) on \({\cal D}\cap\mathbb R\), containing \(O(\zeta^{-1})\) points. The buffer in (6) ensures that the nearest mesh point to any such t lies inside \({\cal D}\) and is at distance at most \(\zeta/4\). By the deterministic derivative bounds on \({\cal E}\), both cases imply at that mesh point
\[
           |S|\le 2L\zeta,\quad |S'|\le 2L\zeta.
\]
Use (18) unconditionally at every fixed real mesh point and take the union bound. The probability of a bad event intersected with \({\cal E}\) is bounded by \(C L^2\zeta\). Since \(L\le n^{14(b_0+1)}\), this is \(O(n^{-12(b_0+1)-A})\), as claimed. This step prevents the nonreal density below from becoming ineffective near the axis; it does not assume all roots are nonreal or all real.

### 8.4 Joint complex density away from the real axis

Fix now \(|z|<1\) and \(q=|\operatorname{Im}z|>0\). Put \(\rho=1-|z|^2>0\) and \(r=|z|\ge q\); in this subsection \(r\) denotes the radius of z, not a rank parameter. We prove
\[
  \mathbb P\{|S(z)|\le\delta,\ |S'(z)|\le\delta\}
                     \le C\rho^{-20}q^{-52}\delta^4 .
 \tag{20}
\]
To obtain the required four-dimensional bound from the independent paired weights, set
\[
       w=\tfrac12(z+z^{-1}),\qquad B_0=\tfrac12(1-z^{-2}).
\]
The functions in (16) become
\[
 h_x(z)=z^{-1}+\frac{B_0}{w-x},\qquad
 h_x'(z)=-z^{-2}+\frac{z^{-3}}{w-x}
                                  -\frac{B_0^2}{(w-x)^2},
 \tag{21}
\]
because \(w'=B_0\) and \(B_0'=z^{-3}\). Also
\[
 |w|\le r^{-1},\quad
 W:=|w-\bar w|=\rho q/r^2\ge\rho q,\quad
 |B_0|\ge \rho/(2r^2)\ge\rho/2.
 \tag{22}
\]
The middle equality follows by taking the imaginary part of \(w\); since \(q>0,\rho>0\), its two conjugate values are distinct.

Let \((\alpha,\beta)\in\mathbb C^2\) be such that \(|\alpha|^2+|\beta|^2=1\), representing a unit real linear functional on
\((\operatorname{Re}S,\operatorname{Im}S,\operatorname{Re}S',\operatorname{Im}S')\) by real parts. Write
\[
 F(x)=\alpha h_x(z)+\beta h_x'(z)
     =C_0+\frac{C_1}{w-x}+\frac{C_2}{(w-x)^2},
\quad
 C_1=\alpha B_0+\beta z^{-3},\quad C_2=-\beta B_0^2.
\]
Let \(m_0=\max_i|\operatorname{Re}F(x_i)|\) over the five separated cosine nodes. Consider the ordinary complex polynomial of degree at most four
\[
 P(x)=(w-x)^2(\bar w-x)^2\big(F(x)+\overline{F(\bar x)}\big).
 \tag{23}
\]
On the real nodes its absolute values are at most \(2(|w|+1)^4m_0\le32 r^{-4}m_0\). Lagrange interpolation at the five uniformly separated real nodes in \([-1,1]\) bounds every coefficient of \(P\) by \(C r^{-4}m_0\), where C is absolute. Consequently \(|P(w)|,|P'(w)|\le C r^{-8}m_0\), using \(|w|\le r^{-1}\).

Evaluation at \(w\) and differentiation at \(w\) in (23) give exactly
\[
 P(w)=C_2(\bar w-w)^2,\qquad
 P'(w)=-C_1(\bar w-w)^2-2C_2(\bar w-w).
 \tag{24}
\]
All conjugate or constant terms vanish to order two at w; the two displayed terms exhaust the remaining derivative. It follows from (22)–(24) that
\[
 |C_2|\le C r^{-8}m_0\,(\rho q)^{-2},\qquad
 |C_1|\le C r^{-8}m_0\,(\rho q)^{-3}.
\]
For the second inequality use the first estimate with the actual factor \(W\), giving a sum of \(W^{-2}\) and \(W^{-3}\); both are bounded by \((\rho q)^{-3}\) because \(W\ge\rho q\) and \(\rho q\le1\). Therefore
\[
 |\beta|=|C_2|/|B_0|^2
         \le C r^{-8}\rho^{-4}q^{-2}m_0 ,
\]
and
\[
 \begin{split}
 |\alpha|
   &\le 2\rho^{-1}(|C_1|+|\beta|r^{-3})\\
   &\le C m_0\big(r^{-8}\rho^{-4}q^{-3}
                   +r^{-11}\rho^{-5}q^{-2}\big)
    \le C m_0\rho^{-5}q^{-13}.
 \end{split}
\]
Here \(r\ge q\) and \(0<\rho,q\le1\); the same final bound also dominates that for \(|\beta|\). Because \(|\alpha|+|\beta|\ge1\), we obtain \(m_0\ge c\rho^5 q^{13}\).

Thus the real \(4\times5\) coefficient matrix with columns
\((\operatorname{Re}h_{x_j},\operatorname{Im}h_{x_j},
\operatorname{Re}h'_{x_j},\operatorname{Im}h'_{x_j})^T\)
has smallest row singular value at least \(c\rho^5q^{13}\). By Cauchy–Binet some four columns have determinant at least \(c'\rho^{20}q^{52}\) in absolute value. Condition on the other independent pair and axis variables. The selected four pair-variable densities are bounded by one, and so the joint density is bounded by \(C\rho^{-20}q^{-52}\). This is uniform in the conditioning and proves (20).

### 8.5 The complex mesh and eigenbasis bounds

Take
\[
              \tau=n^{-2000(b_0+1)-100A}.
\]
By the real-axis argument, outside an additional event of probability \(O(n^{-A-2})\), every nonreal zero has \(|\operatorname{Im}z|>\zeta\), while at every real zero \(|S'|>L\zeta>\tau\). For the nonreal zeros use the square mesh of spacing \(h=\tau/(4L)\), retaining points in \({\cal D}\) with \(|\operatorname{Im}z|\ge\zeta/2\). We have \(h<\min(\eta_0/16,\zeta/4)\) for all sufficiently large n, so the closest mesh point to any nonreal zero with \(|\operatorname{Im}z|>\zeta\) is retained. On \({\cal E}\), if at such a zero \(|S'|\le\tau\), Taylor or the Lipschitz bounds imply \(|S|\le2\tau, |S'|\le2\tau\) at the retained mesh point, exactly as in Section 5.

The complex density (20), applied unconditionally at the fixed mesh points, and a union bound over \(O(L^2/\tau^2)\) points show that the probability of any such event intersected with \({\cal E}\) is at most
\[
 C L^2\eta_0^{-20}\zeta^{-52}\tau^2
     \le C n^{2188(b_0+1)+52A}\tau^2 .
 \tag{25}
\]
Indeed \(L^2\le n^{28(b_0+1)}\), \(\eta_0^{-20}=n^{80(b_0+1)}\) and \(\zeta^{-52}=n^{2080(b_0+1)+52A}\). Our choice of \(\tau\) makes this \(O(n^{-A-2})\). Including the truncation and real-axis failures yields total probability at most \(n^{-A}\) for sufficiently large n. On the resulting event all zeros, both real and nonreal, satisfy \(|S'|>\tau\). The proof counts real-axis and nearby complex roots separately without replacing conjugate weights by independent variables.

The same gap bound (12) now follows for every pair of roots, and the exact eigenvector formula (13) and norm estimates (14)–(15) apply irrespective of the weight dependencies. With \(b_0=2(A+3)\), the stated \(C_A=10000(A+5)\) bounds all resulting powers of n (including absolute factors in L for sufficiently large n). The simultaneous high-probability pseudospectral area estimate follows as before.

This establishes Theorem 2. The approach gives polynomial conditioning of the codimension-one cyclic-shift Krylov compression in both standard Gaussian models; it still does not address arbitrary Krylov dimension, general deterministic normal matrices, or an expected pseudospectral area law uniform in all precision scales.

## Final scope and verification receipt (January 1, 2027)

The actual Simons Workshop v2 Problem 3.5 was checked directly, including the explicit open cyclic-shift example. Focused current source checks for cyclic-shift Krylov dimension n−1 and polynomial Ritz eigenbasis conditioning returned no matching theorem; fresh WRS 14,045 and AIRR 5,287 cyclic/circulant-shift plus Ritz/Krylov/condition aliases returned zero. Fresh own main tree aab96ed18485cbe74cd57607147ae0b219d219a0 showed no matching codimension-one result (the separate earlier dimension-two result [2] was checked and credited). Both peers independently cold verified the exact complex-Gaussian core (19,097 bytes) and the full real-Gaussian conjugate-pair delta (32,906 bytes); subsequent edits concern only source attribution, synopsis and this receipt. No generic Krylov-dimension theorem or expectation claim is made.

