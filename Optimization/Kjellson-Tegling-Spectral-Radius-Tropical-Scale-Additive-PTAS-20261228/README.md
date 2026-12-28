# Dimension-independent additive approximation for diagonal spectral-radius maximization

Internally audited theorem, 28 December 2026. Two independent mathematical/source cold reviews and director reconstruction passed, direct specialty priority screening completed. Not a first-priority or external-review claim. This is a broad approximation companion to the repository's Dec25 ordinary-rank exact-support and parameterized complexity theorem. No low-rank assumption here; no all-matrix relative PTAS claim.

## 1. Source and precise scope

C. Kjellson and E. Tegling, Computing Robustness to Sparse Diagonal Uncertainty, current arXiv:2609.14445v2, 5 December 2026, https://arxiv.org/html/2609.14445v2 ; accepted journal DOI 10.1109/LCSYS.2026.3759334. Proposition 2 / (3) identifies the robustness quantity for a nonnegative magnitude matrix M as
  nu(M) = max_{gamma in Delta_n} rho(diag(gamma) M),
where Delta_n is the probability simplex. Section VI lines 279–281 explicitly identifies improving computational methodology and scalable tighter bounds as future work. Section V-B notes that the exact branch-and-bound approach can remain infeasible for large systems. This is a direct answer to the additive approximation aspect of that direction; not an algorithm for arbitrary underlying transfer-function representation or a claim of practical low-precision speed.

Their Eq. (4) defines the tropical upper bound
  b(M) = inf_{d_i>0} max_{i,j} (d_i/d_j) M_ij.
Theorem 3 transfers existing refined bounds from L. Elsner and K. P. Hadeler, Maximizing the spectral radius of a matrix product, LAA 469 (2015), 153–168, DOI 10.1016/j.laa.2014.10.046. Source Theorem 4 / Eq. (5) credits their positive-matrix ratio minimization. General nonnegative matrices are handled separately by Eq. (9), and Proposition 6 gives SCC decomposition. Source §III itself acknowledges Dasaratha–Golub–Shah clique hardness, https://arxiv.org/abs/2308.14717 and direct author slides https://bengolub.net/wp-content/uploads/2023/07/equity_sb.pdf#page=110 . No hardness novelty claimed.

Previous repository packet, exact default-branch code search result f2f07d61d22752f1bcb6a7263007068524b9ca6e, Optimization/Kjellson-Tegling-Abstract-Matrix-Spectral-Radius-Rank-Complexity-20261225/manuscript.md, proves existence of rank-sized exact supports, sharpness, XP in rank and W[1]-hardness. Its exact positive-risk ratio boundary may overlap section 2 below. This companion concerns a support bound independent of **both rank and n** for prescribed additive accuracy and gives an actual deterministic rational algorithm for every nonnegative matrix. No duplicate named question count.

## 2. Theorem

For every finite n and every nonnegative real n×n M, let b=b(M) be the maximum geometric mean over directed cycles of positive M entries, taking b=0 for no directed cycle. For every epsilon in (0,1/2], there is gamma in Delta_n with support at most K(epsilon)=exp(O(1/epsilon)) such that
  rho(diag(gamma)M) >= nu(M)-epsilon b(M).
The constant is universal, independent of n, rank, weights and dynamic range. It is enough to search a rationally parameterized family with support at most K. For rational M and epsilon there is a deterministic Turing algorithm in n^{K(epsilon)} poly(input bit length) (fixed epsilon) that returns rational L,U with
  0 <= L <= nu(M) <= U <= L+epsilon b(M)
and a rational gamma with rho(diag(gamma) M)>=L. If L>0 the returned gamma has rho(diag(gamma)M)=L exactly and Delta*=diag(gamma/L) makes I-Delta* M singular, i.e. its total perturbation size is 1/L. If nu>epsilon b, L>0. When desired and nu>0, a positive (possibly larger-support) feasible perturbation can also always be supplied by a positive cycle even if the approximation scheme returns L=0. No division by L=0.

The proof first normalizes max entries; a factor-two rational tropical normalization gives the stated scale without irrational algebraic arithmetic. Along classes nu>=c b for any fixed c>0 this gives a relative PTAS by using epsilon*c in the absolute theorem. All symmetric matrices also have a much simpler relative PTAS (classical standard quadratic-programming grid argument, Section 6). No relative PTAS claimed on unrestricted nonnormal matrices: a directed n-cycle of unit weights has nu=1/n and b=1, and its only positive-value allocations have support n.

## 3. Exact ratio formula, including zeros

For y in Delta_n let q_i=(My)_i. Define
  F_M(y)=sum_{i:y_i>0} y_i/q_i
when every q_i>0 on support, and +infinity otherwise. Zero coordinates contribute zero, including 0/0. Then for nu>0, min_y F_M(y)=1/nu, attained.

Proof: for any finite F>0, put gamma_i=(y_i/q_i)/F on support and zero otherwise. Then diag(gamma) M y = y/F. On the support S, y is strictly positive, so by the standard row-sum similarity (conjugate by diag(y_i)) the principal matrix has spectral radius exactly 1/F. Rows outside S vanish, hence full spectral radius is also 1/F. Thus F>=1/nu. Conversely, choose maximizing gamma (compactness and spectral-radius continuity) and a nonnegative PF right eigenvector y normalized to sum 1. For y_i>0, gamma_i q_i=nu y_i>0, and F(y)=sum_{i:y_i>0} gamma_i/nu <=1/nu. Equality by first half. This also proves that no finite F exists if nu=0. Positive case is the prior ratio formula. Acyclic zero case is handled separately. The argument does not use irreducibility.

## 4. Universal rounding without smoothing

Suppose 0<=M_ij<=1, put v=nu(M)<=1 by row sums after the similarity/product M diag(gamma), or by ||M diag(gamma)||_infty<=1. Set a target e in (0,1/2]. If v<=e, the trivial lower value zero already approximates. Otherwise take the optimal y in (3), put F=1/v and q_i=(My)_i for i in S=supp y. Define
    eta=e/(10v),       e/10 <= eta < 0.1,
    m(t)=sum_{i in S:q_i<t} y_i, 0<t<=1.
All q_i are in (0,1]. By positive Tonelli (finite sums suffice),
    integral_a^1 m(t) t^{-2} dt <= sum_i y_i/q_i = F,
since a particular term integrates over t>q_i with lower cutoff a and contributes at most y_i/q_i. Let
    L0=ceil(40/e),   a=2^{-L0}.
There exists delta in [a,1] with m(delta)<=eta delta. Otherwise integral_a^1 m(t)t^-2 dt > eta log(1/a) >= (4 log 2)/v > 1/v. This is the key reciprocal-tail trimming observation.

Delete the coordinates with q_i<delta and renormalize the surviving measure y' = y/(1-m) on S'={i:q_i>=delta}, where m=m(delta)<=eta delta<=eta<1. For i in S',
 q'_i=(My')_i >= (q_i-m)/(1-m) >= (1-eta)q_i/(1-m) >= (1-eta)a=:b0.
Here missing mass contributes at most m because entries <=1; q_i>=delta implies m<=eta q_i. Consequently
 F_M(y') <= sum_{i in S'} y_i/[(1-eta)q_i] <= F/(1-eta).
Also b0>=0.9 a and F_M(y')>=1.

Sample k labels X_1,...,X_k iid with law y' and let yhat be their empirical distribution, qhat_i=(Myhat)_i. The sample size k can be picked deterministically as a function of e alone: e.g.
     k=ceil((100/(e a))^4).
Conditioning on X_r=i, the summands M_{i X_s} for s!=r are independent in [0,1] of mean q'_i. The self-entry M_ii>=0. Since k>=2/eta,
    P(qhat_{X_r} < (1-eta) q'_{X_r} | X_r=i)
       <= exp(-k eta^2 b0^2/8).
Indeed omission of the self entry changes the mean by at most q'_i/k and the necessary downward deviation for the independent sum is at least k eta q'_i/2; Hoeffding with k-1 summands gives the displayed, deliberately weakened, constant. A union bound over r gives failure <=k exp(-k eta^2 b0^2/8), <1/4 for the given k. Explicit verification: let h=100/(ea)>=200; eta b0>=.09 ea=9/h, k>=h^4, and k<=2h^4, so the bound <=2h^4 exp(-81h^2/8)<1/4.

Independently of that event, the empirical mean
    R=(1/k) sum_r 1/q'_{X_r}
has mean F_M(y') and variance <=1/(k b0^2). Since F_M(y')>=1, Chebyshev gives
    P(R>(1+eta)F_M(y')) <= 1/(k b0^2 eta^2) <1/4.
Both events therefore hold together with probability at least 1/2 (independence of the events not needed). On their intersection, qhat is positive on the support of yhat and
    F_M(yhat)=(1/k)sum_r 1/qhat_{X_r}
          <= R/(1-eta)
          <= (1+eta)F/(1-eta)^2.
Apply Section 3 to recover a feasible gamma, supported on the sampled labels, whose exact value obeys
    1/F_M(yhat) >= v(1-eta)^2/(1+eta)
       >= v(1-3eta) >= v-e.
The inequality is elementary since (1-eta)^2-(1-3eta)(1+eta)=4eta^2. This proof needs no strict positive entry hypothesis, no norm perturbation, no spectral stability estimate and no n-dependent concentration. The explicit sample size k(e)=exp(O(1/e)) follows from log k=O(log(1/e)+1/e). It is a worst-case mathematical bound, not practical runtime.

Algorithm for max entry <=1: enumerate all multisets of k labels (or ordered sequences, at most n^k). Compute each rational empirical yhat and F on its support; ignore any with a zero supported denominator. Choose minimum finite F, if any, and set ell=1/F with recovered gamma. If none, output ell=0 and arbitrary one-label gamma. The proof implies ell<=v<=ell+e, including v<=e. All arithmetic is rational, no spectral solver or root isolation is needed. The complexity bound includes O(k^2) arithmetic per tuple and polynomial bit operations for fixed k; every sum/product uses rational weights of input bit length and k-dependent denominators, therefore polynomial bit length.

If a positive value is essential and the enumeration finds none, choose a positive directed cycle (if one exists); take y uniform on its vertices. Every q_i is positive on that support, so Section 3 gives a real destabilization certificate, though its value can be far from the optimum and support can exceed k. One can retain the max of this certificate and ell; however the stated k-support approximation can use the original ell=0 in that branch.

## 5. Tropical normalization and exact bit complexity

For any d_i>0 the product of entries of D M D^{-1} along a cycle equals that of M. Hence max entries >= maximal cycle geom mean b. Conversely, for rational or real B>0 with every positive directed cycle product <=B^{length}, define oriented arcs i->j for M_ij>0 and weight M_ij/B. Let d_j be the maximum product over all paths ending at j with any start (empty path product 1). No cycle of product >1, so erasing cycles never decreases the product and a maximizer occurs among simple paths of length <=n-1. This yields d_j >= d_i M_ij/B for every arc by appending and erasing cycles. Thus N=DMD^{-1}/B has entries in [0,1]. This proves b equals Eq. (4) if b>0 by taking B=b; if no positive cycle then arbitrary B>0 is feasible and b=0. A directed positive cycle exists iff some diagonal-scaled M has positive Perron radius: the cycle alone, with positive scaling on all its vertices, gives positive radius; if no cycle M is permutable strictly triangular.

Diagonal similarity commutes with diag(gamma) and scaling is homogeneous, so nu(M)=B nu(N), and every gamma's radius scales by B. Real case may take B=b directly. Rational case select a rational power-of-two B with b<=B<2b by exact feasibility tests. Specifically, SCC/cycle detection first deals with b=0. Among positive entries let m_min and m_max be minimum and maximum. Then m_min<=b<=m_max. For any rational B, compute maximal products of walks of lengths <=n-1 by dynamic programming from all starts with empty-product 1, and examine if any edge increases the corresponding potential d_j. No increase iff all cycle products <=1 (forward direction by elementary cycle telescoping; converse by path-erasure proof above). So the monotone feasibility test is exact using rational multiplication/comparison only. Enumerate powers of two between floor(log2 m_min) and ceil(log2 m_max); values and count have polynomial bit size because input numerators/denominators do. Choose the smallest feasible power, obtaining B<2b (or B=b). d products of <=n-1 factors also have polynomial bit length, as do normalized entries. Run section 4 with target e=epsilon/2 and recover gamma unchanged; set L=B ell and U=B(ell+e). Then U-L=eB<=epsilon b. For b=0 return L=U=0 and arbitrary one-label gamma. For real inputs proof is existential; rational encoding is the algorithmic claim.

This is a certified additive approximation scheme in the natural source upper-bound scale, even if M is poorly conditioned or has zeros. If L>0, exact feasibility is checkable by multiplying the rational eigenvector via A y=L y, as in section 3, after reversing the similarity. No hidden floating-point spectral evaluation is used. Source minimum total-norm reciprocal relation then says delta=gamma/L is an admissible destabilizing shape of total mass 1/L. Relative error for the **reciprocal** is controlled only when L>0 and relative approximation to nu is available.

## 6. Prior-derived symmetric and hardness contrast (not new)

For symmetric nonnegative M,
  nu(M)=max_{z in Delta_n} z^T M z.
Indeed D_gamma^{1/2}MD_gamma^{1/2} is symmetric nonnegative, and PF permits a nonnegative unit maximizing vector x. z_i=sqrt(gamma_i)x_i has sum <=1 by Cauchy–Schwarz. Hence z^T M z <= optimum on Delta_n (renormalize if sum>0, homogeneity and nonnegativity). Conversely for any z in Delta_n take gamma=z, x=sqrt(z) and Rayleigh quotient z^T M z. Nonzero spectrum is unchanged by replacing diag(gamma)M with the symmetric product, including zero gamma via AB-BA identity. Sampling z labels k times, E zhat^TMzhat=(1-1/k) z^TMz+(1/k) sum_i z_i M_ii >=(1-1/k) optimum. Thus grid gives relative PTAS for every weighted symmetric nonnegative matrix. This classical simplex polynomial grid argument is prior-derived (Motzkin–Straus, and standard quadratic programming). If G simple adjacency A_G, M=J+A_G has entries 1,2 and nu=2-1/omega(G) by Motzkin–Straus. The differences in values for consecutive possible omega are >=1/n², so any fully polynomial additive scheme in units b or relative FPTAS would recover omega in polynomial time with accuracy O(1/n²); conditional impossibility unless P=NP even positive symmetric bounded entries, consistent with source's known clique hardness. This does not establish no EPTAS or no broader approximation scheme, nor a new first hardness result.

## 7. Priority and limits

Direct latest source and journal metadata checked; author homepage https://tegling.se/publications/ lists same work. Elsner–Hadeler publisher abstract confirms positive ratio gradient and tropical bound; full article not independently retrieved, so historical priority provisional. Search variants: Elsner Hadeler maximizing spectral radius matrix product additive approximation scheme; spectral radius simplex diagonal nonnegative PTAS; resource allocation spectral radius sampling; equity pay spectral radius PTAS; sparse diagonal uncertainty approximation. Retrieved 2023 author slides explicitly NP-hardness, and Delmas et al. recent vaccination optimization for diagonal spectral radius on [0,1]^N, different constraint. No matching all-matrix additive guarantee surfaced. Indexed Evidence Press / LeftToSolve / AIProofWatch / Hexagon source-title queries no exact match; not exhaustive.

Direct WRS live metadata 13,646 papers /13,839 versions: 2609.14445, Kjellson, sparse diagonal uncertainty, Elsner Hadeler each 0 results. Kjellqvist one unrelated magnitude-observed integrator. Broad spectral radius of a matrix product 52 loose matches, results not treated as exhaustive. Direct Project Diderot live 327 papers: Kjellson, Kjellqvist, exact arXiv ID, sparse diagonal uncertainty, spectral radius maximization all zero. Internal main exact ID and author search returns Dec25 rank theorem, credited above. No universal approximate-sparsification duplicate in returned file snippets. Existing rank-support packet credited as prior and distinct. Elsner–Hadeler full historical paper remains unavailable; no first historical priority claim.

This is mathematical diagonal-matrix optimization and source's static magnitude-matrix robustness reduction; no physical experiment, control synthesis implementation, or arbitrary dynamic-operator computation claim. 
