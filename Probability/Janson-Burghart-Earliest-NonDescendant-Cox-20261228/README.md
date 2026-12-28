# Exact earliest-nondescendant critical window and joint marked missing process

Two independent internal mathematical audits passed; historical priority and external review provisional. Not a first proof of Janson Problem 9.7, already solved in the following prior.

## Source and exact priority

Janson, "The number of descendants in a random directed acyclic graph", arXiv:2302.12467v2 https://arxiv.org/html/2302.12467v2, Random Structures & Algorithms DOI 10.1002/rsa.21195, gives the one-root seed and density profile (Theorems 1.3,1.4; §8 Eqs 8.4,8.24,8.28–8.36). Janson's August2025 Vienna RSA plenary question on earliest non-descendant is recorded directly in Burghart, "Ancestries in random d-DAGs", arXiv:2606.30475v1 https://arxiv.org/html/2606.30475v1, §1 problem(ii), lines 67–75. Burghart Theorem 8 proves the threshold n^{(d−1)/(d+1)} in the sense of zero-one asymptotic probability at o and omega scales, Remark 9 gives fixed lower/upper quantile bounds. We credit this exact threshold fully. The present candidate identifies the exact distribution and entire marked point process at that threshold.

Zixuan He, "The common-descendant law of adjacent roots", WRS-P003463-v1, first published 4 Dec2026, https://worldresearchstate.com/research/papers/WRS-P003463/v/1/ . Direct live work page and extracted full theorem/proof show that He solved Janson 9.7 and Burghart's problem(i) in distribution and all moments, exactly the common two-Gamma seed with union addition and density h_C, using the same weighted frontier martingale. Do not claim novelty for that theorem. Our previous private arbitrary-root Venn note is independent reconstruction and straightforward extension of He, kept only as a proof dependency, not separate named solution. For the current new small-label missing point process we use its elementary uniform compact-positive frontier result, which in single-root form follows directly from Janson and in finite union form from He's method. Proof below includes needed ingredients and is self-contained apart from Janson's established seed law and moment estimates.

Direct specialty live WRS library 13,749 papers/13,943 versions: source 2302.12467 returns He exact common-descendant result; 2606.30475 returned zero (metadata search may omit cited sources); author Burghart returned two works (He common descendant, unrelated uniform spanning tree common edge); "non-descendant" 16 works all unrelated; "recursive directed" 18 works no earliest missing process. Live Diderot 330 submissions search "descendant" no results. Conventional primary search and repo source IDs clear beyond known Janson/Burghart/He. Further direct current prior checks required, particularly Luminary and updated author pages. No prior first-priority assertion.

## 1. The theorem

Fix integer d≥2. In the infinite random directed multigraph of the source, each vertex j≥2 independently chooses d targets uniformly WITH replacement in [j−1]. Let D_i^{(n)} consist of descendants (including root) of deterministic distinct labels m_{i,n}, for fixed i=1,…,r with m_{i,n}/n→a_i>0. Set

  b=n^{(d−1)/d},   h=n^{(d−1)/(d+1)}.

For each k≤min_i m_{i,n}, let M_k⊂[r] be the random set of roots for which k is NOT a descendant. For any nonempty S⊂[r] define marked point process

  N_S^n = Σ_{1≤k≤min_i m_i} 1{M_k=S} δ_{k/h}.

(Endpoints or extending to all labels are immaterial for compact sets at the scale h.)

Let independent Γ_i have shape d/(d−1), scale 1 gamma law, and ξ_i=(d−1)a_i^{d−1}Γ_i. For nonempty A put ξ_A=Σ_{i∈A}ξ_i. Define for each nonempty exact missing mark S

  Λ_S(ξ) = Σ_{B⊃S} (−1)^{|B|−|S|}/ξ_B
         = ∫_0^∞ exp(−ξ_S u)∏_{i∉S}(1−exp(−ξ_i u)) du >0.       (1)

Then jointly with the early frontier seed vector (defined explicitly in §2), the vector of point processes (N_S^n) converges in law in the product vague topology of locally finite measures on [0,∞) to a marked Cox process: given ξ, the distinct S processes are independent inhomogeneous Poisson point processes with intensities

  Λ_S(ξ) x^d dx.                                                   (2)

In particular in the literal single-root case m_{1,n}=n, write ξ=(d−1)Γ. The earliest non-descendant T_n=min{1≤k≤n:k∉D_n}, with T_n=n+1 if the set is empty, has exact limit

  T_n/h ⇒ [(d+1)ξ E]^{1/(d+1)},                                  (3)

where E is independent mean-one exponential. Equivalently survival P(T_n/h>x)→E exp[−x^{d+1}/((d+1)ξ)], x≥0. This refines the known Burghart threshold, not a new power threshold.

For multiple roots the point processes of each root's missing labels are dependent: S marks indicate simultaneous missing roots, and the rates for a given group A all missing are Σ_{S⊃A} Λ_S=1/ξ_A. Thus the earliest failure of the union of given roots A has survival mixture with ξ_A (from marks containing A), and earliest failure of at least one individual root uses total rate Σ_{S≠∅}Λ_S. Joint earliest individual minima are determined by this explicit marked Cox process. No convergence of unbounded moments of T_n, growing root count, or without-replacement variant asserted.

## 2. Established early and macroscopic profile

Explore all r descendant subgraphs together downwards, leaving endpoints of pending edges unresolved until their labels are possible. Root labels processed as extra starts. Given full multicolor filtration F_k above k, each distinct pending edge has conditionally independent uniform endpoint in [k]. For any nonempty union of descendants A, let Y_{A,k} be the number of distinct pending edges belonging to that union; Z_{A,k} the number hitting k, J_{A,k}=1{Z>0}. Below every root,

  Z_{A,k}|F_k~Bin(Y_{A,k},1/k),
  Y_{A,k−1}=Y_{A,k}−Z_{A,k}+d J_{A,k}.                             (4)

This is exact throughout; each actual outgoing edge array is introduced once and marked by all roots reaching its vertex. Cross-union independence is not assumed. Each subset A carries exact union state.

Let w_k=(k+1)…(k+d−1), W_{A,k}=w_kY_{A,k}, k_0=floor(min_i m_i/log n) and C_{A,n}=W_{A,k0}/n^{d−1}. The established Janson seed law Eq (8.24) is W_{i,k0}/n^{d−1}⇒ξ_i for a single root; common cutoff is harmless by §8.26 (or weighted fluctuation estimate below). Distinct explorations coincide in law with independent copies until first common reached vertex. From Janson Eq (8.9), each single-root hit probability at non-root label k is ≤C n^{d−1}/k^d. Thus the probability any two copies collide above k0, including one hitting another root, is ≤C_r[n^{-1}+n^{2d−2}∑_{k≥k0} k^{-2d}]=o(1). On no collision, Y_{A,k0}=Σ_{i∈A}Y_{i,k0}. Hence jointly C_{A,n}⇒ξ_A for all nonempty A and asymptotically all union seeds are additive with probability tending to one. We may retain the exact vector C_{A,n} in estimates until a later approximation.

Janson's compact scaled profile for one root and He's extension to union frontiers have the following finite-r consequence: for any 0<ε<T<∞,

  max_{εb≤k≤Tb}|Y_{A,k}/k−log(1+C_{A,n}/(k/b)^d)|→0              (5)

in probability, simultaneously finite A. For completeness, weighted supermartingale W from (4) has conditional mean loss bounded ≤C W_k²/k^{d+1}, conditional variance ≤C k^{d−2}W_k via binomial Lipschitz g(z)=−z+d1{z>0}. Janson Eq (8.8), and union ≤sum individual edge counts, give E W_k²≤Cn^{2d−2}. From k0 down to j=⌊Rb⌋, normalized martingale L² maximal variance ≤C(k0/n)^{d−1}=o(1); normalized drift ≤Cn^{d−1}/j^d=O(R^{−d}). Thus W_j/n^{d−1}=C_n+O_L1(R^{−d})+o_L2(1) (meaning sum of those two errors). On band [εb,Rb], for Q_k=Y_k/k exact conditional drift is d(1−(1−1/k)^{Y_k})/(k−1), conditional variance ≤C E[Q_k]/(k−1)^2 in expectation. E Q_k≤C_ε by E W_k. Noise cumulative L²→0, deterministic drift ≤d/k. Uniform binomial exponential approximation on bounded Q and Euler/Gronwall on compact [ε,R] give solution Q(t)=log(1+K/t^d), K=R^d(exp(Q_j)−1). Taylor and bounded-in-probability W_j/n^{d−1} imply K−C_n→0 in iterated n→∞ then R→∞ in probability. Uniform Lipschitz in K on t≥ε proves (5). This is the same established frontier mechanism; novel step concerns k≪b, where absolute uniform error for W is insufficient.

## 3. Logarithmic profile far below macroscopic scale

Fix one nonempty A and for notation omit A. Let Q_k=Y_k/k. Define the predictable miss probability p_k=P(J_k=0|F_k)=(1−1/k)^{Y_k} for k≥2. Equation (4) gives

  Q_{k−1}−Q_k = (Q_k−Z_k+d J_k)/(k−1)
               = d(1−p_k)/(k−1) + ΔL_k,                           (6)

where ΔL_k are reverse martingale differences with conditional second moments ≤C Q_k/(k−1)^2. This bound follows from Var(−Z+dJ|F_k)≤max(1,d−1)^2 Var Z ≤C Q_k. Positivity of Q and p≤exp(−Q) always hold.

Fix 0<η<M<∞, and temporarily choose a small fixed ε>0, k_* = floor(εb), l=floor(ηh)≥2. Because h/b→0, l≪k_* and Mh≪k_*. The frontier profile (5) gives

  Q_{k_*} = log(1+C_n/ε^d)+o_P(1),                             (7)

and E Q_{k_*}≤C ε^{-d}. The unconditional expectation at every l≤k≤k_* is bounded by E Q_{k_*}+d∑_{j=k+1}^{k_*}1/(j−1)≤C ε^{-d}+d log(k_*/k)+C. Thus Doob L² on (6) yields

  E max_{l≤k≤k_*}|Σ_{j=k+1}^{k_*} ΔL_j|²
      ≤C_ε Σ_{j>l} (1+log(k_*/j))/j²
      ≤C_ε (1+log n)/l →0.                                     (8)

This is the key gain over weighted W on the small scales. Let R_n be the maximal martingale absolute value in (8).

Localize to C_n∈[a,A_0] for any fixed 0<a<A_0<∞, and to errors (7)≤o_P(1), R_n=o_P(1). Since limiting seed ξ>0 finite a.s., the omitted probability can be made arbitrarily small by a↓0, A_0↑∞. Choose ε so small that log(1+a/ε^d)>log 2+3. Summing (6) and using 1−p≥0 gives Q_k≥Q_{k_*}−R_n for all l≤k≤k_*. Therefore p_k≤exp(−Q_k)≤1/2 throughout on the good event (large n). Inserting this in (6) gives, with uniform harmonic sum error O(1/l),

  Q_k≥Q_{k_*}+(d/2)log(k_*/k)−R_n−O(1/l).

Consequently throughout the band,

  p_k ≤ exp(−Q_{k_*}+R_n+O(1/l)) (k/k_*)^{d/2}.

Sum divided by k−1 from l+1 to k_*: the power-sum bound Σ_{j≥2}^{k_*}(j/k_*)^{d/2}/(j−1) ≤C_d (since d≥2), and (7) imply

  Σ_{j=l+1}^{k_*} p_j/(j−1) ≤ C_d ε^d/a                         (9)

on the good event, allowing a fixed factor from small errors. Use (6) once more:

  Q_k = Q_{k_*}+d log(k_*/k)−dΣ_{j=k+1}^{k_*}p_j/(j−1)
                    +O(1/l)+O(R_n)

uniformly l≤k≤k_*. Since Q_{k_*}−log(C_n/ε^d)=log(1+ε^d/C_n)+o_P(1) and k_*^d=ε^d n^{d−1}(1+o(1)), this proves

  max_{l≤k≤k_*}|Q_k−log(C_n n^{d−1}/k^d)|
      ≤ C_d ε^d/a + o_P(1)                                    (10)

on the localized event, for each fixed ε. Given any positive target error first choose a small ε (independent of n), then n→∞; localization probability can be made arbitrarily small. Hence for every fixed η,M,

  max_{ηh≤k≤Mh}|Q_k−log(C_n n^{d−1}/k^d)|→0 in probability.      (11)

This argument is simultaneous for all finite A with a common localized positive seed interval. In (11), the right logarithm grows like log n uniformly on such bands and Q_k=O_P(log n). Since log p_k=Y_k log(1−1/k)=−Q_k+O(Q_k/k), the error vanishes uniformly on k≥ηh. Thus

  max_{ηh≤k≤Mh}| (h p_{A,k})− (k/h)^d/C_{A,n} |→0             (12)

in probability, using h^{d+1}=n^{d−1}. This is a relative hazard asymptotic not contained in (5). We also have relative error p_{A,k}/[k^d/(C_{A,n} n^{d−1})]→1 uniformly in probability; C_n>0 because at least one path to vertex 1 always remains pending below the root.

## 4. Conditional categorical rare marks and Poisson coupling

At each k below every root, event A⊂M_k means no vertex in the union A hits k, equivalently Z_{A,k}=0. Therefore P(A⊂M_k|F_k)=p_{A,k}. Exact finite inversion gives for each nonempty S

  q_{S,k}:=P(M_k=S|F_k)=Σ_{B⊃S} (−1)^{|B|−|S|}p_{B,k}.

Let C_i=C_{\{i\},n} and define positive additive reference seeds C'_B=Σ_{i∈B}C_i. They equal every exact C_{B,n} with high probability by early coupling. Equation (12) yields uniformly on [ηh,Mh]

  max_{k,S}| h q_{S,k}−(k/h)^d Λ_S(C_1,…,C_r) |→0 in prob,     (13)

where Λ_S from (1) is a nonnegative continuous function on positive seed vectors. Formula (1) follows by expanding the finite product and integrating e^{-Cu}. For truncated seed event C_i∈[a,A_0], all rates bounded uniformly; on general seeds define categorical reference probabilities p^*_{S,k}=(k/h)^d Λ_S(C)/h if their sum≤1, and otherwise normalize the nonempty probabilities by their sum. Set empty probability residual. The exceptional normalization is not used on any fixed positive compact seed event for large n; therefore (13) implies

  Σ_{ηh≤k≤Mh} Σ_{S⊂[r]} |q_{S,k}−p^*_{S,k}|→0 in probability, (14)

including the empty category by subtraction. This sum need not converge in mean; we explicitly avoid requiring UI of reciprocal seeds.

On an enlarged probability space, realize the sequential conditional mark distributions by independent fresh uniform random variables U_k, also independent of F_{k0}, using a common fixed ordering of subsets and inverse CDF. After sampling the current mark, generate the other exploration variables conditional on that mark and F_k, as in the exact finite conditional transition kernel. This does not change any law or filtration properties. At each k construct a reference categorical mark M_k^* by the same U_k with reference probabilities p^*_{S,k}. Conditional probability of mismatch given history is bounded by C_r Σ_S|q_{S,k}−p^*_{S,k}| by cumulative interval endpoints. All reference marks are conditionally independent given vector C because their thresholds depend only on F_{k0} and fresh iid U_k.

To deduce no mismatch with probability tending to one without mean control, fix δ>0 and stop before the first index for which the cumulative predictable mismatch bound, including that index, exceeds δ. The expectation of the count of mismatches before the stop is ≤δ (predictable stopped sum). The probability of stopping is ≤P(C_rΣ_{k,S}|q−p^*|>δ)→0 by (14). Hence limsup P(any mismatch)≤δ; let δ↓0. Thus the actual and reference marked processes on [η,M] couple equal w.h.p., jointly with early seeds.

For reference marks their conditional Laplace functional for finitely many nonnegative continuous tests f_S on [η,M] is

  ∏_{ηh≤k≤Mh} [1−Σ_{S≠∅} p^*_{S,k}(1−e^{−f_S(k/h)})].

On compact positive seed vectors the log tends uniformly to

  −Σ_{S≠∅} Λ_S(C) ∫_η^M x^d(1−e^{−f_S(x)})dx,

since max sum p^*=O(1/h), sum²=O(1/h), and Riemann sums. Bounded convergence after localization and seed vector weak convergence proves joint Laplace-functional convergence with seed vector (use arbitrary bounded continuous multiplier of seed). This identifies independent Poisson processes conditional on ξ. The coupling transfers to actual process. Tightness on compact bands follows for reference Bernoulli marks by bounded mean on compact seeds, then localization, and same coupling. Thus joint finite-vague process convergence on (0,∞) is rigorous.

## 5. Removing the lower cutoff and earliest labels

It remains to ensure no extra accumulation at 0. Let l=floor(ηh). Conditional on F_l, each currently pending edge of root i has uniform endpoint in [l]. Any vertex hit by such an edge is a descendant of i, irrespective of later exploration. Thus for each fixed k≤l,

  P(k∉D_i | F_l) ≤ (1−1/l)^{Y_{i,l}}=p_{i,l}.

Union bound gives P(there is any non-descendant of any root ≤l | F_l)≤min(1,Σ_i l p_{i,l}). Applying the same profile (12) at l (adjust η slightly to absorb rounding), on compact positive seeds the right-hand side is ≤C_r η^{d+1}/a+o_P(1). Since bounded by 1, truncate and take expectations; omitted seed probability can be made arbitrarily small. Let η↓0. This proves no point mass escape toward 0 and extends the joint vague convergence to [0,∞). The limiting Cox intensities are locally finite and no atom at 0; their mass on [0,η] tends to zero almost surely.

For any fixed x≥0, the boundary {x} has zero limiting measure a.s., so void probabilities converge on [0,x]. For single root ξ, ℙ(no point≤x|ξ)=exp(−∫_0^x t^d/ξ dt)=exp(−x^{d+1}/((d+1)ξ)). This survival tends to 0 as x→∞ by dominated convergence, so the scaled first missing label is tight even if no missing label by n; convergence (3) follows. The independent exponential representation is immediate by conditional probability integral transform.

For any group A, sum marks S⊃A; conditional total intensity is x^d Σ_{S⊃A}Λ_S=x^d/ξ_A by finite inversion. For simultaneous minima of different root sets on various compact intervals, use marked process restrictions. Continuity of each resulting first point in the limit follows from local finiteness, atom-free laws, and finite first point a.s. because each rate positive. No all-moment conclusion is drawn from weak convergence.

## Exact scope and credit

The new result is a sharp critical-window point process including a shared-seed mixed-Weibull first non-descendant, not the already-solved coarse threshold (Burghart Theorem 8) or common-descendant law (He WRS-P003463). The conceptual new mechanism is the logarithmic frontier Q=Y/k: its noise is summably small even at the smaller n^{(d−1)/(d+1)} scale; conditional miss drift has uniformly small weighted sum when starting just below the macroscopic density region. This yields multiplicative rare hazards and the categorical marked Cox coupling. All sources' ordinary random DAG model, with replacement, fixed d and finitely many deterministic macroscopic positive labels. No other model or varying d theorem.


[Audit 1](Audit-Energy.md) · [Audit 2](Audit-Hypercube.md). No first power threshold or adjacent-root common descendant claim.

## Random-outdegree extension
- [IID outdegree / exact LlogL phase](Random-Outdegree-LlogL.md): complete usual-scale branching/extinction and descendant laws, earliest Cox process in the finite-log regime; proof handles infinite variance. Classical branching martingale and fixed-d prior credited. [Audit 1](Audit-Random-Outdegree-Prior.md) · [Audit 2](Audit-Random-Outdegree-Geometry.md).
- [Every finite mean: exact corrected Seneta–Heyde descendant and first-missing scales](All-Finite-Mean-Seneta-Heyde.md): restores nondegenerate survival law when the usual branching martingale vanishes; distinct truncated-drift slowly varying earliest normalization and marked Cox process. Classical Kurtz CT ODE norming and Seneta–Heyde prior credited; new claim is the DAG transfer, no expectation/UI claim for new heavy-tail normalization. [Audit 1](Audit-Seneta-Heyde-Prior.md) · [Audit 2](Audit-Seneta-Heyde-Hypercube.md). No additional first fixed-degree named solve.
