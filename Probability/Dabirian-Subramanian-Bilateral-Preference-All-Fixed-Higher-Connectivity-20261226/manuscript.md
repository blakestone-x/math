# All fixed higher-connectivity thresholds in bilateral preference random graphs

Substantial generalization of the exact ordinary connectivity-window theorem for LK(n,k), in the research program motivated by Dabirian–Subramanian arXiv:2209.05677. The original source explicitly asks for ordinary connectivity, degree laws and concentration, not this full higher-connectivity theorem, so we classify this as a generalization rather than another named problem solved. Independent internal mathematical audit passed; external review and priority remain provisional.

## 1. Statement

On K_n assign independent continuous uniform [0,1] weights to all unordered edges; in LK(n,k), an edge is retained iff it has rank at most k in both endpoint stars. Fix a positive integer ℓ, set j=ℓ−1, and let k≥1 be an integer. For the full theorem assume
    
    k = log n + j log log n + O(1).                            (1)

Write D_v for the degree of v, M_n for the number of vertices with D_v≤j (minimum degree below ℓ), and

    λ_n = n e^-k k^j/j!.

We prove:
    
    d_TV(Law(M_n), Poisson(λ_n)) → 0;                          (2)
    P(LK(n,k) is ℓ-vertex-connected) = e^-λ_n + o(1);
    P(LK(n,k) is ℓ-edge-connected) = e^-λ_n + o(1).             (3)

More strongly, whp the minimum-degree event, ℓ-vertex-connectivity, and ℓ-edge-connectivity are equivalent. For every fixed r≥1,
    
    P(D_1≤j,...,D_r≤j) ∼ (e^-k k^j/j!)^r;                    (4)

and the one-vertex probability of exactly j neighbors is asymptotic to e^-k k^j/j! as well. Thus if k−log n−j log log n→c, (3) tends to exp(−e^-c/j!), with integer-lattice caveat as usual. If that offset tends to +∞ or −∞, the respective properties hold or fail whp by monotonicity.

In the process using the same pair weights for every k, let κ_min, κ_vertex, κ_edge be first k with, respectively, minimum degree at least ℓ, ℓ-vertex-connectivity and ℓ-edge-connectivity. Then

    P(κ_min=κ_vertex=κ_edge)→1.                                (5)

The case ℓ=1 agrees with the ordinary connectivity and isolated-vertex result in the adjoining manuscript. No assertion for ℓ growing with n, Hamiltonicity, precise diameter, or graph processes with fresh independent weights at each k.

## 2. Exact independent-rank kernel for fixed small degree

For integer h≥1 let f_h(t)=P(Poisson(t)≥h), q_h(t)=1−f_h(t), F_h(t)=∫_0^t f_h(u)du=E[(t−Γ_h)_+], with Γ_h Gamma(h,1). Also put Q_h(t)=t−F_h(t)=E[min(t,Γ_h)]. Let T_1<...<T_k be arrival times of a unit-rate Poisson process. Independently conditional on these times mark each point accepted with probability q_k(T_i), rejected with probability f_k(T_i). Let W be total accepted. For fixed integer j≥0 and k>j, condition on T_k=t and the preceding independent uniform times (unordered). Then

    P(W=j) =
      1/[j!(k−1−j)!] ∫_0^∞ e^-t f_k(t) Q_k(t)^j F_k(t)^(k−1−j) dt
    + 1/[(j−1)!(k−j)!] ∫_0^∞ e^-t q_k(t) Q_k(t)^(j−1) F_k(t)^(k−j) dt,     (6)

where the second term is omitted if j=0. The combinatorial coefficients choose j successes among preceding k−1 points when the last is rejected, or j−1 when it is accepted; the T_k density cancels all factors of t from conditional uniform sampling.

We claim

    P(W=j) ∼ e^-k k^j/j!, and hence P(W≤j) ∼ e^-k k^j/j!.       (7)

This holds for k→∞ with j fixed and after truncating to T_k≤Ck for C any sufficiently large fixed constant. Here are the details. For all t, Q_k(t)≤k and F_k(t)≤(t−k)_++√k as shown by the expectation formulas and VarΓ_k=k. On t≥1.5k, Gamma and Poisson Chernoff tails (or equivalently Gamma waiting time tails) give

    Q_k(t)=k−O(k e^-c k), F_k(t)=t−k+O(k e^-c k),
    f_k(t)=1−O(e^-c k), q_k(t)=O(e^-c k),

uniformly for some c>0. Therefore on this region the first integrand equals (1+o(1)) k^j e^-t (t−k)^(k−1−j), uniformly, and (k−1−j)! times e^-k is the integral of the latter without k^j over t≥k; dropping t<1.5k loses an exponentially small relative fraction by Gamma lower tail. On t≤k, the first integrand after dividing by (k−1−j)! is bounded in integral by k^j k^((k−1−j)/2)/(k−1−j)!; this is exp(−Θ(k log k)), negligible vs e^-k k^j. On k<t<1.5k replace F with t−k+√k and f≤1: the integral divided by (k−1−j)! is bounded by k^j e^(-k+√k) times a Gamma lower-tail probability at 0.5k+√k, again negligible. The second term is estimated identically (with m=k−j and k^{j−1}) below 1.5k, and above it has additional factor q_k(t)=O(e^-ck), so is o(e^-k k^j). This proves (7). Smaller values of W than j have asymptotically lower order, proving the cumulative claim. Truncation T_k>Ck contributes at most Gamma tail exp[−k(C−1−log C)] = o(e^-k k^j) for sufficiently large C.

## 3. Relative finite-binomial comparison and exposure estimates

We reuse and detail the rare-event control in the adjoining ordinary connectivity paper. Assumption (1) ensures k∼log n, so every asymptotic estimate there remains valid. In particular for any fixed r and constant C>0, for M=n−O_r(k), H integer with k/2≤H≤k, 0<t≤Ck, the binomial rejection probability P(Bin(M,t/n)≥H) equals (1+o(1/k)) f_H(t) uniformly. The mass ratio calculation is

    P(Bin(M,t/n)=z)/P(Poi(t)=z)=(M)_z/n^z (1−t/n)^(M−z)e^t.

It is 1+O_r(k²/n) uniformly z≤C'k, any fixed C'. An upper bound exp(O_r(k²/n)) for all z follows from log ratio ≤−z(z−1)/(2n)+(n−M+z)t/n; the maximum quadratic is O_r(k²/n). The Poisson relative tail beyond sufficiently large C'k starting from H≤k is exponentially small in k by consecutive mass ratios (or Stirling). Thus the rejection comparison above is relative. For acceptance with threshold k, P(Bin(M,t/n)≤k−1)=(1+O_r(k²/n))q_k(t) directly by mass ratios on all z≤k−1. Both comparisons therefore preserve any product of O(k) probabilities up to factor 1+o(1), even for rare outcomes.

Fix r root vertices, expose their independent outside stars (edges from the roots to vertices outside the root set). Denote ordered top-k outside candidate sets C_i, corresponding ordered scaled weights T_{i,1},...,T_{i,k} (multiply weights by n), and C_set their union. The label samples are uniform independent across roots and independent of top-order weights. Root-root edges and outside-to-outside edges remain independent of these stars. Define:
- E: all T_{i,k}≤Ck, choosing C sufficiently large depending on r,j.
- L=rk−|C_set|, repeated candidate occurrences.
- R: number of edges within C_set of weight ≤Ck/n.
- B_root: some root-root edge ≤Ck/n.
- B_cross: an edge from root i to a candidate of another root not in C_i has weight ≤Ck/n.

As in the ordinary proof, P(E^c)=o(e^-rk) with an arbitrarily large constant in the exponential rate if desired. Conditional on all labels, R is binomial with O_r(k²) trials and probability Ck/n. Sequential label exposures and binomial factorial bounds give P(L≥l)≤(C_r k²/n)^l and P(R≥a|labels)≤(C_r k³/n)^a, all integers l,a≥0. The events L≥k/4 or R≥k/4 have superexponentially small probabilities in k. B_root independently has probability O_r(k/n). Conditional on top-k weights and labels on E, outside-root weights not in that root's C_i are independent uniform above its kth weight, so P(B_cross|top arrays/labels)=O_r(k²/n). These latter root edges are independent of candidate-to-noncandidate rank variables once root weights are exposed. The good event is E, L=R=0, B_root and B_cross absent; these extra good conditions all have conditional probability 1−o(1) uniformly over disjoint labels and top arrays satisfying E.

Let A be the event all r root degrees are ≤j. On A each root's first h=k−r+1 outside candidates include at most j accepted outside edges, because these h candidates are among its actual first k proposals. Drop duplicate requirements by retaining one occurrence per distinct vertex among these h lists, assigned by a fixed rule based on ordered labels; the numbers L_i dropped per list satisfy ΣL_i≤L. Among the remaining distinct constraints in each list, all but at most j must be rejected. For a candidate's rejection on E, its rank count outside the roots and C_set must be at least H=k−R−(r−1), since at most R small internal-C_set edges and at most r−1 other-root edges can contribute. This threshold is ≥k/2 for R<k/4. The sets of external rank-count edges for distinct candidates are disjoint and independent of all exposed root stars and internal candidate edges. Thus conditional on exposures, probabilities of rejection constraints in these external counts multiply for distinct retained candidates, and each is bounded by (1+o(1/k)) f_H(t).

We need an upper bound for A using this implication without preselecting which j edges succeed. For root i, drop also its hth outside candidate requirement and retain only m_i=h−1−L_i−j rejected constraints among the first h−1; m_i≥k/2 eventually. The event A implies the existence of such a subset of *nonduplicate* rejected constraints at every root. Union bound over these subsets gives a sum of products of rejection probabilities, for which the distinct-label external independence just established applies. After replacing probabilities by the numerical f_H factors, enlarge this nonnegative sum over all m_i subsets of first h−1 indices, including indices whose labels were dropped; this is an algebraic enlargement of an upper bound, not a claim of independence for discarded labels. Conditional on the hth outside weight t, this symmetric sum has expectation at most

    binom(h−1,L_i+j) (F_H(t)/t)^m_i.

The hth scaled order-statistic density on E is (1+O_r(k²/n))e^-t t^(h−1)/(h−1)! as in the ordinary proof. Drop the condition on T_k while keeping t≤Ck for an upper bound, integrate, and use t^(L_i+j)≤(Ck)^(L_i+j). The integral for this root is at most

    (1+o(1)) (Ck)^(L_i+j)/(L_i+j)! ⋅ 1/m_i! ∫_0^∞ e^-t F_H(t)^m_i dt
        ≤ 3 (Ck)^(L_i+j) e^(-H+√k).

The last bound follows from the ordinary proof (5): F_H(t)≤(t−H)_+ +√H, t<H contribution divided by m_i! superexponentially small, t≥H contributes at most e^(-H+√H). This uses only H,m_i each at least k/2 and at most k.

Labels and R are independent of all ordered top arrays, so after multiplying the root integrals and allowing ΣL_i≤L, we get

    P(A,E | labels,R=a) ≤ C_(r,j) k^(rj) e^(-rk+r a+C_r√k) (Ck)^L           (8)

for L,a<k/4. This upper proof remains valid uniformly conditional on root-root weights, and restricting to B_cross incurs the O_r(k²/n) factor, because its conditional probability given top arrays is bounded uniformly and its variables are excluded from external rejection counts. Restricted event B_root incurs O_r(k/n) by independence.

Summing (8) over L≥1 or R≥1 in the bounded ranges yields relative to e^-rk k^(rj) an upper bound of order
    
    e^(C_r√k) Σ_{l,a≥0,l+a≥1} (C'k³/n)^l (C'e^r k³/n)^a = o(1).

Adding P(E^c), P(L≥k/4), P(R≥k/4) remains negligible. When l=a=0, restriction to B_root or B_cross again yields relative e^(C_r√k) O_r(k²/n)=o(1). Therefore

    P(A and exposure not good)=o(e^-rk k^(rj)).                (9)

This is a relative rare-event bound, not merely high-probability disjointness.

## 4. Sharp low-degree joint laws on the good event

On good exposure, no root-root edge is proposed. Every root's actual proposals are exactly its k outside candidates, candidate labels pairwise distinct, and all their other root edges and internal candidate edges exceed Ck/n. Each candidate's rejection or acceptance of the associated root edge therefore depends exactly on an independent Bin(M,t/n) count of remaining edges with M=n−r−rk; no two such rank sets share a pair weight. Conditional on top arrays and the good edge conditions, all decisions are independent. Both success and failure probabilities are relatively approximated by q_k(t) and f_k(t) as in §3, so every outcome's probability is multiplied by (1+o(1)) uniformly, and hence each event of at most j successes per root retains this multiplicative approximation after summing outcomes.

Disjoint labels have probability 1−O_r(k²/n), independent of order statistics. Other good small-edge conditions have conditional probability 1−O_r(k³/n) uniformly on E and do not involve external rank sets. The joint independent-root integral on the good event thus equals (1+o(1)) times the product of r top-array integrals of the ideal probability of ≤j acceptances, with T_k≤Ck. By the uniform order-statistic density comparison and (7), each factor is ∼e^-k k^j/j!. Together with (9) this proves (4). The same argument for exactly j successes at one root gives the stated exact-degree estimate (or subtract the corresponding at-most j−1 estimate).

Now E(M_n)_r=(n)_r P(A)∼λ_n^r for each fixed r. Under (1), λ_n stays bounded and bounded away from zero. The factorial-moment method, along any subsequence with λ_n→λ, gives convergence in law to Poisson(λ). Integer laws then converge in TV by convergence of each mass and tightness of tails; a subsequence compactness argument gives d_TV(Law(M_n),Poisson(λ_n))→0 for the full sequence. In particular P(min degree≥ℓ)=P(M_n=0)=e^-λ_n+o(1). 

## 5. Small separator components when minimum degree≥ℓ

We prove that the probability of minimum degree≥ℓ but failure of ℓ-vertex-connectivity tends to zero. For n>ℓ, failure of ℓ-vertex-connectivity means there is a set B of q≤ℓ−1 vertices whose deletion leaves a disconnected graph (q=0 includes ordinary disconnection). Take a connected component S of the remainder of size r≤(n−q)/2. We may and do delete from B any vertex not adjacent to S in the original LK graph: restoring such vertices preserves S as a connected component and leaves some vertex outside it. Thus every vertex of B is adjacent to S, and S is connected. If r=1, this isolated vertex after deletion has full degree ≤q<ℓ, contradiction. Hence r≥2. We first handle any fixed r≥2, q≤ℓ−1, for fixed disjoint sets S,B of these sizes.

Expose the r roots S but now use outside stars only to vertices outside S∪B. There are n−r−q such independent candidate labels per root, and their top k outside arrays and labels have exactly the same independence and relative density estimates as before, with n−r replaced by n−r−q. Keep C_set the union of the r top-k candidate sets; its vertices are outside S∪B. Let E mean these root kth scaled weights ≤Ck, choose C larger if needed to ensure P(E^c)=o(n^(-(r+q))) by the earlier Chernoff argument. L,R as before (overlap of sets, small internal C edges) have the same superpolynomial rare bounds. The event of no edge from S to V\(S∪B) implies at least the first h=k−(r+q−1) outside proposal edges per root must be rejected. Discard duplicate constraints and reduce rejection threshold to H=k−R−(r+q−1), allowing every edge to S∪B other than the one under consideration to be small. Independent remaining rank sets lie between distinct candidate vertices and vertices outside (S∪B)∪C_set. Thus the upper integral argument (8) applies with j=0 and with r+q−1 replacing r−1 in h,H. There is no requirement on any of the S∪B internal edges for the validity of this upper bound. Summing over L,R as before gives an upper bound e^-rk e^{O_(r,q)(√k)} on the no-cross event on E and truncated L,R, uniformly conditional on *all* weights within S∪B. The discarded large L,R are superpolynomially rare and can be bounded unconditionally.

On E each root in S has actual kth weight at most Ck/n, because adding the excluded edges only decreases the kth weight. If S is connected after removal of B, it has a spanning tree of r−1 retained S-internal edges, each of weight ≤Ck/n. Each q vertex of B has at least one retained edge to S, also of weight ≤Ck/n. These r−1+q distinct edges are all within S∪B; there are at most r^(r−2) r^q choices of such a tree and selected neighbors, a constant for fixed r,q. Their weights are independent, and are independent of the exposed outside root arrays, candidate labels, rank variables and internal candidate edges; moreover the preceding no-cross upper bound is uniform conditional on arbitrary values of all S∪B weights. Hence
    
    P(S,B witness a separator as described)
       ≤ C_(r,q) (Ck/n)^(r−1+q) e^-rk e^{O_(r,q)(√k)}
                                + o(n^(-(r+q))).

The little-o term accounts for E^c and extreme L,R and is uniform over choices of the fixed-size sets by exchangeability. Sum over at most n^(r+q) choices of S,B. Since e^-rk≤C n^-r (log n)^(-rj) under (1), the bound tends to zero: the leading power of n is n^(-(r−1)), while all remaining factors are polylogarithmic or e^{O(√log n)}. This excludes each fixed r≥2, q≤ℓ−1, without erroneously treating a small separator adjacent to no S vertex as requiring any edge. Choosing the minimal-neighbor separator precisely ensures the needed q distinct edges.

## 6. Large separator components

For k in (1) we have k∼log n. The ER sandwich G_-⊂LK⊂G_+ with cutoffs p_-=0.1k/n and p_+=5k/n holds whp by the Chernoff argument in the ordinary connectivity theorem. For any fixed q≤ℓ−1 and r≤(n−q)/2, a separator B of size q and its connected component S of size r after deletion require a tree in G_+|S and no edge of G_- between S and V\(S∪B), regardless of minimality. For specified tree and cut these pair weights are distinct and independent. Thus the union bound over all S,B and tree choices is

    n^q binom(n,r) r^(r−2) p_+^(r−1)
                                      (1−p_-)^(r(n−r−q))
      ≤ [n^(q+1)/(5k r²)] (5e k)^r exp(−k r/30),

for all large n, since n−r−q≥n/3. In (1), 5e k exp(−k/30)≤n^(-1/40) eventually. Sum this geometric bound over all r≥R_0 with fixed R_0>40(ℓ+1), and over the finite q=0,...,ℓ−1. The result is o(1). Failure of the sandwich itself has probability o(1). Together with §5 for sizes 2≤r<R_0, this proves that whp no failure of ℓ-vertex-connectivity occurs when minimum degree≥ℓ. The reverse implication is deterministic on n>ℓ, completing equivalence.

For edge connectivity, the elementary graph inequality vertex connectivity ≤ edge connectivity ≤ minimum degree implies it is squeezed between the same two events (or use the corresponding route/path formulation of Menger's theorem). Thus all three are equivalent whp, which proves (3) by §4. This generalizes the no-nontrivial-component argument to all fixed separator sizes; no assertion for a growing separator budget.

## 7. Outer regimes and hitting-time equality

Monotonicity in k under the common weights shows that if the offset in (1) tends to +∞, all three properties hold whp by comparison from below with floor(log n+j log log n+C), taking C→∞ after n. If offset tends to −∞, compare from above with floor(log n+j log log n−C) to show failure whp, using (2)–(3); integer rounding only multiplies the λ parameter by bounded universal factors.

Let k_- = floor(log n+j log log n−C), k_+ = ceil(log n+j log log n+C). By the bounded-window laws, whp up to a failure probability that tends to zero as C→∞ after n, κ_min and κ_vertex both lie in [k_-,k_+] (and κ_edge between them deterministically). For each k in this interval minimum degree≥ℓ implies ℓ-vertex-connectivity with failure probability o(1) uniformly over such sequences, by §§5–6. A union bound over the at most 2C+3 integers for fixed C gives this implication simultaneously whp. At κ_min in this interval the graph is therefore ℓ-vertex-connected, hence all three monotone hitting indices coincide. Let n→∞ then C→∞ to obtain (5).

## 8. Scope and priority

The underlying ordinary LK model and leading logarithmic threshold are La–Kabkab (2015) and Dabirian–Subramanian (J. Appl. Probab. 2026, DOI10.1017/jpr.2025.10051, arXiv:2209.05677). Their explicit open O(1) connectivity question and related questions are treated separately; this paper extends the mathematical mechanism of that proof to fixed higher vertex/edge connectivity and degree thresholds. ER sandwich, Cayley bound, monotone hitting comparisons and standard Poisson approximations are established tools, not originality claims. Known connectivity results for the unilateral Cooper–Frieze nearest-neighbor graph are a different model and should not be conflated.

Conventional source/title and bilateral preference minimum-degree/higher-vertex-connectivity searches on 26 Dec 2026 found original source/model and other unrelated unilateral nearest-neighbor connectivity results, not exact logarithmic-plus-loglog window or hitting result for LK. Specialist archive gate and expert validation not performed; priority provisional. The present generalization should be consolidated with other LK results wherever practical, not announced as multiple independent named conjecture resolutions.

References:
- H. Dabirian and V. Subramanian, Connectivity of a family of bilateral preference random graphs, J. Appl. Probab. 63 (2026), 552–579, DOI10.1017/jpr.2025.10051; arXiv:2209.05677.
- R. La and M. Kabkab, A New Random Graph Model with Self-Optimizing Nodes: Connectivity and Diameter, Internet Mathematics 11 (2015), 528–554, DOI10.1080/15427951.2015.1022626.
- Accompanying ordinary O(1) connectivity-window theorem, whose explicit relative-order-statistic exposure method is restated and generalized here.