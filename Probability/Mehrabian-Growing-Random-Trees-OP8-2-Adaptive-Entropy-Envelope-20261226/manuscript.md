# Growing recursive trees under entropy constraints: exact universal logarithmic-diameter criterion

**Post-audit status (December 26, 2026):** This mathematical proof passed two independent cold mathematical and source-scope checks, recorded in [energy-audit.md](energy-audit.md) and [formal-audit.md](formal-audit.md). The pre-publication source below is retained for reproducibility (SHA-256 before this status note: 9fd21d4aabda5f060452c8374a3d22f7ec99bd538034ac8395c44f1c1f5c346a). Historical candidate wording below is superseded only as to internal mathematical audit completion. Literature screening is documented; novelty remains provisional and no human peer review or first-priority claim is made.

Candidate 26 December 2026. Primary A. Mehrabian, *Diameter and Rumour Spreading in Real-World Network Models*, University of Waterloo PhD thesis 2015, printed p178 (PDF page188), Open Problem 8.2, direct source https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/3bcb3ff9-fdd0-4605-9e83-5d4e5752eff0/content . It asks for which parent distributions a growing recursive tree has logarithmic diameter and suggests closeness to uniform in KL divergence or Shannon entropy may imply logarithmic height. Its text explicitly allows attachment to current farthest vertex as the limiting deterministic example, hence adaptive/history-dependent distributions are within literal model. We provide exact worst-case entropy-envelope criterion and counterexamples even when conditional entropy deficit and TV distance vanish. This does not classify each arbitrary parent law without an envelope or resolve other thesis open problems.

Prior: Devroye–Fawzi–Fraiman, *Depth properties of scaled attachment random recursive trees*, arXiv1210.7168, gives exact height constants for iid attachment ratios with densities, a different independent model. Ordinary uniform recursive tree logarithmic height including e constant (Pittel and later proofs) classical, source cites it. Entropy chain rule/data processing and counting increasing paths are standard ingredients. Direct live repo search Mehrabian “Open Problem 8.2” and author/entropy commit search zero; conventional exact source and entropy-diameter queries returned thesis and SARRT prior, no exact adaptive-envelope criterion. Priority provisional, further direct prior review required.

## 1. Model and exact envelope

Construct tree rooted at1. At each j≥2 choose parent P_j∈{1,...,j−1}, with conditional law p_j(·|F_{j−1}), where F includes full existing tree and previous randomness. Arbitrary adaptive rules permitted. Let U_m be uniform on m labels and let deterministic δ_j≥0 be any specified envelope. Assume almost surely for every j

 D(p_j || U_{j−1})=log(j−1)−H(p_j)≤δ_j.             (1)

All logarithms natural. Let b_2=1. For j≥3 put q=1/(j−1) and

 b_j=max{b∈[q,1]: kl(b||q)≤δ_j}, 
 kl(b||q)=b log(b/q)+(1−b)log((1−b)/(1−q)).
 B_n=Σ_{j=2}^n b_j.                                 (2)

Binary kl is continuous increasing on [q,1], strict away q, endpoints 0,log(j−1); b_j=1 when δ_j≥log(j−1). Data processing onto a singleton gives every atom p_j(i|F)≤b_j: for an atom p≥q binary KL is ≤ full entropy deficit by grouping; if p<q bound trivial. This is sharp because assigning b_j to chosen label and uniform remainder (1−b_j)/(j−2) makes D exactly kl(b_j||q). Zero probabilities use standard limiting convention.

**Theorem.** Write h_n for height from root (maximum graph distance to root) and diam_n for ordinary undirected graph diameter, so h_n≤diam_n≤2h_n.

(a) Every adaptive model satisfying (1) obeys h_n≤(e+o(1))B_n almost surely in limsup sense, and for each integer k≥1,
 P(h_n≥k)≤min(1,B_n^k/k!).

(b) One explicitly adaptive model satisfying (1) has h_n≥(1−o(1))B_n almost surely. Thus B_n gives exact order of maximal achievable height over all models with that envelope, with universal constants 1 and e in this statement (no exact best constant claim).

(c) The following equivalence holds for each deterministic envelope δ sequence: EVERY model obeying (1) has h_n=Θ(log n) and diam_n=Θ(log n) almost surely iff B_n=O(log n). The constants may depend on envelope, not adaptive model. If B_n/log n is unbounded, a single admissible model violates O(log n) a.s. If B_n/log n→∞, that same model has h_n/log n→∞ a.s.

(d) In particular δ_j=O(1/j) suffices for logarithmic order of every adaptive model. If j δ_j→∞, then B_n/log n→∞ and there is an admissible counterexample. The full criterion (2) covers irregular or sparse envelope spikes and is sharper than a pointwise threshold. Moreover, there is a single explicit adaptive process with D(p_j||U)→0, reverse KL D(U||p_j)→0 and total variation to U tending0, uniformly over history, but h_n≥c n/(log n)^2 eventually almost surely. Thus mere vanishing closeness in either direction, even both and TV, is insufficient. No claim that deterministic state-independent parent laws have same obstruction.

## 2. Path counting upper

Every root path of length k corresponds to strict increasing indices 1=i_0<i_1<...<i_k≤n, each event P_{i_l}=i_{l−1}. Conditions of earlier specified edges are measurable before next insertion, so repeated tower property gives
 P(all k specified edges)≤∏_{l=1}^k b_{i_l}.
This works despite arbitrary history dependence. Let N_k(n) be the number of vertices at depth exactly k. Their unique root paths give
 E N_k(n)≤Σ_{2≤i_1<...<i_k≤n}∏ b_{i_l}≤B_n^k/k!.
Last inequality uses expansion of B_n^k and positive weights; each tuple with distinct indices counted k! times. If h_n≥k there is a vertex at depth exactly k, so Markov gives (a) finite bound. Since k!≥(k/e)^k, taking k=ceil((e+ε) B_n) gives exponential tail exp(−c_ε B_n).

We claim the upper constant in almost-sure limsup for every ε>0, even if B_n irregular. Because b_j≥1/(j−1), B_n≥H_{n−1}→∞, while each increment b_j≤1. For integer m large define deterministic first crossing time n_m=min{n:B_n≥m}; then m≤B_{n_m}≤m+1, and failure of h_{n_m}≤(e+ε)B_{n_m}+1 is summable in m. For arbitrary late n with m≤B_n<m+1, have n<n_{m+1}, and h_n≤h_{n_{m+1}}≤(e+ε)(m+2)+1 eventually. Divide by B_n≥m and let m→∞. Borel–Cantelli and countable ε↓0 prove limsup h_n/B_n≤e a.s. No independence assumed.

## 3. Matching lower and exact universal criterion

At each insertion j choose a deepest current vertex d_j deterministically from existing tree (e.g. least label among deepest). Independently of all past toss Bernoulli J_j of parameter b_j, independent across j. If J_j=1 attach to d_j; else choose uniformly among other j−2 vertices, with independent fresh randomness. For j=2 forced root, J_2=1. This gives exact KL in (2), hence admissible, and every J_j=1 increments height by exactly one. Other steps cannot decrease height, so h_n≥S_n:=Σ J_j.

S_n/B_n→1 a.s. by elementary martingale strong law: Σ (J_j−b_j)/B_j has variance sum ≤Σ b_j/B_j²<∞. Indeed B_2=1 and for j≥3 use (B_j−B_{j−1})/B_j²≤∫_{B_{j−1}}^{B_j}x^-2 dx, total≤1. This independent martingale converges a.s.; Kronecker lemma with deterministic increasing B_n→∞ proves normalized centered sum→0. Thus (b), and if B/log unbounded the claimed counterexample, including divergence case. Diameter ≥height.

For converse of (c), suppose B_n≤C log n for all large n, some fixed C≥1. The upper bound already proved implies h_n=O(log n) a.s. for all models. Lower bound uniformly across all such models is also necessary (height could not be o(log n) merely because envelope forces low atoms). Let k=floor(c log n), choose fixed c>0 small with c<C and c log(e C/c)<1/2 (possible as c→0). Let Z_n=Σ_{l=0}^k N_l(n) count vertices at depth≤k (root depth0). From previous estimate, since sequence (C log n)^l/l! is increasing up to k≤C log n,
 E Z_n≤(k+1)(C log n)^k/k!≤(k+1)(e C log n/k)^k≤n^{3/4}
for all sufficiently large n (rounding contributes only o(log n) in log; fixed c chosen stricter). If h_n≤k, Z_n=n, so P(h_n≤k)≤n^-1/4. Along n=2^r this is summable; height monotone in n extends eventual lower ≥(c/2)log n to all large n by nearest earlier dyadic. This proves Ω(log n) a.s., hence the full equivalence and diameter comparison.

## 4. Entropy rate details and explicit disappearing-distance obstruction

Put m=j−1, q=1/m, y=mb. For b≥q, use z log z≥z−1 applied to z=(1−b)/(1−q), so
 m kl(b||1/m) ≥ y log y−y+1.
If δ_j≤C'/m eventually, y log y−y+1≤C' forces y bounded by constant depending C', since y≥1, function increasing to∞. Thus b_j≤C''/j, B_n=O(log n), and (c) proves (d).

If mδ_j→∞, for every fixed L>1 and sufficiently large m≥L, kl(L/m||1/m)≤L log L/m since second term nonpositive for L≥1. Therefore b_j≥L/m eventually. Since L arbitrary and harmonic sums diverge, B_n/log n→∞. This proves exact qualitative pointwise scale threshold; irregular sequences require cumulative B.

For explicit small distances, let ε_j=1/[2 log²(j+1)] for j≥3, and at each step choose current deepest vertex with mixture weight ε_j, otherwise choose uniform among all existing vertices. This is a convenient special case, no need exact b maximization. Its conditional law p=(1−ε)U_m+ε δ_d is history-dependent but bounds deterministic. By convexity of relative entropy in first entry (log-sum inequality),
 D(p||U_m)≤ε log m=O(1/log j)→0.
Also p(i)≥(1−ε)/m for each i, giving D(U_m||p)≤−log(1−ε)→0, and TV(p,U_m)=ε(1−1/m)→0. Its uniform entropy deficit tends0 in absolute terms, not merely normalized Shannon entropy. All hold uniformly over past.

Independent ε_j coin choices increment height whenever forced deepest. Sum mean E S_n =Σ ε_j ~ n/(2 log² n) by elementary integral comparison or slow variation (can also lower by last n/2 terms). Since mean diverges, same martingale/Kronecker argument gives S_n/E S_n→1 a.s. Thus h_n≥(1−o(1)) n/(2 log² n) and diam_n≥h_n. This disproves a reading of source conjecture that only requires asymptotically uniform conditional law by KL/entropy or TV. It does not contradict the exact stronger threshold proven here.

## 5. Scope
Exact classification for a deterministic forward-KL entropy envelope in the entire adaptive recursive-tree class; not a characterization of individual kernel trajectories. Worst-case scale B_n tight up to factor e, no optimal constant in general. SARRT exact constants for iid label ratios remain prior. No claims about unrelated random graph models or non-tree growth. Source broad question addressed by universal entropy criterion and strong counterexample to mere closeness, as explicitly suggested; other interpretations need additional assumptions. No external priority certification.
