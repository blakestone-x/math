# The exact diversity time of a star, and the sharp quartic worst case on all undirected population graphs

**Private candidate, 25 December 2026; attribution-corrected v2.** Independent audits and priority screening required. Addresses three explicitly stated questions in David A. Brewster, Jakub Svoboda, Dylan Roscow, Krishnendu Chatterjee, Josef Tkadlec and Martin A. Nowak, *Maintaining diversity in structured populations*, PNAS Nexus 4(8), pgaf252 (2025), DOI 10.1093/pnasnexus/pgaf252, arXiv:2503.09841v2. Their §Stars equation (9) conjectures an exact star absorption time for birth–death (BD) updating, and their conclusion pp.17 and Table1 identify gaps from known quartic lower families to universal O(N^6 log N) BD and O(N^5 log N) DB upper bounds. This note confirms Eq(9), obtains full threshold hitting-time expectations and generating functions for both update rules, and gives the weighted BD sharp worst-case polynomial order using classical coalescing duality and Oliveira's 2012 reversible coalescence theorem. The DB quartic update bound is an explicit application of established voter-model bounds (Oliveira Corollary 1.1 and standard hitting estimate), not a first discovery; it is included for completeness because the source asks this already-answerable question. The coalescence inequality and electrical identity are established prior, not claimed novel. No first-priority or peer-review claim.

## 1. Model and statements

Let G be a connected simple undirected graph with N≥2 vertices, each initially of a unique type. At each discrete step one ordered reproduction arrow u→v is sampled independently: in BD select u uniformly and then a uniformly random neighbor v; in death–birth (DB) select v uniformly and then a uniformly random neighboring u. Vertex v copies u. Count every update, including those leaving types unchanged. Write T_j for first time with at most j distinct types, j=1,...,N. T_1 is source diversity time T_N (different notation). 

**Theorem A.** On the star with n leaves and N=n+1, for 1≤j≤n:
$$
 E_{BD} T_j=n(H_n-H_{j-1})+n^3/j-n^2,qquad
 E_{DB} T_j=n(H_n-H_{j-1})+n/j-1,
$$
where H_0=0. In particular BD absorption exactly n³−n²+nH_n, confirming source Eq(9), and DB absorption nH_n+n−1. T_N=0 by our notation (threshold equals number of vertices). The full probability generating function of each T_j is given in §3. This controls all diversity levels and not only final absorption.

**Theorem B.** For either BD or DB, universal E T_1=O(N⁴) on every connected simple undirected graph and the supremum is Θ(N⁴), with absolute constants. This matches the source's known double-star BD and barbell DB lower orders. For DB this conclusion was already available from Oliveira's voter-model corollary plus the standard hitting-time bound; the weighted BD derivation and exact star formulas are the candidate contributions. Proof below gives an independent lower for all sufficiently large N by nearly balanced constructions. In continuous time where each vertex initiates birth (respectively death) at rate one the worst order is Θ(N³). No claim for directed graphs, selection, exact worst-case leading constant or identity of the unique maximizing graph.

## 2. Backward coalescent and exact star means

For an arrow u→v, define a map f:V→V with f(v)=u and f(w)=w for w≠v. After t forward updates from all distinct labels, the label at w is the ancestral initial vertex f_1∘...∘f_t(w). Thus diversity equals the cardinality of the range of this composition. Reversing the iid arrow sequence leaves its law unchanged; it follows that diversity at time t has the law of the size of the set obtained by starting with V and successively applying f_1,...,f_t to the current set. This is the backward coalescing walk, where a particle at v jumps to u and coalesces if u occupied, and otherwise that arrow does nothing. Both diversity/count processes are nonincreasing, so for each j the forward hitting time T_j has exactly the same marginal distribution as the first backward count ≤j, since their tails at all nonnegative integer t coincide. We do not infer a joint process coupling across different times or thresholds merely from reversal.

For the star, with k particles define state A_k when center occupied and k−1 leaves occupied, B_k when center unoccupied and k leaves occupied. There is no B_N. Within each such class states equivalent by leaf permutation. In A_k there are four possibilities: move center to occupied leaf (B_{k−1}), move center to empty leaf (B_k), move occupied leaf to occupied center (A_{k−1}), or no change. In B_k the only change is some occupied leaf moving to empty center (A_k). Write their respective probabilities as α_k, β_k, γ_k and δ_k (for B change). Direct arrow enumeration gives

|  | α_k | β_k | γ_k | δ_k |
|---|---:|---:|---:|---:|
| BD | (k−1)/N | (n−k+1)/N | (k−1)/(Nn) | k/(Nn) |
| DB | (k−1)/(Nn) | (n−k+1)/(Nn) | (k−1)/N | k/N |

for legal states; β_N=0, δ_N unused. For k>j the expectations a_k,b_k to reach ≤j from A_k,B_k satisfy b_k=a_k+1/δ_k, and a_j=b_j=0 since already at target. First-step for A_k:
$$
 (\alpha_k+\beta_k+\gamma_k)a_k
 =1+\alpha_k b_{k-1}+\beta_k b_k+\gamma_k a_{k-1}.
$$
Omit β_N terms, not referencing nonexistent B_N. Rearrangement gives
$$
 (\alpha_k+\gamma_k)(a_k-a_{k-1})=1+\beta_k/\delta_k+
 1_{k>j+1}\alpha_k/\delta_{k-1}
$$
with β_N/δ_N interpreted zero. This also proves finiteness inductively (each stage has positive success probability and geometric holding). For both rules α_k+γ_k=(k−1)/n. In BD, β_k/δ_k=n(n−k+1)/k and α_k/δ_{k−1}=n; in DB they are (n−k+1)/(nk) and 1/n. Thus
$$
 a_k-a_{k-1}=
 \begin{cases}
 n/(k-1)+n²N/[k(k-1)]-1_{k=j+1} n²/(k-1)&BD,\\
 n/(k-1)+N/[k(k-1)]-1_{k=j+1}/(k-1),&DB.
 \end{cases}
$$
All initial N particles constitute A_N. Sum k=j+1,...,N using harmonic and telescoping 1/(k(k−1))=1/(k−1)−1/k. Results exactly Theorem A. Boundary j=n gives one update, j=1 gives Eq(9); n=1 both 1. The boundary correction at j+1 is essential: B_j is already absorbed, not an additional geometric waiting step.

## 3. Full marginal hitting-time distributions

Fix j<N and 0≤s<1. Let a_k(s),b_k(s) be probability generating functions of corresponding hitting times. Boundary a_j(s)=b_j(s)=1. For j<k≤n let d_k(s)=sδ_k/[1−s(1−δ_k)] and set d_j(s)=1. This is the geometric wait from B_k to A_k. Then b_k(s)=d_k(s)a_k(s). First-step for A_k gives the factor
$$
 a_k(s)=a_{k-1}(s)\frac{s(\gamma_k+\alpha_k d_{k-1}(s))}
 {1-s(1-\alpha_k-\beta_k-\gamma_k)-s\beta_k d_k(s)}.
$$
For k=N omit β_N d_N term, so d_N need not be defined. For 0≤s<1 all denominators positive since d_k(s)≤1 and α_k+γ_k>0. The product of these factors for k=j+1,...,N is exactly E s^{T_j}. The formula is a rational PGF and determines every coefficient and moment; at s↑1 the value is 1. It gives the full distribution for each threshold, not a claimed joint independence of the forward T_j. The expected diversity at time t could equivalently be recovered from Σ_{j=0}^{N−1} P(T_j>t), taking T_0=∞. This follows by summing tail probabilities of the integer count. 

## 4. Universal quartic upper

Poissonize all global update events at total rate N (independent exponential gaps); each oriented arrow u→v is an independent Poisson process with rate 1/d_u in BD and 1/d_v in DB, by Poisson marking. In the backward process a lineage at v moves to neighboring u at rate q(v,u)=1/d_u (BD) or 1/d_v (DB); occupied distinct vertices use disjoint target-arrow clocks, so walks evolve independently until a collision. This realizes the ordinary continuous-time coalescing Markov chains. With G connected the finite generator is irreducible. Its reversible vertex mass μ (not normalized) and symmetric conductances c_{vu}=μ(v)q(v,u) are
$$
 BD:\quad μ(v)=1/d_v,\quad c_{vu}=1/(d_vd_u);
 \qquad DB:\quad μ(v)=d_v,\quad c_{vu}=1.
$$
Let M=Σ_v μ(v). Standard continuous-time commute identity E_x H_y+E_y H_x=M R_eff(x,y) for these conductances. To verify normalization without convention ambiguity, write C h(v)=Σ_u c_{vu}(h(v)−h(u)) for conductance Laplacian, h_y(v)=E_v H_y. First-step gives C h_y=μ−M e_y (off y equation C h_y=μ(v), at y use zero sum of Laplacian). Subtract equations for h_x and h_y: C(h_y−h_x)=M(e_x−e_y). By definition of effective resistance as voltage drop under unit current, difference of voltages at x,y yields the identity. Thus max hitting time is at most max_x,y M R_eff.

DB: M=Σ d_v≤N(N−1); sending unit flow along a simple path shows R_eff≤N−1; hence max hit ≤N(N−1)^2≤N³.

BD: M≤N. Choose a shortest path v_0,...,v_l between x and y. No nonconsecutive path vertices adjacent (would shorten). Each outside vertex adjacent to at most three path vertices: if it touches v_i and v_j with j−i≥3, the two-edge shortcut would shorten. Thus Σ_{i=0}^l d_{v_i}≤2l+3(N−l−1)≤3N. The path edge resistance is d_{v_i}d_{v_{i+1}}, so a unit path flow yields
$$
 R_eff(x,y)≤Σ_{i=0}^{l-1}d_{v_i}d_{v_{i+1}}
 ≤(Σ_{i even}d_{v_i})(Σ_{i odd}d_{v_i})≤9N²/4.
$$
Therefore max hit ≤9N³/4.

Oliveira, *On the coalescence time of reversible random walks*, Trans. AMS 364 (2012) 2109–2128, arXiv:1009.0664, Theorem1.1 directly states that for any finite reversible irreducible continuous-time generator Q and arbitrary initial locations of walkers, E C≤K max_{x,y} E_x H_y with universal K. This is the key established theorem; no log factor or rate normalization assumption needed. Applying to the initial particle at each vertex gives E C=O(N³) in both modes. Its count of global events until coalescence has exactly the discrete backward hitting-time distribution. Conditional on the discrete arrow sequence and its stopping index, the independent interarrival delays have mean 1/N each, hence E discrete time=N E C by Tonelli, and dual tail equality transfers to source forward diversity time. This supplies the explicit BD weighted upper and restates the known DB implication in source update-count units.

## 5. Sharpness for both modes (independent lower argument)

Source already proves the required lower orders on balanced double stars (BD) and barbells with two cliques and an intervening path (DB). For completeness a coalescent proof valid for all sufficiently large N and near-balanced parts follows. Since full occupancy contains ancestry of any chosen pair, total coalescence time stochastically dominates their meeting time. For distinct vertices on disjoint regions choose each initial vertex randomly from stationary law conditioned on its region; this is a mixture of deterministic pairs and still dominated by full occupancy. Until meeting their walks can be realized as independent copies of Q. For a walk starting from π conditioned on a set of stationary mass at least c>0, its marginal at every time is bounded by π/c, by stationarity and positivity of the Markov kernel. Thus expected count of transitions v→u by time t is at most t π(v)q(v,u)/c.

BD: two stars with a and b leaves, a+b=N−2, each a,b=Θ(N), connected by their hubs. Each side including its own hub has stationary mass bounded away from zero: μ per leaf is one, hub reciprocal degree Θ(1/N), total M=Θ(N). Starting one walker in each side under conditioned π, any meeting requires at least one bridge crossing. For each direction π(hub) q(hub,other)=1/[M d_h d_other]=O(N^-3). Union bound by transition counts gives P(meeting≤t)≤O(t/N³). Taking t=c'N³ small constant yields probability ≥1/2 of no meeting, E C=Ω(N³).

DB: two cliques of sizes a,b=Θ(N) joined between distinguished hubs by a simple path of l=Θ(N) edges whose internal vertices have degree two; choose total N by splitting into three nearly equal sizes. Each clique has stationary mass bounded below and total M=Σ d=Θ(N²). Start one walker in each clique under conditioned π. To meet, at least one must reach a fixed middle path vertex. Each entry of the path from its original hub has expected count up to t bounded by O(t/N²), since π(hub)q(hub,first path vertex)=1/M. By strong Markov at an entry, probability to reach middle before returning to original hub is exactly reciprocal of path distance hub-to-middle, O(1/N), since embedded jump chain on internal segment is simple symmetric nearest-neighbor and gambler's ruin probability from first site is 1/L. For each entry time ≤t, mark it a success if the ongoing excursion eventually reaches middle before hub, even if after t. Its conditional success probability O(1/N) gives expected successful entries ≤O(t/N³) by summing over entry indices (Tonelli and stopping-time Markov property). A walker reaches middle by t only if it had such an entry. Until first reaching middle the two walks are separated; hence P(meeting≤t)≤O(t/N³). Again E C=Ω(N³). Poissonization converts both to Ω(N⁴) updates. This proves all-N order sharpness, not exact maximizing graph or constant.

## 6. Prior scope and checks

Primary current arXiv v2 and PNAS Nexus publication inspected directly: Eq(9) remains stated as conjecture, Table1 and conclusion explicit universal gaps. Oliveira theorem is established prior and directly inspected. In particular §1.1 defines the voter model with each vertex waking at rate one, exactly the continuous-time DB dynamics, and Corollary1.1 gives consensus time <=K T_hit for arbitrary initial opinions. Standard undirected simple random walk max hitting time O(N³) (also directly established in §4 above) immediately yields O(N⁴) source updates. Thus no first DB upper claim. Kanade, Mallmann-Trenn and Sauerwald, *On coalescence time in graphs: When is coalescing as fast as meeting?*, arXiv:1611.02460v4, SODA2019, Theorem1.5(i) proves O(N³) discrete synchronous lazy coalescence on arbitrary graphs, tight on barbell, a different clock convention from the source asynchronous one-update steps. This is additionally credited, not converted directly by multiplying N. Iwamasa–Masuda 2014 *Networks maximizing the consensus time of voter models* considered two initial types and numerically optimized small graphs, explicitly notes local rather than guaranteed global maxima in §3.1; their asymptotic large examples and candidate quartic update orders are credited, as are Brewster et al's lower families. Earlier two-type Moran upper bounds under advantageous selection do not equal all-distinct neutral theorem. Classical coalescent duality (e.g. Aldous–Fill, Ch14) is known. Our claimed candidate distinct outputs are the explicit star formula proof and threshold PGF/means, and explicit sharp BD all-graph consequence of known Oliveira theorem together with weighted shortest-path resistance. DB is a credited explicit application, not a new first bound. Direct WRS 12,635 versions exact fulltext queries 'brewster diversity star', 'maintaining diversity structured populations', '2503 09841', 'birth death star harmonic coalescence', 'diversity times stars harmonic' all zero. Indexed searches found primary, Oliveira and older two-type voter/Moran work but not named conjecture proof. This is provisional, not blanket originality guarantee. Additional direct WRS terms 'coalescence oliveira star', 'invasion process coalescence', 'voter model star coalescence', 'moran coalescence undirected' also zero. An independent direct forward Markov-chain checker solves exact rational linear equations on the full canonical type partitions (no backward reduction) for both BD/DB, all N=2,...,6 and j=1,...,N−1: 30 exact systems, all expected times match Theorem A. This is supporting computation, not a substitute for proof. No formal Lean or expert review.
