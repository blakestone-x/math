# Random recursive DAGs with random iid outdegree: exact branching phase and joint earliest-missing laws

Two independent internal mathematical audits passed; external review and priority remain provisional. No first-priority claim. This changes the original model (fixed outdegree d), so is not another answer to the same named source question.

## Prior and exact scope

Janson, "The number of descendants in a random directed acyclic graph", arXiv:2302.12467v2 https://arxiv.org/html/2302.12467v2, DOI 10.1002/rsa.21195: fixed integer d≥2, independent uniform choices with replacement. Theorem1.4 single-root law, §8 weighted frontier and gamma seed, §9.2 independence. Burghart, "Ancestries in random d-DAGs", arXiv:2606.30475v1 https://arxiv.org/html/2606.30475v1, AofA2026, DOI10.4230/LIPIcs.AofA.2026.7: fixed d means, Theorem8 earliest non-descendant threshold n^{(d−1)/(d+1)}. Zixuan He WRS-P003463-v1 Dec4 2026 https://worldresearchstate.com/research/papers/WRS-P003463/v/1/ proves common-descendant distribution of two adjacent roots in fixed d using the exact shared gamma seed and weighted frontier. Credit all these results. Our fixed-degree new critical point-process candidate is previous frozen17941B [fixed-degree critical law](README.md) (independently audited and published). Here prove full random-outdegree extension including genuinely infinite variance.

Direct conventional search variants "random outdegree", "random out-degree", "random number" + recursive DAG descendants, branching martingale, returns Janson fixed-d paper, Burghart fixed d, and unrelated Janson random digraph DFS (not recursive descending labels). Repo source IDs previously checked clear. WRS live exact original source prior found He fixed d; broader random-outdegree specialty gate to be completed before release. Classical Kesten–Stigum 1966 and Lyons–Pemantle–Peres LlogL theorem for ordinary Galton–Watson processes credited (see the primary proof paper https://www2.math.upenn.edu/~pemantle/papers/kesten-stigum.pdf). We prove the needed positive mean-one continuous-time martingale case directly below; for collapse under infinite LlogL invoke that classical discrete theorem on an integer-time skeleton and verify its hypothesis. No claim of novelty for branching-process phase itself.

## 1. Model and complete stated phase

At each vertex j≥2 independently sample D_j from a nonnegative integer-valued law D, with finite mean μ=E D. Then choose D_j targets independently uniformly with replacement in [j−1]; root vertex 1 has no outgoing edges. All arrays independent as usual. Thus multiple edges allowed and sinks may be many if P(D=0)>0. Descendants include the root itself. Fix r deterministic distinct roots m_{i,n}/n→a_i>0; all labels bounded by Cn.

Subcritical and critical extinction: if μ≤1 and D is not identically 1, the vector of descendant counts converges jointly in law to independent ordinary Galton–Watson total progeny with offspring D (including its root). The entire explored graph from each root is a finite rooted tree with probability tending to one, and different descendant sets are disjoint with probability tending to one. Each earliest non-descendant equals 1 with probability tending to one. For D≡1 the model is the classical random recursive tree; the root-to-1 path length is a sum of independent Bernoulli(1/j), j=1,…,m_i−1, so individual count/log n→1 in probability and usual centered √log n Gaussian (classical; no assertion of joint independence). D=0 identically covered.

Supercritical μ>1: put β=μ−1, b=n^{β/μ}, h=n^{β/(μ+1)}. Define Z(t) to be the continuous-time Markov branching process with Exp(1) lifetimes and offspring law D, started with D_0~D particles at time0, independent of branch dynamics. Let W=lim_{t→∞} e^{-βt}Z(t), and let W_i be iid copies. Put ξ_i=a_i^β W_i, ξ_A=Σ_{i∈A}ξ_i.

If E[D log(1+D)]<∞, W is integrable with mean μ and {W>0} is exactly nonextinction of the branching tree starting with D_0 particles. For every nonempty A⊂[r], the finite union measures

  b^{-1} Σ_{k∈∪_{i∈A}D_i^{(n)}} δ_{k/b}

converge jointly with early seeds and survival indicators to the random finite measures

  [ξ_A/(ξ_A+t^μ)]dt, t>0, with zero for ξ_A=0.                   (1)

All nonempty exact Venn region measures follow by inclusion-exclusion. In particular each total union mass tends to κ_μ ξ_A^{1/μ}, κ_μ=π/[μ sin(π/μ)]. Every total mass and bounded-test integral converges in first absolute moment as well as distribution. No second-moment claim under this minimal assumption.

Let H={i:W_i>0}. On the early extinction event for a root (defined below) its earliest missing label is 1 w.h.p. and its total descendant count, on that event, is asymptotically the finite total progeny of the branching tree restricted to extinction. Jointly with H and ξ, the point process of missing membership AMONG surviving roots has the following limit conditional on H and ξ: for each nonempty S⊂H, independent inhomogeneous Poisson processes with intensities Λ_S(ξ,H)x^μ dx on [0,∞), where

  Λ_S(ξ,H)=Σ_{B:S⊂B⊂H} (−1)^{|B|−|S|}/ξ_B
          =∫_0^∞ e^{−ξ_S u} ∏_{i∈H\S}(1−e^{−ξ_i u})du.          (2)

(The set difference notation in this line means indices in H not in S.) Here actual early surviving set H_n={i:Y_{i,k0}>0}; the marked missing vertex process counts nonempty subsets of H_n only. Empty H_n yields empty process by convention. Descendant membership for all early extinct roots is absent on every fixed rescaled compact set; hence for any chosen union A of roots with ξ_A>0, earliest label missing from that union divided by h has conditional survival exp(−x^{μ+1}/((μ+1)ξ_A)); on ξ_A=0 it tends to 0 (indeed earliest unscaled equals 1 on corresponding early extinction event). For a single root n, unconditional limit is the random variable

  [(μ+1) W E]^{1/(μ+1)},    E mean-one Exponential independent,    (3)

including W=0 atom. On W>0 it is mixed Weibull. If P(D=0)=0 then extinction impossible and no atom. This extends the exact fixed-d critical point process; not merely an exponent bound.

Sharp standard-amplitude collapse: if μ>1 but E[D log(1+D)]=∞, then W=0 a.s. by classical Kesten–Stigum (proved applicability below), and all normalized total masses at b above converge to 0 in probability and in mean. Thus finite log moment is necessary and sufficient for a nonzero limit at the usual n^{(μ−1)/μ} scale in this iid-outdegree model. The survival-conditioned alternative slowly varying Seneta–Heyde normalization and first missing scale in this case are not claimed.

## 2. Classical continuous-time seed and finite exploration

For one Exp(1)-lifetime particle with offspring D, expected population is e^{βt}. Nonexplosion and this identity follow from independent branching, first-split renewal equation, or stopped expected total number of splits ≤∫_0^T E Z(s)ds<∞ via standard generation summation: the expected number of individuals of generation j born by T is μ^j P(Gamma(j,1)≤T)≤μ^j T^j/j!, summable for finite T. Thus all these operations justified without second moment. The compensated jump martingale M_t=e^{-βt}Z_1(t), start one, has nonnegative expectation one for each t, and converges a.s. to W_1 for β>0.

For log moment finite, we give a direct UI proof. A jump at time s is e^{-βs}(D'−1). The compensator of events is Z_1(s-) ds times law(D'), with expected rate e^{βs}. Split compensated martingale jump integrals into |D'−1|≤e^{βs} and >e^{βs}. The small part's whole-time expected quadratic variation is bounded by

  ∫_0^∞ e^{-βs} E[(D−1)^2; |D−1|≤e^{βs}] ds <∞

by integrating for each D; for magnitude m≥1 integral ≤m/β. Large part has expected total variation, including compensator, at most

  2∫_0^∞ E[|D−1|; |D−1|>e^{βs}] ds
   = (2/β)E[|D−1| log_+|D−1|] <∞.

Thus M_t is sum of a convergent L² martingale and an absolutely integrable limiting compensated large-jump process; convergence in L¹ and E W_1=1. Branching decomposition at first split implies W_1=e^{-βT} Σ_{j=1}^D W_{1,j}, with independent subtree limits. Hence q'=P(W_1=0) satisfies q'=E (q')^D and q'<1 since E W_1=1. For μ>1 the pgf has the unique fixed point q<1, the usual extinction probability (via convexity/iteration, also deterministic D≥2), so W_1>0 exactly on survival. Starting D_0 particles gives W=Σ_{j≤D_0}W_{1,j}, E W=μ, and P(W=0)=E q^D=q. This survival criterion includes D_0=0.

For infinite log moment and μ>1, the integer-time skeleton of one-particle CT process is an ordinary supercritical Galton–Watson tree with offspring Y=Z_1(1), mean e^β. Its log moment is infinite: with positive independent probability the first split is at time≤1/2, and given D children, each survives without split until time1 independently with probability≥e^{-1}; therefore Y stochastically dominates Bin(D,e^{-1}) on that event. For large D this binomial is ≥D/(2e) with probability≥1/2 (Chebyshev), yielding E[Y log(1+Y)]=∞. Classical Kesten–Stigum implies e^{-βk}Z_1(k)→0 a.s.; continuous-time nonnegative martingale convergence implies W_1=0 and likewise W=0.

For μ≤1 excluding deterministic D=1, ordinary GW tree dies out a.s., hence its total progeny is finite a.s. To couple its whole finite exploration with actual DAG: for any fixed K consider first K individuals of independent random genealogical trees from each of r roots, with iid independent U∼Uniform(0,1) on edges. The target child of integer parent j is 1+floor((j−1)U), uniform [j−1]. Until any repeated label among explored vertices (including roots), all D arrays are independent and give exactly the DAG. Conditional on at most K explored draws and all parent labels≥δ n, the repeat probability ≤O_r(K²/(δ n)) by union bound on target labels. For any fixed finite coupled branching trees with at most K nodes, scaled integer labels converge along finite tree to a_i times finite positive products of uniforms; hence min label≥δn with probability approaching one as δ↓0 after n→∞. Choose K→∞ using a.s. finite total progeny. Thus no repeat, all descendant trees disjoint, no label 1, and counts converge as stated. The D≡1 classical depth identity follows from generating function recursion g_m(z)=z/(m−1)Σ_{j<m}g_j(z), g_1=1, yielding g_m(z)=∏_{j=1}^{m−1}(1+(z−1)/j) for depth excluding root; standard Bernoulli LLN/CLT.

## 3. Early CT coupling with arbitrary finite mean

For μ>1, explore descending labels with lazy targets. At each level k each actual distinct pending edge has uniform independent endpoint in [k] given full history. Each newly hit vertex (also each designated terminal root when reached in order) has independent fresh D_k and d_k outgoing targets. Below all roots, exact union recursion is

  Z_{A,k}|F_k~Bin(Y_{A,k},1/k), J_{A,k}=1{Z_{A,k}>0},
  Y_{A,k−1}=Y_{A,k}−Z_{A,k}+D_k J_{A,k}.                          (4)

Shared D_k for all unions hitting k; independent from currently revealed hit events. Introduce actual array once with all colors. Thus no independent union claim.

Set k0=floor(min_i m_i/log n), Θ(n/log n). For each root independently start CT branching from D_{m_i} particles, and at level k associate time t_i(k)=log((m_i−1)/k) (for k<m_i). A step k↘k−1 corresponds exactly to Δt_k=log(k/(k−1)), and an active CT particle splits within that step with probability 1−e^{-Δt_k}=1/k. Couple primary split events with pending edges hitting k, using the identical sampled offspring D_k if exactly one split occurs and no previously designated root forced start. Additional descendant splits within the same time cell, and simultaneous primary splits by ≥2 particles across all root processes, are failure events. If no failure, root trees and DAG agree at every discovered vertex above k0, and counts of active particles agree at each discrete level.

Here a finite-mean, not second-moment, error estimate suffices. For each independent CT branching martingale from D_0, Doob nonnegative maximum bound gives

  P(sup_{t≥0} e^{-βt} Z_i(t)>L)≤μ/L.

Thus on an event of probability ≥1−rμ/L, every active population at every preceding time cell is ≤CL(n/k)^β (all roots ≤Cn). Stop the comparison at the first violation of that bound (before the next cell). Conditional on active total y at a cell start, simultaneous primary splits have probability ≤y²/(2k²). An additional split by any first-split offspring has probability ≤ y(1/k) μ Δt_k≤Cμ y/k² by union bound (if any deeper split happens, a first-generation child necessarily splits during that cell). Distinct CT particle marks/lifetimes are independent given past. Root collisions at each designated root label k=m_i are bounded by existing active count/k; on stopped event at those Θ(n) labels this is O(L/n). Hence accumulated mismatch probability up to k0 is at most

  rμ/L + C_{r,L} [n^{-1} + n^{2β} Σ_{k≥k0} k^{-2β-2}
                            + n^β Σ_{k≥k0} k^{-β-2}].

For fixed L this tends to rμ/L since k0=Θ(n/log n), then L↑∞. This is a genuine pathwise coupling with CT forests on a fresh probability space for each n; their distribution is independent across roots, sufficient for joint weak convergence. No independence claimed later.

Let w_k=Γ(k+μ)/Γ(k+1), so w_k∼k^β and w_k/w_{k−1}=1+β/k. Let W_{A,k}=w_k Y_{A,k}, C_{A,n}=W_{A,k0}/n^β. At early agreement all root explored vertex sets disjoint, so C_{A,n}=Σ_{i∈A} C_{i,n}. By CT martingale convergence at diverging t_i(k0), since w_{k0}∼k0^β,

  (C_{i,n}) ⇒ (a_i^β W_i)=ξ.                                     (5)

When log moment finite, jointly indicators H_n={i:Y_{i,k0}>0} converge to H={i:W_i>0}: on the coupling the CT process at t→∞ is zero eventually exactly on extinction, while W_i positive exactly on survival; finite r and all t_i→∞. If Y_i,k0=0, no descendant below or at k0. On branching extinction the entire finite CT genealogy is completed by t_i(k0) eventually, so its finite total progeny coincides with actual count on agreement. This proves the asserted extinction branch, including earliest label 1; no conditioning on a zero-probability exact seed.

## 4. Finite-mean weighted bounds and sharp truncated martingale

For one root m_i, initial expected W_{i,m_i−1}=μ w_{m_i−1}≤Cn^β. Equation (4) gives

  E(Y_{k−1}|F_k)=Y_k−Y_k/k+μ[1−(1−1/k)^{Y_k}]≤(1+β/k)Y_k.

Thus W_k downward nonnegative supermartingale for each union below all roots. Consequently E W_{i,k}≤Cn^β and E W_{A,k}≤Cn^β (union pending edge set ≤sum of single sets). Likewise P(J_{A,k}=1)≤C n^β/k^{β+1}=C n^β/k^μ for non-root labels; above some roots use single-root union bound. Sup W_A,k/n^β is uniformly tight in probability by nonnegative supermartingale maximal inequality or single-root sum; use throughout [j,k0].

Its predictable drift loss from (4) is

  D^W_k = W_k−E(W_{k−1}|F_k)
         = μ w_{k−1} [Y_k/k−1+(1−1/k)^{Y_k}]
         ≤ C W_k²/k^{β+2}.                                      (6)

This uses (Z−1)_+≤Z(Z−1)/2, not any offspring second moment. On event sup W≤Ln^β, normalized drift down to j=⌊Rb⌋ is at most

  C L² n^β Σ_{k>j}k^{-β−2} ≤ C L² R^{-μ},                        (7)

because b^μ=n^β. Failure probability ≤C/L.

For μ>1 and finite log moment, the centered weighted martingale increment has exact form

  (w_{k−1}/n^β)[−(Z_k−E[Z_k|F_k]) + D_k J_k−μ E[J_k|F_k]].

We show its cumulative max from k0 to any lower cutoff≥2 is o_P(1) at the n^β normalization, without E D². Set L_k=(n/k)^β≥1 for k≤k0 for large n. Split D_k into X_k=min(D_k,L_k), R_k=(D_k−L_k)_+. The tail-centered increment, summed in expected absolute value, is bounded by

  C Σ_{k≤k0} (k/n)^β E R_k E J_k
     ≤ C Σ_{k≤k0} E[(D−L_k)_+]/k →0.                           (8)

Here E J≤C n^β/k^{β+1}; independence of current D and hit. The truncated increment variance, using Var Z≤E[Z|F_k], Var(X_k J_k|F_k)≤E X_k²·E[J_k|F_k], and inequality Var(sum)≤2(sum variances), sums in expectation to

  C Σ_{k≤k0} (k/n)^β (1+E min(D,L_k)^2)/k →0.                 (9)

We justify both deterministic limits explicitly. For t_k=(n/k)^β, neighboring t intervals [t_{k+1},t_k] have ratios bounded and log length ≍_β 1/k. The functions H(t)=E[(D−t)_+] (decreasing) and G(t)=t^{-1}(1+E min(D,t)^2) (comparable within a bounded multiplicative interval since min(D,ct) between min(D,t) and c min(D,t)) bound each term by constant times log-scale integrals, using intervals up to k0+1. Therefore (8) bounded by C∫_{(n/(k0+1))^β}^∞ H(t)dt/t, finite and tail vanishing by E D log(1+D)<∞. Equation (9) bounded by C∫_{same}^∞ (1+E min(D,t)^2)dt/t². This integral finite for lower cutoff≥1 since for fixed D≥1 integrating from1 gives ≤2D, and tends to zero by tail or dominated convergence; E D finite. Doob L² on truncated centered martingale gives max→0 in L², tail max→0 in L¹ by (8). This proves entire centered noise o_P(1).

Combining (7), this proves for each δ>0

  lim_{R→∞} limsup_n P(|W_{A,⌊Rb⌋}/n^β−C_{A,n}|>δ)=0.         (10)

First L↑∞ for arbitrarily small excluded probability, then R→∞. All estimates simultaneous finite A. This is the only large-to-macroscopic propagation step requiring log moment; no hidden finite second moment.

## 5. Fluid profile and descendant measures

For log moment finite, Q_k=Y_k/k has exact drift and increments

  Q_{k−1}−Q_k = (Q_k−Z_k+D_k J_k)/(k−1),
  E(Q_{k−1}−Q_k|F_k)= μ(1−p_k)/(k−1),
  p_k=(1−1/k)^{Y_k}.                                              (11)

On fixed band εb≤k≤Rb, E Q_k≤C_ε from E W bound, and total deterministic mean drift ≤C log(R/ε). The centered noise is uniformly o_P(1): truncate D at k and split as in §4. Tail centered sum in L¹ bounded by C Σ_{k≥εb} E[(D−k)_+]/k→0 by log moment; small centered variance sum bounded by CΣ_{k≥εb}[E Q_k+E min(D,k)^2]/k² over band, tends zero by E Q bound and ∫_{εb/2}^∞ E min(D,t)^2 dt/t²→0. All variance inequalities use Var(D truncated × J)≤E truncated² p_hit. Thus Q tight uniformly and binomial-to-exponential approximation uniform on bounded Q. Euler/Gronwall of (11) yields approximation to Q(t)=log(1+K_R/t^μ), K_R=R^μ(exp(Q_{⌊Rb⌋})−1), uniformly on [ε,R]. By (10), w_k k∼k^μ, and Taylor for bounded W/n^β, K_R−C_n tends to zero in iterated n→∞, R→∞ in probability. Uniform Lipschitz in nonnegative K on t≥ε therefore yields

  max_{εb≤k≤Tb}|Q_{A,k}−log(1+C_{A,n}/(k/b)^μ)|→0.             (12)

No positive lower bound on seed needed for this fluid step.

Then for compact positive bands and bounded tests, normalized sum of J has martingale variance O(1/b); predictable part converges by (12) to Riemann integral of h_{C_n}(t)=C_n/(C_n+t^μ). At k≤εb total normalized count≤ε+1/b, and k>Tb tail expectation ≤C b^{-1} n^β Σ_{k>Tb} k^{-μ}+r/b≤C T^{1−μ}+o(1). These control finite-measure tightness and weak convergence jointly with seeds and H_n, as in the fixed-degree proof, plus establish UI of total mass (bounded band deterministic bound plus L¹-small tail uniformly in n after T→∞). More explicitly for total normalized X≤T+tail, E[X;X>K]≤T P(X>K)+ E tail; Markov bound E X≤C from same split, then K→∞ and T→∞. Bounded-test absolute moments order1 follow by domination. Integral of h_C exactly κ_μ C^{1/μ}; continuity in C≥0 for finite-measure weak topology (indeed L¹ by monotone h). Finite inclusion-exclusion gives all nonempty Venn measures. For extinct roots seed zero and whole tree count finite on extinction, consistent.

For μ>1 infinite log moment, classical §2 and early coupling §3 give C_{A,n}→0 in probability. Without trunc martingale, downward conditional supermartingale maximal inequality gives

  P(max_{k≤k0} W_{A,k}/n^β>δ |F_{k0})≤min(1,C_{A,n}/δ)

hence sup→0 in probability. On any compact positive scaled band [εb,Tb] we get max Q→0 in probability (W/n^β divided by t^μ). Predictable p_hit≤min(1,Q) then tends uniformly to zero in probability, and bounded J martingale error O(b^{-1/2}). The normalized mass on band tends zero in probability; the same small-label deterministic and large-label expectation tails from finite mean apply. Thus total normalized mass→0 in probability, and UI from those bounds gives E→0. No assertion of unscaled extinction from W=0 in this infinite-log case; survival still positive.

## 6. Exact earliest-missing Cox law on finite-log surviving components

Only finite-log assumption here. Condition in proof using early F_{k0} indicators H_n (not future extinction). On H_n fixed nonempty B, inactive roots have no descendants ≤k0; only count missing membership among B on compact h scale. Localize each C_{i,n} for i∈B to [a,A_0] with 0<a<A_0<∞; by joint seed-indicator convergence the omitted probability can be made arbitrarily small (finite r).

For any union A⊂B nonempty use the Q recursion (11). Fix 0<η<M, l=floor(ηh), k_*=floor(εb) for small fixed ε, so l≪k_*. Fluid (12) yields Q_{k_*}=log(1+C_{A,n}/ε^μ)+o_P(1), E Q_{k_*}≤C ε^{-μ}. From exact mean drift bound E Q_k≤C ε^{-μ}+μ log(k_*/k)+C on l≤k≤k_*. The centered cumulative martingale term uniformly o_P(1) on this entire growing band follows by truncating D at k. Tail centered absolute expected sum≤CΣ_{k≥l} E[(D−k)_+]/k→0 (finite log moment), even with p_hit≤1. Small centered variance expected sum ≤CΣ_{k≥l}^{k_*} [E Q_k+E min(D,k)^2]/k² ≤C_ε(1+log n)/l + C∫_{l/2}^∞ E min(D,t)^2dt/t²→0 (finite mean). Thus Doob max and tail L¹ give R_n=o_P(1). This replaces the finite-variance estimate of fixed-d source and is crucial: μ may be noninteger and D infinite variance.

Now copy the deterministic logarithmic comparison explicitly. On compact positive seed event choose ε such that Q_{k_*}>log2+2 w.h.p. Since predictable drift in (11) nonnegative, Q_k≥Q_{k_*}−R_n so p_k≤exp(−Q_k)≤1/2. Summing stronger drift ≥μ/2(k−1) gives Q_k≥Q_{k_*}+(μ/2)log(k_*/k)−o_P(1), uniformly whole band. Thus p_k≤O(1)e^{-Q_{k_*}}(k/k_*)^{μ/2}. Power sum implies Σ_{k>l}p_k/(k−1)≤C_μ ε^μ/a. Summing (11) once more gives

  Q_k=log(C_{A,n} n^β/k^μ) + error,
  sup_{l≤k≤k_*}|error| ≤C_μ ε^μ/a + o_P(1).

Here log(1+C_n/ε^μ)−log(C_n/ε^μ)=O(ε^μ/a); harmonic sums error O(1/l). By choosing ε arbitrarily small after fixed compact seed bounds, obtain uniform o_P(1) on ηh≤k≤Mh. There Q_k=O_P(log n), log p_k=−Q_k+O(Q_k/k), so

  max_{ηh≤k≤Mh}|h p_{A,k}−(k/h)^μ/C_{A,n}|→0                  (13)

in localized probability (since h^{μ+1}=n^β). Early union seeds equal sums of individual seeds whp, so replace by additive reference ξ_{A,n}.

For each nonempty S⊂B the conditional probability q_{S,k} that precisely roots S among B miss k is Σ_{A⊃S}(−1)^{|A|−|S|}p_{A,k}; by (13), uniformly h q_{S,k} approximates (k/h)^μ Λ_S(C,B). Use the explicit integral (2) for positivity. Construct reference independent conditional categorical marks with nonempty probabilities (k/h)^μ Λ_S(C,B)/h and empty residual; if sum exceeds one normalize nonempty probabilities (never on compact positive seed event for large n). Conditional on F_{k0}, independent U_k uniforms generate reference marks and, by inverse CDF with common fixed ordering, actual conditional marks (other transitions generated conditional on sampled mark). Per-step mismatch probability bounded by finite-r constant times sum absolute probability differences. The total predictable mismatch bound over the band→0 in probability (uniform scaled error times O(h) labels). To avoid reciprocal-seed UI, stop before total predictable bound first exceeds δ; expected mismatch count before stop≤δ and probability of stop→0. Let δ↓0 to couple actual to reference with no mismatch w.h.p. on band. Thus reference conditional Laplace product

  ∏_k [1−Σ_{S≠∅} p^*_{S,k}(1−e^{−f_S(k/h)})]

has log tending to −Σ_S Λ_S(C,B)∫_η^M x^μ(1−e^{−f_S(x)})dx by Riemann sums and max p*=O(1/h) on compact seeds. Localize and bounded convergence against continuous seed tests and indicator H_n=B. Gives independent conditional PPP by exact limiting Laplace functional; compact-band tightness via conditional bounded mean on compact seeds plus same coupling.

At lower cutoff l=floor(ηh), each pending edge of root i has conditionally uniform destination [l]. If it hits label k≤l that label is necessarily a descendant. Thus probability any surviving root has missing label ≤l given F_l is bounded by min(1,Σ_{i∈B} l p_{i,l}). Equation (13) at l bounds by C_r η^{μ+1}/a+o_P(1) on compact seed event, then let η↓0 and loosen seed localization. Hence no extra atoms at 0, extends point process convergence to [0,∞). On empty B the process empty. Extinct roots have no descendants below k0, already explicitly separated. Mark rates summed over S⊃A equal 1/ξ_A by inversion, so first missing label of union A (replace A by A∩B when inactive members contribute no small labels) follows conditional mixed Weibull from void probability, with no atom at any x>0. Tight finite first point when ξ_A>0 since rate positive; on ξ_A=0 all relevant roots early extinct w.h.p. and smallest missing=1. This yields (3) and full joint conditional law.

No claim of moments of earliest missing label. No claim of alternative amplitude or eventual extinction on infinite-log survival. The nondegenerate classical branching seed at finite LlogL and its zero-amplitude consequence at infinite LlogL are correctly distinguished from fixed-degree gamma prior.


Direct live WRS random-outdegree query returned unrelated works; Diderot/Luminary descendant aliases and current Janson/Burghart publication lists found only fixed-d descendant prior. [Audit 1](Audit-Random-Outdegree-Prior.md) · [Audit 2](Audit-Random-Outdegree-Geometry.md).