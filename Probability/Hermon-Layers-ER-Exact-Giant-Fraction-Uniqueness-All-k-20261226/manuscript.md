# Exact giant fraction and uniqueness for the supercritical Erdős–Rényi layers model

**Status: two independent internal mathematical audits passed. Priority provisional; no external review.** This strengthens the sharp threshold answer to Hermon's 2018 ALEA Question 5.4 (arXiv:1611.01693, §5.3, published p.147). The companion uses the source-exact threshold proof already separately frozen. It concerns fixed k,c, not a critical scaling window, and adds a nonlinear characterization of the limiting giant fraction and uniqueness. No separate claim of another named conjecture resolution, external priority, or formal verification.

## 1. Statement and fixed-point formula

For k≥3 and c>c_k, let r_a(x), a=0,1, x∈[0,c], denote the survival probability of the marked Poisson(c) tree attempt process from the threshold proof. An attempt at age x with parent-younger flag a produces all its children if their younger count is at most k−1−a, and no children otherwise. Children's ages are a Poisson process of intensity one on [0,c]; type is (0,y) for y<x and (1,y) for y>x. The root has flag 0 (no parent). Write
\[
 L(x)=\int_0^x r_0(y)\,dy,\qquad
 R(x)=\int_x^c r_1(y)\,dy,\qquad
 F_q(x)=e^{-x}\sum_{j=0}^q x^j/j!\quad(q\ge0).
\]
Then r is the greatest [0,1]-valued measurable solution to
\[
 r_a(x)=F_{k-1-a}(x)-e^{-L(x)-R(x)}
                  F_{k-1-a}\bigl(x-L(x)\bigr).       \tag{12}
\]
Let
\[
 \rho_k(c)=\frac1c\int_0^c r_0(x)\,dx .
\]
In the simple G(n,c/n) model with independent uniform ages, write L_1≥L_2 for largest and second-largest component orders in T_k (zero if none). Then
\[
 L_1/n\xrightarrow{P}\rho_k(c)>0,\qquad
 L_2/n\xrightarrow{P}0.                            \tag{13}
\]
For c≤c_k, \rho_k(c)=0 by the threshold proof, so L_1/n and L_2/n both tend to zero; k=2 also gives zero for every finite c and k=1 is edgeless.

Formula (12) is not an assertion of uniqueness of all nonlinear fixed points: zero always solves it. Iteration from r_a≡1 converges monotonically to the stated greatest solution and gives an exact constructive characterization.

To derive (12), suppose the children's subtrees have independent survival indicators with probabilities r_0(y) or r_1(y), given ages. By Poisson splitting, the number of younger surviving attempts is Poisson(L), younger nonsurviving attempts Poisson(x−L), and older surviving attempts Poisson(R), all mutually independent. The probability of acceptance is F_{k-1-a}(x); the event of acceptance and no surviving child has probability e^(−L−R)F_{k-1-a}(x−L). Subtract to obtain (12). Iterating the same argument for survival to generation t gives the map initialized by r^0≡1. The events decrease with t, imply monotonicity of those iterates, and converge to survival. Any other solution in [0,1] is below every iterate by monotonicity of the map as a child-survival probability, so r is greatest. The root age is uniform on [0,c], hence \rho_k(c) is the root-survival probability.

The rest of the proof gives the exact finite-graph fraction, which does not follow solely from the marked tree calculation.

## 2. A finite conservative-bin theorem

Use the threshold proof's finite age partition into B positive-length bins, conservative same-bin-earlier rule, and fixed retained degree cap D≥2. We assume the bins were chosen sufficiently fine and D sufficiently large that its finite mean-addition margin (7) ≥ z_{ji}+4γ holds with strictly positive type weights z_{ji}. This is possible for each c>c_k. For this **fixed** conservative model we prove the largest component fraction tends to its own marked-tree survival probability \rho^{low}, and all other components have size O(log n) with high probability. Extra claims on the nonconservative graph will follow by refining the bins.

Recall the Poissonized graph construction: parameter λ_n=c/(n−c), independent Poisson(λ_n) pair multiplicities for distinct vertices, Poisson(λ_n/2) loops. Conditional on bin labels and degree vectors, stubs pair in independent uniform matchings between compatible source/target pools. The event of simplicity has probability tending to exp(−c/2−c²/4)>0 and gives exactly simple G(n,c/n) with independent ages. Therefore it suffices to prove the fixed-bin result in the unconditional Poissonized graph; every with-high-probability conclusion and convergence in probability to a deterministic constant transfers to the simple graph by conditioning.

There is a good degree-data event of probability tending to one with the following uniform constants, which may depend on the fixed bins,c,k,D:
- All compatible original pool sizes L_{ij}=L_{ji} are in [b n,C n] for b>0 and C<∞.
- The number of conservatively retained one-stub vertices in a fixed bin is at least b' n.
- The weighted conditional size-biased mean-addition bound (10) of the threshold proof holds for all ordered type pairs.
- For every triple (i,j,h), there are at least \beta n vertices in bin i with degree vector exactly e_j+e_h, with the interpretation of two stubs to j if j=h. These vertices are all retained since their total degree 2 is ≤k−1 and ≤D.

The last condition follows by the same bounded degree-vector empirical convergence as (9): the limiting independent Poisson(l_h) vector has strictly positive probability of every such degree vector since all bin lengths are positive. There are finitely many triples. The empirical convergence proof uses the fact that two vertices' degree vectors share only one edge multiplicity variable, giving covariance O(1/n) for bounded degree-vector indicators. Thus no extra assumption on the random graph is needed.

For the following conditional argument, fix any such good degree data. Until total pairings T≤2η n for sufficiently small fixed η>0, and after at most O(log n) seeds, the number of discovered retained vertices is at most T+O(log n)≤3ηn for all large n. The deferred matching rule and the arguments of the threshold proof imply:
(i) The active-weight drift is at least γ and increments bounded by B_0 when T<η n within ordinary trials;
(ii) whenever an active stub of type (j,i) is processed and T≤2ηn, for every desired target h the probability that it discovers an unseen retained vertex of bin i with exact degree vector e_j+e_h is at least p_0>0, uniformly over the past;
(iii) in the same range the probability that its partner is another active stub is at most C_0η, for a fixed C_0.

For (ii), at most 3ηn of each of the at least \beta n suitable vertices can have already been discovered. Every stub of an undiscovered retained vertex is free. For η<\beta/6 there are at least \beta n/2 such vertices, each with at least one compatible stub. The remaining compatible pool is at most Cn. Hence one can take p_0=\beta/(2C) (or a smaller constant ≤1). For (iii), at most 3Dηn stubs belong to discovered retained vertices; free partner denominator is ≥bn−4ηn−1. Choosing η<b/8 yields a bound C_0η, e.g. C_0=12D/b for all large n. Only the extra removal of another active stub is counted as a collision. The chosen active stub is always intentionally removed, and is not included in "collision."

### 2.1. A large active queue in one component

Choose η small enough for the above, for the threshold proof's drift argument and trial seed supply, and additionally for the collision requirements in §2.2 below. (All these preconditions involve only fixed degrees/bins and margins.) The threshold proof shows the first O(log n) trials reach the total pair budget floor(ηn) with probability tending to one; all earlier failed trials have duration ≤C_1 log n except with probability o(1). In particular the successful trial has relative duration t≥ηn/2, and all earlier completed components together use O(log²n) revealed pairs.

We show that at the end of this successful trial the active queue has linear size, not merely the component discovered so far. Conditional on the past of a trial, its stopped martingale increments after subtracting the conditional drift are bounded by 2B_0. On the event it terminates at the global budget after t steps with W_t<γ t/2, accumulated drift is at least γt, making the stopped martingale ≤−γ t/2. Azuma bounds this event by exp(−γ² t/(32 B_0²)). A union bound over at most O(log n) trials and ηn possible t≥ηn/2 gives o(1). Thus the active weight is at least γηn/4 with probability tending to one. Since weights are bounded by z_max and there are B² possible ordered types, some type (j,i) has at least
\[
  a_0 n,\qquad a_0=\gamma\eta/(4 z_{\max} B²)>0
\]
active stubs. The first component under exploration already contains a linear number of retained vertices, as proved by the threshold argument.

The rest of the construction is performed only on this component, with its active queue left intact except for explicitly chosen processed stubs and any extra stubs consumed in collisions.

### 2.2. Spreading a large frontier to every ordered type

We require a frozen frontier with a positive linear number of free active stubs of every ordered bin-pair type, including equal-bin types. We give a finite two-round construction.

Conditional Bernoulli concentration fact: if successive indicators have conditional success probabilities at least p∈(0,1], the probability of fewer than pN/2 successes in N trials is exp(−Ω_p(N)); this follows from bounded martingale differences and Azuma applied to their centered increments. If conditional probabilities are at most q>0, then probability of more than 2qN successes is exp(−Ω_q(N)) by the same argument (the event may of course be empty if 2q≥1). All applications below have fixed parameters and N a positive constant times n.

Choose t_1=floor(a_1 n), where a_1=min(a_0/4,η/4)>0. Tag the currently available type (j,i) stubs at the end of §2.1. Process exactly t_1 of those tagged initial stubs, choosing any available unused tagged stub each time. Their availability is assured deterministically because each revealed pair consumes at most two of the initial tagged stubs and t_1≤a_0 n/4. For each h∈[B], event (ii) gives conditional success probability at least p_0 that the partner belongs to an unseen degree-two retained vertex of bin i with exactly e_j+e_h stubs. This exposes exactly one new active stub, of type (i,h). Tag this newly generated stub as phase-1 output of type (i,h). The events for different h are distinct when appropriate; the argument requires only the lower bounds individually. The newly generated phase-1 stubs are not deliberately processed during this round. Uniform concentration and union over h show that at least p_0 t_1/2 phase-1 output stubs of every type (i,h) are generated, with probability tending to one.

By (iii), there are at most 2C_0η t_1 collisions in this first round except with exponentially small probability. Each collision can consume at most one newly generated phase-1 stub in addition to the deliberately chosen initial stub. Choose η so small that 2C_0η≤p_0/4. Then at the end of phase 1, there are still at least p_0 t_1/4 free tagged phase-1 stubs of every type (i,h). In particular for all large n there are at least s_0 n per type, where s_0=p_0 a_1/8>0.

For phase 2, for each h from 1 to B process exactly t_2=floor(s_0 n/(4B)) of the tagged phase-1 stubs of type (i,h), using only those tags as deliberate origins. Availability is guaranteed because phase 2 has at most B t_2≤s_0n/4 total steps, each consuming at most two of the phase-1 tags. At each step of the h-th stage, for every l, event (ii) gives conditional probability at least p_0 of reaching a new retained bin-h vertex with degree vector e_i+e_l, thus producing one new active stub of type (h,l). Tag these newly generated stubs as phase-2 outputs. In each stage there are at least p_0 t_2/2 such new stubs of every desired type with probability tending to one; union over finitely many pairs (h,l) preserves that probability. No phase-2 output tag is deliberately processed, even if it has the same type as a phase-1 tag.

Across phase 2 at most 2C_0η B t_2 additional active collisions occur with high probability by (iii) and concentration. Each consumes at most one phase-2 output tag. Strengthen the choice of η to 2 C_0η B≤p_0/4. Thus at the end of phase 2 at least p_0 t_2/4 phase-2 output tags of every type (h,l) remain free and active. This is at least q_0 n for all large n for some fixed q_0>0. The total extra pairings were t_1+B t_2≤ηn/4+s_0n/4≤ηn, since s_0≤a_1/8≤η/32. All steps stay within the cap T≤2ηn needed for (ii) and (iii); the number of seeds stays unchanged during these two rounds. The constants were chosen in order: fixed bins and weights, fixed positive \beta,b,C,p_0,C_0, then sufficiently small \eta, then a_0,a_1,s_0,t_1,t_2. There is no circular smallness condition.

At this point freeze the entire partially explored retained component and its active queue; do not expose any more of its stubs. Denote the resulting partial history a *good frontier history*. It has probability tending to one uniformly over good degree data, and contains at least q_0n free active stubs of every ordered type in one retained component C_*. Other completed components from failed trials account for O(log²n) vertices, each O(log n), since each discovered retained vertex required either a seed or one revealed pair. No undiscovered retained vertex has any paired stub.

### 2.3. Uniform avoidance bound outside the giant

Fix a good frontier history and an undiscovered retained vertex w. Conceptually explore its retained component using the remaining uniform matchings, stopping immediately if any revealed pair meets the frozen frontier. On all histories with no hit yet, the compatible partner pool for a selected active stub of type (j,i) contains at least q_0 n frozen frontier stubs of reverse type (i,j) (for equal-bin types the same type), none consumed by the no-hit exploration. The pool size is at most Cn. The conditional probability of hitting a frontier stub in the next revealed pair is therefore at least q=q_0/C>0 (replace by a smaller constant <1 if needed). The hit is an actual edge between retained vertices, so w then lies in C_*. This argument holds regardless of which other vertices are discovered in the hypothetical exploration, because every selected source is retained and the partner-stub matching remains uniform.

If w is ultimately outside C_* and its retained component has at least M vertices, then its exploration must reveal at least M−1 pairs without hitting the frontier, since each pair can discover at most one further retained vertex. Iterating the conditional hit bound gives
\[
 P\{w\notin C_*,\ |C(w)|\ge M\mid\text{good frontier history}\}
       \le(1-q)^{M-1}.                          \tag{14}
\]
The event of running out of active stubs before M−1 steps only prevents the witness, so causes no problem. This is a conditional bound on one hypothetical exploration; no independence between the explorations for different w is asserted or needed.

Take M=C_2 log n for large C_2 and union-bound (14) over all n possible unseen vertices. Previously finished components have size O(log n). Thus with probability tending to one every component other than C_* has O(log n) vertices. Since C_* already had linear size, it is the unique largest component with high probability.

More is true: the expected fraction of all vertices in other components of size≥M, for a fixed M, has limsup at most (1−q)^{M−1}. Indeed, on good frontier histories the conditional bound (14) holds for all unseen roots and the previously finished components contribute at most O(log²n)/n. Bad histories have probability o(1) and all fractions are bounded by 1. This establishes the claimed uniform non-giant tail needed for the exact fraction.

### 2.4. The conservative giant fraction equals the conservative tree survival

For each fixed M let Z_M be the fraction of all vertices whose conservative retained component has at least M vertices. The marked local limit gives convergence of E Z_M to the analogous conservative tree probability \rho_M^{low}. The same convergence holds in probability: exploring fixed-radius balls about two independent uniform roots, truncating their total exposed vertices at a fixed L, gives asymptotically independent Poisson trees because the probability of any common exposed vertex or any collision is O(L²/n) and the binomial/Poisson offspring laws converge jointly; then let L→∞. For the Poissonized graph the same argument uses independent Poisson pair multiplicities, with loops or repeated neighbors in a bounded exploration having probability O(L²/n). For fixed balls the retention events are determined by one extra layer of neighbors. Consequently E Z_M²→(\rho_M^{low})². These statements also transfer to the simple graph by conditioning as already described.

As M→∞, \rho_M^{low}↓\rho^{low}, the conservative tree infinite-component probability. With probability tending to one the linear component C_* contributes all its vertices to Z_M, and the remaining contribution has expectation limsup bounded by (1−q)^{M−1} from (14). Thus for each ε>0 choose M large enough so that |\rho_M^{low}−\rho^{low}|<ε and the latter expectation is as small as desired; use Markov's inequality and convergence in probability of Z_M. Taking M→∞ after n→∞ gives L_1^{low}/n→\rho^{low} in probability. The uniqueness statement was proved in §2.3. The finite-bin model theorem follows.

## 3. The conservative survival approximations converge

Return now to the full marked tree for fixed k≥3 and c>c_k. The threshold proof provides a fixed finite base partition (call it \mathcal P_0) and cap D_0 whose finite conservative type weights satisfy a strict positive mean-addition margin as in (7). Refine this partition successively, for example by dyadic subdivisions inside each original bin, and increase the cap to infinity through integers. Denote the resulting conservative layers processes by m=0,1,…, with root survival probabilities \rho_m. For a fixed marked tree, their retained vertex sets are increasing: refining a bin can only remove erroneously counted later neighbors from the early count; increasing D can only help. Their union equals all genuinely acceptable vertices almost surely, since each vertex has finitely many distinct neighbor ages, no equal ages almost surely on the countable tree, and finite degree. Hence \rho_m≤\rho is increasing. An increasing union of finite components could in principle be infinite, so this observation alone does not prove \rho_m→\rho. The following argument resolves that issue.

### 3.1. A uniform lower survival probability for all attempted types

In the base conservative model on the tree, a nonroot attempt has actual current and parent bins i,j. Given those bins, its offspring counts by bin are independent Poisson(l_h). It produces all children if the conservative early count (including parent if j≤i) and total degree (including parent) pass; otherwise none. The expected total child-stub weight is precisely (7): to count one child in bin h, the Poisson single factorial identity inserts that child; the prescribed parent inserts e_j, giving the same E R_i(P+e_j+e_h). The child's weight is z_{ih}. This explains why the Poissonized-graph size bias and marked-tree reproduction criteria agree exactly. Hence weight growth margin is at least 4γ, and each attempt produces at most D_0−1 children. Start with any nonroot attempted type and explore the attempt family one attempt at a time, maintaining the total weight W of pending attempts. As before, conditional drift is uniformly positive whenever the queue is nonempty, and increments bounded. The same exponential supermartingale argument as in the threshold proof gives extinction probability by any finite step at most e^{-θ z_min}, where θ,z_min>0 depend only on the base partition and cap. Letting the step bound tend to infinity, every type has survival probability at least p_*>0. The offspring subtrees are independent given types because the children's own offspring are independent of parent acceptance. Infinite queue processing corresponds to infinitely many family-tree vertices, whose finite degrees ensure an infinite line. All assertions include artificial type choices when necessary; actual bin types are a subset.

For the refining models m≥0, every attempt at fixed current and parent ages has survival probability at least that of the base model for the corresponding base bins by the monotone coupling of children and all successors. The base-type bound therefore supplies the same uniform p_*>0 for every such age pair in every refining model. We do not need a uniform PF margin in the fine approximants, only this inherited survival bound.

### 3.2. Finite-prefix agreement and growth on survival

In the original attempt process, let N_t be the number of attempts in generation t. Survival implies N_t→∞ almost surely. To see this rigorously, for any M, conditional on any generation with 1≤N_t≤M, the probability of extinction in the next generation is at least e^{-cM} because the independent offspring Poisson counts can all be zero. At successive stopping times of visits to {1,…,M}, conditional extinction probability is uniformly bounded below. Iterating over visits (the next visit, if any, occurs strictly later and requires survival of the next generation) shows the probability of infinitely many such visits without extinction is zero. Taking a countable union over M establishes the assertion.

For fixed t, all ages and neighborhoods needed to decide the attempt generations through t in the original and refining processes reside in the finite marked underlying Galton–Watson ball of radius t+1. Almost surely, for sufficiently large m every degree in this ball is below D_m and every pair of distinct ages in the ball lies in different refined bins. Hence the corresponding acceptance decisions and types by actual ages through this prefix agree, so the counts and positions of attempts in generation t agree exactly. This conclusion uses the same underlying tree and marks for all m, not distributional approximations.

Fix M and t. Let A_{m,t} be the event that the original and m-th model's attempted vertices through generation t agree; it has probability tending to one for fixed t. One may define this event solely using the decisions through generation t−1 and the list of age/parent pairs at generation t, not acceptance of generation t itself. It is measurable with respect to the exposed underlying ages and offspring through depth t, and uses no offspring of generation-t vertices. The finite-prefix agreement argument above implies P(A_{m,t}^c)→0. On A_{m,t} with N_t≥M, the m-th model has at least M attempts at generation t, each with conditional survival probability at least p_* by §3.1 and independent future subtrees. Thus the probability that the m-th model later becomes extinct while A_{m,t} and N_t≥M hold is at most (1−p_*)^M. (For t=0 the root lacks a parent, so use t≥1.) We obtain
\[
 \rho-\rho_m
 \le P(\mathrm{original\ survives},\, N_t<M)
    +P(A_{m,t}^c)+(1-p_*)^M .
\]
Let M increase, choose t≥1 sufficiently large using N_t→∞ on survival, and finally let m→∞ using finite-prefix agreement. This proves \rho_m↑\rho.

For each refinement m the fixed-bin theorem of §2 still applies. To see this without assuming the particular fine-grid quadrature inequality, simply choose the refining sequence so that all meshes stay sufficiently small for the strict inequality (7), and all caps D_m stay sufficiently large; §5.1 of the threshold proof guarantees that the inequality holds uniformly for any sufficiently fine partition aligned with c_k and any sufficiently large D. The base partition already chosen can be refined that way. Each m has its own finite constants, which is sufficient since n→∞ is taken with m fixed.

## 4. Transfer to the exact, nonconservative layers graph

For each fixed m and finite simple G(n,c/n) with the actual ages, the conservative graph is a subgraph of T_k. Its largest component is therefore contained in some actual retained component, and L_1≥L_1^{(m)}. For any ε>0 choose m with \rho_m>\rho−ε using §3; the fixed-bin theorem implies
\[
  P(L_1/n\ge\rho-2\varepsilon)\longrightarrow1.
\]
Conversely, for fixed M, the fraction Z_M of all vertices with actual retained component of size≥M converges in probability to \rho_M by the same two-root local limit argument of §2.4, now with actual continuous ages and rank comparisons (ties occur with probability zero). Here \rho_M↓\rho. If L_1≥M then L_1/n≤Z_M; otherwise L_1/n≤M/n. Taking M large with \rho_M≤\rho+ε proves limsup upper convergence, and so L_1/n→\rho.

If L_2≥M and L_1≥M then (L_1+L_2)/n≤Z_M. Thus
\[
 L_2/n\le\max\{M/n,\ Z_M-L_1/n\}
\]
whenever L_1≥M; if L_1<M then L_2<M also. Using convergence of L_1/n and Z_M followed by M→∞ proves L_2/n→0 in probability. Positivity of \rho follows either from the lower-model uniform survival construction and positive probability that the root is a retained vertex with one child, or from the already-proved supercritical linear component and the upper local argument. This completes (13).

## 5. Scope, prior comparison and limitations

The original Hermon ALEA 2018 source asks for the critical c in Question 5.4. The exact threshold companion addresses that question directly; this manuscript gives the stronger limiting fraction and asymptotic uniqueness. The marked Poisson branching-process fixed-point paradigm and conditional uniform matchings are classical. The new candidate contribution is handling layer retention's dependence, the all-type frontier argument for the fixed conservative-bin graph, and the finite-to-continuum age/degree approximation at the survival level. No claim of novelty for ordinary independent percolation giant formulas.

Conventional searches for Hermon, layers percolation, Erdős–Rényi giant threshold/size, arXiv:1611.01693 and 1401.6681, and focused aiXiv/author/GitHub results found only the original source and related ordinary configuration/percolation results. The user's repository exact source-ID queries returned no earlier result. This same source gate was documented in the threshold proof. Two independent cold mathematical audits passed; specialist priority completeness remains uncertain. The exact graph theorem is a deterministic limit for each fixed parameter c,k, not for growing k, a simultaneous varying-c critical window, or a universal lattice model. The O(log n) second-component bound proved for a *fixed conservative bin model* is not asserted for the exact nonconservative graph; only o_P(n) follows there from the comparison argument.

References: J. Hermon, *Infinite and Giant Components in the Layers Percolation Model*, ALEA 15 (2018), 121–149, DOI 10.30757/ALEA.v15-06, https://alea.math.cnrs.fr/articles/v15/15-06.pdf; U. Feige, J. Hermon, D. Reichman, *On giant components and treewidth in the layers model*, Random Structures & Algorithms 48 (2016), 524–545, arXiv:1401.6681; R. Lyons and Y. Peres, *Probability on Trees and Networks*, Cambridge (2016).
