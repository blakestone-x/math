# The anisotropic range is not determined by the averaged speed: all-γ layered counterexamples and failure of a fixed normalized limit

Mathematical manuscript independently cold-audited twice internally; no external peer review or priority certification. Primary source E. Csáki and A. Földes, *Some Open Questions About the Anisotropic Random Walks*, Entropy 26 (2024),1082, DOI10.3390/e26121082, §5 Question 10, https://www.mdpi.com/1099-4300/26/12/1082. The authors ask how to generalize the periodic expected range and strong law to nonperiodic environments assuming only γ>1. This is an exploratory question, not a literal conjecture asserting the same constant. We prove that even its leading mean coefficient cannot be determined by γ alone, and under only that averaged condition the normalized range need not have any limit in probability or expectation. The periodic range constant is classical Roerdink–Shuler; the source credits Nándori for the periodic LLN. The anisotropic walk scaling law under averaged conditions is prior and not itself the result here. The exact finite-row and HPHC range theorems in the two accompanying manuscripts address distinct Questions 11/12. Conventional exact-source/author and nonperiodic anisotropic range queries found the source and its earlier survey arXiv1501.02966, but no matching counterexample; priority provisional. Live repo commit searches "anisotropic range", "nonperiodic range", and "Csaki Foldes range" returned zero matches before freeze. No external edits.

## 1. The result

In the exact source model on Z², from (x,y) each vertical direction has probability p_y and each horizontal direction 1/2−p_y, with y-dependent deterministic probabilities. Write

    γ_y=1/(2p_y),   c(g)=2π√(g−1)/g.

For every prescribed γ>1 there are environments uniformly elliptic in both directions with

    (1/m)Σ_{y=1}^m γ_y→γ,    (1/m)Σ_{y=−m}^{−1} γ_y→γ,            (1)

yet their range asymptotics are not determined by γ. More strongly:

(A) Choose any γ_A,γ_B>1 with γ_A≠γ_B and (γ_A+γ_B)/2=γ. There is a deterministic environment using only p_A=1/(2γ_A), p_B=1/(2γ_B) outside a fixed finite set, satisfying (1), such that

    R_n log n/n → c_mix :=
      2π[√(γ_A−1)+√(γ_B−1)]/(γ_A+γ_B)                           (2)

in probability and all positive finite moments. Its coefficient is strictly smaller than c(γ) by strict concavity of the square root. The constant homogeneous p=1/(2γ) environment satisfies (1) with coefficient c(γ).

(B) There exists a single fixed deterministic environment using only probabilities p_A,p_B,p_0=1/(2γ), still satisfying (1), and a deterministic sequence n_j→∞ for which R_n_j log n_j/n_j converges in probability and all moments alternately to c(γ) and c_mix. Hence R_n log n/n has no limit in probability, distribution or expectation in this environment. In particular an analogue of the periodic exact mean asymptotic with a fixed coefficient under just (1) is impossible, even with uniform ellipticity and common two-sided macroscopic speed γ.

Both examples have the same diffusive functional covariance as the constant p_0 walk: diag((γ−1)/γ,1/γ), by the standard martingale argument below. Thus the obstruction is a separation between macroscopic covariance and local return geometry over almost the entire logarithmic time interval controlling range. We do not claim failure of the *self-normalized* strong law R_n/E R_n→1, nor a result under the stronger polynomial convergence rate in source Eq.9, which is not implied by our logarithmically slow blocks. The question requests only γ>1 in its range section.

## 2. A quantitative local escape-to-range principle

Uniform ellipticity means δ≤p_y≤1/2−δ for some fixed δ>0. The walk is reversible with weights μ(x,y)=1/p_y, bounded above and below, since vertical conductance is 1, horizontal conductance (1/2−p_y)/p_y is bounded above and below. Its degree-weighted Dirichlet form is therefore comparable to the ordinary square-lattice energy. The vertical coordinate Y_t is a separate reversible birth-death chain with holding, same weights μ(y)=1/p_y, edge conductances 1. For both chains we have uniform all-pair heat bounds

    P^t(x,z)≤C/(t+1),    P(Y_t=i | Y_0=j)≤C/√(t+1),              (3)

and uniform Green lower bound G_L(x,x)≥c log(L+2).

Here is a self-contained derivation. Fourier splitting on Z^d for d=1,2 yields the Nash inequality ||f||_2^(2+4/d)≤ C E(f,f)||f||_1^(4/d): split the Fourier integral at |θ|≤r to get ||f||_2²≤C(r^d||f||_1²+r^(−2)E(f,f)), then absorb the first term with r proportional to (||f||_2²/||f||_1²)^(1/d). Comparable norms and energies carry it to these reversible kernels. For the lazy kernel Q=(I+P)/2, with spectrum [0,1], set u_t=||Q^t(δ_x/μ(x))||_2². Its L¹ norm is one, and u_t−u_(t+1)≥E_Q(Q^tδ_x/μ(x),Q^tδ_x/μ(x))≥c u_t^(1+2/d), giving u_t≤C(t+1)^(-d/2) by the elementary power recursion. Reversible Cauchy–Schwarz extends to all-pair bounds for Q. For the actual planar P, bipartiteness gives symmetric diagonal spectral measure; |λ|^(2t)≤[(1+λ)/2]^(2t)+[(1−λ)/2]^(2t) implies diagonal even-time bound from Q. For the actual vertical chain holding ≥2δ, negative spectrum is contained in [−1+4δ,0); contributions of negative eigenvalues decay geometrically and nonnegative ones bounded by Q powers. If −1+4δ≥0 there is no negative contribution. In both models reversible Cauchy–Schwarz splitting time proves (3). The planar walk has zero conditional displacement drift and unit conditional squared step length, so E_x|Z_t−x|²=t. Markov gives half the mass in a ball of at most C(t+1) sites; reversibility and Cauchy–Schwarz give P^(2t)(x,x)≥c/(t+1). Summing proves the Green lower bound.

Let e_L(x) be no return in next L steps from x. Last-return identity gives e_L(x)≤1/G_L(x,x)≤C/log(L+2) uniformly. For a homogeneous layer probability p, the ordinary planar local CLT with covariance diag(1−2p,2p) and period two gives P^(2t)(0,0)~1/[2π t sqrt(2p(1−2p))]. Summing even return times yields Green coefficient [2π sqrt(2p(1−2p))]^(−1), and hence

    e_L^p ~ 2π sqrt(2p(1−2p))/log L = c(1/(2p))/log L.           (4)

One may obtain the last implication directly from the renewal generating identity Σ e_L z^L = 1/[(1−z)Σ P^L(0,0) z^L] and the Tauberian theorem for the monotone sequence e_L (regular variation with exponent zero). This classical homogeneous return/escape constant is also the source's periodic L=1 formula.

For n large fix L=floor(n/(log n)^b) with b>16 and let h=ceil(√L log n). Suppose at most o(n) expected visits through time n occur at exceptional layers, and that every nonexceptional layer has p constant on its h-neighborhood, from a fixed finite set of possible probabilities, uniformly at this n. Coupling for L steps to the homogeneous walk started at that layer has failure probability ≤2exp(−c h²/L) by the vertical martingale maximal inequality. By (4), uniformly over nonexceptional starting heights y,

    e_L(x,y) log n = c(γ_y)+o(1),                                (5)

since log L/log n→1. For all heights, e_L(x,y) log n≤C by the uniform Green bound.

Use U_i=1{Z_{i+j}≠Z_i for 1≤j≤L} on the infinite path. Conditional centered W_i=U_i−e_L(Z_i) is measurable at time i+L and mean zero given time i; nonoverlapping windows have zero covariance. So Var Σ_{i≤n}W_i≤C nL, and after scaling by log n/n its variance tends to zero. Equation (5) and the bound on exceptional visit count then show the scaled sum of U_i differs in probability by o(1) from (1/n)Σ_{i≤n} c(γ_{Y_i}).

True last-visit indicators for i≤n−L differ from U_i only if no return through L but a return after L by n. Conditional on no return through L0=floor(L/2), the expected number of visits to the initial state during times L through n+L is bounded by C(1+log(n/L)) by (3), uniformly over the current state at L0. If a first such late hit occurs by n, its subsequent L-step Green expectation is ≥c log L, included in this interval. By strong Markov and the initial no-return factor, probability of the discrepancy is at most

    e_L0(x) C(1+log(n/L))/log L ≤ C(1+log(n/L))/log² L.

Thus summing all i, plus L end indices, gives expected scaled discrepancy O(log log n/log n)+o(1). We conclude the general range principle

    R_n log n/n − (1/n)Σ_{i≤n} c(γ_{Y_i}) →0 in probability     (6)

along any sequence with the stated exceptional-layer property. The proof only needs o(n) expected exceptional visits (not o(n/log n)) because uniform Green already controls the escape probability at exceptional heights. No Markov independence of overlapping windows is assumed.

The normalized ranges have bounded moments of every finite order uniformly in n, irrespective of the exceptional condition. Indeed r_n≤L+Σ U_i. For any integer q choose b>q+16. In expanding the q-th power, tuples with two time indices less than L apart number O_q(n^(q−1)L) and cost at most this. All others have disjoint windows; by conditioning backward at their start times and using e_L≤C/log L, their product expectation is bounded by (C/log L)^q. Therefore E(r_n log n/n)^q≤C_q. This proves uniform integrability of all finite powers; any deterministic limit in (6) consequently yields convergence of all positive real moments, including mean.

## 3. Deterministic layer occupation via a spatial Poisson equation

We use a simple lemma that avoids assuming the vertical chain samples layers uniformly in calendar time. Let f(y) be a bounded function, with

    h(y)=f(y)/p_y.

Suppose along a sequence n→∞, for every fixed M<∞,

    max_{|m|≤M√n} |Σ_{y=0}^{m} h(y)| = o(√n),                    (7)

with the obvious signed sum convention for negative m: sum from m to 0, with either consistent sign (irrelevant inside absolute values). Then

    (1/n) Σ_{i=0}^{n−1} f(Y_i)→0 in probability.                (8)

To see this use a two-sided discrete antiderivative g satisfying Δg(y)=h(y), e.g. g(0)=0 and g(1)−g(0)=0 and recursively choose consecutive differences. By (7) its first differences are o(√n) uniformly on |y|≤M√n+O(1) (apply (7) with slightly larger M), and g(y)=o(n) there. The vertical transition operator obeys (P_Y−I)g(y)=p_y Δg(y)=f(y). Thus g(Y_k)−g(Y_0)−Σ_{i<k} f(Y_i) is a martingale. Stop on leaving |Y|≤M√n. Each stopped martingale increment is bounded by o(√n)+O(1) uniformly, so its final L² norm divided by n tends to zero. The endpoint g(Y_stop) divided by n also vanishes, including the overshoot of size1. The probability of stopping by n is ≤1/M² up to constants by the ordinary martingale L² maximal inequality because Y has zero drift and bounded variance. Let M→∞ to obtain (8). The same proof gives the uniform maximal-in-time version for any fixed scaled compact interval.

In particular if a finite set of layer types γ_i has spatial proportions w_i on each side, uniformly in the cumulative sense (7) for their centered indicators, then calendar occupation of type i tends to γ_i w_i/Σ γ_j w_j. Use f(y)=1_{type i}(y)−γ_i w_i/Σ γ_j w_j; h=2γ_y f, whose cumulative averages vanish. This is a speed-weighted occupation law, not the ordinary spatial fraction.

Moreover (1) itself gives the spatial cumulative condition (7) for f(y)=2p_y−1/γ because h=2−1/(γp_y)=2−2γ_y/γ. Equation (8) and its maximal version imply the normalized predictable quadratic variations of the two coordinates converge uniformly on compact scaled time intervals to t/γ and (γ−1)t/γ respectively. The cross-bracket vanishes identically since no simultaneous coordinate increments, conditional means zero. The bounded increments and the standard martingale functional CLT then give the common Brownian covariance claimed in Section 1. This is included to explain the range distinction, not to claim a new scaling theorem.

## 4. Balanced mesoscopic layers giving the exact coefficient

Define on positive heights r≥2 a succession of pairs of adjacent runs as follows: start at r_1=2, let ℓ_k=ceil(r_k/log(r_k+2)), and put type A on [r_k,r_k+ℓ_k−1], then type B on [r_k+ℓ_k,r_k+2ℓ_k−1]. Set r_(k+1)=r_k+2ℓ_k. Reflect the assignment to negative heights; assign p_0 to the finitely many leftover heights. Every complete pair is exactly balanced both in counts and in sum of γ_y−γ. An incomplete pair at position m has length O(m/log(m+2)), so the cumulative difference between type A and B counts through m is o(m), and also Σ(γ_y−γ)=o(m) on both sides. Hence (1), and the Poisson condition (7) for each type occupation holds along all n, not just subsequences. Calendar occupation of A and B tends respectively to γ_A/(γ_A+γ_B), γ_B/(γ_A+γ_B); the finite p_0 rows have vanishing occupation by (3).

For the exceptional-layer condition of (6), choose d_n=√n/(log n)^2 and D_n=√n log n. All observations with |Y_i|<d_n have expected count O((d_n+1)√n)=o(n) by (3). Observations with |Y_i|>D_n contribute at most (n+1)P(max_{i≤n}|Y_i|>D_n)=o(n), by the martingale bounded-increment maximal tail (also L² suffices). In the intervening region d_n≤|y|≤D_n, every run length, including neighboring boundary runs, is ≥c√n/(log n)^3 for large n: if the run starts at r and meets this region then r≥d_n/2 for large n by ℓ/r→0. Consequently the number of interfaces in the region enlarged by h=√L log n is O((log n)^4). The set of heights within distance h of an interface there has cardinality O(h (log n)^4)=O(√n(log n)^(5−b/2))=o(√n). By (3) expected visits to this bad set are o(n). Adding central and far observations establishes (6)'s condition. Every other observed height has an h-neighborhood of constant p, as required.

Insert the occupation fractions into (6) to obtain (2). By strict concavity,

    (√(γ_A−1)+√(γ_B−1))/2 < √((γ_A+γ_B)/2−1)=√(γ−1),

so c_mix<c(γ). Uniform ellipticity here is automatic because the finite positive set γ_A,γ_B,γ>1 has p bounded away both 0 and 1/2.

## 5. One single environment with incompatible subsequences

Choose integers R_1≥10 and R_(j+1)=R_j³. In annulus of heights R_j≤|y|<R_(j+1), put all p=p_0 for odd j, and for even j start the balanced-pair construction at r=R_j and continue while a full pair fits before R_(j+1), with ℓ(r)=ceil(r/log(r+2)); fill any last incomplete remaining portion of the annulus with p_0. Reflect both signs and set p_0 at the finite core. The γ sums over each completed annulus are exactly balanced around γ because every full pair is balanced and p_0 contributes zero discrepancy. At any position m inside an annulus only the current partial pair can contribute a nonzero discrepancy, O(m/log(m+2)). Hence (1) holds globally.

Take n_j=R_j⁴, so √n_j=R_j², d_j=R_j²/(log n_j)^2 and D_j=R_j² log n_j obey R_j≪d_j<D_j≪R_(j+1). In the core and very far tails the expected occupation counts are again o(n_j) by (3) and bounded-increment maximal inequality. On an odd annulus the entire intervening region has p_0 and no interface. On an even annulus the intervening region lies within the complete balanced runs, not the end remainder (which can have length at most O(R_(j+1)/log R_(j+1))); the interface bound of Section 4 applies unchanged. Thus (6) applies along this sequence.

For odd j, the expected fraction of visits outside the p_0 annulus tends to zero by the central and far bounds, so the empirical c-average tends to c(γ). For even j apply Section 3 to each type with target fractions γ_A/(γ_A+γ_B), γ_B/(γ_A+γ_B). Verify (7) on |y|≤M√n_j: the earlier annuli and core contain only O(R_j) sites, negligible relative to √n_j; every ensuing complete balanced pair has *exactly* zero sum of h=f/p, by the chosen speed-weighted target and equal pair lengths. A partial pair up to |y|≤M√n_j contributes O(M√n_j/log(R_j+2))=o(√n_j); the upper annulus end does not occur within this fixed M window. Therefore (7) holds along even j and gives the two target occupation fractions. The remaining type p_0 fraction vanishes because the two fractions sum one. Equation (6) yields c_mix along even j. Uniform moments established in Section 2 transfer both subsequential limits to mean and every positive moment.

Thus this one environment's exact same γ, ellipticity and macroscopic covariance coexist with incompatible normalized range limits. It rules out any universal γ-only periodic leading coefficient or any constant leading mean coefficient for all environments under just the source's averaged condition. It does not rule out the self-normalized strong law R_n/E R_n→1, nor claim a classification of every possible environment. In particular we do not rely on a false assertion that diffusive homogenization forces local return statistics uniformly over growing layer positions: the counterexample exploits precisely the failure of that assertion at mesoscopic scales.