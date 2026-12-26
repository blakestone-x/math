# Tractable complex recovery. Independent method and prior-art comparison

## Stronger finite-grid algorithm for the full one-dimensional range \(\kappa>1\)

**This recovers the sharp \(2r-1\) rate in polynomial time for every fixed \(r,\kappa>1\), including \(1.87\) in the named question.** Here \(r\) is a positive integer and \(\kappa>1\). The amplitude vector is arbitrary and complex. No SNR assumption, target spacing, total sparsity bound in the constant, or known noise bound is needed in the finite rational/cyclotomic bit model below. The output can be a sum of a bounded-overlap set of local fits. Its own membership in the original \(r\)-color class is not required. Constants and polynomial degree depend on \(r,\kappa\). This argument was developed independently before reading any algorithm draft.

The idea is to spend an arbitrarily small fraction of the observation bandwidth on approximating much wider partition windows. Solve a constrained inverse problem in each window at the **remaining** bandwidth. Correct only the effect of the window approximation. The existing two-sided smooth-test theorem makes the correction a contraction. A large numerical density margin is thus unnecessary. Window size increases as \(\kappa\downarrow1\), affecting the computational exponent.

### Setup

Use the finite grid \(G_N\), \(N>2f\), vector norms \(\ell^1\) and the operators \(Q_f,A_f,A_H\) in paper.tex (normalized matrices on masses). Write \(s=2r-1\), \(\mathcal A=\mathcal R(\kappa r/f,r)\) as a support constraint without signs. We can work with rational \(1<\kappa_0<\kappa_1<\kappa\), using the relaxed \(\kappa_1\) in the algorithm. Choose integer \(f'\) with \((\kappa_0/\kappa_1)f\le f'< f\), \(f'/f\) bounded uniformly away from 1. Choose \(f''\) with \(f'<f''<f\) and both gaps a fixed fraction of \(f\). Take \(f\) above a fixed threshold making these choices possible and meeting the two-sided smooth-test theorem at \(f',\kappa_0\). Smaller \(f\) are discussed below. Put \(P\) equal to the flat-top multiplier, one on \([-f',f']\), tapering linearly to zero at \(\pm f''\). Its periodic polynomial kernel has \(L^1\) norm and translated sampled \(\ell^1\) norms bounded by \(C\), by second differences \(O(1/f)\) in \(\ell^1\). Also \(\mathcal E_{f'}(\sigma)\le\|P\sigma\|_1\) by reproduction and grid orthogonality. As usual use real and imaginary parts for complex tests and measures.

For any difference \(\sigma\) of two complex signals on the relaxed support class, Proposition tests at the lower bandwidth gives
\[
 \Big|\int g\,d\sigma\Big|\le
 C\|g\|_{s,T'}\|P\sigma\|_1,\qquad T'=f'/r .
 \tag{A}
\]
The constants in (A) are fixed independently of any subsequent window choice. In particular both \(\|A_H\sigma\|_1\le C(H/f)^s\|P\sigma\|_1\) and \(\|\sigma\|_1\le C(N/f)^s\|P\sigma\|_1\) hold. The latter follows directly by testing \(K_{N-1}\). The hypothesis is on the two signals separately. We will never need the aggregated estimate to have the same support property.

### Smooth partition with a very small absolute-sum approximation error

Choose a suitably small fixed \(c>0\), take \(L=\lfloor cf\rfloor\) so \(L+f''\le f\), then choose \(0<c'\ll c\) and \(I=\lfloor c'f\rfloor\ge4\), increasing the threshold on \(f\) as needed. On the circle take a partition of unity \(w_i\) centered at \(i/I\), supported in the radius \(1/I\) arcs. On \(It-i=u\in[0,1]\) use \(w_{i+1}(t)=B(u)\), \(w_i(t)=1-B(u)\), where \(B(u)=\int_0^u(x(1-x))^s dx/\int_0^1(x(1-x))^s dx\). Others are zero. These functions are \(C^s\), rational at grid points and satisfy \(\sum_i|w_i^{(j)}|\le C_s I^j\) for \(j\le s\). Each support contains at most \(K\le r+2f/(\kappa_1 I)\) admissible sites, a constant independent of \(N,f\).

Define \(W_i=K_L*(N^{-1}\sum_{x\in G_N}w_i(x)\delta_x)\), where \(K_L\) denotes the usual Fejér polynomial of integral 1. These nonnegative polynomials sum identically to one since \(N>L\). Put \(e_i=w_i-W_i\). For any prescribed \(\epsilon>0\) depending **only** on constants in (A) and the multiplier, we may ensure
\[
   \max_{0\le j\le s}\sup_t (T')^{-j}
                         \sum_i |e_i^{(j)}(t)|\le\epsilon .
 \tag{B}
\]
For \(j\ge1\), use Bernstein on an arbitrary signed sum of \(W_i\) with coefficients in \([-1,1]\), of norm at most 1, and then the partition derivative bound. This costs \(C_s(I/T')^j+(2\pi L/T')^j\), small by choice of \(c,c'\). For \(j=0\), the Fejér average of \(\sum_i|w_i(t)-w_i(x)|\) is at most \(C_s\sqrt{I/L}\). On \(d(t,x)\le(IL)^{-1/2}\) use the Lipschitz bound \(C_s I d(t,x)\); the complementary Fejér mass is \(O(\sqrt{I/L})\) by \(K_L(u)\le C/(L\,d(u,0)^2)\) and a grid sum with \(N\ge L\). This proves (B). For \(C^s\) tests in (A), either the existing proof applies verbatim through order \(s\), or use periodic smoothing. There is no dependence on the number of windows in (B).

### Algorithm and error recurrence

For \(y=Q_f\mu+z\) initialize \(\nu_i^0=0\) and let \(\nu^t=\sum_i\nu_i^t\). Given a current iterate compute
\[
             y_i^t=P\left(W_i y+e_i\nu^t\right).
\]
Here multiplication is pointwise on the grid, where all vectors hold masses. In each window, independently fit \(\nu_i^{t+1}\) supported on any admissible subset in its radius \(1/I\) arc by minimizing
\[
  \sum_{x\in G_N}\left(|\Re(P\nu_i-y_i^t)(x)|+
                       |\Im(P\nu_i-y_i^t)(x)|\right).
\]
Use the relaxed within-color condition \(\kappa_1r/f\). No positivity or bound on coefficients is imposed. The true window \(\mu_i=w_i\mu\) is admissible. Let \(E_t=\sum_i\|P(\nu_i^t-\mu_i)\|_1\). Since \(f''+L\le f\), \(P(W_i Q_f\mu)=P(W_i\mu)\) exactly, by discrete orthogonality with no wrap inside the required band. Therefore
\[
 y_i^t-P\mu_i=P(W_i z)+P(e_i(\nu^t-\mu)).
\]
Summing the first norms gives \(C\|z\|_1\), since \(\sum_i W_i=1\) and \(P\) is uniformly bounded. For arbitrary \(a_i\) of grid sup norm at most one the test \(\sum_i e_i P^*a_i\) extends to a \(C^s\) function on the circle of scaled norm at most \(C\epsilon\) by (B), Bernstein and the translated grid estimate for \(P\). Thus by duality and (A) for **each** \(\nu_j^t-\mu_j\),
\[
  \sum_i\|P(e_i(\nu^t-\mu))\|_1
       \le C\epsilon \sum_j\|P(\nu_j^t-\mu_j)\|_1 .
\]
The fit errors against \(P\mu_i\) are at most \(2\sqrt2\) times the data perturbations, by optimality and the two complex norms. Choose \(\epsilon\) so \(E_{t+1}\le C\|z\|_1+\tfrac12 E_t\). Also \(E_0\le C\|\mu\|_1\le C(N/f)^s(\|y\|_1+\|z\|_1)\) by positivity of the masks and (A) with competitor zero. Consequently
\[
       \|A_H(\nu^t-\mu)\|_1\le C(H/f)^s E_t,\qquad
       \|\nu^t-\mu\|_1\le C(N/f)^s E_t.
 \tag{C}
\]
This proves the exact sharp exponent with \(O(\log(N+2)+\log(2+\|y\|_1/\delta))\) iterations if an upper noise budget \(\delta>0\) is supplied and the guarantee is expressed in \(\delta\). An additive tolerance can replace the budget. For a true noiseless guarantee and a bound in the actual noise norm, use the bit model below.

Triangular observations can be treated by first equalizing inside any fixed subband strictly containing \([-f''-L,f''+L]\). Choose the scales above with a strict fractional remaining margin. The multiplier is a piecewise linear cutoff divided by \(1-|j|/(f+1)\), so its kernel still has uniformly bounded translated sampled \(\ell^1\) norm. It is exactly 1 after the triangular response on the required subband. For a fixed small \(f\) in the original regime \(f\ge128r\), the whole model has bounded cardinality. Enumerate globally with the original observation operator and use the two-sided theorem (or the bounded-\(b\) interpolation in superresolution-prior.md). If treating arbitrary \(f\), some lower bound relating \(f\) and \(r\) remains essential for uniqueness.

### Polynomial arithmetic including zero noise

Here is a finite implementation for data of ordinary finite precision. Take rational real and imaginary coordinates or coordinates given in the cyclotomic field \(D=\mathbb Q(\zeta_{4N})\) with rational coefficients, total bit length \(B\) in the power basis. The degree is at most \(4N\). All masks and operators are in the same field if the fixed design parameters are rational. The stated integer choices can all use rational constants satisfying the strict margins. Arithmetic and real sign tests in the selected embedding are polynomial in degree and bit length. One elementary justification for the latter is to bound a nonzero rational-denominator value from below by clearing denominators, using that the norm of a nonzero cyclotomic integer is a nonzero integer and bounding its other conjugates by the absolute coefficient sum. Approximate roots of unity to the ensuing polynomial precision.

Enumerate the \(O(N^K)\) subsets and \(r^K\) colorings per window. For each subset the map of amplitudes under \(P\) is injective by the first Fourier modes and Vandermonde, for \(f\) sufficiently large. The real-coordinate absolute-deviation fit in \(2K\) or fewer real variables is piecewise linear and coercive. An optimum occurs at an intersection of independent residual-coordinate hyperplanes: a minimizer in any closed sign cell may be moved to a vertex of its bounded optimal face. Thus enumerate \(O((2N)^{2K})\) possible intersections and choose deterministically by the objective. Matrix inverses are precomputable, of polynomial bit size. Every update is then a choice from a polynomial collection of fixed linear maps over \(D\), applied to current estimates and data. A common denominator for that collection has polynomial bit size by taking a product. Each iteration multiplies the denominator by this fixed integer and increases the logarithmic height by an additive polynomial factor, including sums and reduction by the monic integral cyclotomic polynomial. Hence polynomially many iterations have polynomial bit size.

For an exact stopping rule, uniformly over **all** relaxed admissible global supports, there is a computable \(p(N,B)\) of polynomial growth such that
1. if \(y\) is not exactly representable on any such support, every such representation incurs residual \(\ge 2^{-p}\) in \(\ell^1\);
2. if it is exactly representable, every nonzero amplitude of the unique representing vector has modulus \(\ge 2^{-p}\).

Indeed on a fixed support of size \(d\le f\), the model matrix \(A\) for \(Q_f\) or \(A_f\) has full column rank by consecutive frequencies. For nonrepresentability an augmented \((d+1)\)-minor of \([A\ y]\) is nonzero. Replacing \(y\) by \(y-Ax\) leaves it unchanged for any \(x\), while expansion along that column gives an upper bound by \((d+1)!\max(1,\|A\|_{\max})^d\|y-Ax\|_\infty\). For exact weights use Cramer's rule. All minors have a polynomial-bit common denominator, and each numerator conjugate is bounded by \(2^{\mathrm{poly}(N,B)}\) by the factorial expansion, uniformly in the support. The field norm lower bound proves both assertions, taking \(p\) from these bounds without enumerating global supports. Uniqueness follows from the two-sided inequality. For support size, either a color has one point or packing gives at most \(f/(\kappa_1 r)\) sites, and \(f\ge r\) here.

Run polynomially many iterations to make the geometric term in (C) for direct error below \(2^{-p-3}\), using the bound on \(\|y\|_1\) and increasing the iteration count by a fixed polynomial overhead. If the data are exactly representable this identifies the exact support by thresholding at \(2^{-p-1}\) in modulus. Solve on that support and check exact consistency. One does not need to test global colorability to decide whether to accept: exact representation on this candidate may be checked together with the support being recovered by threshold, and one may use the following safe acceptance rule. Accept an exact interpolation only when the candidate lies in the relaxed model. Otherwise return the current aggregate. On the circle membership is polynomial-time for fixed \(r\). Process sites around the circle, recording for each color its first and last assigned index or empty. Permit an assignment only when the last forward gap suffices. At the end check the closing gaps for colors with at least two sites. This has \(O(N^{2r})\) states. If an exact candidate is accepted the two-sided theorem gives (C) with the actual noise norm against any possible truth. If no candidate is accepted then the data are not representable, and the \(2^{-p-3}\) tolerance is absorbed by \(\|z\|_1\). This works even when a noisy datum happens to be exactly representable by some other member of the class.

The same construction works in fixed higher dimension with a cube constant allowing slack between the theorem and the algorithm threshold. Use product windows and product kernels; the small-error derivative claim follows by the product rule (or Bernstein and the zeroth-order estimate). Local supports still have bounded cardinality by covering a window by a fixed number of admissibility cubes. To test global membership in a cube-count class, enumerate candidate \((r+1)\)-tuples and check coordinatewise if their cyclic spans fit a cube of the designated side. For the determinant bounds in the bit argument use the two-sided theorem at the lower cutoff to give full rank on every allowed support. The constants may be large but fixed, and no cross-window compatibility search is used. The additive-precision algorithm permits a real-arithmetic setting with a given noise tolerance. Infinite precision real inputs with unknown nonzero noise lack an automatic finite-bit stopping rule, and a full continuum exact-output algorithm needs a distinct encoding or guarantee.


## Simultaneous deterministic \(\ell^p\) extension, especially the normalized Fourier \(\ell^2\) criterion

The **same estimator** can be analyzed for all \(1\le p\le\infty\). This matters because classical Donoho-style criteria use normalized Fourier root-mean-square noise. Here vector norms are unnormalized sums of powers of masses, and \(1/p+1/p'=1\).

Use the windows above and write \(R_j^t=\|P(\nu_j^t-\mu_j)\|_1\). For each \(j\) take an auxiliary smooth cutoff \(u_j\) equal to one on the \(j\)-th support and zero outside the doubled arc \(J_j\) of radius \(2/I\). Its \(q\)-th derivatives cost \(O_q(I^q)\). We have
\[
 a_{ij}:=\max_{0\le q\le s}(T')^{-q}
                    \sup_{t\in J_j}|e_i^{(q)}(t)|,\qquad
 \|P(e_i(\nu_j^t-\mu_j))\|_1\le C a_{ij}R_j^t.
\]
Use duality against \(P^*v\) extended to the circle and multiply the test by \(u_j\) before (A). Write \(D_{ij}\) for cyclic distance between window indices. For \(D_{ij}\le5\), \(a_{ij}\le\epsilon\) by (B). For \(D_{ij}>5\) the original \(w_i\) vanishes on \(J_j\), and
\[
                a_{ij}\le C_s (I/L)D_{ij}^{-2}.
\]
Indeed each sample of \(w_i\) is at distance \(\gtrsim D_{ij}/I\) from \(J_j\), and there are \(O(N/I)\) such samples. Differentiating the Fejér quotient gives \(|K_L^{(q)}(u)|\le C_q L^{q-1}d(u,0)^{-2}\) for \(Ld(u,0)\ge1\). With \(L/T'\) small the displayed bound follows. Thus the matrix of perturbations has arbitrarily small absolute row and column sums, by the same parameter choices. The recurrence contracts in every \(\ell^p\) norm on the index \(j\).

The noise part has \(\ell^p\)-norm at most \(C (N/I)^{1/p'}\|z\|_{\ell^p}\). In fact \(\|P(W_i z)\|_1\le C\sum_x W_i(x)|z(x)|\), and \(\sup_i\sum_{x\in G_N}W_i(x)=O(N/I)\), \(\sum_i W_i(x)=1\). Apply weighted Hölder and sum, also valid with the usual endpoint modifications. Hence after iterations
\[
           \|R^t\|_{\ell^p}
   \le C (N/f)^{1/p'}\|z\|_{\ell^p}
                         +2^{-t}\|\!R^0\|_{\ell^p}.
\]
The initial norm is bounded by the previous \(\ell^1\) estimate, paying at worst an extra factor \(N\); an extra logarithmic number of iterations absorbs it. For an exact data test use one additional \(\lceil 2\log_2 N\rceil\) iterations to cover the \(\ell^1/\ell^p\) conversion when separating nonrepresentable data. If the candidate exactly represents the data, apply the same recurrence to its windows as **fixed** local fits at the exact data. They have objective zero to their own corrected data, so the recurrence compared with any truth still holds and absorbs its own small term.

Each direct grid error \(\nu_j^t-\mu_j\) is supported in its window and costs \(C(N/f)^sR_j^t\) in \(\ell^1\), hence in \(\ell^p\). Bounded overlap gives the result
\[
       \|\nu^t-\mu\|_{\ell^p}
                \le C(N/f)^{s+1-1/p}\|z\|_{\ell^p}.
\]
In particular, for \(p=2\) and a flat projector take \(z\) equal to the inverse DFT of the observed coefficient perturbations \(u_j,\ |j|\le f\), with zero padding and transform normalized by \(1/N\). Then \(\|z\|_2=N^{-1/2}\|u\|_2\), giving the sharp **\(2r-1\)** exponent
\[
       \|\nu^t-\mu\|_{\ell^2}
       \le C(N/f)^{2r-1}
              \left(\frac{\sum_{|j|\le f}|u_j|^2}{2f+1}\right)^{1/2}.
\]
A single binomial difference on \(2r\) consecutive grid sites gives a matching power. The same root-mean-square estimate holds with the triangular low observation. For a cutoff \(H\) in place of full-grid loss, a similar argument uses the \(\ell^1\) bound on \(A_H(\nu_j^t-\mu_j)\) and the \(\ell^\infty\) bound \(C(H/N)(H/f)^s R_j^t\) by Bernstein on the sampled kernel. These interpolate to \(C(H/N)^{1/p'}(H/f)^sR_j^t\) for nearby output cells. In far cells at index distance \(D>5\), multiply the kernel by \(u_j\) and use the same Fejér derivative tail. The cellwise \(\ell^p\) estimate gains the summable factor \(C D^{-2}(I/H)^{2-1/p}\). Summation over cells gives \(C(H/f)^{s+1-1/p}\|z\|_{\ell^p}\). Inverting the high Fejér taper below half its cutoff gives the same normalized Fourier RMS statement at intermediate cutoffs by Parseval (for \(H\) near the Nyquist limit use direct grid error).

For a finite interval on the **line**, a related information-theoretic extension follows independently by embedding the two signals on longer and longer tori. A line support with at most \(r\) sites in every interval of length \(\kappa r/F\), \(\kappa>1\), can be colored in sorted order mod \(r\). Put any two finite supports in a sufficiently long circle of length \(P\), with grid spacing \(\Delta\), and choose \(f=\lceil FP\rceil,\ N=P/\Delta\), assuming \(\Delta F<1/2\). Apply the preceding two-sided RMS modulus (by comparing one exact fit with the other signal as truth) and let \(P\to\infty\). Normalized discrete Fourier sums converge to \((2F)^{-1}\int_{-F}^F|\sum_j a_j e^{2\pi i j\Delta t}|^2dt\). This yields a count-uniform \((F\Delta)^{-(2r-1)}\) inverse bound. Extend by truncation to square-summable grid sequences using Parseval. This limiting argument alone does not furnish a finite implementation on infinite-domain data. The precise density normalization of the original Donoho paper needs careful verification.

## Literature on tractability

I searched targeted arXiv title and abstract combinations through the dates present in the source index, including 2025–2026 Prony, ESPRIT, MUSIC, clustered spectra, sparse Fourier transforms, polynomial algorithms, and deterministic minimax risk. The page and theorem numbers below refer to the linked primary preprints. This complements superresolution-prior.md. I found no matching guarantee simultaneously covering unbounded total count, local Rayleigh regularity alone, arbitrary signs or phases and magnitudes, deterministic noise of every size, and the stated spatial \(\ell^1\) loss with optimal power. I do not claim comprehensive priority.

1. [V. I. Morgenshtern, arXiv 2005.06756](https://arxiv.org/pdf/2005.06756), pp. 10–11 §3.1, equations (10)–(11), and p. 44 §9. The paper contrasts the older intractable \(\ell^2\) bounds, including dependence on global sparsity, with positive recovery in \(\ell^1\). Its conclusion asks for an efficient algorithm with near-optimal worst-case performance for **complex-valued** signals in the same problem. The comparison with MUSIC/ESPRIT concerns substantial unresolved optimality issues at the time. Here the grid result for fixed \(r,\kappa\), even at \(1.87\) and without target gaps, addresses that specific performance objective. The proof does not show optimality of MUSIC or ESPRIT, and does not supply an algorithm of degree uniform in \(r\).
2. [Demanet and Nguyen, *The recoverability limit for superresolution via sparsity*, arXiv 1502.01385](https://arxiv.org/pdf/1502.01385), Theorems 1, 2, 4, Corollary 3 and §1.3. They obtain \(2k-1\) for **global** \(k\)-sparsity and normalized \(L^2\) observations of a Fourier interval. They specifically point to the gap for sparse clumps and say after Theorem 4 that polynomial tractability in general is unknown. Fixed total \(k\) already admits enumeration in \(N^{O(k)}\), a distinction from polynomial complexity with fixed *local* \(r\) and growing global count. The exact classical density convention of [Donoho, SIAM J. Math. Anal. (1992)](https://doi.org/10.1137/0523074) must be checked from its primary paper before claiming a literal answer in that normalization. I could not access that full article. Secondary summaries do not use consistent Rayleigh units.
3. [Batenkov, Demanet, Goldman and Yomdin, arXiv 1809.00658](https://arxiv.org/pdf/1809.00658), Theorem 3.14, (3.10) and (3.11). Their on-grid minimax \(2\ell-1\) exponent for partial clusters comes with total-count parameters and a different noise norm. The text on p. 11 calls provably tractable partial-clustering algorithms an open question. [Batenkov, Goldman and Yomdin, arXiv 1904.09186](https://arxiv.org/pdf/1904.09186), Theorem 2.10, concerns the related off-grid labeled amplitude and location problem for small Fourier sup noise. It would be excessive to claim an answer to their full labeled-node question based only on prediction or grid amplitudes.
4. [R. Katz, N. Diab and D. Batenkov, *On the accuracy of Prony's method for recovery of exponential sums with closely spaced exponents*, arXiv 2302.05883](https://arxiv.org/pdf/2302.05883), is among the closest constructive antecedents. Read §2.1 Definition 2, end of §2.2, and Theorems 2–3. They explicitly fix total \(n\), \(0<m_\alpha\le|\alpha_i|\le M_\alpha\), intracluster distances between \(\delta\) and \(\tau\delta\), and between-cluster distances between \(T\) and \(\eta T\). Their deterministic Prony error for a cluster of size \(\ell_t>1\) is \(O(\epsilon\delta^{1-2\ell_t})\) for amplitudes, \(O(\epsilon\delta^{2-2\ell_t})\) for nodes, under \(\epsilon\lesssim\delta^{2\ell_*-1}\). This **already gives constructive sharp powers** for that setting. Their [*Decimated Prony's Method for Stable Super-resolution*, arXiv 2210.13329](https://arxiv.org/pdf/2210.13329), Theorem 3, proves the decimated scheme in the single-cluster case with the stated additional condition. Thus do not call the result the first algorithm with exponent \(2r-1\).
5. [Li, Liao and Fannjiang, *Super-resolution limit of the ESPRIT algorithm*, arXiv 1905.03782](https://arxiv.org/pdf/1905.03782), Assumption 1 and Theorem 3, treats separated clumps with \(M\ge S^2\), thresholded noise relative to minimum amplitude, and matching distance. [Li, Zhu, Gao and Liao, arXiv 2105.14304](https://arxiv.org/pdf/2105.14304), Assumptions II.1, V.1 and Theorem V.3, concern multi-snapshot estimation. [W. Huang and P. Liu, *Stability Analysis of Single- and Multi-Snapshot ESPRIT*, arXiv 2611.13633](https://arxiv.org/pdf/2611.13633), Theorem 2.1, is an especially important recent update. It relaxes \(M\) to \(M\ge\max(n,10n_\star)\) with interclump spacing \(>5n_\star/M\), and gives the sharp \(2n_\star-2\) power for matching locations. Equations (2.2)–(2.3) still involve minimum amplitude, global \(n\), minimum gap and a noise threshold. This is not a spatial \(\ell^1\) amplitude estimate uniform over all noise and all configurations with a local count bound. In particular the parent article should avoid repeating the historical statement that optimal ESPRIT scaling has never been proved.
6. [Ding, Epperly, Lin and Zhang, arXiv 2404.03885](https://arxiv.org/pdf/2404.03885), Theorem 3.1, addresses high-noise optimal statistical scaling for ESPRIT under (1.3)–(1.4) and sample conditions (3.1)–(3.3), with high-probability guarantees. [Fannjiang and Li, *Optimal Structured Approximation of Fourier Subspaces, Toeplitz Matrices, and Exponential Sums*, arXiv 2511.17239](https://arxiv.org/pdf/2511.17239), Theorems 3.2, 3.4 and 4.3, include deterministic constructive bounds independent of global count in suitable normalizations for well-separated nodes. Theorem 4.3 uses the parameter class \(P(16\pi/n,r)\) and a small-noise condition. [He, Liu and Wang, arXiv 2605.04601](https://arxiv.org/pdf/2605.04601), Theorems IV.1 and V.1–V.2, analyze two-point resolution, including effects of relative phase, which is a different scope.
7. [Diab and Batenkov, arXiv 2610.24670](https://arxiv.org/pdf/2610.24670), Theorem 7, gives higher-dimensional \(2\ell-1\) on-grid minimax bounds for the specified cluster model. §8.3 explicitly describes **numerical** ESPRIT comparisons and conjectural optimality from the observed scaling. That numerical section is not a matching algorithmic theorem. [Wu, Yang, Cai and Xu, arXiv 2612.39089](https://arxiv.org/pdf/2612.39089), Theorem 2, concerns convergence of projected gradient for a Hankel–Toeplitz lift given incoherence and sampling conditions.
8. [Jin, Liu and Song, arXiv 2005.06156](https://arxiv.org/pdf/2005.06156), Theorems 7.18 and 8.12, is a randomized continuous sparse Fourier algorithm with a duration requirement involving inverse separation \(\eta^{-1}\) and count \(k\). [Kalavasis, Kothari, Li and Zampetakis, arXiv 2601.05157](https://arxiv.org/pdf/2601.05157), Theorem 2.5, similarly requires \(T\gtrsim d^{5/2}\log(k/\theta)/\gamma\) for separation \(\gamma\). [R. Zhang, arXiv 2607.10501](https://arxiv.org/pdf/2607.10501), Theorem 1.1, gives sharp extrapolation for gapless Fourier sums involving global \(k\) and a continuous interval. These algorithms answer important related approximation questions with different samples, complexity goals and losses.

## Suggested scope

For the original finite-grid setting one can say that for each fixed local multiplicity there is a deterministic polynomial-time reconstruction achieving the minimax SRF exponent on the given Rayleigh class for complex amplitudes, uniformly in fine grid, count and noise. State the computational model and dependence of polynomial degree on the fixed parameters. If only the larger-\(B\) proof is used, explicitly qualify the answer to §9 by this stronger occupancy radius. The window argument here obviates that qualification on the circle. Neither version by itself proves individual node recovery without SNR assumptions or polynomial complexity uniform in local multiplicity.
