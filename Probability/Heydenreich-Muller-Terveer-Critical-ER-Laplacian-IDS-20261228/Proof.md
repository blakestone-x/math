# Critical Erdős–Rényi graph Laplacian: exact linear spectral law and coefficient 1/6

Independent internal mathematical audits passed; external priority provisional. For the limiting expected empirical spectrum of the standard unnormalised graph Laplacian of G(N,1/N), we prove
$$\sigma_1((0,E])\sim E/6,$$
as E decreases to zero. Equivalently, its annealed variable-speed continuous-time return probability (each edge has rate one) is 1/2+(1+o(1))/(6t) as t grows. We also establish a local crossover for the finite-component spectral contribution, hence the full IDS from the subcritical side. The critical measure is purely atomic; no pointwise density is asserted.

## 1. Source and priority

Heydenreich–Müller–Terveer, Return probability on Bienaymé–Galton–Watson trees and spectral asymptotics of sparse Erdős–Rényi random graphs, https://arxiv.org/abs/2603.00344, latest v2 21 July 2026, https://arxiv.org/html/2603.00344v2. Lemma 1.3/Eq. (1.16) specify the limiting expected uniform empirical spectrum; Eq. (1.17) is the unnormalised graph Laplacian, Eq. (1.18) the Poisson GW root spectral representation. Theorem 1.4 proves the supercritical Lifshitz tail. Remark 1.5(i) identifies the critical lambda=1 case as unstudied (v1 Remark 1.4(i)). The matching stretched-exponential return constants in §1.1 remain unanswered here.

Important prior: Broderix, Aspelmeier, Hartmann, Zippelius, Stress Relaxation of Near-Critical Gels, Phys. Rev. E 64 (2001) 021404, https://doi.org/10.1103/PhysRevE.64.021404, https://arxiv.org/pdf/cond-mat/0011414, already treats the same mean-field connectivity Laplacian (both constant and fluctuating link strengths). Preprint §III.D p12 discusses constant critical density inferred from numerical integration of the random-strength resolvent, and §III.E predicts t^{-1} relaxation and logarithmic viscosity. The uniform-strength spectrum is explicitly pure point, and §IV gives numerical comparisons. Exact resistance/viscosity moments are also in Broderix–Löwe–Müller–Zippelius, Critical Dynamics of Gelation, https://arxiv.org/abs/cond-mat/0007088. Do not claim discovery of the exponent 1, its physical prediction, or critical algebraic relaxation. Distinction here is the rigorous integrated edge law with explicit coefficient for unit-strength graph Laplacian, uniform finite-tree count estimate and local crossover. Sobieczky EJP17 (2012)79, https://doi.org/10.1214/EJP.v17-2329, obtains critical finite-percolation polynomial return bounds, including homogeneous tree; not this model/coefficient. Classical Aldous CRT convergence and Rayleigh mass-point distance are credited.

Direct current https://lefttosolve.com/p/arxiv-2603.00344 displays open, but its Lean statement asks a different supercritical matching return constant. Current primary author/ID/topic and indexed specialty registry search did not identify an exact prior of the critical integrated coefficient and crossover. Live GitHub blakestone-x/math exact searches 2603.00344 and Terveer returned no paths before freeze. Priority provisional, no first-solve claim.

## 2. Finite-tree spectral mixture

Let T_n be uniform labelled Cayley tree on [n], L_T its degree-minus-adjacency Laplacian with nonzero eigenvalues l_{n,i}, 1≤i<n. Write
$$A_n(x)=\mathbf E\#\{i:n^{3/2}l_{n,i}\le x\}.$$
The Poisson(1) GW total size B has Borel law p_n=e^{-n}n^{n-1}/n!, n≥1 (Dwass or Lagrange inversion). Given B=n, labelling the nonroot vertices uniformly turns the ordered genealogical tree into a uniform rooted Cayley tree with root label 1: each ordered tree has probability proportional to product 1/k_v!, and summing over child orderings of the labelled tree cancels that product. By relabelling symmetry the mean root spectral mass equals 1/n times mean trace. Critical extinction is a.s. Therefore source Eq. (1.18) yields
$$S(E):=\sigma_1((0,E])=\sum_{n\ge1}(p_n/n) A_n(E n^{3/2}).\tag{1}$$
Stirling gives p_n/n∼(2pi)^{-1/2} n^{-5/2}, and p_n/n≤C n^{-5/2}. Also sigma_1({0})=E(1/B)=1/2: the rooted tree EGF R(z)=sum n^{n-1}z^n/n! satisfies R=z exp R, R(1/e)=1. The unrooted EGF U(z)=sum n^{n-2}z^n/n! satisfies z U'=R; integration using z=R exp(−R) gives U=R−R²/2, hence U(1/e)=1/2 by monotone series limits.

Key uniform bound:
$$A_n(x)\le C\min(x^2,x^{2/3}),\qquad n\ge1,\ x>0.\tag{2}$$

## 3. Distance feature identity and small x

Orient edges from a root. Let z_v be the root-to-v path indicator vector in R^{n−1}, so ||z_u−z_v||²=d(u,v). Set y_v=z_v−n^{-1}sum z_w. The Gram matrix G=(<y_u,y_v>) is precisely L_T^+. To see this, let D take oriented edge differences of vertex functions and B take path sums of edge vectors. D B=I, D1=0. If P projects onto zero-sum vertex functions, P B is the inverse of D on that subspace. Thus (P B)(P B)^T is the inverse of D^T D there, zero on constants. The rows of P B are y_v. In particular
$$\operatorname{tr}G=\sum_i l_{n,i}^{-1}=(2n)^{-1}\sum_{u,v}d(u,v).\tag{3}$$
The count in A_n(x) is ≤(x n^{-3/2} tr G)^2: if count k≥1 then sum reciprocals≥k n^{3/2}/x and k≤k². By Jensen and label symmetry E(tr G)^2≤n² E d(U,V)^2/4=O(n³), where U,V are independent uniform labels. Indeed for distinct fixed labels
$$P(d(1,2)=j)=(j+1)(n-2)_{j-1}n^{-j},\quad1\le j<n.$$
Choose and order j−1 intermediate vertices. The number of spanning trees extending the fixed path is (j+1)n^{n-j-2}, by Cayley's forest extension formula (contract its j+1 vertices with multiplicity weight j+1). Divide by n^{n−2}. The product of (1−l/n), l=2,...,j, is bounded by C exp(−c j²/n), hence E d²=O(n) by summation. Therefore A_n(x)≤C x².

## 4. Uniform large-x count via random subtree compression

For 1≤m≤n, choose m distinct anchors uniformly without replacement independently of T_n; K_m is their minimal connecting subtree (a singleton when m=1), |K_m| its edge length. Let C_{n,k} count edges with smaller component k vertices upon deletion, 1≤k≤n/2. For k<n/2,
$$\mathbf E C_{n,k}=\binom nk k^{k-1}(n-k)^{n-k-1}/n^{n-2}\le C n k^{-3/2}.$$
Count two side trees and one of k(n−k) joining edges. At k=n/2 enumeration counts twice. The bound follows from Stirling: expression≤C n^{5/2}/[k(n−k)]^{3/2}≤C' n k^{-3/2}, including k=1. For an edge to belong to K_m at least one anchor must be on its smaller side; conditional probability≤min(1,mk/n). Thus
$$\mathbf E|K_m|\le Cn\sum_{k\le n/2}k^{-3/2}\min(1,mk/n)\le C'\sqrt{nm}.\tag{4}$$
Split at n/m, sum k^{-1/2} below and k^{-3/2} above.

For V an independent uniform vertex, with replacement,
$$\mathbf E d(V,K_m)\le C\sqrt{n/m}.\tag{5}$$
If V is one of the anchors it contributes zero. Otherwise the ordered m+1 distinct marks are exchangeable. The distance of any mark w to the subtree spanned by the other marks is its exclusive pendant path length, zero if internal. Each edge of such a path separates that one mark from all others; these paths have disjoint edges for m+1≥3. For m+1=2 they overlap and total length is twice |K_2|. Thus the average length ≤2|K_{m+1}|/(m+1). Use (4); m=n is trivial.

Mark S_m consisting of anchors, branchpoints of K_m, and grid vertices on paths between consecutive such vertices, with gaps at most R=ceil(sqrt(n/m)). Each leaf of K_m is an anchor; degree sum implies at most m−2 branchpoints for m≥2. At most |K_m|/R additional grid vertices suffice (each integer path length L requires ceil(L/R)−1≤L/R). For m=1 mark its single anchor. Then
$$|S_m|\le2m+|K_m|/R,\quad \mathbf E|S_m|\le Cm,\quad d(V,S_m)\le d(V,K_m)+R.$$
The closest vertex on K_m is an integer vertex and lies within R of a mark. From (5), E sum_v d(v,S_m)≤C n^{3/2}/sqrt m.

Let Π be orthogonal projection on span{y_s:s∈S_m} in edge feature space. Decompose G=G_0+G_1 into the Gram matrices of Π y_v and (I−Π)y_v. Both PSD; rank G_0≤|S_m|, and
$$\operatorname{tr}G_1=\sum_v||(I-\Pi)y_v||^2\le\sum_v\min_{s\in S_m}||y_v-y_s||^2=\sum_v d(v,S_m).$$
For a>0 the number of G eigenvalues≥a is at most rank G_0+tr G_1/a. Indeed intersect the G spectral subspace for [a,infty) with ker G_0, losing ≤rank G_0 dimensions; on this intersection G_1 has quadratic form≥a, so min–max bounds its dimension by tr G_1/a. Setting a=n^{3/2}/x and taking expectation yields A_n(x)≤C(m+x/sqrt m). For 1≤x≤n^{3/2} choose m=ceil(x^{2/3})≤n; above that range use A_n(x)≤n≤x^{2/3}. For x≤1 use §3. The n=1 count is zero. This proves (2) without assuming uniform CRT spectral asymptotics.

## 5. Compact Green kernel convergence

Use Aldous, The Continuum Random Tree III, Ann. Probab.21 (1993)248–289, https://www.stat.berkeley.edu/~aldous/Papers/CRT3.pdf, Theorem 23: conditioned critical Poisson GW trees with distance divided by sqrt n and uniform vertex measure converge to the CRT coded by 2e, e a standard normalized Brownian excursion. In this convention distance of two independent mass points has Rayleigh(1) distribution with density r exp(−r²/2). We give a direct compact-kernel argument, avoiding any confusion about diffusion generator constants.

Order children uniformly in rooted labelled Cayley tree, yielding the conditioned Poisson genealogical distribution. Write v_j for preorder vertices, H_n(j) their root depth. For i≤j the common ancestor depth differs from min_{i≤k≤j} H_n(k) by at most one: if v_i is an ancestor equality holds, otherwise the first visited child in the later sibling branch is one level deeper than the common ancestor. The height invariance principle gives rescaled interpolated depth H_n(floor(nt))/sqrt n converging uniformly in distribution to 2e (set H_n(n)=0). In a Skorokhod coupling, rescaled step distance kernels d_n(s,t)=n^{-1/2}d(v_floor(ns),v_floor(nt)) converge uniformly to
$$d_e(s,t)=2e(s)+2e(t)-4\min_{[s\wedge t,s\vee t]}e.$$
Assign endpoint 1 to root; continuity of excursion handles nearby arguments. Let C be centering by uniform Lebesgue average. The step kernel B_n=−(1/2) C_s C_t d_n represents n^{-1/2}G in block values on cells of mass 1/n, so its integral-operator positive eigenvalues are b_{n,i}=n^{-3/2}/l_{n,i}. Double centering squared feature distances cancels the diagonal norm terms and recovers the centered Gram matrix. The kernels converge uniformly, hence in Hilbert–Schmidt and operator norm, to the continuous PSD kernel B_e=−(1/2) C_s C_t d_e. PSD follows from Gram positivity by uniform convergence (including finite sample matrices). Compact selfadjoint min–max then implies each ranked eigenvalue converges to the corresponding b_i of B_e, and that counts above any positive threshold converge if that threshold is not a B_e eigenvalue.

The Mercer trace identity yields
$$\sum_i b_i=\int_0^1 B_e(s,s)\,ds=\frac12\int_0^1\int_0^1 d_e(s,t)\,dsdt.$$
Continuity, positivity and compact domain justify Mercer even if the excursion identifies distinct times. Hence E sum b_i= sqrt(pi/2)/2 by Rayleigh mean in the specified convention. Set A(x)=E #{i:b_i≥1/x}, x>0. For fixed x outside a deterministic Lebesgue-null set there is probability zero that 1/x equals any positive b_i: realization by realization exceptions are countable, then Fubini. For every sequence x_n→such x>0, spectral convergence implies count convergence in distribution; expectations converge by uniform integrability since count≤x_n tr B_n and E(tr B_n)^2≤C by §3. Therefore A_n(x_n)→A(x) for almost every x. No assumption on the distribution of individual CRT eigenvalues is needed.

## 6. Integrated edge law and coefficient

Put h=E^{2/3}. On u∈[nh,(n+1)h), n≥1, let
$$I_E(u)=E^{-1}h^{-1}(p_n/n) A_n((nh)^{3/2})$$
and zero on [0,h). Its integral is S(E)/E. For fixed u>0, n→infty and nh→u. Stirling and §5 give almost everywhere I_E(u)→(2pi)^{-1/2}u^{-5/2}A(u^{3/2}). Since nh∈[u/2,u] on its support, (2) supplies an integrable envelope C u^{1/2} for u≤1 and C u^{-3/2} above. Thus dominated convergence and Tonelli yield
$$
\begin{aligned}
\lim_{E\downarrow0}S(E)/E&=(2pi)^{-1/2}\int_0^\infty u^{-5/2}\mathbf E\sum_i 1_{\{b_i\ge u^{-3/2}\}}du\\
&=\frac{2}{3\sqrt{2pi}}\mathbf E\sum_i b_i
=\frac{2}{3\sqrt{2pi}}\frac{\sqrt{\pi/2}}2=\frac16.
\end{aligned}
$$
For b>0 integrate from b^{-2/3}, obtaining 2b/3; b=0 contributes zero. The coefficient is for standard L_T, not normalized Laplacian or rate-half generator. Integration by parts now gives t times the positive heat trace mass equal to t∫_0^infty e^{-u}S(u/t)du→∫e^{-u}u/6 du=1/6: for u≤δ t use S(u/t)≤Cu/t, above δ t the contribution is at most t e^{-δ t}. The zero atom is 1/2 separately.

## 7. Near-critical finite-component crossover

For general lambda>0, unconditional finite-progeny probability of Poisson(lambda) GW is
$$p_n(\lambda)=e^{-\lambda n}(\lambda n)^{n-1}/n!
=p_n\lambda^{-1} \exp[-n(\lambda-1-\log\lambda)].$$
Conditional on B=n the labelled tree law is independent of lambda, since product offspring probability has common factor exp(−lambda n) lambda^{n−1}. Denote by S_lambda^fin(E) the (0,E] mass due to finite rooted components in source Eq. (1.18). For lambda≤1 this is full S_lambda(E). For any triangular lambda(E)>0 with
$$(\lambda(E)-1)/E^{1/3}\to a\in\mathbb R,$$
the same dominated Riemann proof gives
$$E^{-1}S_{\lambda(E)}^{fin}(E)\longrightarrow F(a)
=\frac1{\sqrt{2pi}}\int_0^\infty u^{-5/2} e^{-a^2u/2}A(u^{3/2})du.$$
Indeed n(lambda−1−log lambda)→a²u/2 for nE^{2/3}→u; exponential≤1, lambda^{-1} bounded. F is even, continuous and strictly decreasing in |a|, since A≥0 and its weighted integral positive, F(0)=1/6 and F(a)→0 as |a|→infty by dominated convergence. Exact local finite-tree-edge crossover; for supercritical triangular lambda the infinite-cluster contribution is not controlled. All limits are after N→infty defining the IDS, not simultaneous finite-N eigenvalue limits. No global single-scale density fit, absolute continuity or pointwise density claimed.

## Audit focus

Root-average to trace uses uniform root not degree weighting. The m=1 private pendant needs factor two; m=n handled explicitly. Rank and residual trace uniformity is essential for exchanging high modes and critical component sizes. Compact kernel normalization n^{3/2} and Rayleigh(1) must be checked. Count expectation convergence only a.e. in scaled threshold is sufficient. Prior predicts exponent, not novelty of algebraic relaxation. Source supercritical matching constants remain open.
