# Sharp exceptional-singular-value counts for fractional-diffusion space–time circulant preconditioning

Blake Stone — January 1, 2027

## 1. Source problem and theorem

Khan et al. [1, Eq. (4.2), Theorem 4.3, and §7] studied space-fractional diffusion discretizations in all-at-once form. For constant diffusion coefficient the generalized locally Toeplitz symbol of their space-circulant-preconditioned sequence is one, proving bulk clustering but not the scale of the exceptional set. Their conclusions explicitly ask for quantitative outlier counts and sizes. The numerical linear algebra catalogue [2, IE-39, checked December 30, 2026] fixes the constant-coefficient backward Euler specialization as a precise open question.

Let \(1<\alpha<2\), \(0<\varepsilon<1\), \(m=\lceil(n+1)^\alpha\rceil\), and \(\gamma=(n+1)^\alpha/m\). Put \(g_k=(-1)^k{\alpha\choose k}\) for \(k\ge0\), and \(g_k=0\) for \(k<0\). Define the real \(n\times n\) shifted Grünwald matrix \(G=(g_{i-j+1})_{i,j=1}^n\), the real circulant \(C\) with first column \((g_1,g_2,\ldots,g_{n-1},g_0)^\top\), and the \(m\times m\) lower shift \(S_m\). The exact matrix in IE-39 is
\[
 P=A(C)^{-1}A(G),\qquad
 A(H)=I_n\otimes(I_m-S_m)-\gamma H\otimes I_m.
 \qquad \text{(1)}
\]
The source asks for the sharp order of the number of singular values of \(P\) outside \([1-\varepsilon,1+\varepsilon]\).

**Theorem 1.** For (1) that number is \(\Theta_{\alpha,\varepsilon}(m)=\Theta_{\alpha,\varepsilon}(n^\alpha)\). More strongly, already the number strictly greater than \(1+\varepsilon\) has this sharp order.

This proves the literal IE-39 question. The proof gives an elementary upper bound by the spatial boundary size times the temporal size, and a matching lower bound forced by the wraparound corner of the spatial circulant. A finite-rank temporal adjustment permits exact unitary separation into frequency blocks without assuming normality of the original preconditioned matrix.

We also prove the following anisotropic multidimensional result, including the two-dimensional constant-coefficient construction of [1, §5]. Fix \(d\ge1\), fractional orders \(1<\alpha_j<2\), spatial sizes \(n_j\to\infty\), and temporal size \(m\) with
\[
 c_*\,(n_j+1)^{\alpha_j}\le m\le C_*\,(n_j+1)^{\alpha_j}
       \qquad(1\le j\le d).
 \qquad \text{(2)}
\]
Let \(N=\prod_j n_j\), and denote the one-dimensional matrices for the \(j\)-th spatial order and size by \(G_j,C_j\). A superscript \(\uparrow j\) means tensoring that matrix with identities on the other spatial coordinates. For coefficients \(c_*\le\gamma_j\le C_*\), put
\[
 A_d(H_1,\ldots,H_d)
 = I_N\otimes(I_m-S_m)
      -\sum_{j=1}^d\gamma_j H_j^{\uparrow j}\otimes I_m,
\qquad
 P_d=A_d(C_1,\ldots,C_d)^{-1}A_d(G_1,\ldots,G_d).
 \qquad \text{(3)}
\]
The positive factors \(\gamma_j\) may include fixed physical diffusion constants and the bounded balanced space–time mesh factors.

**Theorem 2.** For all fixed \(0<\varepsilon<1\), under (2)–(3), both the number of singular values of \(P_d\) exceeding \(1+\varepsilon\) and the total number outside \([1-\varepsilon,1+\varepsilon]\) have order
\[
 \boxed{\ \Theta\!\left(m\sum_{j=1}^d\frac{N}{n_j}\right). \ }
 \qquad \text{(4)}
\]
The constants may depend on \(d,\alpha_j,c_*,C_*,\varepsilon\), but are uniform in the mesh sizes and the admitted coefficients. Thus the exact exceptional scale is the spatial grid boundary order times the number of time steps. For equal sizes and orders, it is \(\Theta(n^{d-1+\alpha})\), rather than the total dimension \(n^{d+\alpha}\).

Both theorems concern singular values, not eigenvalues of a nonnormal matrix or a claimed GMRES iteration count. The source also treats nonconstant coefficients; we do not silently extend our constant-coefficient result to that case. The bounds below for one Fourier block are sufficiently uniform to handle all low frequencies, including the zero mode, for the stated balanced regime.

## 2. Exact boundary defect and spatial symbol bounds

Throughout assume the spatial sizes are at least three, harmless asymptotically. We first give one-dimensional estimates with \(n,\alpha\). The binomial sequence has \(g_0=1\), \(g_1=-\alpha\), and \(g_k>0\) for \(k\ge2\). In fact
\[
 \frac{g_{k+1}}{g_k}=\frac{k-\alpha}{k+1}\quad(k\ge2),
 \qquad g_k\asymp_\alpha k^{-\alpha-1}.
 \qquad \text{(5)}
\]
For the bound, take logs of the displayed positive recurrence. For large \(k\), \(\log[(k-\alpha)/(k+1)]=-(\alpha+1)/k+O_\alpha(k^{-2})\); the convergent error sums and the harmonic logarithm give the two-sided estimate. In particular \(\sum k|g_k|<\infty\) because \(\alpha>1\). The absolute convergence of the binomial series on the closed unit disk gives \(\sum_{k\ge0}g_k=0\), by taking the limit of \((1-z)^\alpha\) at \(z=1\).

Let \(D_n=G-C\). Its exact entries have a particularly useful support. Below or on the diagonal they coincide except at \((n,1)\), where \(D_{n1}=g_n-g_0\). The superdiagonal \(i=j-1\) also coincides. Above it, \(j-i\ge2\), one has \(G_{ij}=0\) and \(C_{ij}=g_{n+i-j+1}\). If \(r=n+i-j\) then there are exactly \(r\) entries on that diagonal. Thus
\[
 D_ne_1=(g_n-1)e_n,\qquad
 \sum_{i,j=1}^n|(D_n)_{ij}|
   =|g_n-1|+\sum_{r=1}^{n-2}r\,g_{r+1}\le C_\alpha .
 \qquad \text{(6)}
\]
The second inequality follows from (5). This is stronger than a bounded Frobenius norm and directly controls the nuclear norm after multiplying by a spatial inverse whose column norms are known.

We will also use a tail version. For an integer \(L\ge2\) and \(n>2L\), let \(J_L\) be orthogonal projection onto the coordinate span of \(e_i\) with \(L+1\le i\le n-L\). The exceptional wrap corner is excluded by this column projection. In every remaining nonzero entry of \(D_n J_L\), the index \(r=n+i-j\) is at least \(L+1\). Each row and each column contains at most one entry of any fixed \(r\). Therefore
\[
 \|D_n J_L\|_2\le
 \big(\|D_nJ_L\|_1\|D_nJ_L\|_\infty\big)^{1/2}
 \le C_\alpha \sum_{r\ge L}r^{-\alpha-1}
 \le C_\alpha' L^{-\alpha}.
 \qquad \text{(7)}
\]
Here \(\|\cdot\|_1,\|\cdot\|_\infty\) are the induced column- and row-sum norms, and \(\|\cdot\|_2\) is the spectral operator norm. The first inequality is the standard Schur bound. This estimate requires only fixed interior distances in grid indices; no boundary regularity or continuum approximation is used.

The unitary discrete Fourier basis diagonalizes \(C\), with its eigenvalues at grid angles \(\theta=2\pi k/n\) reduced to \([-\pi,\pi]\) given, up to choice of Fourier sign, by
\[
 \mu_n(\theta)=g_0e^{i\theta}+g_1
              +\sum_{r=1}^{n-2} g_{r+1}e^{-ir\theta}.
 \qquad \text{(8)}
\]
The exact use of \(e^{i\theta}\) for the last first-column entry follows from \(e^{-in\theta}=1\). Compare (8) with the absolutely convergent full symbol
\[
 \mu_\infty(\theta)=e^{i\theta}(1-e^{-i\theta})^\alpha .
\]
The branch is specified by its binomial series or its continuous limit from the open unit disk. Its magnitude is \(|1-e^{-i\theta}|^\alpha\le|\theta|^\alpha\); the truncation tail is at most \(C_\alpha n^{-\alpha}\) by (5).

We claim the uniform grid bounds
\[
 -\Re\mu_n(\theta)\asymp_\alpha u_n(\theta),
 \qquad |\mu_n(\theta)|\le C_\alpha u_n(\theta),
 \qquad u_n(\theta)=n^{-\alpha}+|\theta|^\alpha .
 \qquad \text{(9)}
\]
The magnitude bound was just shown, and gives the upper real bound. For the lower bound, at \(\theta=0\) the row sum satisfies
\(-\mu_n(0)=\sum_{k\ge n} g_k\asymp n^{-\alpha}\).
All offdiagonal coefficients are positive:
\[
 -\Re\mu_n(\theta)
 =-\mu_n(0)+g_0(1-\cos\theta)
              +\sum_{r=1}^{n-2} g_{r+1}(1-\cos r\theta).
 \qquad \text{(10)}
\]
For \(|\theta|\ge1/4\), the \(g_0\)-term uniformly controls \(|\theta|^\alpha\) by compactness of \([1/4,\pi]\). When \(0<|\theta|<1/4\) on the grid, one has \(|\theta|\ge2\pi/n\). Take integers \(r\) in \([1/(2|\theta|),1/|\theta|]\). For sufficiently large \(n\) this interval lies within \(1\le r\le n-2\), and it contains at least \(c/|\theta|\) integers. For those terms \(r|\theta|\in[1/2,1]\) and \(1-\cos(r\theta)\ge1-\cos(1/2)>0\), while \(g_{r+1}\ge c_\alpha |\theta|^{\alpha+1}\). Their sum bounds \(|\theta|^\alpha\) below. Enlarge constants for the finitely many small admitted \(n\) if needed, or work beyond one fixed cutoff. Together with the row sum, this proves (9). In particular every mode lies strictly in the left half-plane, and its imaginary part is bounded by a fixed multiple of the magnitude of its negative real part, even near zero.

## 3. Temporal Fourier replacement costs only boundary rank

Let \(T_m\) be the cyclic lower shift (replace the zero top-right entry of \(S_m\) by one). Then \(T_m-S_m\) has rank one. Replacing \(S_m\) by \(T_m\) in both numerator and denominator of (3) gives matrices \(\widetilde A_d\) and a preconditioned matrix \(\widetilde P_d\). Write
\[
 \mathcal C=\sum_j\gamma_j C_j^{\uparrow j},
 \quad \mathcal D=\sum_j\gamma_j (G_j-C_j)^{\uparrow j},
 \quad A=A_d(C_1,\ldots,C_d).
\]
Then
\[
 P_d=I-A^{-1}(\mathcal D\otimes I_m),\qquad
 \widetilde P_d=I-\widetilde A^{-1}(\mathcal D\otimes I_m).
 \qquad \text{(11)}
\]
Both denominators are invertible. Indeed, spatial Fourier transform diagonalizes \(\mathcal C\), with eigenvalues \(\sum_j\gamma_j\mu_{n_j}(\theta_j)\) strictly in the left half-plane by (9). The temporal lower triangular blocks of \(A\) have nonzero constant diagonal \(1-\sum_j\gamma_j\mu_{n_j}\). For \(\widetilde A\), the full Fourier eigenvalues have positive real part by (9) and \(1-\cos\omega\ge0\). This proves invertibility without invoking a uniform inverse bound on the original sequence.

The difference \(A-\widetilde A\) has rank \(N\), and
\(A^{-1}-\widetilde A^{-1}=A^{-1}(\widetilde A-A)\widetilde A^{-1}\).
Thus
\[
 \operatorname{rank}(P_d-\widetilde P_d)\le N.
 \qquad \text{(12)}
\]
There is no assertion of small norm in (12). Rank alone suffices for singular-value counting: if square matrices of equal dimension differ by rank at most \(R\), the numbers of singular values strictly above any fixed threshold differ by at most \(R\), and likewise for numbers strictly below any threshold. For example, use the minmax characterization on a subspace intersected with the kernel of the rank-\(R\) difference, reducing dimension by at most \(R\), then interchange the matrices. This argument applies also to equality at the threshold because strict inequalities are preserved on the retained subspaces. Equivalently one may use the standard rank-\(R\) singular value interlacing. Consequently the total number outside a closed interval changes by at most \(2R\).

By temporal discrete Fourier transform, \(\widetilde P_d\) is unitarily equivalent (after rearranging tensor factors) to the direct sum, over \(\omega\in2\pi\{0,\ldots,m-1\}/m\) reduced to \([-\pi,\pi]\), of the \(N\times N\) matrices
\[
 I+B_\omega,\qquad
 B_\omega=-R_\omega\mathcal D,\qquad
 R_\omega=((1-e^{-i\omega})I_N-\mathcal C)^{-1}.
 \qquad \text{(13)}
\]
The sign of \(\omega\) is a Fourier convention and immaterial. Equation (13) is an exact direct sum for the rank-comparable surrogate, not an unjustified diagonalization of the original nonnormal block shift.

## 4. Uniform spatial inverse-column estimates, and the upper bound

Let the spatial angles range over their individual Fourier grids and define
\[
 s(\omega)=|\omega|+\sum_{j=1}^d n_j^{-\alpha_j},
 \qquad v(\boldsymbol\theta)=\sum_{j=1}^d|\theta_j|^{\alpha_j}.
\]
The balanced coefficient bounds and (9) imply
\[
 c\big(s(\omega)+v(\boldsymbol\theta)\big)
 \le
 \left|(1-e^{-i\omega})-\sum_j\gamma_j\mu_{n_j}(\theta_j)\right|
 \le C\big(s(\omega)+v(\boldsymbol\theta)\big).
 \qquad \text{(14)}
\]
Here is an explicit justification of the lower bound. With \(u=\sum_j(n_j^{-\alpha_j}+|\theta_j|^{\alpha_j})\), the real part is at least \(1-\cos\omega+cu\), and the magnitude of the imaginary part of the summed spatial symbol is at most \(Cu\). For \(|\omega|\ge\pi/2\), the real part already controls \(|\omega|+u\). For \(|\omega|\le\pi/2\), if \(|\omega|\ge C'u\) for a sufficiently large fixed \(C'\), the imaginary part has magnitude at least \((2/\pi)|\omega|-Cu\ge |\omega|/\pi\); otherwise the real part controls both. The upper bound follows from the triangle inequality and \(|1-e^{-i\omega}|\le|\omega|\). This handles imaginary cancellations and the very lowest frequencies without a spectral normality assumption beyond the exact circulant diagonalization.

Every column of \(R_\omega\) has the same Euclidean norm \(a_\omega\), because it is spatial multilevel circulant. Alternatively its unitary Fourier spectral representation gives exactly
\[
 a_\omega^2=\frac1N
 \sum_{\boldsymbol\theta}
 \left|(1-e^{-i\omega})-\sum_j\gamma_j\mu_{n_j}(\theta_j)\right|^{-2}.
 \qquad \text{(15)}
\]
For an upper bound it is sufficient to retain only the first spatial angular term in (14), dropping all other nonnegative terms. By averaging over those other modes,
\[
 a_\omega^2\le\frac C{n_1}
 \sum_{\theta_1}(s(\omega)+|\theta_1|^{\alpha_1})^{-2}
 \le C' s(\omega)^{1/\alpha_1-2}.
 \qquad \text{(16)}
\]
For the second bound the zero mode costs \(n_1^{-1}s^{-2}\le s^{1/\alpha_1-2}\) because \(s\ge n_1^{-\alpha_1}\). For positive indices, use the decreasing-function sum-integral comparison on \([0,\infty)\); substitution \(t=s^{1/\alpha_1}z\) in the integral gives the stated power times \(\int_0^\infty(1+z^{\alpha_1})^{-2}dz<\infty\). Other fixed \(\alpha_j\)'s could be used equally. This estimate is not sharp in \(d\) for the column norm itself but is sufficient for a sharp outlier-count upper bound.

Put \(\beta=1-1/(2\alpha_1)\), so \(0<\beta<1\). With (2), \(s(\omega)\ge c(|\omega|+1/m)\), whence
\[
 \sum_{\omega}a_\omega\le C\sum_{|\ell|\le m/2}
 \left(\frac{1+|\ell|}{m}\right)^{-\beta}
 \le C' m.
 \qquad \text{(17)}
\]
The last inequality uses the elementary sum \(\sum_{\ell\le m}(1+\ell)^{-\beta}\le C_\beta m^{1-\beta}\). It includes the zero frequency contribution \(O(m^\beta)\).

Since tensoring a spatial one-axis defect with identities repeats its entries \(N/n_j\) times, (6) gives
\[
 \sum_{u,v=1}^{N}|\mathcal D_{uv}|
 \le C \sum_j N/n_j .
 \qquad \text{(18)}
\]
Represent \(B_\omega\) as the sum of rank-one matrices \(-\mathcal D_{uv}(R_\omega e_u)e_v^\top\). A rank-one matrix has nuclear norm the product of the Euclidean norms of its two defining vectors. The triangle inequality for that norm and (15),(18) give
\[
 \|B_\omega\|_*\le a_\omega\sum_{u,v}|\mathcal D_{uv}|
     \le C a_\omega\sum_j N/n_j .
\]
Here and below \(\|\cdot\|_*\) denotes the nuclear (trace) norm, not the operator norm. Summing over temporal modes by (17) yields
\[
 \|\widetilde P_d-I\|_*\le C m\sum_j N/n_j .
 \qquad \text{(19)}
\]
The direct sum preserves the sum of singular values exactly.

For clarity, nuclear control entails the desired count even though \(I+B_\omega\) need not be Hermitian. For a matrix \(B\), truncate a singular value decomposition to its terms of singular value \(>\varepsilon\), obtaining rank at most \(\|B\|_*/\varepsilon\) and leaving residual operator norm at most \(\varepsilon\). The singular values of the identity plus that residual are all in \([1-\varepsilon,1+\varepsilon]\), by the reverse triangle inequality and minmax. Reintroducing the rank-truncated part creates at most twice that rank outside the interval, by the counting argument of §3. Thus (19) shows
\[
 \#_{\rm out}(\widetilde P_d)\le C_\varepsilon m\sum_j N/n_j .
 \qquad \text{(20)}
\]
By (12) we add at most \(2N\) to the count for \(P_d\). Condition (2) and \(\alpha_j>1\) imply \(m/n_j\to\infty\) for each \(j\), so \(N=o(m\sum_j N/n_j)\). This proves the upper bound in (4).

The mechanism is the entrywise summability of the exact spatial boundary defect combined with the integrability of a resolvent-column singularity over time frequency. Using only the full inverse norm would instead lead to a needless large bound from the lowest mode. No GLT convergence theorem is used to deduce a count.

## 5. A matching boundary lower bound

We give first the one-dimensional intuition as an exact special case. In (13) use \(D_ne_1=(g_n-1)e_n\). By (14),(15) in one spatial dimension, selecting grid modes \(|\theta|\le c s^{1/\alpha}\) (there are \(\gg n s^{1/\alpha}\) such modes since \(s\ge n^{-\alpha}\)) gives the reverse estimate \(a_\omega\ge c s^{1/(2\alpha)-1}\) for \(s\) small. Thus \(\|B_\omega e_1\|=\gamma|g_n-1|a_\omega\) is arbitrarily large for a fixed sufficiently small positive range of \(\omega\), uniformly as \(n\to\infty\). There is consequently a singular value above \(1+\varepsilon\) of \(I+B_\omega\) for every temporal frequency in such a range. A positive proportion of the \(m\) frequencies suffice. The rank-\(n\) correction (12) costs only \(o(m)\). This already finishes Theorem 1. The next argument proves a matching extensive-dimensional subspace in each such temporal block for arbitrary fixed \(d\); it also reconstructs the preceding proof in \(d=1\) with an empty product.

Choose an index \(j\) with minimum \(n_j\) (ties arbitrarily). It maximizes \(N/n_j\), so that \(N/n_j\ge d^{-1}\sum_\ell N/n_\ell\). Constants in what follows can be chosen uniformly over finitely many possible choices of this index. Write \(N_\perp=N/n_j\). Choose a small fixed number \(\eta>0\) and restrict temporal frequencies to the interval \([\eta,2\eta]\), where \(\eta\) is independent of mesh sizes and will be fixed below. For all sufficiently large sizes, \(n_\ell^{-\alpha_\ell}\le\eta\) for each axis. Restrict tangential Fourier angles on every axis \(\ell\ne j\) to
\[
 |\theta_\ell|^{\alpha_\ell}\le \eta.
\]
Let \(L_\eta\subset\mathbb C^{N_\perp}\) be the span of these tangential Fourier basis vectors. Its dimension is at least \(c_\eta N_\perp\), with \(c_\eta>0\) fixed (product of positive proportions of modes). Then for every \(y\in L_\eta\),
\[
 \|R_\omega(e_{n_j}\otimes y)\|_2
 \ge c \eta^{1/(2\alpha_j)-1}\|y\|_2 .
 \qquad \text{(21)}
\]
To verify this, take the spatial Fourier transform; the \(j\)-axis vector \(e_{n_j}\) has squared Fourier coefficients \(1/n_j\). For every fixed tangential angle in the indicated support, the sum of the corresponding angular powers is at most \((d-1)\eta\). In the \(j\)-axis retain angles \(|\theta_j|^{\alpha_j}\le\eta\), a proportion at least \(c\eta^{1/\alpha_j}\) for all sufficiently large grids. The upper denominator bound in (14) shows that the inverse magnitude for each retained mode is at least \(c/\eta\). Summing squared magnitudes gives (21). Tensor factors are rearranged for notation only; Plancherel is exact. For \(d=1\), set \(N_\perp=1\) and \(L_\eta=\mathbb C\), so the same argument applies.

Only the defect on axis \(j\) will provide lower growth. Other defects are eliminated up to a controlled norm on an interior-supported tangential subspace. For a fixed integer \(L\ge2\), let \(J_\perp\) project onto tangential grid indices whose every coordinate lies between \(L+1\) and \(n_\ell-L\) on axis \(\ell\ne j\). When \(d=1\), let \(J_\perp=I\). The codimension of its range in \(\mathbb C^{N_\perp}\) is at most
\[
 2L\sum_{\ell\ne j}\frac{N_\perp}{n_\ell}.
\]
Consequently the intersection
\[
 \mathcal Y=L_\eta\cap \operatorname{im} J_\perp
\]
has dimension at least \(c_\eta N_\perp/2\) for all sufficiently large sizes, because \(L\) will be held fixed. The intersection dimension inequality is elementary linear algebra; no claim that coordinate truncation commutes with Fourier truncation is made.

For \(x=e_1\otimes y\) with \(y\in\mathcal Y\), the exact defect decomposition gives
\[
 \mathcal D x
   =\gamma_j(g_{n_j}^{(\alpha_j)}-1)
      e_{n_j}\otimes y + E y,\qquad
 \|E y\|_2\le C \sum_{\ell\ne j}L^{-\alpha_\ell}\|y\|_2 .
 \qquad \text{(22)}
\]
Indeed the first term is (6) on axis \(j\), and for every other axis \(y\) is interior-supported there, so (7), tensor operator norms and the coefficient bounds give the error estimate. There is no restriction on the other axes for \(R_\omega\); from (14), \(\|R_\omega\|_2\le C/\eta\) on the temporal interval. Equations (21)–(22) imply, for all such \(y\),
\[
 \|B_\omega(e_1\otimes y)\|_2
 \ge
 \left(c' \eta^{1/(2\alpha_j)-1}
       -\frac{C'}{\eta}\sum_{\ell\ne j}L^{-\alpha_\ell}\right)
          \|y\|_2 .
 \qquad \text{(23)}
\]
We used \(|g_{n_j}^{(\alpha_j)}-1|\ge1/2\) for large sizes by (5), and the positive coefficient lower bound. The exponent \(1/(2\alpha_j)-1\) is negative. First choose \(\eta>0\) so small that the first term in parentheses exceeds 5 for every possible \(j\). After fixing it, choose \(L\) so large that the subtracted term is less than 1. These choices are constants independent of the spatial or temporal sizes. Then, for sufficiently large sizes, the intersection dimension estimate holds and (23) exceeds \(4\|y\|\).

By the reverse triangle inequality,
\(
 \|(I+B_\omega)(e_1\otimes y)\|_2>3\|y\|_2
\)
for every nonzero \(y\in\mathcal Y\). Since \(1+\varepsilon<2\), the singular-value minmax principle gives at least \(c_\eta N_\perp/2\) singular values strictly above \(1+\varepsilon\) in this temporal block. Every temporal grid point in \([\eta,2\eta]\) has this property, and that interval contains at least \(c'_\eta m\) grid angles for large \(m\). The exact direct sum (13) therefore gives
\[
 \#\{s(\widetilde P_d)>1+\varepsilon\}
     \ge c''_\eta m N_\perp
     \ge (c''_\eta/d)m\sum_\ell N/n_\ell .
\]
Finally passing from \(\widetilde P_d\) to \(P_d\) changes the upper-threshold count by at most \(N\) by (12), negligible by (2). This proves the matching lower bound and completes Theorems 1 and 2.

## 6. Outlier sizes: the largest in all dimensions and the full upper-tail order in one dimension

The preceding results answer the fixed-tolerance count question. The source [1, §7] also asks about the asymptotic behavior of the exceptional values themselves. The following size orders strengthen the answer. They concern the **original causal time-shift matrix**, not just the rank-comparable surrogate.

**Theorem 3.** In the setting of Theorem 2, with \(n_{\min}=\min_j n_j\),
\[
 \|P_d\|_2=\Theta(m/\sqrt{n_{\min}}).
 \qquad \text{(24)}
\]
In the one-dimensional setting put \(\beta=1-1/(2\alpha)\). Then \(m/\sqrt n\asymp m^\beta\), and there exist positive constants \(c,C,c_0,C_0\) depending only on \(\alpha\) such that, for all sufficiently large \(n\),
\[
 \begin{split}
 &\#\{s_i(P)>H\}\le C m H^{-1/\beta} \quad(H\ge2),\\
 &\#\{s_i(P)>H\}\ge c m H^{-1/\beta}
                      \quad(2\le H\le c_0 m^\beta),\\
 &\#\{s_i(P)>H\}=0 \quad(H>C_0m^\beta).
 \end{split}                                                   \qquad \text{(25)}
\]
Here \(s_i(P)\) are the singular values; constants at the extreme upper cutoff are not claimed sharp. This gives the complete order of the growing upper-tail counting law up to a constant fraction of the largest scale, and the sharp maximum magnitude. In combination with Theorem 1 it also covers every fixed threshold \(1+\varepsilon\) in that theorem.

### 6.1. Sharp norm in arbitrary fixed spatial dimension

Write \(B=P_d-I=-A^{-1}(\mathcal D\otimes I_m)\), using the original inverse in (11). Spatial Fourier transform of that inverse yields the temporal matrices
\[
 T_\lambda=(\lambda I_m-S_m)^{-1},\qquad
 \lambda=1-\sum_j\gamma_j\mu_{n_j}(\theta_j).
\]
By (9), \(\Re\lambda\ge1+c\sum_j(n_j^{-\alpha_j}+|\theta_j|^{\alpha_j})\), so \(|\lambda|>1\). The exact finite geometric series for \(T_\lambda\), and \(\|S_m^k\|_2\le1\), give
\[
 \|T_\lambda\|_2\le\sum_{k=0}^{m-1}|\lambda|^{-k-1}
   \le\frac1{|\lambda|-1}
   \le C \left(\sum_j n_j^{-\alpha_j}+|\theta_j|^{\alpha_j}\right)^{-1}.
 \qquad \text{(26)}
\]
In the last denominator the sum is over the whole displayed pair of terms, for each \(j\).

For a fixed axis \(j\), consider the operator \(A^{-1}\) restricted to an input supported on one given spatial index \(u\) of that axis, with all other spatial and time coordinates arbitrary. Fourier transform in the tangential axes is unitary and gives independent blocks indexed by the tangential angles. Within each block, the Fourier coefficients of \(e_u\) on axis \(j\) have magnitude \(n_j^{-1/2}\). Thus the squared operator norm of this restriction is at most
\[
 \sup_{\boldsymbol\theta_\perp}
  \frac1{n_j}\sum_{\theta_j}\|T_\lambda\|_2^2
  \le \frac C{n_j}\sum_{\theta_j}
          (n_j^{-\alpha_j}+|\theta_j|^{\alpha_j})^{-2}
  \le C' n_j^{2\alpha_j-1}.
 \qquad \text{(27)}
\]
The first inequality uses the norm bound on each temporal block and a sum of squared outputs under the unitary transform; it does not presume a common temporal singular basis. The last inequality is the same elementary sum-integral bound as (16), evaluated at \(s=n_j^{-\alpha_j}\). By (2), the square root is \(O(m/\sqrt{n_j})\).

Expand each axis defect \(D_{n_j}^{(\alpha_j)}\) as the sum of its entries times \(e_u e_v^\top\); after tensoring identities on the other spatial and temporal coordinates, each such rank-one-in-axis term sends a unit vector into the corresponding restricted input space of (27) with norm at most one. Use (6), the triangle inequality and the coefficient bounds. We obtain
\[
 \|B\|_2\le C\sum_j m/\sqrt{n_j}\le C'dm/\sqrt{n_{\min}} .
 \qquad \text{(28)}
\]
Hence \(\|P_d\|_2\le1+\|B\|_2\) proves the upper half of (24).

For a matching lower bound we use a positivity property of the exact matrices. Every entry of \(G_j-C_j\) is nonpositive: the above-diagonal entries have this sign by (5) and the only below-diagonal exception is \(g_{n_j}-1<0\) for large \(n_j\). Thus \(-\mathcal D\) is entrywise nonnegative. The spatial matrix \(I-\mathcal C\) has positive diagonal and nonpositive offdiagonal entries. More explicitly,
\[
 I-\mathcal C=(1+\textstyle\sum_j\gamma_j\alpha_j)I_N-Q
\]
where \(Q\) is entrywise nonnegative with every row sum equal to \(\sum_j\gamma_j(\alpha_j+\mu_{n_j}(0))<\sum_j\gamma_j\alpha_j\) by (9). The strict inequality of the row sum to the scalar diagonal coefficient allows a convergent Neumann series, proving \((I-\mathcal C)^{-1}\) entrywise nonnegative. This is the elementary nonsingular M-matrix argument in this special circulant setting. In chronological time order the exact causal inverse \(A^{-1}\) has block entries \((I-\mathcal C)^{-(r+1)}\) at time difference \(r\ge0\), and zero at negative differences. This follows either by the finite Neumann series in \(S_m\) or by block forward substitution. Thus \(A^{-1}\) is entrywise nonnegative. All summands in \(B=A^{-1}(-\mathcal D\otimes I_m)\) are nonnegative as operators on nonnegative vectors.

Choose an axis \(j\) minimizing \(n_j\). Let \(z_\perp\) be the vector constant \(N_\perp^{-1/2}\) on the other spatial coordinates, and \(z_m\) the vector constant \(m^{-1/2}\) on the time coordinates. Use the unit nonnegative input \(x=e_1\otimes z_\perp\otimes z_m\) with \(e_1\) on axis \(j\). By (6), the contribution of the \(j\)-axis defect alone is
\[
 \gamma_j(1-g_{n_j}^{(\alpha_j)})
      A^{-1}(e_{n_j}\otimes z_\perp\otimes z_m).
\]
All other axis contributions to \(Bx\) are entrywise nonnegative and cannot reduce its Euclidean norm. Project the displayed contribution orthogonally onto the full spatial zero Fourier mode. The projection of \(e_{n_j}\otimes z_\perp\) has norm \(n_j^{-1/2}\), and the temporal inverse on this mode is \(T_{\lambda_0}\), where
\[
 \lambda_0=1-\sum_\ell\gamma_\ell\mu_{n_\ell}(0)
            =1+\Theta(1/m)
\]
by (2),(9). It is real and \(>1\). For each time index \(i\ge m/2\), the finite geometric series shows
\[
 (T_{\lambda_0}z_m)_i
     =m^{-1/2}\sum_{r=1}^i\lambda_0^{-r}
     \ge c\sqrt m.
\]
Indeed \(\lambda_0^{-m}\) is uniformly bounded below by a positive constant. Summing squares over at least \(m/2\) time indices gives \(\|T_{\lambda_0}z_m\|_2\ge c'm\). The coefficient \(\gamma_j(1-g_{n_j})\) is uniformly bounded below. Combining the nonnegative contribution and its spatial projection, we obtain \(\|B x\|_2\ge c m/\sqrt{n_j}\). Finally \(\|P_d x\|_2\ge\|Bx\|_2-1\), so the lower bound in (24) follows for large meshes. This argument does not use the temporal rank comparison, which by itself would not control the largest singular value.

### 6.2. An exact two-surrogate identity for the causal upper tail

Now take \(d=1\) and let \(U_+,U_-\) denote the cyclic time shifts with wrap entry \(+1\) and \(-1\), respectively. They are unitary and satisfy \(U_\pm^m=\pm I\). For \(0\le k<m\) a shift through \(k\) positions can wrap at most once, so
\[
 U_+^k+U_-^k=2S_m^k.
\]
The finite geometric inverse series therefore gives the exact matrix equality for each spatial Fourier mode:
\[
 T_\lambda
  =\frac12\big((1-\lambda^{-m})(\lambda I-U_+)^{-1}
                 +(1+\lambda^{-m})(\lambda I-U_-)^{-1}\big).
 \qquad \text{(29)}
\]
Both inverses exist since \(|\lambda|>1\). The scalar multipliers \(1\pm\lambda^{-m}\) have magnitude at most 2. Transform back in space, let \(\widetilde B_\pm\) be the two operators \(-\widetilde A_\pm^{-1}(\gamma D_n\otimes I_m)\) using those cyclic shifts instead of \(S_m\), and let \(M_\pm\) be spatial Fourier multipliers \(1\mp\lambda^{-m}\), tensored with the temporal identity. Then (29) is exactly
\[
 B=\frac12(M_+\widetilde B_++M_-\widetilde B_-),
 \qquad \|M_\pm/2\|_2\le1 .
 \qquad \text{(30)}
\]
The multipliers act on the left of the defect product; no commutation with the Toeplitz defect is needed.

The operators \(U_+\) and \(U_-\) have temporal Fourier frequencies \(2\pi\ell/m\) and \(2\pi(\ell+1/2)/m\), respectively, because their eigenvalues are the \(m\)-th roots of \(+1\) and \(-1\). Their Fourier eigenvectors are orthonormal, so each operator \(\widetilde B_\pm\) is an exact direct sum of the blocks \(B_\omega\) in (13), on its own frequency grid. For \(d=1\), (6),(14)–(16) yield the uniform individual block bound
\[
 \|B_\omega\|_2\le\|B_\omega\|_*
          \le C(|\omega|+m^{-1})^{-\beta},
 \qquad \beta=1-\frac1{2\alpha}.
 \qquad \text{(31)}
\]
For any \(H\ge1\), a block cannot contain a singular value \(>H\) unless \((|\omega|+m^{-1})^{-\beta}>H/C\). In a block that can contribute, the count is at most its nuclear norm divided by \(H\). Summing over just those low-frequency blocks on either of the two grids yields
\[
 \#\{s_i(\widetilde B_\pm)>H\}
   \le \frac{C m^\beta}{H}
       \sum_{0\le k\le C' m H^{-1/\beta}}(1+k)^{-\beta}
   \le C'' m H^{-1/\beta}
 \qquad \text{(32)}
\]
whenever \(1\le H\le C'''m^\beta\); use \(\beta<1\) and the sum-integral bound. If the contributing set is empty the bound trivially holds; for a nonempty set \(m H^{-1/\beta}\) is bounded below by a positive constant depending only on the block constant, so rounding and the first term of the sum are absorbed. For bigger \(H\) all counts vanish by (31). This reasoning includes the periodic zero and antiperiodic half-grid modes.

The standard singular-value inequality for a sum, or equivalently intersecting good norm subspaces, shows
\(\#\{s_i(X+Y)>H\}\le\#\{s_i(X)>H/2\}+\#\{s_i(Y)>H/2\}\).
Multiplication by a contraction cannot increase any singular value, by minmax. Apply (30),(32), with constants enlarged for \(1\le H<2\), to conclude
\[
 \#\{s_i(B)>H\}\le C m H^{-1/\beta}\quad(H\ge1).
 \qquad \text{(33)}
\]
Unlike the rank-comparison bound, this upper tail has no additive spatial-rank error. As \(\|P-B\|_2=1\), the singular values in decreasing order differ by at most 1. For \(H\ge2\), \(H-1\ge H/2\), and (33) yields the first bound in (25). The zero-count assertion beyond \(C_0m^\beta\) follows also from (24).

### 6.3. Original-time lower tail via low discrete sine modes

Fix an integer \(1\le r\le m\). Let \(\mathcal X_r\) be the span of the first \(r\) Dirichlet sine vectors on the time grid \(1,\ldots,m\), with components proportional to \(\sin(\pi k i/(m+1))\) for \(1\le k\le r\). They are orthonormal after normalization. For \(x\in\mathcal X_r\),
\[
 \|(I-S_m^*)x\|_2\le C(r/m)\|x\|_2.
 \qquad \text{(34)}
\]
Indeed set \(x_0=x_{m+1}=0\). The squared norm on the left is \(\sum_{i=1}^m|x_i-x_{i+1}|^2\), at most the Dirichlet difference energy \(\sum_{i=0}^m|x_i-x_{i+1}|^2\). That quadratic form is diagonal in the sine basis with eigenvalues \(4\sin^2(\pi k/(2(m+1)))\le C(k/m)^2\), verifying (34) by summation.

For each spatial Fourier eigenvalue \(\lambda=1-\gamma\mu_n(\theta)\), Cauchy–Schwarz applied to
\(\langle T_\lambda x,(\lambda I-S_m)^*x\rangle=\langle x,x\rangle\)
gives
\[
 \|T_\lambda x\|_2
 \ge \frac{\|x\|_2^2}{\|(\lambda I-S_m)^*x\|_2}
 \ge \frac{c\|x\|_2}{n^{-\alpha}+|\theta|^\alpha+r/m}
 \qquad (x\in\mathcal X_r,\ x\ne0).
 \qquad \text{(35)}
\]
Here (9) and (34) bound the denominator, and the scalar conjugation in the adjoint has unchanged magnitude. There is no assumption that these temporal matrices share singular vectors.

Use the exact first-column defect \(D_ne_1=(g_n-1)e_n\). For any \(x\in\mathcal X_r\), spatial Fourier transform of \(B(e_1\otimes x)\) has components \(\gamma(1-g_n)n^{-1/2}T_\lambda x\) up to unimodular phases. Select spatial modes with \(|\theta|^\alpha\le c r/m\); their number is at least \(c n(r/m)^{1/\alpha}\) since \(m\asymp n^\alpha\) and \(r\ge1\) (the zero mode alone suffices at the smallest scales). On these modes (35) is at least \(c(m/r)\|x\|_2\). Summing the squared norms over them gives
\[
 \|B(e_1\otimes x)\|_2\ge c(m/r)^\beta\|x\|_2
                 \qquad (x\in\mathcal X_r).
 \qquad \text{(36)}
\]
Here \(\gamma\) and \(1-g_n\) have fixed positive lower bounds for large \(n\). The subspace \(e_1\otimes\mathcal X_r\) has dimension \(r\), so the singular-value minmax principle gives \(s_r(B)\ge c(m/r)^\beta\). For any \(2\le H\le c_0m^\beta\), choose \(r=\lfloor c_1 m H^{-1/\beta}\rfloor\) with a sufficiently small fixed \(c_1>0\), and then \(c_0>0\) sufficiently smaller so \(r\ge1\) and rounding loses at most a factor two. We also take \(c_1\le1\), ensuring \(r\le m\). The constants can be chosen so \(s_r(B)>H+1\), because \(H+1\le(3/2)H\). The operator-norm perturbation bound by \(I\) then implies \(s_r(P)>H\). This gives the lower bound in (25), and completes Theorem 3.

The one-dimensional tail order thus describes all growing thresholds from fixed size 2 up to a fixed fraction of the maximal scale \(n^{\alpha-1/2}\). We make no claim to identify individual asymptotic constants, to prove a tail law in higher dimensions, or to translate these singular-value statements into eigenvalue or GMRES iteration bounds.

## References and scope

[1] M. F. Khan, A. Ilyas, R. Krause, S. Serra-Capizzano and C. Tablino-Possio, *Structure-preserving preconditioning of discrete space-fractional diffusion equations with variable coefficient and \(\theta\)-method*, arXiv:2603.15122v1, https://arxiv.org/html/2603.15122v1. Actual Eq. (4.2) defines the first-column wraparound circulant, Theorem 4.3 proves the symbol and bulk clustering for constant coefficient, §5 gives the two-dimensional spatial multilevel construction, and §7 expressly lists quantitative numbers and asymptotic behavior of outliers as open problems. These prior discretization, preconditioning and GLT results are credited. Our argument uses the constant-coefficient backward Euler matrix, as fixed in the next source.

[2] A. Townsend, *Open Problems in Numerical Linear Algebra*, IE-39, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/linear-systems-and-elimination/IE-39/README.md. Actual statement fixes precisely the matrices (1), \(1<\alpha<2\), balanced mesh and fixed \(\varepsilon\), and records the open status as of December 30, 2026.

The proof is elementary and does not posit that the preconditioned nonnormal eigenvalue distribution equals its singular distribution. It determines the sharp count and also establishes a boundary-order set of upper outliers of uniformly nontrivial size. It additionally gives the sharp largest singular magnitude in every dimension and the complete upper-tail order (25) in one dimension, without a temporal rank loss in those size estimates. It does not give a sharp leading constant, a higher-dimensional growing-threshold distribution, or a theorem for variable coefficients or a different time discretization. Matrix diagonalization and standard rank/Schatten inequalities are classical. The present new mechanism is the combination of the exact \(\ell^1\) boundary-defect estimate, rank-only temporal replacement, integrable spatial resolvent-column bound and tangential Fourier/interior subspace lower bound. The directly consulted later paper M. F. Khan and S. Serra-Capizzano, *Block preconditioning for all-at-once variable-coefficient fractional evolution equations via the GLT analysis*, Mathematics 14 (2026), 3925, https://doi.org/10.3390/math14213925, arXiv:2608.25796v1, https://arxiv.org/html/2608.25796v1, develops GLT results for weakly singular Caputo time kernels with the L1 scheme, a different model from the present backward Euler recurrence. Current primary and broader targeted searches through January 1, 2027 found these related bulk-distribution, stationary Toeplitz and fractional-time preconditioning results but no exact boundary-order singular-value count for (1) or (3). Raw title/abstract/author scans of WRS (14,045 records) and AIRR (5,212 records) yielded no matching result, and the latest full own-repository tree, snapshot 4554a0cd, likewise found no exact match. Two independent cold mathematical reconstructions verified the boundary defect, positive symbol bounds, temporal rank comparison, zero-frequency-inclusive resolvent integral, nuclear count and tangential Fourier/interior lower subspace. No mathematical discrepancies found on Theorems 1–2; the root independently reconstructed them as well. The new size-order proof in §6 was then independently reconstructed in a further cold review and by the root: restricted-input column bounds, positivity, cyclic/anticyclic exact identity, counting and lower sine subspace all passed. No mathematical discrepancies found. These are internal mathematical audits, not external certification.
