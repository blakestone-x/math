# Scale-free uniform simple networks: exact static-routing and separator exponents beyond the structural cutoff

AI-assisted manuscript dated 27 December 2026. Two independent internal mathematics/source audits passed; same source program, not separate named solve. Priority provisional.

## 1. Exact source, prior and scope

S. Sreenivasan, R. Cohen, E. López, Z. Toroczkai and H. E. Stanley, *Communication Bottlenecks in Scale-Free Networks*, arXiv:cs/0604023v1 https://arxiv.org/pdf/cs/0604023, published as *Structural bottlenecks for communication in networks*, Phys. Rev. E 75 (2007)036105, https://doi.org/10.1103/PhysRevE.75.036105. The preprint p2 defines static one-path routing per pair, maximum vertex betweenness B and optimum B_opt; p3 defines B_T=max |A||B|/|X| over nonempty partition A,X,B with no A–B edge. The preprint Eq6 estimates B_T by n^{γ/(γ−1)} (degree mass exponent γ), with structural cutoff n^{1/2} for γ<3 giving n^{3/2}. Importantly the published version p036105-3 Eq7 already proposes the threshold hub separator and degree-d vertices whose every neighbor is in that hub set, including the heuristic transition at γ=5/2 for d=3. That mechanism and transition are prior, not novel. Its journal text is available via https://www.academia.edu/15179265/Structural_bottlenecks_for_communication_in_networks . The literal exact B_T attainment question is already negatively answered by the classical node-capacitated flow-cut gap and bounded-degree expanders; no new claim there.

Our group's prior configuration-model proof, published at https://github.com/blakestone-x/math/tree/main/Graph-Theory/Sreenivasan-ScaleFree-Configuration-Exact-Static-Routing-Exponent-20261227 , gives the exact exponents in the unconditioned configuration pairing adjacency model and explicitly excludes uniform simple realization. Current main f775c44972432a5e132e00279a410eca0c46ea4d at this study's prior check; broad code query Sreenivasan uniform simple congestion returned only that parent and its audit. Direct conventional source DOI and scale-free uniform-simple separator/routing searches found source or generic routing literature, not exact simple phase theorem. Specialist priority screening incomplete; no first-priority claim.

The crucial transfer tool is established prior: Pu Gao and Yuval Ohapkin, *Subgraph probability of random graphs with specified degrees and applications to chromatic number and connectivity*, Random Structures & Algorithms, DOI10.1002/rsa.21123, arXiv:2007.02216 https://arxiv.org/pdf/2007.02216, Theorem1/Corollary2 and Section3 Claims14–15. These establish the general conditional edge logistic approximation with J(d)=sum of the largest Δ degrees small relative to residual stub mass. Their three-edge switches explicitly allow the shared endpoint. We give an elementary specialized reconstruction (two-edge upper and three-edge lower) to keep the separator proof self-contained, not claiming new switching theory. The stronger 2025 paper arXiv:2510.24276 also extends prescribed degree subgraph probabilities to forbidden-edge restrictions, unnecessary here. Earlier group's Takabe–Nakano–Wadayama uniform-simple node-fault threshold uses the same two-edge upper bound for a distinct increasing-minimum-degree regime: https://github.com/blakestone-x/math/tree/main/Graph-Theory/Takabe-Nakano-Wadayama-Scale-Free-Node-Faults-Exact-Critical-Windows-Two-Models-20261226 . No claim of uniform simple/configuration equivalence in total variation, or graphical conditioning on random pairings. We condition only iid sampled degree sequences on graphicality and parity, then sample uniformly from simple labeled realizations.

## 2. Main theorem

Fix an integer d≥3 and an integer-valued law D supported on {d,d+1,…}, P(D=d)>0, whose survival tail satisfies P(D≥t)~C t^{−τ}, C>0, τ=γ−1>1. Let a=(τ−1)/τ. For each n, choose iid degrees from D, or choose iid from D conditioned on D≤floor(n^β), where 0<β≤1/τ is fixed. Condition the resulting degree sequence on even sum and graphicality, then choose a uniformly random simple labeled graph G_n on those actual degrees. In all-one-parity cases take n along the admissible subsequence (as in the configuration parent). No joint-assortativity independence assumption.

With probability tending to one, G_n is connected. Write
κ_nat=max(0,1−d a),
κ_β=β max(0,τ−d(τ−1)).
Then in probability,
log B_T(G_n)/log n and log B_opt(G_n)/log n both tend to 1+κ_nat (untruncated), and to 1+κ_β (hard cutoff).
The betweenness convention may be internal unordered-pair, half or full endpoint charges, or ordered symmetric reversed paths; these change only fixed factors or O(n) additive costs, not exponents. This includes actual simple power-law degrees with no structural cutoff when 2<γ<3, and the full source structural cutoff β=1/2 in that regime. At d=3 the latter exponent is 1+max(0,(5−2γ)/2), exactly the previously proved configuration exponent. Natural exponent is 1+max(0,(5−2γ)/(γ−1)) at d=3. The source's heuristic transition is rigorous also in this model; there is no claim of precise logarithmic correction. Routing is static fixed-path, not dynamic backpressure or stochastic queue stability.

## 3. Degree sequence properties and graphicality

Use deterministic sequence d_i, sum L, max Δ, and W(S)=Σ_{i∈S}d_i. Put Q=Σ_{j≤Δ}d_(j), decreasing order statistics. The same degree estimates as configuration parent hold with high probability before imposing graphicality. To recall their proof, parity conditioning has probability bounded away from zero if the fixed law has both parities, since P(even sum)=[1+(E(−1)^D)^n]/2 and truncated parity imbalance stays bounded away from ±1. Otherwise admissible n ensures parity automatically. Tail uniform integrability and truncation LLN imply L/n→μ=E D and count of degree d equal to (P(D=d)+o(1))n. Indeed truncate variables at large M, use bounded-variable variance and bound empirical tail expectations by the uniform tail mean via Markov. For any small fixed η>0, dyadic order-index count and Markov give D_(j)≤C n^{1/τ+η} j^{-1/τ} for all j with probability 1-o(1); at threshold n^{1/τ+η} j^{-1/τ} the expected number above threshold is O(j n^{−τη}), sum over O(log n) dyadic j, then interpolate. Thus
W(S)/L≤C n^η(|S|/n)^a, all nonempty S.                     (1)
Also in hard cutoff W(S)/L≤C n^{β−1}|S|. These hold with deterministic constants on high-probability events. Further, for every ζ>0 choose δ>0 so uniformly W(S)≤ζ L whenever |S|≤δn, by truncation at fixed M with tail empirical mean small and adding Mδn. In particular sup_{|S|≤n^{1−ε}}W(S)=o_P(n) for each fixed ε>0; choose deterministic o(n) upper on high-probability events by diagonalization.

The graphicality conditioning is harmless: the rank estimate gives Δ≤n^{1/τ+η} times fixed constant and
Q≤C n^{1/τ+η} Δ^a = O(n^{1−a²+(1+a)η})=o(n)
when η is small; here 1/τ+a/τ=1−a². Also Δ=o(n). For each 1≤k≤Δ, sum of the largest k degrees at most Q=o(n), whereas the right side of the Erdős–Gallai inequality k(k−1)+Σ_{j>k}min(k,d_(j)) is at least n−k=(1−o(1))n. For k>Δ, the top sum≤kΔ≤k(k−1). Thus every inequality holds on the good event, and even sum gives graphicality. This proves graphicality with probability tending to one conditional on even sum. In particular the stipulated actual simple random graph exists and has the same typical degree sequence asymptotics as the iid input. We shall use E=8Δ+2Q=o(n), with deterministic o(n) uniform bounds on chosen typical events. No finite second moment assumed.

## 4. Prior switching lemma in the exact exposure convention

Fix any graphical degree sequence and any set F of already specified present edges with nonempty uniform family of realizations containing F. Let r_v=d_v−deg_F(v), R=L−2|F|. For uv∉F, write A_1,A_0 for the compatible families with uv present/absent.

Upper bound: in graph of A_1 choose oriented residual edge ab, with u,v,a,b distinct and missing full edges ua,vb. Remove uv,ab and insert ua,vb. At most 4Δ choices of oriented ab have endpoint u or v, at most Q have a in N(u), and at most Q have b in N(v). Thus at least R−4Δ−2Q valid choices; inverse from A_0 chooses residual ua,vb, at most r_u r_v choices. Double counting gives
P(uv∈G|F)≤r_u r_v/(R−E), if R>E.                        (2)

Lower bound: in graph of A_0 choose residual ua,vb (r_u r_v ordered choices; a=b allowed). Choose oriented residual edge xy with endpoints outside {u,v,a,b}, with ax,by both absent from the full graph. Remove ua,vb,xy and insert uv,ax,by. Endpoints x,y are distinct because graph is simple. If a=b, the two new edges ax and ay are still distinct and degrees preserved; otherwise they are also distinct. Removed edges residual and new edges absent full graph, so F preserved. Excluding x,y incident to four endpoints costs at most 8Δ orientations, excluding x∈N(a) and y∈N(b) costs at most 2Q. Hence ≥R−E choices for every pair ua,vb. Conversely from A_1 choose ordered oriented residual edges ax,by, at most R² choices, which determine the input and all orientation labels by reversing. Double counting gives |A_1|R²≥|A_0|r_u r_v(R−E). Solving yields
P(uv∈G|F)≥ r_u r_v(R−E)/[R²+r_u r_v(R−E)] .             (3)
These formulas remain valid if one family is empty, by the same inequalities, or if residual degree zero (then both bounds zero). In the regimes R≥c n and E=o(n), with u of fixed degree d, Δ=o(n), both (2) and (3) give uniformly
P(uv∈G|F)=(1+o(1)) r_u r_v/R .                          (4)
The two-edge bound is all that is needed for arbitrarily large endpoints in upper estimates. Equation (3) is the Gao–Ohapkin specialized three-switch result; their Corollary2 stronger logistic form is fully credited. 

Adaptive exploration: choose a vertex u with r_u>0 using only F and any independent exploration randomness, and reveal a uniformly chosen residual neighbor. Given a potential revelation v, conditional likelihood among compatible full graphs containing uv is exactly 1/r_u, fixed by the history. Hence the conditional law after revealing uv remains uniform on graph realizations containing the new F (no absent-edge restrictions). By induction this holds at every history even when conditioning on successful reveals, if the actual revealed history is fixed. Thus the next-neighbor probability in a set B is at most r(B)/(R−E), by (2) after dividing each edge probability by r_u and summing; can include forbidden self or already-revealed neighbor in this upper bound. For bounded-degree u, (4) gives corresponding relative lower/upper (1+o(1)) r(B\(N_F(u)∪{u}))/R, where N_F means already revealed adjacent vertices. This exclusion is indispensable in the rare hub events below; we never count a repeated neighbor as a possible simple edge.

## 5. Uniform upper bound for all separators and connectivity

Let κ denote κ_nat or κ_β. From (1) and cutoff if present, for each fixed ξ>0 with high probability
sup_{1≤x≤n} (n/x)(sup_{|X|=x}W(X)/L)^d≤n^{κ+ξ}.       (5)
Untruncated: up to C^d n^{dη}, bound is (n/x)^{1−da}, maximum n^{κ_nat}. Hard cutoff: minimum of n^{1+d(β−1)} x^{d−1} and n^{1−da}x^{da−1}, times at most C^d n^{dη}. If da≥1 the second is≤1; otherwise first increasing, second decreasing, intersect at x_0=n^{1−βτ}∈[1,n], giving n^{β(τ−d(τ−1))}. Choose η tiny relative ξ.

For any ε>0, an offending separator with B_T>n^{1+κ+ε} must have s=min(|A|,|B|)>x n^{κ+ε}, x=|X|≥1, since |A||B|≤sn. Orient A as smaller, s≤n/2; only κ+ε<1 nontrivial.

### Small side s≤δ n

Fix disjoint A,X with x≤s, w=W(A), b=W(X). Choose ζ small, then δ so both w,b≤ζ L uniformly. Reveal residual neighbors from vertices of A until all their stubs exposed or an A–B edge appears. At most w edges exposed so R≥L−2w. For ζ≤1/8 and E=o(L), R−E≥L/3. In each history without cross edge, next neighbor in X has probability at most A_*=3b/L, and in A at most H_*=3w/L. These reduce the remaining A mass by1 and2 respectively. If H_*>0, define f=A_*+√H_*. Then A_*/f+H_*/f²≤1 (check f²−A_*f−H_*=A_*√H_*≥0). Backward induction on remaining A mass gives probability to finish with no cross edge ≤f^w (base mass0; internal case impossible when mass1). Here w>0 since d≥3. This handles all internal dependencies and excludes loops by using only legal actual simple reveals. 

Choose ζ still smaller so f≤exp(−1/2), uniformly. The function log(f(w)^w)=w log(A_*+√(3w/L)) has derivative log f+ [√(3w/L)]/(2f)≤0. Since w≥ds, it is decreasing throughout [ds,w]. Hence for any fixed A of size s,
P(no A–B edge)≤[3b/L+√(3ds/L)]^{ds}.                  (6)
Union over A, using L≥dn and (u+v)^d≤2^{d−1}(u^d+v^d), gives ≤[C_d((n/s)(b/L)^d+(s/n)^{d/2−1})]^s. On an offending separator, (5) with ξ<ε/2 bounds first term by n^{−ε/2}. Pick δ small so second term makes total bracket≤1/4 eventually. Choices of X with x≤s/n^{κ+ε} bounded by (s+1)n^{s/n^ε}=exp(o(s)) uniformly when s≥n^{κ+ε}. Sum ≤o(1) over all small s. This is unconditional graph probability given any fixed good degree sequence.

### Macroscopic side δn≤s≤n/2

Now offending x≤n^{1−ε}. Uniform integrability gives b=o(n), and choices of X are exp(o(n)) uniformly over sizes x≤n^{1−ε}. First expose every edge meeting a residual stub at X until none remain. This is adaptive F exposure, at most b edges, so remaining stubs all on A and B. Denote masses w',v'; w'≥ds−b and v'≥d(n−s−x)−b, both Θ(n), and w'+v'≤L=O(n). The conditional family remains uniform and these estimates hold for every successful exposure history.

If there is no A–B edge, all residual stubs of A must be paired internally as actual simple edges, so w' even (otherwise probability zero). Reveal A neighbors. On any successful prefix with i internal edges, R=w'+v'−2i and A mass w'−2i. Since R≥v'≥cδ n, (2) and adaptive reveal bound give probability of no cross edge at most
Π_{0≤i<w'/2} (w'−2i)/(w'+v'−2i−E).                   (7)
If v' odd then event impossible too; both even required since residual total even. Compare (7) to the exact configuration isolation factor
Π_i (w'−2i−1)/(w'+v'−2i−1)=(w'−1)!!(v'−1)!!/(w'+v'−1)!!.
Numerator ratio Π_i (w'−2i)/(w'−2i−1) is O(√w') by the central binomial coefficient, and denominator ratio is exp(O(n E/n))=exp(o(n)), since each factor differs multiplicatively by 1+O(E/n) and there are O(n) factors. Thus (7) ≤ exp(o(n)) times that configuration factor. Stirling gives its log as −[(w'+v')H(w'/(w'+v'))]/2+O(log n), with H(t)=−t log t−(1−t)log(1−t). The homogeneous entropy function E_h(u,v)=(u+v)H(u/(u+v)) has positive derivatives log((u+v)/u), log((u+v)/v), uniformly bounded for proportional masses. Lowering arguments to ds−b and d(n−s−x)−b therefore gives E_h(w',v')≥dn H(s/n)−o(n) uniformly. Multiplying by choices of A ≤exp(n H(s/n)) and X exp(o(n)), the exponent is ≤−(d/2−1)n H(s/n)+o(n)≤−c n. Sum over sizes negligible. Bounds uniform over X-exposure outcomes, so conditioning and averaging valid.

Connectivity: use same estimates with X empty, x=b=0. Small s union bound is [C_d(s/n)^{d/2−1}]^s; s≤√n tends geometrically to0 and √n<s≤δn is geometrically small with fixed ratio<1/4. Macro s entropy bound unchanged with no X. A disconnected graph would have a nonempty component of ≤n/2 vertices with no cross edge. Thus connected w.h.p., and all-separator upper gives B_T≤n^{1+κ+ε} w.h.p. for every ε>0.

## 6. Relative concentration of true low-degree neighbors in hub set, all cutoffs

Connected graphs here with a degree-d vertex have B_T≥(n−d−1)/d by using A={that vertex}, X=its actual d distinct neighbors, B=rest; handles κ=0.

When κ>0, set β_*=1/τ untruncated or β_*=β cutoff. Choose small η>0, r=n^{β_*−η}→∞. Let X consist of vertices with degrees in [ceil r,floor(2r)], so no degree-d vertex lies in X eventually. Regular variation and iid binomial concentration imply |X|=x=Θ_P(n r^{−τ})→∞ (exponent positive by η), W(X)=b between r x and 2r x, L/n→μ. Condition on good deterministic degrees and hub X. Write q_X=b/L. 

Fix j=1 or2 distinct degree-d roots. Expose all their residual neighbors sequentially, restricting to successful histories with every neighbor in X. These histories reveal exactly jd edges, R=L−O(1), r(X)=b−O(1), and at the current root at most d already revealed neighbors in X, each full degree≤2r. The admissible residual mass of X is therefore b−O(1)−O(dr)=(1−o(1))b, uniformly because x→∞. Both (2),(3), or directly Gao–Ohapkin Corollary2 with r_u≤d, r_v≤2r≤Δ=o(L), now give
P(next neighbor in X | successful fixed history)=(1+o(1)) b/L
uniformly. This is a *relative* estimate even if q_X→0, unlike the weaker additive complement lower bound; it depends only on R=Θ(n), E=o(n), Δ=o(n) and x→∞. Adaptivity as in Section4; no independent neighbors assumption. Multiplying the jd conditional factors (j,d fixed) yields
P(all neighbors of all j roots in X | degrees)=(1+o(1))q_X^{jd}.        (8)
These events refer to actual distinct neighbors of the uniform simple graph. In particular pairwise relative covariance tends to zero. Let Z count degree-d vertices with all neighbors in X. Then EZ∼N_d q_X^d with N_d=Θ(n), and Var(Z)/(EZ)^2≤1/EZ+o(1). Here
n q_X^d/x = n^{(β_*−η)(τ−d(τ−1))+o(1)},
positive exponent since κ>0 and η<β_*. Hence EZ→∞ and Z/EZ→1 in probability, conditional uniformly on typical degrees. Also Z=o_P(n) by q_X→0, and x=o(n). Let A be exactly these Z vertices, B=rest outside A∪X; no A–B edge. All sets nonempty w.h.p., so
B_T≥Z(n−Z−x)/x
 = n^{1+(β_*−η)(τ−d(τ−1))+o_P(1)}.
Let η be arbitrarily small. For natural cutoff β_*=1/τ the exponent tends to 1+κ_nat; for fixed hard cutoff tends to 1+κ_β. This gives lower matching all-separator upper. Taking iid degrees conditioned on graphicality/parity was justified in Section3, and all estimates are uniform on suitable deterministic high-probability degree events.

## 7. Routing transfer and conclusion

For every finite connected graph, B_T≤B_opt because each A–B pair route must visit X internally. Classical node-capacitated flow-cut theorem (Feige–Hajiaghayi–Lee, DOI10.1137/05064299X; see §6 of the configuration parent for exact half-endpoint convention) gives fractional all-pair route congestion ≤C log(n+1)(B_T+n), since cut-crossing demands are |A||B| and demands incident to X at most n|X|. Independent path rounding yields deterministic static routes with O(log(n+1)(B_T+n)) maximum load, by a Chernoff per-vertex bound and union; take simple paths after removing cycles. The configuration parent's self-contained alternative metric-LP argument gives O(log² n) instead, also sufficient. Thus log exponents equal. This is a direct prior theorem application, not a new flow-cut method or exact optimum constant. 

The substantive extension is the exact polynomial congestion/vertex-separator phase on uniform simple *actual degree sequence*, for every finite-mean power tail and all polynomial cutoffs through the natural scale. Simplicity weighting can substantially change high-hub edges, so no conditioning a configuration draw on rare simplicity was used; relative bounded-degree hub-event switching and entropy count handle this directly. The full published Sreenivasan heuristic mechanism, exact classical conditional edge theorem, and earlier configuration theorem are credited. No claim of a general degree-sequence-only extremum over arbitrary realizations, uniqueness of the extremal separator, preferential-attachment analogue, or exact logarithmic correction. Independent cold audits required before any release.
