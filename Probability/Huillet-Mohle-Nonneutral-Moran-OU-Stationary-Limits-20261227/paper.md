# Nonneutral discrete Moran models: full stationary Gaussian conjecture, finite-second-moment OU limit, and a finite counterexample to published log-concavity

Candidate for independent mathematical/source/prior audits, 2026-12-27. No external acceptance or settled priority claimed.

## 1. Exact source statements and result

Thierry Huillet and Martin Möhle, *Duality and asymptotics for a class of nonneutral discrete Moran models*, Journal of Applied Probability 46 (2009), 866–893, DOI10.1239/jap/1253279856. Direct journal PDF https://www.cambridge.org/core/services/aop-cambridge-core/content/view/F1B7338C177F8D382449A93047F327EE/S0021900200005921a.pdf/div-class-title-duality-and-asymptotics-for-a-class-of-nonneutral-discrete-moran-models-div.pdf (28 printed pages). Author preprint HAL hal-00356083 v1 Jan26 2009, numbering differs: stationary conjecture 5.5 there. We use published numbering.

The source forward chain X on {0,…,N} has downward probability (i/N)(1−p(i/N)) and upward (1−i/N)p(i/N). Under p continuous [0,1]→[0,1], p(0)=0, q=1−p completely monotone, Theorem3.1 constructs the dual ancestral count chain Y. Its Theorem4.1 printed p878 proves functional OU scaling under p'(0+)>1 and finite p'''(0+) (equivalently finite Eη³). Remark2 printed p881 explicitly asks if finite p''(0+)>−∞ suffices. Conjecture5.1 printed p889 asserts for p additionally p(1)=1 and −∞<p''(0+)<0, stationary Z_N satisfies (Z_N−αN)/√N⇒N(0,τ²), α=1−1/p'(0+), τ²=−p''(0+)/[2 p'(0+)³]. Lemma5.3 gives mean and variance asymptotics under these stated assumptions; its written proof employs a second-order error for a derived ratio h that is not justified by finite second derivative of p alone. We reconstruct first-order limits with genuine little-o, sufficient here. The source also claims in Lemma5.2 printed p884 that the stationary probabilities are positive and log-concave, and p889 Remark suggests local CLT from that via Bender's Lemma2. We find the exact log-concavity claim false; we neither infer nor refute the local CLT itself.

**Theorem A.** Under the source duality assumptions p(0)=0, q completely monotone, finite p'(0+)=m>1 and −p''(0+)=v<∞, the exact functional limit of source Theorem4.1 holds with no third-moment condition: for any initial scaled law converging to V_0,
V_N(t)=(Y_{floor(Nt)}−αN)/√N ⇒ V(t)
in the usual Skorokhod process topology, where V solves dV=−(m−1)V dt+σ dB, α=1−1/m, σ²=α v/m². This includes p(1)<1 when the source permits it, and answers the exact p881 Remark2.

**Theorem B.** If further p(1)=1, −p''(0+)=v>0, the source Conjecture5.1 holds in full:
(Z_N−αN)/√N ⇒ N(0,v/(2m³)).
In fact stationary initial processes converge to stationary OU on path space. Source mean and variance asymptotics hold rigorously with only finite second moment. No new underlying general diffusion approximation theorem is claimed.

**Counterexample C.** In the stated p(1)=1 completely monotone setting with finite moments of every order and p''(0+)<0, the source Lemma5.2 log-concavity conclusion already fails at N=3. Explicit η=1 with probability 99/100, η=3 with probability 1/100, p(x)=1−(99/100)(1−x)−(1/100)(1−x)³. Stationary π=(39917,537,47)/40501, so π₂²<π₁π₃. The finite equality is checked directly from the true dual generator, not merely an unstable floating finite difference.

## 2. Exact backward transition and moments

By source Theorem3.1 and its proof (Lemma2.2), complete monotonicity and p(0)=0 give
p(x)=1−E[(1−x)^η]
for an integer η≥0, and p(1)=1 iff η≥1 a.s.; p'(0+)=Eη=m, −p''(0+)=E η(η−1)=v by monotone convergence. Assume m>1 finite and v finite. The dual count update can be sampled as follows. From i, with probability (N−i)/N the sampled removed individual is not among the i current ancestor labels, so Y'=i. Otherwise (probability i/N) remove it from the ancestral set and replace it by η independently uniform sampled labels from N available labels, counting distinct labels not already among the remaining i−1. Write r=N−i+1 and B for number of distinct labels among those r. Then Y'=i−1+B on the latter branch. This is the source mixed multitype Moran construction. For i=0 always stay 0; the formulas below still valid by factor i/N.

Conditional on a replacement event, E B=r p(1/N), by considering whether each individual eligible label is hit at least once. Two specific labels both hit have probability 2p(1/N)−p(2/N), so E[B(B−1)]=r(r−1)[2p(1/N)−p(2/N)]. Thus
E ΔY=(i/N)[r p(1/N)−1],
E (ΔY)²=(i/N)[1−r p(1/N)+r(r−1)(2p(1/N)−p(2/N))].
These are exactly source Lemma4.1 (4.1),(4.2) regrouped. Also |ΔY|≤η+1 on the replacement branch, and zero otherwise, with η sampled independently of i; source p880 explicitly gives same domination under the original third-moment assumption.

## 3. Removing the third-moment condition from the source OU theorem

Finite v gives Taylor expansion at zero
p(t)=m t−(v/2)t²+o(t²).
Indeed derivative formulas for t>0 extend by monotone convergence as t↓0, and integrate second derivative (or apply dominated binomial Taylor difference), requiring no third moment. Consequently p(1/N)=m/N−v/(2N²)+o(N^-2), and 2p(1/N)−p(2/N)=v/N²+o(N^-2).

For ξ=(i−αN)/√N, let z=i/N=α+ξ/√N, β=1/m. The scaled chain one-step Δξ=ΔY/√N. Its time-accelerated first and raw second moments are
b_N(ξ)=N EΔξ = √N z[(N−i+1)p(1/N)−1],
a_N(ξ)=N E(Δξ)² = E(ΔY)².
The drift expansion is uniform over all states:
b_N(ξ)=−m z ξ+O(z/√N),
since (1−z)m−1=−m ξ/√N, and 0≤z≤1. Hence locally uniformly b_N→−mα ξ=−(m−1)ξ. By the second formula in §2, on each compact ξ interval a_N→α[1−βm+β²v]=αβ²v=σ². All states a_N≤E(η+1)²<∞. In addition for every δ>0
sup_ξ N E[(Δξ)² 1_{|Δξ|>δ}] ≤ E[(η+1)² 1_{η+1>δ√N}]→0.
Thus exact uniform conditional Lindeberg holds at finite second moment.

For f∈C_c∞(R) its bounded second derivative has a uniformly continuous modulus; Taylor expansion gives
N|E[f(ξ+Δξ)−f(ξ)−f'(ξ)Δξ−f''(ξ)(Δξ)²/2]|
≤ C E[(η+1)² min(1,(η+1)/√N)]→0
uniformly in ξ, by bounded derivative and DCT (one may use modulus of continuity of f'' instead of the displayed Lipschitz bound). This is the precise replacement of the source's third absolute moment remainder. Since f',f'' vanish outside one fixed compact, the accelerated discrete generators A_N=N(T_N−I) satisfy
sup_{ξ in scaled state space}|A_N f(ξ)−[−(m−1)ξ f'(ξ)+(σ²/2)f''(ξ)]|→0.
This is exactly the uniform core convergence used at source p880. Its cited Ethier–Kurtz *Markov Processes: Characterization and Convergence* (1986), p371 Thm2.1 core C_c∞, p31 Thm6.5 and p233 Cor8.9 yield the same functional OU limit for every convergent initial scaled law. We have verified the source proof's hypotheses with second moment only.

For completeness compact containment can also be checked directly, eliminating any concern about an unbounded state space. For the function ξ², A_N ξ²=2ξ b_N+a_N≤C uniformly, since −2m z ξ²≤0, the uniform drift error O(z|ξ|/√N)≤C because |ξ|≤√N, and a_N bounded. Stop the discrete process at first |ξ|≥R, use conditional expectation telescoping for the stopped squared process and initial |ξ₀|≤R₀: hitting by step floor(NT) has probability ≤(R₀²+CT)/R². For tight initial laws first discard |ξ₀|>R₀, then R→∞. On stopped compact intervals drift, quadratic increments bounded, yielding standard martingale tightness; large jumps vanish by conditional Lindeberg (union bound). Any limit solves the unique OU martingale problem by the uniform core convergence. Thus either the original cited source theorem or the explicit tightness/martingale argument gives A. No interchange of unproven mixing-time limits.

## 4. Stationary mean/variance first-order expansion without hidden third moment

Now p(1)=1 and v>0, so η≥1, m>1. Source Eq5.1–5.2 and Eq5.9 give extinction β_{i,N}=1−φ_N(i)/φ_N(N), with
φ_N(i)=sum_{j=0}^{i−1} prod_{k=1}^j h(k/N), h(t)=t(1−p(t))/[(1−t)p(t)],
empty product 1, and exact stationary identities
E Z_N=N(1−β_{1,N}), Var Z_N/N=β_{1,N}−β_{2,N}+N(β_{2,N}−β_{1,N}²).
These are primary prior identities, not new. They concern the positive recurrent class {1,…,N}; state 0 is separate and is not the source Z_N.

As p(t)>t for 0<t<1 because η≥1 and P(η≥2)>0, h(t)<1. It extends continuously at 0 with β=1/m in (0,1) and at1 with P(η=1)<1, so there is γ∈(0,1) with max(β,sup h)≤γ. From second-order expansion for p, 
h(t)=β+H t+o(t) as t↓0, H=−α+vβ²/2.
This agrees source derivative h'(0+), but only little-o is asserted.

Define P_{N,j}=prod_{k=1}^j h(k/N) for j<N, P_{N,j}=0 for j≥N. For fixed j:
N(P_{N,j}−β^j)→H j(j+1)β^{j−1}/2.
We justify summation. Choose δ_0∈(0,1) so |h(t)−β|≤C t on [0,δ_0]. For j≤δ_0 N, telescoping products with all factors ≤γ gives
N|P_{N,j}−β^j|≤C γ^{j−1} Σ_{k=1}^j k ≤ C' j² γ^{j−1}.
For j>δ_0 N, using |P_{N,j}−β^j|≤2γ^j (valid also j≥N) and N<j/δ_0 gives ≤(2/δ_0)jγ^j. Thus a single summable dominating sequence works. For j=0 the difference is zero except N=0 irrelevant. Dominated convergence yields the exact first-order sum
φ_N(N)=1/α+H/(α³N)+o(N^-1),
because Σ_{j≥0} j(j+1)β^{j−1}=2/(1−β)³.
This is the source Eq5.11's first-order content, with a rigorous weaker error than its O(N^-2) claim; we do not assert that precise stronger error generally holds.

Using φ_N(1)=1, φ_N(2)=1+h(1/N), elementary reciprocals give
1/φ_N(N)=α−H/(αN)+o(N^-1),
β_{1,N}=β+H/(αN)+o(N^-1),
β_{2,N}=β²+β(3−β)H/(αN)+o(N^-1).
Indeed (1+β)α=1−β², and 1+β−α²=β(3−β). Hence
E Z_N=αN−H/α+o(1), 
Var Z_N/N→βα+βH=vβ³/2=τ².
The mean correction −H/α=1−v/[2m(m−1)] equals the source Lemma5.3. These exact limits are all that is needed. In particular E[(Z_N−αN)²]/N remains bounded, so stationary scaled laws tight.

## 5. Stationary CLT: pass stationary initial laws, not limits in the wrong order

For any subsequence, take further subsequence on which (Z_N−αN)/√N converges to probability law ν by tightness. Start the actual Y chain in its stationary law π on {1,…,N}, then all V_N(t) have the same initial scaled marginal. By Theorem A with this initial convergence, V_N⇒OU started from ν, and its continuous limiting paths permit evaluation at every fixed t. Thus ν is invariant under this OU process. For θ∈R the law satisfies characteristic identity
φ_ν(θ)=φ_ν(e^{−(m−1)t}θ) exp(−τ²θ²(1−e^{−2(m−1)t})/2),
τ²=σ²/[2(m−1)]=v/(2m³).
Let t→∞; continuity at zero gives φ_ν(θ)=exp(−τ²θ²/2). Every subsequence limit same, proving full Conjecture5.1, with stationary OU path convergence. This is not an unjustified exchange of t→∞ and N→∞; we use stationarity at every finite N and invariant-limit uniqueness. For finite third moment case it follows directly from source functional theorem and variance; our genuine extension handles the exact stated finite-second class, including infinite Eη³.

## 6. Exact counterexample: published Lemma5.2 log-concavity fails

Take N=3, η=1 with probability 99/100, η=3 with probability 1/100. Then p(0)=0,p(1)=1, 1−p polynomial completely monotone on [0,1], m=51/50>1, v=3/50>0. Source positive class irreducible. For this exact ancestral process the transition matrix on {1,2,3}, with row i origin and column j destination, is
P=(1/4050)
  [[4038,    9,    3],
   [ 892, 3146,   12],
   [   0, 2685, 1365]].

Independent derivation:
- i=1: probability 2/3 not replaced; conditional replacement η1 gives B=1, η3 distinct sampled labels among3 has probabilities (1/9,2/3,2/9) for B=1,2,3. This yields first row.
- i=2: probability1/3 not replaced; conditional replacement eligible r=2 out of3 labels, η1 B=0,1 probabilities1/3,2/3; η3 B=0,1,2 probabilities1/27,14/27,12/27 by elementary occupancy. Thus second row.
- i=3: always replaced, eligible r=1; η1 B=0 probability2/3, η3 B=0 probability(2/3)^3=8/27. B cannot exceed1, giving last row.
Rows sum4050 and all adjacent transitions positive, hence unique stationary law. Exact multiply
(39917,537,47) × integer matrix = 4050(39917,537,47),
verified independently with BigInt arithmetic; entries sum40501. This also agrees source Eq5.8 with h(1/3)=179/182 and h(2/3)=223/226 obtained from p. But
39917×47−537²=1,587,730>0,
so middle probability squared is **strictly smaller** than adjacent product. All source assumptions and all higher moments hold. This refutes the literal published log-concavity clause. Positivity and unimodality are not refuted by this example.

The primary source proof p884 applies a convolution log-concavity theorem after explicitly introducing an alternating signed array u_i=(-1)^{i+1}/i!. Standard closure holds for nonnegative log-concave arrays (with suitable support), and not arbitrary signed sequences. The example above proves omission matters, regardless of the precise scope of cited [30]; we do not claim that proof repair can restore the false universal statement. Therefore one must **not** invoke source p889 Remark and Bender1973 Lemma2 to conclude the local CLT from our new weak CLT without another independent argument. We do not claim or disprove a local limit theorem here. Source conjecture itself is weak normal convergence, so the main resolution remains complete.

## 7. Prior and precise boundaries

The original direct DOI journal theorem, stationary conjecture and Remark2 verified on printed pp878,881,889. Source Lem5.2/5.3 exact pp884–885. Preprint hal-00356083 v1 Jan2009 numbered Conj5.5, Lem5.4 mean/variance; do not conflate preprint and published numbers. Source other literature Kämmerle 1989 K=2 hypergeometric CLT and p889/p890 geometric-η selection binomial-conditioned CLT explicitly prior. The source theorem under finite third moment and all fixed-moment stationary asymptotic identities essential prior, as is general Ethier–Kurtz diffusion approximation. The nearby Huillet 2009 *A Duality Approach to the Genealogies of Discrete Nonneutral Wright-Fisher Models*, DOI10.1155/2009/714701 proves different parallel-generation Wright–Fisher stationary Gaussian result using offspring Poisson branching extinction, not this single replacement Moran count. No claim against it. The finite second extension solves original exact p881 Remark2 rather than reprove third-moment theorem; full stationary Conj5.1 is a consequence of that extension plus justified prior identities.

Current direct queries exact title, author pair/conjecture5.1, conjecture5.5, finite-second OU, stationary ancestral Moran CLT, Lemma5.2 alternating convolution/correction, specialty indexed GitHub/Hexagon/aiXiv and newly identified SauersML/group-approximation registry yielded source and distinct related results, no exact later proof or accepted erratum located. Direct source-author conference slides repeat original conjecture. Live blakestone-x/math code queries Huillet Mohle and DOI1253279856 returned zero before investment and at freeze. Negative search provisional, no definitive historical novelty or accepted erratum claim. No asymptotic theorem in Eη²=∞ regime, no quasi-stationary interpretation of 0, no finite-n accuracy or LLT claim.
