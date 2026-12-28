# Critical beta-splitting trees: all superlinear clade powers and their conditional Gaussian coupling error

**Priority correction, 28 December 2026:** [Zixuan He, WRS-P006607-v1, 10 December 2026, Theorem 3 and Appendix A](https://worldresearchstate.com/research/papers/WRS-P006607/v/1/) already proves the first-order clade-power limits for fixed complex exponents, including all real superlinear exponents, their joint finite-exponent L² limits, the common exchangeable fragmentation integral, the mean and all mixed second moments. The distinct contributions here are uniformity on compact real superlinear ranges in all finite Lq, the compensator estimate, conditional mixed Gaussian next-order fluctuations with covariance through the fragmentation integral, and higher-order joint moment recursion beyond the prior first two moments. We do not claim a first resolution of Open Problem 16 or its superlinear portion. Existing Schubr/Shmalo balance-index prior remains credited. The mathematical proofs are unchanged.

Mathematical manuscript; two independent internal cold audits passed December 26, 2026. No external priority or acceptance claim. This is a distinct strengthening within the Aldous–Janson critical beta-splitting research program, not another first solution of the previously solved balance-index cases.

## 1. Source and precise prior boundary

Aldous–Janson, *The critical beta-splitting random tree II: Overview and open problems*, arXiv:2303.02529v3, https://arxiv.org/pdf/2303.02529v3, §4.8–4.9 and Appendix E, Open Problem 10 asks for the distributions of balance indices, including quadratic Colless and total cophenetic. Section 6.2 (p. 56), Open Problem 16, explicitly asks for the clade power sum. The result here strengthens the prior He fixed-complex-exponent first-order theorem in the real superlinear p>1 range, not all complex powers or real p≤1. The December 2026 author-posted Charkiewicz status sheet https://www.stat.berkeley.edu/~aldous/beta_bibliography.pdf has a different historical numbering and expressly does not certify all claims or comprehensively cover the new AI archives. Do not infer current openness from that sheet alone.

Material direct prior: Scott Schubr, *Limit laws for the B1, B2, Rogers, stairs, cophenetic and quartet balance indices of the critical beta-splitting tree*, LO-2026-0590, Edition 6 DOI 10.5281/zenodo.25638985, now also indexed Edition 7 DOI 10.5281/zenodo.25646369 (25 December 2026), https://research.luminaryoddities.org/list/new and https://research.luminaryoddities.org/LO-2026-0590/v/4. Its abstract expressly proves the normalized total cophenetic index L² convergence to the exchangeable fragmentation integral with mean 1/2 and variance 1/22, and credits Yitzchak Shmalo's earlier quadratic Colless limit theorem. Accordingly the p=2 first-order law, its first two moments, and equivalent quadratic Colless mean correction are NOT new claims here. Direct newest-edition full text was unavailable through the available ordinary web lookup, so we do not assert exhaustive comparison beyond the accessible abstracts. The exact general real-p process, conditional Gaussian next-order and mixed moment recursion below were not found in the conventional and targeted Luminary index searches. Prior gate remains provisional; no first-priority claim.

Aldous–Janson III, https://arxiv.org/pdf/2412.09655, Theorems 2.3–2.4 restriction consistency and growth, Theorem 4.2 paintbox, §4.5 dislocation measure (4.12)–(4.13), and Theorem 4.5 (4.4) are essential prior. They provide the canonical homogeneous fragmentation, with no erosion and conservative binary dislocation x,1−x at intensity dx/[2x(1−x)] on (0,1) (equivalently dx/[x(1−x)] on (1/2,1)), and the tagged mass Mellin formula. No novelty claimed for these primary tools or ordinary conditional Gaussian triangular-array arguments. Recent Chorbadzhiyska–Minchev–Savov arXiv:2608.18320 concerns leaf heights, occupation and maximum height; Ma arXiv:2609.14325 concerns extremal separation and clade count windows. No exact theorem below was located in their accessible scope. The repository's existing audited Open8 manuscript (Probability/Aldous-Janson-Beta-Splitting-Open8-Exact-All-Scale-Ansatz-20261226) gives expectation asymptotics of positive power weights via Mellin potential, not the present joint random laws; credit it, and credit the original prior tagged-mass formula.

## 2. Statement

Use the canonical exchangeable CTCS(n) restrictions to labels [n] of the infinite critical homogeneous fragmentation. The unlabelled or plane discrete splitting tree DTCS(n) is obtained by retaining the actual branch events and forgetting continuous lifetimes; any index depending only on clade sizes is unaffected by the ordering of labels. Let P_j(t) denote the positive asymptotic block masses of the infinite fragmentation at time t (any measurable enumeration). Their sum is one almost surely. Let H_m be the harmonic number (H_0=0).

For every real p>1, define the discrete additive clade power, its normalization, and the random continuum functional
    A_n(p) = (1/log n) Σ_{v internal in DTCS(n)} (m_v/n)^p,
    I(p) = ∫_0^∞ S_p(t) dt,       S_p(t)=Σ_j P_j(t)^p.
Here m_v is the entire clade size at the splitting node, including the root and excluding singleton leaves. The natural logarithm is used. These definitions apply on the same canonical probability space. For each n let
    B_n(p) = ∫_0^∞ Σ_{blocks of [n] of size m≥2}
                      (m/n)^p H_(m−1)/log n dt,
where the blocks are from CTCS(n) at time t.

For every compact interval K=[a,b]⊂(1,∞) and 1≤q<∞,
    || sup_(p∈K)|B_n(p)−I(p)| ||_q = O_(K,q)(1/log n),                (1)
    || sup_(p∈K)|A_n(p)−I(p)| ||_q = O_(K,q)(1/√log n).              (2)
In particular the entire p-indexed process converges in the uniform topology and every finite L^q. Smaller q>0 follow by monotonicity of norms.

Define G_n(p)=√log n [A_n(p)−I(p)]. Jointly with the random function I on (1,∞), G_n restricted to every such K converges in distribution in C(K) to a continuous conditional centered Gaussian process G with covariance
    E[G(p)G(q)|I] = I(p+q),        p,q>1.                             (3)
This convergence is stable relative to the sigma field generated by the continuum function I: for every bounded I-measurable random variable Z and bounded continuous f on C(K), E[Z f(G_n)]→E[Z E(f(G)|I)]. No stability relative to the entire infinite fragmentation sigma field is asserted. The Gaussian mixture is the next-order fluctuation of the finite discrete index around the *random* continuum limit in this specific natural coupled construction, not a CLT with deterministic centering of uncoupled marginal tree laws. All moments of finite collections converge jointly, including mixed moments with any fixed I-values; uniform supremum norms have bounded moments of every finite order. The assertion is not uniform as p approaches one.

The law of I has a finite explicit recursive mixed moment formula, which also determines its finite-dimensional laws. For a finite *indexed* set A of real exponents p_i>1 (allow repetitions), write P_A=Σ_{i∈A}p_i, m_A=E∏_{i∈A} I(p_i), m_empty=1, and φ(s)=ψ(1+s)−ψ(1). Let Beta(u,v)=Γ(u)Γ(v)/Γ(u+v). Then for nonempty A,
    m_A = [ Σ_{i∈A} m_(A\{i}) 
           + (1/2) Σ_{empty≠D⊊A} Beta(P_D,P_(A\D)) m_D m_(A\D) ]
          / φ(P_A−1).                                                (4)
In particular E I(p)=1/φ(p−1), and
    Cov(I(p),I(q)) =
      [φ(p−1)+φ(q−1)+Beta(p,q)−φ(p+q−1)]
       / [φ(p−1)φ(q−1)φ(p+q−1)].                                  (5)
For example E I(2)=1, Var I(2)=2/11 (both already prior as noted), and E I(4)=1/H_3=6/11. In the exact source indices, the next-order Gaussian mixture for normalized quadratic Colless is G(2), with conditional variance I(4) and unconditional variance 6/11; for normalized total cophenetic the limit next-order is G(2)/2, with unconditional variance 3/22. Those next-order statements are the p=2 specialization of the new general theorem, not first-order source resolution.

## 3. Uniform integrability of the fragmentation power sums

All statements assume n≥2. At fixed t, the paintbox theorem gives the joint law of empirical block frequencies and their limiting masses by conditionally iid multinomial allocations to masses (enumerated in ranked order or via any measurable order not depending on the sampled labels). This follows from the distributional paintbox representation because the asymptotic frequencies themselves are measurable functions of the infinite partition. In particular the tagged block mass P(t) containing a distinguished label has
    E P(t)^s = exp(−t φ(s)), s>0,
by source III Theorem 4.5. Conditional on its mass, its finite restriction size M(t)=1+Bin(n−1,P(t)). The conditional binomial can be justified directly by iid paintbox labels, even though fixed labels and ranked masses are not independent in the original realization. The distributional identity suffices for the following estimates in the canonical coupling.

For r>1 put
    S_{n,r}^+(t)=Σ_{finite blocks of size m≥2}(m/n)^r.
Both S_{n,r}^+(t) and S_r(t) are at most one. Uniformly in n≥2,
    E S_{n,r}^+(t)
    = E[(M(t)/n)^(r−1) 1_{M(t)≥2}]
    ≤ C_r exp(−t φ(min(r−1,1))).                                  (6)
Indeed if M≥2, M≤2(M−1). For exponent r−1≤1 use conditional Jensen on Bin(n−1,P)/n, giving ≤2^(r−1) P^(r−1). For exponent ≥1 use (M/n)^(r−1)≤M/n≤2(M−1)/n, giving ≤2P. The equality weights a block by its fraction of labels, and uses exchangeability. For the infinite process E S_r(t)=E P(t)^(r−1)=e^(−tφ(r−1)) exactly. Since all these sums lie in [0,1], for q≥1 their L^q norms are bounded by the qth roots of these estimates. Minkowski therefore gives uniformly bounded L^q norms of their time integrals over [0,∞), and exponentially decaying L^q norms for the integrals over [T,∞), with rates depending on r,q only. This justifies all subsequent integrals, including almost surely finite I(p).

Moreover p→I(p) is continuous almost surely on compact subsets of (1,∞): at fixed t the power sum is continuous by domination by the mass sum; in the time integral dominate by S_a(t) for p≥a. On a countable compact exhaustion this gives one continuous random function I. For q≥1,
    ||I(p)||_q ≤ ∫_0∞ exp(−t φ(p−1)/q)dt = q/φ(p−1).
Thus I(p) has a finite exponential moment at every sufficiently small positive parameter by the factorial series (k!≥(k/e)^k). Any finite vector has a joint moment generating function finite near zero by Hölder. Its mixed moments determine its distribution. The same estimates imply bounded moments of all continuous-time limiting Gaussian process covariances on compact exponent sets.

## 4. Uniform rate for the chronological compensator

Fix K=[a,b]⊂(1,∞), r=(1+a)/2>1, q≥1. First compare B_n(p) to the empirical integral ∫ S_{n,p}^+(t)dt. Uniformly for integers 2≤m≤n,
    |H_(m−1)−log n|≤C+|log(m/n)|.
For p≥a, z^p(1+|log z|)≤C_K z^r on 0<z≤1. Consequently
    sup_(p∈K) |B_n(p)−∫S_{n,p}^+(t)dt|
        ≤ C_K/log n ∫ S_{n,r}^+(t)dt.
Its L^q norm is O_(K,q)(1/log n) by (6).

Next compare empirical with continuum unweighted power integrals. At any fixed t write x_j for empirical frequencies including singleton blocks and y_j=P_j(t), in a common paintbox enumeration. Conditional on y, multinomial sampling gives
    E[Σ_j (x_j−y_j)^2 | y] = (1−Σ_j y_j²)/n ≤1/n.
For ε∈(0,1), split indices according to max(x_j,y_j)≤ε or >ε. Small indices satisfy Σ |x_j^p−y_j^p| ≤2 ε^(a−1), since Σ x_j=Σ y_j=1. Large indices number at most 2/ε, and derivative of z^p on [0,1] bounded by b uniformly p∈[a,b]. Their contribution is ≤ b√(2/ε) ||x−y||₂. Thus, taking ε=n^(-1/2),
    E sup_(p∈K)|Σ_j x_j^p−Σ_j y_j^p|
         ≤ C_K[n^(-(a−1)/2)+n^(-1/4)] ≤ C_K n^(−δ),
where δ=min((a−1)/2,1/4)>0. This estimate is uniform in t because no property of y beyond total mass one entered. The difference is bounded by 2, so its L^q norm ≤C_(K,q)n^(−δ/q). Removing empirical singleton terms changes the p-power sum by at most n^(1−a) at every fixed time. Do not integrate this bound over infinite time; use the following cutoff.

For T=C log n, Minkowski over t∈[0,T] bounds the L^q norm of the supremum of the integrated empirical-continuum difference by C_(K,q) T(n^(-δ/q)+n^(1−a)). For t>T the empirical sum **without singleton terms** is dominated by S_{n,a}^+; the continuum by S_a. Equation (6) bounds the L^q tails by C_(K,q)e^(−c_(K,q)T). Taking C sufficiently large (depending only on K,q) shows the combined error is even o(1/log n). All estimates concern time integrals of absolute errors; measurability of exponent sup follows continuity and countable dense subsets. Combining with harmonic bias proves (1) including the uniform supremum.

## 5. Conditional independent chronological clocks and first-order convergence

For a fixed n, the continuous tree is constructed by independent recursive split decisions with probabilities q(m,i)=m/[2H_(m−1)i(m−i)] and independent exponential holding time rate H_(m−1) for each nonsingleton block. Condition on the full finite labeled discrete tree structure (the sigma field of all split choices, not their times). Then the normalized lifetime variables E_v=H_(m_v−1) τ_v of every internal block are independent Exp(1). This is the exact CTCS(n) definition, preserved by the canonical restriction construction. In particular 
    B_n(p)=(1/log n)Σ_v (m_v/n)^p E_v,
    A_n(p)=E[B_n(p)|finite discrete tree].
No independence of these clocks across different n is needed or used.

Since sup_p B_n(p)≤B_n(a), (1) and the preceding integral bounds give all moments uniformly in n. Jensen conditional on shape gives E A_n(r)^q≤E B_n(r)^q≤C_(r,q) for every r>1, q≥1. Define the centered clock fluctuation
    M_n(p)=√log n [A_n(p)−B_n(p)]
          =Σ_v c_v(p)(1−E_v),   c_v(p)=(m_v/n)^p/√log n.
Conditionally on shape, this is a sum of independent centered variables with all moments. For q≥2, Rosenthal's inequality gives
    E[|Σ_v d_v(1−E_v)|^q | shape] ≤ C_q (Σ_v d_v²)^(q/2),
since the q-power coefficient sum is no greater than the q/2-power of the squared coefficient sum. For d_v=c_v(p), squared sum is A_n(2p)≤A_n(2a). For d_v=∂_p c_v(p)=c_v(p)log(m_v/n), one has |d_v|≤C_K (m_v/n)^r/√log n, so squared sum≤C_K A_n(2r). Thus all L^q norms of M_n(p) and its derivative in p are uniformly bounded on K, for q≥2. The elementary C¹ inequality sup_K |M_n|≤|M_n(a)|+∫_a^b|∂_p M_n|dp and Minkowski give uniform supremum moments to every fixed order. This and (1) prove (2).

The same calculation for d_v=c_v(p)−c_v(p') uses |d_v|≤C_K |p−p'|(m_v/n)^r/√log n and yields
    E|M_n(p)−M_n(p')|^q ≤ C_(K,q)|p−p'|^q, q≥2.                     (7)
Consequently M_n is tight in C(K) by the ordinary Kolmogorov criterion on a one-dimensional compact parameter interval. The residual G_n−M_n=√log n (B_n−I) tends uniformly to zero in all finite L^q by (1). This proves tightness and uniform moment bounds for G_n, and establishes that its non-negligible second-order term really is the independent finite-tree clock difference. We do not misidentify this as a deterministic-centering CLT of the discrete shape alone.

## 6. Conditional mixed Gaussian limit and stable joint law

Fix p_1,...,p_d in (1,∞) and a real coefficient vector θ. Conditional on the finite discrete tree, θ·M_n is a sum of independent centered unit-exponential-minus-one variables with deterministic signed coefficients
    d_v=Σ_i θ_i (m_v/n)^(p_i)/√log n.
They satisfy max_v |d_v|≤Σ_i|θ_i|/√log n and
    Σ_v d_v² = Σ_(i,j) θ_i θ_j A_n(p_i+p_j).
By (2), the latter converges in probability to V_θ=Σ_(i,j)θ_iθ_j I(p_i+p_j). The characteristic function of 1−Exp(1) has Taylor log equal −s²/2+O(|s|³) near zero. Thus conditional characteristic function
    E[e^(i θ·M_n)|shape]
        = exp(−(1/2)Σ_v d_v² + O(Σ_v |d_v|³)).
The absolute size of the complex remainder is bounded by C max|d_v| Σ d_v², tending to zero in probability by tightness of the variance proxy. Consequently the conditional characteristic function converges in probability, hence in L¹ because its modulus is at most one, to exp(−V_θ/2).

There is an important dependence issue: the continuum I is not independent of the finite clocks or measurable with respect to the finite discrete tree. To establish the asserted joint convergence, for any finite list of additional exponents s_j>1 replace I(s_j) in a bounded continuous test by A_n(s_j), incurring vanishing expectation error by (2), tightness and uniform continuity on large compact sets. The substituted test is a finite shape function. Taking its product with the conditional characteristic function and applying the preceding convergence gives
    E[g((I(s_j))) e^(iθ·M_n)] →
       E[g((I(s_j))) e^(−V_θ/2)].
The same holds with G_n by its negligible residual. This proves finite-dimensional joint convergence with I, with no false assertion of independence from the full fragmentation.

The kernel (p,p')↦I(p+p') is positive semidefinite for each realization:
    Σ θ_i θ_j I(p_i+p_j)
       =∫_0∞Σ_j (Σ_i θ_i P_j(t)^(p_i))² dt ≥0.
One concrete construction is conditionally on the full mass process take independent standard white noises W_j on time for a measurable ranked enumeration and define G(p)=Σ_j∫_0∞ P_j(t)^p dW_j(t). Square integrability for each p is exactly I(2p)<∞. The conditional law depends only on I. For p,p'∈K the increment conditional variance is bounded by C_K |p−p'|² I(2r) using the derivative bound above. Conditional Gaussian moment estimates, (3) and the finite moments of I imply a continuous version via Kolmogorov. This construction uses fresh auxiliary randomness, not the original finite clocks; it describes only the limiting law.

Tightness in C(K) from (7) now upgrades the finite-dimensional joint convergence to the process law with any finite collection of I(s_j). To see stable convergence relative to σ(I), I is a continuous function on (1,∞), hence its sigma field generated by a countable dense exponent set. Every bounded I-measurable variable Z can be approximated in L¹ by bounded conditional expectations on increasing finite exponent sets and then by bounded continuous functions of the respective finite-dimensional vectors (regularity of finite Borel laws). The uniform bound of any bounded continuous test f on C(K) makes the approximation errors uniformly small in n and in the limit. Joint convergence with each finite I list therefore gives precisely the stable identity in the statement. No assertion about the entire underlying fragmentation sigma field follows from this argument. All mixed moments of finite-dimensional vectors, with fixed continuum I values, converge by joint weak convergence and the higher uniform moment bounds from §3–5 (use Hölder). The supremum norm has all finite-order bounded moments as claimed; convergence of its moments follows too if desired by continuity of the norm and higher UI.

## 7. Explicit mixed moments of the continuum functional

Use the binary dislocation intensity ν(dx)=dx/[2x(1−x)] on (0,1), with unordered pair counted symmetrically once. It satisfies ∫min(x,1−x)ν(dx)<∞. For p>1,
    ∫[1−x^p−(1−x)^p]ν(dx)
       =∫_0^1 [1−x^(p−1)]/(1−x) dx
       =φ(p−1).
The first equality uses 1−x^p−(1−x)^p = x(1−x^(p−1))+(1−x)(1−(1−x)^(p−1)), then symmetry. Hence all normalization factors match source III.

For a conservative ranked mass sequence u=(u_j), let F_A(u) be the conditional expected product of future integrated powers of independent descendant fragmentations on its blocks. Fragmentation branching and scaling in mass (time remains unchanged since the fragmentation is homogeneous) give
    F_A(u)=E ∏_{i∈A} [Σ_j u_j^(p_i) I_j(p_i)],
where different j carry iid copies of the entire I-field; indices assigned to the same j use the same copy. Absolute convergence and all moments follow from Minkowski and Σ u_j^(p_i)≤1. Expand as sum over partitions of the finite index set A into groups assigned to distinct blocks: coefficient for group D is m_D and the mass term is u_j^(P_D). Thus F_A is a finite polynomial in the power sums S_P(u)=Σ_j u_j^P for P a sum of exponents. One can make this explicit by inclusion-exclusion over equality of block indices; the unrestricted products of power sums correspond to all assignments, and removing coincidences is finite Möbius inversion on set partitions. All powers involved exceed one. In particular F_A is bounded and continuous in ℓ¹ on the mass simplex. At the initial single block e=(1,0,...) its value is m_A.

For completeness the generator of each such polynomial is well-defined despite infinite dislocation rate. Splitting a block u_j into u_j x and u_j(1−x) changes a power sum S_P by u_j^P d_P(x), where d_P=x^P+(1−x)^P−1 satisfies |d_P(x)|≤C_P min(x,1−x). Expand differences of products of power sums (which are each in [0,1]); the absolute sum over blocks and intensity is bounded because ∑u_j^P≤1 and ∫min(x,1−x)ν finite. The generator is again a finite polynomial in power sums, by summing the expansion over blocks, hence bounded continuous in ℓ¹. The compensated jump formula for these finite-variation observables (or truncation of the dislocation intensity and passage using absolute expected summability) gives Dynkin's formula. In the infinite fragmentation at t↓0, the mass of a tagged block tends to one by the source subordinator's càdlàg behavior, hence its largest ranked mass tends to one and the whole mass vector tends to e in ℓ¹ almost surely. Consequently
    lim_{t↓0} (E F_A(P(t))−m_A)/t = (L F_A)(e).
No derivative of infinite product or unbounded rate integrand is assumed.

Compute this generator explicitly at e. After a split to x,1−x, all future integrals come from two independent copies:
    F_A(x,1−x)=Σ_(D⊆A) x^(P_D)(1−x)^(P_(A\D)) m_D m_(A\D),
where empty exponent sum is zero. The terms D=empty,A together, after subtracting m_A, integrate to −φ(P_A−1)m_A. All other terms integrate to Beta(P_D,P_(A\D))/2 times their moment coefficients. Therefore
    (L F_A)(e)= −φ(P_A−1)m_A
           +(1/2) Σ_(empty≠D⊊A) Beta(P_D,P_(A\D))m_D m_(A\D).

On the other hand, split each I_i into initial short integral J_i(t)=∫_0^t S_(p_i)(s)ds and future integral R_i(t), which conditionally on P(t) has the branching representation defining F. Then 0≤J_i≤t and J_i/t→1 almost surely as t↓0 by P(t)→e. Expand the product ∏(J_i+R_i), use conditional future moments F_D(P(t)), bounded uniformly over P(t), and the multi-J terms divided by t tend to zero. Single-J terms divided by t converge in expectation to m_(A\{i}) by dominated convergence and continuity of F. The no-J term is E F_A(P(t)). Hence
    lim_{t↓0} [m_A−E F_A(P(t))]/t=Σ_i m_(A\{i}).
Equate generator derivatives to prove (4). This recursion uses strictly smaller index sets on the right, including repeated exponents with multiplicity; all beta and digamma denominators are strictly positive. Together with the exponential moments from §3 it is an exact finite calculation of each finite-dimensional moment and determines the law.

For |A|=1, m_i=1/φ(p_i−1). For two exponents p,q the two ordered proper subsets contribute one full Beta(p,q)m_p m_q, giving
    E I(p)I(q) = [φ(p−1)+φ(q−1)+Beta(p,q)]/
                 [φ(p−1)φ(q−1)φ(p+q−1)].
Subtract product of means to obtain (5). At p=q=2, φ(1)=1, φ(3)=11/6, Beta(2,2)=1/6 gives second raw moment 13/11 and variance 2/11, agreeing with the already known exact first-order result. The mixed Gaussian next-order covariance is random; its mean equals 1/φ(p+q−1), and diagonal strictly positive because initial S_(2p) tends to one and its time integral is positive. This also certifies optimality of the order 1/√log n in (2) at each fixed exponent with q≥1, by convergence of absolute moments to those of a nonzero Gaussian mixture.

## 8. Source index specialization and scope

Let Φ_n be total cophenetic index counting summed depth of pair MRCA with root at zero, QC_n quadratic Colless Σ(m_left−m_right)², and S_n Sackin summed leaf depth. For any full binary tree, each unordered pair of leaves with MRCA at depth d is counted in exactly d+1 clades in Σ_v binom(m_v,2); also Σ_v m_v = S_n. Thus
    Σ_v m_v²=2Φ_n+n(n−1)+S_n.
Every pair appears across the children of exactly its MRCA, so Σ_v m_left m_right=binom(n,2), and QC_n=Σ_v m_v²−2n(n−1)=2Φ_n+S_n−n(n−1).
These identities are prior (also explicit in *Basis statistics for phylogenetic tree shape: tree balance formulas beyond expectations*, https://pmc.ncbi.nlm.nih.gov/articles/PMC13735027/pdf/, Appendix A.11 & Prop4.1). No novelty claimed for them. Deterministically S_n≤n(n−1), since each leaf depth≤n−1. Therefore
    √log n [QC_n/(n² log n)−I(2)] − G_n(2) →0
deterministically, and also
    √log n [Φ_n/(n² log n)−I(2)/2] − G_n(2)/2 →0.
Apply the canonical coupled limit already proved. The unconditional second-order variances converge to E I(4)=6/11 and (1/4)E I(4)=3/22 respectively, and all moments/joint convergence hold. The leading laws are prior Shmalo and Schubr; only second-order and the broader process/recursive moments are candidate distinct conclusions.

This work does not give an uncoupled deterministic-centering normal law for the source balance indices, nor a separate resolution of all parts of Open Problem 10, which already has extensive new prior. It gives a general continuum random-limit fluctuation theorem in the original canonical CTCS coupling, valid for all compact real superlinear power ranges, with quantitative rates and finite mixed moments. No claim at p=1 or varying p_n→1, no unconditional joint stable result relative to the full fragmentation beyond σ(I), no external priority guarantee.
