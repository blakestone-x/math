# Ranked tree-child networks: joint finite-leaf ancestry overlap and the whole-network descendant spectrum

Mathematical companion, December 26, 2026; two independent internal cold mathematical and source audits passed. Source Bienvenu–Lambert–Steel, Random Structures & Algorithms60 (2022),653–689, DOI10.1002/rsa.21048, arXiv2007.09701, exact uniform ranked tree-child backward construction §2.1 and ancestral kernel §6. Published Conj1/preprint6.6 concerns one uniformly chosen leaf. Preceding theorem 18078B SHA2f009935fc680a70b735926897e301c5cb6c858d60c06237801678c5ebb3c457 gives its full exponential entrance, critical curve and jump clock; same source program, not another named conjecture solve. Source backward enumeration and one-union drift are prior; classical Yule and martingale methods are standard. Conventional direct author/source/ancestry searches found no exact overlap theorem, priority provisional. No external edits.

## 1. Main theorem

Take a uniform ranked tree-child network with n labeled leaves. Select r≥1 distinct leaves uniformly without replacement, independently of the network, with r fixed (equivalently fix r distinct labels by exchangeability). At layer with m remaining lineages, 2≤m≤n, let for each nonempty S⊂{1,...,r}

    A^S_m=# lineages ancestral to at least one selected leaf i∈S.

Let E_1,...,E_r be iid rate-one exponentials, E_S=Σ_(i∈S) E_i. Jointly for all these finitely many subsets, as processes with u=m/√n,

    A^S_(ceil(u√n))/√n ⇒ w_S(u)=u E_S/(u²+E_S)                  (1)

in uniform topology on the continuous interpolated curves extended at endpoints as in preceding one-leaf theorem (zero outside natural domain, with short continuous extensions). Shape parameters are *additive*, not merely arbitrary correlated variables. For example scaled number of shared ancestral lineages for leaves i,j tends to w_i(u)+w_j(u)−w_{ij}(u), positive at every u>0.

At fixed u>0, consider proportions M_(m,T) of all m lineages whose descendant membership among selected leaves is exactly T⊂[r], including empty. Then jointly with (1),

    M_(ceil(u√n),T) ⇒ ν_(u,E)(T),                               (2)

where probability measure ν on subsets is the following simple latent-variable kernel: draw H~Exp(rate u²); conditional on H and E_i, include each i independently with probability 1−exp(−E_i H). Equivalently

    ν_(u,E)(T)=∫_0∞ u²e^(−u²h)
                  Π_(i∈T)(1−e^(−E_i h)) Π_(j∉T)e^(−E_j h) dh.

This describes limiting empirical membership proportions, not an assertion of actual lineage independence. Convergence is joint on compact u intervals bounded away from zero as a finite continuous transformation of (1).

There is also a deterministic whole-network spectrum: for each of the m lineages let d_(m,j) be number of entire n leaves descending from it via any path (distinct leaves counted once; lineages can share leaves). Define empirical probability on [0,1]

    μ_(n,u)=(1/m)Σ_j δ_(d_(m,j)/n),   m=ceil(u√n).

For every fixed u>0,

    μ_(n,u) ⇒ Law(H/(1+H)) in probability, H~Exp(rate u²).      (3)

Thus its deterministic limiting CDF for t∈[0,1) is 1−exp(−u² t/(1−t)), with no endpoint atoms. This is a network-wide descendant fraction spectrum, not just a finite-leaf law.

## 2. Actual colored process and union marginal

Uniform RTCN source backward construction chooses at each m, conditional on lineage list, a uniform event out of m(m−1)^2/2 possibilities: m(m−1)/2 binary coalescences and m(m−1)(m−2)/2 reticulations, the latter selecting one hybrid lineage and an unordered pair of other lineages. This is exactly the source enumeration giving Proposition6.3 preprint; event choices uniform given current lists with path labels retained.

Mark each current lineage by subset T of selected leaves of which it is an ancestor. Initially m=n, one singleton lineage per i and other lineages unmarked. Backward step transfers labels to parent(s); reticulation hybrid transmits all its labels to its two parental lineages, coalescing labels union. In particular if an event touches at most one already marked lineage, no new overlap between different existing singleton colors is created. If that marked lineage is the hybrid child in a reticulation whose other two lineages unmarked, its color has net gain of one (two parents). If involved otherwise without another marked lineage, color count unchanged. This follows directly from the source backward event diagram. Only these facts on disjoint colors will be needed for early coupling.

For any nonempty S, its union population A^S obeys exact one-mark source transition conditional on the full past: lineage is marked iff has any descendant in S, and enumeration of changes depends only on marked count x, not color overlaps. Thus at m≥3,

    p_+(m,x)=x(m−x)(m−x−1)/(m(m−1)^2),
    p_−(m,x)=x(x−1)^2/(m(m−1)^2),

A^S_n=|S|. This holds even after colors overlap. We do NOT claim independent union processes.

The preceding proof's continuous-time Yule domination applies to any fixed number j of initial particles, evaluated at log(n/m), since p_+(m,x)≤1−(1−1/m)^x. Its moment bounds therefore give marginally

    E A^S_m ≤ |S| n/m,    E (A^S_m)^2 ≤ C_r(n/m)^2.             (4)

These need not be coupled jointly to independent Yules across S; only the early dilute regime gets such a coupling.

## 3. Joint early Yule coupling

Fix α∈(2/3,1), m0=ceil(n^α). Independently for each color i define rate-one-per-particle Yule process Y_i(t) starting from one, evaluated at t_m=log(n/m). Couple its vector and actual disjoint singleton colors up to m0; after failure continue each legitimate marginal independently. We show failure probability→0.

At a successful step m, actual disjoint counts x_i equal Y_i(t_m); U=Σ_i x_i. Probability a uniform backward event touches ≥2 marked lineages at most C U²/m²: conditional on arity two or three, participating lineages a uniform pair or triple, union bound over pairs. Treat this as failure symbol regardless of resulting colors. Conditional probability of one successful increment of color i only is

    a_i=x_i(m−U)(m−U−1)/(m(m−1)^2).

All other events touching ≤1 marked lineage leave counts unchanged and disjoint. Compare weights a_i with x_i/m: Σ_i|a_i−x_i/m|≤C U(U+1)/m². This follows since ratio a_i/(x_i/m)≤1 and differs from one by at most min(1,C(U+1)/m), including U=m (numerator zero). Thus the actual singleton and zero outcome masses differ from linear weights by O((U²+U)/m²), counting failure symbol too.

For Yules, over time increment log(m/(m−1)) each existing particle independently gives a geometric family with success (m−1)/m. Let N_B be total births. Geometric failures have mean 1/(m−1), factorial second moment 2/(m−1)^2, so

    E N_B=U/(m−1), E[N_B(N_B−1)]≤C(U²+U)/m².

Thus probability of ≥2 births is O((U²+U)/m²); singleton color-i birth probability differs from x_i/m in total over i by at most C(U²+U)/m², because E N_(B,i)=x_i/(m−1), and the aggregate difference between expected color counts and singletons from multi-birth outcomes is at most E[N_B1_{N_B≥2}]≤E[N_B(N_B−1)]. Zero mass discrepancy also bounded by sum of those and multi-mass. Therefore joint kernel can match the actual no-failure zero or singleton increments and Yule vector increments with probability ≥1−C(U²+U)/m²: take the minimum of respective masses for each common outcome; unmatched outcomes declared failures. Preserve actual concrete event marginal by conditionally sampling it given its outcome. Preserve entire product Yule marginal kernel. Conditional on full histories the Yule marginal transition remains the independent product conditional on its vector, so unconditional Yule processes are independent across colors even though coupled to network. Successful events preserve disjoint color labels and matching counts.

Union bound over first mismatch, restricted to successful histories. There U is equal to total independent Yule population whose unconditional E U²≤C_r(n/m)^2. Hence

    P(failure by m0) ≤ C_r Σ_(m>m0) (n/m)^2/m²
                     ≤ C'_r n²/m0³→0.                        (5)

The success restriction causes no difficulty because the summand nonnegative and bounded by its unconditional Yule expectation. At m0 on success every union size equals corresponding sum of independent Yules. Each scaled (m0/n)Y_i(t_m0) has independent geometric law with scaling parameter m0/n→0, so converges to rate-one exponential. We obtain joint vector entrance law

    [(m0/n) A^S_(m0):∅≠S⊂[r]] ⇒ [E_S=Σ_(i∈S) E_i].           (6)

This is the only step claiming color independence; at critical m≈√n overlaps occur, treated next by union marginals.

## 4. Stable shape from m0 down to M√n

Fix large M>0, m1=ceil(M√n)<m0 for n large. Set B^S_m=(m/n)A^S_m. The exact single-union drift is

    d_m(x)=x/(m−1)−ℓ_m(x),
    ℓ_m(x)=x[1+(2m−3)x]/[m(m−1)^2], 0≤ℓ_m(x)≤C x²/m².

Thus conditional on full history through m,

    E[B^S_(m−1)−B^S_m|F_m]=−(m−1)ℓ_m(A^S_m)/n.

Expected total magnitude of this nonpositive drift from m0 to m1 by (4) at most

    C_r Σ_(m>m1)(m/n)(n/m)^2/m²
       ≤ C'_r n/m1² ≤ C''_r/M².

Centered martingale increment conditional second moment at most ((m−1)/n)^2(p_++p_−). Both p_+,p_−≤x/m on valid states. Taking expectation via (4) gives ≤C_r/n, so sum over ≤m0 steps has L² norm O_r(√(m0/n))→0 by orthogonality. Consequently

    E|B^S_(m1)−B^S_(m0)| ≤ C_r/M²+o(1).                      (7)

Sum over finitely many subsets for joint L¹ bound. This estimate holds without conditioning on early successful coupling; shape remains nearly additive when entering large M even though actual colors may overlap.

## 5. Joint nonlinear critical phase

For each S on a fixed window a≤u≤M, the preceding one-leaf fluid approximation applies to common filtration: scaled elapsed time step1/√n, uniform drift

    f(u,w)=w/u−2w²/u²

up to O_a(n^-1/2), centered martingale sup error O_L²(n^-1/4) over O(√n) steps, and bounded states 0≤w≤u. Euler summation and Gronwall give uniform closeness in probability to exact ODE started at actual random entrance A^S_(m1)/√n; finitely many such errors vanish jointly by union bound. In decreasing u the ODE is dw/du=−w/u+2w²/u², with one-sided slope ≤1/u in elapsed time for w≥0. Solutions whose initial values at u1=m1/√n differ Δ have absolute difference at u≤u1 at most (u1/u)|Δ|.

Replace actual entrance B^S_(m1)/u1 by min(B^S_(m0)/u1,u1), restricting to physical interval [0,u1]. Actual initial in same interval, so clipping cannot enlarge difference, and the propagated supremum error on u≥a ≤ |B^S_(m1)−B^S_(m0)|/a. By (7) its expected limsup O_r(M^-2/a). For fixed M, (6) gives joint replacement path law with initial values min(E_S/M,M), whose explicit solutions are

    w_(E_S,M)(u)=u E_S/[E_S+(1−E_S/M²)u²] if E_S<M²,
                  u otherwise.

For every realization of the finitely many finite E_S>0, as M→∞ these converge jointly uniformly on compact positive u to w_S(u). Bounded Lipschitz triangle inequality, first n→∞ for fixed M then M→∞, yields claimed joint compact convergence. No exchange of entrance and population limits.

Endpoint controls joint: for u≤a, A^S_m≤m gives normalized≤a+o(1); for u≥M, marginal Yule domination with |S| initial particles and its monotonicity yields supremum expectation ≤|S|/M+o(1). Finite union bound and limiting w_S(u)≤E_S/u give vanishing early tails; interpolation and extension errors O(n^-1/2). Thus joint global uniform convergence (1) follows.

## 6. Exact membership profile

At fixed u>0 divide union counts by m=ceil(u√n) to obtain joint limiting union probabilities w_S(u)/u=E_S/(u²+E_S). For any probability on subsets T of [r], all probabilities {T:T∩S≠∅} determine it uniquely: complements give probabilities T⊆J for all J, Boolean-lattice Möbius inversion gives exact masses (including empty). Actual empirical membership distribution has precisely these union probabilities A^S_m/m.

For candidate ν of (2), conditional on H,E probability none of S included is exp(−H E_S); integrating H~Exp(u²) gives u²/(u²+E_S), complement exactly required. Hence uniqueness and finite continuous inversion yield joint profile (2). Same continuous transform works on positive compact u intervals since denominator m/√n→u uniformly and latent-mixture probabilities continuous in u,E. No assertion actual lineages independent; choosing a uniformly random lineage gives precisely this empirical limiting kernel, and finite with-replacement draws conditionally sample the empirical measure.

## 7. Whole-network spectrum

For integer k≥1 set M_(n,k)(u)=(1/m)Σ_j (d_(m,j)/n)^k. Given the entire network, this is the expected proportion of all m lineages ancestral to each of k iid uniform sampled leaves (with replacement). Denote random sampled-tuple intersection proportion by I_(n,k). Sampling distinct labels instead differs in total variation at most binom(k,2)/n by conditioning iid distinctness; statistics bounded by one so same limits. By (2) for r=k,

    I_(n,k) ⇒ F_k(E)=∫_0∞ u² e^(−u²h) Π_(i=1)^k(1−e^(−E_i h))dh.

Boundedness gives expectation convergence. Independent E_i~Exp(1) imply

    E F_k(E)=∫_0∞ u² e^(−u²h)[h/(1+h)]^k dh=:a_k(u).

Indeed E e^(−E_i h)=1/(1+h). Hence E M_(n,k)→a_k(u). For variance, given network sample two independent k-tuples with replacement. Their intersection proportions I,I' conditionally independent given network, so E M_(n,k)^2=E(II'). The probability any repeated label among all 2k draws is O(k²/n); on distinct model apply (1)–(2) with r=2k. The two limiting intersection proportions have respective shape variables E_1,...,E_k and E_(k+1),...,E_(2k), independent, and depend only on respective shapes by the formula. Thus bounded joint convergence gives E(II')→a_k(u)^2. Therefore M_(n,k)→a_k(u) in L².

These a_k(u) are exactly moments of H/(1+H), H~Exp(u²). On compact [0,1], moments determine measure by polynomial density. For each continuous test, uniform polynomial approximation and finite moment convergences in probability give empirical test integral convergence; a countable determining family yields weak convergence in probability of the random measures. This proves (3), including deterministic rather than annealed spectrum. The CDF follows by inverse t/(1−t).

Scope fixed finite r, fixed u>0 for global descendant spectrum, actual uniform ranked networks; no claim growing r or reticulation-conditioned/unranked network laws. The explicit additive entrance and overlap spectrum are the candidate's new content, not a second named solve count. No external mathematical acceptance or settled priority claim.