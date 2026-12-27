# Discrete conditioned random-tree packing for all stable offspring: sharp iterated-radius law by exponential metric transfer

Independently internally audited. Same ABDH program; no extra named solve count. Dependencies: binary exact17681B SHA01a895e312ed1c5bba31bd51089b45ecb7d63fe4788089ba0fdc672ebe38e945 `Atamanchuk-Briend-Donderwinkel-Herrera-RandomTree-Packing-Exact-AllRadius-BinaryKesten-TypeDensity-EllipticODE-GammaUniversalConstant-Factor16-PriorAware-Correction-Review-20261228.md`; general offspring exact14411B SHA41c729a573827f970aa07ce693953470561d45018effacb3591082222248f5d9 `Atamanchuk-Briend-Donderwinkel-Herrera-RandomTree-Packing-GeneralCriticalOffspring-ExponentialEdge-SinTree-Exact-AllRadius-TypeODE-Stable-RegularVariation-Inversion-Companion-20261228.md`, both under /agent_notes. This third proof gives actual discrete size-conditioned tree packing, not just weighted local law, at genuinely ordered limits. Still no simultaneous growing-radius theorem for stable offspring or stable continuum random tree packing.

## 1. Source and theorem

ABDH arXiv:2610.40150v1, https://arxiv.org/html/2610.40150v1, Thm1.4 states the iterated fixed-radius then growing-radius universal packing theorem only for positive finite offspring variance; main Theorems1.3 and1.6 source simultaneous mesoscopic and Brownian CRT results also finite variance. Their companion arXiv:2610.37539 already covers fixed-radius discrete local methods, and the general exact fixed-s law is not claimed new. Their finite-variance source arithmetic factor16 correction prior Pith review https://pith.science/paper/2610.40150, credited in parent; the binary exact gamma value is separate. Primary Stufler 1611.01048v3 Theorem5.1 (https://arxiv.org/html/1611.01048) gives annealed rerooted sin-tree convergence for critical offspring without variance assumptions; Theorem5.2 varying ancestor levels only finite variance, not used. Janson 2012 survey Theorem7.12 prior quenched fringe LLN for critical conditioned GW, as also quoted Devroye–Janson https://projecteuclid.org/journals/electronic-communications-in-probability/volume-19/issue-none/Protected-nodes-and-fringe-subtrees-in-some-random-trees/10.1214/ECP.v19-3048.pdf and Janson https://www2.math.uu.se/~svantejs/papers/sj285.pdf. No claim of first local limit or fixed-level density. Existing literature on Lévy tree exact packing measure/Hausdorff dimension concerns different gauge-weighted measures, not the finite-tree iterated unweighted uniform-radius cardinal density. Direct indexed searches on conditioned GW infinite variance uniform-radius packing asymptotics, stable random-tree packing constants, exact source/registry checks (ABDH repo initially no exact ID), did not find this sharp heavy-tail coefficient. Priority provisional. Two independent internal audits accompany this proof.

Let ξ≥0 integer critical Eξ=1, nondegenerate, G its PGF and D(h)=G(1−h)−1+h. Assume D RV at zero with index α∈(1,2], including finite variance or infinite variance normal domain under the PGF condition. Let T_n be conditioned GW tree with unit graph edges, n through admissible sizes. Define P_r(T_n) maximum r-separated set of vertices, and C_r(T_n) minimum number of radius-r open balls centered at vertices covering vertices. For each fixed positive integer r, let d_r be the deterministic limiting packing number per vertex:
```
P_r(T_n)/n→d_r in probability and in mean.
```
This fixed-r existence is prior from local algorithms; we give short derivation below. New exact growing-r density:
```
I_α=∫_0∞ (1+u^(2α))^(-1/2)du,
δ_r solves D(δ_r)/δ_r=2I_α/r,
d_r ~ I_α δ_r/r as r→∞.                                       (1)
```
For D(h)~c h^α, d_r ~ I_α(2I_α/c)^(1/(α−1)) r^(−α/(α−1)). Thus exponent α/(α−1), with exact slowly varying normalization by inversion for general RV. Under finite positive variance σ², c=σ²/2 and α2, d_r~Γ(1/4)^4/(4π σ² r²), agreeing with corrected prior ABDH (but distinct simple weighted-transfer proof of iterated limit). For covering, exact integer open-radius graph convention C_r=P_{2r−1}, so limiting density is d_{2r−1}~2^(−α/(α−1)) d_r. The result means first n→∞ for each fixed r, then r→∞; there is no claim for arbitrary diagonal r_n.

## 2. Fixed-radius density and weighted expected limit

On T_n put independent Exp(1) edge lengths, and allow every point of the resulting finite metric tree in the weighted packing, denoting by W_s(T_n) maximum s-separated points. The prior general local companion gives exact expectation m_s of canonical root-edge count in backward sin-tree with corresponding ξ offspring and independent Exp length marks:
```
s/2=∫_0^1 [D(h)^2+4m_s²]^(-1/2)dh,
m_s~I_α δ_s/s as s→∞.                                         (2)
```
We need for fixed real s>0 only the annealed mean convergence E W_s(T_n)/n→m_s, which follows directly from Stufler Theorem5.1 as follows. Canonical top-down-distance-maximizing type packing built from leaves by source algorithms (ABDH Lemmas3.1–3.2) counts points on disjoint half-open edges [child,parent), plus possibly one root point. At marked uniform vertex v, its edge count is determined by finite extended fringe above an ancestor at weighted distance more than s plus its initial edge length: after passing such ancestor, no center on marked edge can be removed as its distance to new attaching branch root is >s. This was proved explicitly for root edge in local companion; general algorithm removes at most nearest center per child, and a center at distance≥s cannot be removed (it either is not nearest or cannot conflict with any farther type). The ancestor exists a.s. in sin-tree since spine iid Exp lengths have divergent sum. Each ancestor has finite rooted fringe with finite a.s. side trees and ordinary current descendant tree. For any fixed number k of ancestors, Stufler extended local limit yields convergence of its finite pointed fringe (in particular any one exact finite pattern has probability converging to limit, which totals1 over finite patterns) and independent iid length labels can be coupled identically whenever the finite shape agrees. Consequently for any tolerance η choose k sufficiently large such that the sin-tree weighted ancestral distance past k exceeds s+length of marked edge with prob≥1−η; finite n same asymptotically. Then canonical counts agree in the coupling except prob≤η+o(1), so distributional convergence. Edge count bounded by 1+L/s where mark of uniform nonroot edge exactly Exp(1), independent of T_n before selecting v; at root interpret count0. Uniform square bound gives expectation convergence. Summing per-edge counts and root remainder at most1 proves
```
lim_n E W_s(T_n)/n=m_s.                                      (3)
```
No need weighted empirical quenched convergence or growing-radius uniformity.

For unweighted packing at integer r, canonical type algorithm on unit edges places all centers at integer graph vertices by induction starting at leaves and adding integer multiples of r to integer rooted types. Hence continuous unit-edge optimum equals vertex optimum. Tie choices may be deterministic via plane child order; the source merger theorem valid with ties (full compatible prefix among equally typed children fixed order; choice of nearest ties likewise deterministic via fixed order). Membership of a vertex in canonical packing stabilizes after at most r+1 ancestors, since further grafts cannot remove a center whose distance to merging root exceeds r. In particular its indicator is a bounded function of finite pointed fringe of ancestor r+1, plus exceptional v with no such ancestor. For each fixed finite pointed fringe pattern (t,u) with u at depth r+1 in t, the number of vertices v in T_n whose extended fringe matches equals exactly the number of ancestor vertices whose ordinary fringe equals t, by taking the unique marked position u in each such fringe. Janson's prior ordinary fringe empirical LLN gives limiting fraction P(T=t). Total limit over these pointed patterns is Σ_t P(T=t) Z_{r+1}(t)=E Z_{r+1}=1, where ordinary critical expected generation size1. Thus empirical law of pointed fringe converges to its sin-tree law in probability on this countable pattern space (finite approximations, leftover mass small), including exceptional shallow vertices probability→0. Bounded indicator average converges in probability to deterministic d_r. Since each packing ≤n this also gives convergence in mean. This is an explicit proof of the fixed-r prior locality; not a new claim for fixed-r convergence.

## 3. Deterministic metric comparison with rare bad vertices

Fix ε∈(0,1/2), integer r≥1. Work on an arbitrary finite unweighted tree T with exponential lengths assigned, defining weighted metric d_w. Let bad-low vertex set B^- contain those v for which some simple length-r graph path starting at v has weighted length <(1−ε)r. If v,w are two vertices of an unweighted r-packing and v not bad-low, the first r edges on their connecting path have weighted length≥(1−ε)r; the rest have nonnegative length. The unweighted packing minus B^- is thus a weighted (1−ε)r-packing. Hence
```
P_r(T) ≤ W_{(1−ε)r}(T) + |B^-|.                              (4)
```
For reverse compare take a maximum weighted (1+ε)r-packing. Delete its interior points on edges of length >εr/2. A weighted packing has at most 1+L/((1+ε)r) points in a single edge of length L, so number deleted ≤
```
R = Σ_edges (1+L/((1+ε)r)) 1_{L>εr/2}.
```
Vertex centers are not deleted merely for being incident to long edge. Round each remaining interior point to nearer edge endpoint, distance≤εr/4; leave original vertex centers unchanged. Rounded pair distances in weighted metric are ≥(1+ε/2)r, hence no collisions. Let B^+ contain each vertex v for which some graph path from v of length at most r has weighted length ≥(1+ε/2)r. Delete rounded points in B^+ (at most |B^+| by injectivity). Every remaining pair must have graph distance>r (otherwise their connecting path is a forbidden one), so forms an unweighted r-packing. We have
```
W_{(1+ε)r}(T) ≤ P_r(T)+R+|B^+|.                             (5)
```
No approximation to tree-wide distortion or need for all paths to be simultaneously regular. Only deletion counts matter, and bad events use bounded graph path lengths. The proof actually compares integer packing to continuous edge-tree packing with no issue from long edge interiors.

## 4. Exponentially rare bad vertices in the sin-tree limit

First show there is θ∈(0,1) with E ξ^{1+θ}<∞ under PGF RV α>1; this avoids adding independent offspring moment assumption. For h∈(0,1) and integer k≥2/h,
(1−h)^k−1+kh ≥ kh−1≥kh/2.
Terms in D(h)=E[(1−h)^ξ−1+hξ] all nonnegative by Bernoulli inequality. Therefore E[ξ ; ξ≥2/h] ≤ 2D(h)/h. RV implies this upper tail of size-biased offspring \hat ξ is O(t^{1−α+η}), any η>0, by Potter; hence E(\hat ξ)^θ<∞ for 0<θ<min(1,α−1). This also holds finite variance. 

In the backward sin-tree T*, write N_r=#vertices within graph distance ≤r of marked root. Base descendant GW tree has expected number of vertices in first r generations =r+1 by criticality. At ancestor i≤r the grafted ordinary trees start from finite random number J_i=\hat ξ_i−1 of siblings; the conditional expected count contributed to graph ball is ≤(r+1)J_i. By conditional Jensen for θ∈(0,1), fractional expectation of this count is ≤(r+1)^θ E J_i^θ. The r+1 spine vertices, the bottom fringe, and all r grafted sets bound N_r. Subadditivity (Σa_i)^θ≤Σa_i^θ yields
```
E N_r^θ ≤ (r+1)^θ [2+r E J^θ] ≤ C (r+1)^(1+θ).              (6)
```
Thus a polynomial bound even for size-biased infinite mean. All path edges conditionally on T* are independent Exp(1), so by Chernoff,
```
P(Gamma(r,1)<(1−ε)r)≤ exp(−c_ε r),
sup_{1≤k≤r} P(Gamma(k,1)≥(1+ε/2)r)
   ≤ P(Gamma(r,1)≥(1+ε/2)r) ≤ exp(−c'_ε r).
```
The comparison uses Gamma stochastic monotonicity by adding iid positive increments; both large deviation constants strictly positive. From marked root there is exactly one simple path to each target vertex; number of candidate paths ≤N_r for either bad event. Conditional union bound min(1,N_r e^(−cr)) (no independence between paths required) ≤N_r^θ e^(−cθr). Average by (6): both marked-root bad probabilities ≤C(r+1)^(1+θ)e^(−c''_ε r).

For each fixed r, bad-low and bad-high indicators depend only on finite graph ball radius r and its iid edge marks. Stufler Thm5.1 guarantees convergence of that annealed pointed local ball (all finite degrees a.s.), and independent exponential continuous marks can be coupled given finite shape. Hence in conditioned finite T_n,
```
lim_n E|B^±|/n = P(marked root bad± in T*) 
              ≤ C(r+1)^(1+θ) exp(−c''_ε r).                  (7)
```
Additionally iid Exp implies E R/n ≤ E[(1+L/((1+ε)r))1_{L>εr/2}] ≤ C_ε e^(−εr/2), uniformly all n, by elementary exponential tail integration. No need finite-size uniform bound on maximum degree, no n-dependent r approximations.

## 5. Squeeze and exact covering transfer

Take expectation of (4),(5), divide by n, send n→∞ with r fixed using (3),(7) and unweighted mean limit:
```
m_{(1+ε)r}−C_ε(r+1)^(1+θ)e^(−c_ε r)
 ≤ d_r ≤
m_{(1−ε)r}+C_ε(r+1)^(1+θ)e^(−c_ε r).
```
By (2), m_s RV index −α/(α−1), and all exponential errors are o(m_r), since RV has subpolynomial slowly varying factor. Thus
```
(1+ε)^(−α/(α−1)) ≤ liminf_r d_r/m_r
 ≤ limsup_r d_r/m_r ≤ (1−ε)^(−α/(α−1)).
```
Send ε↓0: d_r~m_r, proving (1) exactly. This theorem covers discrete stable offspring iterated radius, not merely the local weighted model, and retains the full RV slowly varying normalizer. Covering: for integer r, each open-radius r ball is closed radius r−1; deepest-uncovered greedy argument from parent gives C_r=P_{2r−1} for any tree. In particular the source printed literal C_r=P_{2r} conflicts with its own strict open-ball definition, but leading growing-radius factor unchanged for finite variance. Here using (1), d_{2r−1}/d_r→2^(−α/(α−1)). No claim of source's literal fixed-r cover index if conventions differ.

## 6. Exact limitations and possible next step

The method is deliberately iterated; (7) takes n→∞ with r fixed. It does not establish any simultaneous mesoscopic stable-law sequence, and does not identify stable CRT global small-radius packing constants. To advance to that strong question would require uniform pointed-fringe/path-tail controls and finite-size packing concentration in growing-radius windows or a suitable stable skeleton/fringe approximation. No such step asserted. The proof also uses offspring PGF index α>1, not α=1 critical logarithmic tails; general local ODE remains valid there but the exponentially small deletion relative to m_r would need a different comparison. All statements are mathematical candidates pending independent cold audit.
