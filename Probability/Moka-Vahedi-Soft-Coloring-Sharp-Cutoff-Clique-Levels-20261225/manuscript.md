# Sharp soft-coloring cutoff and logarithmically many relaxation levels: a negative answer to Moka–Vahedi's original level conjecture

**Internally audited mathematical manuscript, strengthened edition, December 25, 2026.** Two independent internal reviews passed: one on the original exact v1 including the closed-neighborhood strengthening suggestion, and the director on the exact strengthened v2. No Lean formalization, external peer review, or absolute priority is claimed. Exact strengthened source SHA256 0e2f78ebdfe09367c1ce1dd99e334b7981ccbbe2e33fec868d9667d29b33b594 (18,928 bytes). Original exact v1 mathematical source SHA256 ea6641a926f6e570ea093554b5d4e7993fbdb465496e867f2da855badd5c0568 (17,483 bytes). This edition strengthens only Theorem 1's color-count hypothesis using a closed-neighborhood conditioning argument independently suggested by a cold reviewer; the original upper bound and all of Theorem 2 are unchanged. This concerns the soft-coloring probability law and the literal hybrid algorithm of Moka–Vahedi arXiv:2604.03947v1. The authors withdrew the preprint on September 27, 2026 (v2) because their construction does not satisfy the hypotheses of the original general partial rejection sampling theorem. That already-known deficiency is not claimed as a discovery here. Our results give an additional sharp obstruction for the proposed soft levels, even assuming each soft law were sampled exactly. They also settle the level-count question for the actual hybrid dynamics on disjoint clique unions, where those dynamics are exact for a separate elementary reason. No impossibility for other exact coloring samplers is asserted.

## 1. Source and theorem

Sarat Moka and Ava Vahedi, *Uniform Sampling of Proper Graph Colorings via Soft Coloring and Partial Rejection Sampling*, [arXiv:2604.03947v1](https://arxiv.org/html/2604.03947v1), section 4.1 definitions, Algorithm 4, section 5.3 equation (9), and section 6 Open Problem, asked whether the total number of soft-coloring levels stays bounded in probability, uniformly in the graph order for fixed degree and sufficiently many colors. They further identify the need for the probability of a proper coloring above their positive percolation cutoff to be bounded away from zero uniformly in graph order, and separately suggest that the number of levels which actually resample stays bounded. The [v2 withdrawal notice](https://arxiv.org/abs/2604.03947v2) explicitly says that the proofs of Theorems 2, 3, 5 and 6 are not established. No general exactness of Algorithm 4 is used here.

Let G=(V,E) be any finite simple graph with maximum degree Δ≥1, and integer k≥Δ+1. Independently at each vertex draw a color c_v uniformly from [k] and an auxiliary u_v uniformly on (0,1). Write ρ for this reference product measure. For γ∈[0,1], a vertex w is passive if u_w≤γ^{d_w}; set n_v to the number of nonpassive neighbors w of v with c_w=c_v. A configuration is soft-acceptable if u_v≤γ^{n_v} for all v, with 0^0=1. This is exactly the source's set A_γ. Its probability is positive because every proper coloring is soft-acceptable, so η_γ=ρ(·|A_γ) is well-defined. Let E₁ be the set of edges with at least one endpoint of degree 1, and E₂ the remaining edges. Let m_i=|E_i|. The following estimates hold for constants c,C>0 depending only on Δ,k, uniformly in G and γ:

**Theorem 1.**
exp(−C[m₁ γ+m₂ γ²]) ≤ η_γ(proper) ≤ exp(−c[m₁ γ+m₂ γ²]).

In particular, for arbitrary sequences of graphs with uniformly bounded maximum degree and the stated fixed k, the probability under the exact soft law tends to one iff m₁γ+m₂γ²→0, and tends to zero iff m₁γ+m₂γ²→∞. If this expression is bounded both above and away from zero, the probability is bounded away from both zero and one. For Δ-regular graphs of order n with fixed Δ≥2, the sharp cutoff scale is γ∼n^{−1/2}; above the source's fixed positive percolation threshold γ* (Δ≥3), the probability of a proper coloring vanishes exponentially, even for connected regular graphs. With Θ(n) edges incident to degree-one vertices the corresponding scale is n^{-1}.

**Theorem 2.** Fix a degree Δ≥1 and integer k≥Δ+1. Let G_N be N disjoint copies of the clique K_{Δ+1}. Execute the source's Algorithm 4, using independent exact uniform proper-coloring samples on its resampling components, with any fixed valid deterministic positive decreasing sequence γ₀=1>γ₁>⋯↓0.

Both the total completion-level index L_N and the number H_N of levels at which a resampling actually happens tend to infinity in probability. With the geometric schedule γ_l=b^l, 0<b<1, both are
(log N)/(β |log b|)+O_P(1),
and both their expectations have the same center plus O(1), where β=1 if Δ=1 and β=2 otherwise. L_N also has an explicit exact finite law and lattice extreme-value profile. This is an actual exact sampling instance, including for arbitrarily large fixed k relative to Δ. It disproves bounded effective as well as bounded total levels under fixed valid schedules.

A graph-size-dependent jump directly to γ≪n^{-1/2} is not excluded as an abstract way to reduce level count; it is incompatible with the original proposed positive subcritical cutoff on regular graphs. It may simply require solving a large component, and no global runtime lower bound for arbitrary other algorithms is concluded.

## 2. Exact soft-law obstruction

Fix an edge e=uv and an arbitrary subset F⊆E\{e} of earlier edges already required to be proper. Condition throughout on A_γ, properness of edges in F, and the full colors and auxiliary variables outside {u,v}. Consider an exterior configuration in the support of these conditions. It admits at least one feasible completion, for almost every exterior vector under the conditional marginal distribution.

The only dependence of an outside soft constraint on u,v is via the number of nonpassive neighbors of its own color. Removing matching contributions from these two vertices can only reduce n_w and hence increase γ^{n_w}; therefore an exterior constraint that was satisfied in a feasible completion remains satisfied when such contributions are removed. All hard constraints between exterior vertices remain satisfied as well.

A favorable pair of distinct endpoint colors avoids all corresponding neighbors outside the pair and avoids a conflict between u and v. There are at least (k−Δ+1)(k−Δ) ordered pairs of such colors: choose c_u avoiding at most d_u−1≤Δ−1 exterior colors, then c_v avoiding at most d_v−1 exterior colors and c_u. Every such pair, with arbitrary endpoint auxiliaries, is feasible. It does not contribute to any exterior n_w, and its own n_u=n_v=0. It also satisfies all earlier hard edges involving either endpoint. Thus the normalizing probability D for the conditional two-vertex product measure obeys

δ := ((k−Δ)/k)^2 ≤ D ≤ 1.

The raw measure of pairs which are feasible and monochromatic is at most

(1/k)(γ²+γ^{d_u}+γ^{d_v}).

Indeed, if both vertices are nonpassive and share a color, then n_u,n_v≥1 and feasibility forces both u_u,u_v≤γ. Otherwise at least one endpoint is passive, requiring u_u≤γ^{d_u} or u_v≤γ^{d_v}. The colors and uniforms are independent under the raw two-vertex measure. For β_e=1 when e∈E₁ and β_e=2 when e∈E₂, the resulting conditional conflict probability p_e is therefore at most 3γ^{β_e}/(kδ).

The upper bound and the proper-pair lower bound hold conditionally for almost every exterior vector, hence also after integrating over that conditional exterior law. To prove a lower conflict bound for the full range k≥Δ+1, we change the conditioning neighborhood. This strengthening is due to an independent cold reviewer of the original proof.

Let B={u,v}∪N(u)∪N(v), so |B|≤d_u+d_v≤2Δ. Condition on A_γ, earlier hard edges F proper, and the full variables outside B, using the corresponding conditional exterior distribution. Again almost every such exterior vector has a feasible completion. Assign u and v the same arbitrary color. Neither endpoint has any neighbor outside B. Greedily assign colors to all remaining vertices of B, avoiding every color of an already assigned B neighbor and of every exterior neighbor. At each step at most Δ colors are forbidden and k≥Δ+1, so a choice always exists. This creates no monochromatic edge touching B except the single edge uv, and thereby removes every contribution from B to exterior soft constraints. Those exterior constraints were feasible for some completion, so are still feasible. Existing hard edges within or touching B remain proper since e itself is not yet hard.

If both endpoint degrees are at least two, require both endpoint auxiliaries at most γ. Each has no other matching neighbor, and thus at most one matching nonpassive neighbor, so both constraints are satisfied. If an endpoint has degree one, require its auxiliary at most γ; it is passive, its own n≤1, and the other endpoint sees no matching nonpassive neighbor, making the other auxiliary unrestricted. All other B vertices have n=0 and may have arbitrary auxiliaries. The raw probability for this feasible completion color pattern and auxiliary restrictions on B is at least k^{-|B|} γ^{β_e}≥k^{-2Δ}γ^{β_e}. The conditional normalizing probability on B is positive and at most one, hence division cannot reduce the lower bound. Unlike conditioning on just two endpoints, this construction never needs a color absent from both combined exterior neighborhoods. Integrating over the exterior of B gives the unconditional conflict lower bound conditioned on A_γ and F proper.

Taking c₀=k^{-2Δ}, C₀=3/(kδ), the two conditioning arguments together show, for each e and each earlier hard set F,

c₀γ^{β_e} ≤ η_γ(e monochromatic | F proper) ≤ C₀γ^{β_e},
1−η_γ(e monochromatic | F proper)≥δ,

where C₀=3/(kδ). This remains meaningful at γ=0 and γ=1; at γ=0 there are no improper soft-feasible pairs.

Enumerate the edges in any order and apply the probability chain rule. Since all earlier-hard events have positive probability, we obtain
η_γ(proper)=∏_e (1−p_e).
Using p≤−log(1−p)≤p/(1−p)≤p/δ for these p_e gives Theorem 1 with c=c₀ and C=C₀/δ. No independence of edge conflicts, and no approximation or unproved exactness of the original sampler, is required. 

The stated iff convergence claims follow directly: exp(−C S)≤η≤exp(−c S), S=m₁γ+m₂γ². The upper bound for exact soft sampling at levels γ≥γ* is uniform, and a union bound also excludes success at a bounded number of such stages, regardless of dependence between stages, provided their distributions are each the corresponding exact soft laws (for adaptive selection, the same bound must hold conditionally on the chosen level; no adaptive-law claim without this condition). This directly contradicts the original section 6 requisite uniform positive probability above the fixed cutoff.

## 3. The literal hybrid on clique unions

Consider one clique K_s, s=Δ+1. It is initially proper with probability (k)_s/k^s, where (k)_s=k(k−1)⋯(k−s+1). If proper it has no bad vertex at any level. If it is initially improper, then as long as no vertex in this clique becomes bad, the component is untouched; the algorithm cannot resample it due to another clique. Once some vertex becomes bad, the resampling set includes that vertex and *all* other vertices in the clique: every other vertex is an immediate neighbor, and the algorithm includes both nonpassive expansions and passive boundary. The component solver replaces the entire clique by an exact uniform proper coloring. In this state it can never require resampling again, and no exterior constraints exist. Thus each clique activates exactly once if initially improper, and independently ends with a uniform proper coloring, whether initially proper or resampled. The final product is an exact uniform proper coloring of the disjoint union. This special exactness does not rely on the erroneous general argument identified in the withdrawal.

Let T=0 if the initial clique is proper; otherwise T is the least positive level at which the original configuration has a bad vertex. The accepted sets are nested as γ decreases (n_v is nondecreasing and γ^{n_v} nonincreasing), and any initially improper configuration eventually has a bad vertex because all auxiliaries are strictly positive. Therefore T<∞ almost surely.

Define ψ(γ)=ρ(one clique is improper yet soft-acceptable at γ). For the fixed schedule,
P(T>l)=ψ(γ_l) for l≥0.
For N independent cliques, L_N=max_i T_i and H_N=|{T_i:T_i≥1}|. Here L_N counts the final nonzero level index rather than any optional extra final check; such an off-by-one convention is immaterial for asymptotics. The exact law is
P(L_N≤l)=(1−ψ(γ_l))^N.
Every positive level has a positive activation mass, as verified in the next section. For arbitrary fixed valid schedules, any finite initial collection of levels is occupied with probability tending to one as N→∞, proving divergence of H_N and L_N (indeed, on an infinite iid coupling both tend to infinity almost surely).

## 4. Explicit survival polynomial

Partition the initial clique into its equal-color classes. Given class sizes, distinct classes do not interact in the soft constraint, and their auxiliary variables are independent. For a group of r vertices all with one color, the number j of nonpassive vertices in the class may range from 0 to r. The j=0 case contributes γ^{Δr}; the others require passive vertices to have U≤γ^Δ, and nonpassive vertices to have γ^Δ<U≤γ^{j−1}, since each such vertex sees precisely j−1 nonpassive same-color neighbors. The passive vertices themselves additionally see j such neighbors, but they automatically satisfy the constraint: j≤r−1≤Δ when passive vertices exist, and γ^Δ≤γ^j. Therefore the conditional soft-acceptance polynomial is

F_r(γ)=γ^{Δr}+Σ_{j=1}^r binom(r,j) γ^{Δ(r−j)}(γ^{j−1}−γ^Δ)^j.

We set F_0=1 and note F_1=1. Exponents j−1 never exceed Δ. At the endpoints the same expression is interpreted by continuity. Sum over partitions π of the s labeled clique vertices into nonempty blocks, each partition with b(π) blocks having color probability (k)_{b(π)}/k^s. The exact polynomial is

ψ(γ)=Σ_{π with a block of size≥2} ((k)_{b(π)}/k^s) ∏_{B∈π}F_{|B|}(γ).

This formula is finite for every degree and color count and gives all level distributions without simulations.

For a single duplicate pair and all other colors distinct,
F_2(γ)=γ²+2γ^Δ(1−γ).
This strictly increases on (0,1) for every Δ≥1: for Δ=1 it is 2γ−γ²; for Δ≥2 its derivative is 2γ+2γ^{Δ−1}[Δ−(Δ+1)γ], which is at least 2γ−2γ^{Δ−1}≥0 and is positive strictly below 1 (if the bracket is negative it is greater than −1). Thus each interval (γ_l,γ_{l−1}] has positive activation mass of a sole-duplicate configuration, since the color-pattern event has fixed positive probability for k≥s.

The probability of exactly one doubleton color class is
a_{Δ,k}=binom(s,2)(k)_{s−1}/k^s >0.
The small-γ asymptotics are
ψ(γ)∼D_{Δ,k} γ^β,
where β=1 for Δ=1 and β=2 for Δ≥2, and D_{1,k}=2a_{1,k}, D_{2,k}=3a_{2,k}, D_{Δ,k}=a_{Δ,k} for Δ≥3.

To check the latter statement rigorously, for r≥3 (possible only for Δ≥2) every summand F_r is O(γ^{Δ(r−j)+j(j−1)}) for j≥1. If j=1 the exponent is Δ(r−1)≥4; if j=2 it is Δ(r−2)+2≥4; if j≥3 it is ≥6. The j=0 term is O(γ^{Δr}) with exponent≥6. Thus F_r=O(γ^4) for every r≥3. Two doubletons also contribute O(γ^4) when Δ≥2. Only a sole doubleton contributes to order γ², with its leading coefficient 3 when Δ=2 and 1 for Δ≥3. For Δ=1 the sole doubleton is the only improper color profile and the leading coefficient is 2. This proves the formula.

## 5. Sharp geometric-schedule extremes and effective levels

Let γ_l=b^l, b∈(0,1), and a_N=(log N)/(β|log b|). Since ψ(b^l)∼D b^{βl}, for integer l_N with l_N−a_N→x we have

P(L_N≤l_N)→exp(−D b^{βx}).

This is a lattice extreme-value law; it is not an unqualified continuous Gumbel law for the integer variable. Equivalently, along subsequences where the fractional part of a_N tends to r∈[0,1], for any fixed integer j,
P(L_N−floor(a_N)≤j)→exp(−D b^{β(j−r)}).
The exact finite distribution also shows L_N=a_N+O_P(1) and E L_N=a_N+O(1): for sufficiently large l, ψ(b^l) is between positive constant multiples of b^{βl}. Then for l≥a_N+t the upper tail is ≤Nψ(b^l)≤C b^{βt}, and for l≤a_N−t above the fixed sufficiently-large cutoff, the lower tail is ≤exp(−Nψ(b^l))≤exp(−c b^{−βt}). Below that fixed cutoff the lower tail is even smaller, bounded by exp(−c'N); summing over integer t gives bounded mean absolute deviation. 

For H_N, let q_l=P(T=l)=ψ(b^{l−1})−ψ(b^l). By the polynomial leading term,
q_l∼D(1−b^β)b^{β(l−1)}.
All q_l>0 by the sole-doubleton calculation. Let M_N=floor(a_N). For l≤M_N, the probability the level is missing is (1−q_l)^N≤exp(−N q_l). Since q_l≥c b^{βl} uniformly over all l≥1 (absorbing the finite initial positive masses), the expected number of missing levels in {1,…,M_N} is bounded by

Σ_{j≥0} exp(−c b^{−βj})<∞,

using l=M_N−j and N b^{βM_N}≥1. The expected number of occupied levels above M_N is bounded by
Σ_{l>M_N} Nq_l=Nψ(b^{M_N})=O(1).
Thus E|H_N−M_N| is bounded, giving the asserted O_P(1) and mean estimates. In particular H_N/L_N→1 in probability. This refutes the suggested small number of actual resampling levels, not merely an artificial count of skipped levels. 

Both L_N and H_N concern the original globally synchronized schedule. An implementation that separately fast-forwards each tiny clique can avoid these synchronization rounds; these results are not lower bounds on such alternative algorithms.

## 6. Scope, prior and implications

The exact soft-law threshold concerns a well-defined finite probability distribution, and the actual clique-union algorithm is independently exact. Neither theorem presupposes the unproved general exactness of the withdrawn source. Its claim that a bounded L makes L^{log* n} a constant also does not hold literally when L>1; log* n is unbounded, even though very slowly. This algebraic observation is separate from our probabilistic obstruction. No runtime theorem for the general hybrid is relied on or asserted, and no novelty in identifying the original proof gap is claimed.

The original v1 exact source definitions and section 6 were checked directly. The latest withdrawal, dated 27 September 2026, explicitly reports the general proof gap, which is credited. Conventional exact author/title/arXiv and level-counterexample searches found the source, withdrawal and software, but no matching proof of the two-sided soft-law cutoff or effective-level extreme laws. Internal GitHub exact source ID and notes search found no preceding packet. Direct World Research State searches for exact 2604.03947, Moka Vahedi and soft partial rejection sampling found zero works; exact Left to Solve source absent, author phrase fuzzy only unrelated, Hexagon exact source and author phrase zero, and EvidencePress exact source/author/topic strings all zero. Priority remains provisional, and no Lean proof or external referee is claimed.

**End of manuscript.**
