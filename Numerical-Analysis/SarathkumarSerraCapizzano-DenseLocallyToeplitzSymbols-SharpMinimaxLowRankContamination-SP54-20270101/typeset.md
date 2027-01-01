# Sharp minimax recovery of dense locally Toeplitz symbols under arbitrary low-rank contamination

Blake Stone — January 1, 2027

## Abstract

We solve the precise problem SP-54 in Townsend's *Open Problems in Numerical Linear Algebra*. A symbol has Fourier coefficients bounded in \(C^1[0,1]\) by \((1+|k|)^{-1-\alpha}\), and a single \(n\times n\) row-sampled locally Toeplitz matrix is corrupted by an arbitrary rank-\(r\) matrix. For every fixed \(\alpha>0\), the sharp minimax \(L^2\) error is
\[
 \asymp_\alpha\max\{n^{-1},((r+1)/n)^{\min(3/2,\alpha+1/2)}\}.
\]
There is no logarithmic loss at \(\alpha=1\). Boundary reflection reduces continuous recovery to the sampled Frobenius norm. Away from the critical exponent, coefficient interpolation and the Schur bound suffice. At the critical exponent, an exact fourth Schatten moment expansion removes the otherwise logarithmically divergent estimate: in every four-edge offset cycle the largest two dyadic offsets are comparable, producing summable geometric gains on the remaining two. Lower bounds come from invisible grid oscillations, localized diagonal perturbations, unseen Fourier modes, and tightly spaced exponential-sum Toeplitz matrices. The result is deterministic and information theoretic; no computational running-time claim is made.

## 1. Exact question and theorem

The December 30, 2026 SP-54 entry [T] asks for the minimax error for symbols
\[
 a(x,t)=\sum_{k\in\mathbb Z}a_k(x)e^{ikt},\qquad
 \|a_k\|_{C^1[0,1]}\le d_k=(1+|k|)^{-1-\alpha},\quad \alpha>0,
 \tag{1}
\]
observing the full matrix
\[
 Y=A_n(a)+R,\qquad (A_n(a))_{ij}=a_{i-j}(i/n),\quad
 1\le i,j\le n,\quad \operatorname{rank}R\le r,
 \tag{2}
\]
where \(\|R\|\) is unrestricted and \(r=o(n)\).
The formulation is editorial, motivated by Sarathkumar–Serra-Capizzano [SS, §5] and Serra-Capizzano [S, RP2–3]; their broader automatic symbol and low-rank learning programs are not asserted solved here.

Use the convention \(\|u\|_{C^1}=\|u\|_\infty+\|u'\|_\infty\); taking the maximum instead changes only constants. The series converges uniformly absolutely, and the normalized product-space \(L^2\) norm is
\[
 \|a\|_{\mathcal L^2}^2=(2\pi)^{-1}\int_0^1\int_{-\pi}^\pi |a(x,t)|^2dt\,dx
 =\sum_k\|a_k\|_{L^2[0,1]}^2. \tag{3}
\]
Write \(\mathcal F_\alpha\) for (1), and define the deterministic minimax risk
\[
 \mathfrak R_\alpha(n,r)
 =\inf_{\widehat a}\sup_{a\in\mathcal F_\alpha,\operatorname{rank}R\le r}
 \|\widehat a(A_n(a)+R)-a\|_{\mathcal L^2},
\]
where estimators have no computational restriction. The usual unnormalized \(L^2\) norm differs by the fixed factor \(\sqrt{2\pi}\).

**Theorem 1.** For all \(n\ge2\), integers \(0\le r<n\), and fixed \(\alpha>0\),
\[
 \boxed{
 c_\alpha\max\{n^{-1},((r+1)/n)^{s_\alpha}\}
 \le \mathfrak R_\alpha(n,r)
 \le C_\alpha\max\{n^{-1},((r+1)/n)^{s_\alpha}\},
 \qquad s_\alpha=\min(3/2,\alpha+1/2).
 } \tag{4}
\]
The constants are independent of \(n,r\). All lower examples can use real symbols and real matrices, and also lower-bound randomized estimators under worst-case expected norm.

The main upper estimate is the following stronger deterministic rank-to-symbol inequality. For coefficients \(f_k\) with sup norm and Lipschitz constant each at most \(D_k=2d_k\), put \(f=\sum f_ke^{ikt}\), \(A=A_n(f)\), and \(\tau=\operatorname{rank}(A)/n\). Then
\[
 \boxed{\displaystyle
 \|f\|_{\mathcal L^2}
 \le C_\alpha\big(n^{-1}+n^{-\alpha-1/2}+\tau^{s_\alpha}\big).
 } \tag{5}
\]
It concerns exact finite rank, not merely zero-distribution of a GLT sequence.

## 2. Recover continuous coefficient mass from samples

Put \(\delta=\|f\|_{\mathcal L^2}\), \(F=n^{-1/2}\|A\|_{\rm F}\). For offset \(|k|<n\), its observed row locations are the right endpoints of cells of the interval \(I_k=[k/n,1]\) when \(k\ge0\), and \(I_k=[0,(n+k)/n]\) when \(k<0\). The actual sampled indices are respectively \(i=k+1,\ldots,n\) and \(i=1,\ldots,n+k\). On each cell the Lipschitz bound controls variation by \(D_k/n\). Squaring by \((u+v)^2\le2u^2+2v^2\) and integrating gives
\[
 \int_{I_k}|f_k|^2
 \le \frac2n\sum_{i:\,1\le i-k\le n}|f_k(i/n)|^2+2D_k^2/n^2.
 \tag{6}
\]
For \(|k|\le n/2\), reflect the missing interval of length \(\ell_k=|k|/n\) across its endpoint adjacent to \(I_k\), into an interval of the same length in \(I_k\). Each pair \(x,x'\) of reflected points has \(|f_k(x)|\le|f_k(x')|+2D_k\ell_k\). Therefore
\[
 \|f_k\|_2^2\le3\int_{I_k}|f_k|^2+8D_k^2\ell_k^3.
 \tag{7}
\]
For all remaining \(|k|>n/2\) use \(\|f_k\|_2^2\le D_k^2\).

On summing (6)–(7), the observed squares sum to \(\|A\|_{\rm F}^2\). The errors satisfy
\[
 \begin{split}
 n^{-2}\sum_kD_k^2&\le C_\alpha n^{-2},\\
 \sum_{|k|>n/2}D_k^2&\le C_\alpha n^{-1-2\alpha},\\
 n^{-3}\sum_{|k|\le n/2}|k|^3D_k^2
 &\le C_\alpha\begin{cases}n^{-1-2\alpha},&\alpha<1,\\
 n^{-3}(1+\log n),&\alpha=1,\\n^{-3},&\alpha>1.\end{cases}
 \end{split}
\]
The last estimate follows by summing \((1+k)^{1-2\alpha}\); its critical value is at most \(C n^{-2}\). Consequently
\[
 \boxed{\delta\le C_\alpha(F+B_n),\qquad B_n=n^{-1}+n^{-\alpha-1/2}.}
 \tag{8}
\]
This reflection corrects unobserved boundary coefficients without a spurious loss.

## 3. Noncritical upper bound

For any function \(u\) with sup norm and Lipschitz constant at most \(D>0\),
\[
 \|u\|_\infty\le C D^{1/3}\|u\|_2^{2/3}.
 \tag{9}
\]
At a point where \(|u|=m>0\), there is a one-sided interval of length \(m/(2D)\le1/2\) within the domain on which \(|u|\ge m/2\), hence \(\|u\|_2^2\ge m^3/(8D)\). The zero cases are immediate.

Write \(e_k=\|f_k\|_2\). Each row and column absolute sum of \(A\) is at most \(\sum_k\|f_k\|_\infty\), so the Schur estimate gives \(\|A\|_{\rm op}\le\sum_k\|f_k\|_\infty\). If \(\alpha>1\), (9) and Hölder imply
\[
 \sum_kD_k^{1/3}e_k^{2/3}
 \le (\sum_kD_k^{1/2})^{2/3}(\sum_ke_k^2)^{1/3}
 \le C_\alpha\delta^{2/3}.
 \tag{10}
\]
If \(0<\alpha<1\), split at \(M\ge1\), use (9) below and the raw envelope above:
\[
 \|A\|_{\rm op}\le C_\alpha(\delta^{2/3}M^{(1-\alpha)/3}+M^{-\alpha}).
\]
For \(0<\delta\le1\) choose \(M=\lceil\delta^{-2/(1+2\alpha)}\rceil\), giving \(\|A\|_{\rm op}\le C_\alpha\delta^{2\alpha/(1+2\alpha)}\). The same bound holds for \(\delta>1\) using \(\sum D_k<\infty\), and the zero case is immediate.

By \(\|A\|_{\rm F}\le\sqrt{\operatorname{rank}A}\|A\|_{\rm op}\), (8) now gives
\[
 \delta\le C_\alpha B_n+C_\alpha\tau^{1/2}\delta^\gamma,
 \quad \gamma=\begin{cases}2\alpha/(1+2\alpha),&\alpha<1,\\2/3,&\alpha>1.\end{cases}
\]
If \(\delta\le2C_\alpha B_n\) we are done; otherwise absorb the first term and raise to \(1/(1-\gamma)\). The resulting exponent \(1/(2(1-\gamma))\) is respectively \(\alpha+1/2\) or \(3/2\). This proves (5) for \(\alpha\ne1\). The Hölder sum in (10) diverges logarithmically at \(\alpha=1\). We eliminate that logarithm by exploiting the additive offset relation in a fourth moment.

## 4. Critical exponent: fourth Schatten moment without logarithmic loss

Assume \(\alpha=1\), let \(E_k=e_k+D_k/n\) and \(S=(\sum_kE_k^2)^{1/2}\le\delta+C/n\). For \(|k|<n\) define
\[
 c_k=\left(n^{-1}\sum_{i=1}^n|f_k(i/n)|^4\right)^{1/4},
\]
using all grid rows even when a sample is unobserved, and set \(c_k=0\) for \(|k|\ge n\). Interpolation from (9) gives \(\|f_k\|_4\le\|f_k\|_\infty^{1/2}\|f_k\|_2^{1/2}\le C D_k^{1/6}e_k^{5/6}\). The piecewise constant full-grid sample function differs pointwise from \(f_k\) by at most \(D_k/n\), so \(c_k\le\|f_k\|_4+D_k/n\). In particular
\[
 c_k\le C D_k^{1/6}E_k^{5/6}. \tag{11}
\]
Here \(D_k/n\le D_k^{1/6}(D_k/n)^{5/6}\). No exact fourth-power quadrature is assumed.

Expand the fourth Schatten norm:
\[
 \|A\|_{S_4}^4=\sum_{i,j,u,v=1}^n
 A_{iu}\overline{A_{ju}}A_{jv}\overline{A_{iv}}.
 \tag{12}
\]
Set \(k_1=i-u,\ k_2=j-u,\ k_3=j-v,\ k_4=i-v\). Then \(k_1-k_2+k_3-k_4=0\). A fixed offset quadruple leaves just the row index \(i\) free, with all other indices determined (in particular \(j=i+k_2-k_1\)). Take absolute values and use Hölder with exponent 4 on the remaining normalized sum \(n^{-1}\sum_i\), restricted to the indices all in \(\{1,\ldots,n\}\). Every shifted row fourth-power sum is at most its full-grid sum, giving
\[
 \frac1n\|A\|_{S_4}^4
 \le \sum_{k_1-k_2+k_3-k_4=0} c_{k_1}c_{k_2}c_{k_3}c_{k_4}.
 \tag{13}
\]
This exact offset relation permits an elementary critical dyadic estimate.

For \(j\ge0\) set \(\mathcal B_j=\{k:2^j\le1+|k|<2^{j+1}\}\) and \(s_j=(\sum_{k\in\mathcal B_j}E_k^2)^{1/2}\); thus \(\sum_j s_j^2=S^2\). On this band \(D_k\le C2^{-2j}\), and its size is at most \(C2^j\). Applying finite-sum Hölder to (11) gives
\[
 \begin{split}
 \|c\mathbf1_{\mathcal B_j}\|_{\ell^1}
 &\le C2^{-j/3}2^{j(1-5/12)}s_j^{5/6}
 = C2^{j/4}s_j^{5/6},\\
 \|c\mathbf1_{\mathcal B_j}\|_{\ell^2}
 &\le C2^{-j/3}2^{j(1/2-5/12)}s_j^{5/6}
 = C2^{-j/4}s_j^{5/6}.
 \end{split} \tag{14}
\]
In any quadruple of (13), the two largest band indices differ by at most two. If the largest is \(j\) and the second is at most \(j-3\), the magnitude of the largest offset is at least \(2^j-1\), while each of the other three is less than \(2^{j-2}-1\); their sum is strictly smaller. This contradicts the additive relation for \(j\ge3\), and for \(j<3\) the statement is automatic.

Sort the four band indices, considering separately each of the at most \(4!\) assignments of their positions within the relation. Write the resulting indices as \(j,j-d,j-u,j-v\), with \(0\le d\le2\) and \(d\le u\le v\). Extend \(s_j=0\) for \(j<0\). For each fixed pair of offsets from the smaller bands, the relation makes one of the larger offsets the translate or reflection of the other. The sum over the larger two is bounded by the product of their \(\ell^2\) norms by Cauchy–Schwarz. Sum the smaller two using their \(\ell^1\) norms. By (14), the contribution of this band tuple is at most
\[
 C 2^{d/4}2^{-(u+v)/4}
       (s_j s_{j-d}s_{j-u}s_{j-v})^{5/6}. \tag{15}
\]
For fixed shifts \(d,u,v\), Hölder with four exponent-4 factors gives
\[
 \sum_{j\ge0}(s_j s_{j-d}s_{j-u}s_{j-v})^{5/6}
 \le \sum_{j\ge0}s_j^{10/3}
 \le (\sum_j s_j^2)^{5/3}=S^{10/3}.
 \tag{16}
\]
The first inequality holds because each shifted sequence has no larger full \(\ell^{10/3}\) sum; the second is monotonicity of sequence \(\ell^p\) norms. Sum (15), allowing all \(u,v\ge0\), with the convergent geometric sum \(\sum_{u,v}2^{-(u+v)/4}\), the three \(d\)'s and finitely many assignments. Substituting into (13) proves
\[
 \boxed{\frac1n\|A\|_{S_4}^4\le C(\delta+C/n)^{10/3}.} \tag{17}
\]
No logarithm appears.

The singular values give \(\|A\|_{\rm F}^4\le\operatorname{rank}(A)\|A\|_{S_4}^4\), hence \(F^4\le C\tau(\delta+C/n)^{10/3}\). At \(\alpha=1\), (8) has \(B_n\le C/n\). If \(\delta\le C'/n\) for a sufficiently large absolute \(C'\), the desired conclusion holds. Otherwise (8) implies \(F\ge c\delta\) and \(\delta+C/n\le C''\delta\). Thus \(\delta^4\le C\tau\delta^{10/3}\) and \(\delta\le C\tau^{3/2}\). This proves (5) at the critical exponent and completes its proof.

## 5. Information-theoretic recovery estimator

Given data \(Y\) consistent with (1)–(2), select a symbol \(\widehat a\) whose coefficients have both sup and Lipschitz bounds \(d_k\) and with \(\operatorname{rank}(Y-A_n(\widehat a))\le r\). Such a symbol exists since the true one is feasible. Set the output to zero on inconsistent data (or data infeasible even in this enlarged Lipschitz class). An actual deterministic selection is available by compactness: the enlarged coefficient class is compact in the product uniform topology by Arzelà–Ascoli and a countable diagonal argument, and its symbol map is continuous in \(\mathcal L^2\) by the summable squared envelope. The feasible set is closed because rank at most \(r\) is a closed finite-dimensional condition. Enumerate rational-point evaluations of real and imaginary parts of all coefficient functions and successively minimize each continuous coordinate over the previous nonempty compact feasible set. The nested intersection is nonempty and unique because these coordinates separate functions. This specifies an estimator, though not an efficient computational algorithm.

For a true \(a\), the difference \(f=\widehat a-a\) has coefficient bounds \(2d_k\), and \(A_n(f)=(Y-A_n(a))-(Y-A_n(\widehat a))\) has rank at most \(2r\). By (5),
\[
 \|\widehat a-a\|_{\mathcal L^2}
 \le C_\alpha(n^{-1}+n^{-\alpha-1/2}+(2r/n)^{s_\alpha})
 \le C_\alpha'\max\{n^{-1},((r+1)/n)^{s_\alpha}\}.
\]
Here \(s_\alpha\le\alpha+1/2\). This gives the upper bound in (4).

## 6. Matching indistinguishability examples

Any \(a\in\mathcal F_\alpha\) with \(\operatorname{rank}A_n(a)\le r\) gives two indistinguishable inputs \((a,-A_n(a))\) and \((-a,A_n(a))\), both yielding \(Y=0\). For any output, the triangle inequality gives at least one error \(\ge\|a\|_{\mathcal L^2}\); the same conclusion holds for worst-case expected error of a randomized estimator by averaging.

**Grid ambiguity.** Set \(a_0(x)=c n^{-1}\sin(2\pi n x)\) with an absolute sufficiently small \(c>0\), and all other coefficients zero. Its \(C^1\) norm is at most one, all samples vanish exactly, and its norm is \(c/(\sqrt2 n)\). This yields the \(n^{-1}\) lower bound for every \(r\).

**Unseen high modes.** Set \(a_k=d_k\) for \(|k|\ge n\), zero otherwise, independent of \(x\). This real symbol yields the zero matrix and has norm at least \(c_\alpha n^{-\alpha-1/2}\) by summing the power tail. This covers rank zero and all bounded small ranks in the nonlocal example below.

**Spatial mechanism.** For \(r\ge1\), put \(\eta=r/n\) and take \(a_0(x)=c\eta\phi(x/\eta)\), where \(\phi\) is a fixed nonzero smooth real bump supported strictly in \((0,1)\). All other coefficients vanish. A fixed small \(c>0\) gives the required \(C^1\) bound. The matrix is diagonal with nonzero rows only for \(0<i/n<r/n\), hence rank at most \(r\); the norm is \(c\eta^{3/2}\|\phi\|_2\). This is the rank term for \(\alpha\ge1\), since \(r+1\le2r\).

**Nonlocal mechanism.** Fix an integer \(M>1+\alpha\), independent of \(n,r\). If \(r\ge2M\) set
\[
 L=\lfloor(r-1)/M\rfloor+1,\qquad
 \eta=L/n,\qquad
 H(k)=\left(L^{-1}\sum_{\ell=0}^{L-1}e^{ik\ell/n}\right)^M .
 \tag{18}
\]
Then \(M(L-1)+1\le r\), \(\eta\le1\), and \(L\ge r/(2M)\). For \(1\le|k|\le n-1\) the average in modulus is
\(|\sin(Lk/(2n))|/(L|\sin(k/(2n))|)\), at most \(\min(1,C/(\eta|k|))\), since \(|k|/(2n)\le1/2\) is away from any nonzero aliasing period. Thus
\[
 |H(k)|\le C_M(1+\eta|k|)^{-M} \quad(|k|\le n-1).
\]
For \(|k|\le c_0/\eta\), with \(c_0=1/4\), each phase \(k\ell/n\) has absolute value at most \(c_0\); their average has real part \(\ge\cos c_0\), so \(|H(k)|\ge(\cos c_0)^M\).

Choose constant coefficients
\[
 a_k(x)=c_\alpha\eta^{1+\alpha}H(k)\quad(|k|\le n-1),
 \qquad a_k=0\quad(|k|\ge n).
 \tag{19}
\]
For sufficiently small \(c_\alpha>0\) the envelope follows from
\(\eta(1+|k|)\le1+\eta|k|\) and \(M>1+\alpha\), and derivatives vanish. Expanding the \(M\)-th power gives
\(H(k)=\sum_{h=0}^{M(L-1)}w_h e^{ikh/n}\)
with nonnegative symmetric weights \(w_h\) summing to one. Therefore the sampled matrix from (19) is a sum of at most \(M(L-1)+1\le r\) rank-one matrices; \(e^{i(i-j)h/n}=e^{i ih/n}e^{-i jh/n}\). The cutoff at \(|k|\ge n\) affects no matrix entry. For real matrices and real symbols, replace \(H(k)\) by its centered version \(e^{-ikM(L-1)/(2n)}H(k)\); the symmetry of \(w_h\) makes this real even, absolute values unchanged, and the same rank bound holds (real and complex ranks agree for a real matrix).

There are at least \(c'/\eta\) integer indices \(|k|\le c_0/\eta\) within the sampled offset range, with absolute \(c'>0\): \(c_0/\eta\le n/4\), and \(k=0\) covers the case where the bound is below one. On each the lower bound for \(|H(k)|\) applies. Hence by Parseval
\[
 \|a\|_{\mathcal L^2}\ge c_\alpha'\eta^{\alpha+1/2}
 \ge c_\alpha''(r/n)^{\alpha+1/2}.
\]
For \(0\le r<2M\), the unseen-mode example already yields \(c_\alpha((r+1)/n)^{\alpha+1/2}\) after adjusting a constant depending only on \(\alpha\); for the remaining ranks \(r+1\le2r\). This proves the nonlocal rank lower bound for all \(r\), controlling when \(0<\alpha\le1\).

As a simple exact finite fixture, for every \(n\ge2\) take all \(2n-1\) coefficients with \(|k|<n\) equal to the real constant \(n^{-1-\alpha}\), and all other coefficients zero. The envelope holds, its sampled matrix is exactly the rank-one all-ones matrix multiplied by \(n^{-1-\alpha}\), and its squared symbol norm is exactly \((2n-1)n^{-2-2\alpha}\). This directly checks the normalization and nonlocal scale at rank one without any numerical rank calculation.

Together the examples prove the matching lower bound in (4), and the theorem is complete.

## 7. Consequences and scope

For \(r=0\), the sharp rate is \(n^{-\min(1,\alpha+1/2)}\). The rank term overtakes the grid term when \(r+1\) exceeds order \(n^{1-1/s_\alpha}\), if \(s_\alpha>1\); if \(s_\alpha\le1\), the rank term is already at least the grid term. At the critical coefficient decay \(\alpha=1\), the crossover is at \(r\) of order \(n^{1/3}\), with no logarithmic factor. Rank is exact and the contamination norm, support, signs and alignment are unrestricted. We do not assert efficient computational recovery, numerical conditioning, additive full-rank noise bounds, arbitrary observation masks, or higher-dimensional spatial sampling.

## References and priority

[T] Alex Townsend, *Open Problems in Numerical Linear Algebra* (2026), SP-54 exact canonical statement, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-54/README.md . Dated December 30, 2026, actual problem gives (1)–(2), sublinear rank and unrestricted norm and asks for sharp minimax \(L^2\) recovery. It explicitly labels the statement editorial. Accessed January 1, 2027.

[SS] N. S. Sarathkumar and S. Serra-Capizzano, *GLT sequences and automatic computation of the symbol*, Linear Algebra and its Applications **697** (2024), 468–486, DOI 10.1016/j.laa.2024.03.024, https://www.sciencedirect.com/science/article/pii/S0024379524001149 . Prior automatic symbol computation framework; direct publisher abstract available, §5 cited as motivation by [T].

[S] S. Serra-Capizzano, *Spectral theory of matrix-sequences: perspectives of the GLT analysis and beyond*, arXiv:2509.19544, September 23, 2025, https://arxiv.org/html/2509.19544 . Actual §3 RP2 (current HTML lines 350–354) asks for general automatic symbol computation; RP3 (lines 356–359) discusses learning low-rank structure in zero-distributed components. The exact finite adversarial minimax model is the specialized editorial question [T], not a literal quotation from these broader programs.

The recent *Optimal structured approximation of Fourier subspaces, Toeplitz matrices, and exponential sums*, Linear Algebra and its Applications, https://www.sciencedirect.com/science/article/pii/S002437952600368X (related preprint arXiv:2511.17239), studies recovery of a low-rank Toeplitz matrix or Fourier subspace under operator-norm bounded corruption, the opposite role of low rank and bounded perturbations. It is not (2); exponential-sum Toeplitz structure and rank-one representations are established techniques, not novelty claims here. Parseval, Schur's bound, elementary interpolation and Schatten inequalities are classical.

Current and historical targeted searches for the exact source and minimax dense GLT symbol reconstruction with arbitrary rank contamination found no matching rate. Raw recent registries WRS (14,045 entries) and AIRR (5,021 entries) gave no exact source or semantic match for 2509.19544, Sarathkumar, symbol recovery/reconstruction, or Toeplitz low-rank contamination. No claim broader than the explicit model is made. The full deterministic proof and its critical fourth-moment argument were independently reconstructed before release.