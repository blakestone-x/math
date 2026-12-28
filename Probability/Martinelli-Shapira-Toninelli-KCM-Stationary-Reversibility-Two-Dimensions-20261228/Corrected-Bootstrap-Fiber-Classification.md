# Exact stationary-law repair for monotone KCM: conditional Bernoulli specification on a bootstrap fiber; local hard-core phases for symmetric motifs

Two independent mathematical/source audits passed; external review and priority remain provisional. Original conjecture is Martinelli–Shapira–Toninelli arXiv:2510.20461v1 Conjecture 3 and Toninelli ICM 2026 survey Conjecture 1.6 (DOI 10.1137/25M180425X). This is a structural replacement for the fixed-single-law-per-fiber conjecture, which fails in the FA-4f all-empty fiber by classical hard-core phase coexistence. The counterexample proof is separate and does not rely on the results below.

## 1. Definitions and precise theorem

Let V=Z^d, eta in {0,1}^V with 1 healthy/occupied and 0 vacant. Fix p,q>0 with p+q=1, lambda=p/q. Finite-range local constraints c_x(eta)≥0 are independent of eta_x; their positive sets are monotone under deletion of occupied sites. Assume uniform boundedness of rates and uniformly bounded interaction radius. This permits the usual finite-range graphical construction. Translation covariance is not needed for the main reversible criterion. On source KCM families c_x is a zero-one indicator; allowing other rates with the same legal support does not change the criterion. Legal flips are those with c_x>0. The heat-bath flip rate equals c_x(eta)(p 1{eta_x=0}+q 1{eta_x=1}).

Write B(eta)=BP(eta) for the limit of deterministic simultaneous rounds deleting every healthy legal point. A configuration beta is stable if B(beta)=beta. Identify a binary configuration with its set of healthy vertices. For finite Lambda and exterior configuration omega, define the compatible finite pattern set

    C_{Lambda,beta}(omega) = {a in {0,1}^Lambda : B(a omega)=beta}.

Here a omega is the assembled full configuration; the notation does not assert locality of this compatibility test. Let

    Q_{Lambda,beta}(a | omega) =
          lambda^{|a|} 1{a in C_{Lambda,beta}(omega)}
          / sum_{b in C_{Lambda,beta}(omega)} lambda^{|b|}.          (1)

The set is nonempty on realized (B(eta),eta_{Lambda^c}); on unrealized pairs use any measurable convention.

**Theorem A.** For any probability law nu on full configurations, the following are equivalent:

(i) nu satisfies single-site local detailed balance for this KCM.

(ii) For every finite Lambda, the conditional law of eta_Lambda given the joint information (B(eta), eta_{Lambda^c}) is exactly (1), almost surely.

(iii) nu is reversible for the infinite-volume KCM.

Thus every law of type (ii) is stationary in every dimension. Conversely every stationary law is of type (ii) wherever stationary laws are known to obey detailed balance: all one-dimensional source models (source Theorem 2.5), all translation-invariant stationary laws in translation-covariant source models in every dimension (source Theorem 2.4), and all two-dimensional source models under the separately supplied and independently reviewed entropy-flux reversibility theorem. The two-dimensional application depends on that external manuscript, not assumed established by the present proof. No general d≥3 non-translation-invariant stationarity-to-reversibility assertion is made.

Equivalently, in these regimes any stationary law disintegrates over beta as a measurable mixture of laws supported on B^{-1}(beta), each satisfying the fixed-fiber conditional formula (1) for every finite Lambda. These laws need not be unique for a given beta, and in this general setting existence for every stable beta is not asserted. The word “specification” here means measurable compatible finite-pattern conditionals, not a claim of quasilocality or of a finite-range interaction. A priori an arbitrary beta fiber may be nonclosed.

**Theorem B.** For the class of symmetric finite hyperedge constraints defined in Section 5, the fixed-fiber conditionals reduce to the ordinary local hard-core Gibbs specification on an explicit residual hypergraph. Every stable beta has such a probability law, and in the regimes of Theorem A these are ALL stationary laws, with arbitrary measurable mixtures over the frozen configurations and Gibbs phases. The FA-4f case on beta=all-zero is the nearest-neighbor hard-core model.

## 2. Bootstrap monotonicity and the exact finite-change reachability lemma

We supply the argument strengthening the finite-local reachability statement of source Theorem 2.2 to exact equality off a finite set.

Monotonicity means deleting occupied points cannot turn a legal site into an illegal one. Therefore for H⊂K, B(H)⊂B(K). If T is one simultaneous deletion round, B(T(H))=B(H). If x∈H is legal, T(H)⊂H\{x}⊂H; applying B to both inclusions gives B(H\{x})=B(H). Legal insertion is the reverse of legal deletion because c_x is independent of the current spin at x. Hence every finite legal path preserves B exactly.

If x∈H\B(H), then x is removed after finitely many simultaneous rounds. It can also be removed by a finite sequence of legal single-site deletions starting with H. Induct on its first deletion round. For round 1 this is immediate. For later rounds, local constraint c_x only inspects finitely many neighbors. By induction one can empty each of those initially occupied neighbors which is vacant by the immediately preceding round, with finite legal deletion sequences. Concatenate them, skipping a deletion when its site is already vacant. Positivity persists under deletion, so sequences remain legal in a configuration that has only fewer occupied sites. Once those neighbors are vacant, c_x>0 by monotonicity; x can be removed. This may also remove helper sites. The same argument concatenated over a finite set D⊂H\B(H) allows deletion of all D by some finite sequence, with possibly additional finite helper deletions. No deletion removes any point of B(H) because it is preserved.

Now suppose H and K differ at only finitely many sites and B(H)=B(K). Their differences H\K and K\H avoid this common final set. Choose a finite legal deletion sequence S from H removing H\K, and another sequence S' from K removing K\H. Regard S,S' also as the sets of their deleted sites. After S from H, the remaining configuration H\S is a subset of K; execute S' on that subset, omitting deletions at already vacant sites. This is legal by monotonicity. In the reverse order, from K first execute S', then S on the resulting subset K\S'⊂H. Both procedures arrive at the same configuration

   H\(S union S') = K\(S union S'),

because every discrepancy lies in S union S'. Reverse the second procedure, which is legal by independence of each site's constraint from its own spin. This gives a finite legal path from H to K exactly, preserving the common BP throughout. In particular, the original outside configuration is restored at the end, even if helper flips visited sites outside the finite difference.

**Exact finite-change lemma:** two configurations differing at finitely many coordinates are connected by finitely many legal flips iff their bootstrap configurations agree. This is not the same as saying one can connect them inside the original finite region with exterior frozen. It also does not say a BP fiber is a single finite-change class if its configurations differ infinitely.

## 3. Detailed balance implies the joint conditional formula

Write T_x for the flip at x and L_x={c_x>0}. Local detailed balance first implies the following finite-measure identity for every Borel A⊂L_x∩{eta_x=0}:

      nu(T_x A) = lambda nu(A).                       (2)

The usual rate-weighted detailed balance says p c_x nu(deta)=q c_x nu(T_x deta) on the source side with eta_x=0. Extend equality on cylinders to all Borel sets by the uniqueness of finite measures (rates are bounded). Since c_x(T_x eta)=c_x(eta), divide on {c_x>0} using the bounded truncations min(1/c_x,m) followed by monotone convergence. This proves (2). For an occupied-to-vacant flip use its inverse ratio lambda^{-1}.

Iterate (2) along any fixed finite prescribed legal path of site flips on any Borel set A where that path is legal. One may partition by intermediate occupied/vacant patterns, but the accumulated ratio telescopes to lambda^{net number of inserted healthy sites}. Such a path is a composition of coordinate flips and is a Borel bijection; its image of a Borel set is Borel. There are countably many finite paths. 

Fix finite Lambda and two patterns a,b. Let T be the predetermined coordinate-flip map changing exactly the coordinates where a,b differ. Restrict to the Borel domain

    D = {eta_Lambda=a, B(T eta)=B(eta)}.

By the lemma, every eta in D has some finite legal path to T eta. Partition D into Borel pieces according to the first such path in a fixed enumeration. The set where a given finite path is legal is Borel; equality of its final state with T eta is also Borel (in fact it depends only on the parities of the flipped sites), so these pieces form a countable Borel partition. On every piece that path has the same total insertion count minus deletion count, namely |b|−|a|, independent of helper flips. The images of distinct pieces under T are disjoint. Consequently for every Borel A⊂D,

    nu(T A) = lambda^{|b|−|a|} nu(A).                 (3)

The information map J_Lambda(eta)=(B(eta),eta_{Lambda^c}) is Borel and is preserved by T on D. For z=(beta,omega) where a,b both belong to C(z), (3) therefore says that the finite measures on z obtained by restricting to eta_Lambda=b or eta_Lambda=a are proportional with the indicated factor. Precisely apply (3) to A={eta_Lambda=a, J_Lambda in E, a,b∈C(J_Lambda)}, arbitrary Borel E, then disintegrate with respect to J_Lambda. Thus outside a null set (simultaneously for the finitely many pattern pairs)

  P_nu(eta_Lambda=b | J_Lambda=z)
     = lambda^{|b|−|a|} P_nu(eta_Lambda=a | J_Lambda=z),

whenever a,b are compatible. The conditional measure is supported on C(z): one can prove this directly by disintegrating the identity B(eta)=beta and exterior equality, which are Borel equalities in standard Borel spaces, or by checking each of the finitely many a. At least one compatible pattern has positive conditional probability, so all do and normalization yields (1). Countably many finite Lambda permit simultaneous choices almost surely.

## 4. Converse, reversibility and mixtures

Under (1), legal single-site flips preserve B by Section 2. They preserve the exterior at that site and switch between compatible patterns 0 and 1. Their conditional probability ratio is lambda, giving (2) and the rate-weighted local detailed balance. More explicitly, condition on B and the exterior of any finite Lambda. The finite-volume process with that exterior fixed uses only legal transitions between compatible patterns. Its conditional measure (1) satisfies detailed balance on every such transition, even if the finite-state process is reducible. Integrate over the conditionals to get finite-volume invariance and reversibility for nu.

Finite-volume processes converge for every fixed local observation and finite time under the standard common graphical clocks: an exterior influence must travel into the observed set via a time-ordered dependency path of clock rings. A path of length r has expected count at most (Ct)^r/r! under the uniform rate cap C, and the number of spatial paths of length r ending at a fixed site grows at most exponentially since the interaction range is fixed. Sum over r≥distance-to-boundary divided by interaction radius. It vanishes as the box grows. Thus finite-volume reversibility for cylinder functions passes to the full dynamics, and cylinder functions determine the joint two-time law. Conversely full reversibility implies generator symmetry on cylinder functions by differentiation at zero. Taking disjoint spin-pattern cylinder indicators that differ only at x and including the constraint neighborhood in their domain isolates the single-site flux (other flips cannot connect the patterns). This is the source local detailed balance. These arguments prove Theorem A.

For mixture formulation, all underlying spaces are standard Borel; B is a coordinatewise limit of local measurable maps. Conditional law given B=beta is supported on its beta fiber for beta-almost every beta under the mixing law. Formula (1), by the tower property and the countable cylinder generating classes on the outside configurations, gives the same formula under almost every conditional law for all Lambda. Conversely a measurable probability-law selection of fixed-fiber laws satisfying (1) integrates to a law satisfying (1), by integrating the conditional identities. In particular, the actual reference law Ber(p) is reversible and its own regular conditional law satisfies (1) for Ber(p)_BP-a.e. beta. The point is that this law on each such fiber is not automatically the only stationary Gibbs phase, and arbitrary reference-null fibers cannot be classified by one fixed representative.

## 5. Symmetric motif hypergraphs give a local and fully nonempty Gibbs classification

Let E be a collection of finite hyperedges e⊂Z^d of size at least two and bounded diameter, with each site in a uniformly bounded number of edges. Define the symmetric avoidance constraint

    c_x(H)=1 iff no e∈E with x∈e has e\{x}⊂H.

This is a finite-range monotone KCM, independent of the spin at x. A translation-covariant family is obtained from all translates of finitely many hyperedge shapes. One can require every site to be incident to at least one edge for the source's fully healthy state to be stable. No such requirement is needed for the proof.

For any H, put F(H)= union {e∈E:e⊂H}. Every vertex of a fully occupied edge is blocked by that edge, so stays occupied through every bootstrap round. Every occupied vertex not in F(H) is legal and deleted in the first round. No further deletions of F(H) are possible; hence B(H)=F(H) exactly after the first round.

A fixed F is stable exactly when every x∈F lies in a full hyperedge contained in F, equivalently F=union{e∈E:e⊂F}; the condition includes F empty. Write W=Z^d\F and define residual hyperedge family

    E_F={ e\F : e∈E, e\F nonempty }.

Single-element edges are allowed in E_F and prohibit occupation of their sole vertex. A set A⊂W is admissible when it contains no member of E_F. Then

    B^{-1}(F) = {F union A : A admissible on (W,E_F)}.        (4)

Indeed if H=F∪A and a residual edge e\F⊂A is contained in A, then e⊂H is fully occupied with at least one vertex outside F, contradicting B(H)=F. Conversely if there is no such residual edge, all full hyperedges of H are entirely in F, and all F sites survive because F is stable.

The restriction of the KCM to (4) freezes the F sites and runs ordinary hard-core single-site birth-death heat bath on the residual hypergraph. An occupied x∈A always can die at rate q, because its legality could fail only if some residual hyperedge were wholly contained in A. An unoccupied x∈W may be born at rate p exactly if no residual edge becomes wholly occupied. All flips of F sites are blocked because their supporting full hyperedge remains occupied. These are exact equalities, not a comparison.

For fixed stable F the condition (1) is now exactly the finite-range hypergraph hard-core Dobrushin–Lanford–Ruelle (DLR) specification with activity lambda on W, and frozen F: conditioned on outside of a finite box, assign probability proportional to lambda^{number of occupied mobile vertices} to sets avoiding the residual edges. Occupied F sites contribute a constant factor and can be dropped from the exponent. Support restrictions depend only on finite-range neighborhoods, so these are ordinary local conditionals.

Existence on each fixed stable F follows by finite-volume hard-core laws with all exterior mobile vertices empty. Their finite-volume partition functions are nonzero (choose the empty A), measures live on a compact full product space, the admissible subspace is closed (forbidden hyperedge events are open cylinders). A weakly convergent subsequence along exhaustion exists. Each local Gibbs consistency identity using a cylinder test depends only on a finite neighborhood, since forbidden edges are local and a finite pattern has positive normalizing denominator on admissible exterior. Such bounded local functions are continuous in product topology. Hence identities pass to the weak limit; the limit is supported on admissible A and solves the finite-volume DLR equations. This asserts existence for each fixed F, not a specific canonical selection of all these laws or uniqueness. Conversely whenever a probability on F and a measurable conditional choice of Gibbs laws is given, its mixture is stationary by Theorem A.

In d=1 uniqueness can additionally be obtained for standard finite-range hard-core hypergraph residual specifications by uniform all-vacant separator blocks, but no separate asymptotic or uniqueness theorem is needed or claimed here. In d=2, even for nearest-neighbor graph edges, F=empty can have multiple hard-core Gibbs phases (activity 6 already suffices); hence the correct classification necessarily retains within-fiber phase freedom.

## 6. Source, dependencies, historical attribution and limits

Martinelli–Shapira–Toninelli source Theorem 2.2 (HTML lines 151–154) credits Cancrini–Martinelli–Roberto–Toninelli Corollary 3.7 for finite-local reachability iff equal bootstrap. Do not claim discovery of that prior theorem. The finite-change path lemma above makes the stronger exact finite-change requirement needed for the conditional ratio, and supplies a direct elementary argument. Finite-state detailed balance and Gibbs cocycle/conditional-distribution principles are classical; the contribution here is their exact application to conditioning on the bootstrap endpoint and the explicit local hypergraph reduction, not a new general Gibbs formalism.

The original FA-4f counterexample uses classical Dobrushin hard-core phase coexistence, or Blanca–Chen–Galvin–Randall–Tetali, CPC 2019 DOI 10.1017/S0963548318000238, theorem 1.1. That classical fact is not new. This paper supplies a positive structural classification consistent with the counterexample.

Source Theorems 2.4–2.5 provide detailed balance for translation-invariant stationary laws and all one-dimensional stationary laws respectively. The full d=2 stationary-law specialization uses the separate independently developed entropy-flux theorem, in frozen note Martinelli-Shapira-Toninelli-KCM-Remark216-AllTwoDimensional-Stationary-Measures-Exact-Reversibility-NoTranslationInvariance-PositiveEntropyFlux-BoundaryReciprocalSum-Review-20261229.md. Consult its audit and final public wording before invoking it. The unconditional equivalence between local detailed balance, reversibility and (1), and the existence of hypergraph Gibbs laws, do not depend on it.

Direct gate: source arXiv v1, current ICM survey and underlying reachability prior verified. Source-specific WRS live ID and kinetically constrained broad queries returned 0; Diderot live broad query returned none; TruReturing conjecture catalog no source-author or phrase match; old repo exact ID search returned no hit (parallel reversal theorem separate). Additional searches for kinetically constrained, Gibbs, bootstrap fiber, stationary hypergraph/finite-change, and tail equivalence found foundational KCM and ordinary Gibbs literature, but no exact statement of (1)/(4). Priority remains provisional. Avoid claim that all non-translation-invariant stationary KCM laws in d≥3 are reversible; avoid existence on every general nonclosed fiber; and do not call the general fiber specification quasilocal. 


[Geometry audit](Audit-Fiber-Classification-Geometry.md) · [Prior audit](Audit-Fiber-Classification-Prior.md) · [Exact all-neighbor finite Lean core](AllNeighborFiber-Lean/README.md).
