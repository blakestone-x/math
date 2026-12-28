# Full sparse random-graph balancedness threshold and lattice critical profile

Internally audited manuscript. **Mandatory prior correction:** Gao–Pérez-Giménez–Sato, arXiv:1303.3881v2, Proposition 11 real partition inequality and §5, already imply the singleton equivalence and Theorem 2 establishes the sharp half-loglog threshold; see [precise prior derivation](Random-Prior-Scope.md). Neither core threshold nor literal OP3 is claimed first. Distinct contribution is the explicit O(1) lattice/Gaussian critical probability and direct connected-complement proof. This separately addresses Hussain and Hassan Naqvi, *Balanced graphs and a Brooks-type theorem for the maximum average degree*, latest arXiv:2402.06803v4 Dec9 2026, https://arxiv.org/html/2402.06803v4 §9 Open Problem3 lines520–522: for which p(n)→0 is G(n,p) balanced whp, and conjecture that threshold determined by necessary minimum degree condition δ≥average degree/2. Their Lemma3.2 proves necessity and gives deterministic counterexample to sufficiency; Theorems5.1–5.2 show only fixed-p upper and sparse-isolate lower. This manuscript also sharpens to the complete moving-sequence probability with integer and Gaussian rounding effects. Companion OP1/2/4 exact15285B Proof.md. Two independent internal mathematical/source audits passed.

Definitions: random simple undirected G(n,p), independent Bernoulli edges, 0≤p=p_n→0, n→∞, μ=(n−1)p, m=|E|, ρ=m/n, Δ_min minimum degree. Balanced means e(S)≤ρ|S| for every nonempty vertex subset; strict means < on every nonempty proper subset and < on every proper spanning subgraph. Edgeless n≥2 balanced but not strict by source.

**Theorem.** For every such sparse p sequence,
  P(G balanced ⇔ Δ_min≥ρ)→1.                      (1)
For μ→∞, the strict balancedness event differs from balancedness with probability o(1). For bounded μ, balancedness differs from the edgeless event by o(1), and strict balancedness has probability o(1).

Put I=(1−log2)/2>0 and c_*=1/I=2/(1−log2). In nonempty growing regime n²p→∞, the sharp threshold is μ∼c_* log n: if μ≥(1+ε)c_*log n eventually, balance and strict balance whp; if μ≤(1−ε)c_*log n eventually, unbalanced whp. The sparse edgeless window n²p→0 yields ordinary balance whp, so the full property is not monotone in p. If n²p→τ finite, P(balance)→e^{−τ/2}.

For μ→∞ let b be a nearest integer to μ/2 (fixed deterministic tie rule), σ=√[μ(1−p)/(2n)], a=(b−μ/2)/σ, and λ_k=n P(Bin(n−1,p)≤k). Then uniformly in the moving sequence in the asymptotic sense:
  P(balance)=P(strict balance)+o(1)
     = Φ(a) exp(−λ_{b−1})+(1−Φ(a)) exp(−λ_b)+o(1).       (2)
Here Φ is standard normal CDF; error o(1) absolute, no relative rare-probability claim. This includes arbitrary subsequence oscillations and actual random ρ, not a deterministic rounding of mean degree. In critical window set x=I μ−log n+(1/2)loglog n. For bounded x,
  λ_k=(1+o(1)) (2√I/√π) exp(−x) 2^{k−μ/2},  k∈{b−1,b}.  (3)
Thus second-order center μ=(log n−(1/2)loglog n)/I, with integer-dependent O(1) oscillations and Gaussian interpolation only when μ/2 lies within O(√(log n/n)) of an integer. If x→+∞, μ→∞ then balance whp; if x→−∞, μ→∞ then unbalanced whp. If x remains bounded along a subsequence, probabilities bounded away from0,1 there. Consequently the exact whp criterion for μ→∞ is x→+∞; for completely arbitrary p→0 the piecewise expressions above give the full asymptotic probability, including sequences switching between edgeless and dense-enough regimes. No claim of a monotone process hitting-time law beyond fixed-time G(n,p).

Prior scope: The single-vertex necessity is source Lemma3.2. Minimum-degree binomial/Poisson extremes, Stirling/Chernoff and pair-overlap factorial moment arguments in Erdős–Rényi graphs are classical; not claimed new. The distinct contribution is reduction of all density-violating subsets to the singleton event whp across the complete sparse regime, plus exact handling of random global density at lattice boundary. Direct live WRS13,749 exact2402.06803 / author / Brooks-type all zero, broad balanced graphs unrelated; direct Diderot330 balanced graphs two unrelated and author zero; exact repo ID zero. Conventional search for balanced random graph minimum-degree threshold half average and 1−log2 returned source and unrelated subgraph threshold results; original Erdős–Rényi 1960 defines balanced and uses fixed-balanced-pattern thresholds (not whole graph balance criterion), classical random graph books discuss extreme degrees. Mandatory exact related prior identified above and in [prior scope](Random-Prior-Scope.md); no first threshold or singleton-equivalence claim.

## 1. Deterministic complement reduction

Let T=V\S proper nonempty, I(T)=number of edges with at least one endpoint in T, so I(T)=m−e(S). Then e(S)≤ρ|S| iff I(T)≥ρ|T|. If G[T] has connected components T_j, no edges run between different T_j; hence I(T)=Σ I(T_j). Thus failure of balance gives some nonempty proper connected T with I(T)<ρ|T|. Similarly failure of strict density inequality gives connected T with I(T)≤ρ|T|. Singleton tests are exactly deg(v)≥ρ (respectively >ρ). We show all non-singleton connected complement obstructions have probability o(1) whenever μ is even moderately below the proposed threshold or above. This avoids treating arbitrary subsets using crude n^t union count without the connectedness factor.

## 2. Strong singleton sufficiency for all μ≥c0 log n

Choose constant c0 with 1/(2I)<c0<1/I, e.g. 0.9/I. Choose a sufficiently small fixed ε>0 and then sufficiently small fixed η>0. Since Eρ=μ/2 and Varρ=μ(1−p)/(2n), event E_n that (1−η)μ/2≤ρ≤(1+η)μ/2 has probability tending to1 in this regime. We will exclude every equality or worse for connected T of size 2≤t≤n−1, on E_n.

Small connected subsets 2≤t≤ε n: I(T)≥X_T=e(T,V\T), independent of all internal edges of T. X_T∼Bin(t(n−t),p) has mean μ t(n−t)/(n−1)≥(1−2ε) μ t. Let J(z)=1−z+z log z for 0<z<1. Lower-tail Chernoff yields
 P[X_T≤(1+η)μ t/2]≤exp[−c_1 μ t],
where c_1=(1−2ε) J((1+η)/(2(1−2ε))) can be made arbitrarily close to I, so fix ε,η with 2c_0 c_1>1 and ratio <1. (Monotonicity in mean of Chernoff exponent for fixed threshold justifies using lower mean.) Probability that induced T is connected ≤t^{t−2}p^{t−1}, by union over all Cayley spanning trees; independence of X_T from this event. Thus union over size t costs at most
 binom(n,t)t^{t−2} p^{t−1} e^{−c_1 μ t}
 ≤ n e^t (np)^{t−1} e^{−c_1 μ t}
using t!≥(t/e)^t. Uniform μ≥c0 log n, log(np)=o(μ) (np=μ n/(n−1)), so choose fixed c2<c1 with 2c0 c2>1. For large n the bound ≤ n exp(−c2 μ t) for every t. Sum t≥2 gives O(n exp(−2 c2 μ))=o(1).

Middle subsets ε n≤t≤(1−ε)n: no connectedness restriction needed. I(T) counts all incident edges and is binomial with number of trials t(n−t)+binom(t,2), mean μ t[n−(t+1)/2]/(n−1)≥(1+ε) μ t/2 for such t (minor rounding handled by exact formula, which is ≥(1+ε) for large n as stated). Choose η<ε/2. Then lower tail at (1+η)μ t/2 has fixed relative gap, bound exp(−c_3 μ t) for some c_3>0. Union at most 2^n gives o(1) since t≥εn and μ≫1.

Near-full T, remaining S size s=n−t≤εn: use original inequality e(S)≥ρ s ≥(1−η) μ s/2 on E_n. For s=1 this is impossible (μ>0). For s≥2 binomial mean p binom(s,2)≤μ s²/[2(n−1)]. Let H=(1−η) μ s/2. Standard upper-tail bound P[Bin≥H]≤(e EBin/H)^H when H≥EBin. Thus ≤(C s/n)^H with fixed C≥2e/(1−η), for large n. By shrinking ε if necessary, C ε<1 and log(n/(Cs))≥(1/2)log(en/s). Union over S via binom(n,s)≤(en/s)^s yields
 exp[s log(en/s) − (1−η) μ s log(en/s)/4]
 ≤exp(−c_4 μ s log(en/s)).
Sum over 2≤s≤ε n is o(1), even using log(en/s)≥1. Shrinking ε leaves c1 condition valid, choose η smaller simultaneously. This excludes all remaining density obstructions.

Together with deterministic complement decomposition, for μ≥c0 log n, with probability1−o(1), ordinary balance iff all degrees≥ρ and strict balance iff all degrees>ρ. In the strict necessity/sufficiency statement, any failure gives a connected T with I(T)≤ρ|T|; no equality survives for t≥2. Strict spanning subgraph inequality automatic when m>0, true whp in this regime.

## 3. Below c0 log n and first-order threshold

For a fixed vertex, deg∼Bin(n−1,p). For degree-low count X_k=Σ_v 1_{deg(v)≤k}, write q=P(deg≤k). For distinct u,v, conditional on shared edge B_uv their remaining degrees are independent Bin(n−2,p). Write F=P(Bin(n−2,p)≤k), F_-=P(Bin(n−2,p)≤k−1). Then
 E X_k=nq, q=(1−p)F+p F_-,
 Cov(1_{deg u≤k},1_{deg v≤k})=p(1−p)(F−F_-)²
 ≤ p q²/(1−p).
Consequently Var X_k/(E X_k)²≤1/(nq)+p/(1−p), and if nq→∞, a low-degree vertex exists whp.

For μ→∞ with μ≤c0 log n, choose fixed z<1/2 sufficiently close1/2 that c0 J(z)<1. Set k=floor(z μ). Stirling gives q≥P(Bin=k)=exp(−μ J(z)−O(log μ)−o(1)). In this range p=O(log n/n) and binomial-to-Poisson relative ratio at k=O(log n), μ=O(log n), is 1+o(1), uniformly by product expansion; floor changes exponent by at most constant. Thus nq≥n^{1−c0 J(z)−o(1)}→∞. E_n lower bound for ρ can be taken with any fixed η<1−2z; low degree≤z μ<ρ whp. For any bounded μ subsequence, q_0=(1−p)^{n−1}≥c>0, so isolate exists whp by same variance bound; if m>0 fails singleton criterion, if m=0 balance (and not strict) exactly. These observations on arbitrary subsequences prove assertion (1) globally, and ordinary balance differs from edgeless event by o(1) throughout μ≤c0 log n. For bounded μ, strict fails whp.

For μ≥(1+ε)c_*log n, choose fixed z>1/2 close enough1/2 that J(z)(1+ε)c_*>1. Chernoff + union bound gives all degrees>z μ whp, whereas ρ<z μ whp by concentration; singleton sufficiency then strict balance. For μ→∞ and μ≤(1−ε)c_*log n, repeat low-tail second-moment argument with z<1/2 close enough so J(z)(1−ε)c_*<1. If bounded μ but n²p→∞, m>0 whp and isolate obstruction holds. Thus first-order statement follows, even oscillating sequences by subsequence principle. Sparse n²p→τ finite implies μ bounded, edgeless probability (1−p)^{n(n−1)/2}→e^{−τ/2}. These regimes also show property is not monotone.

## 4. Critical-window law including global density fluctuations

When μ→∞, normalized edge count Z=(ρ−μ/2)/σ tends standard normal by binomial CLT, σ²=μ(1−p)/(2n). Since p→0, σ→0, so |ρ−b|<1 whp, where b nearest μ/2. Then Δ_min≥ρ iff X_{b−1}=0 when ρ≤b, and iff X_b=0 when ρ>b. This includes exact equality ρ=b in first case. Probability of ρ being any integer tends zero: on |ρ−b|<1 only b possible, and max point probability of Bin(n choose2,p) is O(1/√(n μ))→0 (Stirling). This also yields ordinary/strict equivalence in μ≥c0 log n regime from Section2, and for μ below c0 log n diverging both fail. Thus it remains to compute joint event of low vertices and Z≤a=(b−μ/2)/σ.

Away from μ/log n∼c_*, the first-order theorem and Chernoff/Stirling give λ_{b−1},λ_b both→0 above regime and both→∞ below (for μ→∞). Therefore formula (2) holds there by both sides tending1 or0. More formally for subsequences with limiting μ/log n outside c_* (including 0 or ∞), choose fixed separation and use previous arguments with z± as necessary to bound λ. We may focus on μ/log n→c_*. Here μ=Θ(log n) and b=μ/2+O(1). Binomial probabilities with k=O(log n) differ relatively by 1+o(1) from Poiμ, uniformly for k≤b by the product formula and p=O(log n/n); same for Bin(n−r,p) for any fixed r because the mean shift O(rp)=o(1) and exponent change uniformly o(1). In particular consecutive lower tails q_{b−1},q_b comparable and their ratio q_b/q_{b−1}→2: for Poisson P_k, ratio P_{k−1}/P_k=k/μ→1/2; earlier mass ratios ≤say3/4 uniformly, giving sum P_{≤k}/P_k→2 by geometric dominated convergence. The ratio of upper adjacent masses→2 and so ratio of tails→2. If λ_b→∞ along subsequence, λ_{b−1}→∞ too, and variance bound gives both absence probabilities o(1), hence balanced probability o(1) and formula. If λ_b bounded, pass to further subsequence λ_{b−1}→Λ_1≥0 and λ_b−λ_{b−1}→Λ_2≥0; if λ_b→0 formula similarly trivial by expectation. Also pass to a→A∈[−∞,∞] (compactified real). We establish the joint law
 (X_{b−1}, X_b−X_{b−1}, Z) ⇒ (Poi(Λ_1),Poi(Λ_2),N(0,1))
with independent limits.

For fixed nonnegative r,s set h=r+s. Select h distinct labelled vertices, r marked low event deg≤b−1 and s marked exact deg=b. Conditional on their internal edge pattern, their outside degrees are mutually independent Bin(n−h,p). With no internal edges (prob1−O_h(p)), their event probabilities are respectively (1+o(1)) times original one-vertex probabilities, by the relative Poisson comparison. On other internal patterns (prob O_h(p)), low-degree conditional probability is no larger than the unshifted outside degree tail, and exact degree shifted by at most h−1 has probability at most constant times unshifted exact mass, by consecutive ratios or direct Poisson formula. These estimates are relative uniform for fixed h, so the rare pattern contribution is O_h(p) times product of corresponding unshifted probabilities; negligible. Thus their joint marked-event probability is (1+o(1)) q_{b−1}^r [P(deg=b)]^s.

Now conditional on the entire edge configuration incident to these marked vertices, all edges among n−h remaining vertices are independent Bernoulli p. Denote count m_rest. On the marked event, total incident edges ≤h b=O_h(μ) because every selected degree ≤b. The expected total incident count unconditionally is O_h(μ) as well. Thus centering Z by the expectation of total m rather than m_rest produces normalized shift O_h(μ)/(nσ)=O_h(√(μ/n))=o(1) uniformly on the event. Remaining variance/(nσ)^2→1. Binomial CLT, even uniform in threshold by continuity of the normal CDF, implies
 P[Z≤a | all incident edges] = Φ(a)+o(1)
uniformly on the marked event (including a→±∞). This avoids assuming global m independent of degrees at the finite level. Multiplying gives
 E[(X_{b−1})_r (X_b−X_{b−1})_s 1_{Z≤a}]
 = (1+o(1)) (n)_h q_{b−1}^r P(deg=b)^s [Φ(a)+o(1)]
 → Λ_1^r Λ_2^s Φ(A),
where (x)_r is falling factorial. The same without indicator gives joint factorial moments for independent Poisson. Bounded moments of every fixed order and uniqueness of Poisson moment law give joint count convergence and, when Φ(A)∈(0,1), convergence of conditional count laws given Z≤a and given Z>a to same law by division (one-sided version if Φ(A)=0 or1; negligible event contributes o(1)). Taking zero-count probabilities follows by weak convergence on nonnegative integers. This establishes the needed joint law, or equivalently independent factorization at any normal threshold. Consequently
 P[X_{b−1}=0,Z≤a]→e^{−Λ_1} Φ(A),
 P[X_b=0,Z>a]→e^{−Λ_1−Λ_2} (1−Φ(A)).
Together with |ρ−b|<1 whp and Section2 this gives formula (2) along every such subsequence. Compactified subsequences of intensities and a show the claimed moving-sequence absolute o(1) without assuming convergence of parameters. No external independence hypothesis.

## 5. Sharp half-loglog centering and whp classification

For μ/log n→c_*, k∈{b−1,b}=μ/2+O(1), Stirling and geometric tail factor give
 P[Bin(n−1,p)≤k]=(1+o(1)) 2/(√(π μ)) exp(−μ I) 2^{k−μ/2}.
Indeed Poiμ mass at k is (2πk)^−1/2 exp(−μ J(k/μ))(1+o(1)); expand J at 1/2 with derivative log(1/2)=−log2, remainder O(1/μ), and multiply by tail ratio2. Multiplying by n and writing x=Iμ−log n+(1/2)loglog n yields (3), with relative asymptotic valid even unbounded x as long as μ/log n→c_* (μ≈log n/I). The rounding factors 2^{k−μ/2} stay bounded strictly away from0 and∞. Thus x→+∞ yields λ_b→0; x→−∞ yields λ_{b−1}→∞; bounded x gives both comparable to constants. Formula2 then has same conclusions uniformly in a, including lattice jumps and Gaussian interpolation. Away from μ/log n→c_* first-order cases already give identical implications for x with diverging sign. Therefore for arbitrary μ→∞, balance whp iff x→+∞, strict the same; unbalance whp iff x→−∞ (if x has a subsequence bounded above/below, formula prevents convergence to corresponding 1/0). This exact criterion plus the bounded μ edgeless formula by subsequences answers source OP3 completely, with no claim of universal non-lattice limiting CDF independent of μ rounding. No use of real-valued smooth interpolation in the graph itself.

Two independent internal mathematical/source audits passed, including all stated technical elements. Historical priority remains provisional for the distinct lattice/Gaussian profile only.