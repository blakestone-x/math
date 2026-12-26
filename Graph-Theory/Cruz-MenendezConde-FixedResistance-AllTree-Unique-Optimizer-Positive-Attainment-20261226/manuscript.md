# Fixed-resistance algebraic connectivity: exact all-path optimizer, tree convexity, nonattainment on double stars

**Post-audit status (December 26, 2026):** Mathematical proof completed two independent cold checks, [independent-audit.md](independent-audit.md) and [geometry-audit.md](geometry-audit.md). Pre-status proof SHA-256 04c4a6f51ea840e5d706881ed077a1a460207f928ed07a96060f2795e857d878. Candidate wording below describes prior audit status and is superseded for internal mathematical review only. External verification and first-priority status remain outstanding. [Priority review](priority-screen.md).

Candidate 26 December 2026. Cruz Ortega and Menéndez-Conde Lara, *Maximal algebraic connectivity for paths with fixed total resistance*, Pesquimat 26(2) (2023), 11–24, DOI 10.15381/pesquimat.v26i2.24218, arXiv:2306.08187v1. Source §5 Eq(3) (journal Eq(4)) maximizes λ₂ under fixed total effective resistance, conjectures an automorphism-invariant maximizer in general, and explicitly indicates that obtaining an exact answer for all paths P_n seems difficult (journal Spanish text p17). Source Theorems5.1,5.5 and Corollaries5.2,5.6 give P3,P4 and are credited. IMPORTANT PRIOR: TrueTuring already refuted the general invariance conjecture on K₂,₃ and has further K₂,m and tripartite results (https://www.trureturing.org/research/cruz-menendez-2023-fiedler-resistance-invariant-weights/ and https://www.trureturing.org/knowledge/node/fa1c78bf0d0d231a8e6d85fefd276c447345fb6d77b201d7580c5d47ce15bd77/). We do not claim the original general conjecture as a new solve. Distinct exact results here: all paths, all trees as a convex SDP, and failure of existence of ANY finite positive maximizer already on symmetric double stars. Direct focused current source/title/author and TrueTuring searches did not find these exact tree/path results; live repository exact arXiv ID search returned no code hits at 18:35 UTC. No first-priority certification, external acceptance or formalization yet.

## 1. Tree inverse-Laplacian formula, compact SDP, symmetry

Let G be a finite tree on n≥2 vertices. Each edge e has finite positive conductance c_e, resistance r_e=1/c_e. L=Σ c_e (e_i−e_j)(e_i−e_j)^T, with kernel span(1). Fix total resistance K>0, the sum over unordered distinct vertex pairs. Put T=K/n. For each edge, let S_e be either side of the cut made by deleting e and b_e=1_{S_e}−|S_e|1/n. Write a_e=||b_e||²=|S_e|(n−|S_e|)/n, independent of chosen side.

Then exactly
 L^+=M(r):=Σ_e r_e b_e b_e^T,   Tr M=Σ_e r_e a_e=T,
 λ₂(L)=1/λ_max M.                                            (1)
For proof, each pair resistance is the sum of edge resistances along its unique tree path (source Corollary4.4 for paths; same series argument on trees, or use unique unit current). For arbitrary x∈1^⊥, solve Lu=x. The net current across edge e is Σ_{i∈S_e}x_i by summing conservation, and its energy contribution is r_e (Σ_{i∈S_e}x_i)^2. Thus x^T L^+ x = Σ r_e (b_e^T x)^2. Both sides vanish on constants and polarization proves matrix identity. Trace follows; equivalent K=Σ_e |S_e|(n−|S_e|)r_e=n Tr L^+, as in source Eq(1). The spectral identity follows by reciprocal eigenvalues on 1^⊥.

Let B_e=b_e b_e^T/a_e and w_e=r_e a_e/T. The closed simplex w≥0, Σw=1 parameterizes the limiting compact resistance class (zero r means divergent conductance, NOT deleted edge). Exact positive-weights supremum:
 sup_{c_e∈(0,∞),R=K} λ₂(L) = 1/(T t_G),
 t_G=min_{w∈Δ} λ_max(Σ w_e B_e)
     =max_{X≥0,Tr X=1, X1=0} min_e b_e^T X b_e/a_e.            (2)
The finite-dimensional compact convex minimax identity follows from λ_max over density matrices X on 1^⊥ and Sion or elementary SDP duality. The closed-simplex min exists, positive simplex dense; trace=1 and PSD ensure objective ≥1/(n−1)>0, so reciprocal and supremum valid. A positive optimum exists iff an optimizer of the closed SDP is interior. Equivalently, a positive w is optimal iff there is a PSD trace-one X supported in the top eigenspace of Σw_eB_e and with all Tr(XB_e) equal to its top eigenvalue: the usual exact minimax saddle condition (at positive w all min coefficients active). No computational complexity claim.

Each automorphism sends cut matrices by orthogonal conjugacy and preserves a_e. Averaging all automorphism images of any resistance assignment preserves T; convexity of λ_max in the affine inverse M proves the averaged resistances (and hence reciprocal conductances) no worse. Thus every finite tree has automorphism-invariant maximizing sequences, and IF a positive finite maximizer exists, an invariant one exists. This does not prove attainment; §3 shows it can fail. For general cycles the affine inverse argument is not valid, and the prior general conjecture is false.

## 2. Exact unique positive optimizer on every path and its logarithmic improvement

Let P_n have vertices 1,…,n, and edge i joining i,i+1. Put
 g_i=√(i(n−i)/n) for i=0,…,n,  g_0=g_n=0,
 u_i=g_i−g_{i−1} for 1≤i≤n,
 S=Σ_{i=1}^n u_i²>0.
Then for every n≥2 and total resistance K>0,
 max λ₂ = n S/K,     max λ₂ R=n S.                          (3)
The optimizer is unique and is exactly
 r_i=(K/(nS)) (2g_i−g_{i−1}−g_{i+1})/g_i,  1≤i<n,           (4)
 c_i=1/r_i.
All r_i positive, and both weights invariant under reversal. In particular for the source constraint K=R(P_n)=n(n²−1)/6, max λ₂=6S/(n²−1).

Proof. Choose S_i={1,…,i} in (1), so a_i=g_i² and b_i centered prefix vector. The fixed u is centered by telescoping and has b_i^T u=g_i. Therefore for ANY resistance vector satisfying trace T,
 u^T M u = Σ r_i g_i² =T, hence λ_max M≥T/S.
The function x↦sqrt(x(n−x)/n) is strictly concave on [0,n]; for example its square is strictly concave nonnegative and sqrt is increasing concave. Thus q_i=u_i−u_{i+1}=2g_i−g_{i−1}−g_{i+1}>0. Choose r_i=(T/S)q_i/g_i. Summation by parts gives Σ_{i=1}^{n−1}g_i q_i=Σ_{i=1}^n u_i²=S, since g_i−g_{i−1}=u_i and endpoints zero. Hence exact trace T. For each i<n,
 (Mu)_i−(Mu)_{i+1}=r_i g_i=(T/S)(u_i−u_{i+1}),
 because b_j coordinate difference is δ_{ij}. Both Mu and u centered, so Mu=(T/S)u.

This eigenvalue is largest, not merely a stationary one. Let C have columns sqrt(r_i)b_i. Its Gram entries for i≤j are sqrt(r_i r_j)i(n−j)/n>0. The positive vector C^T u has entries sqrt(r_i)g_i>0 and is an eigenvector of C^TC with eigenvalue T/S. By Perron–Frobenius for an entrywise strictly positive real matrix, that eigenvalue is its largest. Nonzero eigenvalues of CC^T=M agree with those of C^TC. Hence desired equality λ_max=T/S. Conversely a resistance vector attaining the lower Rayleigh bound must have Mu=(T/S)u; coordinate differences force each r_i uniquely as in (4). This proves global uniqueness over positive weights (and closed simplex too). For n2 S=1, product nS=2 is trivial. For n3 S=4/3, product4 and unweighted r1=r2 at K4, exactly source Cor5.2. For n4 S=5−2√3, product20−8√3 and K10 optimum 2−4√3/5, exactly source Cor5.6. Thus prior solved n3,4 credited, distinct n general.

Asymptotic S=(1/2)log n+O(1). By reflection u_{n+1−i}=−u_i. For 1≤i≤floor(n/2),
 u_i=(1−(2i−1)/n)/(√i sqrt(1−i/n)+√(i−1)sqrt(1−(i−1)/n)).
Compared to h_i=√i−√(i−1)=1/(√i+√(i−1)), this is h_i[1+O(i/n)] uniformly on this half range: denominator factor between sqrt(1−i/n) and1, numerator factor differs from1 by at most 2i/n, and denominator factor bounded away from0. Also h_i²=1/(4i)+O(i^-2) uniformly (i1 absorbed), h_i²≤1/i. Thus Σ_{i≤n/2}|u_i²−h_i²|=O(1), and half sum=(1/4)log n+O(1). If n odd the central u is zero. Therefore
 max λ₂ R=(n/2)log n+O(n).
For fixed source normalization R(P_n)=n(n²−1)/6, max λ₂=(3 log n+O(1))/n² compared with unweighted λ₂=2−2cos(π/n)~π²/n². The improvement factor is asymptotic (3/π²)log n (all logarithms natural). This is a genuine growing factor, not a finite numerical tweak.

## 3. Nonattainment on every balanced double star with ≥2 leaves at each hub

Take n=2m+2, m≥2. Two hubs joined by one bridge each have m private leaves. For every fixed K>0 no positive finite conductance assignment maximizes λ₂ under R=K, not just no invariant optimum. Its exact supremum is
 sup λ₂ R = 2m(n−1),                                        (5)
and in the compactified resistance class the unique optimum is all leaf resistances equal, bridge resistance zero. Thus the literal max in source Eq(3) does not always exist even on trees.

By §1 every candidate can be averaged over automorphisms without increasing λ_max M; the averaged r is a common leaf resistance r and bridge resistance s. For positive weights both positive. Write b_leaf as centered singleton and b_bridge as centered vector of one whole hub side (m+1 vertices), so
 T=A r+B s,  A=2m(n−1)/n, B=n/4.
Let u be +1/sqrt(2m) on one side's leaves, −1/sqrt(2m) on the other side's leaves, zero on both hubs. It is unit centered. Its total squared inner product with singleton leaf vectors is 1 and squared bridge inner product is m/2. Thus
 λ_max M≥r+(m/2)s =T/A+[m/2−B/A]s.
Here coefficient strictly positive because A m/2>B, equivalent 4m²(n−1)>n²; for m≥2, m²≥m+1 and n−1=2m+1>m+1, giving strict inequality after n²=4(m+1)². Hence EVERY positive assignment (average first) has λ_max>T/A. In the limit s↓0 with r=(T−Bs)/A, M at s0 is r times the leaf-cut Gram operator. The Gram of 2m centered singleton vectors equals I_{2m}−J_{2m}/n; largest eigenvalue 1, so λ_max=T/A is attained in the closure. Equations (2) and (5) follow.

Uniqueness in closure: for any optimizing resistance vector, averaging preserves its bridge r; the strict previous lower bound shows bridge r=0. Let t=2m≥4 and leaf resistances r_1,…,r_t, sum=T n/(n−1). Restrict the quadratic form M to W={x supported on leaves, sum x_i=0}. There it is Σ r_i x_i²; its trace on W is (1−1/t)Σ r_i, since diagonal of the orthogonal projection onto W within leaf space is 1−1/t. Consequently average eigenvalue of this restriction is Σ r_i/t=T/A, already the global largest eigenvalue. Thus all its eigenvalues equal T/A. Testing x=(e_i−e_j)/sqrt2 shows (r_i+r_j)/2=T/A for all distinct i,j; as t≥3 every r_i is uniquely T/A. Conversely precisely this boundary vector attains the inf proven above. The physical interpretation of boundary is an infinitely strong bridge, not a zero-conductance connected support, and original source weights are positive finite. There is no assumption that the closed compactified matrix is the pseudoinverse of a finite Laplacian; it is explicitly the limit of the inverse matrices. This distinguishes the new obstruction from existing TrueTuring asymmetric K₂,₃ (which has finite feasible improvement over the invariant value).

## 4. Scope

These proofs do not claim that the original universal conjecture is open (see TrueTuring direct refutation) or that we first refuted it. We give a general exact tree reformulation and two substantial family solutions not found in focused prior checks, including a separate nonexistence obstruction and all-path explicit logarithmic-connectivity gain under the exact source resistance budget. Direct source journal abstract and §5 explicitly give only P3,P4; general path formula (3)-(4) is distinct. No general cyclic graph solution, no full all-tree positivity criterion in combinatorial terms, no engineering measurement, no external acceptance.