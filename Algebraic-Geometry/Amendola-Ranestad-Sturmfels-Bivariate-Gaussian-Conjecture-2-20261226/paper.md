# All bivariate Gaussian moment secants have the expected dimension

26 December 2026. Two independently assigned cold mathematical audits passed on exact frozen Améndola–Ranestad–Sturmfels Conjecture 2 manuscript SHA256 b8f301cdb0f6fa18895fecc6269312cc3b1987fff4977d3b10ec3736fd051649. The three exceptional exact integer certificates also passed independent recomputation and replay. No settled first-priority or external-acceptance claim.

## 1. Exact source and theorem

Améndola, Ranestad and Sturmfels (ARS), *Algebraic Identifiability of Gaussian Mixtures*, Int. Math. Res. Not. 2018(21), 6556–6580, DOI 10.1093/imrn/rnx090, arXiv:1612.01129v2, https://arxiv.org/pdf/1612.01129 , equation (1) and Conjecture 2, p.2, ask whether every secant variety of the bivariate Gaussian moment variety is nondefective, for all moment orders and component counts. They prove the univariate result in Theorem 1, and show defects for higher-dimensional third moments. They report numerical evidence for the bivariate conjecture through degree 24. Their introductory distinction is important: algebraic identifiability means generically **finite-to-one** when the number of available coordinates is sufficient; rational identifiability means generic uniqueness, a separate assertion.

We establish the full equality in their (1) for \(n=2\), all \(d,k\) in the source range. Explicitly let \(G_{2,d}\subset\mathbb P^{\binom{d+2}{2}-1}_{\mathbb C}\) denote the Zariski closure of moment vectors, including zeroth moment one, of bivariate Gaussians through total order \(d\). For \(d\ge2\) its dimension is five. The \(k\)-th secant here is the closure of spans of \(k\) points (the source's convention, \(k=1\) denotes the variety itself).

**Theorem.** For all integers \(d\ge2,k\ge1\),
\[
 \boxed{\quad\dim\operatorname{Sec}_k(G_{2,d})
 =\min\left\{6k-1,\binom{d+2}{2}-1\right\}.\quad}                 \tag{1}
\]
The moment map for normalized \(k\)-component bivariate Gaussian mixtures is therefore generically finite-to-one over the complex numbers whenever \(\binom{d+2}{2}\ge6k\). If \(\binom{d+2}{2}<6k\), generic fiber dimension is exactly \(6k-\binom{d+2}{2}>0\). No generic uniqueness, degree of this generically finite map, or numerical statistical identifiability is asserted. Order zero and order one have full ambient image dimension zero and two respectively for all \(k\); they are trivial if one reads the source formula at those orders despite the five-parameter variety dimension assumption applying to \(d\ge2\).

The decisive link is to classical interpolation of **triple points** in the projective plane, not only the more familiar double-point Alexander–Hirschowitz theorem. At zero covariances the six cone-Jacobian directions of a Gaussian component are the evaluations of polynomials and all first and second partial derivatives at its mean. Thus the rank question specializes exactly to generic triple-point conditions. The complete equal-multiplicity-three plane classification (Hirschowitz; Ciliberto–Miranda) leaves just three exceptional pairs \((d,k)\). We exhibit a nonzero exact integer Jacobian minor in each, using positive-definite integer covariance witnesses. No interpolation conjecture remains as a dependency.

## 2. Cone map and its Jacobian

Work first over \(\mathbb C\). Write a bivariate Gaussian parameter as
\[
 (\mu_1,\mu_2,a,b,c),\quad
 \Sigma=\begin{pmatrix}a&b\\b&c\end{pmatrix}.
\]
The formal generating function
\[
 E(s,t)=\exp\left(\mu_1s+\mu_2t+\tfrac12 a s^2+b st+\tfrac12 c t^2\right)
       =\sum_{i,j\ge0}m_{ij}\frac{s^it^j}{i!j!}                  \tag{2}
\]
defines polynomial moments \(m_{ij}\) in these five variables. For real \(\mu\) and positive-definite \(\Sigma\), this agrees with the ordinary moment generating function, so the formal polynomial map indeed extends the real Gaussian moments. All calculations are in characteristic zero. Set \(m_{ij}=0\) for negative indices.

Form the unrestricted mixture **cone** map
\[
 \Phi:\mathbb A^{6k}\to\mathbb A^{N+1},\qquad
 \Phi_{ij}=\sum_{\ell=1}^k \lambda_\ell m^{(\ell)}_{ij},
 \quad i+j\le d,\quad N+1=\binom{d+2}{2}.
\]
The parameters consist of the independent weights \(\lambda_\ell\) and the five Gaussian parameters per component. Its image closure is the affine cone over \(\operatorname{Sec}_k(G_{2,d})\): the family with real positive-definite covariance and real means and positive weights is a nonempty Euclidean-open subset of the affine parameter space, hence Zariski dense, and normalization/projects to the secant mixture closure. A nonzero vector obtained with arbitrary complex weights is a linear combination of moment vectors; conversely the cone over the secant closure is the closure of these linear combinations. Thus the geometric problem reduces to a rank lower bound for the Jacobian of \(\Phi\).

Taking all weights \(\lambda_\ell=1\), transpose the Jacobian so the six parameter rows of each component are in order \((\lambda,\mu_1,\mu_2,a,b,c)\). Differentiating (2) in the parameters gives these entries at moment column \((i,j)\):
\[
 \begin{pmatrix}
 m_{ij}\\
 i\,m_{i-1,j}\\
 j\,m_{i,j-1}\\
 \tfrac12 i(i-1)m_{i-2,j}\\
 ij\,m_{i-1,j-1}\\
 \tfrac12 j(j-1)m_{i,j-2}
 \end{pmatrix}.                                                   \tag{3}
\]
Here \(b\) is the single shared off-diagonal covariance entry, so its exponent coefficient in (2) is \(bst\), not \(\tfrac12 bst\). This gives the indicated full \(ij\) derivative. The weights are unnormalized deliberately so that the affine cone has the six rows; projectivizing will subtract one dimension.

For a polynomial map in characteristic zero, dimension of the irreducible image closure equals its generic Jacobian rank (equivalently the transcendence degree of its coordinate functions; this is the usual differential criterion). Every nonzero minor at even one parameter point gives the same rank lower bound generically. Thus finding rank \(\min(6k,N+1)\) at any specialization suffices and is also the maximal possible rank.

## 3. Zero covariances produce all triple-point conditions

If a component has zero covariance \(a=b=c=0\), then \(m_{ij}=\mu_1^i\mu_2^j\). Pair a column coefficient vector with the polynomial \(f(x,y)=\sum_{i+j\le d}f_{ij}x^iy^j\). The six rows of (3) are precisely
\[
 f(\mu),\quad f_x(\mu),\quad f_y(\mu),\quad
 \tfrac12 f_{xx}(\mu),\quad f_{xy}(\mu),\quad\tfrac12 f_{yy}(\mu).
\]
The factors \(1/2\) are invertible and do not affect rank. Thus, with all covariance matrices zero, the kernel of the transposed Jacobian acting on coefficient vectors consists of polynomials of degree at most \(d\) vanishing to order at least three at each of the \(k\) mean points. Homogenization identifies this kernel with the vector space of degree-\(d\) plane forms with multiplicity at least three at \(k\) general points of \(\mathbb P^2\). The means range over the dense affine chart of the projective plane, so "general points" in this interpolation theorem are accessible by the specialization. The rank is the ambient vector dimension \(\binom{d+2}{2}\) minus the dimension of that plane linear system as vector space.

For \(d\le2\), vanishing to order three at even one point forces the polynomial to be zero, so the rank is full ambient; in particular \(d=2\) gives six independent rows from a single component. This directly handles the low-order cases. For \(d\ge3\) we use the precise interpolation classification below.

## 4. The classical interpolation input and its exact three exceptions

Ciliberto and Miranda, *Degenerations of Planar Linear Systems*, arXiv:alg-geom/9702015v2, https://arxiv.org/pdf/alg-geom/9702015 , Lemma 7.1 (p.19) and Theorem 8.1 (p.21), prove that their quasi-homogeneous plane systems \(\mathcal L(d,m_0,n,m)\) with \(m\le3\) are special exactly in the listed \((-1)\)-special cases. Here \(m_0\) is the multiplicity of one extra general point and \(n\) points have equal multiplicity \(m\). The equal-multiplicity triple problem is exactly the case \(m_0=0,n=k,m=3\): the extra point with multiplicity zero imposes no condition. This is the full classification for arbitrary degree and number of general points, not merely the large-degree range or equal-multiplicity conjecture for unbounded multiplicity. Their work itself credits earlier results of Hirschowitz.

A general triple point imposes six conditions (the Taylor terms of degrees zero, one, two). Hence the expected vector-space dimension is
\[
 \max\{0,\binom{d+2}{2}-6k\}.
\]
The projective dimension convention in Ciliberto–Miranda is one less (empty dimension \(-1\)); their expected dimension is \(\max(-1,v)\), where \(v\) is the degree-d projective dimension minus total imposed conditions. Read Lemma 7.1 at \(m=3,m_0=0\). The complete m=3 list is:
\[
\begin{array}{ll}
 \mathcal L(4,0,2,3), &\mathcal L(6,0,5,3),\\
 \mathcal L(6,2,4,3), &\mathcal L(3e,3e-3,2e,3),\ e\ge1,\\
 \mathcal L(3e+1,3e-2,2e,3),\ e\ge1,&
 \mathcal L(4e,4e-2,2e,3),\ e\ge1,\\
 \mathcal L(d,d-1,e,3),\ 2d\ge5e\ge5,&
 \mathcal L(d,d,e,3),\ d\ge3e\ge3 .
\end{array}
\]
Imposing the extra multiplicity \(m_0=0\), the only cases in this list are the first two and the \(e=1\) member of \(\mathcal L(3e,3e-3,2e,3)\). All other displayed extra multiplicities are strictly positive for their permitted parameters. Thus the complete set of homogeneous triple-point exceptions relevant to the present Jacobian is
\[
 (d,k)=(3,2),\quad(4,2),\quad(6,5).                               \tag{4}
\]
For reference, their actual projective dimensions from the same lemma are \(0,3,0\) respectively, whereas their expected projective dimensions are \(-1,2,-1\). The defects are exactly one in the specialized triple-point rank, but rank at nonzero covariances need not retain this defect.

For every other \(d,k\), the dimension of the zero-covariance Jacobian kernel is the expected dimension above. Therefore its rank is precisely \(\min(6k,\binom{d+2}{2})\). This is already the maximum generic rank in all nonexceptional cases. The use of zero covariance is a specialization of a polynomial map, not an assumption that degenerate Gaussians constitute an open set of ordinary positive-definite distributions. A nonzero polynomial minor on this specialization remains nonzero on a nonempty Zariski-open set in full parameters. Since covariance-positive-definite, means-real, positive weights give a Euclidean-open real parameter set, no nonzero polynomial can vanish throughout that set. Thus the rank conclusions are applicable to the closure of genuine Gaussian mixtures too.

## 5. Exact certificates for the three exceptional cases

The remaining finite cases are settled by explicit integer witnesses. Use component means and covariance entries in the parameter order \((\mu_1,\mu_2,a,b,c)\):
\[
\begin{array}{c|rrrrr}
\ell &\mu_1&\mu_2&a&b&c\\\hline
1 &0&0&1&0&2\\
2 &1&2&3&1&1\\
3 &-2&1&2&-1&3\\
4 &3&-1&4&1&2\\
5 &-1&-3&1&0&5
\end{array}                                                     \tag{5}
\]
All five covariances are positive definite: \(a>0\) and the determinants \(ac-b^2\) are \(2,2,5,7,5\), respectively. For the two-component cases use rows 1 and 2 of this table, and for the five-component case use all five. All weights are one in the cone map.

To define the minors unambiguously, order columns \((i,j)\) by increasing total degree \(h=i+j\), and within each degree by \(i=0,1,\ldots,h\). Order rows by component \(\ell=1,\ldots,k\), then by the six parameter directions in (3). Let \(M_{d,k}\) be the square submatrix consisting of the first \(n_{d,k}=\min(6k,\binom{d+2}{2})\) rows and first \(n_{d,k}\) columns. For each pair in (4), this explicit leading square minor is nonzero:
\[
\begin{array}{c|c|r|r}
(d,k)&n_{d,k}&\det M_{d,k}\text{ in }\mathbb Z&
                       \det M_{d,k}\pmod{101}\\\hline
(3,2)&10&-216&87\\
(4,2)&12&8424&41\\
(6,5)&28&-204793237291908557949555276085639953600&43 .
\end{array}                                                     \tag{6}
\]
In the first case this means the first ten rows and all ten columns; in the second all twelve rows and the first twelve of fifteen columns; in the third the first twenty-eight of thirty rows and all twenty-eight columns. This avoids any reliance on adaptive row/column choices for defining the witnesses. Only the nonzero residues would suffice to establish nonzero integer determinants; we provide the exact determinants as a stronger reproducible certificate.

Here is a simple recurrence for reconstructing the entries without symbolic Gaussian integrations. Differentiating (2) in \(s,t\) gives
\[
 m_{ij}=\begin{cases}
 1,&i=j=0,\\
 \mu_1 m_{i-1,j}+(i-1)a m_{i-2,j}+j b m_{i-1,j-1},& i\ge1,\\
 \mu_2 m_{0,j-1}+(j-1)c m_{0,j-2},& i=0,j\ge1 .
 \end{cases}                                                     \tag{7}
\]
Negative-index moments are zero. Each term on the right has lower total degree, so this recursively computes all entries in integer arithmetic for integer parameters. The derivative matrix (3) is then also integer because \(i(i-1)/2\) and \(j(j-1)/2\) are integers. Determinants in (6) were evaluated by exact fraction-free Bareiss elimination and independently by modular Gaussian elimination at prime 101; both residues agree.

A short dependency-free JavaScript BigInt checker (supplied alongside the candidate) implements (5), (7), (3), the fixed leading minors, and fraction-free determinant recurrence. For each pivot, the lower-right matrix is updated using
\[
 B_{ab}\ \longleftarrow\
 \frac{B_{ab} B_{ii}-B_{ai}B_{ib}}{\text{preceding pivot}},
 \qquad a,b>i,
\]
starting with denominator one, using row swaps and their sign if necessary, and asserting exact divisibility. The checker verifies the positive-definite conditions and all determinants in (6), printing PASS. Its exact saved source is 2210 UTF-8 bytes, SHA256 99f6a849cb6edf90bad0511dfa632e343ada27399ef2a0fa608e4f782462ca6a. This finite check certifies actual Gaussian moment Jacobian minors, not a surrogate interpolation system. It can also be reproduced in any exact integer or finite-field system using just the displayed recurrences and parameters.

The nonzero minors show that each exceptional pair has full possible rank \(\min(6k,N+1)\) despite the special zero-covariance linear system. No untested degrees or component counts outside (4) remain after the classical interpolation classification.

## 6. Dimension, fibers and interpretation

Combining Sections 3–5, the generic rank of the cone mixture moment map is exactly
\[
 \min(6k,N+1).
\]
Its image closure is a nonzero cone, so its projective dimension is the affine dimension minus one:
\[
 \dim\operatorname{Sec}_k(G_{2,d})
 =\min(6k,N+1)-1 ,
\]
which is (1), exactly the nondefectivity statement of ARS Conjecture 2.

For weighted probability mixtures normalized by \(\sum_\ell\lambda_\ell=1\), the zeroth moment is identically one. This normalized parameter space has dimension \(6k-1\); the cone map on the open set of nonzero sum of weights is the product of a nonzero scale and the normalized map, by rescaling weights. Thus the normalized moment image dimension is also \(\min(6k-1,N)\). The characteristic-zero fiber dimension theorem implies generic fiber dimension \((6k-1)-\min(6k-1,N)\). When this is zero, a generic affine fiber is a zero-dimensional finite-type scheme whose underlying set is finite; component permutations may account for some but not necessarily all of it. This is the source's algebraic identifiability, exactly when there are enough coordinates. When fewer than \(6k-1\) nonconstant moments are available, nondefectivity instead means the ambient is filled and generic fibers are positive-dimensional, not finite. We do not claim rational identifiability, recovery degree, stability/noise performance, or global uniqueness for special or real parameters. This distinction explicitly respects the source introduction following Eq. (1).

## 7. Prior and scope

The original ARS v2 p.2 Conjecture 2 exact statement and Eq. (1) were checked directly. The authors' prior numerical verification through order 24 covers the sizes of the exceptional cases; the new contribution is the exact reduction that closes **all** orders and component counts and a finite exact certificate, not first computation of those individual low-order ranks. Ciliberto–Miranda alg-geom/9702015v2 Lemma 7.1 and Theorem 8.1 give the full triple-point interpolation input, with their prior Hirschowitz attribution. This is classical interpolation used as a bridge to Gaussian secant nondefectivity; no claim to solve a new plane fat-point interpolation problem is made. The cone-Jacobian dimension criterion, generating-function moment recurrence and exact determinant algorithms are standard.

Current ordinary searches for ARS bivariate Conjecture 2, Gaussian moment triple-point interpolation, author later work and bivariate nondefectivity found the primary source, Améndola's thesis repeating Conjecture 5.0.8, MathRepo/MathDB source lists, and related but different homoscedastic, centered and conditional-independent moment varieties. MathDB's source entry currently lists no solutions, but this is not a proof of priority. The direct conventional search found no equivalent all-order bivariate transfer through triple-point interpolation. Live exact-ID repository search \`1612.01129\` returned zero before investment. Indexed specialty queries and full archive access remain incomplete; denied routes were not bypassed. Two independently assigned cold mathematical and primary-source reviews passed; a separate direct current-prior search was performed, with complete novelty certification unavailable. The claim is only the actual source nondefectivity for bivariate unrestricted mean and covariance, every \(d,k\), and its precise finite-to-one consequence. No extrapolation to \(n\ge3\), where the source already gives defective cases, is implied.
