# Exact spectral graph summarization relaxation: cross-term optimum, all weighted optima and local-maxima landscape

Two independent cold mathematical/source audits passed on the exact frozen proof. Primary Arpit Merchant, Michael Mathioudakis, Yanhao Wang, Graph Summarization via Node Grouping: A Spectral Algorithm, WSDM 2023 pp742–750, DOI10.1145/3539597.3570441, arXiv:2211.04169, direct https://arxiv.org/pdf/2211.04169 p4 §4 Eq3, Conjecture1, Lemma4.5 Eq7 and subsequent paragraph explicitly leave exact upper bounds for self- and cross-terms T1,T2 open and propose empirical orthogonality-constrained optimization. Direct proceedings copy https://www.arpitmerchant.com/docs/SpecSumm.pdf#page=4 has same source. Their Conjecture1 is a simple application of classical compression/Frobenius/Ky Fan inequalities; not a new matrix theorem. Distinct source consequence is exact cross-term answer and complete global optimal solutions across all real weights and local optimal solutions across nonnegative finite weights. Standard prior: Schur–Horn constant diagonal (real symmetric Horn theorem) and orthogonal projection determinantal measures (Cauchy–Binet, see e.g. Kulesza–Taskar 2012 DPP book); we derive needed identities directly. Cauchy interlacing and trace Ky Fan prior, no novelty claim for those. Broad actual repo searches for Merchant/graph summarization/SpecSumm and exact arXiv ID returned no matching program; direct title/conjecture/registry and exact compression-offdiag searches yielded primary source, classical matrix theorems/DPPs, not matching analytic formulas for the source exact T2 or full weighted local landscape. Priority provisional. No assertion of solving discrete node-group assignment or scalability/performance, no external publication.

## 1. Model and statements

Let A be a real symmetric n×n matrix (source is adjacency matrix), eigenvalues λ1≥...≥λ_n in algebraic decreasing order, and 1≤k≤n. Let Z∈R^{n×k} with Z^T Z=I_k and B=Z^T A Z. Define
  T1(Z)=Σ_i B_ii²,
  T2(Z)=Σ_{i≠j} B_ij²,
  F_γ(Z)=T1(Z)+γ T2(Z)=γ tr B² +(1−γ)Σ_i B_ii²,
where γ is any fixed real number. For γ=1 this is the original relaxed objective, not the discrete partition objective. Put P=ZZ^T. If I is a k-element subset of {1,...,n}, denote
 s_I=Σ_{i∈I}λ_i, q_I=Σ_{i∈I}λ_i².
Let I_h={1,...,h} ∪ {n−(k−h)+1,...,n}, h=0,...,k (empty sides permitted). Then
  max F_γ = Σ of k largest λ_i²                         if γ≤1;
  max F_γ = max_{0≤h≤k}[γ q_{I_h}−(γ−1)s_{I_h}²/k]    if γ≥1.          (1)
At γ=1 both agree. In particular
  max T1 = Σ of k largest λ_i²,
  max T2 = max_{0≤h≤k}[q_{I_h}−s_{I_h}²/k].                           (2)
These are closed, exact, only k+1 scalar candidates with prefix/suffix sums. If k=1, T2≡0 and F_γ same for all γ; formula applies. For k≥2, a strictly positive T2 is possible iff A is not a scalar matrix.

All global maximizers:
* γ<1: P invariant under A, its eigenvalues (counting multiplicity) comprise k largest magnitudes, and B diagonal.
* γ=1: same invariant top-magnitude subspace, arbitrary orthonormal basis.
* γ>1: P invariant, its selected eigenvalue multiset maximizes the size-k subset objective γq−(γ−1)s²/k; B constant diagonal. The optimum value itself needs only the I_h scan; ties may allow other maximizing multisets.
* For T2 alone with k≥2: P invariant, selected multiset maximizes q−s²/k and B constant diagonal. For k=1 all Z maximize T2.

Further exact local landscape (not restricted to global maximizers), for **every finite γ≥0**, with all local maxima understood on Stiefel manifold:
* 0≤γ≤1: P invariant, let μ_i be its selected eigenvalues. For each selected μ_i>0 require μ_i≥every unselected eigenvalue; for each μ_i<0 require μ_i≤every unselected eigenvalue; if any selected μ_i=0 then every unselected eigenvalue must be zero. Additionally B diagonal if γ<1, no basis constraint if γ=1.
* γ>1: P invariant and B constant diagonal. Put m=tr B/k, β=(γ−1)/γ, and c_i=μ_i−βm. For each selected c_i>0 require μ_i≥every unselected eigenvalue; for c_i<0 require μ_i≤every unselected eigenvalue; if any c_i=0, all unselected eigenvalues must equal μ_i. These requirements are necessary and sufficient.
For k=n, constraints on unselected eigenvalues vacuous; basis conditions still apply. We do not assert complete local-maxima classification for T2 alone; global answer exact. For original γ=1, these results show eigenvector local maxima can be non-global (positive and negative counts frozen locally). No algorithm convergence conclusion from local classification.

## 2. Classical source Conjecture1 and exact equality

Observe
 tr(PA²)−tr(B²)=|| (I−P) AZ||_F² =: L≥0.
In eigenbasis A, write p_i=P_ii∈[0,1], Σp_i=k, so tr PA²=Σp_i λ_i²≤Σ k largest λ_i² by elementary linear optimization of the box-slice (or Ky Fan). Equality attainable for top magnitude eigenvectors. This proves source Conjecture1 and max T1, no new matrix inequality claim. Equality in the compression step requires invariant P, since L=0 iff AZ⊂range P; equality in top-magnitude bound requires the selected multiset as stated, with freedom in ties. Since F_γ=tr B²−(1−γ)T2, for γ≤1 these observations prove (1) and its equality cases. In particular γ<1 forces T2=0, i.e. B diagonal.

## 3. Exact stochastic spectral compression identity

For γ≥1, for any fixed P, Cauchy–Schwarz gives Σ B_ii²≥(tr B)²/k, with equality exactly if all diagonal entries are m=tr B/k. For every real symmetric B there is an orthogonal basis giving constant diagonal: pick a unit vector with Rayleigh quotient m by interpolating between min and max eigenvectors, then compress to its orthogonal complement which has trace (k−1)m, and use induction. Thus no complex Hadamard or dimensional divisibility assumption. Accordingly the maximum of F_γ for this subspace (if γ>1) is
  f_γ(P)=γ tr B²−(γ−1)(tr B)²/k,
and similarly maximal T2 on this subspace is f_cross(P)=tr B²−(tr B)²/k.

We now show spectral subset optimum with an exact deficit rather than relying on a loose inequality. Work in eigenbasis of A, Z orthonormal n×k. Sample a k-element subset I with probability det(Z_I)^2, where Z_I is the square row submatrix. Cauchy–Binet gives total probability det(Z^TZ)=1. The generating polynomial satisfies
 E ∏_{i∈I}(1+t_i)=det(Z^T diag(1+t_i) Z).
The coefficient of t_i on right is P_ii and coefficient of t_i t_j (i≠j) is P_iiP_jj−P_ij². These follow by determinant expansion of I_k+t_i z_i z_i^T+t_j z_j z_j^T, or Sylvester determinant identity reducing to 2×2. Thus indicators have means p_i=P_ii and covariance −P_ij² for i≠j. Since P²=P, Σ_j P_ij²=p_i. Compute
 E s_I=tr PA=tr B,  E q_I=tr PA²,
 Var(s_I)=Σ_i λ_i² p_i−Σ_{ij}λ_iλ_j P_ij²
         =tr PA²−tr PAPA=L.
It follows exactly
  E [γ q_I−(γ−1)s_I²/k]− f_γ(P)
       =[γ−(γ−1)/k] L.                            (3)
Analogously
  E [q_I−s_I²/k]−f_cross(P)=(1−1/k)L.               (4)
Both coefficients positive for γ≥1, and cross if k≥2. Hence full objective ≤ maximal spectral subset score; equality attainable by taking its eigenspace and flattening diagonal. Necessity of invariant P for any maximizer follows from positive leakage coefficient. This proves all asserted spectral-subset value and equality characterizations, including exact quantitative certificate F*_γ−F_γ(Z)≥[γ−(γ−1)/k]L+(γ−1)Σ(B_ii−m)² for γ≥1; cross analogous.

To compute maximal subset score it suffices to consider the k+1 subsets I_h. In a list of sorted numbers, any function of selected k numbers that is symmetric and convex separately in each argument admits a maximizing subset consisting only of successive outer endpoints. Indeed start with some maximizing subset and the original full index interval. If it contains either endpoint, fix one endpoint as selected and remove it from interval. Otherwise choose any selected index, temporarily holding other k−1 selected entries fixed. Both interval endpoints are unused, and value at that interior selected entry is bounded by maximum of values of these endpoints by one-coordinate convexity. Replace with a best endpoint, retaining global maximal value, fix it and shrink interval. Repeat for remaining unfixed selected indices, allowing no replacement of previously fixed endpoints. At end exactly k successive outer choices have been made, so I_h for some h. Here γq−(γ−1)s²/k separately convex since quadratic coefficient γ−(γ−1)/k>0; and q−s²/k similarly coefficient1−1/k≥0. Ties and k=n cause no problem. Prefix/suffix sums produce all scores in O(k) further operations after sorting. This completes exact cross-term answer.

For scalar A every compression scalar hence T2=0. Conversely for non-scalar A select any two eigenvectors with unequal eigenvalues and k−2 others, rotate first two by angle π/4 to produce nonzero offdiag (λ_i−λ_j)/2. This corrects the necessity implicit in source Lemma4.5: the literal assertion that m≥k (largest magnitude multiplicity) forces T2=0 is false, e.g. one-edge graph A=[[0,1],[1,0]], k=n=2, m=2, Z=I; T2=2. The source eigenvector global optimality in that case remains true by §2. If its T2=0 assertion intended only for a chosen eigenbasis, it is trivial and holds for all m; our clarification is not an accepted erratum.

## 4. All local maxima for 0≤γ≤1

If γ<1, along basis rotations in a fixed subspace local maximizer must maximize Σ diagonal² locally. Necessarily B diagonal: if some B_ij≠0 for indices i≠j, rotate the i,j columns. The sum of their diagonal squares equals (B_ii+B_jj)²/2 + [(B_ii−B_jj)cos(2θ)+2B_ij sin(2θ)]²/2 (sign of sine may be reversed depending orientation, immaterial). At a local maximum at θ=0, derivative vanishes, forcing (B_ii−B_jj)B_ij=0. If unequal diagonal difference then B_ij=0; if equal and offdiag nonzero, any tiny nonzero θ improves. Thus local maximizer has diagonal B. When γ=1 basis arbitrary and we choose a rotated basis diagonalizing B for proof, since F invariant under basis rotations. 

For both cases stationarity for variations into outside subspace at such basis gives (I−P) AZ B=0 by gradient G=4AZB (for γ<1 at B diagonal the same derivative, since derivative of T2 is zero there; or directly derivative of diagonal squares). In detail vary one selected unit z_i toward any outside unit w, giving first derivative 4μ_i w^T A z_i. Thus every μ_i≠0 direction is an actual A-eigenvector. For any selected μ_i=0 with (I−P)Az_i≠0, rotate z_i toward normalized (I−P)Az_i. Then its new compression diagonal equals sin(2θ)⟨w,Az_i⟩+sin²θ⟨w,Aw⟩, nonzero for tiny θ. Other nonzero compression eigenvalues are unchanged and decoupled. Other selected zero directions may acquire off-diagonal entries from the rotation, but these contribute nonnegative squares with coefficient γ≥0. Thus the objective strictly improves, proving that P is invariant in this range.

At an invariant P rotate a selected eigenvector μ toward an unused eigenvector λ, changing that diagonal to μ cos²θ+λ sin²θ and leaving compression diagonal otherwise. For γ=1 basis irrelevant; γ<1 already diagonal. If μ>0 and λ>μ, or μ<0 and λ<μ, tiny angle improves squared value. If μ=0 and λ≠0 improvement quartic. Thus necessary conditions. Conversely if a selected eigenvalue is zero and all unused equal zero then every nonzero eigenvalue selected, hence global magnitude optimum. If no selected zeros, denote h positive and k−h negative; conditions mean selected positives are exactly h largest eigenvalues of A and selected negatives are k−h smallest (ties allowed). In a sufficiently small neighborhood compression eigenvalues maintain their signs. Cauchy interlacing bounds each positive eigenvalue from above by corresponding top eigenvalue, each negative from below by corresponding bottom eigenvalue. Thus tr B² cannot exceed its value at proposed subspace; F_γ≤tr B², equality at current basis for 0≤γ≤1. This proves sufficiency, including sign multiplicities. Local-maxima theorem for negative gamma not claimed; global result unaffected.

## 5. All local maxima for γ>1

Within fixed subspace, local maximizer must locally minimize diagonal squares. By the same two-column formula, if unequal diagonals with offdiag nonzero then derivative nonzero; if unequal diagonal and offdiag zero, any tiny rotation decreases squared difference. Thus all diagonals coincide (constant m), and objective attains f_γ(P) there. In local basis Z (constant diagonal), differential for variations of B is
  dF=2 tr[(γ B−(γ−1)m I) dB].
Diagonalize B in auxiliary basis, selected eigenvalues μ_i and unit columns u_i=Z v_i (v_i orthonormal coordinate eigenvectors). Grassmann variations of u_i into outside w while keeping original basis orientation by returning with the fixed auxiliary rotation give derivative 4(γμ_i−(γ−1)m)⟨w,A u_i⟩. Stationarity forces Au_i within P (hence μ_i u_i) for every c_i≠0. If some c_i=0 with nonzero outside component, rotate only u_i toward normalized outside image and return to original column coordinates. Compression perturbation ΔB has support in row and column i in the auxiliary basis; all other diagonal coordinates unchanged. Its linear term in differential at baseline is zero for all angles because gradient diagonal in auxiliary basis and its i coefficient zero. Its quadratic contribution in original coordinates is γ||ΔB||_F²−(γ−1)||diag ΔB||²≥||ΔB||_F², strictly positive because new i-th diagonal has nonzero linear change. This contradicts local max. Thus P invariant. This argument does not assume that flattening basis varies continuously with P.

At invariant P, rotate selected u_i toward unused A-eigenvector λ. ΔB in original coordinates is δ v_i v_i^T, δ=(λ−μ_i)sin²θ. Objective change has linear part 2γ c_i δ and strictly positive quadratic part at least δ². Therefore local-max condition exactly requires λ≤μ_i if c_i>0, λ≥μ_i if c_i<0, and λ=μ_i if c_i=0. To prove sufficiency, if all c_i nonzero, order μ descending. Those with c_i>0 form h first coordinates and c_i<0 the others. By condition they coincide with top h and bottom k−h A-eigenvalues, respectively. At nearby compression eigenvalues still ordered and close; interlacing bounds the first h from above by baseline μ_i and the others from below by μ_i. The function f(μ)=γΣ μ_i²−(γ−1)(Σ μ_i)²/k has gradient of fixed sign in each coordinate throughout a sufficiently small box around baseline (because every c_i nonzero). Hence componentwise comparison gives f(nearby)≤f(baseline). Since actual F≤f with equality at proposed constant-diagonal basis, local max proven. 

If any c_i=0, all such μ_i share value ℓ=βm, and all unused eigenvalues equal ℓ by hypothesis. Every other A-eigenvalue unequal to ℓ is included in P. Therefore rank(A−ℓ I)=number of selected μ_i≠ℓ. Every compression B'−ℓ I has rank at most that rank. By continuity the non-ℓ baseline eigenvalues stay separated from ℓ near the subspace, accounting for the entire rank budget, so remaining eigenvalues exactly ℓ near it. Top positive-c_i and bottom negative-c_i portions satisfy interlacing as before, and f has fixed-sign gradients in those coordinates on small neighborhood with ℓ coordinates fixed. This gives same local optimality. If all eigenvalues equal ℓ, trivial constant objective. For k=n, no outside variation and constant diagonal globally optimal in basis for γ>1, covered as well. This proves all local maxima for finite γ>1.

## Final exact scope

Global values, all global equality cases, and leakage certificate for every finite real γ, exact T2 global separate, local landscape **for finite γ≥0 only**; original source corresponds γ=1 and exact open bound T2. No local classification for negative γ or pure T2 promised. Source Conjecture1 follows classical compression credited; no first matrix theorem claim. New cross-term bound answers explicit secondary source gap. Neither discrete vertex assignment nor practical heuristic performance claimed. Independent reviews required.