# Two-scale critical rank law for bipartite sandpiles with unbiased mod-two entries

Internally audited theorem, 28 December 2026; two independent cold mathematical/source reviews and director reconstruction passed. Same source program as the Singhal distributional completion, but mathematically separate critical-aspect rank refinement. Koplewitz's first-order threshold and critical scale are direct prior, not a new discovery. We derive the exact O(1) correction in the full square-root window, all its moments, and exact subcritical affine-binomial approximation for unbiased residues only. No claim about higher powers of 2 or biased edge law.

## 1. Source, exact model and statements

Shaked Koplewitz, Sandpile groups of random bipartite graphs, direct https://arxiv.org/pdf/1705.07519 (v1, 21 May 2017), Theorem1 and Theorem7. In the random bipartite Bernoulli(q) graph, parts n and floor(αn), fixed 0<q,α<1, Theorem7 shows the p-rank is within uniformly small random distance, in the paper's exponentially controlled sense, of (Bin(n,1/p)−αn)_+. Theorem1 gives expected rank (1/p−α)n+O(1) below the threshold, O(1) above, and sqrt((1/p)(1−1/p)n/(2π))+O(1) at equality. These leading laws and the positive-part binomial idea are prior. The source notes no precise bounded correction and discusses numerical evidence. Deepesh Singhal https://arxiv.org/html/2607.10056 (v1, July 2026) establishes full rank law above α=1/p and provides the exact mod-two rank parity in Proposition7.2. The companion p=2 full group proof (private candidate, not needed herein) applies only fixed α>1/2. This note fills the bounded correction at the moving threshold for unbiased residues.

Take independent cross-edge entries A_{ij} over Z_2 with uniform reduction modulo 2; any fixed common law with this property is allowed, including Haar and graph Bernoulli(1/2). Let L be the bipartite Laplacian with diagonal negative row/column sums, and X_n=Z_{n+m}/im L, where Z_N is the coordinate-sum-zero submodule. Write R_n=dim_F2(X_n/2X_n), and Z_n (capital scalar, not module) for number of left rows of A whose sum is zero mod 2. Then Z_n~Bin(n,1/2) exactly. Graph version agrees on connected graphs, probability tending to one exponentially in n for m/n bounded below. We work in the mod-two model and do not assume that the p-adic group is finite.

For any sequence m=m_n with (m−n/2)/sqrt n→h∈R, let
\[
D_n=R_n-(Z_n-m)_+,\qquad
S_n=(Z_n-n/2)/\sqrt n.
\]
Let S∼N(0,1/4). Let J be the probability law
\[
\Pr(J=k)=\frac{c}{2}\frac{2^{-k(k-1)/2}}{\prod_{i=1}^k(1-2^{-i})},\quad k=0,1,\ldots,
\qquad c=\prod_{\ell\ge1}(1-2^{-(2\ell-1)}).
\]
This is the equally mixed limiting nullity law of even/odd uniform alternating matrices. Take J independent of S. Then
\[
(S_n,R_n/\sqrt n,D_n)\Rightarrow
\left(S,(S-h)_+,\ {\bf1}_{S>h}+{\bf1}_{S<h}J\right). \tag{A}
\]
For every fixed positive real q the moments of D_n converge to the corresponding mixture moments, and the scaled R_n moments converge to those of (S−h)_+. Joint mixed polynomial moments also converge. Thus the exact expectation correction, using the binomial rather than replacing its truncated mean by a less accurate Gaussian approximation, is
\[
\mathbb E R_n=\mathbb E(Z_n-m)_+ +[1-\Phi(2h)]+\Phi(2h)\,\mathbb E J+o(1). \tag{B}
\]
For each fixed k≥0 the unscaled rank mass obeys
\[
\Pr(R_n=k)\longrightarrow\Phi(2h)\Pr(J=k). \tag{C}
\]
The remaining mass escapes to order sqrt n. In particular the limiting probability that the 2-primary group has rank ≤1 equals \(\Phi(2h)\Pr(J≤1)\); this is only about the 2-primary group, not the full group's cyclicity.

For fixed m/n→α∈(0,1/2), R_n=Z_n−m+1 with probability 1−O(e^{-c_α n}), and consequently the rank law approaches in total variation the affine binomial Z_n−m+1 (naturally integer-valued, negative values on an exponentially small event). Centered/scaled rank has ordinary binomial Gaussian limit and all fixed moments at that scale. This exact bounded correction and TV approximation sharpen Koplewitz's O(1) distance statement.

## 2. Exact deterministic rank reduction

All matrices in this proof are over F_2. Write z=Z_n, o=n−z, and reorder left rows so that odd rows C (o by m) precede even rows B (z by m). Their sums satisfy C1=1_o, B1=0. Let c=A^T1_n be the right column-sum vector. The full Laplacian reduction is
\[
\bar L=\begin{pmatrix} I_o&0&C\\0&0&B\\C^\top&B^\top&\operatorname{diag}(c)\end{pmatrix}.
\]
Schur elimination by the invertible identity block gives rank(\bar L)=o+rank M with
\[
M=\begin{pmatrix}0&B\\B^\top&T\end{pmatrix},\quad
T=\operatorname{diag}(B^\top1_z)+\sum_{i=1}^o(\operatorname{diag}(C_i)+C_i^\top C_i).
\]
Here C_i is a row; subtraction equals addition. Put q_B=rank B, K=ker B⊂F_2^m, which contains the nonzero vector 1. Kernel equations are By=0 and B^Tx+Ty=0. The second is solvable precisely when Ty∈im B^T=K^\perp, i.e. y belongs to the radical of the bilinear restriction T|K. For each such y the solution x has z−q_B free dimensions. Thus corank M=z−q_B+nullity(T|K).

For any y∈K, the diagonal of T is B^T1_z, because the C terms have zero diagonal. In characteristic two, y^TTy=diag(T)·y=1_z^TBy=0, so T restricted to K is alternating. Also T1=B^T1_z because every odd row satisfies C_i1=1, hence 1 lies in the radical of T|K. Thus it descends to an alternating bilinear form on W=K/<1>, dimension d=m−1−q_B. If N(T_W) denotes its nullity, then nullity(T|K)=1+N(T_W). The split coordinate-sum map ensures R_n=corank(\bar L)−1, exactly (same relation as Singhal). Consequently
\[
R_n=z-q_B+N(T_W)
=(z-m+1)_++\ell+N(T_W),
\quad \ell=\min(z,m-1)-q_B\ge0,\quad
d=(m-1-z)_++\ell. \tag{1}
\]
This identity is unconditional and includes exactly z=m−1 and z=m cases. In particular D_n≥0. On z≥m−1 and ℓ=0, d=0, no residual nullity, giving exact affine formula R_n=z−m+1.

## 3. Conditional random residual form: Fourier mixing

Condition on the entire vector of left row sums (not just z). Since A mod2 has independent uniform entries, the B rows are then independent uniform elements of the even hyperplane 1^\perp, the C rows are independent uniform elements of the odd affine hyperplane, and the two blocks independent. Any linear isomorphism of the even hyperplane with F_2^{m−1} identifies B as an ordinary uniform z by (m−1) matrix with unchanged row rank. Conditional on B as well, K and W are deterministic, and C rows retain independent uniform odd-hyperplane laws.

Fix a basis w_1,...,w_d of W and arbitrary representative vectors v_i∈K. The coordinate vector of a single odd row a in alternating matrix space, in off-diagonal entries i<j of its contribution to T_W, is
\[
a\mapsto ((a\cdot v_i)(a\cdot v_j)+\sum_s a_s(v_i)_s(v_j)_s)_{i<j}.
\]
It is well-defined because each odd-row contribution has 1 in its radical, as observed above. Its other fixed B contribution is a deterministic alternating form on W. A nonzero additive Fourier character of alternating matrix space is indexed by coefficients c_{ij}∈F_2 for i<j not all zero, with associated symmetric alternating coefficient matrix Γ (off-diagonal c_{ij}, zero diagonal). The Fourier exponent of the one-row contribution is a quadratic polynomial plus a linear polynomial in a; its quadratic term is Σ_{i<j}c_{ij}(a·v_i)(a·v_j). On the even hyperplane H=1^\perp parameterizing the odd affine hyperplane a_0+H, the linear map u↦(u·v_i)_{i=1}^d is surjective: a linear dependence of these functionals on H would say the matching combination of v_i belongs to H^\perp=<1>, contrary to basis independence in W. The polar bilinear form of the quadratic has rank rank Γ=2j≥2 on H, since it is the pullback of Γ under this surjection. (Translation by a_0 changes only lower order terms.)

For a quadratic function f over an F_2-vector space with polar rank 2j, its uniform Fourier bias satisfies |E(-1)^f|≤2^{-j}. Indeed square the mean, make difference variable h between two inputs, and sum over the remaining input: contribution zero unless h is in the polar radical. Its fraction is 2^{-2j}; absolute squared mean bounded accordingly. This argument allows arbitrary linear and constant terms. Independence of odd rows therefore bounds every nontrivial character of T_W in absolute value by 2^{-o} (or 2^{-jo}). Translation by the deterministic B form does not affect moduli.

Plancherel and Cauchy yield
\[
d_{TV}(\mathcal L(T_W\mid B,\text{row sums}),\mathrm{UnifAlt}_d)
\le\tfrac12 \left(\sum_{0\ne\Gamma}|\widehat\mu(\Gamma)|^2\right)^{1/2}.
\]
For needed range d=o(n), o∼n/2, use rank-sensitive counting, not crude 2^{d^2/2} times 2^{-2o}. Number of rank-2j alternating coefficient matrices ≤C_0 2^{2jd}: choose their radical of codimension 2j, at most Gaussian binomial ≤C_0 2^{2j(d-2j)} by its finite product; choose a form on 2j-dimensional quotient in at most 2^{j(2j−1)} ways, product bounded by stated value, with C_0 universal. Hence TV ≤(1/2)(C_0 Σ_{j≥1} 2^{−2j(o-d)})^{1/2}, exponentially small uniformly whenever o−d≥c n. In the critical regime on typical z and ℓ this applies. Notably a large d^2 is harmless due to rank-sensitive Fourier counting. For the special d=0 uniformity is exact.

## 4. Uniform tail bounds

Given row sums, B is ordinary uniform z by a=m−1 matrix in even-hyperplane coordinates. Its defect ℓ=min(z,a)−rank B has for each integer l≥1
\[
P(\ell\ge l\mid\text{row sums})\le C_0\,2^{-l(|z-a|+l)}. \tag{2}
\]
If z≤a use a fixed l-dimensional relation subspace among z rows, probability all l relations vanish 2^{-la}; number subspaces ≤C_0 2^{l(z-l)}. If a≤z apply the transpose. For l exceeding the smaller dimension the event is empty. Gaussian binomial bound follows immediately from product formula and universal positive ∏(1−2^{-i}).

For U uniform alternating d×d let N_d=nullity U. For k≤d each fixed k-dimensional subspace radical imposes k(d−k)+k(k−1)/2 independent alternating entries zero, so union bound over subspaces (conjugacy under GL preserves uniformity) gives
\[
P(N_d\ge k)\le C_0\,2^{-k(k-1)/2}. \tag{3}
\]
For k>d impossible. This also proves all positive moments uniformly bounded over dimensions.

In the critical window let good event z within n^{2/3} of n/2 and ℓ≤n^{1/3}. Binomial Hoeffding and (2) show its complement stretched exponentially small. The window assumption and (1) give d=O(n^{2/3}) and o∼n/2 uniformly there, hence Section3 TV error e^{-c n} uniformly on this event. We may couple the nullity to N_d on this event with failure at most e^{-cn}. On complement all ranks and defects bounded by O(n), so every fixed polynomial moment times the failure probability is o(1). Formula D_n=(z-m+1)_+−(z-m)_++ℓ+N(T_W), difference term 0 or1. Equations (2),(3) consequently yield uniform bounds on every fixed positive moment of D_n along the critical sequence. This supplies uniform integrability for every such moment; Hölder plus binomial subgaussian tails similarly for joint products with S_n. In the fixed subcritical regime z>a by linear gap except on e^{-cn} probability by Hoeffding, and (2) makes ℓ=0 on that same scale, proving the exact affine approximation.

## 5. Alternating-nullity law and joint limits

For uniform alternating d×d over F_2, N_d=k requires k≡d mod2. For such k choose the radical subspace, then a nonsingular alternating form on quotient of even size d−k. The Gauss binomial and nonsingular fraction give
\[
P(N_d=k)=2^{-d(d-1)/2}\binom{d}{k}_2
2^{(d-k)(d-k-1)/2}\prod_{i=1}^{(d-k)/2}(1-2^{-(2i-1)}).
\]
For completeness the fraction at even size 2s follows by dividing |GL(2s,2)| by the symplectic group size |Sp(2s,2)|=2^{s^2}∏_{i=1}^s(2^{2i}−1) and then by number 2^{s(2s−1)} of alternating forms. The symplectic group size follows by selecting a symplectic basis recursively (first nonzero vector 2^{2s}−1 choices, partner with pairing1 has 2^{2s−1} choices, then basis of orthogonal complement). GL transitivity on nonsingular alternating forms follows by the same basis construction. The formula including d=0 is valid. For each fixed k along d→∞ of fixed parity b, finite product asymptotics yield limiting mass 1_{k≡b} c 2^{-k(k−1)/2}/∏_{i=1}^k(1−2^{-i}), as exponent calculation k(d−k)+(d−k)(d−k−1)/2−d(d−1)/2=−k(k−1)/2. Tightness by (3) implies these fixed-parity limits sum to one and full TV convergence, all positive moments by (3). Equal mixing gives J as stated. This agrees with the prior above-threshold rank laws of FKS-Warnaar and Singhal, but here is used in the critical window conditional on realized surplus.

CLT S_n⇒S with nonzero continuous Gaussian density. In particular |z−m|→∞ in probability: for any diverging L_n=o(sqrt n), P(|z−m|≤L_n)→0 by standard binomial local bound or continuous CLT. Equation (2) therefore gives ℓ→0 in probability. On z>m outside this vanishing window, D_n=1 exactly whp. On z<m outside the window, D_n has the residual uniform alternating-nullity law N_{m-1-z} up to vanishing joint TV errors (ℓ=0, Sections3,4), with dimension tending to infinity in probability on each subsequence of this branch of positive probability.

The parity of m−1−z is asymptotically fair jointly with S_n. Indeed for any interval I of normalized S_n values, parity difference is the absolute value of an alternating sum of consecutive binomial atom probabilities. These probabilities are unimodal, their maximum O(n^{-1/2}); split at the mode and use alternating-series bound to get ≤2 max mass. Restrict also to z<m, which merely changes interval endpoints. Thus each parity and the negative branch jointly have limiting S subprobability one half the corresponding Gaussian subprobability. Approximate bounded continuous functions by interval steps on compact sets, tails tight, to get joint weak convergence with fair independent parity. Conditional uniform nullity limits in each parity from the preceding formula, uniform over all sufficiently large d of that parity by convergence, yield on the negative branch the mixture J independent of S. On positive branch D_n→1. Boundary S=h has probability zero. Finally R_n/sqrt n=(S_n−(m−n/2)/sqrt n)_+ +D_n/sqrt n, with second term o_P(1). This proves (A) by joint convergence; Section4 bounds give all moments and (B). For (C), on z<m the rank equals D_n and the joint subprobability limit yields exact atom probabilities there (integer-valued). On positive branch, for fixed k, R_n≥z−m (from (1)); the event z≥m and z−m≤k has probability O((k+1)/sqrt n). Hence its contribution vanishes. Fixed subcritical Gaussian/all moments follow from affine binomial equality except exponentially small probability, with both quantities O(n). All arguments concern only the rank and unbiased entries; no higher torsion inference.

## 6. Priority and independent audit

Direct Koplewitz arXiv1705.07519v1 Theorem7 gives leading positive-binomial law, credited explicitly. Source page1 lines24–52 expected-rank theorem and O(1) constants, p5 lines228–255 distributional comparison. Singhal v1 above-threshold exact rank and parity prior. Conventional fresh queries for 'random bipartite sandpile rank critical window 1/2' returned those exact primary papers, FKS-Warnaar and directed analogue, no precise critical bounded-correction alternating mechanism. Same-program prior gates for Singhal 2607.10056 and FKS-Warnaar 2607.08607 direct WRS, Diderot and internal repo were negative earlier this turn; Koplewitz-specific direct WRS full-text (13,837 versions/100,595 pages) and Diderot (330 papers) source-ID/critical-rank searches found no matching theorem; priority provisional. This is not a solution of a first-order threshold conjecture or a full Sylow group law at α=1/2. Suggested independent checks: rank of Schur form over F2, polar-rank bias conditional on B and all row sums, count rank Fourier modes and bound corrected moments. Two independent cold audits and director reconstruction passed. One auditor independently checked the Schur rank identity for all 74,954 binary matrices of sizes n,m=1..4. External review and priority remain provisional.
