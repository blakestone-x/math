# All-order birth–death absorption cumulant weights, exact decay criterion, Gaussian/exponential limits and mixed-power crossover

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [energy-audit.md](energy-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 73837214e5cf04a48a3383eaca9438e813bd86417a99a3a2d610f7a344697fa6. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). Editorial corrected Fill title and explicit prior credit for trace identity from original supplemental S3.C.

Candidate 2026-12-26; independent mathematical and priority audits required.

Source: David Hathcock and Steven H. Strogatz, *Asymptotic Absorption-Time Distributions in Extinction-Prone Markov Processes*, Phys. Rev. Lett.128 (2022), 218301, DOI 10.1103/PhysRevLett.128.218301, arXiv:2103.08522v3, https://arxiv.org/pdf/2103.08522. Main Eq(2), PDF p2, explicitly conjectures nonnegative/coordinatewise increasing cumulant weights for every order, and exponential decay away from the diagonal for varying ratios. Supplemental S2 gives visit matrix (S5) and weights through order 4. Main final discussion (PDF p5) asks for mixed-power rate crossover \(m^p+\epsilon m^q\) and for exponential limits in chains with internal sink states. We prove the all-order weights exactly, specify the sharp product condition for exponential decay, give an exact Gaussian criterion for arbitrary waiting profiles under uniform subunit drift, solve the mixed-power crossover under that drift, and give a rigorous general one-sink exponential class. No novelty claim for the classical birth–death spectral sum representation itself or the source single-power laws.

Prior: the independent exponential representation of the passage time is classical (Karlin–McGregor/Keilson; J. A. Fill, *The Passage Time Distribution for a Birth-and-Death Chain: Strong Stationary Duality Gives a First Stochastic Proof*, J. Theor. Probab.22 (2009), 543–557, arXiv:0707.4042); the source itself discusses spectrum in supplemental S2.B and S3.C. We explicitly credit this mechanism and the source's already derived visit formula. Supplemental S3.C Eq. (S21) already identifies inverse eigenvalue power sums with cumulants (up to factorial); the present new contributions are the exact all-order coefficient conjecture synthesis and criteria, not the spectral trace representation itself. Conventional exact-title/authors and open-weight queries found source and related works, no exact all-order proof/decay/crossover package. Public aiXiv https://aixiv.online/search?q=Hathcock%20Strogatz%20birth-death%20absorption%20time%20cumulants%20monotonicity returned Brewster star consensus problem and unrelated top30, no exact match. Repo exact source ID occurs only as related work in separate Moran graph paper, not a solution of this source's question. Priority remains provisional.

## 1. Finite chain and exact coefficient formula

Consider the finite birth–death chain on \(0,1,\dots,N\), absorbing 0, reflecting \(N\) (birth rate \(b_N=0\)), started at \(N\), with death rates \(d_i>0\), births \(b_i\ge0\). Write \(r_i=b_i/d_i\) and \(t_i=(b_i+d_i)^{-1}>0\), so \(r_N=0\). We regard \(t,r\) as independent parameters except this reflecting condition; for any such choice they determine the rates. Let \(T\) be the time to absorption. The transient generator is \(\Omega=\Omega_{\rm RW}D\) in source column convention, with \(D_{ii}=1/t_i\). The visit matrix (source S5) is
\[
V_{ij}=(1+r_i)\sum_{h=1}^{\min(i,j)}\prod_{m=h}^{i-1}r_m.
\tag{1}
\]
Empty product is 1. In particular every entry is a polynomial with nonnegative coefficients in the \(r\)'s, including zeros. Define \(F_i=\sum_{h=1}^i\prod_{m=h}^{i-1}r_m\), so \(F_1=1,\ F_{i+1}=1+r_iF_i\). Then \(V_{ii}=(1+r_i)F_i\), \(V_{ij}=V_{ii}\) for \(j\ge i\), and for \(i>j\),
\[
V_{ij}=(1+r_i)F_j\prod_{m=j}^{i-1}r_m.
\tag{2}
\]
The mean-time Green matrix is \(G=-\Omega^{-1}=\operatorname{diag}(t_i)V\).

For completeness the classical passage-time Laplace transform is
\[
E_N e^{-zT}=\frac{\det(-\Omega)}{\det(zI-\Omega)}
=\prod_{\ell=1}^N (1+z/\lambda_\ell)^{-1},
\quad z\ge0,
\tag{3}
\]
where \(\lambda_\ell\) are the positive eigenvalues of \(-\Omega\). To see the first equality, the killed-process density is \(d_1[e^{\Omega t}]_{1N}\) (source S2.A). Its Laplace transform is \(d_1[(zI-\Omega)^{-1}]_{1N}\), whose cofactor numerator for the tridiagonal matrix is the constant \(d_1\cdots d_N\); this equals \(\det(-\Omega)\) by evaluating at zero (absorption a.s.). Positivity of eigenvalues follows from diagonal reversibility similarity for positive births, positive definite Dirichlet matrix; zero births follow by continuity, or block triangular decomposition into reversible killed pieces with strictly positive eigenvalues. Thus \(T\overset d=\sum_\ell \lambda_\ell^{-1} E_\ell\) with independent rate-one exponential variables. For genuine cumulants \(\kappa_k(T)\) (ordinary log-MGF derivatives), (3) gives
\[
\kappa_k(T)=(k-1)!\operatorname{Tr}(G^k)
=(k-1)!\sum_{j_1,\ldots,j_k=1}^N
t_{j_1}\cdots t_{j_k}\ V_{j_1j_2}V_{j_2j_3}\cdots V_{j_kj_1}.
\tag{4}
\]
This proves the source Eq2 weights, for every sorted multiset \(I=(i_1,\ldots,i_k)\):
\[
\boxed{w_I^k=(k-1)!\sum_{(j_1,\ldots,j_k)\in\operatorname{Perm}_{\rm distinct}(I)}
V_{j_1j_2}\cdots V_{j_kj_1}.}
\tag{5}
\]
Polynomial coefficients agree uniquely because every positive waiting vector is allowed. This is a sum of monomials in nonnegative-coefficient polynomials (1). Consequently it is itself a polynomial in all ratios with nonnegative coefficients, stronger than nonnegative and coordinatewise nondecreasing. Strict monotonicity in every variable is not asserted (some ratios do not occur, and r_N fixed). Formula (5) includes repeated indices with exactly the distinct-permutation convention of S7, and the factorial \((k-1)!\) is required for true cumulants; e.g. pure death has \(\kappa_k=(k-1)!\sum t_i^k\).

## 2. Exact off-diagonal product criterion

For a family of chains, suppose \(F_i\) and \(r_i\) are uniformly bounded and all segment products obey
\[
\prod_{m=i}^{j-1}r_m\le B e^{-\gamma(j-i)},\qquad i<j,
\tag{6}
\]
with fixed positive \(B,\gamma\). For each fixed order \(k\), every term in (5) is at most \(C_k e^{-\gamma\,\operatorname{diam} I}\). Indeed an increasing step \(j_a<j_{a+1}\) in chronological indexing of a cyclic product contributes a constant but no decay, while a decreasing step \(j_a>j_{a+1}\) has the product bound (2); the total descending length around a closed cycle is at least \(\max I-\min I\). The factors \(F_i,1+r_i\) bounded, at most k! distinct permutations. Thus
\[
0\le w_I^k\le C_k e^{-\gamma(\max I-\min I)}.
\tag{7}
\]
Conversely if all order-two weights obey (7) with uniform constants including repeated indices, then for \(i<j\),
\[
w_{ij}^2=2(1+r_i)(1+r_j)F_i^2\prod_{m=i}^{j-1}r_m
\ge 2\prod_{m=i}^{j-1}r_m.
\tag{8}
\]
Hence (6) follows, and \(w_{ii}^2=(1+r_i)^2 F_i^2\) gives the required uniform diagonal bounds. In fact (6) itself implies those bounds: length-one segment gives \(r_i\le B\), and \(F_i\le1+B\sum_{h\ge1}e^{-\gamma h}\). Therefore (6) is necessary and sufficient for uniform exponential decay including diagonals in all fixed orders; it suffices to verify order 2. Uniform downward drift \(0\le r_i\le R<1\) clearly gives (6). More generally a bounded-product contraction across blocks works even with some local ratios above one.

The unqualified version for arbitrary ratios is false: take \(r_i=1\) for \(i<N\), \(r_N=0\); interior \(w_{1j}^2=8\) for \(1<j<N\), independent of separation. Even strictly subunit ratios without uniform gap need not decay exponentially: take \(r_i=i/(i+1)\) for \(i<N\). Then \(\prod_{m=1}^{j-1}r_m=1/j\), so \(w_{1j}^2\ge2/j\) violates every uniform exponential. This does not refute the intended uniform-downward-gap regime of the source's Gaussian analysis, where we prove the claim. It precisely distinguishes “arbitrary transition probabilities” from a uniform product bound.

## 3. Symmetric positive Green matrix and exact general subsequential law

A symmetric positive semidefinite matrix with the spectrum of \(G\) is
\[
A_{ij}=\sqrt{t_i t_j(1+r_i)(1+r_j)}\,
F_{\min(i,j)}\sqrt{\prod_{m=\min(i,j)}^{\max(i,j)-1}r_m}.
\tag{9}
\]
For positive births, the reversible diagonal similarity gives this as the symmetric matrix with entries \(\sqrt{G_{ij}G_{ji}}\). For zero births use continuity in all ratios, keeping \(r_N=0\). Alternatively directly
\[
A=\sum_{h=1}^N v_hv_h^\top,\quad
v_h(i)=1_{i\ge h}\sqrt{t_i(1+r_i)\prod_{m=h}^{i-1}r_m}.
\tag{10}
\]
This proves PSD and agrees with (9). Diagonal entries are \(t_i(1+r_i)F_i\); (3) implies positive eigenvalues \(a_{N,1}\ge a_{N,2}\ge\dots\) of \(A\), reciprocal to the killed generator eigenvalues.

Put \(s_N^2=\operatorname{Tr} A^2=\operatorname{Var}T\) and \(z_{N,j}=a_{N,j}/s_N\), extended by zeros. For arbitrary triangular arrays of such finite chains, the centered unit-variance law is
\[
(T-ET)/s_N\overset d=\sum_j z_{N,j}(E_j-1).
\tag{11}
\]
Every subsequence admits a further subsequence with coordinatewise nonincreasing limits \(z_j\ge0\) and \(\sum z_j^2\le1\). Along such a subsequence, (11) converges to
\[
\boxed{\sqrt{1-\sum_j z_j^2}\,Z+\sum_{j\ge1}z_j(E_j-1),}
\tag{12}
\]
where all variables independent and \(Z\) standard normal. The series converges in \(L^2\). Proof: first isolate first \(M\) terms, and for real fixed \(u\) expand the tail log characteristic factors
\[
\log E e^{iu z(E-1)}=-iuz-\log(1-iuz)=-u^2z^2/2+O_u(z^3)
\]
uniformly as \(z\to0\). Since sorted \(z_{N,M+1}\le1/\sqrt{M+1}\), the sum of errors is \(O_u((M+1)^{-1/2})\). Let \(N\to\infty\), then \(M\to\infty\); this gives the independent Gaussian tail variance in (12) and the fixed exponential series.

There is no disguised alternative way to obtain a Gaussian or centered rate-one exponential in (12). For any standardized array the fourth moments bounded and indeed moments of all orders uniformly bounded, since for real \(|u|\le1/2\) the log MGF satisfies \(-uz-\log(1-uz)\le C u^2 z^2\), and the products are bounded by \(e^{Cu^2}\). Thus standardized third cumulants converge whenever the laws converge, and are \(2\sum z_{N,j}^3\). Gaussian convergence iff \(z_{N,1}\to0\); centered Exp(1) convergence iff \(z_{N,1}\to1\), using \(\sum z_{N,j}^3\le z_{N,1}\), and conversely (12). This is a general exact spectral criterion, including sinks with arbitrary rates. We credit the elementary independent-exponential triangular-array mechanism, not claim it independently new.

## 4. Uniform downward drift: exact criterion in original waiting times

Assume \(0\le r_i\le R<1\) uniformly in N. Then \(1\le F_i\le(1-R)^{-1}\). From (9)
\[
A_{ii}\ge t_i,\qquad 0\le A_{ij}\le C_R\sqrt{t_i t_j}R^{|i-j|/2}.
\tag{13}
\]
The row-sum bound gives \(\max_i t_i\le \|A\|_{\rm op}\le C'_R\max_i t_i\). Also
\[
\sum_i t_i^2\le\|A\|_{\rm HS}^2
\le C_R^2\sum_{ij}t_i t_jR^{|i-j|}
\le C''_R\sum_i t_i^2,
\]
where \(2t_it_j\le t_i^2+t_j^2\) or convolution summability suffices. Thus from Section3
\[
\boxed{(T_N-ET_N)/\sqrt{\operatorname{Var}T_N}\Rightarrow N(0,1)
\quad\Longleftrightarrow\quad
\frac{\max_i t_{N,i}}{(\sum_i t_{N,i}^2)^{1/2}}\to0.}
\tag{14}
\]
This is both necessary and sufficient for arbitrary nonuniform triangular waiting profiles, not just the source's flatness sufficient condition. More generally the same proof holds under the contiguous product bound (6) and its consequent uniform diagonal visit bound. Since all standardized moments are uniformly bounded by the previous MGF, all centered standardized moments converge in the Gaussian regime. Trace bounds also give explicit order-\(k\) standardized cumulant upper bounds \( (k-1)!(C_R\max t/\sqrt{\sum t^2})^{k-2}\) for \(k\ge2\), up to choosing the operator constant as above.

## 5. Mixed power universality crossover

This resolves the source final question for mixed-power comparison under uniform downward drift and a mild local ratio limit. Fix \(0\le p<q\), arbitrary positive deterministic rate scale \(f_N\), and nonnegative \(\epsilon_N\), and take total rates
\[
b_{N,i}+d_{N,i}=f_N(i^p+\epsilon_N i^q),\quad 1\le i\le N.
\]
Assume \(r_{N,i}\le R<1\) and \(r_{N,i}\to r_i\) for each fixed \(i\) as \(N\to\infty\). The source's constant ratio near boundary is a special case. Let \(\epsilon_N\to\epsilon\in[0,\infty]\) (for arbitrary oscillating \(\epsilon_N\), apply subsequences). The deterministic rate scale is irrelevant for the standardized law. When \(\epsilon=\infty\), multiply the waiting vector by \(\epsilon_N f_N\); otherwise multiply by \(f_N\).

The limiting rescaled waiting profile is respectively
\[
t_i^*=
\begin{cases}
i^{-p},&\epsilon=0,\\
(i^p+\epsilon i^q)^{-1},&0<\epsilon<\infty,\\
i^{-q},&\epsilon=\infty.
\end{cases}
\tag{15}
\]
Define \(a=p\) for \(\epsilon=0\), and \(a=q\) for \(\epsilon>0\) including infinity. If \(a\le1/2\), the rescaled maximum waiting is uniformly bounded, while the sum of squares diverges: for any fixed M the first M squared rescaled entries tend to the partial sum of \(\sum(t_i^*)^2=\infty\). Therefore the law is Gaussian by (14). This includes \(\epsilon_N\to0,\ p=1/2,\ q>1/2\), regardless of the relative crossover scale \(N\epsilon_N^{1/(q-p)}\); no variance asymptotic is asserted here.

If \(a>1/2\), all rescaled entries obey \(t_{N,i}'\le C i^{-a}\) for all sufficiently large N and \(i\le N\): obvious for \(\epsilon=0\) with \(p>1/2\); for \(\epsilon>0\) use \(\epsilon_N\ge\epsilon/2\) or the infinity normalization. Extend matrices \(A_N'\) by zeros outside first N. Substitute limiting \(r_i,t_i^*\) into (9) to define \(A^*\) on \(\ell^2(\mathbb N)\). Pointwise convergence and squared-entry domination by \(C i^{-a}j^{-a}R^{|i-j|}\), summable by convolution or \(2i^{-a}j^{-a}\le i^{-2a}+j^{-2a}\), yield Hilbert–Schmidt convergence \(A_N'\to A^*\). The limit is PSD, compact, nonzero (positive diagonal). For completeness, sorted nonnegative eigenvalues of compact PSD HS operators converge in \(\ell^2\) under HS convergence, by Hoffman–Wielandt for finite approximations plus truncation of their compact spectra, or by coordinatewise minmax convergence and convergence of HS norms. Thus the law (11) converges in \(L^2\) via a common independent exponential sequence to
\[
\frac{\sum_j a_j^*(E_j-1)}{(\sum_j (a_j^*)^2)^{1/2}},
\tag{16}
\]
where the \(a_j^*\) are eigenvalues of the explicit infinite Green interpolation matrix \(A^*\). The limit is genuinely non-Gaussian, because \(a_1^*>0\) makes its standardized third cumulant strictly positive. It is not a centered single exponential either: for any finite M, the first M principal matrix is positive definite by (10), because its first M triangular column vectors have positive diagonal; hence \(A^*\) has infinitely many positive eigenvalues. The law has an explicitly convergent centered exponential series, with all cumulants \((k-1)!\operatorname{Tr}[(A^*)^k]/\|A^*\|_{\rm HS}^k\) for \(k\ge2\). Standardized moments converge by uniform MGF. For \(\epsilon\in(0,\infty)\) and \(q>1/2\), (16) is the exact mixed-power crossover law; as \(\epsilon\to0,\infty\) the same HS or Gaussian argument yields the endpoint classes. No claim of monotonic skew in the crossover parameter. Single-power cases, including the Gumbel p=1 constant-r law, were already treated in source; the present proof places their mixture and arbitrary local ratios in one exact interpolation theorem.

## 6. Broad one-sink exponential class

As a rigorous answer to the source's internal sink direction, suppose there are fixed \(\delta>0,M<\infty,\eta>0\), an index \(m_N\ge\eta N\), such that
\[
1+\delta\le r_i\le M \quad (i<m_N),\qquad
0\le r_i\le 1-\delta \quad (m_N\le i\le N),
\tag{17}
\]
and the waiting vector has polynomial global dynamic range \(\max t_i/\min t_i\le N^K\) for some fixed K. Overall time scale arbitrary. This is a uniform inward drift toward a macroscopic sink (upper reflecting endpoint is also allowed if \(m_N=N\)). Then \(z_{N,1}\to1\) exponentially up to polynomial factors, hence centered standardized absorption time converges to \(E-1\), all moments. Also \(T/ET\Rightarrow E\) because \(\operatorname{Tr}A/a_{N,1}\to1\). We prove a stronger approximate rank-one trace norm estimate.

Normalize by the minimal waiting so \(1\le t_i\le N^K\). Let \(P_i=\prod_{k=1}^{i-1}r_k\) for \(1\le i\le m=m_N\), so \(P_m\ge(1+\delta)^{m-1}\). For a cutoff \(h_0=\lfloor m/2\rfloor\), set \(z=v_1\) in (10). For \(h\le h_0\) the vector \(v_h=P_h^{-1/2} z\) on coordinates \(i\ge h\), zero earlier. Since \(z_i^2=t_i(1+r_i)P_i\) for \(i<h\le h_0\), and \(z_m^2=t_m(1+r_m)P_m\ge P_m\), the omitted relative squared mass is bounded by
\[
\frac{\sum_{i<h}z_i^2}{\|z\|_2^2}
\le N^{K+1}(1+M)(1+\delta)^{-(m-h_0)}=:e_N.
\tag{18}
\]
Thus \(\|v_h-P_h^{-1/2}z\|\le P_h^{-1/2}\|z\|\sqrt{e_N}\), and rank-one trace-norm difference is at most \(2P_h^{-1}\|z\|^2\sqrt{e_N}\) (expand outer product and use trace norm of rank-one = product of norms). Sum over \(h\le h_0\); \(\sum P_h^{-1}\le(1-(1+\delta)^{-1})^{-1}\). For \(h_0<h\le m\), the same proportionality on tail gives \(\|v_h\|^2\le P_h^{-1}\|z\|^2\); sum is exponentially small relative to \(\|z\|^2\). For \(h>m\), all later products \(\le(1-\delta)^{i-h}\), hence \(\|v_h\|^2\le2N^K/\delta\), so total \(O(N^{K+1})=o(\|z\|^2)\) exponentially since \(\|z\|^2\ge P_m\). If any ratio at/after the sink is zero, the same formulas continue literally (proportionality below sink uses \(P_h>0\)). Therefore
\[
\left\|A-\left(\sum_{h\le h_0}P_h^{-1}\right)zz^\top\right\|_1
=o(\|z\|^2)
\]
at the claimed exponential rate. The coefficient is at least 1. Trace and max eigenvalue both equal its rank-one eigenvalue up to \(o(\|z\|^2)\); all other positive eigenvalues' sum is negligible. Thus the eigenvalue criterion and elementary exponential-sum representation prove both normalized exponential limits. This is a substantial sufficient class under (17), not a necessity claim for every metastable or multiple-sink profile. Section3 provides an exact spectral iff criterion applicable regardless of such geometry.

## 7. Scope

All-order source conjecture resolved by the cyclic trace formula and the original visit polynomial. Uniform off-diagonal decay is characterized sharply and the literal arbitrary-ratio version fails; source uniform drift application fully justified. Exact criterion (14) generalizes flat waiting conditions in the source. Mixed-power crossover (15)–(16) covers all exponents \(0\le p<q\) and all limits of the mixing parameter under uniform downward drift/local ratio convergence. The one-sink class (17) answers an important precise subset, not all possible internal sinks; general spectral criterion given. No arbitrary non-birth–death Markov chain claim. Existing spectral representation, source single-power universality and explicit V formula credited; priority of the new synthesis/results provisional. No external edits.
