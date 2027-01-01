# The exact magnitude–Gaussian-boundedness transition for compact Hilbert boxes: signed Fourier rotations and universal Gaussian mixtures

Blake Stone — January 1, 2027

## 1. Main results and context

Let \(a=(a_i)_{i\geq1}\) be a nonnegative square-summable sequence and let

\[
B_a=\{x\in\ell_2:|x_i|\leq a_i\text{ for every }i\}.
\]

It is compact in the Hilbert norm: the tails are bounded uniformly by \((\sum_{i>N}a_i^2)^{1/2}\), and its finite-coordinate projections are compact. Translated boxes and orthogonal-coordinate boxes in an arbitrary Hilbert space are included by isometry.

**Theorem 1 (complete box phase).** The following are equivalent:

1. \(\sum_i a_i<\infty\).
2. \(B_a\) is Gaussian bounded (equivalently \(V_1(B_a)<\infty\)).
3. \(\operatorname{Mag}(tB_a)<\infty\) for some \(t>0\).
4. \(\operatorname{Mag}(tB_a)<\infty\) for every \(t>0\).

If \(\sum_i a_i=\infty\), a single sequence of finite signed mass-one competitors, or of their finite atomic approximations, with supports in \(B_a\) has Laplace kernel energy tending to zero uniformly on compact subintervals of positive scales \(t\). In particular the standard compact Hilbert cube \(\prod_i[-1/i,1/i]\) has infinite magnitude at every positive scale, although its diameter is finite.

In fact the necessity is much more robust than a property of the Laplace kernel. For a probability measure \(\rho\) on \([0,\infty)\), fix the normalized radial kernel

\[
k_\rho(x,y)=\int_{[0,\infty)}e^{-v\|x-y\|^2}\,d\rho(v).
\tag{1}
\]

For a compact metric subspace \(B\) of a Hilbert space, define its \(k_\rho\)-magnitude as the supremum over finite signed mass-one atomic measures \(\nu\) supported in \(B\) of the reciprocal energy \(1/E_\rho(\nu)\). In the following theorem the formula has its standard positive definite kernel meaning whenever \(\rho((0,\infty))>0\); the constant kernel can also be included with magnitude one. The convention \(1/0=+\infty\) applies.

**Theorem 2 (universal radial mixture extremality).** If \(a\in\ell_2\setminus\ell_1\), then for every such \(\rho\),

\[
\boxed{\ \operatorname{Mag}_{k_\rho}(B_a)
=\frac1{\rho(\{0\})}\ }. \tag{2}
\]

The same sequence of finite signed atomic competitors works for all \(\rho\), without any absolute continuity assumption on \(\rho\). In particular it works for every probability mixture of Gaussian kernels with no constant term. This theorem does not assert a finite-\(\ell_1\) sufficiency for all such mixture kernels: for example the single-Gaussian kernel already behaves differently from the Laplace kernel on finite-dimensional sets.

### Context

Meckes, *On the magnitude and intrinsic volumes of a convex body in Euclidean space*, Mathematika 66 (2020), arXiv:1904.08923, Theorem 1 and Corollary 2, proves the sufficient direction: compact Gaussian bounded subsets of a Hilbert space have finite magnitude. Earlier infinite-dimensional box magnitude computations in the taxicab metric belong to a different geometry; there the metric is an \(\ell_1\) sum and the kernel is a product. Our proof concerns the Hilbert norm and a non-product Laplace kernel. Separate preceding results in this research program treat axis hulls and ellipsoids by different signed-shell constructions, not general boxes. For boxes the critical condition is \(\ell_1\), strictly stronger than compactness (\(\ell_2\)) and different from the ellipsoid condition.

Throughout the proof all signed measures are finite in total variation on finite-dimensional compact subsets; their total variations need not be uniformly bounded as dimension grows. We avoid a uniform total-variation estimate by controlling the exact Gaussian-frequency second moment of a matrix product, then using bounded convergence in the mixing parameter.

## 2. An exact signed rotation mechanism on a finite coordinate group

Write \(\widehat\nu(\xi)=\int e^{i\langle\xi,x\rangle}\,d\nu(x)\). For the Gaussian kernel at frequency parameter \(v>0\), with \(G\) a standard Gaussian vector in the finite coordinate space,

\[
E_v(\nu)=\iint e^{-v\|x-y\|^2}\,d\nu(x)d\nu(y)
=\mathbb E|\widehat\nu(\sqrt{2v}\,G)|^2 .
\tag{3}
\]

This is the Gaussian characteristic function identity and Fubini, valid for every finite signed real measure. It proves nonnegativity of each Gaussian energy.

Fix \(b>0\). On two separate real frequency coordinates \(\xi,\eta\), put

\[
X=\sin^2(b\xi),\qquad Y=\sin^2(b\eta),\qquad
A_b(\xi,\eta)=
\begin{pmatrix}
1-2X&-2X/b\\
2b(1-Y)&1-2Y
\end{pmatrix}.
\tag{4}
\]

Each entry is affine in \(X,Y\), which themselves are real even trigonometric polynomials with frequencies in \(\{0,2b,-2b\}\). At zero frequency,

\[
A_b(0,0)=
\begin{pmatrix}1&0\\ 2b&1\end{pmatrix}.
\tag{5}
\]

If several matrices (4) use disjoint coordinate pairs, their product's \((1,1)\)-entry is a real even trigonometric polynomial with frequencies in each active coordinate in \(\{0,2b,-2b\}\). Indeed each pair's variables occur in only one matrix factor, so no power within a coordinate is introduced. This scalar polynomial is the Fourier transform of a finite signed real atomic measure supported on the corresponding small coordinate box. By (5) its value at zero is one, so the measure has mass one. Signs and coefficients may be large, but each fixed product has finite support and finite total variation.

For each such pair we also reserve \(D\) disjoint dummy coordinates, each carrying the uniform probability measure on \([-b,b]\), with Fourier transform \(\operatorname{sinc}(b\zeta)=\sin(b\zeta)/(b\zeta)\) (value one at zero). Here \(D\) will be a single absolute integer, independent of dimension and \(b,v\). The full Fourier multiplier of a finite collection of groups is the active matrix product's \((1,1)\)-entry times the product of all these sinc factors. It is realized by the product of the signed atomic measure on active coordinates and the dummy probability measures. All supports lie in the box of half-side \(2b\) in each group.

The matrix is designed so that its Gaussian mean is close to a rotation by an angle of order \(b\sqrt v\), not \(b^2v\). The many coordinates' angles will add, while the second-moment errors and dummy damping cost only the sum of their squared lengths.

## 3. Uniform second-moment contraction after dummy damping

For a fixed \(v>0\), set \(h=b\sqrt{2v}\). Substitute \((\xi,\eta)=\sqrt{2v}(Z_1,Z_2)\), where \(Z_1,Z_2\) are independent standard normals. Conjugate every active matrix by the same diagonal matrix \(\operatorname{diag}((2v)^{-1/2},1)\); this leaves the \((1,1)\)-entry of their product unchanged. The resulting random matrix for a pair is

\[
M_h=\begin{pmatrix}
1-2X&-2X/h\\
2h(1-Y)&1-2Y
\end{pmatrix},\qquad
X=\sin^2(hZ_1),\quad Y=\sin^2(hZ_2).
\tag{6}
\]

Its mean is

\[
\overline M_h=
\begin{pmatrix}
1-2x&-2x/h\\
2h(1-x)&1-2x
\end{pmatrix},
\qquad x=\mathbb E\sin^2(hZ)=\frac{1-e^{-2h^2}}2 .
\tag{7}
\]

Let \(J=\begin{pmatrix}0&-1\\1&0\end{pmatrix}\). For \(0<h\leq1\),

\[
0\leq h^2-x\leq h^4,\qquad
\overline M_h=I+2hJ+O(h^2),
\qquad \operatorname{Var}(X)\leq \mathbb E X^2\leq 3h^4 .
\tag{8}
\]

The first inequality follows from the elementary second-order remainder bounds for \(e^{-2h^2}\), the last from \(|\sin(hZ)|\leq h|Z|\) and \(\mathbb E Z^4=3\). The error in the middle has operator norm at most \(4h^2\): its diagonal entries are bounded by \(2h^2\), its two off-diagonal entries by \(2h^3\), and the Frobenius bound suffices.

Consequently \(\|\overline M_h\|_{\rm op}\leq\sqrt{1+4h^2}+4h^2\leq1+6h^2\), and \(\|\overline M_h\|_{\rm op}^2\leq1+48h^2\). Furthermore

\[
\mathbb E\|M_h-\overline M_h\|_F^2
=4(2+h^{-2}+h^2)\operatorname{Var}(X)
\leq48h^2 .
\]

For deterministic vectors \(w\), the centered noise cross term vanishes in the expected squared norm. Therefore

\[
\mathbb E\|M_h w\|^2\leq\kappa(h)\|w\|^2,\qquad
\kappa(h)=
\begin{cases}1+96h^2,&0<h\leq1,\\10h^2,&h>1.
\end{cases}
\tag{9}
\]

The large-\(h\) bound follows directly from the Frobenius estimate \(2+4h^{-2}+4h^2\leq10h^2\), using \(0\leq X,Y\leq1\).

To handle dummy coordinates, write

\[
\ell(h)=\mathbb E\operatorname{sinc}^2(hZ)
=\mathbb E_{U,V}e^{-h^2(U-V)^2/2},
\tag{10}
\]

where \(U,V\) are independent uniform on \([-1,1]\). In particular \(\ell\) is nonincreasing, continuous, and \(0<\ell(h)<1\) for \(h>0\). As \(h\downarrow0\),

\[
\ell(h)=1-h^2/3+O(h^4).
\tag{11}
\]

For \(h\leq1\), since \(|U-V|\leq2\), the inequality \(1-e^{-s}\geq e^{-2}s\) for \(0\leq s\leq2\) gives \(\ell(h)\leq1-e^{-2}h^2/3\). For large \(h\) use the Gaussian density with the bound \(\int_{\mathbb R}\operatorname{sinc}^2(z)\,dz\leq4\), obtained by splitting \(|z|\leq1\) and the complement and using \(\min(1,z^{-2})\). This yields

\[
\ell(h)\leq\frac4{\sqrt{2\pi}\,h}\leq\frac{8}{5h}.
\tag{12}
\]

The last elementary numerical inequality follows from \(\pi>25/8\).

Choose a fixed integer \(D\) sufficiently large that

\[
\kappa(h)\ell(h)^D\leq1\quad\text{for all }h>0.
\tag{13}
\]

For an explicit choice \(D=2400\) works. Indeed, on \(0<h\leq1\) the bound is at most \(\exp((96-De^{-2}/3)h^2)\leq1\) since \(e^2<8\). On \(1<h\leq2\), it is at most \(40(1-1/24)^{2400}<1\), by monotonicity of \(\ell\). On \(h\geq2\) it is at most \(10h^2(8/(5h))^{2400}\leq40(4/5)^{2400}<1\). Any larger absolute integer works also. No optimization of the group size is required.

Consider a finite ordered list of disjoint groups with parameters \(b_j>0\), \(h_j=b_j\sqrt{2v}\), each group containing one active pair and \(D\) dummies. Let \(\nu\) be the mass-one signed measure constructed in Section 2. Independence across every frequency coordinate in (3), and the common conjugation leading to (6), give

\[
E_v(\nu)=
\mathbb E\bigl|e_1^T M_{h_m}\cdots M_{h_1}e_1\bigr|^2
\prod_{j=1}^m\ell(h_j)^D .
\tag{14}
\]

Here \(e_1=(1,0)^T\). By induction using conditional expectation in (9),

\[
\mathbb E\|M_{h_m}\cdots M_{h_1}e_1\|^2\leq\prod_{j=1}^m\kappa(h_j).
\tag{15}
\]

Thus (13) proves the exact uniform estimate

\[
\boxed{0\leq E_v(\nu)\leq1\quad\text{for every }v>0.}
\tag{16}
\]

It also holds at \(v=0\) with equality, because the signed mass is one. Crucially this estimate does not involve the signed total variation, the small parameters \(b_j\), or the number of groups.

## 4. Coherent rotation limit for a chunk of small groups

Consider any sequence of finite group lists with parameters \(b_{rj}>0\) such that

\[
\max_j b_{rj}\longrightarrow0,\qquad
\sum_j b_{rj}\longrightarrow L>0.
\tag{17}
\]

In particular \(\sum_j b_{rj}^2\to0\). For each list construct its signed measure \(\nu_r\) exactly as above. We claim

\[
E_v(\nu_r)\longrightarrow\cos^2(2L\sqrt{2v}) .
\tag{18}
\]

The convergence is uniform in \(v\) on each compact subinterval of \((0,\infty)\).

To verify this, let \(h_{rj}=b_{rj}\sqrt{2v}\). For fixed \(v>0\), eventually all \(h_{rj}\leq1\), \(\sum_j h_{rj}^2\to0\), and \(\sum_j h_{rj}\to L\sqrt{2v}\). Let \(R_\theta=\cos\theta\,I+\sin\theta\,J\) be the planar rotation matrix. By (8) and elementary Taylor estimates for \(R_{2h}\),

\[
\|\overline M_h-R_{2h}\|_{\rm op}\leq C h^2,\qquad
\|\overline M_h\|_{\rm op}\leq1+C h^2 \quad(0<h\leq1).
\]

A telescoping difference of products, with the other factors bounded by one for rotations and by \(1+C h^2\) for means, gives

\[
\left\|\prod_{j=m}^1\overline M_{h_{rj}}-
R_{\,2\sum_j h_{rj}}\right\|_{\rm op}
\leq C\left(\sum_j h_{rj}^2\right)e^{C\sum_j h_{rj}^2}
\longrightarrow0.
\tag{19}
\]

The mean of the random product applied to \(e_1\) is precisely the product of the means applied to \(e_1\), by independence. Let \(W_r=M_{h_{rm}}\cdots M_{h_{r1}}e_1\). Equation (15) gives \(\mathbb E\|W_r\|^2\leq e^{96\sum_j h_{rj}^2}\to1\) as an upper limit. By (19), \(\|\mathbb E W_r\|^2\to1\). The elementary variance identity now yields

\[
\mathbb E\|W_r-\mathbb E W_r\|^2
=\mathbb E\|W_r\|^2-\|\mathbb E W_r\|^2\longrightarrow0 .
\]

Therefore the expected square of its first component converges to the square of the first component of \(R_{2L\sqrt{2v}}e_1\). Finally \(\prod_j\ell(h_{rj})^D\to1\), because (11) gives \(|\log\ell(h)|\leq C h^2\) for small \(h\). This proves (18) through (14). All displayed error bounds are uniform when \(v\) stays in a fixed positive compact interval, proving the additional uniformity.

The rotation limit is responsible for detecting total side length rather than squared side length: the angle is proportional to \(\sum_j b_{rj}\), but the fluctuation and damping errors vanish with \(\sum_j b_{rj}^2\). This separation of scales allows slowly divergent widths, such as \(a_i=1/(i\log(i+1))\), not just boxes with regular polynomial side lengths.

## 5. Infinite product of chunk rotations

Now suppose \(a\in\ell_2\setminus\ell_1\). By a permutation of coordinates, discard zeros and suppose \(a_i>0\) is nonincreasing. Fix the group size \(M=D+2\) from Section 3. Partition consecutive coordinates into groups of size \(M\). In group \(j\) take

\[
b_j=\frac{a_{Mj}}2.
\]

Every active shift and dummy interval in this group lies within its permitted coordinate half-side, since all these half-sides are at least \(a_{Mj}=2b_j\). The sequence \(b_j\to0\) has divergent sum: monotonicity gives \(\sum_i a_i\leq \sum_{i=1}^M a_i+M\sum_{j\geq1}a_{Mj}\).

Partition the groups in turn into successive finite chunks, each stopping at the first index where the chunk's sum of \(b_j\)'s reaches a prescribed length. Use alternating target lengths \(L_1=1\) and \(L_2=\sqrt2\). Every stopping index exists by divergence of the tail sum. The sum in a chunk exceeds its target by at most that chunk's last \(b_j\); as chunks proceed this tends to zero. Its maximum \(b_j\) tends to zero too. Each parity of chunks therefore meets (17) with its respective length.

Let \(\nu^{(r)}\) be the signed mass-one competitor for chunk \(r\), and let \(\nu_N\) be the product of the first \(N\) chunk measures, extending it by zero coordinates elsewhere. It is a finite signed mass-one measure supported in a finite coordinate subset of \(B_a\). By orthogonality and the product structure of \(e^{-v\|x-y\|^2}\),

\[
E_v(\nu_N)=\prod_{r=1}^N E_v(\nu^{(r)}).
\tag{20}
\]

By (16) all factors are in [0,1]. By (18) the odd and even factors converge respectively to

\[
\cos^2(2\sqrt{2v}),\qquad
\cos^2(2\sqrt{2v}\sqrt2).
\]

For each \(v>0\), at least one of these two numbers is strictly less than one. Indeed if both were one, then some positive integer multiple of \(\pi\) would remain an integer multiple after multiplication by \(\sqrt2\), which is impossible. Hence an infinite subsequence of factors is eventually bounded by a number strictly less than one, and

\[
0\leq E_v(\nu_N)\leq 1,\qquad
E_v(\nu_N)\longrightarrow0\quad(v>0),\qquad E_0(\nu_N)=1.
\tag{21}
\]

The choice of two lengths removes all positive resonant frequencies, not merely an almost-everywhere exceptional set.

For \(\rho\) as in (1), Fubini applies to each finite signed product measure \(\nu_N\), whose total variation is finite. By (21) and bounded convergence,

\[
E_\rho(\nu_N)=\int E_v(\nu_N)\,d\rho(v)\longrightarrow\rho(\{0\}).
\tag{22}
\]

Conversely every finite signed mass-one measure has \(E_\rho(\nu)\geq\rho(\{0\})\), because the Gaussian energies (3) are nonnegative and the constant kernel contributes one. The same is true for atomic measures.

To use the definition of magnitude from finite sets, for any fixed \(N\) approximate the continuous dummy probabilities, and hence the finite signed measure \(\nu_N\), by finite atomic signed mass-one measures supported in the same coordinate box. For an elementary construction partition the compact finite-dimensional support into finitely many Borel sets of diameter at most \(\epsilon\), replace each set's restriction of the signed measure by its mass at a selected point in the set, and retain zero mass if needed. Total mass is preserved and total variation is bounded by that of the original measure. The kernel \(k_\rho\) is continuous (bounded convergence in (1)) and uniformly continuous on the compact product of this support with itself. The energy error is bounded by the uniform continuity modulus times the square of that fixed total variation. Thus it tends to zero as \(\epsilon\downarrow0\). In fact the atomic approximation can be chosen independently of \(\rho\). For a fixed \(N\), \(|\nu_N|\) is nonatomic: the signed active measure is finite atomic, but at least one factor is a continuous dummy-coordinate uniform measure. Hence

\[
E_v(|\nu_N|)\downarrow0\qquad(v\to\infty)
\]

by dominated convergence away from the diagonal, using positivity of the measure and monotonicity of the scalar Gaussian kernel in \(v\). Choose \(H_N>0\) with \(E_{H_N}(|\nu_N|)<1/N\). Replace \(\nu_N\) by the mass-preserving pushforward \(\widetilde\nu_N\) under a finite Borel partition-to-point map on the compact support, as just described. The same map sends \(|\nu_N|\) to a positive measure \(\sigma_N\) with \(|\widetilde\nu_N|\leq\sigma_N\). On \(v\in[0,H_N]\) their Gaussian kernels have a common modulus of continuity, so take the mesh small enough that

\[
\sup_{0\leq v\leq H_N}|E_v(\widetilde\nu_N)-E_v(\nu_N)|<1/N,
\qquad E_{H_N}(\sigma_N)<2/N.
\]

For \(v>H_N\), nonnegativity of Gaussian energy and positivity of the pointwise kernel show \(0\leq E_v(\widetilde\nu_N)\leq E_v(\sigma_N)\leq E_{H_N}(\sigma_N)<2/N\), while \(0\leq E_v(\nu_N)\leq E_v(|\nu_N|)\leq E_{H_N}(|\nu_N|)<1/N\). Consequently the energies of this single atomic sequence converge pointwise to \(\mathbf1_{\{0\}}(v)\) on the entire half-line and are uniformly bounded by two. The sequence therefore works for every mixing law \(\rho\), including those with arbitrarily heavy tails, without adaptation.

For the kernel (1), Gaussian strict positive definiteness at every positive \(v\) gives strict positive definiteness of \(k_\rho\) on finite distinct points if \(\rho((0,\infty))>0\). Hence the reciprocal-energy characterization agrees with the standard finite-set magnitude and its compact supremum.

Equation (22) and the matching universal lower energy bound now prove (2), including the infinite case. If \(\rho=\delta_0\), all mass-one energies are identically one, so the formula also holds.

## 6. Laplace magnitude, uniform scales and the converse

The Laplace kernel of the Hilbert metric is exactly the Gaussian mixture

\[
e^{-t\|x-y\|}
=\int_0^\infty e^{-v\|x-y\|^2}
\frac{t}{2\sqrt{\pi}\,v^{3/2}}
e^{-t^2/(4v)}\,dv,\qquad t>0.
\tag{23}
\]

This classical stable-subordinator identity follows by taking the Laplace transform of the displayed probability density. The mixing law has no atom at zero. Thus Theorem 2 gives infinite magnitude at every positive scale for \(a\notin\ell_1\).

For completeness the divergence can be made uniform over all scales in any compact interval \(t\in[\tau,T]\subset(0,\infty)\). The density in (23) is dominated there by the integrable function

\[
\frac{T}{2\sqrt\pi\,v^{3/2}}e^{-\tau^2/(4v)}.
\]

Using (21) gives uniform convergence of the energies \(E_t(\nu_N)\to0\) by dominated convergence. For finite atomic approximations of each \(\nu_N\), the Laplace kernels for \(t\in[\tau,T]\) are uniformly Lipschitz as functions of pairwise distance. Thus one atomic approximation per \(N\) can have energy error at most \(1/N\) uniformly on \(t\in[1/N,N]\), by choosing its mesh small enough compared with the finite total variation. This gives the asserted single sequence of finite-set competitors.

It remains to check Gaussian boundedness and the sufficient direction. In the first \(n\) coordinates, the expected support of the box under a standard Gaussian is

\[
\mathbb E\sup_{|x_i|\leq a_i}\sum_{i=1}^n G_ix_i
=\sqrt{\frac2\pi}\sum_{i=1}^n a_i .
\]

The nonnegative sums increase to the value of the Gaussian width supremum over finite-support points, which are dense in \(B_a\). In the summable case the full random sum \(\sum a_i|G_i|\) is integrable, and the Gaussian process is bounded on the box. In the nonsummable case, the finite-section widths diverge, so \(V_1(B_a)=\infty\) by the Gaussian width/first intrinsic volume identity (or directly by summing the one-dimensional intrinsic volumes of finite Minkowski sums of orthogonal segments). Thus Gaussian boundedness is equivalent to \(\ell_1\). Meckes's Corollary 2 in arXiv:1904.08923 gives finite magnitude in the Gaussian bounded case at every scale, completing Theorem 1.

## 7. Scope

This proof gives the exact Gaussian boundedness threshold for every compact coordinate box with arbitrary side-length decay, as well as translated and orthogonally oriented copies. It applies even when every individual block of comparable side lengths has a Gaussian width tending to zero. Its key signed Fourier construction does not require the exponentially large approximate orthogonal shell codes that one might first try in a box.

It is distinct from the axis-hull and Hilbert ellipsoid thresholds addressed in earlier work. It does not prove necessity of Gaussian boundedness for every compact convex Hilbert set, or for general (nonorthogonal) infinite zonotopes. It also does not assume any new finite-dimensional lower bound on magnitude in terms of the first intrinsic volume. The extension to arbitrary Gaussian mixtures is a one-sided extremal classification on non-Gaussian-bounded boxes, not a universal converse in other classes.

References:

- M. W. Meckes, *On the magnitude and intrinsic volumes of a convex body in Euclidean space*, Mathematika 66 (2020), 343–355, DOI 10.1112/mtk.12024, arXiv:1904.08923, especially Theorem 1 and Corollary 2.
- T. Leinster and M. W. Meckes, *The magnitude of a metric space: from category theory to geometric measure theory*, in *Measure Theory in Non-Smooth Spaces* (2017), section on Hilbert-space magnitude. Their taxicab box formulas use the different \(\ell_1\) metric.
- T. Leinster and M. W. Meckes, *Spaces of extremal magnitude*, Proc. Amer. Math. Soc. 151 (2023), 3967–3973, DOI 10.1090/proc/16433, arXiv:2112.12889, §2. Infinite taxicab simplices and boxes do not give the present Hilbert phase.

The earlier finite-scale Hilbert axis-hull and ellipsoid results and the classical taxicab box phase are distinct from the rectangular Hilbert phase proved here.

