# The microscopic singular hard edge of square random hyperplane projection products

## 1. Result and prior scope

Let \(v_1,\ldots,v_n\) be iid uniform directions in the real sphere \(S^{n-1}\), and let
\[
 A_n=(I-v_nv_n^T)\cdots(I-v_1v_1^T).
\]
Write the singular values \(\sigma_1(A_n)\ge\cdots\ge\sigma_n(A_n)\). Let \(G=X^TX\) with \(X=n^{-1/2}(g_1,\ldots,g_n)\) and independent standard real Gaussian columns \(g_i\), coupled by \(v_i=g_i/\|g_i\|\); let \(\gamma_j\) be the increasing eigenvalues of \(G\). For every fixed \(m\),
\[
 \max_{1\le j\le m}
   \big|n^2(1-\sigma_j(A_n)^2)-2n^2\gamma_j\big|
                      \longrightarrow0\quad\text{in probability}. \tag{1}
\]
In particular,
\[
 (n^2(1-\sigma_j(A_n)))_{j=1}^m\Rightarrow
                      (\Lambda_j)_{j=1}^m,                     \tag{2}
\]
where the \(\Lambda_j\) are the real square Laguerre hard-edge points, in the scale \(n\) times the unnormalized Gaussian Gram eigenvalues. Thus the top singular values approach one on the inverse-square dimension scale and obey the usual joint hard-edge law with the indicated exact constants. The same proof gives (1) on the actual coupled Gram sample, not merely equal limiting marginal distributions. Moreover, by the already separately established eigenvalue companion [1], with probability tending to one the top \(m\) eigenvalues in modulus are positive real and simple, and satisfy
\[
 \max_{j\le m} n^2\big|(1-\sigma_j(A_n)^2)
                              -(1-\lambda_j(A_n))\big|
                         \longrightarrow 0 \quad\text{in probability},
                                                                    \tag{3}
\]
where the claim about reality and simplicity refers only to these fixed leading eigenvalues. The convergence (3) is understood as complex convergence if the ordering fails on the negligible exceptional events.

The explicit nearby source is Y. Bulatov's July 21, 2024 MathOverflow question [2], asking about the spectrum of this product and in particular the singular-value density near one, observed to resemble Gaussian behavior near zero. C. W. J. Beenakker's December 31, 2024 answer and paper [3, Sections II.B, IV and V, especially (4.1), (4.4), (5.4)] compute global fixed-moment asymptotics and reconstruct a limiting singular-density profile. J. H. Lee's December 2026 revision [8, Theorems 4 and 18 and the explicit orthogonal projection-chain transfer at the end] subsequently gives a rigorous global empirical squared-singular law. These results are fully credited; the present theorem instead identifies a microscopic fixed-ranked edge in the square model, which does not follow from fixed moments of the global empirical measure. It does not claim a first global density or determine the bulk nonnormal eigenvalue measure. The eigenvalue companion [1] addresses Bulatov's later large-power trace question and is distinct; we import its conclusion only in (3). No non-Gaussian microscopic singular-edge universality is asserted here.

## 2. Inverse Gram representation of squared singular defects

Let \(D=\operatorname{diag}(G)\) and \(L\) be the lower triangular part including the diagonal. All matrices needed below are almost surely invertible: \(X\) is a square Gaussian matrix, \(D>0\) and \(L\) is triangular with positive diagonal. The ordered residual identity proved in [1] gives exactly
\[
 A=I-XL^{-1}X^T.
\]
Using \(L+L^T-G=D\), multiply \(A^TA\) to obtain
\[
 I-A^TA
 =X(L^{-1}+L^{-T}-L^{-T}GL^{-1})X^T
 =X L^{-T}D L^{-1} X^T .                                     \tag{4}
\]
This is positive definite. Its inverse is orthogonally similar to
\[
 C=G^{-1/2}L D^{-1}L^TG^{-1/2},                               \tag{5}
\]
because the polar factorization of \(X\) is \(X=O G^{1/2}\), \(O\) orthogonal. Writing the eigenvalues of \(C\) in decreasing order as \(c_j\), we have exactly \(1-\sigma_j^2=c_j^{-1}\). We prove the stronger whole-matrix comparison
\[
 n^{-2}\left\|C-\tfrac12 G^{-1}\right\|\longrightarrow0
                   \quad\text{in probability}.                \tag{6}
\]
The order of matrices in (4),(5) follows from the stated projection order; no symmetry of \(L\) has been assumed.

We first record some elementary estimates and previous ingredients. With high probability \(\|G\|\) is bounded by a fixed constant, \(\|D-I\|=O_{\Pr}(\sqrt{\log n/n})\), and \(\|G^{-1}\|=O_{\Pr}(n^2)\), by Gaussian concentration and the joint hard-edge limit [4, Theorem 1]. As shown in [1], the triangular truncation bound is
\[
 \|L\|\le (1+\lceil\log_2 n\rceil)\|G\|                         \tag{7}
\]
from disjoint dyadic lower-left blocks at each level. In particular replacing \(D^{-1}\) by \(I\) in (5) changes its norm by at most
\[
 \|G^{-1}\|\|L\|^2\|D^{-1}-I\|
           =O_{\Pr}(n^{3/2}(\log n)^{5/2})=o_{\Pr}(n^2).
                                                                    \tag{8}
\]
It remains to prove (6) with \(C_0=G^{-1/2}LL^TG^{-1/2}\).

## 3. An exact second moment over projection order

Set \(J=(G+D)/2\) and \(K=(L-L^T)/2\), so \(L=J+K\), \(K^T=-K\). For fixed \(G\), assign an independent uniform ordering \(\pi\), express the matrices in the original coordinates, and put
\[
 K_{ab}=\tfrac12 G_{ab}\operatorname{sign}(\pi(a)-\pi(b))
            \quad(a\ne b),\qquad K_{aa}=0.
\]
In this display and the next, \(L_\pi=J+K\) denotes the ordered factor in original coordinates rather than the default order. The relative order signs have mean zero and, for distinct \(b,c\ne a\), second cross moment \(1/3\) as in [1]. For any real vectors \(u,v\), we have
\[
 \begin{split}
 \mathbb E_\pi\langle Ku,Kv\rangle
 &=\frac16\sum_b u_bv_b\sum_{a\ne b}G_{ab}^2
      +\frac1{12}\langle(G-D)u,(G-D)v\rangle.
 \end{split}                                                   \tag{9}
\]
Indeed each \(a\)-th component product is a sum over \(b,c\ne a\); the \(b=c\) terms have coefficient \(1/4\), while the distinct terms have coefficient \(1/12\). Adding and subtracting the diagonal terms within the product of full row sums leaves the coefficient \(1/6\). Sum over rows. Therefore
\[
 \mathbb E_\pi[L_\pi L_\pi^T]
 =J^2+\tfrac1{12}(G-D)^2+\tfrac16 R_G,\qquad
 R_G=\operatorname{diag}\left(\sum_{a\ne b}G_{ab}^2\right)_{b=1}^n.
                                                                    \tag{10}
\]
In (10) the cross terms linear in \(K\) vanish and \(-K^2=K^TK\). This formula is an exact conditional identity for every fixed real Gram matrix, not an independence approximation.

A further Gaussian estimate is \(\|R_G-I\|=o_{\Pr}(1)\). Conditional on column \(x_b\) of \(X\), the \(n-1\) independent inner products with the other columns have distribution \(N(0,G_{bb}/n)\). Thus their squared sum is distributed conditionally as \((G_{bb}/n)\chi_{n-1}^2\). The maximum over \(b\) of the difference from one tends to zero by the chi-square bound, the union bound, and the diagonal concentration. No independence between these different conditional sums is needed.

Choose a growing number \(k=\lfloor n^{1/8}\rfloor\), and let \(U_k\) be the orthonormal matrix of the eigenvectors corresponding to the first \(k\) increasing eigenvalues of \(G\). Then \(\gamma_k=o_{\Pr}(1)\). One elementary proof does not use the Marchenko–Pastur law: the first \(n-k\) rows of \(X\) have almost surely a \(k\)-dimensional nullspace; choose an orthonormal basis of that space as a measurable function of those rows. The independent remaining \(k\) Gaussian rows, restricted to that basis, give a \(k\times k\) matrix of iid \(N(0,1/n)\) entries. Its norm is \(O_{\Pr}(\sqrt{k/n})\) by the elementary Gaussian net bound. On that \(k\)-dimensional subspace the quadratic form \(G\) therefore has maximum \(O_{\Pr}(k/n)\); the min-max principle gives \(\gamma_k=O_{\Pr}(k/n)\).

It follows that on this low eigenspace the exact order-average
\[
 \left\|U_k^T\mathbb E_\pi[L_\pi L_\pi^T]U_k
                                 -\tfrac12 I_k\right\|=o_{\Pr}(1).
                                                                    \tag{11}
\]
For example \((G+D)U_k=U_k+E_+\), \((G-D)U_k=-U_k+E_-\) with \(\|E_\pm\|\le\gamma_k+\|D-I\|=o_{\Pr}(1)\). Their Gram products in (10) are respectively \(I_k+o_{\Pr}(1)\). The remaining diagonal term is \(I_k+o_{\Pr}(1)\) by the \(R_G\) estimate. The exact coefficient \(1/4+1/12+1/6=1/2\) now gives (11).

In order to use (11) for the actual order and the actual random low eigenspace, we still need concentration, not merely an expectation. The next section provides this step.

## 4. Haar concentration of the low block in the actual order

Condition on the full list \(\Gamma=\operatorname{diag}(\gamma_1,\ldots,\gamma_n)\) of increasing Gaussian Gram eigenvalues. Orthogonal invariance of the Gaussian law and its almost sure simple spectrum permit \(G=U\Gamma U^T\) with \(U\) Haar on \(O(n)\) independent of \(\Gamma\). For example one may first choose any measurable orthonormal eigenbasis and add independent uniform column signs; invariance makes the resulting conditional eigenbasis Haar. We use this representation throughout.

For fixed \(\Gamma\) with \(\|\Gamma\|\le M\), set \(G(U)=U\Gamma U^T\), let \(L(U)\) be its lower triangular part, and define the real-valued functions
\[
 f_{ij}(U)=(Ue_i)^T L(U)L(U)^T(Ue_j),\qquad i,j\le k .
\]
They have Lipschitz constants at most \(C M^2\log^2(n+1)\) for the Hilbert–Schmidt distance. Indeed
\[
 \begin{split}
 \|G(U)-G(V)\|&\le2M\|U-V\|_F,\\
 \|L(U)-L(V)\|&\le C\log(n+1)\,2M\|U-V\|_F,\\
 \|L(U)L(U)^T-L(V)L(V)^T\|
   &\le C'M^2\log^2(n+1)\|U-V\|_F .
 \end{split}
\]
These use (7) also for the difference of the two matrices. The two eigenvector factors each have unit norm, difference at most \(\|U-V\|_F\), and the product has norm at most \(C M^2\log^2(n+1)\). Thus the Lipschitz estimate holds on the entire orthogonal group, not only on low-probability conditioned subsets of it.

The standard Haar concentration inequality of [5, Theorem 5.17] on \(SO(n)\) or its other component gives variance at most \(C\operatorname{Lip}(f)^2/(n-2)\) for \(n>2\); this follows also by integrating the two one-sided concentration tails there. For sufficiently large \(n\) we have \(k<n\). Right multiplication by the diagonal orthogonal matrix which flips only column \(n\) exchanges the two components of \(O(n)\), but leaves \(G(U)\) and all \(Ue_i,\ i\le k\), unchanged. Hence each \(f_{ij}\) has identical distribution on the two components. The variance bound therefore holds also on full Haar \(O(n)\). Summing variances of the \(k^2\) entries yields
\[
 \mathbb E_U\big\|U_k^TLL^TU_k
              -\mathbb E_U[U_k^TLL^TU_k\mid\Gamma]\big\|_F^2
       \le C_M k^2\log^4(n+1)/n=o(1)                          \tag{12}
\]
for \(\|\Gamma\|\le M\), where the expectation on the left is conditional on \(\Gamma\). This bounds the operator norm as well. Since \(\|G\|\) is bounded by some fixed \(M\) with probability tending to one, conditional Markov proves the corresponding unconditional convergence in probability.

It remains to identify this conditional Haar expectation. Premultiplying \(U\) by a permutation matrix \(P\) preserves its conditional Haar law. For each \(U\), permuting to \(PU\), forming the default triangular part, and conjugating the resulting factor by \(P^T,P\), is precisely the random-order calculation of (10). Consequently, as an equality of matrices,
\[
 \mathbb E_U[U_k^TLL^TU_k\mid\Gamma]
   =\mathbb E_U[U_k^T\mathbb E_\pi(L_\pi L_\pi^T)U_k\mid\Gamma].
                                                                    \tag{13}
\]
On \(\|\Gamma\|\le M\) the matrix on the right before taking the outer expectation is bounded in operator norm by a constant depending only on \(M\). This follows directly from (10): \(\|D\|\le M\), \(\|R_G\|\le \|G\|^2\) by squared column norms, and \(\|G\|=M\) as an upper bound. By (11), its distance from \(I_k/2\) tends to zero in probability. The boundedness implies
\[
 \mathbb E\left[
  1_{\{\|\Gamma\|\le M\}}
   \left\|U_k^T\mathbb E_\pi(L_\pi L_\pi^T)U_k-I_k/2\right\|\right]
                  \longrightarrow0 .
\]
Taking conditional expectation and using the triangle inequality and Markov now gives the convergence in probability of (13) to \(I_k/2\) on this event. The complementary probability tends to zero. Together with (12) this proves
\[
                        \|U_k^TLL^TU_k-I_k/2\|=o_{\Pr}(1).      \tag{14}
\]
No independence of \(L\) and \(U_k\) has been used.

## 5. Weighted truncation of the inverse matrix

Let \(P_k=U_kU_k^T\) and \(Q_k=I-P_k\). We have
\[
 \|G^{-1/2}P_k\|=O_{\Pr}(n),\qquad
 \|G^{-1/2}Q_k\|=O_{\Pr}(n/k).                                 \tag{15}
\]
The first uses the ordinary smallest Wishart eigenvalue limit. The second can be obtained by taking the first \(n-k\) columns of \(X\), writing their Gram matrix as a principal compression of \(G\), and using interlacing and the rectangular least-singular-value inequality [6, Theorem 1.1]. As in [1, §8], the latter gives \(\gamma_{k+1}\ge c(k+1)^2/n^2\) except on an event of probability at most \(2^{-k-1}+e^{-cn}\). The exact constants are immaterial and the fixed power \(k\) makes this probability vanish.

Write \(E=LL^T-I/2\). By (7), \(\|E\|=O_{\Pr}(\log^2 n)\), while (14) says \(\|P_k E P_k\|=o_{\Pr}(1)\). Expand \(G^{-1/2}EG^{-1/2}\) into its four blocks with \(P_k,Q_k\), which commute with \(G^{-1/2}\). Using (15), the low-low block is bounded by \(O_{\Pr}(n^2)o_{\Pr}(1)=o_{\Pr}(n^2)\); the two cross blocks are bounded by \(O_{\Pr}(n^2\log^2 n/k)=o_{\Pr}(n^2)\); and the high-high block by \(O_{\Pr}(n^2\log^2 n/k^2)=o_{\Pr}(n^2)\). Thus (6) holds for \(C_0\), and (8) proves it for \(C\).

Weyl's eigenvalue inequality applied to the real symmetric matrices in (6) gives, simultaneously for all \(j\),
\[
 \left|c_j/n^2-\frac{1}{2n^2\gamma_j}\right|
         \le n^{-2}\|C-\tfrac12 G^{-1}\|=o_{\Pr}(1).
\]
Here \(c_j\) are the decreasing eigenvalues and \(\gamma_j\) increasing. For any fixed \(m\), the vector \((1/(2n^2\gamma_j))_{j\le m}\) is bounded in probability and bounded away from zero in probability, because of the joint hard-edge law [4]. Inversion of the displayed equality on arbitrarily high probability compact positive ranges gives \(n^2/c_j-2n^2\gamma_j=o_{\Pr}(1)\) uniformly over these fixed \(j\). By (4),(5) this proves (1). Also \(\sigma_j\to1\) in probability, so \(1-\sigma_j=(1-\sigma_j^2)/(1+\sigma_j)\), proving (2) with the same coupling estimate \(n^2(1-\sigma_j)-n^2\gamma_j=o_{\Pr}(1)\). The signed eigenvalue companion gives its own comparison \(n^2(1-\lambda_j(A_n))-2n^2\gamma_j=o_{\Pr}(1)\), under exactly the same normalized Gaussian representation, so subtraction proves (3).

For \(m=1\), the exact smallest hard-edge distribution is the classical Edelman law \(\Pr(\Lambda_1\le x)=1-e^{-x/2-\sqrt x}\), \(x\ge0\), directly stated e.g. in [7, Theorem 1.1], in the same scale. In particular
\[
 \Pr\{n^2(1-\|A_n\|)\le x\}\longrightarrow 1-e^{-x/2-\sqrt x}
 \quad (x\ge0),
\]
where \(\|\cdot\|\) denotes operator norm, not Frobenius norm. This is a direct single-eigenvalue consequence of (2), not a first identification of the Edelman distribution.

## References

[1] Companion, *Random hyperplane projection products have asymptotically real leading spectra: the hard-edge limit*, 2027, especially ordered Gram identity and eigenvalue comparison, §8 rectangular lower estimate. [Immutable companion manuscript](https://github.com/blakestone-x/math/blob/79d7f3b5c76bbebbad78d37da36e31093af6c80b/Random-Matrix-Theory/Bulatov-RamirezRider-RandomProjectionProducts-ExactRealDominantEdge-HardEdgeUniversality-20270101/paper.pdf). This companion proves the iterated trace failure limit, fixed leading eigenvalues, and subgaussian real eigenvalue universality; none of those is newly claimed here. The present singular proof uses the stronger Gaussian orthogonal invariance hypothesis.

[2] Y. Bulatov, *Spectrum of the product of random hyperplane projections for isotropic directions*, MathOverflow, July 21, 2024, https://mathoverflow.net/questions/475439/spectrum-of-prod-id-lefti-x-ix-it-right-for-isotropic-x-i . In particular asks about singular spectrum near one. C. W. J. Beenakker's December 31, 2024 answer and 2025 updates calculate fixed-order global moments and limiting density, fully credited here.

[3] C. W. J. Beenakker, *Entropy and singular-value moments of products of truncated random unitary matrices*, arXiv:2501.11085, https://arxiv.org/abs/2501.11085 , Sections II.B, IV, V, equations (4.1), (4.4), (5.4). Random projector product and critical global fixed-moment/density formulas. Not a claim to reproduce or improve those bulk results.

[4] J. A. Ramírez and B. Rider, *Diffusion at the random matrix hard edge*, Communications in Mathematical Physics 288 (2009), 887–906, https://arxiv.org/abs/0803.2043 , Theorem 1, real square \(\beta=1,a=0\), imported simple strictly positive joint fixed-rank hard edge.

[5] E. S. Meckes, *The Random Matrix Theory of the Classical Compact Groups*, Cambridge Tracts in Mathematics 218 (2019), Theorem 5.17, p.159, author PDF https://case.edu/artsci/math/esmeckes/Haar_book.pdf . Haar concentration in Hilbert–Schmidt distance; applied only on a connected orthogonal component (the functions have the same law on both).

[6] M. Rudelson and R. Vershynin, *The smallest singular value of a random rectangular matrix*, Communications on Pure and Applied Mathematics 62 (2009), 1707–1739, https://arxiv.org/abs/0802.3956 , Theorem 1.1 eq.(1.10), used only for a growing principal-compression cutoff and not for a new rectangular singular bound.

[7] T. Tao and V. Vu, *Random matrices: the distribution of the smallest singular values*, Geometric and Functional Analysis 20 (2010), 260–297, https://arxiv.org/abs/0903.0614 , Theorem 1.1 (Edelman exact Gaussian limiting smallest singular-square law).

[8] J. H. Lee, *Double-Scaling Limits for Monitored Haar Products*, https://arxiv.org/abs/2607.05693v3 , Theorems 4 and 18, exact rigorous global empirical squared-singular law, including the independent real projection product. Neither fixed-moment global convergence nor normalized trace concentration identifies this paper's microscopic fixed-rank hard edge. The new claim is only the latter.


Independent mathematical audits: prior and combinatorics reviewers each cold HARD on the 17,490-byte mathematical core, reconstructing (4)–(15), exact conditional Haar mean and concentration, truncation and hard-edge inversion. Editorial additions credit [8] and the immutable [1] only. Live WRS 14,045/AIRR 5,265 and current direct source review found no exact microscopic fixed-rank result; [2]–[3] and [8] give explicitly distinct macroscopic antecedents. Root cold and fresh full own snapshot gate pending.
