# Wu–Volodin Remark 2.1: exact weighted maximal convergence under the earlier strong-law hypotheses; unweighted version false

Private candidate, 29 Dec 2026. Primary source Yongfeng Wu and Andrei Volodin, *Strong limit theorems for pairwise NQD random variables with general moment conditions*, arXiv:2612.38123v1, https://arxiv.org/html/2612.38123v1, lines57–72 Theorem1.2 and lines110–134 Theorem2.1, Corollary2.1, Remark2.1. Direct internal exact source ID search zero as of 02:24 UTC. External WRS/conventional gate pending. The source explicitly asks whether its complete convergence theorem holds under exactly the older Theorem1.2 hypotheses. The context is weighted maximal series (2.4) with weight 1/n; however its Definition1.2 uses unweighted complete convergence, which is a genuinely stronger statement than (2.4). We answer both interpretations: weighted series affirmative (indeed for nonidentical stochastically dominated sequences, no adjacent-ratio assumption), literal unweighted negative even for i.i.d. centered variables. No claim for complete moment convergence.

## 1. Precise statement
Use source convention log n=max(1,ln n), and positive deterministic b_n with a_n=b_n/log n nondecreasing →∞. Assume
 (i) a_n² Σ_{j≥n} a_j^−2 ≤ C n eventually (source (1.1));
 (ii) b_n Σ_{j=1}^n 1/b_j ≤ C n log n eventually (source (1.2));
 (iii) Σ_{n≥1} P(|X|>a_n)<∞ (source (1.3)).
Let (X_k) be pairwise negatively quadrant dependent, stochastically dominated by X in the sense P(|X_k|>x)≤C_D P(|X|>x) for all k,x≥0, and E|X|<∞. Then for every ε>0,
 Σ_{n≥1} (1/n) P(max_{1≤j≤n}|Σ_{k=1}^j(X_k−E X_k)|>ε b_n)<∞.
This is exact source Theorem2.1 conclusion (2.4), now under (1.1)-(1.3) without extra tail-mean condition (2.2), and contains source Theorem1.2 identical-marginal hypotheses. Adjacent b_{n+1}/b_n=O(1) not needed. Source Theorem1.2 includes this adjacent-ratio condition, so implication covers it.
Note the source's line54 unusual definition of O(b_n) as ratio tending to positive finite limit: our proof only needs usual eventual upper bounds in (i),(ii), hence also holds under the literal stronger conditions. b_0=0 convention does not enter the positive-index sums.

## 2. The missing bias condition follows automatically
Let Z=|X|, q_i=P(Z>a_i), with q_i nonincreasing summable by (iii), so i q_i→0 (e.g. floor(i/2) q_i ≤ Σ_{j=ceil(i/2)}^i q_j→0).
Since log n and a_n are nondecreasing and positive, b_n=a_n log n is nondecreasing. For i≥n sufficiently large,
 n b_i/b_n ≤ b_i Σ_{k≤i} b_k^−1 ≤ C i log i
 by using the first n terms, each ≥1/b_n. Thus
 n a_i/b_n ≤ C i .
The half-open intervals (a_i,a_{i+1}], i≥n, partition (a_n,∞) because a_i↑∞; flats give empty intervals and equality at upper endpoints is counted exactly once by the first nonempty interval. For Z in (a_i,a_{i+1}], n Z/b_n≤C(i+1). Therefore
 (n/b_n) E[Z 1_{Z>a_n}] ≤ C Σ_{i=n}^∞ (i+1) P(a_i<Z≤a_{i+1})
 = C Σ_{i=n}^∞ (i+1)(q_i−q_{i+1})
 = C[(n+1)q_n+Σ_{i=n+1}^∞ q_i]→0.
Telescoping finite sums gives this equality with remainder −(M+1)q_{M+1}→0. This is exactly source (2.2), eliminating the only extra condition of its Theorem2.1 under (1.1)–(1.3). It already proves the weighted open problem by citation to that theorem. We also give an independent direct proof, including nonidentical domination.

## 3. Direct maximal inequality and summability
For n define winsorized f_n(x)=max(−a_n,min(x,a_n)), W_{n,k}=f_n(X_k), U_{n,k}=W_{n,k}−E W_{n,k}. Pairwise NQD is preserved by nondecreasing f_n (threshold events are either empty, full, or ordinary {X≤x}); hence Cov(W_{n,k},W_{n,l})≤0. For clarity, bounded pairwise NQD implies the covariance sign by integrating joint upper-tail probabilities minus the product over the bounded rectangular support; this is the two-variable covariance identity obtained by writing each bounded variable as its lower bound plus an integral of its upper-threshold indicators. Centering preserves covariances.
For any block I of indices,
 E(Σ_{k∈I}U_{n,k})²≤Σ_{k∈I} E U_{n,k}² ≤Σ_{k∈I} E min(X_k²,a_n²).
A dyadic maximal inequality uses no independence beyond this block variance bound. Pad the n terms by deterministic zeros up to 2^m with m=ceil(log_2 n). Every prefix is a disjoint union of at most m+1 dyadic blocks from the binary splitting tree (including whole root and singleton leaves). Cauchy–Schwarz bounds squared prefix sum by (m+1) times the sum of squared sums over those blocks, which is at most (m+1) times the sum over all dyadic blocks at all scales. The blocks at each level partition the padded indices, so taking expectations yields
 E max_{j≤n}|Σ_{k≤j}U_{n,k}|² ≤ (m+1)² Σ_{k≤n} E min(X_k²,a_n²).
Using stochastic domination for truncated second moments through the tail-integral formula E min(X_k²,a_n²)=∫_0^{a_n²}P(|X_k|>sqrt u)du≤C_D E min(Z²,a_n²), obtain by Markov
 P(max_{j≤n}|Σ U_{n,k}|>ε b_n/2) ≤ C_ε (log n)² n E min(Z²,a_n²)/b_n²
 = C_ε n E min(1,Z²/a_n²).
The probability that any truncation changes one of the first n variables is at most C_D n q_n. On the complementary event, each prefix of the original centered variables equals its winsorized centered counterpart plus deterministic bias Σ_{k≤j}(E W_{n,k}−E X_k), whose absolute value ≤n C_D E[Z 1_{Z>a_n}]=o(b_n). Indeed E|X_k|1_{|X_k|>a_n}≤C_D E[Z1_{Z>a_n}] by the tail-integral formula including endpoint term a_n P(>a_n), and |X_k−W_{n,k}|≤|X_k|1_{|X_k|>a_n}. Therefore for sufficiently large n and fixed ε,
 (1/n) P(max_{j≤n}|Σ(X_k−E X_k)|>ε b_n)
 ≤ C_D q_n+C_ε E min(1,Z²/a_n²).

To sum the second term, for z≥0 let i(z)=min{r≥1:a_r≥z}. It is finite since a_r→∞; if z≤a_1 then i=1. For n<i(z), the min terms are exactly 1; for n≥i, they equal z²/a_n²≤a_i²/a_n². By (i) and enlargement of its constant for finitely many i (each tail sum is finite from (i) at a large index), we have
 Σ_{n≥1} min(1,z²/a_n²) ≤ i(z)−1+a_i² Σ_{n≥i}a_n^−2 ≤ C' i(z).
Also E i(Z)=1+Σ_{n≥1}P(i(Z)>n)=1+Σ_{n≥1}q_n<∞; equality events handled by i(z) first ≥, possible flats harmless. Tonelli proves the sum of expectations is finite. This completes the direct theorem.

## 4. If the phrase complete convergence is read literally as Definition1.2, it is false under these hypotheses
The source Definition1.2 asks Σ P(|Y_n−a|>ε)<∞, without 1/n. Its Remark2.1 context refers instead to its stated weighted maximal (2.4); we do not equate these. Take b_n=n for n≥1, a_n=n/log n, and independent identically distributed symmetric real X_k with P(|X_k|>x)=x^−p for x≥1, 1<p<2 (symmetric independent sign times positive Pareto). These variables have E|X|<∞ and mean zero. They are pairwise NQD. a_n nondecreasing since log n=max(1,ln n) (n/log n nondecreasing for n≥e and transition n=2 to 3 gives 2<3/log 3), tends to infinity, and b_{n+1}/b_n→1. Condition (i) even has a_n² Σ_{j≥n}a_j^−2∼n, by integral comparison for log²j/j². Condition (ii) has b_n Σ_{j≤n}1/b_j∼n log n. Condition (iii) holds since q_n=(log n/n)^p for n large. These satisfy even the source unusual limit-based O convention.
Writing S_j=Σ_{k≤j}X_k and S_0=0,
 {max_{k≤n}|X_k|>2ε n}⊆{max_{j≤n}|S_j|>ε n}.
Independence gives probability 1−(1−(2ε n)^−p)^n ∼ (2ε)^−p n^{1−p}, whose unweighted series diverges. Thus the unweighted maximal version fails. Also Lévy's maximal inequality for independent symmetric variables gives P(max_{j≤n}|S_j|>ε n)≤2 P(|S_n|>ε n); hence Σ P(|S_n|/n>ε)=∞. For completeness the inequality follows by conditioning on the first crossing j≤n: given S_j with |S_j|>t, independent symmetric remaining sum has probability at least 1/2 of having the same weak sign as S_j, forcing |S_n|>t. Sum over first crossings. Therefore literal unweighted complete convergence is false even without dependent variables.

## 5. Scope
The source's existing Theorem2.1 and classical dyadic covariance maximal bound are credited; the central new observation is that the source (1.2) makes its extra bias integrability automatic from tail summability, together with the independent stronger dominated sequence proof. In standard terminology the affirmative result is logarithmically weighted maximal complete-convergence series (not full unweighted complete convergence as source defines it). This is an exact response to the source Remark2.1 interpreted in its immediate context, and a counterexample to the literal interpretation. No priority/peer-review/Lean claim. 
