# All fixed progression moduli: joint Goldbach count laws and exact Kolmogorov obstruction at zero

Blake Stone · Independent researcher · December 30, 2026

## Scope and primary source
Ibar Federico Anderson, *Goldbach Sums in Progressions: Almost-All Theorems, Limit Laws and Exact Supports*, current Preprints.org v15 https://www.preprints.org/manuscript/202604.0599, published journal DOI10.83900/goajs1031. Q32.16 lines1840–41 explicitly asks odd moduli and consecutive primes; Thm24.1 lines1467–72 only q=1 or power two, distinct odd shifts, weak joint law and mixed moments. Definition4.5 (lines283–88) corrected term, Thm4.1 lines253–63 exact local obstruction, Thm10.3 Eq18 lines599–613 all fixed modulus L² theorem; source S0, factorization, joint collision law, moment bounds and sieve bound all prior credited. We apply those exact results, not a new circle-method estimate. Source explicitly already has corrected main term and zero obstruction. Our new consequence is the joint limiting mixture law and exact Kolmogorov atom-mismatch limit, not first arithmetic almost-all theorem. Classical fixed nonzero even-gap upper-bound sieve for prime pairs O_d(X/log²X) is standard (Brun/Selberg; e.g. Halberstam–Richert, Sieve Methods, 1974), not claimed new. Rate companion quantitative paper uses Koukoulopoulos2014 and Ford2025, plus weighted BV, with same antecedents required. The current source leaves the first clause open. Prior-art findings remain provisional.

## Model and theorem

Fix r≥1, distinct odd nonzero shifts h_i, fixed integers q_i≥1 and gcd(a_i,q_i)=1. Write Q=lcm(q_1,…,q_r); all fixed. Sample prime ℓ≤X uniformly, discarding finitely many ℓ≤1+max|h_i| and primes dividing Q (or assign arbitrary nonnegative count values there, changing laws by O(1/π(X))). Then N_i=ℓ+h_i is positive even. Define
 Z_i(ℓ)=φ(q_i)R_{a_i,q_i}(N_i)/(2 C_2 N_i),
the natural source normalization. For odd prime p, let a_p=(p−1)/(p−2) as in the source; to avoid confusion this is a local factor, not a progression class.

Take independent U_p uniform on (Z/pZ)^×, p odd. Let
 B_{p,i}=1_{U_p≡−h_i mod p} (zero when p|h_i),
 A_i={there exists odd p|q_i such that U_p≡a_i−h_i mod p},
 c_i=∏_{odd p|q_i}a_p (empty product1),
 Y_i^* = c_i 1_{A_i^c} ∏_{p>2,p∤q_i} a_p^{B_{p,i}}.
The shift residues at each prime are coupled exactly as source; the same U_p also governs all obstructions at that prime. Finite local obstructions need not be independent of other coordinates' factors. For one coordinate A_i is independent of its own remote product, since the latter excludes all p|q_i.

**Theorem 1 (weak law and all mixed moments).** (Z_1,…,Z_r) converges weakly to (Y_1^*,…,Y_r^*), and every mixed nonnegative integer moment converges. Its atom at zero in coordinate i is P(A_i), explicitly
 P(Y_i^*=0)=1−∏_{odd p|q_i} (1−1_{a_i−h_i nonzero mod p}/(p−1)).
More generally the probability that all coordinates in I are positive is
 ∏_{odd p|Q} (1−|{a_i−h_i mod p : i∈I,p|q_i, a_i−h_i≠0 mod p}|/(p−1)).
This gives full joint mixture, not merely marginal laws. Explicit mixed moments are products of finite local expectations detailed below. When every q_i=1 or power two, all A_i empty, c_i=1, recovering precisely source Thm24.1.

**Theorem 2 (exact atom mismatch).** A coordinate is resonant if its shift h_i *equals* an odd prime divisor of q_i (positive equality, not merely divisibility). In addition to the U_p, take a uniform reduced residue U modulo Q, coupled so U_p=U mod p at all odd p|Q, independent of U_p for p∤Q. This is consistent by CRT; when Q=1 the uniform residue is the unique class. Define the finite events
 D_i={U≡a_i mod q_i} for resonant i, empty otherwise.
Then D_i⊆A_i. For I⊆{1,…,r} define
 L_I=P((∩_{i∈I} A_i) ∩ (∪_{i∈I} D_i)), L_empty=0,
 and L_*=max_I L_I.
Every L_I is an explicit rational number: count the specified reduced residues modulo Q and divide by φ(Q). For lower-orthant Kolmogorov distance d_K, as defined in companion quantitative paper,
  d_K(Z,Y^*) → L_*.
Hence Kolmogorov convergence to the limiting mixture holds iff no coordinate is resonant. In the scalar resonant case the limit is exactly 1/φ(q), not merely positive. Using the joint head-TV and concentration lemma proved in the companion quantitative paper, more precisely
  |d_K(Z,Y^*)−L_*| ≪_{H,q,a} 1/loglog X.
No near-optimal count rate claimed. For a tuple with resonance this shows a genuine failure of convergence in Kolmogorov distance despite weak convergence (not an arithmetic failure of the corrected mean term).

## 1. Main-term law and mixed moments

Set T_i(ℓ)=φ(q_i)\widetilde M_{a_i,q_i}(N_i)/(2C_2N_i), where source corrected term is
 \widetilde M_{a,q}(N)=1_{gcd(N−a,q)=1} (2 C_2 N/φ(q)) S_0(Nq).
Consequently, exactly,
 T_i(ℓ)=c_i 1_{no odd p|q_i has ℓ≡a_i−h_i mod p} ∏_{p>2,p∤q_i,p|ℓ+h_i} a_p.
At p=2 the obstruction never occurs: N even and a odd when 2|q_i. The prime-power exponents in q_i affect normalization but not these finite indicator conditions.

For any fixed finite prime cutoff y≥all odd primes dividing Q, the truncated T vector depends on a finite collection of center residues, and the PNT in AP + CRT gives convergence to the corresponding finite model by uniform independent reduced residues. The omitted log tail of each positive product converges uniformly in upper probability as y→∞ after X→∞, by standard BT estimate:
 E_X Σ_{p>y,p|ℓ+h_i} log a_p ≤ C_h Σ_{y<p≤√X}1/[p(p−1)] + O(log X/√X)
 ≤ C_h/y+o(1).
Indeed for y>|h_i| and p≤√X, BT bounds proportion of prime ℓ in reduced residue −h_i by O(1/(p−1)). For p>√X, each log a_p≪1/√X and there are at most O(log X) such factors, suffices. The model tail expectation also O(1/y). Thus truncated log products (using remote logs before multiplying by indicator), combined with the unchanged finite obstruction flags, converge jointly by an elementary truncation argument. Exponentiation gives weak convergence T→Y^*. No issue taking logarithm of zero, flags used separately.

The L² mean-square of source Thm10.3 on dyadic intervals, injective ℓ→N_i and π(X)≫X/log X, give
 E_X |Z_i−T_i|² ≪_{A,H,q} (log X)^−A
for each fixed A>0. Explicitly for N in [M,2M], sum |R−Mtilde|²/N² ≪ M(log M)^−B from the source with B arbitrary; sum geometric dyadic blocks M≥√X gives ≪X(log X)^−B. For ℓ≤√X, rough bounds R≤N log²N (trivial), S_0(Nq)≤C_q log^C N (e.g. product bound by exp(Σ_{p|N}C/p)≤exp(CΣ_{m≤N}1/m) overly large; instead use S_0(Nq)≤C_q ∏_{p≤N}(1+C/p)≪_q(log N)^C by Mertens), so squared normalized error contributes O(√X(log X)^C), negligible after dividing by π(X). This establishes the displayed bound choosing B>A+1. Slutsky proves Theorem1 weak law.

Source Theorem 3.5 sieve bound R_{a,q}(N)≤C N S_0(N) (also by R_{a,q}≤R and unrestricted bound); source Lemma17.2(ii) gives bounded prime-empirical moments for S_0(ℓ+h) of every fixed order via BT. T_i bounded by c_i S_0(N_i). Thus all products of powers of Z and T are uniformly integrable by Hölder and sufficiently high moments, and weak convergence implies all mixed moment limits. For explicit model moments let m_i nonnegative, interpret zero^0=1, I={i:m_i>0}. At odd prime p write
 G_p(u)=∏_{i∈I:p|q_i} 1_{u≠a_i−h_i} · ∏_{i:p∤q_i} a_p^{m_i 1_{u=−h_i}},
 where u ranges over nonzero residues mod p. Then
 E∏_i (Y_i^*)^{m_i}=(∏_i c_i^{m_i}) ∏_{p>2} [(p−1)^−1 Σ_{u≠0}G_p(u)].
Finite p|Q factors may be zero. Other factors 1+O_m(p^-2), so convergent, with interchange justified via positive finite products times a fixed finite mask independent of the tail, or moment bounds. The positivity-mask formula follows directly by taking the finite independent U_p and requiring each prescribed shifted class to be allowed.

## 2. Quantitative corrected-term Kolmogorov bound

Use the elementary joint head-TV lemma of sepacompanion quantitative paper. Its proof allows any fixed upper bound on the number of labeled reduced residues per prime, including arbitrarily prescribed finite exceptions. At p|Q augment the residue labels to all nonzero residues; since Q is fixed, the per-prime bound remains a fixed constant depending on Q and r. Thus both obstruction flags and all truncated nonzero log products are coupled with TV O(log^-A X) for y=X^(1/(4L)), L=O_{H,Q}(loglog X). For p∤Q labels as before. The arithmetic log tail is O_H(logX/(y logy)), and the model log tail expectation O(1/y). Therefore on the coupled head event, T and Y^* have exactly the same zero flags and corresponding positive log values within 2/√y except probability O(log^-A X+y^-1/2). This handles atoms without incorrectly applying a global concentration estimate across zero.

For each nonzero coordinate the remote product (excluding p|q_i and p|h_i) satisfies conditional scalar concentration O_{h_i,q_i}(1/log(1/δ)) on log scale by exactly the Koukoulopoulos/Ford-independent argument in Section 1 of companion quantitative paper, merely excluding finitely many more primes. The coordinate's own zero flag is independent of that product. Thus for any lower-orthant thresholds, mismatches due to nonzero-coordinate log displacement occur only in a union of r narrow marginal slabs in the positive component. A threshold negative cannot include any nonnegative value, a threshold zero treats coupled zero flags exactly, and positive thresholds use log positive values; hence
 d_K(T,Y^*) ≪_{H,Q} loglog X/log X.
For use in additive count comparison, the nonzero component of Y_i^* is supported in [c_i,∞), so its interval mass of length δ (excluding zero) is ≪1/log(1/δ) by log derivative at most1/c_i≤1. Corrected empirical slabs away from zero are bounded by the corresponding model slabs plus 2d_K(T,Y^*) via marginal CDFs.

## 3. Exact classification of positive counts at obstructed N

Let A_i(ℓ) denote the arithmetic obstruction flag from Section1, and D_i(ℓ)=1_{ℓ≡a_i mod q_i} for resonant i, false otherwise. If multiple different odd p|q_i divide N_i−a_i, then source Thm4.1 requires p2 to be each of these different primes simultaneously, impossible. If exactly one such l, R_{a_i,q_i}(N_i)>0 only if ℓ+h_i−l is prime and congruent to a_i mod q_i (indeed then exactly one ordered restricted representation with p2=l).

If h_i=l (resonant), this condition is exactly ℓ≡a_i mod q_i with p1=ℓ, p2=l. On that AP the unique odd obstruction prime is l, since N_i−a_i≡l mod q_i. Hence D_i(ℓ) implies T_i=0, Z_i>0; all resonant counts there are strictly positive though normalized size tends to zero. Any other obstruction with l≠h_i and positive count requires both ℓ and ℓ+h_i−l to be prime, a fixed nonzero even-gap pair. Classical upper-bound sieve gives O_{h_i,l}(X/log²X) such primes, hence O(1/log X) relative proportion (nonpositive small integers irrelevant). Finite union over divisors and coordinates yields
 P_X(exists i: A_i(ℓ) and [Z_i(ℓ)>0] differs from D_i(ℓ))=O_{H,Q}(1/log X).
Here D_i(ℓ)⊆A_i(ℓ) always. On non-obstructed coordinates T_i≥c_i≥1, so vanishing actual Z_i can happen only if |Z_i−T_i|≥1; probability O(log^-A X) by mean square. Thus the exact zero flags of actual counts are asymptotically A_i(ℓ)\D_i(ℓ), uniformly for all subsets I of the fixed coordinates (up to a negligible common exceptional set). PNT in AP gives convergence of every event in A_i(ℓ),D_i(ℓ) to the finite reduced-residue law U, with O_Q(log^-A X) error for each fixed A by Siegel–Walfisz.

## 4. Exact Kolmogorov-distance limit

For lower bound, for each I fix thresholds z_i=0 when i∈I and let all other thresholds tend to +∞. The model probability is P(∩_{i∈I} A_i). Actual count probability tends to P( (∩_{i∈I} A_i) \ (∪_{i∈I} D_i) ) by Section3. The difference has limit L_I, and even error O(log^-1 X) using equal-zero classification, AP rates and arbitrary-power mean-square. Taking max over I yields liminf d_K≥L_*.

For upper bound at arbitrary z, if any z_i<0 both CDFs vanish (all counts and models nonnegative). Otherwise set I={i:0≤z_i<c_i/2}. Compare actual Z to corrected empirical T with δ=(log X)^−1 and good event max|Z_i−T_i|≤δ, whose complement O(log^-2 X) by source mean square. For large X, δ<min_i c_i/4. For i∈I, both Z_i,T_i exceed z_i whenever non-obstructed, and T_i automatically passes if obstructed. For an obstructed i∈I the only possible difference is Z_i>z_i≥0, requiring Z_i>0. For i∉I, obstructed T_i=0 and Z_i≤δ≤z_i both pass on good event. Non-obstructed i∉I can disagree only if T_i lies in [z_i−δ,z_i+δ], a slab bounded away from zero because z_i≥c_i/2 and δ<c_i/4. By Section2 its probability is O(1/loglog X), uniformly z_i, using positive model concentration plus corrected empirical error.

Outside the union of these narrow positive slabs and bad mean-square/classification events, a lower-orthant event can differ only when all i∈I are obstructed and at least one i∈I has D_i(ℓ). Indeed if a non-obstructed i∈I exists, both events fail; otherwise all i∉I agree, and an obstructed low-threshold count can fail only if its Z_i>0. Thus
 |P_X(Z≤z)−P_X(T≤z)| ≤ P_X((∩_{i∈I} A_i(ℓ))∩(∪_{i∈I} D_i(ℓ))) + O(1/loglog X)
 ≤ L_*+O(1/loglog X).
Adding corrected-model d_K proves upper matching bound. This holds uniformly over all thresholds including those tending to 0 as X grows. If one does not invoke quantitative Section2, the same argument works qualitatively: finite-mask weak convergence of positive continuous components gives uniform marginal positive-slab o(1) as δ↓0 after X→∞, and joint corrected lower-orthant convergence follows by finite mask decomposition into continuous positive-coordinate distributions; atom flags have exactly converging masses. Thus exact limit L_* stands without rate dependence.

If no resonance all D_i empty, L_*=0. If any resonant i, singleton I={i} gives L_I=P(D_i)=1/φ(q_i)>0 since D_i⊆A_i. For scalar only I empty or singleton, exact stated limit. No claim this contradicts source weak law; the phenomenon is specifically failure of uniform CDF comparison at a limiting atom.

## Scope
Full odd-modulus (indeed all fixed possibly unequal moduli) clause of Q32.16 for joint count weak law/moments. Strong exact finite arithmetic limit for Kolmogorov-distance failure or success, quantitative approach depending on companion quantitative paper. No consecutive-prime claim, no pointwise Goldbach asymptotic, no growing q or shifts uniformity. All corrected main terms, source circle method, source collision law and classical sieve credited. The proof was developed with OpenAI reasoning-model assistance and independently reconstructed in two mathematical reviews. No complete formalization or external peer review is asserted.


## Companion results
B. Stone, *Unconditional Kolmogorov rates for shifted-prime Goldbach singular series, joint head total variation, and the false Fourier hypothesis*, Dec. 30, 2026. The quantitative refinement of Theorem 2 depends on its joint activation-TV and scalar concentration lemmas. The weak law, exact qualitative limit, and atom mismatch do not require its quantitative head-TV result.

