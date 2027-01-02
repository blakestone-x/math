# Exact large-radius Gaussian cube sections in every equal-block codimension

January 2, 2027. Complete mathematical proof, separate from the dimension-free hyperplane theorem [H]. Exact prior and independent audits below.

## 1. Statement and scope

Let \(B_\infty^n=[-1,1]^n\). For a linear subspace \(E\subset\mathbb R^n\) let \(\gamma_E\) denote standard Gaussian probability in its intrinsic Euclidean dimension. We optimize
\[
                       \gamma_E(rB_\infty^n\cap E)
                   \quad\text{over }\dim E=n-k .
\]
The Gaussian cube section problem for hyperplanes is discussed by Zvavitch [Z] and in the 2007 and 2013 AIM problem lists. The latter also explicitly asks about other codimensions and Gaussian measures. Barthe, Guédon, Mendelson and Naor [BGMN, Theorem 10] give a classical all-radii upper bound for a \(d\)-dimensional section,
\[
         \gamma_E(rB_\infty^n\cap E)\le
                      \gamma_d\left(r\sqrt{n/d}\,B_\infty^d\right),
\]
sharp when \(d\) divides \(n\). In the ordinary unweighted volume problem, products of coordinate-block diagonal **lines** arise as candidates and are covered by recent results. Our result instead gives products of coordinate-block diagonal **hyperplanes** for large Gaussian dilation in the following previously untreated range.

**Theorem.** Let \(k\ge1,\ m\ge3\) be fixed integers and \(n=mk\). There is a finite \(R_{n,k}\) such that for every \(r\ge R_{n,k}\), the maximizing \((n-k)\)-dimensional subspaces are exactly the signed coordinate permutations of
\[
 E_*=\left\{x\in\mathbb R^{mk}:
                    \sum_{i\in B_g}x_i=0 \quad(1\le g\le k)\right\},
                                                                    \tag{1}
\]
where \(B_1,\ldots,B_k\) partition the coordinates into \(k\) disjoint blocks each of size \(m\). Their maximal Gaussian probability is the product of \(k\) equal \(m\)-dimensional cube diagonal hyperplane probabilities:
\[
                   \max_{\dim E=n-k}\gamma_E(rB_\infty^n\cap E)
                    =G_{m,r}(\bar u_m)^k,                         \tag{2}
\]
with \(G_{m,r}\) and \(\bar u_m\) denoting the hyperplane section probability and unit main diagonal from [H].

The statement for \(k=1\) is already known in a stronger form: Eriksson [E] proved the exact eventual main-diagonal theorem in each fixed dimension, and [H] gives an absolute radius simultaneously in all dimensions. Thus the new scope of this paper is \(k\ge2,m\ge3\). We do not claim a uniform threshold in \(n,k\), nor classify the exact finite-radius optimizer for dimensions with \(n/k\) noninteger or the intermediate-radius phase diagram. Section 6.1 gives a separate sharp second-order asymptotic formula and limit-class restriction for every fixed \(n>2k\), without divisibility. The \(m=2\) case has section dimension exactly \(k\) dividing \(n\), already covered by the sharp bound in [BGMN]; it is excluded here because some two-coordinate Gaussian marginals become singular there. In the range \(m\ge3\) and \(k\ge2\), the section dimension \(d=(m-1)k\) does not divide \(n\); the classical upper bound alone does not identify (1).

We prove first that *every* sequence of large-radius optimizers must approach the finite family (1), using a sharp pair-tail coefficient and tight-frame equality. Then a separate local argument gives exact finite-large-radius optimality, handling all higher intersections by a fixed-dimensional Gaussian differentiation estimate. The local proof, not merely the limit classification, is what yields the assertion for every sufficiently large finite radius.

## 2. Gaussian coordinates, single tails and pair coefficients

Write \(F=E^\perp\), of dimension \(k\); let \(P_F\) be its orthogonal projection. Choose a real \(n\)-by-\(k\) matrix \(U\) with orthonormal columns spanning \(F\), and write \(v_i\in\mathbb R^k\) for its rows. Then
\[
             \sum_{i=1}^n v_i v_i^T=I_k,\qquad
           s_i=|v_i|^2\in[0,1],\quad \sum_i s_i=k.                \tag{3}
\]
Let \(X\) be a standard Gaussian in \(E\), considered in \(\mathbb R^n\). Its covariance is \(I_n-P_F=I_n-UU^T\); thus
\[
             \operatorname{Var}(X_i)=1-s_i,\qquad
             \operatorname{Cov}(X_i,X_j)=-v_i\cdot v_j
                    \quad(i\ne j).                               \tag{4}
\]
Maximizing the section probability is equivalent to minimizing
\[
                {\mathcal U}_r(F)=\Pr\big(\max_i|X_i|>r\big).
\]
The function is continuous on the Grassmannian for any \(r>0\), for example by local continuous orthogonal frames and dominated convergence. Each coordinate-shell boundary has Gaussian measure zero unless that coordinate is identically zero on \(E\), in which case it is strictly inside \([-r,r]\). The Grassmannian is compact, so a minimizer exists.

Let
\[
            f_r(s)=2\overline\Phi\left(r/\sqrt{1-s}\right)
                     \quad (0\le s<1), \qquad f_r(1)=0.
\]
For sufficiently large \(r\) this is convex on \([0,1]\): differentiation gives
\[
        f_r''(s)=\frac r2(1-s)^{-5/2}\varphi(r/\sqrt{1-s})
                         \left(\frac{r^2}{1-s}-3\right)>0.        \tag{5}
\]
Here \(\overline\Phi\) is the standard Gaussian upper tail and \(\varphi\) its density; at \(1\) both the function and first derivative extend by zero. Put \(s_*=1/m=k/n\). Jensen and (3) give the global bound
\[
                         \sum_i f_r(s_i)\ge n f_r(s_*).            \tag{6}
\]
At the reference (1), choose the rows of \(U_*\) as
\[
                              v_i^*=\frac1{\sqrt m}e_g
                              \quad (i\in B_g).                   \tag{7}
\]
Then \(s_i=s_*\) and (6) is equality.

Write \(J_{ij}(F,r)=\Pr(|X_i|>r,\ |X_j|>r)\). Because the covariance \(I-P_F\) is bounded above by the identity as a positive semidefinite matrix, the variance of any signed sum of \(l\) distinct coordinates is at most \(l\). If each of these absolute coordinates exceeds \(r\), some sign choice gives signed sum exceeding \(lr\). The elementary Gaussian exponential tail bound therefore gives, uniformly in all \(F\),
\[
 \Pr(|X_{i_1}|>r,\ldots,|X_{i_l}|>r)
                                   \le 2^l e^{-l r^2/2}.          \tag{8}
\]
For zero variance the relevant event is empty. In particular second-order Bonferroni gives, with a remainder uniformly bounded at fixed \(n\),
\[
    {\mathcal U}_r(F)=\sum_i f_r(s_i)-\sum_{i<j}J_{ij}(F,r)
                                          +O_n(e^{-3r^2/2}),     \tag{9}
\]
where the remainder is nonnegative and at most the sum of all three-coordinate intersections.

We require a sharp leading pair coefficient near the uniform diagonal slice of the Grassmannian. Suppose \(F_\ell\to F_0\) as \(r_\ell\to\infty\), and \(s_i(F_0)=s_*\) for every \(i\). Call a pair \(i,j\) *aligned at \(F_0\)* if
\[
                       |v_i(F_0)\cdot v_j(F_0)|=s_*,
\]
a condition independent of the representative orthonormal frame. Equivalently the two nonzero row vectors are parallel or antiparallel. We claim
\[
 \begin{cases}
 \displaystyle r_\ell^2e^{r_\ell^2}J_{ij}(F_\ell,r_\ell)\to0,
                              &\text{if not aligned at }F_0,\\
 \displaystyle\limsup_{\ell\to\infty}
           r_\ell^2e^{r_\ell^2}J_{ij}(F_\ell,r_\ell)
                         \le C_*=\frac1{\pi\sqrt{1-2s_*}},
                              &\text{if aligned at }F_0.
 \end{cases}                                                       \tag{10}
\]
At \(F_0\) itself with an aligned pair the limit is exactly \(C_*\).

For a nonaligned limit, the largest variance of any two-coordinate signed sum tends by (4) to \(2(1-s_*+|v_i\cdot v_j|)<2\). The same signed-sum tail estimate as (8), now with a fixed strict variance margin, gives \(J_{ij}\le 4e^{-(1+\epsilon)r_\ell^2}\) eventually. This proves the first line. For an aligned pair, by changing the sign of one Gaussian coordinate for purposes of this two-dimensional calculation, the favorable correlation tends to \(s_*>0\). The covariance matrix in that sign choice tends to
\[
                 \Sigma_*=\begin{pmatrix}1-s_*&s_*\\
                                        s_*&1-s_*
                          \end{pmatrix},
             \qquad \det\Sigma_*=1-2s_*>0,\quad
                       \Sigma_*^{-1}{\bf1}={\bf1}.                \tag{11}
\]
Both unfavorable quadrants have a strict signed-sum variance margin and make negligible contributions as above. For a favorable quadrant of any covariance \(\Sigma_\ell\to\Sigma_*\), positive definite for large \(\ell\), substitute \(x=r_\ell{\bf1}+z/r_\ell\) in its Gaussian integral:
\[
 \Pr(X_i>r_\ell,\ \pm X_j>r_\ell)
   =\frac{e^{-\frac12r_\ell^2{\bf1}^T\Sigma_\ell^{-1}{\bf1}}}
                 {2\pi r_\ell^2\sqrt{\det\Sigma_\ell}}
        \int_{[0,\infty)^2}
            e^{-{\bf1}^T\Sigma_\ell^{-1}z
                        -z^T\Sigma_\ell^{-1}z/(2r_\ell^2)}\,dz.  \tag{12}
\]
By (11) the linear coefficients are bounded below by \(1/2\) for large \(\ell\), and dominated convergence gives the integral limit one. Also
\[
           \frac12{\bf1}^T\Sigma_\ell^{-1}{\bf1}
                      \ge\frac2{{\bf1}^T\Sigma_\ell{\bf1}}\ge1
\]
by Cauchy–Schwarz for a positive definite matrix and by the signed-sum variance bound \({\bf1}^T\Sigma_\ell{\bf1}\le2\). Thus the limsup of the normalized favorable-quadrant probability is at most \(1/(2\pi\sqrt{1-2s_*})\). Symmetry supplies two favorable quadrants, giving the second line of (10). At the aligned limit matrix itself the exponent coefficient equals one, proving the claimed exact limit. This proof of (10) is valid for covariance matrices varying with the radius; it does not presume that a minimizer's pair correlations are fixed.

## 3. Global localization to equal-block subspaces

Let \(r_\ell\to\infty\) be any sequence, and choose a minimizing \(F_\ell\) at every radius. By compactness pass to a subsequence with \(F_\ell\to F_0\). First \(s_i(F_0)=s_*\) for all \(i\). Otherwise the sum constraint in (3) yields some coordinate \(s_i(F_0)<s_*\). For some fixed \(\epsilon>0\), eventually \(s_i(F_\ell)\le s_*-\epsilon\). A single-coordinate event gives
\[
             {\mathcal U}_{r_\ell}(F_\ell)\ge f_{r_\ell}(s_*-\epsilon)
\]
whereas \({\mathcal U}_{r_\ell}(F_*)\le n f_{r_\ell}(s_*)\). The elementary lower and upper Mills estimates give
\[
     \frac{f_r(s_*-\epsilon)}{n f_r(s_*)}\longrightarrow\infty
                 \quad(r\to\infty),
\]
because their exponential coefficients are \(1/[2(1-s_*+\epsilon)]<1/[2(1-s_*)]\). This contradicts minimality, so the limit is uniform on the diagonal.

At such a uniform-diagonal limit, the tight frame (3) bounds the number of aligned pairs sharply. For each row vector,
\[
                    \sum_j (v_i\cdot v_j)^2=|v_i|^2=s_* .
\]
Every aligned row \(j\), including \(i\), contributes \(s_*^2\), so there are at most \(1/s_*=m\) of them. Thus the maximum possible number of unordered distinct aligned pairs is
\[
                              N_*=\frac{n(m-1)}2.                \tag{13}
\]
If equality holds, each row aligns with exactly \(m\) rows and all others are orthogonal to it, by equality of the nonnegative sum. The parallel/antiparallel equivalence classes therefore partition the rows into sets of exactly \(m\) elements, the \(k\) distinct row directions are mutually orthogonal, and all rows have norm \(1/\sqrt m\). After sign and coordinate permutations and one orthogonal rotation of the kernel frame, this is precisely (7). The reference has exactly \(N_*\) aligned pairs.

Minimality and (9), using equality of single-tail sum at the reference and the universal Jensen bound (6), imply
\[
        \sum_{i<j}J_{ij}(F_\ell,r_\ell)
                  \ge \sum_{i<j}J_{ij}(F_*,r_\ell)
                                      -O_n(e^{-3r_\ell^2/2}).
\]
Multiply by \(r_\ell^2e^{r_\ell^2}\) and use (10), which is valid with the already established uniform-diagonal limit. The reference normalized sum tends to \(C_*N_*\); the limit superior of the left side is at most \(C_*\) times the number of aligned pairs at \(F_0\). By (13) this forces equality, so \(F_0\) is a signed coordinate permutation of \(F_*=E_*^\perp\). We have proved that any sequence of minimizers with radii tending to infinity accumulates only at members of this finite family. Equivalently, for any fixed neighborhood of that family, all minimizers belong to it once the radius is sufficiently large (otherwise choose a violating sequence and a compact limit). This is a global localization statement. It does not yet assert any exact finite-large-radius optimizer; that is the content of the next two sections.

## 4. Local single- and pair-tail comparison at the grouped frame

Fix one reference partition and signs as in (7), and consider frames close to it; \(n,k\) remain fixed throughout. Any kernel plane close to \(F_*\) can be represented by an orthonormal graph frame \(U\) close to \(U_*\). Let
\[
         \delta_i=s_i-s_*,\qquad
         \bar v_g=m^{-1}\sum_{i\in B_g}v_i,\qquad
         e_i=v_i-\bar v_g\ (i\in B_g),\qquad
         D=\sum_i|e_i|^2 .
\]
The separate notation \(D\) here denotes the scalar block-deviation energy, not the section dimension. Two useful exact identities and consequences are
\[
 \sum_{g}\sum_{\substack{i<j\\i,j\in B_g}}|v_i-v_j|^2=mD,\qquad
       W W^T=I_k-\sum_i e_i e_i^T,\quad
                   W=(\sqrt m\,\bar v_1,\ldots,\sqrt m\,\bar v_k).
                                                                    \tag{14}
\]
The first is the ordinary within-block variance identity. The second follows by expanding the tight-frame identity and using \(\sum_{i\in B_g}e_i=0\). Since \(W\) is a square matrix, \(W^T W\) and \(W W^T\) have the same eigenvalues. Thus
\[
           \|W^TW-I\|_{\mathrm{op}}
               =\|WW^T-I\|_{\mathrm{op}}
               \le\sum_i|e_i|^2=D .
\]
For \(g\ne h\), \(|\bar v_g\cdot\bar v_h|\le D/m\). Expanding the dot products of rows in different blocks, and using the bounded row and mean norms, gives
\[
                 \sum_{\substack{i<j\\ \text{different blocks}}}
                              |v_i\cdot v_j|^2 \le C_n D.          \tag{15}
\]
Indeed each squared dot product is at most \(C(D^2+|e_i|^2+|e_j|^2)\), and \(D\) is bounded in the fixed-dimensional neighborhood. Summing yields the claim. No estimate of a change of individual row signs is needed after the neighborhood has been fixed near the positively aligned reference frame.

We choose a sufficiently small neighborhood of the reference in the ensuing estimates, shrinking it finitely many times if necessary. Constants and its size may depend on \(m,k\), not on \(r\). Since \(s_*\le1/3\), all \(s_i\) can be kept below a fixed number slightly greater than \(1/3\) so that \(1/[2(1-\max s_i)]<4/5\). From (5) and \(\sum\delta_i=0\), Taylor's inequality about \(s_*\) then gives
\[
             \sum_i f_r(s_i)-n f_r(s_*)
                  \ge c r^3 e^{-4r^2/5}\sum_i\delta_i^2           \tag{16}
\]
for large \(r\), with \(c>0\) fixed.

For pair estimates, for positive definite two-dimensional covariance with entries
\[
                 \Sigma=\begin{pmatrix}a&c\\c&b\end{pmatrix}
\]
write \(J_r(a,b,c)=\Pr(|Y_1|>r,\ |Y_2|>r)\). This function is smooth in its covariance parameters in the open positive definite cone, and it is even in \(c\) and symmetric in \(a,b\). On any compact positive definite parameter box, its derivatives through order two are integrals of the Gaussian density times fixed-degree polynomials with uniformly bounded coefficients. In particular if the maximal eigenvalue of \(\Sigma\) on such a box is at most \(\Lambda\), then for any one fixed \(\theta\in(0,1)\) these derivatives in absolute value are bounded by
\[
                            C e^{-(1-\theta)r^2/\Lambda}.         \tag{17}
\]
Indeed the two-tail region satisfies \(|y|^2\ge2r^2\); split the Gaussian density exponent into a factor \(\exp(-(1-\theta)|y|^2/(2\Lambda))\) and the remaining integrable Gaussian factor with the polynomial derivative weight. The covariance determinant and inverse are uniformly bounded on the box. This proves (17), including mixed covariance derivatives and the value if necessary, with constants depending only on the chosen box and \(\theta\).

We also use the exact positive-correlation derivative
\[
     \partial_c J_r(a,b,c)=2[p_\Sigma(r,r)-p_\Sigma(r,-r)]>0
                                     \qquad(c>0),                \tag{18}
\]
where \(p_\Sigma\) is the joint Gaussian density. To verify it, normalize the two variables to unit variances and differentiate their bivariate normal density in the correlation \(\rho=c/\sqrt{ab}\). The standard direct calculation gives \(\partial_\rho p_\rho=\partial_x\partial_y p_\rho\); integrating over the positive quadrant thresholds yields the density at those thresholds (boundary terms at infinity vanish). This identity also follows by differentiating the two-dimensional Fourier transform, or direct differentiation of its elementary density. Multiplying by \(1/\sqrt{ab}\) converts back to the original density. The absolute two-tail probability is twice the positive-quadrant probability plus twice the opposite-quadrant probability, yielding (18), including the sign of differentiation in the latter. For \(c>0\),
\[
               p_\Sigma(r,-r)/p_\Sigma(r,r)
                      =e^{-2c r^2/(ab-c^2)}<1 .
\]
This proves the exact monotonic derivative and the ratio we will use for its lower bound.

### 4.1. Pairs inside a block

For \(i,j\in B_g\), put \(d_{ij}=|v_i-v_j|^2\). Then
\[
                 v_i\cdot v_j=(s_i+s_j-d_{ij})/2 .
\]
It is positive in our reference neighborhood. By sign invariance the actual absolute Gaussian pair probability uses \(c=v_i\cdot v_j\) rather than \(-v_i\cdot v_j\), with variances \(a=1-s_i,b=1-s_j\). Compare to the formal pair covariance with \(d_{ij}=0\) at the same variances:
\[
             H_r(s_i,s_j)=
                  J_r(1-s_i,1-s_j,(s_i+s_j)/2).
\]
This formal covariance, and the entire interval of covariances when \(d\) ranges from zero to \(d_{ij}\), are uniformly positive definite near the reference because \(1-2s_*>0\). It is not asserted that the formal covariance corresponds to rows of a tight frame; it is only a legitimate two-dimensional Gaussian matrix on which (18) applies.

Let \(\gamma>0\) be a fixed sufficiently small constant, to be chosen smaller than the off-block and higher-intersection exponents below. At the reference covariance the favorable-quadrant density exponent coefficient
\[
                            I(\Sigma)=\frac12{\bf1}^T\Sigma^{-1}{\bf1}
\]
is one by (11). On the just-described compact interval near it we may shrink the neighborhood so that \(I(\Sigma)\le1+\gamma\), and keep \(c\ge s_*/2>0\) and determinant uniformly bounded above and away from zero. Formula (18) and the density ratio then give, for large \(r\),
\[
        \partial_c J_r(a,b,c)\ge c' e^{-(1+\gamma)r^2}.
\]
Indeed \(p_\Sigma(r,r)\) has this lower bound and \(1-e^{-2cr^2/(ab-c^2)}\ge1/2\). Integrating in the correlation variable of change \(d_{ij}/2\) gives
\[
       J_{ij}(F,r)\le H_r(s_i,s_j)
                           -c''d_{ij}e^{-(1+\gamma)r^2}.          \tag{19}
\]

At the reference \(H_r(s_*,s_*)=J_*(r)\), the common within-block pair probability. On a small neighborhood, the formal covariance for \(H_r\) has maximal eigenvalue at most a number slightly greater than one (the reference maximum is exactly one). Choose this neighborhood and \(\theta\) in (17) so that all second derivatives of \(H_r\) are bounded by \(C e^{-9r^2/10}\). The affine dependence of this covariance on \(s_i,s_j\) transfers the derivative estimates in (17) unchanged up to fixed constants. Since \(H_r\) is symmetric in its two arguments, its two first derivatives at \((s_*,s_*)\) are one common number \(\alpha_r\). Taylor gives
\[
       H_r(s_i,s_j)\le J_*(r)+\alpha_r(\delta_i+\delta_j)
                           +C e^{-9r^2/10}(\delta_i^2+\delta_j^2).
\]
Summing over all within-block pairs cancels the linear term exactly: every index occurs \(m-1\) times and \(\sum_i\delta_i=0\). Equations (14),(19) therefore give
\[
  \sum_{\text{within}}[J_{ij}(F,r)-J_{ij}(F_*,r)]
         \le C e^{-9r^2/10}\sum_i\delta_i^2
                              - c_5 D e^{-(1+\gamma)r^2}.         \tag{20}
\]
The sign of the last term is essential. The derivative lower estimate did not rely on a first-order variation of the rows, and (20) holds for actual nearby frames, not just tangent vectors.

### 4.2. Pairs in distinct blocks

At the reference, for \(i,j\) in distinct blocks the covariance is diagonal with variances \(a_*=1-s_*<1\). Near the reference keep its maximal eigenvalue at most \(1-s_*/2<1\), including the interpolation segments used in the following Taylor estimate, by shrinking the neighborhood. By (17) with \(\theta>0\) sufficiently small depending on \(s_*\), there is a fixed \(\beta>0\) such that all second derivatives of \(J_r\) here are bounded by \(C e^{-(1+\beta)r^2}\). For example any \(\theta<s_*/4\) gives a strict exponent margin. At covariance zero the derivative in \(c\) is zero by evenness of \(J_r\); the two first derivatives in the variance/coordinatized diagonal parameters are equal by symmetry. When Taylor expansion is performed with arguments \((s_i,s_j,v_i\cdot v_j)\), its two linear diagonal terms therefore have a common coefficient. Summing over all cross-block pairs cancels them since each coordinate occurs \(n-m\) times and \(\sum\delta_i=0\). The remaining error gives, by (15),
\[
 \sum_{\text{cross}}[J_{ij}(F,r)-J_{ij}(F_*,r)]
         \le C e^{-(1+\beta)r^2}
                                   \left(\sum_i\delta_i^2+D\right).
                                                                    \tag{21}
\]
This bound holds for signed small \(v_i\cdot v_j\) as well, because the pair probability is even in that parameter and the covariance remains positive definite. We now fix \(\gamma\) used in (19) sufficiently small, say
\[
                              0<\gamma<\min\{\beta,1/10\}.
\]
All the earlier neighborhood requirements for (19),(20) can be ensured for this \(\gamma\). Thus the cross-block error in \(D\) has a strictly faster exponential decay than the within-block correlation loss.

## 5. Quadratic control of all triple and higher intersections

We need more than the global absolute error in (9): near the candidate, an error merely bounded independently of the perturbation cannot be absorbed into the quadratic stability in (20). We now prove the required local difference estimate
\[
       \left|{\mathcal R}_r(F)-{\mathcal R}_r(F_*)\right|
                               \le C e^{-6r^2/5}D,              \tag{22}
\]
for all large \(r\), in a small fixed chart, where
\[
          {\mathcal R}_r(F)
             ={\mathcal U}_r(F)-\sum_i f_r(s_i)+\sum_{i<j}J_{ij}(F,r)
\]
is exactly the inclusion-exclusion sum of all intersections of orders at least three. Here and below constants may depend on \(m,k\). The exponent \(6/5\) is just a convenient number strictly between one and the global triple exponent \(3/2\).

Choose an orthonormal \(n\)-by-\((n-k)\) matrix \(V_*\) spanning \(E_*=F_*^\perp\). With \(U_*\) fixed as (7), parameterize a kernel near \(F_*\) by a real matrix \(A\) of size \((n-k)\)-by-\(k\) and write the orthonormal frames
\[
 \begin{split}
     U(A)&=(U_*+V_* A)(I+A^T A)^{-1/2},\\
     V(A)&=(V_*-U_* A^T)(I+A A^T)^{-1/2}.
 \end{split}                                                        \tag{23}
\]
For small \(A\) these are smooth analytic frames for complementary subspaces, with uniformly bounded derivatives of all orders needed here. The intrinsic Gaussian on \(E(A)\) can be represented on a fixed Gaussian space by
\[
                              X(A)=V(A)Z,
\]
where \(Z\) is a standard Gaussian in \(\mathbb R^{n-k}\). Write \(X_i(A)=\ell_i(A)\cdot Z\), with \(\ell_i(A)\) the \(i\)-th row. The row squared norm satisfies \(|\ell_i|^2=1-s_i\), bounded below in this chart. At the reference all two-coordinate covariances are uniformly positive definite: within a block their determinant is \(1-2s_*\ge1/3\); across blocks it is \((1-s_*)^2\ge4/9\). By continuity in a small chart, all single and pair covariance determinants are uniformly bounded below by positive numbers. Triple-coordinate covariances need not be nondegenerate; for \(m=3\), the three coordinates in a block are subject to a linear relation. The proof below deliberately conditions on at most two shells and does not assume any higher covariance determinant bound.

Let \(\eta\in(0,1]\) and choose a smooth even function \(f_\eta:\mathbb R\to[0,1]\) which is zero for \(|x|\le r-\eta\), one for \(|x|\ge r+\eta\), and whose derivatives of orders one and two are bounded respectively by \(C/\eta\) and \(C/\eta^2\). A fixed smooth increasing cutoff of \((|x|-r)/\eta\) provides this for \(r>2\); it is constant near zero. These derivatives are supported in the two shells \(||x|-r|\le\eta\). For each subset \(I\) of distinct indices, \(|I|\ge3\), consider
\[
                  L_{\eta,I}(A)
                    =\mathbb E\prod_{i\in I}f_\eta(X_i(A)).
\]
For fixed \(\eta\) differentiation under the Gaussian expectation is justified by bounded cutoff derivatives and finite Gaussian moments. We now show uniformly in \(\eta\) and all \(A\) in a small chart
\[
                |D_\Xi^2 L_{\eta,I}(A)|
                   \le C e^{-6r^2/5}\|\Xi\|_F^2                 \tag{24}
\]
for all large \(r\) and all tangent directions \(\Xi\) in the matrix chart.

For clarity write a prime for differentiation along \(\Xi\). Derivatives \(X_i',X_i''\) are linear forms in \(Z\) whose bounds are \(C\|\Xi\|_F|Z|\) and \(C\|\Xi\|_F^2|Z|\) respectively. The formal product differentiation terms consist of
\[
 \begin{split}
     & f_\eta'(X_i) X_i''\prod_{h\ne i} f_\eta(X_h),\\
     & f_\eta'(X_i) f_\eta'(X_j) X_i'X_j'
                              \prod_{h\ne i,j} f_\eta(X_h),\\
     & f_\eta''(X_i)(X_i')^2\prod_{h\ne i} f_\eta(X_h).
 \end{split}
\]
The last type would contain a divergent \(\eta^{-2}\) factor if bounded directly. Instead let \(w_i=\ell_i/|\ell_i|^2\), fixed for the Gaussian variable \(Z\) at the given \(A\). Its norm is uniformly bounded and \(\partial_{w_i}f_\eta'(X_i)=f_\eta''(X_i)\). The Gaussian integration by parts formula \(\mathbb E\partial_w H(Z)=\mathbb E[(Z\cdot w)H(Z)]\) gives
\[
 \begin{split}
 &\mathbb E\left[f_\eta''(X_i)(X_i')^2
                                \prod_{h\ne i}f_\eta(X_h)\right]\\
 &\ =\mathbb E\left[f_\eta'(X_i)
       \Big((Z\cdot w_i)(X_i')^2
                         -2X_i'(\ell_i'\cdot w_i)\Big)
                                    \prod_{h\ne i} f_\eta(X_h)\right]\\
 &\quad-\sum_{j\ne i}\mathbb E\left[
       f_\eta'(X_i) f_\eta'(X_j)
          (X_i')^2(\ell_j\cdot w_i)
                               \prod_{h\ne i,j} f_\eta(X_h)\right].
 \end{split}
\]
The products here are over \(I\) with the indicated indices omitted. All coefficients besides the cutoffs are bounded by \(C\|\Xi\|_F^2(1+|Z|^3)\). Every resulting term has at most two shell derivatives \(f_\eta'\), and crucially still has at least three distinct coordinates with \(|X_i|\ge r-\eta\): the derivative coordinates are in their shells and every other retained cutoff is zero below threshold. Thus on its support
\[
                          |Z|^2=|V(A)Z|^2
                           =|X(A)|^2\ge 3(r-1)^2 .                \tag{25}
\]
This uses the fact that the frame \(V(A)\) is orthonormal, even when triple coordinate projections are linearly dependent.

To bound the expectation of such a term, split the Gaussian density
\[
       e^{-|Z|^2/2}
           \le e^{-5(r-1)^2/4}\, e^{-|Z|^2/12}
\]
on the support (25), allocating fraction \(5/6\) of its exponent to the tail. Integrate the remaining polynomial Gaussian factor against the one or two shell constraints and their derivative factors \(C/\eta\) or \(C/\eta^2\). The shell measure factors cancel these precisely. In detail, orthogonally split the \(Z\)-space into the span of the one or two corresponding rows \(\ell_i,\ell_j\) and its orthogonal complement. On the first part the linear map to the one/two coordinates has Jacobian \(|\ell_i|\) or square root of the pair covariance determinant, both bounded below uniformly in the chart. Each of the at most two shells is a union of intervals of total length \(4\eta\), so their joint Lebesgue measure, after this linear coordinate transformation, is at most \(C\eta^l\), where \(l=1\) or \(2\). The polynomial factor \((1+|Z|^3)e^{-|Z|^2/12}\) is bounded in the first part times an integrable Gaussian-polynomial bound in the complementary part (split the exponent further into two halves if needed). Thus its integral over the shell constraints is at most \(C\eta^l\) uniformly in the shell centers and radius. After multiplying by the derivative factors \(C/\eta^l\), the expected term is bounded by
\[
                     C\|\Xi\|_F^2 e^{-5(r-1)^2/4}.
\]
For all sufficiently large \(r\), this is at most \(C\|\Xi\|_F^2 e^{-6r^2/5}\) because \(5/4>6/5\). This proves (24) without any assertion that a triple or higher Gaussian covariance is invertible. The use of (25) rather than a triple density is what avoids that degeneracy.

Now form the smoothed inclusion-exclusion remainder
\[
          {\mathcal R}_{\eta,r}(A)
                        =\sum_{|I|\ge3}(-1)^{|I|+1} L_{\eta,I}(A).
\]
For fixed \(n\) the finite sum preserves (24) with a constant \(C_n\). Its first derivative at \(A=0\) is zero by symmetry, as follows. The group of all permutations within each reference block fixes every column of \(U_*\). Each such coordinate permutation \(P\) preserves \(E_*\), so \(PV_*=V_*R_P\) for an orthogonal matrix \(R_P\) on \(\mathbb R^{n-k}\). Formula (23) shows that it sends the graph parameter \(A\) to \(R_P A\). Since all indices are summed symmetrically, Gaussian law and coordinate permutations make \({\mathcal R}_{\eta,r}(R_P A)={\mathcal R}_{\eta,r}(A)\). The average of the operators \(R_P\) over this finite group is zero: averaging coordinate permutations in each block projects onto the subspace of vectors constant on each block, which is \(F_*\), and this annihilates \(E_*\). Thus for any linear derivative \(\Lambda\) at zero its invariance gives \(\Lambda(A)=\Lambda(\mathbb E_P R_P A)=0\). Integrate (24) along the segment from zero to \(A\) in a small matrix ball to get
\[
     |{\mathcal R}_{\eta,r}(A)-{\mathcal R}_{\eta,r}(0)|
                         \le C e^{-6r^2/5}\|A\|_F^2 .
\]
As \(\eta\to0\), every cutoff converges to the sharp event indicator almost surely, since each coordinate has a nondegenerate univariate Gaussian distribution in this chart, and the finite products and sums converge by dominated convergence. The same bound therefore holds for the sharp remainder; no differentiability of that sharp remainder has been assumed.

Finally the block-deviation energy has the exact frame identity
\[
              D=\|(I-U_*U_*^T)U(A)\|_F^2
                     =\|A(I+A^TA)^{-1/2}\|_F^2 .
\]
The first expression subtracts the block row means, precisely the definition in (14). On a small matrix ball the last norm squared is comparable to \(\|A\|_F^2\) with absolute positive constants, for example from its singular values \(\sigma/\sqrt{1+\sigma^2}\). Thus the proved sharp-remainder inequality is (22).

## 6. Exact local optimality and conclusion

Combine the exact remainder identity (9), the single-tail lower difference (16), the within-block pair upper difference (20), the cross-block pair upper difference (21), and the sharp remainder comparison (22). Taking the sign of the pair terms into account gives, in the chosen reference neighborhood,
\[
 \begin{split}
 {\mathcal U}_r(F)-{\mathcal U}_r(F_*)
     &\ge \left[c r^3 e^{-4r^2/5}
                  - C e^{-9r^2/10}
                  - C e^{-(1+\beta)r^2}\right]\sum_i\delta_i^2\\
     &\quad +\left[c_5 e^{-(1+\gamma)r^2}
                  - C e^{-(1+\beta)r^2}
                  - C e^{-6r^2/5}\right]D .
 \end{split}
\]
Since \(0<\gamma<\min(\beta,1/10)\), both brackets are strictly positive for all sufficiently large \(r\) at fixed \(m,k\). In particular the difference is positive unless \(D=0\). By (23) and the last identity of Section 5, \(D=0\) if and only if \(A=0\) in the chart, that is \(F=F_*\). Thus we have proved exact strict local optimality on one fixed neighborhood for all sufficiently large radii, not just a Hessian at the reference or a limiting shape statement. Signed coordinate permutations give the same result around every member of the finite maximizing family.

Section 3 shows that every global minimizer for sufficiently large \(r\) lies in these neighborhoods. Otherwise one could take a sequence of such minimizers outside them and obtain a nonreference limit, contradicting the already proved alignment count. The strict local comparison just proved forces each global minimizer to be one of the reference kernels. Conversely all members of this signed coordinate-permutation family have the same measure by cube and Gaussian symmetries, so all are optimizers. This proves the exact classification of subspaces (1).

The subspace (1) is an orthogonal direct sum of \(k\) diagonal hyperplanes in disjoint coordinate blocks, and the Gaussian on it is the product of the intrinsic Gaussians on those blocks. The intersected cube also factors as the product of the \(k\) block sections. This gives (2). \(\square\)

## 6.1. Sharp second-order asymptotics in all dimensions \(n>2k\), without divisibility

The global localization and pair coefficient of Sections 2–3 also yield a precise asymptotic theorem when the codimension \(k\) does not divide \(n\). In this paragraph there is **no** exact finite-radius classification asserted in the nondivisible case; the local block stability comparison of Sections 4–5 was specific to equal complete blocks.

**Corollary.** Fix integers \(n>2k\ge2\). Put
\[
     s_*=\frac{k}{n},\qquad m=\lfloor n/k\rfloor\ge2,\qquad
     n=h m+t,\quad 0\le t<m,\qquad
     N_{\max}=h\binom m2+\binom t2 .
\]
Here a zero remainder means that there is no partial block. As \(r\to\infty\),
\[
 \min_{\dim F=k}{\mathcal U}_r(F)
     =n f_r(s_*)-
       \frac{N_{\max}}{\pi\sqrt{1-2s_*}}\,
                       r^{-2}e^{-r^2}+o(r^{-2}e^{-r^2}).          \tag{28}
\]
Every accumulation point of minimizing kernels has equal squared row norms \(s_*\), and its parallel/antiparallel row classes have the sizes
\[
     \underbrace{m,\ldots,m}_{h\ {\rm classes}},
                              \quad t\text{ if }t>0.             \tag{29}
\]
In the divisible case this agrees with the stronger exact eventual result already proved. For nondivisible \(n/k\) the directions of distinct classes need not be orthogonal, and we do not assert that every such maximally packed tight frame occurs as an optimizing limit. The formula determines the exact leading and second-order tail terms of the optimal Gaussian probability, since the section probability is one minus \({\mathcal U}_r\).

**Proof.** For a uniform-diagonal tight frame with \(s_i=s_*\), the identity \(\sum_j (v_i\cdot v_j)^2=s_*\) used in Section 3 gives each parallel class cardinality at most \(1/s_*=n/k\), hence at most \(m\). If the class sizes are \(m_1,\ldots,m_g\), the exact number of aligned unordered distinct pairs is \(\sum_{\ell=1}^g\binom{m_\ell}{2}\), with \(1\le m_\ell\le m\) and \(\sum_\ell m_\ell=n\). The maximum is \(N_{\max}\), with equality only for the multiset (29). To see this, if there are two nonfull positive classes of sizes \(a\ge b>0\), \(a<m\), move one element from the second to the first. This strictly increases the sum of binomial coefficients by \(a-b+1>0\), preserves the upper cap, and allows deletion of a zero class. Repeating until no two nonfull positive classes remain produces exactly (29), and any other multiset is strictly below that maximum.

There exists a real equal-row-norm tight frame with exactly the class sizes (29). For the positive integers \(m_\ell\) in that multiset put \(c_\ell=m_\ell s_*\in(0,1]\). Then \(\sum_\ell c_\ell=k\); in particular the number of classes \(g\) is at least \(k\). The vector \((c_\ell)\) is majorized by \((1,\ldots,1,0,\ldots,0)\) with \(k\) ones and \(g-k\) zeros: in decreasing order its first \(j\) terms have sum at most \(j\) for \(j\le k\) and at most \(k\) for \(j\ge k\), with equal full sums. By the real Schur–Horn theorem [SH], there is a real symmetric projection of rank \(k\) in \(\mathbb R^g\) with diagonal \((c_\ell)\). Choose an orthonormal-column \(g\)-by-\(k\) frame for its range, with rows \(w_\ell\) of squared norms \(c_\ell>0\). Thus \(\sum_\ell w_\ell w_\ell^T=I_k\). Put \(u_\ell=w_\ell/\sqrt{c_\ell}\) and construct the \(n\) rows of the desired kernel by repeating \(\sqrt{s_*}u_\ell\) exactly \(m_\ell\) times. Then each row has squared norm \(s_*\), and
\[
           \sum_i v_i v_i^T
                    =\sum_\ell m_\ell s_* u_\ell u_\ell^T
                    =\sum_\ell w_\ell w_\ell^T=I_k.
\]
These repeated classes cannot coalesce further: distinct classes from (29) have combined size greater than \(m\) (two full classes, or a full class and the single positive remainder), whereas every aligned class of a uniform frame has at most \(m\) rows. Hence the constructed frame has exactly \(N_{\max}\) aligned pairs. The Schur–Horn existence is a classical input, not a new projection realization result.

All calculations giving the pair coefficient (10) in Section 2 used only a uniform limit \(s_*=k/n<1/2\), not the equality \(s_*=1/m\): in particular the favorable covariance matrix (11) is positive definite because \(n>2k\). Therefore a fixed comparison frame just constructed has
\[
    {\mathcal U}_r(F_{\rm cmp})
      =n f_r(s_*)-\frac{N_{\max}}{\pi\sqrt{1-2s_*}}\,
                                     r^{-2}e^{-r^2}
                         +o(r^{-2}e^{-r^2})
\]
by (9),(10), since the triple error is smaller. This is the required upper estimate for the minimum.

For the lower estimate take any sequence \(r_j\to\infty\) and minimizing kernels. Compactness gives a subsequence tending to \(F_0\). The single-coordinate comparison to \(F_{\rm cmp}\), exactly as in Section 3 using only the uniform comparison norms, implies that \(F_0\) has uniform squared row norms \(s_*\). Jensen (6), the exact pair limsup (10), and the global remainder bound (9) give along this subsequence
\[
    \limsup_{j\to\infty}r_j^2 e^{r_j^2}
                 [\,n f_{r_j}(s_*)-{\mathcal U}_{r_j}(F_{r_j})\,]
            \le \frac{\#\{\text{aligned pairs at }F_0\}}
                         {\pi\sqrt{1-2s_*}}
            \le\frac{N_{\max}}{\pi\sqrt{1-2s_*}}.
\]
The comparison frame already gives the reverse limit inferior along every sequence. Hence both bounds force exactly (28) and, for every such optimizing limit, force equality in the packing bound, equivalently (29). This proves the corollary. It neither requires nor claims exact finite-radius optimality of any given frame in the nondivisible case. \(\square\)

[SH] Alfred Horn, *Doubly stochastic matrices and the diagonal of a rotation matrix*, Amer. J. Math. 76 (1954), 620–630, DOI 10.2307/2372705, Theorem 4, pp. 622–624, actual https://www.convexoptimization.com/TOOLS/AHorn.pdf . This is the real orthostochastic realization form of Schur–Horn used above. Its use is only to realize the diagonal of a finite-dimensional real orthogonal projection.

## 7. Precise prior and scope

[Z] Artem Zvavitch, *Gaussian measure of sections of dilates and translations of convex bodies*, Advances in Applied Mathematics 41 (2008), 247–254, actual author's PDF https://www.math.kent.edu/~zvavitch/zvavitch_sections_shifts_dilates.pdf#page=5 , §3, concerns the hyperplane Gaussian cube dilation question. The 2013 AIM problem list, actual https://aimath.org/pastworkshops/sectionsconvexproblems.pdf#page=2 , §1.4–1.5, explicitly includes other codimensions and Gaussian measures among the cube extremal-section questions. We do not claim a solution of all these variants.

[BGMN] Franck Barthe, Olivier Guédon, Shahar Mendelson, Assaf Naor, *A probabilistic approach to the geometry of the \(\ell_p^n\)-ball*, Ann. Probab. 33 (2005), 480–513, DOI 10.1214/009117904000000874, actual author PDF https://maths-people.anu.edu.au/~mendelso/papers/published/journal/bgmn.pdf#page=29 , §3.3 Theorem 10, states the all-dimensional Gaussian cube-section upper bound and specifically its sharpness when section dimension divides ambient dimension. Both their bound and its sharpness cases are prior, and no new assertion is made about \(m=2\) here. The proposed block hyperplanes have dimension \(d=(m-1)k\) with \(m\ge3\), a nondivisor of \(n\), and the result concerns the exact eventual optimizer, not a new dimension-only upper-bound formula throughout all radii.

A different and important recent shape antecedent is Lluis Eriksson, *Optimal antipodal coverings and Euclidean cube sections in growing codimension*, AIRR ARR-2026-6DXJ8A99CN87VVW9 v1, December 30, 2026, actual PDF https://airr.science/papers/ARR-2026-6DXJ8A99CN87VVW9/ARR-2026-6DXJ8A99CN87VVW9-v1.pdf , Theorem 1, p. 2 and Corollary 2. Under its stated dimension and gap hypotheses it gives exact minimum squared Euclidean Banach–Mazur distortion of cube sections, with maximizing/minimizing geometry given by kernels of block sums of balanced odd lengths (and possibly a free coordinate). This includes the equal odd-block zero-sum subspaces in its applicable regimes. Its objective is Euclidean distortion, not Gaussian section mass. We explicitly credit this prior for the shared optimizer geometry in those regimes and do not claim the zero-sum block shapes themselves as new. Our objective and conclusion (exact large Gaussian dilation and pair-tail coefficient) are distinct.

For avoidance of confusion, the recent unweighted central cube section work *Maximal sections of the cube*, arXiv:2611.30144 (November 2026, actual indexed abstract https://arcxiv.org/abs/2611.30144), concerns ordinary Lebesgue volume and products of coordinate-block diagonal **lines** with balanced block sizes, a distinct optimizer pattern and regime. It is not a first ordinary cube-section theorem claimed here.

[E] Lluis Eriksson, *Sharp Dimension-Free Upper Bounds and Phase-Transition Geometry for Gaussian Hyperplane Sections of the Cube*, AIRR ARR-2026-3TSPHGNZ1V8Y7T9E v1, December 14, 2026, actual https://airr.science/papers/ARR-2026-3TSPHGNZ1V8Y7T9E/ARR-2026-3TSPHGNZ1V8Y7T9E-v1.pdf , Theorem 1.5(iii), §7.3 gives exact eventual signed-diagonal uniqueness for each fixed \(n\) in codimension one. Its leading-tail/Hessian mechanism is explicitly prior. [H] *An absolute radius for the exact maximal Gaussian hyperplane section of every cube*, January 2, 2027, companion actual main `df2fc7fa6f557d78b9874e50183d2793e4a02303`, proof `ab41df979a981285477c91da8f48eb48aacd4ebf`; our earlier logarithmic-radius paper is actual main `8ae1b507f9f507953bb15a655dd5608c332d5214`, proof `2e142bbb9927ddb030cc879260d9f14e187bf7af`. This paper extends to \(k\ge2,m\ge3\), for fixed dimension/codimension. It does not claim a uniform threshold in those parameters.

The classical bivariate Gaussian correlation derivative, Gaussian tail bound, Mills estimates, elementary tight-frame identity, Grassmann graph chart, and Gaussian integration by parts are derived or explicitly identified where used. The new mechanism is the second-order pair coefficient selecting equal aligned row blocks and the exact local within-block correlation loss versus all higher intersections, including possible degenerate triple marginals. Independent cold proof and exact current-source receipts follow below.


### Independent scope and proof checks (January 2, 2027)

Discovery, comb and prior independently reconstructed the full equal-block proof (36,538 bytes), including the local smoothed triple-and-higher intersection derivative bound even with degenerate triple marginals. Discovery, comb, and prior independently reconstructed the added nondivisible section 6.1 (42,743 bytes), including sharp integer packing, the real Schur–Horn realization and the limiting packed class structure. The two additional notes identify the fixed-dimension and nonuniform nature of the result. The final external exact-scope search at 18:23 UTC used separate title/abstract and claim-only rankings across AIRR 5,413 and WRS 14,045 records and direct current sources. The closest exact source, Eriksson's Euclidean distortion result [E2], was read in its actual December 30 v1 PDF and differs in objective; no matching Gaussian theorem was found. The own-repository gate inspected complete canonical main bbb74b178, including Geometry (7,902 entries), Convex-Geometry (191), Analysis (4,284), Functional-Analysis (351), Harmonic (35), Mathematical-Physics (3,771), and Statistics (119), plus the previously complete Probability tree at 8962f714 and the intervening unrelated differences. The existing Gaussian hyperplane parents and the recent non-Gaussian cube geometry results are distinct. These are scoped checks, not external refereeing.

Final independent current-scope refresh at 18:31 UTC for the nondivisible coefficient and packed-limit theorem found no exact antecedent; the nearest additional WRS result P005789 concerns large-p unweighted p-norm ball sections, not Gaussian probability. On the final integrated manuscript the root independently reconstructed the full proof, including the varying covariance pair coefficient, local single and pair losses, higher-intersection smooth derivative bound, and the complete nondivisible realization and limiting argument (HARD). Final frozen mathematical scope: exact eventual equal-block optimum for fixed n=mk with m≥3,k≥2; sharp second-order asymptotics and packed limit classes for every fixed n>2k. No dimension-uniform radius or complete nondivisible finite-radius classifier.
