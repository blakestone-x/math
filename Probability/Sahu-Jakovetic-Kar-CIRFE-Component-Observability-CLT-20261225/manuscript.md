# Exact structural observability and componentwise fluctuations of the CIRFE distributed estimator

**Internally mathematically reviewed manuscript, December 25, 2026.** We resolve the explicitly posed necessary-condition question for CIRFE's assumption A5, giving a compressed sensing rank criterion, its exact bipartite structural version and minimal sensor augmentation. We also identify a concrete counterexample to the all-interested-agent averaging step in the public source proof of its CLT and give the correct componentwise limit theorem, including the exact biased limit when A5 fails. All statements are mathematical properties of abstract stochastic recursions. No physical system validation, external acceptance, or formal verification claimed. Two independent internal mathematical PASS reviews.

## 1. Source and scope

Anit Kumar Sahu, Dušan Jakovetić and Soummya Kar, *CIRFE: A Distributed Random Fields Estimator*, IEEE Trans. Signal Process. 66 (2018), DOI 10.1109/TSP.2018.2863646, public arXiv:1802.04943v2, https://arxiv.org/pdf/1802.04943v2 . Section 3 after the contribution discussion (physical PDF p.8) explicitly leaves open a necessary condition for A5 in terms of the communication graph, sensing structure, and interest sets. A5 is Eq(14), physical p.13. Lemma 3.4 (physical p.15) proves that connectivity of every induced interest graph plus global observability suffices; it is not asserted necessary. The discussion immediately afterward observes the difficulty of relaxing connectivity because sensing equations couple coordinates. The main CIRFE update is Eq(13), with masked Laplacian Eq(11). Theorems 4.1–4.3 give consistency, MSE rate and a proposed CLT. In the public arXiv version, the proof of Theorem 4.3 (physical pp.22–26) treats the induced graphs as connected because a sufficient condition for A5 establishes that. Its all-interested-agent residual bound Eq(64), physical pp.25–26, in fact fails when A5 holds but an induced graph is disconnected. We give a counterexample under all original assumptions, in a particularly favorable independent-noise setup, and the correct limit based on connected components. This is a correction candidate to the precise accessible version, not an author-accepted erratum.

The first author's 2018 CMU thesis (public institutional PDF https://s3-eu-west-1.amazonaws.com/pstorage-cmu-348901238291901/13786916/Sahu_cmu_0041E_10326.pdf) repeats the open structural question in Chapter 7, printed p.108 (physical p.121), Assumption 7.4.3 and the connectedness assumption in proof of Theorem 7.5.3, Appendix F, printed p.268 (physical p.281). Thus the accessible thesis has the same issue in that proof. The full final publisher version was not independently extracted; we explicitly limit the source-equation correction to the checked public arXiv/thesis versions.

## 2. Setup in the exact active coordinate space

There are n agents and p real unknown coordinates θ∈R^p. The source uses p=n for clarity and explicitly allows general p. Agent i has nonempty interest set I_i⊆[p], local observations y_i(t)=H_i θ+γ_i(t) with H_i an m_i×p deterministic real matrix and every nonzero column indexed in I_i (source A3). Noise covariance R_i is positive definite. Let

    Aset={(i,r): r∈I_i},     d=|Aset|.

Use R^d with standard coordinates indexed by Aset rather than the source's zero-padded N² space S_P; insertion/deletion of inactive zero coordinates is an isometry. Define the active truth vector θ^* by θ^*_{i,r}=θ_r. Let ℓ(t) be the active masked Laplacian of the communication graph at t, i.e., it has the nonnegative quadratic form

    x^T ℓ(t) x = Σ_{edges {i,j} at t} Σ_{r∈I_i∩I_j}
                          (x_{i,r}−x_{j,r})².                       (1)

This is exactly restriction of source LP(t) in Eq(11). The graphs are simple undirected, hence the operators are symmetric positive semidefinite and uniformly bounded in norm. Put L=E ℓ(t). The mean communication graph G has edge iff its occurrence probability is positive (equivalently negative off-diagonal entry of its average ordinary Laplacian). For each coordinate r, let G_r be the graph of G induced on V_r={i:r∈I_i}. Empty V_r can be omitted; in the globally observable source every r occurs at least once. Let C_{r,k} be all its nonempty connected components, including isolated vertices. Write q for the total number of these components over coordinates.

Define H_active:R^d→⊕_i R^{m_i} to be block diagonal by agents, each block equal to H_i restricted to I_i. Define R=diag(R_1,...,R_n) and

    S=R^−1/2 H_active,     Q=S^T S=H_active^T R^−1 H_active.

Thus R is the algorithm's chosen positive definite noise weighting; positivity of Q is unaffected by the actual covariance across agents. The active form of source Eq(13) is

    x(t+1)=x(t)−β_t ℓ(t)x(t)
                    +α_t H_active^T R^−1 (y(t)−H_active x(t)),      (2)

where y stacks y_i. Note ℓ(t)θ^*=0 and H_active θ^* stacks H_i θ by the interest containment assumption. Let e(t)=x(t)−θ^*. Then

    e(t+1)=(I−β_t ℓ(t)−α_t Q)e(t)+α_t ξ(t),
    ξ(t)=H_active^T R^−1 γ(t).                                      (3)

For the dynamic statements below, assume the pair of graph and stacked noise vectors is independent identically distributed over time (contemporaneous correlation between graph and noise permitted), independent of the deterministic starting vector, with E γ(t)=0 and finite second moment. The original paper assumes iid graph and temporal iid noise with 2+ε moment; we specify the joint iid version explicitly to avoid inferring joint independence from only componentwise independence. If the noises are independent across agents and their covariance matrices are R_i, then Cov ξ=Q, but we do not need this restriction. Write Ξ=Cov ξ. The stepsizes are

    α_t=a/(t+1),     β_t=b/(t+1)^δ,    a,b>0,   0<δ<1.               (4)

The source takes a smaller δ range for its CLT and stronger gain requirements A6. For consistency and exact biased limit only (4) is needed. For the CLT we use δ<1/2 and a spectral gain stated precisely below.

## 3. Exact structural criterion for A5

Define a q-column matrix M from the network, interest sets and original sensing matrices: its columns are indexed by (r,k), one per connected component C_{r,k}, and its rows by all observation channels (i,s), 1≤s≤m_i. Set

    M_{(i,s),(r,k)} =
        (H_i)_{s,r}  if i∈C_{r,k}, and 0 otherwise.                  (5)

**Theorem 1.** Source A5 holds if and only if rank M=q. This applies to any fixed real H_i satisfying the interest constraint, without a genericity assumption. In particular it gives an exact finite necessary and sufficient condition in terms of the three structures specified in the source question. Mere observability of each coordinate somewhere in every component is necessary but not sufficient when sensing equations couple coordinates.

Proof. Permute the active variables by coordinate r. Equation (1) and nonnegative mean edge weights identify L as the block sum of the ordinary positively weighted Laplacians of G_r. Therefore ker L is exactly the vectors constant independently on each C_{r,k}. Define Z:R^q→R^d by

    (Z u)_{i,r}=u_{r,k} for the unique component C_{r,k} containing i.

This is injective and im Z=ker L. Direct multiplication gives H_active Z=M. Since R is positive definite, ker Q=ker H_active. The source A5 is positive definiteness on the active space of K=c L+Q for c=β_0/α_0>0. For a sum of PSD matrices, ker(cL+Q)=ker L∩ker Q (vanishing squared energies), which by the above equals Z ker M. Since finite-dimensional PSD matrices are positive definite exactly when their kernel is zero, A5 holds iff ker M=0. No numerical conditioning assumption is implicit.

This also shows that the value of c>0 cannot affect whether A5 holds. It may affect the positive lower constant in A5, but cannot repair a rank deficit. If every G_r is connected, there is one component column per used coordinate, and M equals the ordinary stacked sensing matrix on those coordinates. Thus this criterion specializes exactly to the source's Lemma 3.4 under global observability, and extends it to all disconnected component patterns.

A quantitative version is useful. Let D_c=diag(|C_{r,k}|) and U=Z D_c^−1/2, so U has orthonormal columns spanning ker L. Under A5 let s>0 be the smallest singular value of S U, let M_0=||S||, and, if L has a positive eigenvalue, let ℓ>0 be its smallest positive eigenvalue. Decompose x=x_0+x_1 with x_0∈ker L, x_1⊥ker L. Then

    ||x_0|| ≤ (1/s)(||Sx||+M_0||x_1||),
    ||x||² ≤ (2/s²)||Sx||²+(1+2M_0²/s²)||x_1||².

Combining this with x^T Lx≥ℓ||x_1||² yields the explicit A5 bound

    λ_min(c L+Q) ≥ min(s²/2, cℓ/(1+2M_0²/s²)).                     (6)

If L=0 the second summand in the decomposition is absent and the exact lower bound is s². This includes isolated-agent/component cases. Formula (6) uses no global graph connectivity as an additional requirement.

**Corollary 2 (structural and repair versions).** If the numerical sensing values vary freely in a given zero pattern, with one independently variable coefficient for each permitted nonzero H_i(s,r), A5 holds for generic choices iff the bipartite graph between the q component columns and the observation rows in (5) admits a matching saturating all component columns. The edges are exactly the permitted nonzero entries of (5). Equivalently, for every subset U of component columns, at least |U| observation rows have a permitted incidence to U. More generally the generic rank of M is its maximum matching size.

This is the standard structural rank theorem, applied to the exact compressed matrix (5). A proof is one line: a nonzero p×p minor needs a permutation of permitted entries (a matching); any existing matching yields a determinant polynomial with a monomial that cannot cancel, because its independently free variables are distinct. The polynomial vanishes on a Lebesgue null set. Hall's theorem supplies the saturating criterion. Each original observation coefficient appears in just one compressed entry, so the independence-of-variables hypothesis is legitimate when the coefficients are freely chosen. If coefficients are constrained by extra relations, this generic statement need not hold, and the numerical rank criterion remains exact.

For fixed deterministic incomplete sensing, if one may add a new scalar observation measuring any single coordinate already of interest at its agent, keeping all graph and interest sets fixed, the minimal number of additional scalar observations needed to enforce A5 is exactly

    q−rank M.

Every added observation adds at most one rank. Conversely choose unit coordinate rows in R^q extending the current row span to all of R^q; this is possible by taking a basis of its quotient generated by the standard basis vectors. The selected row (r,k) is realized by a new observation of coordinate r at any one vertex of C_{r,k}. Its only nonzero compressed coefficient belongs to that component. Thus exactly the rank deficit observations suffice. For generic patterns, start with a maximum matching and add such rows for unmatched component columns; this attains the corresponding matching deficit. The claim counts additional scalar observation channels, not additional agents or graph edges.

A small failure of naive componentwise observability illustrates the importance of row coupling: two component columns can both have nonzero appearances but only in the same one observation row, which has rank one. Even multiple rows may give identical numerical combinations. Hall and rank capture these distinct obstructions.

## 4. Exact dynamic limit both with and without A5

Let

    W = ker L ∩ ker Q = Z ker M,
    Π_W = orthogonal projection onto W.

**Theorem 3.** Under the dynamic conditions of §2 and (4), for any deterministic starting estimate,

    e(t) → Π_W e(0) almost surely and in L².                         (7)

Hence the CIRFE recursion is consistent for every initial estimate and every θ if and only if A5 holds. Even when A5 fails, the particular start is consistent exactly when Π_W(x(0)−θ^*)=0. This is a necessity for the actual recursion, not an information-theoretic impossibility for arbitrary alternative communication protocols.

Proof. For v∈ker L, E(v^T ℓ(t)v)=0; nonnegative energies imply ℓ(t)v=0 almost surely. Taking a finite basis of W and all integer times gives this simultaneously for W on a single full-probability event. If v∈ker Q, then H_active v=0 and hence v^T ξ(t)=0 identically. Symmetry of the matrices implies projection onto W of the recursion (3) is fixed: Π_W e(t)=Π_W e(0). The orthogonal complement W^⊥ is invariant under all these matrices almost surely and contains ξ(t). Subtract the fixed projection; write z(t)=(I−Π_W)e(t), satisfying the same recursion on W^⊥.

If W^⊥ is zero there is nothing to prove. Otherwise L+Q is positive definite there with smallest eigenvalue c>0. For large t, since β_t≥α_t (ratio→∞), the conditional mean drift Sbar_t=β_t L+α_t Q satisfies z^T Sbar_t z≥c α_t||z||². For each graph realization define S_t=β_t ℓ(t)+α_t Q. Uniform boundedness and steps→0 give ||S_t||≤1/2 eventually. Using E[ξ(t)|past]=0 and the inequality ||S_t z−α_t ξ||²≤2||S_t z||²+2α_t²||ξ||² with ||S_t z||²≤||S_t|| z^T S_t z, one obtains

    E[||z(t+1)||² | past] ≤ (1−c α_t)||z(t)||²+C α_t².               (8)

This argument does not require same-time graph/noise independence. By the Robbins–Siegmund almost-supermartingale convergence criterion, since Σα_t²<∞, ||z(t)||² has an almost sure limit and Σα_t ||z(t)||²<∞. As Σα_t=∞, the limit must be zero. The same scalar recurrence for expectations converges to zero: if α_t shrinking, the deterministic perturbation Cα_t² is eventually ≤ε c α_t for every ε>0, so compare the limsup to ε by the contracting product and let ε→0. Finite early time moments follow from bounded graph operators and finite noise second moment. This proves (7) and boundedness of sup_t E||z(t)||². The consistency necessity is immediate by choosing a starting error with any nonzero component in W when W is nontrivial.

Thus the source's strong-consistency conclusion holds under a strictly weaker gain assumption than used for its O(1/t) MSE and CLT; this distinction does not assert improved behavior of algorithm variants with estimated R, nonlinear sensors, or time-varying interest sets.

## 5. Correct CLT for the identifiable component averages

Let U_0 be any isometry onto ker L∩W^⊥: its columns are an orthonormal basis of the remaining component-constant subspace. Under A5, W=0 and one may use U_0=U=Z D_c^−1/2 from §3. Define

    B=U_0^T Q U_0,    Ξ_0=U_0^T Ξ U_0.

If U_0 has at least one column, B is positive definite: otherwise some nonzero vector of ker L∩W^⊥ would be in ker Q=W on ker L. If it has no columns, the limiting covariance below is zero and the gain condition involving B is vacuous.

**Theorem 4.** Assume 0<δ<1/2 in (4), and if B is nonempty suppose aλ_min(B)>1/2. Then

    sqrt(t) [e(t)−Π_W e(0)] ⇒ N(0, U_0 Σ U_0^T),                  (9)

and t times the second-moment matrix of the centered error converges to the same covariance, where Σ is the unique symmetric solution of

    (aB−I/2)Σ + Σ(aB−I/2)=a² Ξ_0.                             (10)

Consequently the centered MSE is O(1/t). In the independent-across-agents matched-covariance case Ξ=Q, so the equation simplifies to Σ=a² B(2aB−I)^−1. For connected induced interest graphs under A5, component indicators are exactly the usual normalized all-interested-agent averages. For disconnected induced graphs, averaging is per *connected component*, not over all agents interested in the coordinate.

The source's A6 gain is stronger than needed here when A5 holds: its A5 constant c_1 satisfies c_1≤λ_min(U^T Q U), by restricting the quadratic form in A5 to ker L. Thus a c_1≥1 implies aλ_min(B)≥1>1/2. The source β exponent range is also strictly less than 1/2. We use finite second moments and joint iid innovations, not the stronger 2+ε moment, for this L²/distributional result.

### 5.1. Transverse fast estimate

Subtract the invariant W error as before. Write z(t)=U_0 u(t)+v(t), where v(t) belongs to (ker L)^⊥ and u(t)=U_0^T z(t). If L has no positive eigenvalues then v=0; otherwise let ℓ>0 be its smallest positive eigenvalue. For all graph realizations on the full-probability event, ℓ(t) annihilates ker L, by the same nonnegative energy argument as in §4. Thus v evolves according to

    v(t+1)=v(t)−β_t ℓ(t)v(t)
           −α_t P_fast Q (v(t)+U_0 u(t)) + α_t P_fast ξ(t),

where P_fast is orthogonal projection onto (ker L)^⊥. Expand its squared norm conditionally on the past. The conditional linear terms give at most

    ||v||²−2β_t ℓ||v||²−2α_t v^T Q v
               +2α_t ||Q|| ||v|| ||u||,

since E ξ=0. Bound the cross term by (ℓβ_t/2)||v||²+C α_t² β_t^−1 ||u||². The conditional squared size of the total increment is at most

    C β_t² E[||ℓ(t)v||² | past]
       + C α_t² (||v||²+||u||²+1),

using the finite operator norms and noise variance. Because ℓ(t) is bounded PSD, E||ℓ(t)v||²≤C v^T L v and this term, or simply its uniform bound Cβ_t²||v||², is absorbed by the negative β drift for large t. Likewise α_t²||v||² is absorbed. The negative Q term may be dropped. From §4 sup_t E||u(t)||²<∞. Taking expectation yields

    w(t+1)≤(1−cβ_t)w(t)+C α_t²/β_t,
    w(t)=E||v(t)||².                                                (11)

A direct induction with barrier C'(t+1)^(−2+2δ) proves w(t)=O(t^(−2+2δ)): multiplying the barrier by cβ_t produces order t^(−2+δ), the same as forcing and strictly larger in order than its one-step derivative t^(−3+2δ) since δ<1. Choose C' large enough to dominate the forcing, and then increase it for finitely many early times. In particular for δ<1/2,

    sqrt(t) v(t) →0 in L².                                         (12)

### 5.2. Slow average and negligible forcing

Projection onto U_0 gives exactly

    u(t+1)=(I−a B/(t+1))u(t)+(a/(t+1))ζ(t)−(a/(t+1)) U_0^T Q v(t),
    ζ(t)=U_0^T ξ(t).

The innovations ζ(t) are iid centered vectors with covariance Ξ_0. Compare to baseline ũ(t) with the same initial state and innovations, suppressing only the last forcing term. For every large index s, diagonalizing aB shows the norm of the deterministic propagator from s to t is at most C((s+1)/(t+1))^r, with r=aλ_min(B)>1/2. Indeed each diagonal product Π_{k=s+1}^{t}(1−a λ_i(B)/k) has this bound by log(1−x)≤−x once k is large; finitely many earlier terms contribute a fixed factor. Minkowski's inequality in L², Duhamel summation of the forcing, and (11) show

    ||u(t)−ũ(t)||_{L²}
        ≤ C(t+1)^−r [1+Σ_{s=1}^{t}(s+1)^(r−2+δ)].                (13)

Multiplying by sqrt t tends to zero: if r−1+δ<0 the series bounded; if equal zero it is O(log t); if positive it is O(t^(r−1+δ)), giving O(t^(−1/2+δ)). The first two cases vanish by r>1/2. If U_0 has zero columns this entire step is absent.

### 5.3. Baseline Gaussian limit and exact covariance

For completeness this is the elementary linear stochastic approximation CLT. Choose an orthogonal eigenbasis of B, with eigenvalues λ_i>0 and exponents r_i=aλ_i>1/2. In that basis, ũ_i(t) is its vanishing initial contribution plus a triangular array of independent noise terms. The coefficient of ζ_i(s) is

    w_i(t,s)= a/(s+1) Π_{k=s+2}^{t} (1−r_i/k),

for 0≤s≤t−1. Empty product is one, and changing a finite initial index does not affect the asymptotics. For s+1≥ε t, this product equals ((s+1)/t)^{r_i}(1+o(1)) uniformly, by summing log(1−r_i/k)=−r_i/k+O(k^−2). Everywhere it is bounded in absolute value by C((s+1)/t)^{r_i}; finite early factors can be included in C. As all r_i>1/2,

    max_s sqrt(t)|w_i(t,s)| →0,
    t Σ_s w_i(t,s)w_j(t,s) → a²/(r_i+r_j−1).

The second formula follows by Riemann sum for s≥εt and then bounding earlier terms by C t^{1−r_i−r_j} Σ_{s<εt}(s+1)^{r_i+r_j−2}≤C ε^{r_i+r_j−1}+o(1). The maximal coefficient and bounded summed square coefficients imply the Lindeberg condition for every linear combination of the finite-dimensional vector, because the iid noise has finite second moment. The deterministic initial contribution after sqrt t vanishes by r_i>1/2. The Lindeberg triangular-array CLT and Cramér–Wold yield a centered Gaussian with (i,j) covariance a² (Ξ_0 in this eigenbasis)_{ij}/(r_i+r_j−1). The same variance calculation proves convergence of scaled second moments. This is exactly the solution of (10), unique since r_i+r_j−1>0. Combining (12)–(13) gives (9) and the second-moment conclusion, because the L² difference after sqrt t vanishes and the baseline L² norms are bounded. This completes the theorem.

## 6. Explicit counterexample to the accessible source's all-interested averaging CLT step

Take n=p=3, deterministic path 1−2−3. Put

    I_1={1}, I_2={2}, I_3={1,3};
    H_1=[1,0,0], H_2=[0,1,0], H_3=[[1,0,0],[0,0,1]].

Use independent standard Gaussian noises across all observation channels and times, with identity local R_i. Choose a=b=1 and e.g. δ=1/8 (source A1 allows any ε>0; take ε=2 so source δ<1/2−1/4=1/4). Every agent's observation support is contained in its interest set, and the ordinary mean graph is connected. Global information matrix Σ_i H_i^T H_i=diag(2,1,1) is positive definite. For active slots [(1,1),(2,2),(3,1),(3,3)], no edge has a shared coordinate interest, so ℓ(t)=L=0. Every slot has its own directly observing channel, so H_active=I_4 and Q=I_4. Consequently A5 holds with c_1=1, indeed its quadratic form is exactly ||y||² on the active space. The A6 requirement a min{λ_min(global information),c_1,β_0^−1}≥1 holds with equality. All original conditions A1–A6 are therefore satisfied, including the strict permitted β-decay exponent and independent Gaussian observations.

Nevertheless graph G_1 (induced on agents 1 and 3) has two isolated components. Equation (2) reduces for each active slot to ordinary independent scalar running sample means: with α_t=1/(t+1), the estimate at time t≥1 is the arithmetic mean of its first t observations, independent of its initial estimate. Thus if Z_1(t) and Z_3(t) denote the two agents' estimates of θ_1,

    sqrt(t)(Z_1(t)−θ_1, Z_3(t)−θ_1) ~ N(0,I_2)

exactly at every t≥1. The global-interested-party average A(t)=[Z_1(t)+Z_3(t)]/2 has variance 1/(2t), whereas each individual estimate has variance 1/t, and their scaled difference has variance two. The difference between either scaled estimate and the scaled global average has variance 1/2, not zero.

In the public arXiv source proof of Theorem 4.3, define the all-interested-agent residual for coordinate i as in Eq(57), then Eq(64) asserts that residual multiplied by (t+1)^δ_0 tends almost surely to zero for some δ_0>1/2 (their following Eq(65) likewise uses a faster-than-root-t consensus residual). For the two isolated components in this example, sqrt(t) times the residual is a fixed nondegenerate Gaussian in distribution for every t. It cannot even converge to zero in probability. This directly refutes that proof assertion under its stated hypotheses, and the covariance description using only the global interest count Q_1=2 yields the wrong individual fluctuations if lifted from a common coordinate average. The unpadded active limit in Theorem 4 above is I_4 in this example, in agreement with the exact sample means.

The failure is not in the source's consistency theorem nor in its sufficient condition (connected induced graphs): these hold in the example or are valid as sufficient conditions. Rather, positive innovation on each of several disconnected components permits consistency but does not impose root-t consensus across them. The source proof assumes a connectivity property that its stated A5 need not enforce; the correct slow coordinates are the connected components from (5). Changing to the component basis repairs that issue while permitting every A5-observable pattern.

## 7. Prior and limitations

The source already proves sufficiency via connected induced graphs, and explicitly raises the necessary-condition question in the public version and the first author's thesis. The generic-rank equals maximum-matching statement for independent free coefficients is standard structural matrix theory (and Hall's theorem), not a newly claimed combinatorial principle; the exact compression (5) is its application to the particular A5 model. The PSD-sum kernel argument and Robbins–Siegmund criterion are established methods. The linear triangular-array CLT likewise is classical; the componentwise slow/fast decomposition and exact structural characterization correct the source's connectivity gap.

Internal exact repository search arXiv:1802.04943 returned zero before this work. Independent direct WRS title/summary catalogue (approximately 12,447 works) exact 1802.04943, CIRFE and structural observability covariance returned zero. Conventional indexed searches for CIRFE A5 necessary/sufficient, rank-based component observability, and covariance correction located the source, the first author's thesis and adjacent structural observability literature, not an exact matching result. Indexed queries targeting Zenodo, certXiv, Hexagon, EvidencePress and itsdavis yielded no matching result; coverage is incomplete. The accessible full thesis was inspected at the exact question and repeated proof issue. Final publisher version not independently extracted, so no claim is made that a publisher has or has not corrected this issue. No first-general structural observability theorem, arbitrary non-CIRFE algorithm impossibility, time-varying interest sets, learned-noise-covariance CLT, or physical-network performance is asserted. The exact underlying candidate (26,234 UTF-8 bytes, SHA-256 bd1a75b28088f6467e015eeb6ee89ce285783ba52288763e4dca0559d628ac3f) received two independent internal mathematical PASS reviews, supplied as director-review.md (2,112 bytes) and independent-review.md (7,630 bytes, SHA-256 beaa06ffd92761a4399f858f48761af6ab08bcd055f5ae2bb046610504f6fbf6). The exact mathematical statements and proof, including the explicit counterexample to Eq(64)–(65) of the checked public arXiv/thesis versions, are unchanged; only the opening and closing review status paragraphs have changed. These are internal AI mathematical reviews, not external expert acceptance, peer review, a publisher-confirmed correction, or formal proof verification. Priority provisional.
