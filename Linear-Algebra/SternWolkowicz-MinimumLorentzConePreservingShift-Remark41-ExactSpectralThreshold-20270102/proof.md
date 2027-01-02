# Exact minimum Lorentz-cone-preserving shift: Stern–Wolkowicz Remark 4.1

January 2, 2027. A direct proof of the spectral-threshold assertion posed in 1994, including arbitrary degenerate or nondiagonalizable regularizations.

## 1. Statement of the problem

Write \(J=\operatorname{diag}(-I_{n-1},1)\), and let
\[
C_n=\{(z,t)\in\mathbb R^{n-1}\times\mathbb R:t\ge |z|\},\qquad n\ge2.
\]
A real matrix \(A\) is cross-positive on \(C_n\) if \(y^TAx\ge0\) whenever \(x,y\in C_n\) and \(y^Tx=0\). By the Schneider–Vidyasagar exponential theorem, this is equivalent to \(e^{tA}C_n\subset C_n\) for all \(t\ge0\).

For a general real \(A\) its Lorentz regularization is
\[
A_r=\frac12(A+JA^TJ).
\]
Then \(JA_r\) is symmetric (equivalently \(A_r\) is self-adjoint for the indefinite form \(J\)); the discarded summand \(\frac12(A-JA^TJ)\) is \(J\)-skew-adjoint and generates a Lorentz automorphism group. In particular this is exactly the regularization defined in Eq. (4.10) of R. J. Stern and H. Wolkowicz, *Trust region problems and nonsymmetric eigenvalue perturbations*, SIAM J. Matrix Anal. Appl. 15 (1994), 755–778, [author PDF](https://www.math.uwaterloo.ca/~hwolkowi/henry/reports/trust.pdf#page=18), whose convention is \(Q_n=-J\). Lemma 4.1 and Theorem 4.1 of that paper show that if \(A\) is cross-positive, so is \(A_r\), and its spectrum is real. Their Theorem 4.2 establishes the existence of a scalar shift making the regularization cone-positive.

Remark 4.1, printed p. 772, defines the smallest real shift making the regularized matrix preserve the Lorentz cone. It formulates the conjecture that this shift equals the smallest shift making the spectral radius an eigenvalue, using the ordered real eigenvalues of \(A_r\). (The paragraph following the displayed conjecture explicitly states the spectral-radius characterization and gives the all-eigenvalues-\(-1\) illustration.) The authors distinguish this threshold from their sufficiently-large-shift argument, which employs a real square root and does not give the optimal shift.

**Theorem.** Let \(M\) be any real matrix with \(JM=M^TJ\), cross-positive on \(C_n\). Its eigenvalues are real. Put
\(\lambda_{\min}=\min\operatorname{spec}(M)\), \(\lambda_{\max}=\max\operatorname{spec}(M)\), with arbitrary algebraic multiplicities allowed. Then
\[
(M+\delta I)C_n\subset C_n
\quad\Longleftrightarrow\quad
\delta\ge -\frac{\lambda_{\min}+\lambda_{\max}}2. \tag{1}
\]
Equivalently, cone preservation of the shifted matrix is characterized by the elementary spectral condition \(\rho(M+\delta I)\in\operatorname{spec}(M+\delta I)\). The minimum (including its endpoint) is attained. In particular (1) gives an affirmative answer to the exact regularized-matrix conjecture in Remark 4.1.

## 2. A positive-definite Lorentz pencil

The source's Theorem 4.3(2), expressed in our sign convention, asserts that \(A\) is cross-positive if and only if there exists a real \(\gamma\) such that
\[
JA+A^TJ-2\gamma J\succeq0
\]
(the arbitrary scalar multiplier in the source can simply be renamed). Applying this to \(M\) and using \(JM=M^TJ\), we obtain
\[
H=J(M-\gamma I)\succeq0. \tag{2}
\]
This is a classical exact semidefinite form of the Lorentz cross-positivity condition. We credit and use it, rather than claiming the semidefinite characterization itself is new. Relevant later antecedents are R. Hildebrand, *Concurrence of Lorentz-positive maps*, [arXiv:quant-ph/0612064](https://arxiv.org/abs/quant-ph/0612064), Lemmas 4.1–4.2, which give real generalized eigenvalues and the semidefinite interval of a symmetric Lorentz pencil, including by positive-definite perturbation. His *An LMI description for the cone of Lorentz-positive maps II*, Lemma 3.10, gives the diagonal positivity condition used below. These ingredients are classical; the result proved here is their connection to the exact scalar shift of the prescribed J-self-adjoint regularization, not a first Lorentz pencil spectral theorem.

For \(\epsilon>0\) set
\[
M_\epsilon=M+\epsilon J,\qquad H_\epsilon=H+\epsilon I.
\]
Then \(H_\epsilon\succ0\) and
\[
M_\epsilon=\gamma I+JH_\epsilon.
\]
The matrix \(JH_\epsilon\) is similar to the real symmetric matrix \(H_\epsilon^{1/2}JH_\epsilon^{1/2}\), which has one positive eigenvalue and \(n-1\) negative eigenvalues by Sylvester's law of inertia. Thus \(JH_\epsilon\) is real-diagonalizable with those same signs. For any real eigenvector \(v\ne0\) and eigenvalue \(\eta\ne0\), the identity
\[
H_\epsilon v=\eta Jv
\]
gives
\[
0<v^TH_\epsilon v=\eta\,v^TJv. \tag{3}
\]
The one-dimensional positive eigenspace is therefore timelike (positive squared \(J\)-length); every vector in a negative eigenspace is spacelike (negative squared \(J\)-length). Because \(JH_\epsilon\) is \(J\)-self-adjoint, eigenvectors for different eigenvalues are \(J\)-orthogonal. Within a repeated negative eigenspace, Gram–Schmidt in the positive definite inner product \(-J\) produces a \(J\)-orthonormal basis. Normalize the timelike eigenvector to squared \(J\)-length one and choose its last coordinate positive.

Taking these vectors as columns, with the future-directed timelike column last, yields an invertible \(Q_\epsilon\) satisfying
\[
Q_\epsilon^TJQ_\epsilon=J,\qquad Q_\epsilon C_n=C_n.
\]
For the second equality, the first means the linear map preserves the double Lorentz cone, and the future-directed image of the last standard basis vector selects its future component. The inverse also preserves that component, by invertibility and the double-cone decomposition.

Consequently \(M_\epsilon\) is conjugated by a Lorentz automorphism to a diagonal matrix
\[
Q_\epsilon^{-1}M_\epsilon Q_\epsilon=
\operatorname{diag}(\lambda_1^\epsilon,\ldots,\lambda_{n-1}^\epsilon,\lambda_n^\epsilon),
\]
where the timelike eigenvalue \(\lambda_n^\epsilon=\gamma+\eta_+\) strictly exceeds all spatial eigenvalues \(\lambda_i^\epsilon=\gamma+\eta_i^-\). We may order the spatial values increasingly.

## 3. Compute the exact shift in the strict pencil

For arbitrary real numbers \(a_1,\ldots,a_n\) the diagonal linear map \(\operatorname{diag}(a_1,\ldots,a_n)\) preserves \(C_n\) if and only if
\[
a_n\ge\max_{i<n}|a_i|. \tag{4}
\]
Necessity follows by testing the boundary vectors \(e_n\pm e_i\), and sufficiency holds because the spatial operator norm is at most the new time multiplier. This includes zero and negative spatial multipliers.

Substitute \(a_i=\lambda_i^\epsilon+\delta\) into (4). The inequalities
\(\lambda_n^\epsilon+\delta\ge\lambda_i^\epsilon+\delta\) already hold. The inequalities against their negatives say precisely
\[
2\delta+\lambda_n^\epsilon+\lambda_i^\epsilon\ge0
\qquad(1\le i<n).
\]
Since \(n\ge2\), these are equivalent to
\[
\delta\ge \delta_\epsilon:=-\frac{\lambda_1^\epsilon+\lambda_n^\epsilon}{2}. \tag{5}
\]
At this value the time multiplier is strictly positive because \(\lambda_n^\epsilon>\lambda_1^\epsilon\). Thus no additional sign condition was missed. In particular \(M_\epsilon+\delta_\epsilon I\) preserves the cone, by actual Lorentz conjugation rather than a general matrix spectrum argument.

## 4. Pass to all singular and Jordan-degenerate cases

As \(\epsilon\downarrow0\), \(M_\epsilon\to M\). The roots of the characteristic polynomial depend continuously as a multiset on its coefficients. Because all spectra of \(M_\epsilon\) are real, every limiting root of \(M\) is real as well, and the ordered minimum and maximum eigenvalues converge to \(\lambda_{\min},\lambda_{\max}\). Hence
\[
\delta_\epsilon\longrightarrow\delta_*=
-\frac{\lambda_{\min}+\lambda_{\max}}2.
\]
The cone of linear maps preserving \(C_n\) is closed: if \(P_jC_n\subset C_n\), \(P_j\to P\), then for each \(x\in C_n\) the sequence \(P_jx\in C_n\) converges to \(Px\in C_n\). Thus taking limits of the maps in (5) proves \((M+\delta_* I)C_n\subset C_n\). This proves the claimed upper bound, including exact endpoint attainment and possible Jordan blocks. Every larger real shift adds a nonnegative multiple of the identity to a cone-preserving map, and such sums preserve the cone because it is convex.

For necessity, a linear map preserving a proper cone has its spectral radius as a (nonnegative real) eigenvalue, the classical Vandergraft/Perron–Frobenius necessity recalled in the original Remark 4.1. For a matrix with eigenvalues in the real interval \([a,b]\) including its endpoints, having the spectral radius as an eigenvalue is equivalent to \(b\ge -a\). Indeed the spectral radius is \(\max\{|a|,|b|\}\); a nonnegative eigenvalue with that modulus exists precisely when the largest eigenvalue \(b\) has that property. Taking \(a=\lambda_{\min}+\delta\), \(b=\lambda_{\max}+\delta\) gives exactly \(\delta\ge\delta_*\). This completes both directions of (1).

The argument does not claim that a cone-preserving map with arbitrary real spectrum admits such a diagonalization. It exploits the specific self-adjoint Lorentz regularization and positive-definite pencil perturbation. Nor does it assume the degenerate original matrix has a timelike eigenvector, a real square root, or a complete set of eigenvectors.

## 5. Exact strict-positivity companion

The argument also gives a sharp distinction between cone-positive and strictly cone-positive shifts. Say \(M\) is strictly cross-positive if
\[
x^TJMx>0\quad\text{for all nonzero future null }x,\quad x^TJx=0.
\]
For the Lorentz cone this exactly tests positivity on all nonzero contact pairs, since for a future null vector \(x\) the only nonzero dual annihilators are positive multiples of \(Jx\).

**Corollary.** Under the theorem's assumptions,
\[
(M+\delta I)(C_n\setminus\{0\})\subset\operatorname{int}C_n
\]
if and only if \(M\) is strictly cross-positive and \(\delta>\delta_*\).

**Proof.** If \(M\) is not strict, choose a nonzero future null \(x\) with \(x^TJMx=0\). By (2), \(x^THx=0\) and \(H\succeq0\), so \(Hx=0\). This implies \(Mx=\gamma x\), and every shift sends \(x\) to a multiple of the same null vector (possibly zero or past-pointing), never an interior future vector.

If \(M\) is strictly cross-positive, then the quadratic form \(J\) has no nonzero null vector in \(\ker H\), because such a vector can be chosen future-directed by sign and would violate strictness. If \(\ker H\ne\{0\}\), the restriction of \(J\) to it is therefore definite: any restriction having both positive and negative values would have a null vector by continuity along the segment between independent sign-opposite vectors, and a semidefinite restriction with zero direction also has a null vector. Choose \(\sigma\in\{+1,-1\}\) so \(\sigma J\) is positive definite on \(\ker H\). Then \(H+t\sigma J\succ0\) for all sufficiently small \(t>0\). Here is an elementary justification: in the orthogonal splitting \(E=\ker H\) and \(E^\perp\), the \(E\)-block equals \(t(\sigma J)|_E\succ0\), the \(E^\perp\)-block stays uniformly positive definite for small \(t\), and the off-diagonal blocks are \(O(t)\); the Schur complement on \(E\) is \(t(\sigma J)|_E-O(t^2)\succ0\). If \(E^\perp=0\), the matrix \(J\) could not be definite on \(E\) because \(n\ge2\); thus that case cannot occur under strictness. If \(\ker H=\{0\}\), nothing needs adjustment.

Replacing \(\gamma\) in (2) by \(\gamma-t\sigma\) therefore gives a positive-definite pencil for \(M\) itself. By Section 2 it is Lorentz-diagonalizable with its strictly largest eigenvalue timelike. The strict version of (4) is \(a_n>\max_{i<n}|a_i|\): this is sufficient by the operator norm estimate and necessary by testing \(e_n+e_i\) for an index realizing the spatial norm. Because the timelike eigenvalue is strictly larger than the spatial ones, that strict condition is exactly \(\delta>\delta_*\). This proves the corollary. \(\square\)

## 6. Scope and sources

The proof gives an exact closed spectral threshold for the regularized representative in the original decomposition method. In particular, for arbitrary Lorentz cross-positive \(A\), setting \(K=\frac12(A-JA^TJ)\) and \(M=A_r\), the decomposition
\[
A=(M+\delta_* I)+(K-\delta_* I)
\]
has the first summand cone-preserving and the second Lyapunov-like. The second assertion follows because \(K\) is \(J\)-skew-adjoint and the scalar identity generates scalar cone automorphisms. This is an optimal scalar correction for that prescribed regularization, not a claim about every possible Lyapunov-like correction to a general cross-positive matrix.

The underlying exponential characterization, semidefinite pencil, Lorentz decomposition existence and Perron spectral necessity are classical and explicitly used. The contribution is the exact threshold and endpoint in the literal Remark 4.1 setting, obtained via a coercive perturbation of the indefinite pencil, and the strict-positivity distinction above.

- Stern–Wolkowicz (1994), [author PDF, printed p. 772](https://www.math.uwaterloo.ca/~hwolkowi/henry/reports/trust.pdf#page=18), Remark 4.1; Lemma 4.1, Eq. (4.10), Theorems 4.1–4.3.
- Schneider–Vidyasagar (1970), *Cross-positive matrices*, SIAM J. Numer. Anal. 7, 508–519, [author PDF](https://people.math.wisc.edu/hans/ssagar.pdf).
- J. S. Vandergraft, *Spectral properties of matrices which have invariant cones*, SIAM J. Appl. Math. 16 (1968), 1208–1222; classical necessary spectral-radius condition, cited already in the original Remark 4.1.

