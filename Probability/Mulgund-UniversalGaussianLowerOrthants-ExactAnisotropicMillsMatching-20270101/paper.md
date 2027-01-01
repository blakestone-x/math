# Exact universal lower-orthant thresholds under rank-one covariance domination

Blake Stone — January 1, 2027

## Abstract

We resolve Open Problem 8.3 of Abhijeet Mulgund's 2026 paper on Gaussian maxima: for every dimension \(m\ge3\), the only finite threshold vectors for which every correlation matrix \(R\succeq {\bf1}{\bf1}^{\mathsf T}/m\) gives a lower-orthant probability at least its independent counterpart are the constant vectors. Every nonconstant vector fails already at positive definite matrices arbitrarily close to independence. The necessity proof is an infinitesimal Gaussian density calculation and a rank-one Schur complement. We also prove the full anisotropic extension: for a fixed unit vector \(u\), if all its coordinates are nonzero with the same sign, the universal thresholds under \(R\succeq uu^{\mathsf T}\) are exactly those whose coordinatewise Gaussian inverse Mills ratios are proportional to \(|u|\). If the unit vector has mixed signs or a zero coordinate, no finite vector works in dimensions at least three. The one- and two-dimensional exceptions are explicit. The anisotropic sufficiency proof extends Mulgund's centered-factor variational construction, with its classical Gaussian product inputs fully credited.

## 1. Source and theorem

For a finite real vector \(t=(t_1,\ldots,t_m)\) and correlation matrix R (positive semidefinite, diagonal entries one), write
\[
P_R(t)=\Pr\{X_i\le t_i\ \forall i\},\quad X\sim N(0,R),\qquad P_I(t)=\prod_{i=1}^m\Phi(t_i).
\]
Here \(\Phi,\varphi\) are the standard Gaussian CDF and density, and
\[
r(s)=\frac{\varphi(s)}{\Phi(s)}>0
\]
is its lower-tail inverse Mills ratio. All threshold coordinates in this note are finite real numbers; there are no infinite threshold coordinates.

Mulgund, *Stochastic Domination of Gaussian Maxima: A Resolution of the Weak Simplex Conjecture*, arXiv:2607.14087v4, §8, Open Problem 8.3, explicitly asks for all such vectors with \(P_R(t)\ge P_I(t)\) for every correlation matrix \(R\succeq J/m\), where \(J={\bf1}{\bf1}^{\mathsf T}\). Theorem 2.1 of that manuscript proves the constant-vector case; its Remark 2.2 gives a counterexample to the unrestricted unequal-threshold statement. We use its exact published-source version:

https://arxiv.org/html/2607.14087v4 (actual §8 lines 731–738, and Theorem 2.1 lines 154–170).

**Theorem 1 (universality and its exact anisotropic form).** Let \(u\in\mathbb R^m\) have Euclidean norm one. Define
\[
\mathcal C(u)=\{R:\ R\text{ is a real correlation matrix},\ R-uu^{\mathsf T}\succeq0\}.
\]
For \(m\ge3\), the inequality \(P_R(t)\ge P_I(t)\) for every \(R\in\mathcal C(u)\) holds if and only if all coordinates of u have the same nonzero sign and
\[
(r(t_1),\ldots,r(t_m))=c\, (|u_1|,\ldots,|u_m|)
\quad\text{for some }c>0.
\tag{1}
\]
When (1) holds, \(P_R(t)>P_I(t)\) for every \(R\in\mathcal C(u)\setminus\{I\}\), including singular R. Whenever the universality condition fails there are positive definite matrices in \(\mathcal C(u)\) arbitrarily close to I for which \(P_R(t)<P_I(t)\).

For \(m=2\), every finite threshold vector works if \(u_1u_2\ge0\); no finite threshold vector works if \(u_1u_2<0\). In the former case the inequality is strict for every admissible nonidentity covariance. For \(m=1\) every threshold works and the only correlation matrix is I.

For \(u={\bf1}/\sqrt m\) and \(m\ge3\), (1) is equivalent to \(t_1=\cdots=t_m\) because r is strictly decreasing. This resolves Open Problem 8.3 exactly. In dimension two its original covariance family admits all finite thresholds, so that exceptional dimension is not subject to the same rigidity.

In addition, the sufficiency theorem gives the following directly testable asymmetric inequality for any positive-dimensional Gaussian vector with unit coordinate variances:
\[
R\succeq\frac{a_0a_0^{\mathsf T}}{\|a_0\|^2},
\qquad a_{0,i}=r(t_i)
\quad\Longrightarrow\quad
P_R(t)\ge\prod_i\Phi(t_i),
\tag{2}
\]
with equality if and only if \(R=I\). Condition (2) is a sufficient condition for the comparison at each specified pair \((R,t)\); we do not claim its necessity for that single-pair comparison. The exact necessity in Theorem 1 is for universality over the specified rank-one-dominated covariance class. For unequal thresholds, (2) is a genuinely asymmetric version of the common-threshold comparison, not a claim that \(R\succeq J/m\) suffices.

## 2. First variation at independence

We give a self-contained derivative argument. Let A be a real symmetric \(m\times m\) matrix with zero diagonal. For small real \(\epsilon\), \(R_\epsilon=I+\epsilon A\) is positive definite with diagonal one. Its Gaussian density is
\[
f_\epsilon(x)=(2\pi)^{-m/2}\det(I+\epsilon A)^{-1/2}
     \exp[-x^{\mathsf T}(I+\epsilon A)^{-1}x/2].
\]
The derivative at zero is
\[
\left.\frac{d}{d\epsilon}f_\epsilon(x)\right|_0
 =\frac12 (x^{\mathsf T}Ax-\operatorname{tr}A)f_0(x)
 =\sum_{i<j} A_{ij}x_ix_j f_0(x).
\]
The derivative can be interchanged with integration on the lower orthant: in a fixed sufficiently small neighborhood of zero all eigenvalues of \(I+\epsilon A\) are between positive constants, and differentiating the density gives a bound by a constant times \((1+\|x\|^2)e^{-c\|x\|^2}\) for some \(c>0\). This is integrable. Independence and
\(\int_{-\infty}^{t_i}x\varphi(x)\,dx=-\varphi(t_i)\)
therefore give
\[
\left.\frac{d}{d\epsilon}P_{I+\epsilon A}(t)\right|_0
 =P_I(t)\sum_{i<j}A_{ij}r(t_i)r(t_j).
\tag{3}
\]
This is the independence specialization of Plackett's classical covariance derivative formula, R.L. Plackett, *A reduction formula for normal multivariate integrals*, Biometrika 41 (1954), 351–360, equations (4)–(6). No assertion of a new general derivative formula is made.

A zero-diagonal symmetric direction A with \(u^{\mathsf T}Au>0\) is feasible for a sufficiently short positive interval of \(\epsilon\). To prove this, use the orthogonal decomposition \(\mathbb R^m=\mathbb R u\oplus u^\perp\). In these coordinates put \(a=u^{\mathsf T}Au>0\), \(b\) for the off-diagonal block \(P_{u^\perp}Au\), and C for the restriction to \(u^\perp\). Then
\[
I+\epsilon A-uu^{\mathsf T}
=\begin{pmatrix}
\epsilon a&\epsilon b^{\mathsf T}\\
\epsilon b&I+\epsilon C
\end{pmatrix}.
\]
For \(\epsilon\|A\|\le1/2\) the lower right block is positive definite and its inverse norm at most two. The Schur complement of that block is bounded below by
\[
\epsilon a-\epsilon^2 b^{\mathsf T}(I+\epsilon C)^{-1}b
 \ge \epsilon a-2\epsilon^2\|A\|^2>0
\]
for all sufficiently small positive \(\epsilon\). Hence \(R_\epsilon-uu^{\mathsf T}\) is actually positive definite in this interval. Also \(R_\epsilon\) is positive definite, its diagonal is one, and it tends to I. Thus (3) along every such direction provides a necessary local test for universality. If its derivative is strictly negative then every sufficiently small positive \(\epsilon\) in the interval produces a strict counterexample.

## 3. Necessity in dimensions at least three, and low dimensions

Fix \(m\ge3\). Denote the vectors of offdiagonal weights indexed by unordered pairs by
\[
c_{ij}=u_i u_j,\qquad d_{ij}=r(t_i)r(t_j)>0,\quad i<j.
\]
If c is nonzero and there is a vector of real entries \((A_{ij})_{i<j}\) with \(c\cdot A>0\) and \(d\cdot A<0\), extend it symmetrically with zero diagonal. Then \(u^{\mathsf T}Au=2c\cdot A>0\), but (3) is negative. The feasibility and failure just proved contradict universality.

For a nonzero c, such a separating direction exists exactly when d is not a nonnegative multiple of c. For clarity project d onto \(c^\perp\). If the perpendicular part d_perp is nonzero, take the unordered entries
\[
A=-d_{\perp}+\eta c,\quad \eta>0 \text{ sufficiently small}.
\]
Then \(c\cdot A=\eta\|c\|^2>0\), while \(d\cdot A=-\|d_\perp\|^2+\eta d\cdot c<0\). If d is a negative multiple of c, use \(A=c\). Conversely a nonnegative scalar multiple has nonnegative pairing wherever c has positive pairing. Since every d entry is positive, the scalar multiple in the universality case must be strictly positive.

Consequently if c is nonzero and the comparison is universal, there exists \(\kappa>0\) such that
\(r(t_i)r(t_j)=\kappa u_i u_j\) for all i<j. This requires every pair product \(u_i u_j>0\), thus all coordinates of u have the same nonzero sign. Defining \(v_i=r(t_i)/|u_i|>0\) gives \(v_i v_j=\kappa\) for every distinct pair. Since \(m\ge3\), comparing the pairs \((i,j)\) and \((i,\ell)\) proves \(v_j=v_\ell\) and hence every \(v_i=\sqrt\kappa\). This is exactly condition (1).

The remaining possibility c=0 means the unit vector u has exactly one nonzero coordinate, of absolute value one. Then the corresponding coordinate of R must be independent of all the others: \(R-uu^{\mathsf T}\) has zero diagonal entry there, and a positive semidefinite matrix with a zero diagonal entry has the entire row and column zero (each 2×2 principal minor is nonnegative). Among the other \(m-1\) coordinates choose two, which is possible since \(m\ge3\). Take R block diagonal with the independent u-coordinate, all other coordinates independent except for correlation \(-\epsilon\) between the chosen two. This is a positive definite correlation matrix satisfying \(R\succeq uu^{\mathsf T}\) for \(0<\epsilon<1\). By (3) the derivative at independence along this direction is negative, because the corresponding d entry is positive. Hence again there are strict counterexamples arbitrarily close to I. This completes the necessity including zero or mixed-sign u.

For \(m=2\), write the offdiagonal correlation as \(\rho\in[-1,1]\). Because \(u_1^2+u_2^2=1\), the 2×2 principal determinant of \(R-uu^{\mathsf T}\) is
\[
u_1^2u_2^2-(\rho-u_1u_2)^2 .
\]
Its diagonal entries \(u_2^2,u_1^2\) are nonnegative, so admissibility is exactly
\[
|\rho-u_1u_2|\le |u_1u_2|.
\]
If \(u_1u_2=0\), only independence is allowed. If \(u_1u_2>0\), the admissible range is \([0,2u_1u_2]\), and the standard bivariate Gaussian lower-orthant CDF is strictly increasing in its correlation on \((-1,1)\) for any finite thresholds. At singular endpoints the same non-strict monotonicity follows by continuity, and strictness relative to independence for \(\rho=1\) follows by comparison to an interior positive correlation. Thus all finite thresholds work. If \(u_1u_2<0\), the admissible interval \([2u_1u_2,0]\) includes negative values arbitrarily close to zero; (3) then shows all finite thresholds fail. The bivariate monotonicity just used is the bivariate Plackett (equivalently Slepian covariance-comparison) formula, with derivative equal to the positive bivariate Gaussian density at the thresholds. The \(m=1\) assertion is immediate.

Finally, \(r'(s)=-r(s)(s+r(s))<0\): the identity \(\mathbb E[Z\mid Z\le s]=-r(s)\) for a standard normal Z gives \(s+r(s)=\mathbb E[s-Z\mid Z\le s]>0\). Thus for the original \(u={\bf1}/\sqrt m\) the necessity reduces exactly to equality of all thresholds. This part of Open Problem 8.3 requires no new Gaussian product inequality.

## 4. Sufficiency: the anisotropic centered-factor construction

We use the exact established centered Gaussian product and one-dimensional potential calculations from the actual Mulgund manuscript cited in §1. Specifically its Lemma 4.1 (specialization of Milman–Nakamura–Tsuji's centered Gaussian forward–reverse Brascamp–Lieb theorem) states that for any correlation matrix R and bounded nonnegative log-concave one-dimensional factors \(f_i\) with positive Gaussian mass and \(\int zf_i(z)\,d\gamma(z)=0\), one has
\[
\mathbb E\prod_i f_i(X_i)\ge \prod_i\int f_i\,d\gamma,\qquad X\sim N(0,R).
\tag{4}
\]
It holds even for singular R. Its Proposition B.5 provides the strict form for truncated exponentials \(e^{a_i z}\mathbf1_{z\le b_i}\) with \(a_i,b_i>0\) and these same centering conditions, whenever \(R\ne I\); this strict product inequality is also independently proved by Su et al., arXiv:2608.19093, Lemma 10, as credited by Mulgund. We do not reprove or claim priority for either form of the Gaussian product inequality.

Recall from Mulgund Lemma 5.2 and Proposition 5.3 the functions
\[
H(s)=s+r(s),\qquad
\mathcal F(H(s))=\log\Phi(s)+\tfrac12 r(s)^2.
\]
The function \(H:\mathbb R\to(0,\infty)\) is a strictly increasing bijection, and \(\mathcal F:(0,\infty)\to(-\infty,0)\) is a strictly increasing strictly concave bijection with
\[
\mathcal F'(H(s))=r(s)>0 .
\tag{5}
\]
In particular \(\mathcal F(b)\to-\infty\) as \(b\downarrow0\), and \(\mathcal F(b)<0\) for finite \(b>0\). These exact potential properties follow from the source Proposition 5.3 and Appendix A. The centered factor with endpoint \(b=H(s)\) and tilt \(a=r(s)\) has Gaussian mass
\[
\int e^{az}\mathbf1_{z\le b}\,d\gamma(z)
=e^{a^2/2}\Phi(s)
\]
and zero first moment, by Gaussian completion of the square. We retain the source notation and cite its precise formulas rather than claiming new one-dimensional calculus.

Suppose now u has all coordinates of the same nonzero sign and the inverse Mills vector \(a_0=(r(t_i))_i\) satisfies \(a_0=c|u|\), \(c>0\). The covariance class is unchanged on replacing u by −u, so assume u is coordinatewise positive and \(a_0=cu\). Because \(R-uu^{\mathsf T}\succeq0\), choose any real factorization
\[
R=uu^{\mathsf T}+VV^{\mathsf T},
\]
with V an \(m\times k\) matrix; k can be zero. No inverse of R is needed. For scalar z and \(w\in\mathbb R^k\), on the open convex domain
\[
\mathcal D=\{(z,w):b_i=t_i+u_i z+(Vw)_i>0\text{ for every }i\}
\]
define
\[
\mathcal J(z,w)=\sum_{i=1}^m \mathcal F(b_i)-\tfrac12(z^2+\|w\|^2).
\tag{6}
\]
This is the anisotropic counterpart of Mulgund's §5.3 functional (46). The domain is nonempty because \(u_i>0\) for all i, so sufficiently large z with w=0 is admissible; in fact the specific trial point \((c,0)\) is admissible since \(t_i+c u_i=H(t_i)>0\). The functional is strictly concave by the negative definite quadratic term and the concavity of \(\mathcal F\) on the affine positive endpoints. It tends to \(-\infty\) as \(\|(z,w)\|\to\infty\) since every \(\mathcal F(b_i)\le0\); at any finite boundary point of its domain at least one \(b_i\to0\), so \(\mathcal F(b_i)\to-\infty\) and all other terms are nonpositive. Hence its nonempty upper level sets are compact subsets of the domain, establishing a maximizer \((z_*,w_*)\) in the interior, unique by strict concavity.

At that maximizer write \(b_i=t_i+u_i z_*+(Vw_*)_i>0\), \(s_i=H^{-1}(b_i)\), \(a_i=\mathcal F'(b_i)=r(s_i)>0\). Differentiating (6) with respect to z and w gives
\[
z_*=u^{\mathsf T}a,\qquad w_*=V^{\mathsf T}a,\qquad
b=t+u(u^{\mathsf T}a)+V(V^{\mathsf T}a)=t+Ra.
\tag{7}
\]
Also \(z_*^2+\|w_*\|^2=a^{\mathsf T}Ra\). At these compatible factors the value of the functional is exactly
\[
\mathcal J(z_*,w_*)=\sum_i\log\Phi(s_i)+\tfrac12 a^{\mathsf T}(I-R)a .
\tag{8}
\]

Apply (4) to \(f_i(x)=e^{a_i x}\mathbf1_{x\le b_i}\). The factors are bounded (since \(a_i>0\), the supremum is at the finite endpoint), log-concave, and centered by (5). We obtain
\[
\mathbb E[e^{a^{\mathsf T}X}\mathbf1_{X\le b}]
 \ge e^{\|a\|^2/2}\prod_i\Phi(s_i).
\tag{9}
\]
The Gaussian shift identity, valid for a singular covariance as well, gives the left side as
\[
e^{a^{\mathsf T}Ra/2}P_R(b-Ra)
=e^{a^{\mathsf T}Ra/2}P_R(t).
\]
For instance realize \(X=R^{1/2}Z\) with standard normal Z and complete the square in its nondegenerate standard normal density, which shifts X by \(Ra\); (7) then yields the second equality. Consequently (8)–(9) give \(P_R(t)\ge \exp(\mathcal J(z_*,w_*))\).

Evaluate (6) at the admissible trial point \((c,0)\). Then \(b_i=t_i+c u_i=H(t_i)\), and because u is unit \( \|a_0\|^2=c^2\). Therefore
\[
\begin{split}
\mathcal J(c,0)
 &=\sum_i\mathcal F(H(t_i))-\tfrac12 c^2\\
 &=\sum_i\log\Phi(t_i)+\tfrac12\|a_0\|^2-\tfrac12 c^2
 =\log P_I(t).
\end{split}
\tag{10}
\]
Maximality and (8)–(10) prove the desired inequality. When \(R\ne I\), the actual Proposition B.5 of Mulgund makes (9) strict for these factors (all tilts and endpoints are strictly positive); hence \(P_R(t)>P_I(t)\) even for a singular R. Independence is plainly equality. This proves sufficiency and exact equality, including the standalone criterion (2) by taking \(u=a_0/\|a_0\|\).

Notice that the domain and stationarity arguments did not require \(t_i\) to be positive or equal, and in particular the trial point exists for all finite \(t_i\) because \(H(t_i)>0\). This also shows that the proof is not a limiting approximation from a common threshold. It extends the source's adaptive centering calculation in its exact variables: the common constant direction is replaced by the normalized heterogeneous inverse Mills direction.

## 5. Scope, priority, and antecedents

The original universality problem and its constant-threshold solution are Mulgund's §8 Open Problem 8.3 and Theorem 2.1, explicitly cited above. The positive common-threshold result need not be reproved to settle that original question: Sections 2–3 alone, combined with his result, give the full classification for \(m\ge3\). Section 4 separately strengthens it by identifying the genuinely asymmetric rank-one covariance bound and exact universality/equality.

The derivative mechanism is the classical Plackett covariance derivative and the low-dimensional positive-correlation comparison is classical Slepian/Plackett. Classical Šidák–Khatri and Royen Gaussian correlation inequalities concern centered symmetric events or associated log-concave structures and do not themselves give the unrestricted one-sided asymmetric comparison. Mulgund's Lemma 4.1 explicitly derives the centered product inequality from Milman–Nakamura–Tsuji's forward–reverse Brascamp–Lieb Theorem 1.10, and his Appendix B and the independently credited Su et al. strict rectangle route supply the strict tilted-product case. Our sufficiency is an adaptation of his exact §5.3 variational construction with these inputs, not a first centered Gaussian product inequality, strict product inequality, or common-threshold theorem. The new mathematical content is the tangent obstruction proving necessity, the matching anisotropic trial point, and the full classification for arbitrary unit rank-one domination vectors.

Available own-repository and raw registry checks, as well as broad current searches for the original question, inverse Mills rank-one covariance domination, and unequal lower-orthant thresholds, returned no identical classification or asymmetric criterion. The exact priority scope is that of the displayed statements (1)–(2); adjacent Gaussian comparison, approximation and coding theorems are not claimed as new. No claim is made for nonlinear covariance restrictions unrelated to the unit rank-one class or for an equality condition with individual infinite thresholds.
