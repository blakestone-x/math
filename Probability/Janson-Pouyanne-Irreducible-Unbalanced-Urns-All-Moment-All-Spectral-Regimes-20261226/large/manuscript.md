# Large irreducible unbalanced Pólya urns: all-moment convergence of the dominant oscillatory expansion

Independently internally audited companion to the strict-small and critical-small unbalanced Pólya urn manuscripts, 26 December 2026. This completes all spectral regimes for the irreducible positive-Perron law under all-finite-moment replacements and the stated tenability assumptions. No separate named-problem count, external review, or priority claim. It does not assert convergence in law under a scalar normalization in cases with genuine complex oscillation, nor settle the nonconvergence conjecture of Janson (2004).

## 1. Statement and exact scope

Use the finite generalized urn model, notation, and assumptions of the main manuscript: positive activities \(a_i\); fixed replacement laws \(\xi_i\) with every positive moment finite and off-diagonal increments nonnegative; deterministic nonzero nonnegative initial composition; tenability forever; irreducible Metzler intensity matrix A with positive Perron eigenvalue λ. Normalize positive eigenvectors \(v,w\) by \(a'v=w'v=1\), and let \(\nu=D_av\). Suppose the non-Perron eigenvalues have maximal normalized real part
\[
\sigma=\max_{\mu\in\operatorname{spec}A,\ \mu\ne\lambda}\Re\mu/\lambda
\quad\text{with}\quad 1/2<\sigma<1.
\]
The upper bound 1 follows from irreducibility of the Metzler matrix, by applying Perron–Frobenius to a sufficiently large nonnegative diagonal shift of A.

As in the other manuscripts set
\[
Y_n=X_n-\lambda nv,\quad \mathcal Y_n=(Y_n,C_n-n\nu),\qquad
G=\mathcal M/\lambda,\quad
\mathcal M=\begin{pmatrix}A-\lambda va'&0\\ D_a-\nu a'&0\end{pmatrix}.
\]
Here \(C_n\) is the vector of draw counts. Work on the complexification when discussing generalized eigenspaces; all resulting total vectors are real by conjugation symmetry. Let \(\Pi\) be the spectral projection of G onto the direct sum \(E_\sigma\) of generalized eigenspaces for eigenvalues of real part σ. The restriction \(F=G|_{E_\sigma}\) is well-defined. Let d be the maximal Jordan block size minus one on Eσ, equivalent to the corresponding maximal degree for the non-Perron spectrum of \(A/\lambda\). The equivalence follows as in the critical companion: the Perron span is replaced by a zero eigenvalue in the upper diagonal block; the count block adds only zeros and leaves all nonzero generalized eigenspaces' Jordan structures intact.

**Theorem.** There is an \(E_\sigma\)-valued random vector W with finite moments of every positive order such that
\[
n^{-F}\Pi\mathcal Y_n\longrightarrow W
\quad\text{almost surely and in every finite }L^p,\ p>0.
\tag{1}
\]
Moreover
\[
\mathcal Y_n=n^F W+o\!\left(n^\sigma(\log n)^d\right)
\quad\text{almost surely and in every finite }L^p.
\tag{2}
\]
Here \(n^F W\) is naturally embedded in the whole complexified joint space, and is real. The little-o in Lp means the Lp norm of the error divided by the displayed positive scale tends to zero.

For each eigenvalue \(\mu\) of G with \(\Re\mu=\sigma\), write \(P_\mu\) for its spectral projection, \(N_\mu=(G-\mu I)|_{\operatorname{im}P_\mu}\) for its nilpotent part, and \(W_\mu=P_\mu W\). Then, almost surely and in every finite Lp,
\[
\frac{\mathcal Y_n}{n^\sigma(\log n)^d}
-\frac1{d!}\sum_{\Re\mu=\sigma}e^{i\Im\mu\log n}N_\mu^dW_\mu\longrightarrow0 .
\tag{3}
\]
Terms for Jordan degrees below d are zero, with the convention \(N^0=I\). If all maximal-real-part eigenvalues are real, the sum is constant in n and this gives actual almost sure and Lp convergence to the indicated leading random vector. More generally along any sequence on which the finitely many phase factors converge, the normalized urn vectors converge almost surely and in all Lp to the corresponding phase-weighted random sum. Hence all moments converge on each such subsequence; no universal nondegeneracy or global distributional convergence assertion in a genuinely oscillatory case is made.

These statements supply all-moment leading asymptotics for large irreducible urns without balance, complementing the classical distributional large-urn results of Janson (2004) and the known balanced expansions of Pouyanne and others. They are not a characterization of the laws of W, nor of all lower spectral corrections.

## 2. Near-optimal crude moment estimates

Use the Perron mass and projective residual
\(s_n=w'X_n,\ T_n=a'X_n,\ R_n=(I-vw')X_n/s_n\)
from the main proof. Its estimates (4)–(5) depend only on positivity of the Perron drift, not smallness: projective R_n is deterministically bounded, s_n,T_n are O(n) in every finite Lp, and \(s_n<cn\) or \(T_n>Cn\) has arbitrarily small polynomial probability, for suitable fixed c,C. Its conditional projective expansion and Lyapunov Taylor bound (7)–(8) apply with any \(0<\gamma<\lambda(1-\sigma)\), by the stable restriction of A−λI to \(\ker w'\). First crude induction (9)–(13) gives all finite Lp bounds on R_n at some positive decay power and then
\(\mathbb P(T_n>(1+\varepsilon)\lambda n)=O_{\varepsilon,L}(n^{-L})\)
for every fixed \(\varepsilon>0\) and L.

Choose \(0<\eta<(1-\sigma)/2\). Take γ close enough to \(\lambda(1-\sigma)\) from below, and then ε small enough, that the improved contraction coefficient \(2\gamma/((1+\varepsilon)\lambda)\) is strictly greater than \(\delta'=2(1-\sigma-\eta)>0\). Note \(\delta'<1\) because σ>1/2. Repeat the main recurrence induction with exponent \(\delta'\). It gives, for every p>0,
\[
\|R_n\|_p=O_{p,\eta}(n^{\sigma-1+\eta}).
\]
Using the mass decomposition, Minkowski and Hölder exactly as in main (11)–(14), where \(\sum_{i\le n}i^{\sigma-1+\eta}=O(n^{\sigma+\eta})\) and \(\sqrt n=O(n^{\sigma+\eta})\), we obtain
\[
\|Y_n\|_p+\|T_n-\lambda n\|_p=O_{p,\eta}(n^{\sigma+\eta}). \tag{4}
\]
The count drift is \(JY_n/T_n\) with \(J=D_a-\nu a'\), bounded at all masses. On \(T_n\ge c'n\) its Lp norm is \(O_{p,\eta}(n^{\sigma-1+\eta})\); the complementary contribution is arbitrarily polynomially small. Summation plus the count martingale gives the same bound for \(\|C_n-n\nu\|_p\). These use p≥1 and imply the smaller positive p by monotonicity.

Exactly as in main (15)–(17), for n≥1,
\[
\mathcal Y_{n+1}=(I+G/n)\mathcal Y_n+\mathcal D_{n+1}+\mathcal E_n,\qquad
\mathcal E_n=\lambda G\mathcal Y_n(1/T_n-1/(\lambda n)),
\tag{5}
\]
where the \(\mathcal D_{n+1}\) are martingale differences with uniformly bounded moments of every finite order. By (4),
\[
\|\mathcal E_n\|_p=O_{p,\eta}(n^{2\sigma-2+2\eta}).\tag{6}
\]
On \(T_n\ge c'n\) use the exact error formula, \(\lambda G\mathcal Y_n=\mathcal M\mathcal Y_n\) depends linearly only on Y_n, and apply Hölder to \(\|Y_n\||T_n-\lambda n|/n^2\). On the complement the true conditional centered drift is bounded and the deterministic-denominator term has bounded higher moments by (4); arbitrary polynomial failure probability makes its contribution negligible. As before no inverse moments or balance condition are needed.

## 3. Dominant-block martingale convergence

On \(E_\sigma\) all eigenvalues of F have real part σ>1/2. Define the deterministic invertible products
\[
A_n=\prod_{j=1}^{n-1}(I+F/j),\quad A_1=I.
\]
Every factor is invertible since each eigenvalue of F has positive real part. The matrices commute and
\[
n^{-F}A_n\longrightarrow A_*,\tag{7}
\]
for an invertible deterministic matrix \(A_*\) commuting with F. To see this explicitly, fix J so large that \(\|F/j\|\le1/2\) for j≥J. The matrix log of each factor then equals \(F/j+O(j^{-2})\), all these matrices commute; the logarithmic remainder series is absolutely norm-convergent. Subtract \(F\log n\); the harmonic-sum difference has a finite limit. Exponentiating the resulting convergent sum and multiplying the finitely many early invertible factors gives (7). Its inverse is uniformly bounded from n sufficiently large, and the finite early inverses are harmless. Jordan bounds for \(n^{\pm F}=\exp(\pm F\log n)\) give
\[
\|A_n\|\le C n^\sigma(1+\log n)^d,\qquad
\|A_n^{-1}\|\le C n^{-\sigma}(1+\log n)^d .
\tag{8}
\]

Project (5) onto Eσ. With \(U_n=A_n^{-1}\Pi\mathcal Y_n\), multiplication by \(A_{n+1}^{-1}\) yields
\[
U_n=U_1+\sum_{k=1}^{n-1}A_{k+1}^{-1}\Pi\mathcal D_{k+1}
       +\sum_{k=1}^{n-1}A_{k+1}^{-1}\Pi\mathcal E_k .
\tag{9}
\]
For the first sum, the deterministic squared coefficient norms are summable because \(\sum k^{-2\sigma}(1+\log k)^{2d}<\infty\). The martingale square-function inequality, applied to each tail and using the uniform increment Lp bound, gives Cauchy convergence in Lp for every p≥2. L2-bounded martingale convergence also gives almost sure convergence. For p<2, convergence in L2 suffices. For the second sum use (6) and (8):
\[
\sum_{k\ge1}\|A_{k+1}^{-1}\Pi\mathcal E_k\|_p
\le C_{p,\eta}\sum_{k\ge1}k^{\sigma-2+2\eta}(1+\log k)^d<\infty,
\]
since \(2\eta<1-\sigma\). This gives absolute convergence in the Lp norm for p≥1, and almost sure absolute convergence by Tonelli at p=1; smaller positive p follow from L1. Thus \(U_n\to U_\infty\) almost surely and in all Lp, and \(U_\infty\) has all positive moments finite. Set \(W=A_*U_\infty\). Combining (7) with (9) proves (1), with the same moment and a.s. assertions. It also supplies the exact convergent martingale-plus-drift series definition of W; no claimed closed-form law.

Since \(\Pi\mathcal Y_n=n^F(n^{-F}\Pi\mathcal Y_n)\), the norm bound for \(n^F\) in (8) and (1) give
\[
\Pi\mathcal Y_n=n^F W+o(n^\sigma(1+\log n)^d)
\]
almost surely and in every finite Lp.

## 4. Complementary blocks are lower order

Let \(\Pi_0=I-\Pi\) and \(G_0\) be G restricted to its complementary spectral subspace. Its maximal real eigenvalue part \(\sigma_0\) is strictly less than σ. (An empty complement is trivial.) Choose
\[
\max(\sigma_0,1/2,2\sigma-1+2\eta)<b<\sigma,
\]
which is possible by the choice of η. The deterministic products \(P_0(n,j)=\prod_{k=j}^{n-1}(I+G_0/k)\) have norm bounded by \(C(n/j)^b\), exactly as in main (18), since b strictly exceeds the maximal real eigenvalue part. This bound is valid even if some finitely many early factors are singular.

Project and iterate (5) onto the complement. Its initial term is \(O_{L^p}(n^b)\). The martingale square-function inequality and b>1/2 show
\[
\left\|\sum_{k=1}^{n-1}P_0(n,k+1)\Pi_0\mathcal D_{k+1}\right\|_p
\le C_p n^b\left(\sum_{k\ge1}(k+1)^{-2b}\right)^{1/2}
=O_p(n^b)
\]
for p≥2. By (6) and \(b>2\sigma-1+2\eta\), the accumulated error satisfies
\[
\left\|\sum_{k=1}^{n-1}P_0(n,k+1)\Pi_0\mathcal E_k\right\|_p
\le C_p n^b\sum_{k\ge1}(k+1)^{-b} k^{2\sigma-2+2\eta}
=O_p(n^b).
\]
These also give the small-p claims via monotonicity. Thus \(\|\Pi_0\mathcal Y_n\|_p=O_p(n^b)\) for every finite p. Because b<σ, this is \(o(n^\sigma)\) in all such norms. For almost sure convergence, choose p with \(p(\sigma-b)>1\), so for each fixed c>0 the probabilities \(\mathbb P(\|\Pi_0\mathcal Y_n\|>c n^\sigma)\) are summable. Borel–Cantelli over c=1/m yields \(\Pi_0\mathcal Y_n/n^\sigma\to0\) almost surely. Combining with §3 proves (2), as the logarithmic factors \((1+\log n)^d\) and \((\log n)^d\) are asymptotically equivalent.

Finally, on each generalized eigenspace of F the exact finite Jordan exponential is
\[
n^F P_\mu W
=n^\mu\sum_{j=0}^{d_\mu}\frac{(\log n)^j}{j!}N_\mu^jW_\mu,\quad
d_\mu\le d.
\]
Divide (2) by \(n^\sigma(\log n)^d\). All lower-degree terms vanish almost surely and in every Lp since W has all finite moments and finitely many coordinates, and the leading terms yield (3). The phase vectors lie in the finite-dimensional compact torus; along convergent phase sequences all stated convergences follow directly. Moment convergence on such sequences follows by the Lp convergences taking sufficiently large p together with Hölder. No inference about distinctness of phase-weighted laws is made.

## 5. Scope and prior

Janson (2004), *Functional limit theorems for multitype branching processes and generalized Pólya urns*, https://doi.org/10.1016/j.spa.2003.12.002 , Theorem 3.19 and related Corollary 3.13/Remark 3.15 establish corresponding large-urn distributional and oscillatory behavior. The present argument is an all-Lp leading expansion based on the same projective moment bootstrap as the strict/critical manuscripts; the classical asymptotic spectral structure itself is not claimed new. Known balanced large-urn all-moment expansions (Pouyanne) and small-urn moment results (Janson–Pouyanne, Janson) are prior. Desmarais arXiv:2603.17804 treats balance in expectation. Prior details and conventional search scope are as in the main manuscript. The new scope here is arbitrary unbalanced irreducible tenable urns with strictly positive activities and all finite replacement moments, in the large regime. The three manuscripts together cover all such irreducible urns with positive Perron eigenvalue. They do not cover all reducible matrices, all finite-second-only laws, or arbitrary activity-zero urns, and do not resolve the unrestricted problem. In particular no novel claim is made about the law of W beyond moment existence and its exact convergent representation, and no conjecture that all complex phase laws differ is asserted.
