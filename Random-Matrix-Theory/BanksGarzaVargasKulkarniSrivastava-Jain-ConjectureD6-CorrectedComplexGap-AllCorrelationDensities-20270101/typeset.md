# Jain's complex eigenvalue-gap conjecture: exact density scaling, a polynomial gap theorem, and all-order correlation bounds

Blake Stone — January 1, 2027.

## Abstract

The complex eigenvalue-gap conjecture of Vishesh Jain, recorded as Conjecture D.6 in Banks–Garza-Vargas–Kulkarni–Srivastava's *Pseudospectral Shattering* (Foundations of Computational Mathematics, 2023), asks for a uniform polynomial small-gap bound for matrices of independent complex entries with densities bounded by \(K\), without moment or centering assumptions. The printed scale \(t/K\) is false if the polynomial is universal over all \(K>0\); a rescaled bounded ensemble already disproves it. At the natural two-dimensional density scale \(t/\sqrt K\), we prove the precise bound \(\frac{\pi}{2}n^2(n-1)t^2\), and hence the printed conclusion for \(K\ge1\). The proof combines the spectral-projector gradient of an eigenvalue difference, the complex area formula in one entry, and an explicit algebraic bound on the valence of that difference for a rank-one entry perturbation. It uses no norm, tail, centering, identical-law, or finite-moment assumption. The method also proves a hierarchy of globally bounded factorial correlation densities of any order, including eigenvalue differences and eigenvalue-condition-number-weighted local intensity, by a multivariable Jacobian and Bézout argument. In dimension two an independent direct calculation gives the sharper, uniformly optimal fourth-power small-gap order. The classical area formula, spectral perturbation identities and Bézout bounds are antecedents; the result concerns arbitrary independent complex entry densities and is not a new Gaussian-specific estimate.

## 1. Statement of the historical question and scale correction

Let \(n\ge2\), and let \(M\in\mathbb C^{n\times n}\) be a random matrix whose entries are independent and each have a density with respect to planar Lebesgue measure \(dA\). They may have different laws and arbitrary means or no finite moments. Write
\[
    \operatorname{gap}(M)=\min_{i\ne j}|\lambda_i-\lambda_j|
\]
with the eigenvalues listed with algebraic multiplicity.

The published paper [B], *Pseudospectral Shattering, the Sign Function, and Diagonalization in Nearly Matrix Multiplication Time*, FoCM 23 (2023), 1959–2047, Appendix D §D.2, directly records in Conjecture D.6 (attributed to Vishesh Jain) a universal polynomial bound on \(\mathbb P(\operatorname{gap}(M)<t/K)\), for all \(t>0\) and \(K>0\), when each density on \(\mathbb C\) is bounded by \(K\). Its polynomial in \(n,t\) must vanish at \(t=0\). The source's prior Proposition D.5 establishes a quadratic bound for complex Gaussian perturbations, and introduces Conjecture D.6 because its proof uses Gaussian-specific ingredients. The primary published text can be seen in the actual author's/publisher's archived PDF [B, Appendix D, last paragraph before references]; there is no \(K\ge1\) restriction or square root on \(K\) in that printed conjecture.

As a literal universal assertion over all \(K>0\), its scale is inconsistent with two-dimensional density scaling. To see this take independent uniform unit-disk complex entries forming a two by two matrix \(M_1\), and let \(M_s=sM_1\), \(s\ge1\). The entry densities of \(M_s\) are bounded by \(K_s=(\pi s^2)^{-1}\). Its eigenvalues have absolute value at most \(2s\) by the norm bound, hence its gap is at most \(4s\) surely. Take \(t_s=s^{-1/2}\). Then
\[
             t_s/K_s=\pi s^{3/2}>4s
\]
for all sufficiently large \(s\). The corresponding gap event has probability 1, while every fixed polynomial \(\operatorname{poly}(2,t_s)\) vanishing at \(t=0\) tends to zero. Thus a polynomial universal over all values of \(K\) cannot exist at the printed scale. If \(K\) were held fixed and constants allowed to depend on it, that would be a different assertion. The natural dimensionless small-gap parameter for densities on \(\mathbb C\) is \(r\sqrt K\), invariant under scalar multiplication of the matrix and rescaling of the same bound on its entry densities.

Here is the positive result, with even a weighted version for arbitrary entry-specific density bounds \(K_{ab}\).

**Theorem 1 (pair differences).** For every Borel \(D\subset\mathbb C\),
\[
 \mathbb E\!\sum_{i\ne j}1_{\{\lambda_i-\lambda_j\in D\}}
       \le (n-1)\!\sum_{a,b}K_{ab}\ |D|,                            \tag{1}
\]
where \(|D|\) is planar area. In particular the mean *ordered pair-difference measure* has an everywhere uniform \(L^\infty\) density bound. If all \(K_{ab}\le K\), then for every \(r>0\)
\[
 \boxed{\quad
       \mathbb P\{\operatorname{gap}(M)<r\}
          \le \min\left(1,\frac\pi2\,n^2(n-1)K r^2\right) .
       \quad}                                                        \tag{2}
\]
In fact the expected number of *unordered* pairs at distance less than \(r\) has the upper bound on the right before taking the minimum with one.

Consequently the corrected-scale version of Conjecture D.6,
\[
 \mathbb P\{\operatorname{gap}(M)<t/\sqrt K\}
          \le \min\left(1,\frac\pi2 n^2(n-1)t^2\right),
\]
holds for all \(K>0\) with no hidden assumptions. At the printed scale \(t/K\) the same polynomial works uniformly for \(K\ge1\), or with prefactor \(1/K\) for a specified fixed \(K>0\). The theorem is not asserted to have the optimal \(n\) or \(r\) dependence in all dimensions. Section 4 gives the sharp fourth-power order when \(n=2\).

The main proof of Theorem 1 in Section 2 is independent of the later multivariable Bézout argument.

## 2. Proof of the pair theorem

### 2.1 Spectral derivatives and a uniform Jacobian lower bound

The joint distribution of the \(n^2\) complex entries is absolutely continuous, so \(M\) is almost surely simple: the discriminant of the characteristic polynomial is a nonzero complex polynomial in the entries (diagonal matrices with distinct diagonal values give nonzero examples). A nonzero complex polynomial has a Lebesgue-null zero set, by the one-variable result and induction/Fubini.

In a neighborhood of any simple matrix, the eigenvalues can be labeled holomorphically by the complex implicit function theorem. Let \(P_i\) denote the spectral projector onto the eigenline of \(\lambda_i\), which need not be orthogonal. The derivative in a matrix direction \(E\) is
\[
             d\lambda_i(E)=\operatorname{tr}(P_i E).                \tag{3}
\]
For example choose local left and right eigenvectors with bilinear pairing equal to one and differentiate the eigenvalue equation; this gives (3), equivalently obtainable from the polynomial spectral projector. For the ordered difference \(w_{ij}=\lambda_i-\lambda_j\), its complex derivative in the single entry \(M_{ab}\) is \((P_i-P_j)_{ba}\). The projectors are diagonal in an eigenbasis, so the eigenvalues of \(P_i-P_j\) are \(1,-1,0,\ldots,0\). Complex Schur triangularization, which preserves the Frobenius norm, implies
\[
       \sum_{a,b}|\partial_{ab} w_{ij}|^2
            =\|P_i-P_j\|_F^2\ge2.                                 \tag{4}
\]
This argument does not require orthogonal eigenvectors or a bound on their condition number. In particular,
\[
  2\sum_{i\ne j}1_{\{w_{ij}\in D\}}
    \le \sum_{a,b}\sum_{i\ne j}
               1_{\{w_{ij}\in D\}}|\partial_{ab}w_{ij}|^2 .          \tag{5}
\]
The sum of squares, rather than just the biggest derivative, is essential to the \(n^3\) bound.

### 2.2 Uniform valence in one complex entry

Fix an entry position \((a,b)\), fix every other entry to a realization from its distribution, and use \(z\in\mathbb C\) for that one entry. The characteristic polynomial has the form
\[
                       p(\lambda)+z q(\lambda)                    \tag{6}
\]
with \(p\) monic of degree \(n\), \(q\) of degree at most \(n-1\) or identically zero. This follows from the determinant expansion in one entry. For almost every fixed array of other entries, the simple-spectrum exceptional set in \(z\) is finite (or empty). Indeed Fubini gives that for almost every such array the discriminant vanishes at a set of conditional probability zero. If the discriminant polynomial were identically zero in \(z\), its conditional probability would be one. Thus it is not identically zero for the arrays we need, and its zero set is finite.

On the open simple-spectrum slice each pair of locally holomorphic distinct eigenvalue branches defines an analytic difference \(w_{ij}(z)\). A regular preimage of \(w\) means the triple consisting of \(z\) and the ordered pair of its eigenvalues with difference \(w\), with the branch derivative nonzero in this entry. The number of regular preimages of any fixed \(w\ne0\) is at most \(2n-2\). If \(q=0\), all eigenvalues are constant in \(z\) on the slice, so this assertion is immediate.

Otherwise consider the ordered pair \((\lambda+w,\lambda)\). Eliminating \(z\) between the two equations (6) gives
\[
 F_w(\lambda)
      =p(\lambda+w)q(\lambda)-p(\lambda)q(\lambda+w)=0.               \tag{7}
\]
The polynomial has degree at most \(n+\deg q-1\le2n-2\) by cancellation of the highest term. It is not identically zero: otherwise the rational function \(p/q\) would have nonzero complex period \(w\). A rational function with a finite pole cannot have a nonzero period, because translating by repeated multiples of the period would give infinitely many poles. A rational function without finite poles is a polynomial, and a nonconstant polynomial has no nonzero period by subtracting its leading shifted term. Here \(p/q\) is nonconstant because \(p\) has strictly greater degree than \(q\). This proof also covers common factors in \(p,q\).

For each root \(\lambda\) of (7), if at least one of \(q(\lambda),q(\lambda+w)\) is nonzero, the corresponding characteristic equation fixes \(z\) uniquely. There is consequently at most one simple ordered eigenpair with those two values on that slice. If both values of \(q\) vanish, the existence of the eigenpair implies both corresponding values of \(p\) vanish as well. Each is then a common root of \(p\) and \(q\), and is an eigenvalue for every \(z\). At a simple-spectrum point its locally holomorphic eigenvalue branch is that fixed value by uniqueness in the implicit function theorem. Both derivatives are zero, so their difference does not give a regular preimage. This fully disposes of constant branches, including the case of only one constant branch (which belongs to the first, nonzero-\(q\) case). For \(w=0\) there are no ordered distinct simple eigenvalues of that difference. Thus the uniform regular-preimage bound is proved for every target difference.

### 2.3 Area formula and conditioning

We apply the complex area formula. For a holomorphic function \(f\) on an open subset of \(\mathbb C\), its real Jacobian is \(|f'|^2\). The change-of-variables formula gives the integral of this squared derivative on the preimage of a Borel target as the integral over that target of the number of regular preimages. For completeness, the noncritical set admits a countable open cover of charts on which \(f\) is one-to-one by the inverse function theorem. Partition that cover into disjoint measurable pieces and apply the ordinary change of variables on each. Critical points have zero integrand and can be omitted. Summation is justified by nonnegativity. The same argument applies when branches are only locally labeled: cover the simple-spectrum open set by countably many labeling charts, partition the input into disjoint pieces, and sum the integral over all ordered branches in each. For each fixed simple input every ordered eigenpair is counted exactly once. A target's resulting multiplicity is the number of regular ordered pair preimages, regardless of the choice of local labeling. This avoids any global holomorphic labeling through monodromy.

Using the uniform bound of Section 2.2, for almost every fixed array of the other entries,
\[
 \int_{\mathbb C}
     \sum_{i\ne j}1_{\{w_{ij}(z)\in D\}}
                     |w_{ij}'(z)|^2\,dA(z)
       \le (2n-2)|D|.                                              \tag{8}
\]
The exceptional discriminant points have area zero. The function integrated is intrinsically measurable as a permutation-invariant sum, or directly by the above local chart construction. If the target has infinite area the bound is understood in the extended sense; otherwise it follows by Tonelli. Since the remaining random entry is independent and has density bounded by \(K_{ab}\), its conditional expectation of this sum is at most \(K_{ab}(2n-2)|D|\). Integrate over the other entries. Sum over \(a,b\) and divide (5) by two to obtain (1).

For the disk \(D=\{w:|w|<r\}\) the ordered count is exactly twice the unordered pair count. Its expectation is bounded by \((n-1)\sum_{a,b}K_{ab}\,\pi r^2\). The gap event implies at least one unordered pair; Markov's inequality proves (2), and the expected-count assertion follows as well. This completes the polynomial corrected-scale theorem.

## 3. All-order global correlation densities by the same principle

This section gives a stronger independent consequence of the spectral-projector geometry, using a multivariable version of the preceding algebraic counting. Fix \(1\le k\le n\); an ordered tuple of distinct eigenvalues is denoted \(\lambda_{\bf i}=(\lambda_{i_1},\ldots,\lambda_{i_k})\). Let \(\rho_k\) denote its mean factorial intensity measure: for Borel \(D\subset\mathbb C^k\),
\[
        \rho_k(D)=\mathbb E\sum_{{\bf i}\ {\rm distinct}}
                       1_{\{\lambda_{\bf i}\in D\}} .
\]
For \(k\ge2\), let \(\delta_k\) denote the mean ordered \((k-1)\)-difference intensity
\[
 \delta_k(D)=\mathbb E\sum_{{\bf i}\ {\rm distinct}}
    1_{\{(\lambda_{i_2}-\lambda_{i_1},\ldots,
                  \lambda_{i_k}-\lambda_{i_1})\in D\}},
       \quad D\subset\mathbb C^{k-1}.
\]
Define \(e_j(K)=\sum_{\mathcal J:|\mathcal J|=j}\prod_{(a,b)\in\mathcal J}K_{ab}\), the elementary symmetric polynomial of order \(j\) in the \(n^2\) density bounds over distinct position sets.

**Theorem 2.** For every Borel target (Lebesgue measure in its complex dimension),
\[
 \begin{aligned}
             \rho_k(D)&\le k!\,e_k(K)\,|D|,
                 && 1\le k\le n,\\
             \delta_k(D)&\le n(k-1)!\,e_{k-1}(K)\,|D|,
                 && 2\le k\le n.                                  
 \end{aligned}\tag{9}
\]
For \(k=2\) the sharper constant \((n-1)e_1(K)\) of Theorem 1 holds in the second line. In particular, for a common bound \(K\),
\[
       \rho_k(D)\le (n^2 K)^k|D|,
       \qquad
       \delta_k(D)\le n(n^2 K)^{k-1}|D|.                            \tag{10}
\]
There are also Gram-determinant-weighted versions stated in the proof, including the overlap bound
\[
 \mathbb E\sum_i\|P_i\|_F^2\,1_{\{\lambda_i\in D\}}
                 \le\sum_{a,b}K_{ab}\,|D|,
   \qquad D\subset\mathbb C.                                       \tag{11}
\]
Here \(\|P_i\|_F\) is the ordinary individual eigenvalue sensitivity (for normalized left/right pairing). These are global bounds for arbitrary complex independent entry distributions of bounded density, not asymptotic correlation formulas or optimal dimension-normalized universality estimates.

For example, if \(N(B)\) counts eigenvalues in a bounded Borel set \(B\subset\mathbb C\), then
\[
      \mathbb E (N(B))_k\le k!e_k(K)|B|^k
\]
where \((m)_k=m(m-1)\cdots(m-k+1)\). This follows by choosing \(D=B^k\). If a cluster of \(k\) distinct eigenvalues contains one member about which all other members lie within distance \(r\), at least one ordered tuple belongs to the product of \(k-1\) radius-\(r\) difference disks. Thus its probability is at most the second expression in (10) with \(|D|=(\pi r^2)^{k-1}\), with the sharper pair constant for \(k=2\). As always any probability bound can be truncated at one. These bounds apply without restricting the center of the spectral cluster to a known bounded region.

### 3.1 Complex Jacobian Gram bounds

For the absolute eigenvalue tuple map \(L_{\bf i}(M)=\lambda_{\bf i}\), locally labeled at a simple matrix, write \(J_{\bf i}\) for its complex \(k\) by \(n^2\) derivative matrix with respect to all entries. The \(j\)-th row consists of the transposed entries of \(P_{i_j}\) by (3). For any \(c\in\mathbb C^k\), the squared norm of the corresponding linear combination of derivative rows is
\[
          \left\|\sum_{j=1}^k c_j P_{i_j}\right\|_F^2
                    \ge\sum_{j=1}^k|c_j|^2 .
\]
Indeed the eigenvalues of that combination are \(c_1,\ldots,c_k\) and remaining zeros, since all the projectors diagonalize in the same eigenbasis; use complex Schur triangularization as in (4). Conjugating the coefficient vector as needed in the Hermitian Gram quadratic form gives \(J_{\bf i}J_{\bf i}^*\succeq I_k\). Therefore its determinant is at least one. Cauchy–Binet, applied to the complex matrix and its adjoint, gives
\[
  \det(J_{\bf i}J_{\bf i}^*)
       =\sum_{|\mathcal J|=k}|\det J_{{\bf i},\mathcal J}|^2
       \ge1.                                                       \tag{12}
\]
Here the columns in \(\mathcal J\) form the derivatives with respect to those distinct selected entry positions.

For the difference map \(F_{\bf i}=(\lambda_{i_2}-\lambda_{i_1},\ldots,\lambda_{i_k}-\lambda_{i_1})\), its derivative \(G_{\bf i}\) has row matrices \(P_{i_j}-P_{i_1}\), \(j=2,\ldots,k\). A combination of coefficients \(c_j\) has eigenvalues \(c_2,\ldots,c_k,-\sum_{j=2}^k c_j\) and remaining zeros. The same Frobenius argument gives
\[
 G_{\bf i}G_{\bf i}^*\succeq I_{k-1}+\mathbf1\mathbf1^*,\qquad
 \det(G_{\bf i}G_{\bf i}^*)
       =\sum_{|\mathcal J|=k-1}|\det G_{{\bf i},\mathcal J}|^2
       \ge k.                                                       \tag{13}
\]
The last determinant lower bound follows because the comparison matrix has eigenvalues \(k,1,\ldots,1\), and determinant is monotone on positive definite matrices in this order (conjugate by the inverse square root of the smaller matrix). This exact Jacobian factor is why the \(k\) in the second constant of (9) cancels.

### 3.2 Counting regular fibers

We use the classical multihomogeneous Bézout bound in its isolated-solution form. If there are \(m\) polynomial equations in \(m\) complex variables with individual-variable degree bounds \(d_{ij}\), the number of isolated regular solutions is at most the permanent of the degree-bound matrix, equivalently the coefficient of \(h_1\cdots h_m\) in \(\prod_i(\sum_j d_{ij}h_j)\). This is the multihomogeneous Bézout theorem for the partition into single variables (projectivize each variable separately); see [V, Theorem 2.4]. The bound applies also to systems with nonisolated components, when only isolated regular solutions are counted. We use degree *upper* bounds; increasing any nonnegative degree entry increases the permanent. For the particular degree matrices below all rows are the same, so the permanent is simply \(m!\) times the product of one row's entries. Alternatively ordinary Bézout's bounds \(k^k\) and \(n^k\) respectively would suffice for polynomial dependence at every fixed order; the multihomogeneous version supplies the stronger simple constants in (9).

First fix \(k\) selected entry positions \(\mathcal J\), with values \(z=(z_1,\ldots,z_k)\); condition on all the others. The characteristic polynomial \(p(\lambda,z)\) is of degree at most one in each \(z_j\) since the determinant is multilinear in every entry, even when the selected entries share a row or a column. For any target tuple of distinct complex numbers \(a_1,\ldots,a_k\), a simple-spectrum input having those ordered eigenvalues is a common zero of
\[
              p(a_j,z)=0,\quad j=1,\ldots,k.
\]
If the corresponding local eigenvalue map \(L_{\bf i}(z)\) has nonzero complex Jacobian determinant in these coordinates, this common zero is regular. Indeed each eigenvalue is a simple root. Differentiating \(p(\lambda_{i_j}(z),z)=0\) shows that at the specified input the \(z\)-Jacobian row of the fixed-target polynomial \(p(a_j,z)\) equals \(-p_\lambda(a_j,z)\) times the derivative row of \(\lambda_{i_j}(z)\), and the scalar is nonzero. Thus the square Jacobian of the system is invertible. Multihomogeneous Bézout with each degree entry at most one gives at most \(k!\) such regular preimages. A fixed input \(z\) has at most one ordered tuple with the prescribed distinct exact eigenvalues, so no extra factor for ordering is missing. Targets with repeated values have no such tuple at a simple-spectrum matrix.

Next select \(k-1\) entry positions, write their array as \(z\), and fix a target difference tuple \(b=(b_2,\ldots,b_k)\). Set \(b_1=0\). If these \(k\) offsets are not distinct there is no regular simple-spectrum ordered preimage. Otherwise introduce the additional scalar \(\lambda\) for the common eigenvalue origin. All solutions with those ordered differences solve
\[
      p(\lambda+b_j,z)=0,\quad j=1,\ldots,k
\]
in the \(k\) complex unknowns \((\lambda,z_1,\ldots,z_{k-1})\). The degrees in the respective variable groups are bounded rowwise by \((n,1,\ldots,1)\). Suppose the difference map \(F_{\bf i}\) has invertible derivative in the selected \(z\) coordinates at a simple-spectrum input. The above polynomial equations then have invertible Jacobian in \((\lambda,z)\): a differential in the kernel must satisfy
\[
       p_\lambda(\lambda+b_j,z)
           [d\lambda-d\lambda_{i_j}(z)]=0
          \quad(j=1,\ldots,k).
\]
The factors are nonzero by simplicity, so subtraction of the first equation from the others gives zero variation of every difference. Invertibility of the selected difference Jacobian forces \(dz=0\), whence \(d\lambda=0\). Thus only regular isolated solutions are counted, with at most \(n k!\) by the multihomogeneous bound. Each such solution fixes the input and the common origin, and thereby at most one tuple of the simple eigenvalues. For example different possible base eigenvalues at the same input are different solutions in \(\lambda\); this count retains all of them. No assumption about global labels or nondegenerate fibers on the entire polynomial variety is necessary.

### 3.3 Multivariable area formula and conditioning

Condition on the entries outside the chosen position set. For almost every conditioning realization, the discriminant polynomial in the selected variables is not identically zero by the same Fubini argument as in §2.2. Its zero set has Lebesgue measure zero in this complex coordinate space. The remaining open slice is covered by countably many holomorphic eigenvalue-labeling charts; at every regular point of each tuple map, the complex inverse function theorem gives further injective charts. Partition each cover measurably and use the ordinary real change of variables. For a holomorphic map between equal complex dimensions, the real Jacobian determinant is the squared modulus of its complex Jacobian determinant. Critical points contribute zero on the input side. The sum of regular preimages in the target integrals is precisely the multiplicity bounded in §3.2, since each input and ordered tuple is counted once. Therefore
\[
 \begin{aligned}
 \int_{\mathbb C^k}\sum_{\bf i}
     1_{\{L_{\bf i}(z)\in D\}}|\det J_{{\bf i},\mathcal J}|^2\,dA^{\otimes k}(z)
       &\le k!|D|,\\
 \int_{\mathbb C^{k-1}}\sum_{\bf i}
     1_{\{F_{\bf i}(z)\in D\}}|\det G_{{\bf i},\mathcal J}|^2\,dA^{\otimes(k-1)}(z)
       &\le nk!|D|.
 \end{aligned}                                                        \tag{14}
\]
Different lines use their own appropriately sized selected entries. In each case the joint conditional density of those entries is at most \(\prod_{(a,b)\in\mathcal J}K_{ab}\) by independence. Multiplying the respective upper bounds in (14) by that factor, taking expectation over other entries, and summing over choices of \(\mathcal J\) gives
\[
 \begin{aligned}
  \mathbb E\sum_{\bf i}1_{\{L_{\bf i}\in D\}}\det(J_{\bf i}J_{\bf i}^*)
      &\le k!e_k(K)|D|,\\
  \mathbb E\sum_{\bf i}1_{\{F_{\bf i}\in D\}}\det(G_{\bf i}G_{\bf i}^*)
      &\le nk!e_{k-1}(K)|D|.
 \end{aligned}
\]
These are the claimed weighted inequalities. The lower bounds (12),(13) prove (9); the inequality \(m!\binom{n^2}{m}\le n^{2m}\) proves (10). In the absolute case \(k=1\), the Gram determinant is exactly \(\|P_i\|_F^2\), so (11) is immediate. This completes the all-order hierarchy.

## 4. The exact worst-case fourth-power order in dimension two

For \(n=2\), write
\[
                M=\begin{pmatrix}a&b\\c&d\end{pmatrix}.
\]
Assume the four complex entries are independent with densities bounded by \(K\). Directly
\[
    \operatorname{gap}(M)^2=|(a-d)^2+4bc|.                           \tag{15}
\]
The random variable \(X=a-d\) has a density bounded by \(K\) by convolution against the probability density of \(-d\), and is independent of \(b,c\). Given \(q=4bc\ne0\), the event in question is \(|X^2+q|<r^2\).

For the squaring map, away from zero there are two preimages of \(w\) and each real Jacobian is \(4|w|\). Thus
\[
     |\{z:|z^2+q|<r^2\}|
        =\frac12\int_{|w+q|<r^2}\frac{dA(w)}{|w|}.
\]
If \(|q|\ge2r^2\), on the disk \(|w|\ge |q|/2\), so the integral with its factor \(1/2\) is at most \(\pi r^4/|q|\). If \(0<|q|<2r^2\), the disk is contained in \(|w|<3r^2\), and the same expression is at most \(3\pi r^2\le6\pi r^4/|q|\). Both cases give a uniform bound \(6\pi r^4/|q|\).

For any complex random variable \(Z\) with density bounded by \(K\),
\[
  \mathbb E|Z|^{-1}
      =\int_0^\infty\mathbb P(|Z|<1/t)\,dt
      \le\int_0^\infty\min(1,\pi K/t^2)\,dt
      =2\sqrt{\pi K}.
\]
Almost surely \(bc\ne0\), and \(b,c\) are independent. Conditioning on them and using the density bound for \(X\), we obtain
\[
  \mathbb P\{\operatorname{gap}(M)<r\}
      \le \frac{6\pi K r^4}{4}\mathbb E|b|^{-1}\mathbb E|c|^{-1}
      \le \min(1,6\pi^2 K^2r^4).                                   \tag{16}
\]
This is a stronger dimension-two estimate than (2), and the fourth power is optimal uniformly over this class.

Here is a simple matching lower example with fixed compactly supported densities. Initially take independent uniform disks of radius \(\delta=1/10\), centered at \(a=1,\ d=0,\ b=1,\ c=-1/4\), respectively, so the common density bound is \(K_0=(\pi\delta^2)^{-1}\). Consider the event that the first three entries \(a,d,b\) lie in their concentric disks of radius \(\delta/100\), of fixed probability \(100^{-6}>0\). On this event the conditional root
\[
                   c_0=-\frac{(a-d)^2}{4b}
\]
lies within distance \(\delta/2\) of \(-1/4\). To check it explicitly, \(|a-d-1|\le.002,\ |b-1|\le.001\) and \(|b|\ge.999\); therefore the root displacement is bounded by \((.004004+.001)/(4\cdot.999)<.002<\delta/2\). Also \(|b|\le1.001\). For all sufficiently small \(r>0\), the disk \(|c-c_0|<r^2/(4|b|)\) is contained within the support disk of \(c\), and by (15) it is exactly the conditional gap event. Its conditional probability is
\[
            \frac{r^4}{16|b|^2\delta^2}
                  \ge \frac{r^4}{16(1.001)^2\delta^2}.
\]
Averaging just over the fixed positive-probability event for \(a,d,b\) yields a positive constant times \(r^4\). Scaling the whole matrix by \(\sqrt{K_0/K}\) gives, for any desired \(K>0\), the corresponding lower bound \(c_*\,(r\sqrt K)^4\) on a fixed sufficiently small range of \(r\sqrt K\), with \(c_*>0\) independent of \(K\). Thus the exponent in (16) is genuinely sharp for this dimension and class. We make no assertion that this quartic bound with polynomial dimension dependence holds for all \(n\), nor that the quadratic exponent in (2) is optimal for higher \(n\).

## 5. Source relation and prior scope

The source's published Proposition D.5 gives a sharper \(n\)-dependence for the normalized complex Ginibre perturbation at its own variance scale; nothing here supersedes it there. The correction of the literal \(K\)-scale is an elementary scaling observation; the substantive new proof is the moment-free complex gap bound at the invariant scale and the global higher-order correlation hierarchy. Real entry densities are one-dimensional and lack the holomorphic two-dimensional area average; we make no corresponding claim for real perturbations. The complex area formula, eigenvalue derivative formula, Schur triangularization, Cauchy–Binet and multihomogeneous Bézout theorem are classical. The exact use of the algebraic valence of an eigenvalue difference removes the need for a priori control of the matrix norm, singular-value tails, eigenvalue location, or condition numbers. This is not a claim to a first Wegner estimate, a first Minami estimate for self-adjoint random operators, optimal \(n\)-scaling, or a first use of area formula in random-matrix theory. Recent complex non-Hermitian Wegner/overlap estimates under normalization and moment assumptions remain important and are credited below.

[B] J. Banks, J. Garza-Vargas, A. Kulkarni, N. Srivastava, *Pseudospectral Shattering, the Sign Function, and Diagonalization in Nearly Matrix Multiplication Time*, Found. Comput. Math. 23 (2023), 1959–2047, DOI https://doi.org/10.1007/s10208-022-09577-5 ; https://arxiv.org/abs/1912.08805 . Actual published PDF https://d-nb.info/1272754057/34 , Appendix D §D.2, Proposition D.5 and literal Conjecture D.6, attributed there to Vishesh Jain. The earlier normalized Gaussian result is expressly antecedent.

[V] J. Verschelde, *Homotopy Methods for Solving Polynomial Systems*, ISSAC 2005 tutorial, March 15, 2007 draft, https://homepages.math.uic.edu/~jan/tutorial.pdf . Actual Theorem 2.4, printed p.5: multihomogeneous Bézout permanent of the degree matrix is an upper bound for isolated solutions. This is a classical theorem, used only for the higher-order section; Theorem 1 is elementary apart from the complex area/change-of-variables formula.

[BGKS-real] J. Banks, J. Garza-Vargas, A. Kulkarni, N. Srivastava, *Overlaps, eigenvalue gaps, and pseudospectrum under real Ginibre and absolutely continuous perturbations*, https://arxiv.org/abs/2005.08930 . Their non-Gaussian real perturbation result uses independent absolutely continuous entries with additional finite-moment and normalization conditions, a distinct setting.

[EJ] L. Erdős and H. C. Ji, *Wegner estimate and upper bound on the eigenvalue condition number of non-Hermitian random matrices*, https://arxiv.org/abs/2301.04981 ; https://doi.org/10.1002/cpa.22201 . Their actual Definition 2.1 and Theorems 2.3, 2.7, 2.9 give much sharper dimension-normalized one-point and overlap bounds in the regular iid regime (independent bounded-density real and imaginary parts, zero mean, variance normalization, all moments in those statements, norm-controlled deterministic deformation and specified spectral regimes). Remark 2.8 also discusses general regular matrices in bounded domains; their Section 2.2 has robust small-singular-value estimates. These distinct prior results use additional structure or have different scaling. Those sharper specialized estimates are not asserted to be new here. Their exact scope should not be inferred from the global coarse hierarchy of this note.

No assumption beyond the indicated independent planar absolutely continuous entry distributions with their density upper bounds is used in the main theorem or hierarchy. In particular the proofs permit arbitrary deterministic entry means, arbitrarily large deterministic shifts, different laws at every entry, unbounded supports and distributions lacking every positive moment.
