# Sharp probability ceilings for photons projected into a prescribed output bin

Blake Stone — 1 January 2027

## Abstract

For n independently prepared photons in distinct input spatial modes of a passive unitary, the probability that all n photons occupy a specified set of r output modes is bounded by
\[
\min\{2^{-(n-t)},[p\Gamma(1+1/p)^p]^n\},
\qquad t=\sum_i H_{ii},\quad p=t/n,
\]
where H is the spatial Gram matrix after projection onto the bin and p>0 (if p=0 the probability is zero). The bound is uniform over the internal pure states, including arbitrary partial distinguishability, and t≤r. The stronger individual-diagonal gamma product ceiling is also available. We prove its equality cases and those of the mean-trace gamma bound, and deduce exact maximum bin probability and the complete maximizing geometry when r≥⌈n/2⌉ or r divides n. The former maximum is 2^{-(n-r)} for r≤n, and the latter is [(n/r)!/(n/r)^{n/r}]^r. For r>n it is 1. The one-mode value is classical. For other r the two explicit bounds need not be sharp; a balanced block construction provides a lower bound and the gamma ceiling is strict when r does not divide n. The argument concerns mathematical probabilities only and makes no claim of general monotonicity with respect to internal distinguishability.

## 1. Exact model and statement

Let M≥n and let U be an M-by-M unitary matrix. Select n distinct columns (the occupied input modes) and a set K of r rows (the output bin), 1≤r≤M. Denote the corresponding submatrix by B, and write b_i for its columns. Let χ_i be unit vectors in an arbitrary internal Hilbert space; the photons are prepared independently in these pure internal states. Write H=B*B and X=(〈χ_i,χ_j〉). Set A=H∘X, where ∘ is entrywise multiplication.

Then the probability of finding all n photons in the output bin, with no restriction on their occupations within that bin or their internal states, is

\[
P_K=\operatorname{per} A.                                               \tag{1}
\]

This is the standard generalized bunching expression, e.g. [1, §III, (12)–(18)]. For clarity, in first quantization let S be the orthogonal symmetrizing projection on the n-fold tensor product of spatial and internal one-particle spaces. The initial symmetrized product of the n occupied orthogonal spatial columns with their internal vectors is normalized by the factor √(n!). Applying the unitary, then projecting every spatial component to K (an operator commuting with S), gives √(n!) S⊗_i(b_i⊗χ_i). Its squared norm is n!〈⊗_i(b_i⊗χ_i), S⊗_i(b_i⊗χ_i)〉, exactly (1) by expanding S=(1/n!)∑_σ U_σ. This formula does not hold without appropriate modification for an arbitrary entangled internal input; that is not our model.

The Schur product theorem gives

\[
0\preceq H\preceq I_n,\quad \operatorname{rank}H\le r,\quad
0\preceq A,\quad I-A=(I-H)\circ X\succeq0,\quad
\operatorname{tr}A=\operatorname{tr}H=t\le \min(r,n).                     \tag{2}
\]

In particular A need not have rank at most r. The proof uses its trace, not an erroneous rank restriction on A.

Write J_k for the k-by-k all-ones matrix and set f(p)=pΓ(1+1/p)^p for 0<p≤1, extended continuously by f(0)=e^{-1}. We prove:

**Theorem 1 (trace ceiling and equality).** For every model above,

\[
P_K\le \min \left\{2^{-(n-t)},f(t/n)^n\right\}.                           \tag{3}
\]

In addition \(P_K\le\prod_i f(H_{ii})\). Equality in this product ceiling holds precisely for phase-conjugated permuted direct sums of arbitrary blocks \(J_m/m\), with the same geometric conditions below. For t>0 equality in the first ceiling holds precisely when, up to simultaneous permutation and diagonal-unitary conjugation, A is a direct sum of singleton I_1 blocks and J_2/2 blocks. Equality in the second holds precisely when there is a positive integer k dividing n, t=n/k, and A is, up to those operations, a direct sum of n/k copies of J_k/k. In each equality case the spatial vectors in a block are collinear with squared norm equal to the reciprocal of the block size, the spatial lines of distinct blocks are orthogonal, and all internal vectors in each block are collinear. These geometric conditions are also sufficient. If t=0, P_K=0.

**Theorem 2 (exact rank-budget extrema).** Fix n,r,M with M≥max(n,r). Let Q(n,r;M) be the supremum of P_K over the above unitary and independent pure internal states, for any fixed bin cardinality r and any fixed n distinct occupied inputs. Then

\[
Q(n,r;M)=
\begin{cases}
1,&r\ge n,\\
2^{-(n-r)},&\lceil n/2\rceil\le r\le n,\\
(k!/k^k)^r,&r\mid n,\ k=n/r.
\end{cases}                                                           \tag{4}
\]

The formulas agree in any overlapping cases. In the range ceil(n/2)≤r≤n, every maximizer decomposes the occupied inputs into n−r pairs and 2r−n singletons, with spatial and internal conditions from Theorem 1. In the divisible range every maximizer decomposes them into r groups of size k, with those conditions. For r≥n every maximizer has H=I_n (there is no restriction on the internal Gram matrix). All these possibilities are attained.

For 1≤r≤n, put q=⌊n/r⌋ and a=n−rq. In every case we also have

\[
(q!/q^q)^{r-a}((q+1)!/(q+1)^{q+1})^a
\le Q(n,r;M)\le
\min\{2^{-(n-r)},f(r/n)^n\}.                                             \tag{5}
\]

If r does not divide n, the second upper bound in (5), meaning f(r/n)^n, is strict. We do not assert that the balanced-block lower bound is optimal outside the ranges (4).

## 2. The permanent estimates and an equality refinement

The sharp trace-deficit theorem of [2, §1, Theorem] says that every complex Hermitian contraction 0≤A≤I_n satisfies

\[
\operatorname{per}A\le2^{-\operatorname{tr}(I-A)},
\]
with equality exactly the direct sums of I_1 and J_2/2 up to phase and permutation. This theorem is imported, not reproved here. Combined with (2) it gives the first part of (3).

The gamma estimate was used in [2, §7, (22)]. We recall the Gaussian proof and establish the full equality classification, which will be useful below. For positive diagonal entries p_i=A_{ii}, write A as the Gram matrix of √p_i v_i with v_i unit vectors in C^d. Let V be the matrix with these columns, so VV*≤I_d. For a standard complex Gaussian Z (density π^{-d}e^{-||z||²}), complex Gaussian Wick expansion gives

\[
\operatorname{per}A=(\prod_i p_i)\,\mathbf E\prod_i |\langle v_i,Z\rangle|^2.       \tag{6}
\]

If any diagonal entry is zero, the corresponding row and column are zero by positive semidefiniteness, and the permanent is zero. Thus in any positive equality case all p_i>0.

Identify the complex space with a real Euclidean space and use standard *real* Gaussians W in R^{2d}; L_i:R^{2d}→R^2 maps W to the real and imaginary parts of the unit functional v_i*W. Thus L_i L_i^T=I_2 and ∑ p_i L_i^T L_i≤I_{2d}. To obtain (6) use |\langle v_i,Z\rangle|^2=||L_i W||²/2. The geometric Gaussian Brascamp–Lieb inequality with these contractions is

\[
\mathbf E\prod_i F_i(L_i W)^{p_i}
\le\prod_i(\mathbf E F_i(W_2))^{p_i}.                                    \tag{7}
\]

Apply it with F_i(y)=(||y||²/2)^{1/p_i}. Then (6)–(7) give

\[
\operatorname{per}A\le\prod_i p_i\,\Gamma(1+1/p_i)^{p_i}
=\prod_i f(p_i).                                                        \tag{8}
\]

This calculation does not require that A be a projection. Singular A causes no obstacle to (6)–(7).

We include the elementary strict concavity and monotonicity facts. For x=1/p,
\[
\frac{d^2}{dp^2}\log f(p)=x^2(x\psi'(1+x)-1)<0,
\]
since \(\psi'(1+x)=\sum_{j=1}^\infty (x+j)^{-2}<\int_0^\infty(x+y)^{-2}\,dy=1/x\). Jensen applied to (8) proves the second ceiling in (3); equality forces every p_i=p. Moreover
\[
\frac{d}{dp}\log f(p)=x+\log\Gamma(1+x)-x\psi(1+x).
\]
As a function of x, this has derivative 1−xψ'(1+x)>0, and at x=1 its value is Euler's constant γ_E>0. Therefore f increases strictly on (0,1]. By Stirling's formula f(p) tends to e^{-1} as p decreases to zero. At p=0 the exact probability is instead 0, since A is zero.

### 2.1. Equality in the gamma ceiling

We analyze equality already in the stronger individual-diagonal estimate (8). Every p_i is positive, since a zero diagonal makes the permanent zero while each f(p_i) is positive, with the continuous extension at zero. We give an explicit equality analysis of (7) for F_i(y)=(||y||²/2)^{1/p_i}; no general classification of Gaussian BL extremizers is needed.

Let P_s be the standard Ornstein–Uhlenbeck semigroup, P_s F_i(y)=E F_i(e^{-s}y+√(1−e^{-2s})W_2). Put
\[
D_s(z)=\prod_i(P_s F_i(L_i z))^{p_i},\quad
g_{i,s}(z)=\sqrt{p_i}\,\nabla\log P_sF_i(L_i z).
\]
Let T:z↦(√p_i L_i z)_i, a contraction. Differentiating E D_s and integrating the real OU generator by parts gives

\[
\frac{d}{ds}\mathbf E D_s(W)=\mathbf E\left[D_s(W)
  \big(\|g_s(W)\|^2-\|T^*g_s(W)\|^2\big)\right]\ge0.                          \tag{9}
\]
Indeed the generator identity on products yields ∂_s log D_s = L log D_s +∑_i p_i||∇log P_s F_i(L_i z)||², while L D_s=D_s(L log D_s+||∇ log D_s||²) and ∇ log D_s=T*g_s.

For rigor, on any closed positive s-interval, P_sF_i is smooth, uniformly positive and of polynomial growth, as are its first and second derivatives. Uniform positivity follows, for example, since F_i(y)=2^{-1/p_i}||y||^{2/p_i} is convex and even, and Gaussian averaging preserves both, so its minimum is at 0. Polynomial growth and bounded below permit differentiation and Gaussian integration by parts in (9). At s↓0 the integrals converge by dominated convergence using uniform polynomial growth. At s→∞ they converge to ∏_i(E F_i(W_2))^{p_i} by the same argument. Thus (9) proves (7) for these functions. It also proves, if the two endpoints are equal, that for each s>0 and every z

\[
TT^*g_s(z)=g_s(z),                                                      \tag{10}
\]
because the integrand of (9) is continuous nonnegative, D_s>0, and the Gaussian measure has full support. The contraction property means I−TT* is PSD.

On the complement of the finitely many kernels of L_i, take s↓0 in (10). Convergence of P_sF_i and its gradient follows from the convolution formula and the locally smooth power function F_i (globally C¹ for p_i≤1, with polynomially bounded gradient). Hence

\[
g_i(z) = \frac{2}{\sqrt{p_i}}\frac{L_i z}{\|L_i z\|^2},
\qquad TT^*g(z)=g(z).                                                   \tag{11}
\]

Partition the v_i into groups of equal complex lines. Rephase them within each group so that all the v_i there are identical; this preserves the frame inequality, the permanent, and the radial functions in (7), and leaves the equality reasoning valid. Fix a group C of cardinality m with common map L_C. There exists z_0∈ker L_C but outside the kernels of all other groups: distinct complex hyperplanes have proper intersections, and finitely many proper linear subspaces cannot cover a vector space over C. If there are no other groups, one may take z_0=0. In particular this also deals with d=1, where there is only one line.

Choose w with L_C w≠0 and put z=z_0+εw. For all small nonzero ε the other groups' components g_j stay bounded, while the g_i in C have a common singular vector h(z)=L_Cz/||L_Cz||² times 2/√p_i. The i-th block of (11), using (TT*)_{ij}=√(p_i p_j)L_i L_j^T and L_C L_C^T=I_2, is

\[
(1-mp_i)\,g_i(z)=\sum_{j\notin C}\sqrt{p_i p_j}\, L_iL_j^Tg_j(z).
\]
Multiplication by ε and the limit ε→0 give mp_i=1 for every i∈C.

The same argument applies to every group: each group of size m has p_i=1/m on that group. Returning to the complex frame inequality,
\[
\sum_g v_gv_g^*\le I_d
\]
where each v_g is a representative of a group (since each group of size m has mp_i=1). Evaluating on v_g shows ∑_{h≠g}|〈v_h,v_g〉|²=0, so the distinct lines are orthogonal. Consequently A is a phase-conjugated permuted direct sum of J_m/m with possibly unequal block sizes. Conversely for such a block of size m the permanent is m!/m^m=f(1/m)^m, as Γ(1+m)=m!; multiplying proves equality in (8). In the mean-trace ceiling, strict Jensen additionally forces all p_i=p, so every group has the same integer size k=1/p dividing n. This completes both gamma equality classifications without appealing to a possibly nonunique abstract BL optimizer.

### 2.2. Translating equality to the physical Gram factors

In either nonzero equality case, let C be a block with size m∈{1,2} for the first ceiling, or arbitrary m for the individual-diagonal gamma ceiling (m=k for its mean-trace specialization). Its diagonal entries are 1/m, and for any i,j in it |A_{ij}|=1/m. By (2), H has the same diagonal. Cauchy–Schwarz yields |H_{ij}|≤1/m and |X_{ij}|≤1, so |H_{ij}X_{ij}|=1/m forces equality in both. Hence b_i=phase×w_C/√m with w_C unit, and the internal states χ_i are proportional within each nonsingleton group. For a singleton these conditions are vacuous except its spatial norm is 1.

Because BB*≤I_r, summing b_i b_i* over all inputs gives
\[
\sum_C w_Cw_C^*\le I_r.
\]
Evaluating on each w_C forces distinct block lines orthogonal. This conclusion is stronger than mere vanishing of H∘X between blocks: it shows the vanishing must already occur in H. Conversely, these geometric conditions produce exactly the claimed A blocks, regardless of internal overlaps between distinct groups. This proves the equality cases of Theorem 1.

## 3. Exact optimization with fixed output-bin size

If r≥n, (2) and the trace ceiling imply P_K≤1, with equality only if t=n, then H=I_n. Conversely this Gram matrix puts every occupied spatial input within K and gives P_K=1 for any internal states.

Suppose ceil(n/2)≤r≤n; then (3) and t≤r yield P_K≤2^{-(n-r)}, with equality only if t=r and A has the singleton/pair structure. Writing the number of pairs as d gives t=n−d, so d=n−r and the number of singletons is 2r−n. Such a decomposition exists in exactly this range. Each group defines one orthogonal output line, occupied input vectors having equal projection of magnitude 1/√m onto it. For every group take all internal χ_i identical inside that group; their relations between groups do not matter. The resulting H=⊕J_m/m is a rank-r projection on C^n. To realize it mathematically, choose B to have these normalized group indicator vectors as its r orthonormal rows in C^n, extend them to an orthonormal basis of C^n, and embed into C^M, with a permutation to place the selected rows and columns where desired. This is an abstract unitary completion; no implementation assumptions are needed. It gives permanent product 1/2 per pair, hence equality.

Suppose r divides n and r≤n. Strict monotonicity of f gives
P_K≤f(t/n)^n≤f(r/n)^n, with equality only if t=r and the gamma blocks are equal groups of size k=n/r. Their number is r, and the same unitary completion attains (k!/k^k)^r. This includes the already known r=1 value [3].

For arbitrary r≤n take r−a groups of size q and a groups of size q+1, with q,a as in (5); the same construction proves its lower bound. The two upper bounds follow from (3) and monotonicity. If r does not divide n, equality at the gamma ceiling requires t=r and 1/p=n/r integer, impossible. Strictness for the supremum follows from compactness, not just nonattainment by one chosen U: the space of M×M unitaries is compact, and X ranges over the compact set of n×n PSD correlation matrices. Every such X is realized by n unit vectors in C^n, which is an allowed internal space. The objective (1) is continuous. This also proves that the suprema in Theorem 2 are genuine maxima.

## 4. Scope and prior

These are global bounds over all permitted unitary matrices and independent pure internal vectors under a bin-size or transmission-trace constraint. They do not assert that, for a fixed U and K, complete internal indistinguishability maximizes P_K. The latter is known false in general even for separable inputs, as discussed by [1, §II–III]; (1) is exactly the standard setting of these anomalous-bunching examples. A universal ceiling on all such choices is logically compatible with those examples.

The sharp log-two theorem and gamma estimate are supplied by [2]. Our additional mathematical steps are the equality classification for the individual and mean-trace gamma estimates and the resulting simultaneous spatial/internal maximizing geometry and rank-budget extrema. The classical single-mode case (n!/n^n) is explicitly credited [3], and independent pure input and generalized bunching definitions are credited [1]. The high-r and divisible-r formulas follow from combining the permanent results with the trace constraint; they are not asserted as an independent proof of the original matrix theorem. General nondivisor exact optimization is left open here.

[1] L. Pioge, L. Novo, N. J. Cerf, *A unified framework for anomalous boson bunching*, arXiv:2607.19499v1 (21 July 2026), especially §III, equations (12)–(18), and §II–III discussion of the fixed-interferometer counterexamples. https://arxiv.org/html/2607.19499v1

[2] B. Stone, *The exact trace-deficit inequality for PSD permanents*, 1 Jan 2027, §1 Theorem and §7. Immutable manuscript: https://github.com/blakestone-x/math/blob/de86b46f233644ab9cdebd3972e7bd38aad6187f/Linear-Algebra/EbrahimnejadNagdaOveisGharan-Kripner-PermanentTraceDeficit-ExactLogTwoConstant-EqualityClassification-MI54-20270101/paper.md . The sharp bound strengthens the Ebrahimnejad–Nagda–Oveis Gharan trace-deficit result, with attribution therein. The underlying Gaussian BL method is classical.

[3] M.-H. Yung, X. Gao, J. Huh, *Universal bound on sampling bosons in linear optics and its computational implications*, National Science Review 6 (2019), 719–729, https://pmc.ncbi.nlm.nih.gov/articles/PMC8291458/ . The paper explicitly treats the n!/n^n single-mode bound for distinct inputs. The generalized bunching literature also credits older full-bunching formulas.

Current targeted rank/output-bin trace/permanent and explicit mode-budget formula searches returned the generalized-bunching and fixed-interferometer distinctions in [1], the classical single-mode value in [3], and unrelated PSD projection lower bounds. A fresh raw WRS catalogue check (14,045 records) and AIRR catalogue check (5,212 records plus latest titles) found only adjacent anomalous-bunching and Fourier allocation work, not an exact mode-budget extremum. Two independent mathematical cold reconstructions of the final proof passed, including the individual-diagonal OU equality pole, frame saturation, spatial/internal factor geometry, and the exact rank-budget maxima. These are scoped prior and internal proof checks, not external referee review.
