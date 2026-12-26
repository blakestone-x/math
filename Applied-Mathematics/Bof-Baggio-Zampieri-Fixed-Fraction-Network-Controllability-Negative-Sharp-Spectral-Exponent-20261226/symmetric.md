# Fixed-fraction control can require diverging energy: lazy weighted random walks and sharp spectral-concentration exponent

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `6abdd57ff7730432df2621c6c09a1c780c3e04e6853d05e7e7e010ed43a580a5`. 


Internally audited; no first-priority, apparatus, implementation, or external acceptance claim. 

## 1. Source and exact question

Nicoletta Bof, Giacomo Baggio and Sandro Zampieri, *On the Role of Network Centrality in the Controllability of Complex Networks*, arXiv:1509.04154v2, 4 April 2016, https://arxiv.org/pdf/1509.04154; IEEE Transactions on Control of Network Systems 4(3), 2017. Assumption1: nonnegative irreducible marginally Schur-stable A. Their Section III considers x(t+1)=Ax(t)+B_K u(t), where B_K has standard basis columns at controlled sites. Their Gramian W_{K,T}=∑_{t=0}^{T−1} A^t B_K B_K^T (A^T)^t. The source's optimally placed controllability measure Λ(A,m) is maximum over |K|=m and T∈N of λ_min(W_{K,T}); below write supremum over T because for a monotone increasing finite-horizon Gramian its limit need not be attained at finite T. Any upper bound for the supremum applies to every horizon and to source's expression.

Section VI, printed p8, explicitly asks whether a fixed controlled proportion m=an with 0<a<1 ensures Λ bounded away from zero as dimension increases. We answer the literal general claim *negatively*, and more importantly also show failure in their actual Example2 random-network family: column-stochastic lazy walk on weighted undirected Erdős–Rényi graph with edge probability p=c log n/n, c>1, independent weights in a fixed positive bounded interval on each edge, and fixed laziness 0<α<1 (§V Eqs13,17). Source Remark4 established divergence for m=o(n); we prove it for every fixed proportion m/n→a<1 even with that laziness. Source Theorem1 / Proposition1 and earlier F. Pasqualetti, S. Zampieri, F. Bullo, *Controllability Metrics, Limitations and Algorithms for Complex Networks*, arXiv:1308.1201, already provide related norm-based Krylov rank upper bounds for stable/symmetric systems and examples of *certain* fixed-fraction networks with bounded energy. We credit their approach. The distinction here is control of all but a narrowing nonprincipal spectral band around the nonzero lazy eigenvalue, using annihilation of shifted powers; source's coarse bound at fixed laziness uses a quantity bounded away from one but not tending to zero, so does not yield the asserted failure for linear m. We also prove the exact best exponent for the resulting spectral-band upper bound by explicit strictly positive controllable stochastic matrices. Same-author Baggio–Zampieri 2024 DOI10.1109/TCNS.2023.3312251 addresses continuous-time single-input exponents, not our fixed-fraction discrete lazy setting. Their 2022 review *Energy-Aware Controllability of Complex Networks* and the single-input study are related prior.

Random matrix input: A. S. Bandeira and R. van Handel, *Sharp nonasymptotic bounds on the norm of random matrices with independent entries*, arXiv:1408.6185, Annals of Probability (2016), Corollary3.12 and Remark3.13 handle bounded independent centered entries on/above diagonal (including nonsymmetric scalar distributions). We use their bound as a theorem, not a new random matrix estimate.

Repo exact source ID 1509.04154 returned no matches. Conventional direct original title, author publication list, fixed-fraction energy question, weighted lazy Erdős–Rényi, and Gramian spectral concentration searches located above works, not exact quantitative negative result or matching positive-network spectral-band construction. Priority remains provisional. No claim that every fixed-fraction network is difficult, nor that already studied special constant-energy examples are incorrect.

## 2. General deterministic theorem

For symmetric nonnegative stochastic H of size n with a unit eigenvector u for eigenvalue1, assume H u=u and
     E=H−uu^T,    ||E||_2≤ε≤1/2.
Let S=αI+(1−α)H for fixed α∈[0,1). Fix 1≤m≤n−1 and set
     r= floor((n−2)/m) = ceil((n−1)/m)−1.
Then uniformly all K⊆[n], |K|=m, and T≥1,
     λ_min(W_{K,T}(S)) ≤ C_{α,r} ε^{2r},                         (1)
where C_{α,r} finite depends only on α,r. Here r=0 is allowed, and ε^0=1. If r≥1 and ε=0 the right side is zero. In particular when m/n→a∈(0,1), r is uniformly bounded and eventually ≥1, so any ε→0 forces Λ→0.

The same bound holds for reversible column-stochastic A=C D^{-1} with C symmetric nonnegative and D=diag(degrees)>0, taking H=D^{-1/2} C D^{-1/2} and normalized PF eigenvector u=D^{1/2}1/||D^{1/2}1||. For S_col=αI+(1−α)A the right side is multiplied by d_max/d_min. This includes the exact source normalization. Symmetric stochastic H≥0 was convenient but the spectral statement needs only symmetric H, H u=u and remainder norm bound.

### Proof (shifted Krylov observation)

Choose a unit vector x∈u^⊥ annihilating B_K^T E^j x for j=0,…,r−1. There are at most rm linear constraints in the n−1 dimensional subspace, and rm≤n−2, so a nonzero x exists. For r=0 there are no such constraints. Since E u=0 and H restricted to u⊥ equals E, one has
    S^t x = (αI+(1−α)E)^t x 
          = ∑_{j=0}^t binom(t,j) α^{t−j}(1−α)^j E^j x.
All terms with j<r vanish after applying B_K^T. For t<r, observation is zero. For t≥r, using ||B_K^T||≤1,
    ||B_K^T S^t x|| ≤ ∑_{j=r}^t binom(t,j) α^{t−j}[(1−α)ε]^j
                    ≤ binom(t,r)[(1−α)ε]^r [α+(1−α)ε]^{t−r}.        (2)
The inequality uses binom(t,j)≤binom(t,r)binom(t−r,j−r), from marking r of the j choices. All factors are nonnegative and the binomial theorem applies, with 0^0=1 for α=0. For ε≤1/2 the geometric factor ρ:=α+(1−α)/2=(1+α)/2<1. Therefore
    x^T W_{K,T} x = ∑_{t<T} ||B_K^T S^t x||²
      ≤ ε^{2r}(1−α)^{2r}∑_{k=0}^∞ binom(k+r,r)^2 ρ^{2k}.
This convergent power series gives C_{α,r}. For ε=0 the conclusion follows directly from observations or limit. Taking Rayleigh quotient proves (1).

For reversible column model, S_col=D^{1/2} S D^{-1/2}. Put y=D^{-1/2}x where x is the unit witness above. Then y^T S_col^t B_K = x^T S^t D^{-1/2} B_K; D^{-1/2} B_K=B_K D_K^{-1/2} for diagonal submatrix D_K. Thus energy ≤d_min^{-1} C_{α,r} ε^{2r}, and ||y||²≥d_max^{-1}; normalized Rayleigh quotient multiplies by ratio. This verifies orientation and uses no choice of K independent of graph. All times covered.

## 3. Exact source weighted lazy E-R family: negative even with linear actuator budget

Fix c>1, 0<a_0≤b_0<∞, and any fixed weight law W supported in [a_0,b_0] (in source uniform). For independently chosen undirected edges on n vertices, each present with probability p_n≥c log n/n and absent otherwise, let C_ij=C_ji be independently sampled weight W on present edges and zero on absent. No loops. Write d_i=∑ C_ij and D=diag(d_i), and A=C D^{-1} on positive-degree event. Let α∈[0,1) fixed. Then with probability tending to one the graph is connected, and simultaneously
     d_max/d_min ≤ C_c,a0,b0,
     ||H−uu^T||_2 ≤ C_c,a0,b0 / √(n p_n).                       (3)
Here H=D^{-1/2} C D^{-1/2} and u=D^{1/2}1/||D^{1/2}1||.

Proof: connectivity is the standard Erdős–Rényi threshold for p≥c log n/n (source Example2 also cites it). Degree count distribution Bin(n−1,p). For any c>1 choose small positive η with c(1−η+η log η)>1, allowing slack in (n−1)/n. Chernoff lower bound P(deg_i≤η(n−1)p)≤exp(−(n−1)p (1−η+η log η)); union over n gives whp min degree count≥η(n−1)p. Upper bound analog using large fixed M with c(M log M−M+1)>1, gives max count≤M(n−1)p whp. Multiplying by [a_0,b_0] yields d_min≥C np, d_max≤C np.

Put μ=E W>0. Then E C=μp(J−I). The centered independent entries X_ij=C_ij−E C_ij for i≤j have |X_ij|≤b_0 and variance≤b_0² p, diagonal zero. Bandeira–van Handel Cor3.12 with Remark3.13 directly gives
    P(||X|| ≥ C b_0 √(np)+t) ≤ n exp(−t²/(C' b_0²)).
Choose t=C'' b_0√(log n) and p≥c log n/n. Thus ||X||≤C b_0√(np) whp. The normalized matrix is
    H = μp D^{-1/2} J D^{-1/2} + D^{-1/2}(X−μp I)D^{-1/2}.
The first term is positive semidefinite rank one; the second has norm at most (||X||+μp)/d_min=O((np)^−1/2). On connected graph H has simple top eigenvalue1, PF vector u stated. By Weyl inequalities, all other eigenvalues have absolute value ≤ norm of second term: top rank-one matrix has zeros in positions2…n, and eigenvalue perturbation bounded by norm. Equivalently E=H−uu^T has exactly these eigenvalues and zero at u, proving (3). This argument does not approximate individual degrees by their means; minimum degree and rank-one decomposition suffice. Conditioning on connected event (whose probability tends to one) preserves the whp assertions, matching source nomenclature.

Together (1) and (3) show for every fixed m=m_n with m/n→a∈(0,1),
    Λ(A_α,m) = O[(np_n)^−r_n] whp, 
    r_n=floor((n−2)/m_n).                                      (4)
Since r_n bounded and eventually≥1, the constants can be taken uniform and Λ→0 whp. For the actual source p_n=c log n/n, gives at least O(1/log n), with exact stronger upper exponent r_n. If 1/a is not an integer then r_n eventually floor(1/a); at reciprocal proportions retain exact integer formula rather than assert a universal limit. For fixed a with m=⌊an⌋ the formula explicitly covers rounding. This remains true when control set and horizon are chosen adaptively *after seeing the entire graph*, because the deterministic bound is uniform all K,T. It is not a lower bound on random Gramian, and does not require graphs be controllable in the algebraic sense: singular Gramian also means infinite worst-case energy.

The fixed proportion hypothesis is therefore insufficient even in the cited random-network family. The lower bound on worst-case energy, when finite, is at least a constant times (np)^r_n. If singular, the worst-case energy is infinite. No claim that this rate is exact for random graphs.

## 4. Matching exponent on strictly positive, controllable, symmetric stochastic examples

We prove that r in (1) cannot be increased in a universal upper bound using only spectral-band radius ε, actuator count m and fixed α. For each n≥2, 1≤m<n, construct H_ε strictly positive symmetric stochastic, with nonprincipal norm≤ε, and one controlled set K of m sites such that
     Λ((1−α)H_ε+αI,m) ≥ c_{α,r}(1−m/n) ε^{2r}                 (5)
for sufficiently large finite horizon (bound constants depend only on α,r, not n,ε). Thus for fixed fractions bounded away from 1, (1) and (5) give sharp ε exponent, with examples realizable for arbitrarily small positive ε<1/n. In particular we exhibit actual controllable examples; the negative result does not rely purely on exactly singular complete networks.

Construction: u=1/√n and P=uu^T. Fix K arbitrary of size m. The vectors (I−P)e_k for k∈K span an m-dimensional subspace R0 of u⊥, since any linear combination of e_k supported on K parallel to u must vanish (m<n). Their Gram matrix B_K^T (I−P) B_K = I_m−(1/n)11^T, minimal eigenvalue 1−m/n>0. Choose an orthonormal basis w_1,…,w_m of R0 and complete it to a real orthonormal basis of u⊥. Partition these n−1 vectors into m chains, each starting at a distinct w_i, successive length ℓ_i between1 and r+1=ceil((n−1)/m), with total n−1. Such a partition exists by distributing extra basis vectors as evenly as possible. Define self-adjoint Q with Q u=0; on each chain it is the path adjacency with offdiagonal weights 1/3, zero diagonal. Thus ||Q||≤2/3≤1 because row absolute sums≤2/3 in this basis, and Q maps u⊥ to itself. Set H_ε=P+εQ. In standard coordinates, each entry is ≥1/n−ε||Q||>0 for 0<ε<1/n. H_ε symmetric, H_ε1=1, hence strictly positive stochastic, irreducible, primitive and marginally stable. Its nonprincipal operator norm≤ε (indeed for r≥1 comparable ε due a chain of length≥2). All assumptions hold.

Observation equivalence on u⊥: for z∈u⊥, B_K^T z is obtained from its orthogonal projection onto R0 by an invertible coefficient matrix of minimal singular value √(1−m/n), by Gram matrix above. For each chain length ℓ, its root observations Q^j z for j=0,…,ℓ−1 have coefficient matrix triangular when ordered by path distance from root: entry at distance d is zero if d>j, and (1/3)^j when d=j, as only one path of minimal length exists. Hence this square matrix is invertible. Since ℓ≤r+1 fixed, the smallest singular values of these finitely many matrices have a positive minimum depending only on r. Combining chains (sum of squares, separate roots) yields
    ∑_{j=0}^r ||B_K^T Q^j z||² ≥ c_r(1−m/n)||z||², z∈u⊥.      (6)
For S_ε=αI+(1−α)H_ε, its restriction to u⊥ is αI+(1−α)εQ. The t=0,…,r output vector is the fixed lower-triangular binomial transform M of the j=0,…,r vector of ε^j B_K^T Q^j z, with entries M_{tj}=binom(t,j)α^{t−j}(1−α)^j for j≤t. Its diagonal ((1−α)^t)_t is strictly positive, so M invertible, its smallest singular value depends only on α,r. Since ε≤1, each ε^{2j}≥ε^{2r} for j≤r. Consequently
    ∑_{t=0}^r ||B_K^T S_ε^t z||² ≥ L ||z||²,
    L=c'_{α,r}(1−m/n)ε^{2r}, z∈u⊥.                            (7)
This already proves positive controllability on the nonprincipal subspace.

Full dimension including u: write arbitrary x=h u+z with z∈u⊥. Since S_ε u=u and ||B_K^T u||²=m/n=:a, for any T≥r+1,
    x^T W_{K,T} x 
      = T a h²+2h∑_{t<T} ⟨B_K^T u,B_K^T S_ε^t z⟩
        +∑_{t<T}||B_K^T S_ε^t z||².
On u⊥, ||S_ε||≤ρ=(1+α)/2<1 as ε≤1/2. Absolute cross sum ≤√a ||z||/(1−ρ). By elementary 2uv bound,
    x^T W_{K,T} x ≥ (T a/2)h² + [L−2/(T(1−ρ)²)] ||z||².
Choose finite integer T≥r+1 with T a≥L and T≥4/[L(1−ρ)²]. Then full Gramian≥(L/2) I. This proves (5) and exact standard controllability of the selected pair. No interchange of singular limit and horizon: for each ε>0 a suitable finite horizon is explicitly bounded. For fixed a∈(0,1), one obtains constants independent of n, and (1),(5) match in ε exponent. r=0 also valid (all chains length1, Q=0); this boundary is not the fixed-proportion regime as n increases.

Notice that the admissible ε range in the matching construction is O(1/n), which is entirely sufficient to prove sharp universal exponent as the spectral width shrinks; it does NOT prove matching random E-R lower at ε∼1/√log n. The source family's negative upper bound is independent of the construction.

## 5. Consequence and scope

The obstruction is not merely sparse actuator count. When almost all nonstationary eigenmodes of a reversible walk are concentrated in a shrinking band around a single contraction (the lazy eigenvalue α), a fixed fraction of actuators cannot distinguish all state directions with bounded worst-case energy. The number r counts how many shifted Krylov blocks fit before spanning the nonprincipal n−1 dimensional subspace. Reversibility condition ratio makes the result coordinate-correct for column-stochastic dynamics. This mathematically resolves the negative fixed-fraction question and strengthens it to the actual weighted lazy E-R example; it is not a physical experiment, exact random Gramian rate, or an estimate for nonlinear or adversarially time-varying inputs. Related earlier rank bounds, random matrix concentration and positive fixed-fraction special examples are explicitly credited. No submission or external priority claim made.
